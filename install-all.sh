#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
"$script_dir/scripts/install-portable-wine"
"$script_dir/scripts/install-portable-lutris"

echo
echo "Portable Wine and Lutris installed."

