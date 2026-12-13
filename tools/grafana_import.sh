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
LOKI_URL="${LOKI_URL:-http://loki:3100}"
TEMPO_URL="${TEMPO_URL:-http://tempo:3200}"

AUTH=(-u "${GRAFANA_ADMIN_USER}:${GRAFANA_ADMIN_PASSWORD}" -fsS -H 'Content-Type: application/json')

upsert_datasource() { # $1 uid, $2 json
  local uid="$1" payload="$2"
  if curl "${AUTH[@]}" -X POST -d "$payload" "${GRAFANA_URL}/api/datasources" >/dev/null 2>&1; then
    echo "++ datasource ${uid} импортирован"
  elif curl "${AUTH[@]}" -X PUT -d "$payload" "${GRAFANA_URL}/api/datasources/uid/${uid}" >/dev/null 2>&1; then
    echo "++ datasource ${uid} обновлён"
  else
    echo "ERROR: datasource ${uid}" >&2
    exit 1
  fi
}

for i in $(seq 1 60); do
  if curl -fsS "${GRAFANA_URL}/api/health" >/dev/null 2>&1; then break; fi
  [ "$i" -eq 60 ] && { echo "ERROR: Grafana не отвечает" >&2; exit 1; }
  sleep 5
done

# Datasources (uid фиксированы — их ждут панели дашборда).
upsert_datasource prometheus "{
  \"name\": \"Prometheus\",
  \"type\": \"prometheus\",
  \"uid\": \"prometheus\",
  \"access\": \"proxy\",
  \"url\": \"${PROMETHEUS_URL}\",
  \"isDefault\": true
}"

upsert_datasource loki "{
  \"name\": \"Loki\",
  \"type\": \"loki\",
  \"uid\": \"loki\",
  \"access\": \"proxy\",
  \"url\": \"${LOKI_URL}\",
  \"jsonData\": {
    \"derivedFields\": [{
      \"name\": \"TraceID\",
      \"matcherRegex\": \"trace_id=([a-f0-9]+)\",
      \"url\": \"\${__value.raw}\",
      \"datasourceUid\": \"tempo\"
    }]
  }
}"

upsert_datasource tempo "{
  \"name\": \"Tempo\",
  \"type\": \"tempo\",
  \"uid\": \"tempo\",
  \"access\": \"proxy\",
  \"url\": \"${TEMPO_URL}\",
  \"jsonData\": {
    \"tracesToLogsV2\": {
      \"datasourceUid\": \"loki\",
      \"spanStartTimeShift\": \"1h\",
      \"spanEndTimeShift\": \"1h\",
      \"filterByTraceID\": true,
      \"filterBySpanID\": false,
      \"customQuery\": false,
      \"query\": \"{container=~\\\".+\\\"} |~ \\\"\${__span.traceId}\\\"\"
    },
    \"serviceMap\": { \"datasourceUid\": \"prometheus\" },
    \"nodeGraph\": { \"enabled\": true },
    \"lokiSearch\": { \"datasourceUid\": \"loki\" }
  }
}"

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
