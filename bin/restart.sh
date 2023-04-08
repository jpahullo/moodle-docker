#/bin/bash

thisdir=$(realpath $(dirname $0))

"$thisdir"/destroy.sh
"$thisdir"/start.sh

