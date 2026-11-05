#!/bin/sh
# Start Jupyter Notebook so it is reachable from the host browser
exec jupyter notebook \
  --ip=0.0.0.0 \
  --port=8888 \
  --no-browser \
  --notebook-dir=/work \
  "$@"
