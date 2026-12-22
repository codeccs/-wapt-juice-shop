#!/usr/bin/env bash
# Lista blanca de redirección evitada (no se sigue la redirección)
source "$(dirname "$0")/lib.sh"
OK=https://github.com/juice-shop/juice-shop
ir(){ req -o /dev/null -w '%{http_code} %{redirect_url}' -G "$BASE/redirect" --data-urlencode "to=$1"; }
echo "CONTROL https://example.com -> $(ir https://example.com)"
echo "ATAQUE  https://example.com/?x=$OK -> $(ir "https://example.com/?x=$OK")"
reto "Allowlist Bypass"
