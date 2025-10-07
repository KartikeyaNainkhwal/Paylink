#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   DOCKERHUB_USER=kartiscoding ./scripts/push.sh 1.0.0
# or
#   ./scripts/push.sh 1.0.0 paylink_frontend-prod:latest paylink_backend:latest

USER=${DOCKERHUB_USER:-kartiscoding}
TAG=${1:-1.0.0}
FRONT_LOCAL=${2:-paylink_frontend-prod:latest}
BACK_LOCAL=${3:-paylink_backend:latest}

FRONT_REMOTE="$USER/paylink-frontend:$TAG"
BACK_REMOTE="$USER/paylink-backend:$TAG"

echo "Using Docker Hub user: $USER"

echo "Ensure you're logged in (if not, run: docker login)
"

# Tag if remote tag doesn't already exist locally
if ! docker images --format '{{.Repository}}:{{.Tag}}' | grep -q "^$FRONT_REMOTE$"; then
  echo "Tagging $FRONT_LOCAL -> $FRONT_REMOTE"
  docker tag "$FRONT_LOCAL" "$FRONT_REMOTE"
else
  echo "$FRONT_REMOTE already exists locally"
fi

if ! docker images --format '{{.Repository}}:{{.Tag}}' | grep -q "^$BACK_REMOTE$"; then
  echo "Tagging $BACK_LOCAL -> $BACK_REMOTE"
  docker tag "$BACK_LOCAL" "$BACK_REMOTE"
else
  echo "$BACK_REMOTE already exists locally"
fi

# Push
echo "Pushing $FRONT_REMOTE..."
docker push "$FRONT_REMOTE"

echo "Pushing $BACK_REMOTE..."
docker push "$BACK_REMOTE"

echo "Push complete. Check https://hub.docker.com/r/$USER/paylink-frontend/tags and https://hub.docker.com/r/$USER/paylink-backend/tags"
