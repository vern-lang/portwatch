#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bin="$here/portwatch-extreme"
if [[ ! -x "$bin" || "$here/main.vern" -nt "$bin" || "$here/ports_proc.vern" -nt "$bin" || "$here/x11_ffi.vern" -nt "$bin" ]]; then
    vern build --release "$here/main.vern" -o "$bin"
fi
export VERN_PROCS=1
exec "$bin" "$@"
