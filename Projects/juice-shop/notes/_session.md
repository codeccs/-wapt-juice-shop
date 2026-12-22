# Session log — juice-shop

Registro rodante para runs largos (sobrevive a la compactación de contexto).
Añade entradas con marca de tiempo; no borres las anteriores.

## Estado
- Objetivo: http://localhost:3000 (v20.5.0)
- Cuentas de prueba: creadas (ver creds.md)

## Bitácora
- 2026-12-22 — Findings validados, registrados en Caido e informe en `reports/`.
- 2026-12-22 — 10 ejercicios resueltos (11 retos), con PoC en `findings/poc/`.
  Pendiente: 4 leads sin probar y la segunda mitad de `jwt-forge` e `idor-basket`.
- 2026-12-22 — Revisión de código v20.5.0 (sin instancia activa): 8 leads abiertos
  en `leads/`, ninguno confirmado. Ver `notes/source-review-v20.5.0.md`.
- (inicio) — Workspace inicializado. Siguiente: levantar Juice Shop, crear cuentas
  A y B, correr `start-target`, y volcar `/api/challenges` a recon/.
