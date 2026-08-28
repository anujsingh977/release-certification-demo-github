#!/usr/bin/env sh
set -eu
DB_PASSWORD="${DB_PASSWORD:-Disposable_CI_Only_2026!}"
SQLCMD="/opt/mssql-tools18/bin/sqlcmd"
for file in database/migrations/*.sql database/seed/realistic_test_data.sql database/seed/post_migration_reference_data.sql; do
  docker compose exec -T db "$SQLCMD" -C -S localhost -U sa -P "$DB_PASSWORD" -b -i "/work/$file"
done

