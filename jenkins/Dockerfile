# Exact Jenkins LTS release; Alpine variant keeps the controller image aligned
# with the toolchain container family.
FROM jenkins/jenkins:2.580.3-lts-alpine
USER root
RUN apk add --no-cache ca-certificates curl git docker-cli docker-cli-buildx docker-cli-compose

# Плагины stage-view (wfapi/describe) и git — если ещё не в jenkins_home
COPY plugins.txt /usr/share/jenkins/ref/plugins.txt
RUN jenkins-plugin-cli --plugin-file /usr/share/jenkins/ref/plugins.txt
