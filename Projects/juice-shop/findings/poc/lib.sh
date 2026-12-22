#!/usr/bin/env bash
# Funciones comunes de las PoC. Objetivo ÚNICO: Juice Shop local.
# Uso con Caido:  PROXY=http://127.0.0.1:8080 bash 01-....sh
set -euo pipefail
BASE=http://localhost:3000          # no cambiar: es el único host en alcance
PROXY=${PROXY:-}
AQUI=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
EJ=${EJ:-wapt-$(basename "$0" | cut -c1-2)}
J='Content-Type: application/json'

# Cuentas de laboratorio (creds.md)
EMAIL_A=test-a@lab.local; PASS_A='Passw0rd!A'
EMAIL_B=test-b@lab.local; PASS_B='Passw0rd!B'

req(){ curl -s -m 20 ${PROXY:+-x "$PROXY" --noproxy ''} -H "X-WAPT: $EJ" "$@"; }
codigo(){ req -o /dev/null -w '%{http_code}' "$@"; }
registrar(){ req "$BASE/api/Users" -H "$J" -d "$(jq -n --arg e "$1" --arg p "$2" '{email:$e,password:$p,passwordRepeat:$p}')" >/dev/null; }
login(){ req "$BASE/rest/user/login" -H "$J" -d "$(jq -n --arg e "$1" --arg p "$2" '{email:$e,password:$p}')"; }
# Devuelve el JSON de sesión; crea la cuenta si aún no existe
sesion(){ local r; r=$(login "$1" "$2"); jq -e .authentication >/dev/null 2>&1 <<<"$r" || { registrar "$1" "$2"; r=$(login "$1" "$2"); }; echo "$r"; }
token(){ jq -r .authentication.token; }
claims(){ node -e 'const d=JSON.parse(Buffer.from(process.argv[1].split(".")[1],"base64url")).data;console.log(`id=${d.id} email=${d.email} role=${d.role}`)' "$1"; }
reto(){ sleep 1; req "$BASE/api/Challenges" | jq -r --arg n "$1" '.data[]|select(.name==$n)|"RETO \(.name): \(if .solved then "RESUELTO" else "pendiente" end)"'; }

# Juice Shop tarda un poco en arrancar: espera hasta ESPERA segundos
version(){ req "$BASE/rest/admin/application-version" 2>/dev/null | jq -r .version 2>/dev/null || true; }
fin=$((SECONDS + ${ESPERA:-60})); V=$(version)
[ -n "$V" ] || echo "Esperando a Juice Shop en $BASE ..." >&2
while [ -z "$V" ] && [ $SECONDS -lt $fin ]; do sleep 2; V=$(version); done
[ -n "$V" ] || { echo "Juice Shop no responde en $BASE. ¿Está arrancado el contenedor? (ver INSTALL.md)"; exit 1; }
[ "$V" = 20.5.0 ] || { echo "Versión $V detectada; estas PoC son para v20.5.0 (ver INSTALL.md)"; exit 1; }
