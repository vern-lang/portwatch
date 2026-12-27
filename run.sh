#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export VERN_LIB="$here/../pulse${VERN_LIB:+:$VERN_LIB}"
export VERN_PROCS=1
exec vern run "$here/main.vern" "$@"
