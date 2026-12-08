#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
git pull --ff-only
./hp200lx-lcd/compile-icons.sh
echo "Updated HP 200LX LCD icon theme."
