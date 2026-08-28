# Technical rollback procedure

Rollback is authorized only by the release manager after a documented trigger.

1. Capture the failed release version, logs, test evidence, and database schema version.
2. Set `CONFIRM_ROLLBACK=YES` and run `scripts/rollback.sh` in the disposable staging environment.
3. Apply `database/rollback/U003__remove_order_reference.sql` and then `U002__remove_customer_status.sql`.
4. Deploy application version `2.3.5`.
5. Run `database/validation/post_rollback_checks.sql`.
6. Confirm `/health`, customer lookup, and order creation.
7. Record elapsed time against the 30-minute limit.

Expected target state: application 2.3.5 and database schema version 1.

