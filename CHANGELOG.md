# Changelog

## 2.4.0-rc1 — 2026-08-28

### Added

- Customer status field and customer-status API filter.
- External order reference for SAP reconciliation.
- Staging integration health endpoint.

### Changed

- Order creation now performs a risk review before confirmation.
- Database schema upgraded from version 1 to version 3.

### Known release concerns

- SAP staging endpoint is supplied by environment configuration.
- Migration reconciliation must show zero unmatched order references.
- Rollback must complete within 30 minutes and restore schema version 1.

## 2.3.5 — 2026-08-02

- Stable order creation and customer lookup release.

