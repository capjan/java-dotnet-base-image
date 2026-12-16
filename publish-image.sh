#!/bin/zsh

# make all requests to unset environment variables an error
set -eu
set -o pipefail

printf '%s' "${DOCKER_ACCESS_TOKEN:?Missing Docker access token}" | docker login --username "${DOCKER_USER:?Missing Docker username}" --password-stdin
docker push "$DOCKER_USER/java-dotnet-base"
