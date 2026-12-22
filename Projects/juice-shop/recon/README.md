# recon/

Salida cruda del reconocimiento. Con el lab levantado, desde `Projects/juice-shop/`:

```bash
BASE=http://localhost:3000
curl -s "$BASE/api/challenges" | jq . > recon/challenges.json
curl -s "$BASE/rest/admin/application-version" | jq . > recon/version.json
curl -s "$BASE/rest/admin/application-configuration" | jq . > recon/config.json
curl -s "$BASE/robots.txt" > recon/robots.txt
```

Retos que este despliegue desactiva:
```bash
jq -r '.data[] | select(.disabledEnv) | "\(.name): \(.disabledEnv)"' recon/challenges.json
```

El bundle JavaScript va en `recon/js/` (skill `js-analysis`).
