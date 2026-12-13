#!/usr/bin/env bash
# ============================================================
# Идемпотентный provisioning репозиториев для деплоя артефактов:
#
# Nexus (Nexus 3, Artifactory-подобный, но REST /service/rest):  openfpga / raw
# Komodo (Artifactory-совместимый REST /api):                    openfpga-docker / raw
#
# Переменные (см. .env.example):
#   NEXUS_URL / NEXUS_USER / NEXUS_PASS        — Nexus
#   KOMODO_URL / KOMODO_USER / KOMODO_PASS     — Komodo
#   NEXUS_DOCKER_REPO / NEXUS_RAW_REPO         (по умолч. openfpga / openfpga-artifacts)
#   KOMODO_DOCKER_REPO / KOMODO_RAW_REPO       (по умолч. openfpga-docker / openfpga-artifacts)
#
# Использование:
#   export NEXUS_PASS=... KOMODO_PASS=... && bash tools/registry_provision.sh
# ============================================================
set -euo pipefail

NEXUS_URL="${NEXUS_URL:-http://nexus:8081}"
NEXUS_USER="${NEXUS_USER:-admin}"
NEXUS_PASS="${NEXUS_PASS:-}"
NEXUS_DOCKER_REPO="${NEXUS_DOCKER_REPO:-openfpga}"
NEXUS_RAW_REPO="${NEXUS_RAW_REPO:-openfpga-artifacts}"

KOMODO_URL="${KOMODO_URL:-http://komodo:8080}"
KOMODO_USER="${KOMODO_USER:-admin}"
KOMODO_PASS="${KOMODO_PASS:-}"
KOMODO_DOCKER_REPO="${KOMODO_DOCKER_REPO:-openfpga-docker}"
KOMODO_RAW_REPO="${KOMODO_RAW_REPO:-openfpga-artifacts}"

wait_up() { # $1 url, $2 имя
  for i in $(seq 1 60); do
    if curl -fsS "$1" >/dev/null 2>&1; then echo "-- $2 готов (попытка $i)"; return 0; fi
    sleep 5
  done
  echo "ERROR: $2 не отвечает ($1)" >&2
  return 1
}

# ---------------- Nexus ----------------
if [ -n "$NEXUS_PASS" ]; then
  echo "== Nexus: $NEXUS_URL =="
  wait_up "${NEXUS_URL}/service/rest/v1/status" Nexus
  AUTH=(-u "${NEXUS_USER}:${NEXUS_PASS}" -fsS)
  repos() { curl "${AUTH[@]}" "${NEXUS_URL}/service/rest/v1/repositories"; }

  if repos | grep -q "\"name\" *: *\"${NEXUS_DOCKER_REPO}\""; then
    echo "-- repo ${NEXUS_DOCKER_REPO} (docker hosted) уже существует"
  else
    curl "${AUTH[@]}" -H 'Content-Type: application/json' \
      -d "{
            \"name\": \"${NEXUS_DOCKER_REPO}\",
            \"online\": true,
            \"storage\": { \"blobStoreName\": \"default\", \"strictContentTypeValidation\": true, \"writePolicy\": \"allow_once\" },
            \"docker\": { \"httpPort\": 8082, \"v1Enabled\": false, \"forceBasicAuth\": true }
          }" \
      "${NEXUS_URL}/service/rest/v1/repositories/docker/hosted" >/dev/null
    echo "++ создан docker hosted ${NEXUS_DOCKER_REPO} (connector :8082)"
  fi

  if repos | grep -q "\"name\" *: *\"${NEXUS_RAW_REPO}\""; then
    echo "-- repo ${NEXUS_RAW_REPO} (raw hosted) уже существует"
  else
    curl "${AUTH[@]}" -H 'Content-Type: application/json' \
      -d "{
            \"name\": \"${NEXUS_RAW_REPO}\",
            \"online\": true,
            \"storage\": { \"blobStoreName\": \"default\", \"strictContentTypeValidation\": true, \"writePolicy\": \"allow_once\" },
            \"raw\": { \"contentDisposition\": \"ATTACHMENT\" }
          }" \
      "${NEXUS_URL}/service/rest/v1/repositories/raw/hosted" >/dev/null
    echo "++ создан raw hosted ${NEXUS_RAW_REPO}"
  fi
else
  echo "-- Nexus пропущен (нет NEXUS_PASS)"
fi

# ---------------- Komodo (Artifactory-compatible) ----------------
if [ -n "$KOMODO_PASS" ]; then
  echo "== Komodo: $KOMODO_URL =="
  wait_up "${KOMODO_URL}/api/repositories" Komodo
  K_AUTH=(-u "${KOMODO_USER}:${KOMODO_PASS}" -fsS -H 'Content-Type: application/json')

  komodo_repo_exists() { curl "${K_AUTH[@]}" "${KOMODO_URL}/api/repositories/$1" >/dev/null 2>&1; }

  if komodo_repo_exists "${KOMODO_RAW_REPO}"; then
    echo "-- repo ${KOMODO_RAW_REPO} (generic) уже существует"
  else
    curl "${K_AUTH[@]}" -X PUT -d '{"rclass":"local","packageType":"generic","handleReleases":true,"handleSnapshots":false}' \
      "${KOMODO_URL}/api/repositories/${KOMODO_RAW_REPO}" >/dev/null
    echo "++ создан generic repo ${KOMODO_RAW_REPO}"
  fi

  if komodo_repo_exists "${KOMODO_DOCKER_REPO}"; then
    echo "-- repo ${KOMODO_DOCKER_REPO} (docker) уже существует"
  else
    curl "${K_AUTH[@]}" -X PUT -d '{"rclass":"local","packageType":"docker","handleReleases":true,"handleSnapshots":false}' \
      "${KOMODO_URL}/api/repositories/${KOMODO_DOCKER_REPO}" >/dev/null
    echo "++ создан docker repo ${KOMODO_DOCKER_REPO}"
  fi
else
  echo "-- Komodo пропущен (нет KOMODO_PASS)"
fi

echo "== Готово. Docker: Nexus :8082 / Komodo :8080/<repo>; raw: Nexus и Komodo =="
