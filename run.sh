#!/usr/bin/env bash
set -Eeuo pipefail
umask 077
WORK="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$WORK/config.env"
mkdir -p "$WORK/out" "$WORK/backups" "$WORK/logs"
LOG="$WORK/logs/run.log"
STAMP="$(date +%Y%m%d_%H%M%S)"

log() { printf '%s [%s] %s\n' "$(date -Is)" "$1" "$2" >> "$LOG"; }

trap 'rc=$?; log ERROR "exit=$rc"; exit "$rc"' ERR

db_query() {
  "$CLIENT" --defaults-file="$AUTH" --batch --raw --skip-column-names --database="$DB" --execute="$1"
}

dump_db() {
  "$DUMP" --defaults-file="$AUTH" --single-transaction --default-character-set=utf8mb4 --result-file="$1" "$DB"
}

run_task() {
  file="$WORK/backups/${DB}_schema_${STAMP}.sql"
  started_ms="$(date +%s%3N)"
  "$DUMP" --defaults-file="$AUTH" --no-data --result-file="$file" "$DB"
  test -s "$file"
  size_bytes="$(stat -c %s "$file")"
  elapsed_ms=$(( $(date +%s%3N) - started_ms ))
  log INFO "schema_only=$file bytes=$size_bytes elapsed_ms=$elapsed_ms"
}

log INFO "START db=$DB"
run_task
log INFO "END result=OK"
exit 0
