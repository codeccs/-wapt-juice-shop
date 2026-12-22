# WAPT: hackbot para OWASP Juice Shop

Workspace de Claude Code para practicar seguridad web **autorizada** contra una
instancia local de **OWASP Juice Shop v20.5.0**. Incluye 10 ejercicios resueltos que
puedes reproducir paso a paso.

> **Contiene las soluciones.** Si quieres intentarlo antes por tu cuenta, no abras
> `Projects/juice-shop/findings/`, `leads/`, `notes/` ni `reports/`.

> **Uso legal.** Todo apunta solo a `http://localhost:3000`. Usar estas técnicas contra
> sistemas sin autorización es ilegal.

## Los 10 ejercicios

| # | Ejercicio | Clase | Reto en Juice Shop |
|---|---|---|---|
| 01 | [Entrar como administrador sin contraseña](Projects/juice-shop/findings/01-sqli-login.md) | SQLi | Login Admin |
| 02 | [Leer el esquema de la base de datos](Projects/juice-shop/findings/02-sqli-search.md) | SQLi UNION | Database Schema |
| 03 | [Ejecutar JavaScript desde la búsqueda](Projects/juice-shop/findings/03-xss-dom.md) | DOM XSS | DOM XSS |
| 04 | [Ver la cesta de otro usuario](Projects/juice-shop/findings/04-idor-basket.md) | IDOR | View Basket |
| 05 | [Falsificar un token sin firma](Projects/juice-shop/findings/05-jwt-none.md) | JWT | Unsigned JWT |
| 06 | [Registrarse como administrador](Projects/juice-shop/findings/06-mass-assignment.md) | Mass assignment | Admin Registration |
| 07 | [Evitar la lista blanca de redirección](Projects/juice-shop/findings/07-open-redirect.md) | Open redirect | Allowlist Bypass |
| 08 | [Descargar un archivo bloqueado](Projects/juice-shop/findings/08-null-byte.md) | Null byte | Poison Null Byte |
| 09 | [Conseguir la membresía sin pagar](Projects/juice-shop/findings/09-deluxe-sin-pago.md) | Lógica de negocio | Deluxe Fraud |
| 10 | [Modificar varias reseñas a la vez](Projects/juice-shop/findings/10-nosqli-reviews.md) | NoSQLi | NoSQL Manipulation |

El 08 resuelve también "Forgotten Developer Backup": 11 retos en total.

---

## Paso a paso

Probado en Kali Linux. Para reproducir los ejercicios **no** necesitas Claude Code ni
Caido: son opcionales (pasos 6 y 7).

### 1. Instala los requisitos

```bash
sudo apt update
sudo apt install -y git curl jq ripgrep python3 docker.io chromium
sudo systemctl start docker
node --version
```

Node debe ser **22.18 o superior**. Si no lo tienes, instálalo desde
https://nodejs.org o con `nvm install 22`.

### 2. Descarga el repositorio

```bash
git clone https://github.com/codeccs/-wapt-juice-shop.git wapt-juice-shop
cd wapt-juice-shop
```

Escribe el nombre final (`wapt-juice-shop`): el del repositorio empieza por guion y
`cd` lo confundiría con una opción.

### 3. Arranca Juice Shop, solo en tu equipo

```bash
sudo docker run --rm --name juice-shop -p 127.0.0.1:3000:3000 bkimminich/juice-shop:v20.5.0
```

- Espera a ver `Server listening on port 3000` y **deja esta terminal abierta**.
- No quites `127.0.0.1:`; sin él, otros equipos de tu red podrían entrar.
- Usa `v20.5.0`: en otras versiones los ejercicios pueden comportarse distinto.

### 4. Comprueba que funciona

En **otra terminal**, dentro de `wapt-juice-shop`:

```bash
curl -s http://localhost:3000/rest/admin/application-version
ss -ltn | grep ':3000'
```

El primero debe responder `{"version":"20.5.0"}`. El segundo debe mostrar únicamente
`127.0.0.1:3000`.

### 5. Reproduce los ejercicios

De uno en uno (recomendado):

```bash
bash Projects/juice-shop/findings/poc/01-sqli-login.sh
```

Salida esperada:

```text
CONTROL ' OR 1=2-- -> 401
ATAQUE  ' OR 1=1-- -> 200
SESION  id=1 email=admin@juice-sh.op role=admin
RETO Login Admin: RESUELTO
```

Los diez seguidos (menos de un minuto):

```bash
bash Projects/juice-shop/findings/poc/resolver-todo.sh
```

Debe terminar en `PoC con error: 0`.

**Cómo estudiar cada ejercicio**

1. Lee el `.md`: explica el fallo, el payload y por qué funciona.
2. Abre su script en `findings/poc/` y mira qué petición envía.
3. Compara la línea **CONTROL** (no debe funcionar) con **ATAQUE** (sí funciona). Esa
   diferencia es la prueba.
4. Hazlo tú a mano: en el navegador, con `curl` o en Caido.
5. Mira tu progreso en http://localhost:3000/#/score-board

### 6. Opcional: ver el tráfico en Caido

Con Caido abierto en el puerto 8080:

```bash
PROXY=http://127.0.0.1:8080 bash Projects/juice-shop/findings/poc/01-sqli-login.sh
```

Filtra el historial con `req.raw.cont:"wapt-01"` y cambia el número según el ejercicio.

### 7. Opcional: usar el hackbot

Necesita Claude Code con cuenta propia. La configuración, incluido el MCP de Caido,
está en [INSTALL.md](INSTALL.md). Desde la raíz del repositorio:

```bash
claude
```

Por ejemplo: *"Explícame el ejercicio 04 y ayúdame a reproducirlo a mano"*.

### 8. Termina

Pulsa `Ctrl+C` en la terminal de Juice Shop o ejecuta `sudo docker stop juice-shop`. Se
borran las cuentas y el progreso: la próxima vez empiezas de cero.

---

## Problemas frecuentes

| Mensaje o síntoma | Solución |
|---|---|
| `Esperando a Juice Shop` | Aún está arrancando; el script espera hasta 60 segundos |
| `Juice Shop no responde` | El contenedor no está arrancado: vuelve al paso 3 |
| `Versión X detectada` | Arranca la imagen `v20.5.0` |
| `permission denied` en Docker | Usa `sudo` |
| `port is already allocated` | Otro programa usa el puerto 3000: ciérralo |
| El nombre `juice-shop` ya está en uso | `sudo docker stop juice-shop` y repite el paso 3 |
| El ejercicio 03 no encuentra Chromium | `CHROMIUM=google-chrome bash Projects/juice-shop/findings/poc/03-xss-dom.sh` |
| `WebSocket is not defined` o `Unknown file extension ".ts"` | Actualiza Node a 22.18 o superior |

## Contenido

```
├── INSTALL.md                  instalación completa, con Claude Code y Caido
├── .claude/
│   ├── CLAUDE.md               reglas de enfrentamiento
│   ├── hooks/scope_guard.py    bloquea destinos que no sean localhost:3000
│   ├── skills/<clase>/         metodología + references/payloads.md
│   ├── agents/                 validator y exploit-builder
│   └── templates/              note, lead, finding, report, primitive
├── primitives/                 técnicas reutilizables (node primitives/search.ts jwt)
└── Projects/juice-shop/
    ├── scope.md, creds.md      alcance y cuentas de prueba
    ├── leads/                  hipótesis; varias siguen sin probar
    ├── findings/               ejercicios, poc/ y evidencia/
    └── reports/                informe final
```

Solo los 10 ejercicios están verificados. Los demás payloads y los leads abiertos son
material de práctica sin ejecutar.

## Créditos

- Diseño inspirado en https://chndlrx.com/posts/how-to-build-ai-hackbots/
- Laboratorio: [OWASP Juice Shop](https://owasp.org/www-project-juice-shop/)
