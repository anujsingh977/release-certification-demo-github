#!/usr/bin/env sh
set -eu
test "${CONFIRM_ROLLBACK:-}" = "YES" || { echo "Set CONFIRM_ROLLBACK=YES for disposable staging only" >&2; exit 2; }
DB_PASSWORD="${DB_PASSWORD:-Disposable_CI_Only_2026!}"
for file in database/rollback/U003__remove_order_reference.sql database/rollback/U002__remove_customer_status.sql; do
  docker compose exec -T db /opt/mssql-tools18/bin/sqlcmd -C -S localhost -U sa -P "$DB_PASSWORD" -b -i "/work/$file"
done

