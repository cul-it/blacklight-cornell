#!/bin/bash
echo ""
echo "*********************************************************************************"
echo "Running RSpec tests in container"
echo "*********************************************************************************"
source jenkins/environment.sh

cp /cul/data/jenkins/environments/blacklight-cornell-b3.env container_env_test.env

export COVERAGE=on
export RAILS_ENV_FILE=./container_env_test.env
export COVERAGE_PATH=${JENKINS_WORKSPACE}/blacklight-cornell/coverage
export DOCKER_UID=$(id -u)
export DOCKER_GID=$(id -g)

mkdir -p ${COVERAGE_PATH}
project_name="container-discovery-test-${TEST_ID}"
echo "RSpec tests for ${project_name}"

# Show which commit the image was built from, so a mismatch with this build's
# commit is visible in the console log.
image="container-discovery-test:${TEST_ID:-latest}"
image_commit=$(docker image inspect "${image}" --format '{{range .Config.Env}}{{println .}}{{end}}' 2>/dev/null | sed -n 's/^APP_VERSION=//p')
echo "RSpec image: ${image}, built from commit: ${image_commit:-unknown}, this build's commit: ${GIT_COMMIT:-unknown}"
if [ -n "${GIT_COMMIT}" ] && [ -n "${image_commit}" ] && [ "${image_commit}" != "${GIT_COMMIT}" ]; then
  echo "WARNING: RSpec image was built from a different commit than this build."
fi
export USE_RSPEC=1
docker compose -p $project_name -f docker-compose-test.yaml up --exit-code-from webapp
EXIT_CODE=$?
docker compose -p $project_name -f docker-compose-test.yaml down --volumes --remove-orphans
exit $EXIT_CODE
