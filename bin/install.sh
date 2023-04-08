#!/bin/bash

thisdir=$(realpath $(dirname $0))

if [ -f moodle-docker.env ];
then
  . moodle-docker.env
else
    echo "missing moodle-docker.env file"
    exit 1
fi

# Initialize Moodle database for manual testing
"$thisdir"/moodle-docker-compose exec webserver \
    php admin/cli/install_database.php \
    --agree-license \
    --fullname="Docker ${MOODLE_DOCKER_MOODLE_VERSION} moodle" \
    --shortname="docker_${MOODLE_DOCKER_MOODLE_VERSION}_moodle" \
    --summary="Docker ${MOODLE_DOCKER_MOODLE_VERSION} moodle site" \
    --adminpass="${MOODLE_DOCKER_ADMIN_PASSWORD}" \
    --adminemail="${MOODLE_DOCKER_ADMIN_EMAIL}"

