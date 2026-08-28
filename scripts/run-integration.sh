#!/usr/bin/env bash
set -u
mkdir -p artifacts/test-results
node --test --test-reporter=tap tests/integration/*.test.js | tee artifacts/test-results/integration.tap
exit "${PIPESTATUS[0]}"
