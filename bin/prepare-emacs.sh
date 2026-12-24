#!/usr/bin/env sh

if [ "$(uname -s)" = "Darwin" ]; then
    emacs_path="/Applications/Emacs.app/Contents/MacOS/Emacs"
    emacsclient_path="/Applications/Emacs.app/Contents/MacOS/bin/emacsclient"
    local_bin="$HOME/.local/bin"

    if [ -x "$emacs_path" ]; then
        mkdir -p "$local_bin"
        if [ ! -e "$local_bin/emacs" ] && [ ! -L "$local_bin/emacs" ]; then
            ln -s "$emacs_path" "$local_bin/emacs"
        fi
    fi

    if [ -x "$emacsclient_path" ]; then
        mkdir -p "$local_bin"
        if [ ! -e "$local_bin/emacsclient" ] && [ ! -L "$local_bin/emacsclient" ]; then
            ln -s "$emacsclient_path" "$local_bin/emacsclient"
        fi
    fi
fi
