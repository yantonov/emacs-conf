#!/usr/bin/env sh

if ! command -v dot >/dev/null 2>&1; then
    echo "dot was not found on PATH. Install it from https://github.com/yantonov/dot and add it to PATH." >&2
    exit 1
fi

"$(dirname "$0")/prepare-emacs.sh"

cd "$(dirname "$0")/../home"

dot link
