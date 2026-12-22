# Patrones — js-analysis

```bash
BASE=http://localhost:3000; mkdir -p recon/js
curl -s "$BASE/" | rg -o '(?:src|href)="([^"]+\.js)"' -r '$1' | sort -u | while read -r f; do
  curl -s "$BASE/${f#/}" -o "recon/js/$(basename "$f")"
done
```

| Busca | Comando |
|---|---|
| Endpoints | `rg -oNI '/(?:rest\|api\|b2b)/[A-Za-z0-9/_-]+' recon/js \| sort -u` |
| Rutas SPA | `rg -oNI 'path:\s*"[^"]*"' recon/js \| sort -u` |
| Sinks | `rg -oNI '.{40}(?:bypassSecurityTrust\w+\|innerHTML).{40}' recon/js` |
| Secretos | `rg -oNIi '.{30}(?:api_?key\|secret\|password)["'"'"':= ]+.{40}' recon/js` |
| Source maps | `rg -oNI 'sourceMappingURL=\S+' recon/js` |

En las celdas, `\|` es el escape de la tabla: escribe `|` al ejecutar.
