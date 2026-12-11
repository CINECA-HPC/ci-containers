#!/usr/bin/env bash

. /opt/intel/oneapi/setvars.sh
export CC=icx
export CXX=icpx

# Avoid loader logging crashes at shutdown in oneAPI >=2025.2.
# Upstream fix: https://github.com/intel/llvm/pull/22932
export UR_LOG_LOADER="${UR_LOG_LOADER:-level:warning}"

exec "$@"
