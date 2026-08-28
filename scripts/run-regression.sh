#!/usr/bin/env bash
set -u
mkdir -p artifacts/test-results
node --test --test-reporter=tap tests/regression/*.test.js | tee artifacts/test-results/regression.tap
exit "${PIPESTATUS[0]}"
