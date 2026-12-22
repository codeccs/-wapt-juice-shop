# Instalación

Todos los comandos se ejecutan **desde la raíz de este workspace** (la carpeta que
contiene `README.md` y `.claude/`). Puede estar en cualquier ruta.

## 1. Requisitos
| Herramienta | Para qué | Comprobar |
|---|---|---|
| Claude Code, con cuenta propia | el agente | `claude --version` |
| Node 22.18 o superior | `primitives/search.ts` y scripts JWT | `node --version` |
| `jq`, `rg` (ripgrep), `curl`, Python 3 | peticiones y análisis | `jq --version; rg --version` |
| Docker | ejecutar Juice Shop | `docker --version` |
| Caido 0.57 o superior | proxy y evidencia | abrir la aplicación |

- Claude Code: https://code.claude.com/docs
- Node: https://nodejs.org (o `nvm install 22`)
- En Kali/Debian: `sudo apt install jq ripgrep curl python3 docker.io`
- Caido: https://caido.io/download

## 2. Juice Shop, versión fija
```bash
docker run --rm --name juice-shop -p 127.0.0.1:3000:3000 bkimminich/juice-shop:v20.5.0
```
- Usa siempre `v20.5.0`: el comportamiento cambia entre versiones.
- **Solo tu equipo puede acceder.** `127.0.0.1:` impide que otros equipos de la red
  lleguen a una app vulnerable. Nunca uses `-p 3000:3000`: la publica en toda la red.
- Si Docker responde `permission denied`, antepón `sudo`.
- Con `--rm`, al parar el contenedor se pierden cuentas y progreso.

El primer arranque descarga la imagen. Déjalo abierto y espera a ver
`Server listening on port 3000`; después, usa **otra terminal**.

Comprobación (debe responder `20.5.0`):
```bash
curl -s http://localhost:3000/rest/admin/application-version | jq -r .version
```

Comprueba que **solo** escucha en tu equipo:
```bash
ss -ltn | grep ':3000'
```
Debe aparecer únicamente `127.0.0.1:3000`. Si ves `0.0.0.0:3000`, `*:3000` o
`[::]:3000`, está expuesta: párala y vuelve a arrancarla con el comando de arriba.
```bash
docker stop juice-shop
```
Si la arrancaste sin nombre, búscala con `docker ps` y usa su ID.

## 3. Caido y su MCP
La conexión se configura en cada equipo; no viene en esta carpeta.

1. Abre Caido, inicia sesión y crea un proyecto. Debe escuchar solo en
   `127.0.0.1` (por defecto, puerto 8080), nunca en `0.0.0.0`; si usas otro puerto, cámbialo abajo.
2. Instala `caido-mcp-server` (proyecto de terceros, licencia MIT) descargando el
   binario de https://github.com/c0tton-fluff/caido-mcp-server/releases y déjalo en
   una carpeta de tu `PATH`.
3. Autentícate y regístralo:
```bash
CAIDO_URL=http://127.0.0.1:8080 caido-mcp-server login
claude mcp add --env CAIDO_URL=http://127.0.0.1:8080 --scope user caido -- caido-mcp-server serve
```
4. Abre Claude Code y ejecuta `/mcp`: `caido` debe aparecer conectado.

El token queda en tu carpeta personal. No lo copies a este workspace ni lo
compartas. Sin Caido se puede trabajar con `curl`, pero sin IDs como evidencia.

## 4. Primera ejecución
```bash
node primitives/search.ts      # debe listar las primitivas
claude
```
Pide: *"usa start-target para juice-shop en http://localhost:3000"*.

## Problemas frecuentes
| Síntoma | Causa probable |
|---|---|
| `Unknown file extension ".ts"` | Node anterior a 22.18 |
| `caido` desconectado | Caido cerrado, puerto distinto o sesión caducada: repite `login` |
| Puerto 3000 ocupado | para el otro servicio; `scope.md` solo autoriza `localhost:3000` |
| Un reto no se puede resolver | puede estar desactivado en Docker: mira `disabledEnv` en `/api/challenges` |
