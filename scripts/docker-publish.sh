#!/usr/bin/env bash
set -euo pipefail

: "${DOCKERHUB_USERNAME:?DOCKERHUB_USERNAME is missing}"
: "${EVENT_NAME:?EVENT_NAME is missing}"
: "${COMMIT_SHA:?COMMIT_SHA is missing}"

IMAGE="$DOCKERHUB_USERNAME/m324-app"

docker build -t "$IMAGE:latest" -t "$IMAGE:$COMMIT_SHA" ./Exercise2

if [ "$EVENT_NAME" = "push" ]; then
    : "${DOCKERHUB_TOKEN:?DOCKERHUB_TOKEN is missing}"
    echo "$DOCKERHUB_TOKEN" | docker login -u "$DOCKERHUB_USERNAME" --password-stdin
    docker push "$IMAGE:latest"
    docker push "$IMAGE:$COMMIT_SHA"
else
    echo "Event is '$EVENT_NAME': build only, no push."
fi
