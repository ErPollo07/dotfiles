#!/bin/bash
set -e   # si ferma al primo errore

SCRIPT_NAME="center-window"
SRC="$HOME/dotfiles/custom-scripts/$SCRIPT_NAME.sh"
DEST="/usr/local/bin"

sudo install -m 755 $SRC $DEST/$SCRIPT_NAME
