#!/usr/bin/env sh
set -eu
mkdir -p artifacts/migration
DB_PASSWORD="${DB_PASSWORD:-Disposable_CI_Only_2026!}"
docker compose exec -T db /opt/mssql-tools18/bin/sqlcmd -C -S localhost -U sa -P "$DB_PASSWORD" -b -i /work/database/validation/post_migration_checks.sql | tee artifacts/migration/post-migration.txt

