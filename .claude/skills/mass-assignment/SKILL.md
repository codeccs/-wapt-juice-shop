---
name: mass-assignment
description: "Mass assignment: el servidor acepta campos que el cliente no debería fijar (role, isAdmin, UserId, price). Úsalo en POST/PUT/PATCH con JSON que se vuelca a un modelo ORM. En Juice Shop: POST /api/Users. OWASP A08:2021 / API3:2023."
---

# mass-assignment

## Dónde mirar en Juice Shop
`POST /api/Users`: registro autogenerado sobre el modelo `User`; acepta `role`.

## Procedimiento
1. Haz la operación legítima y guarda la **respuesta**: sus campos de más son
   candidatos.
2. Repite añadiendo **un** campo cada vez.
3. Comprueba que el valor persiste (relee el objeto) y que **tiene efecto**.
4. Carga `references/payloads.md`.

## Evidencia
Registro con el campo extra + acción que solo ese rol puede realizar.

## Falsos positivos
Que la respuesta devuelva el campo no prueba que se guardara.

## Remediación
Lista blanca de campos de entrada (DTO) y rol fijado en servidor.
