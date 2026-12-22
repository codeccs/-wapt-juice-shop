#!/usr/bin/env bash
# Ejecuta las 10 PoC en orden
cd "$(dirname "$0")"; fallos=0
bash -c 'source ./lib.sh' comprobar || exit 1     # espera una sola vez
for f in [0-9][0-9]-*.sh; do echo "=== $f"; bash "$f" || fallos=$((fallos+1)); echo; done
echo "PoC con error: $fallos"; exit "$fallos"
