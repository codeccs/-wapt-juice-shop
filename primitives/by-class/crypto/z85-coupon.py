#!/usr/bin/env python3
"""Genera un cupón de Juice Shop: z85("MMMYY-NN"). Uso: z85-coupon.py <10-99>"""
import sys
from datetime import date

ALFABETO = ("0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
            ".-:+=^!/*?&<>()[]{}@%$#")
MESES = "JAN FEB MAR APR MAY JUN JUL AUG SEP OCT NOV DEC".split()


def z85(datos: bytes) -> str:
    if len(datos) % 4:
        raise ValueError("Z85 exige longitud múltiplo de 4")
    salida = ""
    for i in range(0, len(datos), 4):
        n = int.from_bytes(datos[i:i + 4], "big")
        salida += "".join(ALFABETO[n // 85 ** p % 85] for p in range(4, -1, -1))
    return salida


if __name__ == "__main__":
    if len(sys.argv) != 2 or not sys.argv[1].isdigit() or not 10 <= int(sys.argv[1]) <= 99:
        sys.exit(__doc__)
    hoy = date.today()
    print(z85(f"{MESES[hoy.month - 1]}{hoy:%y}-{sys.argv[1]}".encode()))
