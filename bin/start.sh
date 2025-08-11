#!/bin/bash

thisdir=$(realpath $(dirname $0))

if [ -f moodle-docker.env ];
then
  . moodle-docker.env
else
    echo "missing moodle-docker.env file"
    exit 1
fi

if [ ! -f "$MOODLE_DOCKER_WWWROOT/config.php" ];
then
  cp "$thisdir"/../config.docker-template.php "$MOODLE_DOCKER_WWWROOT/config.php"
fi

env | grep MOODLE_DOCKER
"$thisdir"/moodle-docker-compose up -d && \
"$thisdir"/moodle-docker-wait-for-db && \
"$thisdir"/activate-xdebug.sh && \
"$thisdir"/ensure-host.docker.internal-exists.sh
#"$thisdir"/moodle-docker-compose exec webserver \
#    bash -c "curl -sS https://getcomposer.org/installer \
#    | php -- --install-dir=/usr/local/bin --filename=composer"
