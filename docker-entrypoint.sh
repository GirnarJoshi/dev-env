#!/bin/sh

umask 000

cd /work
pwd
echo "hi from entrypoint"

exec "$@"
