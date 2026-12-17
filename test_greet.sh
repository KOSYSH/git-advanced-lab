#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/greetA.sh"
result=$(greet)
test "$result" = 'Bonjour depuis feature A et B!'
printf '%s\n' "$result"
