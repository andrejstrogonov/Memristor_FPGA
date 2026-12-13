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
        // Параметры также доступны в sh, но фиксируем имя docker-репозитория
        // Nexus явно: путь образа — $NEXUS_HOST/<repo>/<image>:<tag>.
        NEXUS_DOCKER_REPO = "${params.NEXUS_DOCKER_REPO}"
    }

    parameters {
        // Сборка образов всегда; дорогой fabric-flow — по запросу
        booleanParam(name: 'RUN_FLOW', defaultValue: false,
                     description: 'Прогнать полный flow (Yosys->VPR->OpenFPGA Shell) и гейт verify_rram.sh')
        choice(name: 'RUNNER', choices: ['rust', 'python'],
               description: 'Чем запускать задачу: rust = нативный ofrunner (без Python), python = штатный run_fpga_task.py')
        string(name: 'VPR_ARCH_XML', defaultValue: '',
               description: 'base64 VPR-архитектуры (vpr_arch_mem.xml) — от Conductor; пусто = из репозитория')
        string(name: 'OPENFPGA_ARCH_XML', defaultValue: '',
               description: 'base64 OpenFPGA-архитектуры (openfpga_arch_mem.xml) — от Conductor; пусто = из репозитория')
        string(name: 'BENCHMARKS', defaultValue: 'all',
               description: 'Бенчмарки для flow: all | bench0,bench2 | имена top-модулей')
        choice(name: 'PROFILE', choices: ['all', 'verify_cells_icarus', 'verify_fabric_verilator'],
               description: 'Профиль из [PROFILES] task.conf: all — все бенчмарки; cells — малые сетки (Icarus); fabric — крупные (Verilator)')
        booleanParam(name: 'VERILATOR_RUN', defaultValue: false,
                     description: 'Этап 2: дополнительно собрать Verilator-бинарь и прогнать длинную последовательность векторов')
        booleanParam(name: 'DEPLOY_NEXUS', defaultValue: false,
                     description: 'Deploy в Nexus и Komodo: docker-образ + артефакты flow + дистрибутив')
        // Nexus (Nexus 3). Внутри Jenkins-контейнера localhost — это сам
        // Jenkins, поэтому docker connector доступен как host.docker.internal
        // (extra_hosts в docker-compose.yml) или по IP ВМ.
        string(name: 'NEXUS_HOST', defaultValue: 'host.docker.internal:8084',
               description: 'Nexus docker-registry connector (host:port)')
        string(name: 'NEXUS_DOCKER_REPO', defaultValue: 'openfpga',
               description: 'Nexus docker hosted-репозиторий (path после host:port)')
        string(name: 'NEXUS_URL', defaultValue: 'http://nexus:8081',
               description: 'Nexus UI/REST из сети compose')
        string(name: 'NEXUS_RAW_REPO', defaultValue: 'openfpga-artifacts',
               description: 'Nexus raw-репозиторий для артефактов flow')
        string(name: 'NEXUS_CREDENTIALS_ID', defaultValue: 'nexus',
               description: 'Jenkins credentialsID (username/password) для Nexus')
        // Komodo (Artifactory-совместимый)
        string(name: 'KOMODO_HOST', defaultValue: 'localhost:8080',
               description: 'Komodo host:port (docker push с префиксом docker-репозитория)')
        string(name: 'KOMODO_URL', defaultValue: 'http://komodo:8080',
               description: 'Komodo API/UI из сети compose')
        string(name: 'KOMODO_DOCKER_REPO', defaultValue: 'openfpga-docker',
               description: 'Komodo docker-репозиторий для образа')
        string(name: 'KOMODO_RAW_REPO', defaultValue: 'openfpga-artifacts',
               description: 'Komodo generic-репозиторий для артефактов flow')
        string(name: 'KOMODO_CREDENTIALS_ID', defaultValue: 'komodo',
               description: 'Jenkins credentialsID (username/password) для Komodo')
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
        // По умолчанию — нативный Rust-раннер ofrunner (--metrics-dir пишет
        // ofrunner.prom для node-exporter/Grafana через textfile-коллектор).
        stage('flow') {
            options { timeout(time: 120, unit: 'MINUTES') }
            when { expression { params.RUN_FLOW } }
            steps {
                script {
                    // Архитектуры прилетают из Conductor base64-параметрами —
                    // кладём их в workspace до docker cp.
                    if (params.VPR_ARCH_XML) {
                        sh "printf '%s' '$params.VPR_ARCH_XML' | base64 -d > vpr_arch_mem.xml"
                    }
                    if (params.OPENFPGA_ARCH_XML) {
                        sh "printf '%s' '$params.OPENFPGA_ARCH_XML' | base64 -d > openfpga_arch_mem.xml"
                    }
                    // --profile сам задаёт набор бенчмарков (bench0,bench3 /
                    // bench1,bench2) и имеет приоритет над --benchmarks.
                    def benchArgs = ""
                    if (params.PROFILE && params.PROFILE != 'all') {
                        benchArgs = "--profile ${params.PROFILE}"
                    } else if (params.BENCHMARKS && params.BENCHMARKS != 'all') {
                        benchArgs = "--benchmarks ${params.BENCHMARKS}"
                    }
                    def runCmd = params.RUNNER == 'python'
                        ? "python3 openfpga_flow/scripts/run_fpga_task.py /opt/openfpga/$TASK --show_thread_logs"
                        : "ofrunner /opt/openfpga/$TASK --show_thread_logs --metrics-dir /usr/local/share/ofrunner $benchArgs"
                    // --user root: файлы задачи загоняются docker cp от root,
                    // базовый пользователь образа (openfpga_user) не смог бы
                    // писать в run-каталог.
                    def cid = sh(script: "docker create --user root $IMAGE:$IMAGE_TAG $runCmd", returnStdout: true).trim()
                    def rc = 0
                    try {
                        sh "docker cp $WORKSPACE $cid:/opt/openfpga/$TASK"
                        rc = sh(script: "docker start -a $cid", returnStatus: true)
                    } finally {
                        // выгружаем результат до удаления контейнера — даже при падении;
                        // каталог чистим, чтобы гейт не мог пройти на старых данных
                        sh(script: "rm -rf run-latest && docker cp $cid:/opt/openfpga/$TASK/latest/. run-latest", returnStatus: true)
                        // метрики прогона для node-exporter/Grafana
                        sh(script: "docker cp $cid:/usr/local/share/ofrunner/. monitoring/textfile/ 2>/dev/null || true", returnStatus: true)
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

        // Этап 1: малые сетки (counterup16, fsm_seq_detector) — Icarus Verilog:
        // 4-state проверки X/Z после сброса, HRS<->LRS, конфликты на inout BL/WL.
        stage('verify-cells-icarus') {
            options { timeout(time: 30, unit: 'MINUTES') }
            when { expression { params.RUN_FLOW && (params.PROFILE == 'all' || params.PROFILE == 'verify_cells_icarus') } }
            steps {
                sh "docker run --rm -v $WORKSPACE/run-latest:/work:ro -v $WORKSPACE/tests:/tests:ro $IMAGE:$IMAGE_TAG bash /tests/verify_cells_icarus.sh /work"
            }
        }

        // Этап 2: крупные сетки (alu4, s38417) — Verilator 5:
        // lint + elaboration (--cc -O0 --timing); длинный прогон при VERILATOR_RUN=1.
        stage('verify-fabric-verilator') {
            options { timeout(time: 90, unit: 'MINUTES') }
            when { expression { params.RUN_FLOW && (params.PROFILE == 'all' || params.PROFILE == 'verify_fabric_verilator') } }
            steps {
                sh "docker run --rm -e VERILATOR_RUN=${params.VERILATOR_RUN ? '1' : '0'} -v $WORKSPACE/run-latest:/work:ro -v $WORKSPACE/tests:/tests:ro $IMAGE:$IMAGE_TAG bash /tests/verify_fabric_verilator.sh /work"
            }
        }

        // Deploy в системы артефактов: Nexus и Komodo.
        // Образ -> docker-репозитории; артефакты flow -> raw-репозитории.
        // Репозитории создаются tools/registry_provision.sh.
        stage('deploy-artifacts') {
            options { timeout(time: 20, unit: 'MINUTES') }
            when { expression { params.DEPLOY_NEXUS } }
            steps {
                script {
                    // --- Docker-образ в каждую настроенную registry ---
                    withCredentials([
                        usernamePassword(credentialsId: params.NEXUS_CREDENTIALS_ID,
                                         usernameVariable: 'NEXUS_USER',
                                         passwordVariable: 'NEXUS_PASS'),
                        usernamePassword(credentialsId: params.KOMODO_CREDENTIALS_ID,
                                         usernameVariable: 'KOMODO_USER',
                                         passwordVariable: 'KOMODO_PASS'),
                    ]) {
                        // Nexus docker-hosted: имя образа обязано начинаться с
                        // имени репозитория Nexus (`openfpga`), иначе registry
                        // трактует `openfpga-rram` как несуществующий repo и
                        // push падает с 404/denied.
                        sh '''
                            printf '%s\n' "$NEXUS_PASS" | docker login "$NEXUS_HOST" -u "$NEXUS_USER" --password-stdin
                            docker tag $IMAGE:$IMAGE_TAG $NEXUS_HOST/$NEXUS_DOCKER_REPO/$IMAGE:$IMAGE_TAG
                            docker push $NEXUS_HOST/$NEXUS_DOCKER_REPO/$IMAGE:$IMAGE_TAG
                            docker logout "$NEXUS_HOST"
                            echo "++ Nexus: $NEXUS_HOST/$NEXUS_DOCKER_REPO/$IMAGE:$IMAGE_TAG"
                        '''
                        // Komodo: docker push с префиксом docker-репозитория.
                        // Не фатально: поднятый Komodo (moghtech) не является
                        // docker-registry — каноничное хранилище образов Nexus.
                        sh '''
                            printf '%s\n' "$KOMODO_PASS" | docker login "$KOMODO_HOST" -u "$KOMODO_USER" --password-stdin \
                              && docker tag $IMAGE:$IMAGE_TAG $KOMODO_HOST/$KOMODO_DOCKER_REPO/$IMAGE:$IMAGE_TAG \
                              && docker push $KOMODO_HOST/$KOMODO_DOCKER_REPO/$IMAGE:$IMAGE_TAG \
                              && docker logout "$KOMODO_HOST" \
                              && echo "++ Komodo: $KOMODO_HOST/$KOMODO_DOCKER_REPO/$IMAGE:$IMAGE_TAG" \
                              || echo "WARN: Komodo docker push не удался — образ остался в Nexus"
                        '''
                        // Артефакты flow: Nexus raw + Komodo generic (Komodo — не фатально)
                        if (params.RUN_FLOW && fileExists('run-latest')) {
                            sh '''
                                tar czf run-latest.tgz run-latest
                                curl -fsS -u "$NEXUS_USER:$NEXUS_PASS" \
                                  --upload-file run-latest.tgz \
                                  "$NEXUS_URL/repository/$NEXUS_RAW_REPO/$BUILD_NUMBER/run-latest.tgz"
                                curl -fsS -u "$KOMODO_USER:$KOMODO_PASS" \
                                  --upload-file run-latest.tgz \
                                  "$KOMODO_URL/$KOMODO_RAW_REPO/$BUILD_NUMBER/run-latest.tgz" \
                                  || echo "WARN: Komodo upload не удался — артефакты в Nexus"
                            '''
                            archiveArtifacts artifacts: 'run-latest.tgz', allowEmptyArchive: true
                        }
                        // Дистрибутив приложения (движок + web-форма + мониторинг):
                        // Кирилл забирает его из Nexus/raw и поднимает в Docker Desktop
                        sh '''
                            tar czf memristor-fpga-dist.tgz \
                              Dockerfile docker-compose.yml docker-compose.desktop.yml \
                              Jenkinsfile rram_1t1r.v rram_ccff.v rram_prog_cells.v \
                              openfpga_arch_mem.xml vpr_arch_mem.xml patches \
                              runner tools monitoring config .env.example \
                              README.md RUN_GUIDE.md
                            curl -fsS -u "$NEXUS_USER:$NEXUS_PASS" \
                              --upload-file memristor-fpga-dist.tgz \
                              "$NEXUS_URL/repository/$NEXUS_RAW_REPO/$BUILD_NUMBER/memristor-fpga-dist.tgz"
                            curl -fsS -u "$KOMODO_USER:$KOMODO_PASS" \
                              --upload-file memristor-fpga-dist.tgz \
                              "$KOMODO_URL/$KOMODO_RAW_REPO/$BUILD_NUMBER/memristor-fpga-dist.tgz" \
                              || echo "WARN: Komodo upload не удался — дистрибутив в Nexus"
                        '''
                        archiveArtifacts artifacts: 'memristor-fpga-dist.tgz', allowEmptyArchive: true
                    }
                }
            }
        }
    }

    post {
        failure {
            echo 'Стадия упала: статус — /job/<job>/<n>/wfapi/describe, лог — /job/<job>/<n>/consoleText'
        }
    }
}

