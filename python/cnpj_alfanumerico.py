# SPDX-License-Identifier: LicenseRef-MITNC-1.0
"""Validacao e calculo de DV para CNPJ Alfanumerico (Receita Federal — Modulo 11 ASCII-48)."""
from __future__ import annotations

import re

_W1 = (5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2)
_W2 = (6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2)
_CNPJ_RE = re.compile(r"^[0-9A-Z]{12}[0-9]{2}$")
_STRIP_RE = re.compile(r"[.\-/\s]")


def normalizar_cnpj(valor: str) -> str:
    return _STRIP_RE.sub("", str(valor or "")).upper()


def calcular_dv(base: str, weights: tuple[int, ...]) -> int:
    total = sum((ord(c) - 48) * w for c, w in zip(base, weights))
    rem = total % 11
    return 0 if rem < 2 else 11 - rem


def validar_cnpj_alfanumerico(valor: str) -> bool:
    s = normalizar_cnpj(valor)
    if not _CNPJ_RE.fullmatch(s) or len(set(s)) == 1:
        return False
    dv1 = calcular_dv(s[:12], _W1)
    dv2 = calcular_dv(f"{s[:12]}{dv1}", _W2)
    return s[12:] == f"{dv1}{dv2}"


def formatar_cnpj(valor: str) -> str:
    s = normalizar_cnpj(valor)
    if len(s) != 14:
        return s
    return f"{s[:2]}.{s[2:5]}.{s[5:8]}/{s[8:12]}-{s[12:]}"


if __name__ == "__main__":
    assert validar_cnpj_alfanumerico("12.ABC.345/01DE-35") is True
    assert validar_cnpj_alfanumerico("11.222.333/0001-81") is True
    assert validar_cnpj_alfanumerico("12.ABC.345/01DE-36") is False
    assert validar_cnpj_alfanumerico("00.000.000/0000-00") is False
    assert formatar_cnpj("12abc34501de35") == "12.ABC.345/01DE-35"
    print("PYTHON_CNPJ_OK")
