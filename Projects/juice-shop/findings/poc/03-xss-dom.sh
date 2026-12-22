#!/usr/bin/env bash
# DOM XSS en la búsqueda (necesita Chromium y Node 22)
source "$(dirname "$0")/lib.sh"
PROXY="$PROXY" node "$AQUI/03-xss-dom.mjs"
reto "DOM XSS"
