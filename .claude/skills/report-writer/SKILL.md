---
name: report-writer
description: Convierte findings validados en un informe listo para entregar/documentar, siguiendo templates/report.md. Corre el validator antes.
---

# report-writer

## Precondición

Cada finding a incluir debe estar **validado** (pasó por el agente `validator`
con VERDICT: VALID). Si no, córrelo primero o exclúyelo.

## Pasos

1. Reúne los `findings/*.md` con VERDICT: VALID.
2. Carga `templates/report.md`.
3. Rellena la tabla resumen (título, clase, OWASP, severidad, reto).
4. Por cada hallazgo: descripción, impacto, pasos con evidencia (IDs de Caido),
   ruta a la PoC, remediación y el veredicto del validator.
5. Añade el **apéndice didáctico** (para uso en clase): por qué funciona
   cada vector y cómo se defiende.
6. Escribe en `Projects/<target>/reports/report-<fecha>.md`.

## Estilo

Tercera persona, técnico, sin floritura. Severidad calibrada (ver CLAUDE.md §5).
Relaciona cada hallazgo con su categoría OWASP y el reto de Juice Shop si aplica.
