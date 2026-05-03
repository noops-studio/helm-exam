#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_DIR="$SCRIPT_DIR/uptime-kuma"
DOCKER_USER="${DOCKER_USER:-snoopa}"
IMAGE_NAME="${IMAGE_NAME:-uptime-kuma}"
IMAGE_TAG="${IMAGE_TAG:-1}"
REMOTE_IMAGE="${DOCKER_USER}/${IMAGE_NAME}:${IMAGE_TAG}"

cd "$APP_DIR"

echo ">> npm install"
npm install

echo ">> npm run build"
npm run build

echo ">> docker build -t ${REMOTE_IMAGE} (rootless)"
docker build \
  -t "${REMOTE_IMAGE}" \
  -f docker/dockerfile \
  --target rootless \
  .

echo ">> docker push ${REMOTE_IMAGE}"
docker push "${REMOTE_IMAGE}"

echo ">> done: ${REMOTE_IMAGE}"
