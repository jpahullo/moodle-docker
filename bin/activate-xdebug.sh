#!/bin/bash

thisdir=$(realpath $(dirname $0))

if [ -f moodle-docker.env ];
then
  . moodle-docker.env
else
    echo "missing moodle-docker.env file"
    exit 1
fi

# Installs xdebug into the container.
"$thisdir"/moodle-docker-compose exec webserver \
    pecl install xdebug${MOODLE_DOCKER_XDEBUG_VERSION}

conf=$(cat <<EOF
xdebug.mode = debug
xdebug.client_host = host.docker.internal
EOF
)
"$thisdir"/moodle-docker-compose exec webserver \
    bash -c "echo '$conf' >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini"

# Enable XDebug extension in Apache and restart the webserver container
"$thisdir"/moodle-docker-compose exec webserver docker-php-ext-enable xdebug
"$thisdir"/moodle-docker-compose restart webserver
