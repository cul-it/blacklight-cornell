#!/bin/bash
echo "**************** environment ****************"
echo "starting RUBYVERSION: $RUBYVERSION"

# Define variables
RUBYVERSION="ruby-3.2.2"
export RUBYVERSION="$RUBYVERSION"
uuid=$(uuidgen)
DEBUG_USER="ditester${uuid}@example.edu"
export OPENSSL_CONF=/dev/null
export GEM_HOME="/usr/local/rvm/gems/$RUBYVERSION"
export GEM_PATH="/usr/local/rvm/gems/$RUBYVERSION:/usr/local/rvm/gems/$RUBYVERSION@global"
export RAILS_ENV=test
export WD_CHROME_PATH='/usr/bin/chromium'
export ENV_FILE_S3="${ENV_FILE_S3:-s3://container-discovery/container_env_latest_test}"

# Update PATH
#PATH="/opt/rh/devtoolset-10/root/usr/bin:$PATH"
PATH="/usr/bin/chromium:/usr/lib64/chromium-browser/:/opt/rh/devtoolset-10/root/usr/bin:$PATH"
PATH="/usr/local/bin:$PWD/bin:$PATH"
PATH=$PWD/bin:$PATH
PATH=$GEM_HOME/bin:$PWD/bin:/usr/local/bin:$PATH

# Source RVM
source /etc/profile.d/rvm.sh

# Use specific Ruby version
rvm use "$RUBYVERSION"

# Download a copy of the test env file from S3 to the given path, or stop the build
fetch_env_file() {
  aws s3 cp "${ENV_FILE_S3}" "$1" || { echo "Could not download ${ENV_FILE_S3}"; exit 1; }
}

# Copy environment file
fetch_env_file .env

# Add DEBUG_USER to environment file
echo "DEBUG_USER=${DEBUG_USER}" >>.env

# Print debug information
git rev-parse --abbrev-ref HEAD
echo "JENKINS_HOME: $JENKINS_HOME"
echo "Ruby: $RUBYVERSION"
echo "PATH is:$PATH"

echo "Xvfb DISPLAY value is $DISPLAY"
echo "Diligent Tester: $DEBUG_USER"
