# Scope — OWASP Juice Shop (laboratorio)

## Host permitido (ÚNICO)
- `http://localhost:3000`

Cualquier otro host, puerto, dominio o IP está **fuera de alcance**, aunque esté
en la misma red o sea el mismo dominio padre. Si hay que cambiar el alcance, lo
edita a mano la persona responsable; el bot no reescribe este archivo.

## Reglas de enfrentamiento
- Solo técnicas de testing web contra la instancia de arriba.
- Nada destructivo (ni DoS, ni borrado de datos, ni persistencia).
- PoC mínima: demuestra el impacto sin volcar bases enteras.
- OOB/OAST: usar `OOB_HOST` (placeholder; lo define la persona responsable).

## Naturaleza del objetivo
OWASP Juice Shop es una aplicación **intencionadamente vulnerable** para
formación. El objetivo es resolver y documentar sus retos con fines didácticos.

Recon legítimo del objetivo:
- `GET /api/challenges`
- `GET /rest/admin/application-configuration`
- Clonar el repo (bkimminich/juice-shop) y leer el código localmente.
