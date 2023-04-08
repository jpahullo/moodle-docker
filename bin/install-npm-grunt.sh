#/bin/bash

thisdir=$(realpath $(dirname $0))

if [ -f moodle-docker.env ];
then
  . moodle-docker.env
else
    echo "missing moodle-docker.env file"
    exit 1
fi

# Install nvm.
"$thisdir"/moodle-docker-compose exec webserver \
    bash -c "curl -o- \
        https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.3/install.sh \
        | bash"

"$thisdir"/moodle-docker-compose exec webserver \
    bash -c "source ~/.bashrc && nvm install && nvm use"

"$thisdir"/moodle-docker-compose exec webserver \
    bash -c "npm install --save-dev -g grunt grunt-cli"

echo "To install and run grunt for your specific plugin:"
echo "$thisdir/moodle-docker-compose exec webserver \
    bash -c \"cd mod/yourmodule && npm install --save-dev grunt grunt-cli\""
echo "Just do: mod/yourmodule\$ grunt amd"
