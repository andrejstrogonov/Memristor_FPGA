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
        TASK  = 'openfpga_flow/tasks/memristor_fir'
    }

    parameters {
        // Сборка образов всегда; дорогой fabric-flow — по запросу
        booleanParam(name: 'RUN_FLOW', defaultValue: false,
                     description: 'Прогнать полный flow (Yosys->VPR->OpenFPGA Shell) и гейт verify_rram.sh')
    }

    stages {
        // Независимые стадии Dockerfile собираются параллельно
        stage('source-stages') {
            parallel {
                stage('toolchain') {
                    steps { sh 'docker build --progress=plain --target toolchain -t "$IMAGE:toolchain" .' }
                }
                stage('ofsrc') {
                    steps { sh 'docker build --progress=plain --target ofsrc -t "$IMAGE:ofsrc" .' }
                }
            }
        }

        stage('compile') {
            steps { sh 'docker build --progress=plain --target compile -t "$IMAGE:compile" .' }
        }

        stage('runtime') {
            steps { sh 'docker build --progress=plain --target runtime -t "$IMAGE:patched" .' }
        }

        // Полный flow (Yosys -> VPR -> OpenFPGA Shell) в собранном образе.
        // Файлы задачи загоняем в контейнер через docker cp (без bind-монтов
        // workspace — они не видны хостовому демону изнутри контейнера Jenkins).
        stage('flow') {
            when { expression { params.RUN_FLOW } }
            steps {
                script {
                    def cid = sh(script: "docker create $IMAGE:patched python3 openfpga_flow/scripts/run_fpga_task.py /opt/openfpga/$TASK", returnStdout: true).trim()
                    try {
                        sh "docker cp $WORKSPACE $cid:/opt/openfpga/$TASK"
                        sh "docker start -a $cid"
                        sh "docker cp $cid:/opt/openfpga/$TASK/latest/. run-latest"
                    } finally {
                        sh "docker rm -f $cid"
                    }
                }
                archiveArtifacts artifacts: 'run-latest/**', allowEmptyArchive: true
            }
        }

        // Гейт мемристорности: SRC содержит mux_rram_1level/ccff_rram/rram_1t1r
        stage('verify') {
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
