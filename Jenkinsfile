// Пайплайн Memristor_FPGA: стадии соответствуют target'ам multi-stage Dockerfile.
// Jenkins читает статус стадии через wfapi/describe, лог стадии — consoleText.
pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }

    environment {
        IMAGE = 'openfpga-rram'
        IMAGE_TAG = '0.4.0-ubi10.2-of-d8714f067'
        TASK  = 'openfpga_flow/tasks/memristor_fir'
    }

    parameters {
        // Сборка образов всегда; дорогой fabric-flow — по запросу
        booleanParam(name: 'RUN_FLOW', defaultValue: false,
                     description: 'Прогнать полный flow (Yosys->VPR->OpenFPGA Shell) и гейт verify_rram.sh')
    }

    stages {
        // Независимые стадии Dockerfile собираются параллельно
        stage('independent-stages') {
            parallel {
                stage('build-deps') {
                    options { timeout(time: 30, unit: 'MINUTES') }
                    steps { sh 'docker build --progress=plain --target build-deps -t "$IMAGE:build-deps" .' }
                }
                stage('ofsrc') {
                    options { timeout(time: 30, unit: 'MINUTES') }
                    steps { sh 'docker build --progress=plain --target ofsrc -t "$IMAGE:ofsrc" .' }
                }
                stage('runtime-base') {
                    options { timeout(time: 20, unit: 'MINUTES') }
                    steps { sh 'docker build --progress=plain --target runtime-base -t "$IMAGE:runtime-base" .' }
                }
            }
        }

        stage('patched-source') {
            options { timeout(time: 15, unit: 'MINUTES') }
            steps { sh 'docker build --progress=plain --target patched-source -t "$IMAGE:patched-source" .' }
        }

        stage('compile') {
            options { timeout(time: 120, unit: 'MINUTES') }
            steps { sh 'docker build --progress=plain --target compile -t "$IMAGE:compile" .' }
        }

        stage('runtime') {
            options { timeout(time: 30, unit: 'MINUTES') }
            steps { sh 'docker build --progress=plain --target runtime -t "$IMAGE:$IMAGE_TAG" .' }
        }

        // Полный flow (Yosys -> VPR -> OpenFPGA Shell) в собранном образе.
        // Файлы задачи загоняем в контейнер через docker cp (без bind-монтов
        // workspace — они не видны хостовому демону изнутри контейнера Jenkins).
        stage('flow') {
            options { timeout(time: 120, unit: 'MINUTES') }
            when { expression { params.RUN_FLOW } }
            steps {
                script {
                    // --user root: файлы задачи загоняются docker cp от root,
                    // базовый пользователь образа (openfpga_user) не смог бы
                    // писать в run-каталог.
                    def cid = sh(script: "docker create --user root $IMAGE:$IMAGE_TAG python3 openfpga_flow/scripts/run_fpga_task.py /opt/openfpga/$TASK", returnStdout: true).trim()
                    def rc = 0
                    try {
                        sh "docker cp $WORKSPACE $cid:/opt/openfpga/$TASK"
                        rc = sh(script: "docker start -a $cid", returnStatus: true)
                    } finally {
                        // выгружаем результат до удаления контейнера — даже при падении;
                        // каталог чистим, чтобы гейт не мог пройти на старых данных
                        sh(script: "rm -rf run-latest && docker cp $cid:/opt/openfpga/$TASK/latest/. run-latest", returnStatus: true)
                        sh "docker rm -f $cid"
                    }
                    archiveArtifacts artifacts: 'run-latest/**', allowEmptyArchive: true
                    // при падении печатаем лог shell-а, чтобы стадия была дидактичной
                    if (rc != 0) {
                        sh(script: "tail -n 40 run-latest/vpr_arch_mem/*/*/openfpgashell.log 2>/dev/null || echo 'openfpgashell.log не найден (flow упал до генерации fabric)'", returnStatus: true)
                        error("Flow завершился с кодом $rc")
                    }
                }
            }
        }

        // Гейт мемристорности: SRC содержит mux_rram_1level/ccff_rram/rram_1t1r
        stage('verify') {
            options { timeout(time: 10, unit: 'MINUTES') }
            when { expression { params.RUN_FLOW } }
            steps { sh 'bash tests/verify_rram.sh run-latest' }
        }
    }

    post {
        failure {
            echo 'Стадия упала: статус — /job/<job>/<n>/wfapi/describe, лог — /job/<job>/<n>/consoleText'
        }
    }
}

