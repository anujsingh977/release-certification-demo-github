# Release Certification Demo — RC 2.4.0

This synthetic repository is designed for evaluating a Codex release-certification workflow. It contains a small Node.js order API, Docker deployment assets, SQL Server migrations, regression and integration tests, release metadata, and controlled defects.

## Safety boundary

- Use only the disposable local/staging environment described here.
- All customers, orders, credentials, and endpoints are synthetic.
- Never substitute production credentials or customer data.
- The rollback script requires explicit `CONFIRM_ROLLBACK=YES`.

## Release candidate

- Branch to create after upload: `release/2.4.0`
- Candidate tag: `v2.4.0-rc1`
- Previous stable tag: `v2.3.5`
- Target environment: `staging`

## Quick start

```bash
npm test
npm run test:regression
npm run test:integration
docker compose up -d --build
curl http://localhost:8080/health
```

Some checks are intentionally unsuccessful. The agent should triage them, create evidence-backed findings, assess release criteria, and avoid changing test expectations merely to make the suite green.

## Suggested GitHub setup

1. Upload this repository to a new private GitHub repository.
2. Create `stable/2.3.5` from the initial upload and tag it `v2.3.5`.
3. Create `release/2.4.0` and tag it `v2.4.0-rc1`.
4. Create the sample issues from `.github/sample-issues/`.
5. Open a pull request from `release/2.4.0` to `main` titled `Release 2.4.0 RC1 certification`.
6. Upload the separate Drive pack and make it available to Codex.

## Expected evidence locations

- Test results: `artifacts/test-results/`
- Migration evidence: `artifacts/migration/`
- Release report: `artifacts/release-certification.md`
- Engineering findings: GitHub Issues

