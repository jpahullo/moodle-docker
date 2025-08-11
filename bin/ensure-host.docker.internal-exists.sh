#!/bin/bash

thisdir=$(realpath $(dirname $0))

if [ -f moodle-docker.env ];
then
  . moodle-docker.env
else
    echo "missing moodle-docker.env file"
    exit 1
fi

"$thisdir"/moodle-docker-compose exec webserver cat /etc/hosts | \
    grep "host.docker.internal"

if [ "$?" == "0" ];
then
    echo "Entry host.docker.internal already exists in /etc/hosts."
    exit 0;
fi

"$thisdir"/moodle-docker-compose cp \
  "$thisdir"/add-host.docker.internal-to-etc-hosts webserver:/tmp

"$thisdir"/moodle-docker-compose exec webserver /tmp/add-host.docker.internal-to-etc-hosts

