#!/usr/bin/env sh
set -eu
VERSION="${1:-2.4.0-rc1}"
docker build --label "org.opencontainers.image.version=$VERSION" -t "release-certification-demo:$VERSION" .

