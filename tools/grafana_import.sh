#!/usr/bin/env bash
# ============================================================
# Импорт мониторинга в уже запущенную Grafana: datasource Prometheus +
# дашборд Memristor_FPGA (панели CI / хост / flow ofrunner).
#
# Переменные (см. .env.example):
#   GRAFANA_URL / GRAFANA_ADMIN_USER / GRAFANA_ADMIN_PASSWORD
#   PROMETHEUS_URL — url Prometheus, как его видит Grafana
#
# Использование:
#   export GRAFANA_ADMIN_PASSWORD=... && bash tools/grafana_import.sh
# ============================================================
set -euo pipefail

GRAFANA_URL="${GRAFANA_URL:-http://localhost:3000}"
GRAFANA_ADMIN_USER="${GRAFANA_ADMIN_USER:-admin}"
GRAFANA_ADMIN_PASSWORD="${GRAFANA_ADMIN_PASSWORD:?GRAFANA_ADMIN_PASSWORD не задана}"
PROMETHEUS_URL="${PROMETHEUS_URL:-http://prometheus:9090}"

AUTH=(-u "${GRAFANA_ADMIN_USER}:${GRAFANA_ADMIN_PASSWORD}" -fsS -H 'Content-Type: application/json')

for i in $(seq 1 60); do
  if curl -fsS "${GRAFANA_URL}/api/health" >/dev/null 2>&1; then break; fi
  [ "$i" -eq 60 ] && { echo "ERROR: Grafana не отвечает" >&2; exit 1; }
  sleep 5
done

# Datasource Prometheus (uid фиксирован — его ждут панели дашборда).
curl "${AUTH[@]}" -X POST -d "{
  \"name\": \"Prometheus\",
  \"type\": \"prometheus\",
  \"uid\": \"prometheus\",
  \"access\": \"proxy\",
  \"url\": \"${PROMETHEUS_URL}\",
  \"isDefault\": true
}" "${GRAFANA_URL}/api/datasources" >/dev/null 2>&1 \
  && echo "++ datasource Prometheus импортирован" \
  || echo "-- datasource уже существует — пропускаю"

# Дашборд (import/ в Grafana 8+).
DASHBOARD_JSON=$(cat "${PROJECT_ROOT:-$PWD}/monitoring/grafana/dashboards/memristor-fpga.json")
curl "${AUTH[@]}" -X POST -d "{
  \"dashboard\": ${DASHBOARD_JSON},
  \"overwrite\": true,
  \"folderUid\": \"\"
}" "${GRAFANA_URL}/api/dashboards/db" >/dev/null \
  && echo "++ дашборд Memristor_FPGA импортирован" \
  || { echo "ERROR: импорт дашборда" >&2; exit 1; }

echo "== Grafana: ${GRAFANA_URL} (дашборд Memristor_FPGA) =="
