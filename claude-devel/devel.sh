#!/bin/sh
set -eu
user=$(id -u -n)
exec docker run -it --rm -u "${user}" \
    --name "claude-devel-dev" \
    --hostname claude-devel-dev.debian.local \
    -e "TERM=${TERM}" \
    -v "${HOME}/Utils:/home/${user}/utils" \
    jrmsdev/claude-devel
