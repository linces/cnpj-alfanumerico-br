// SPDX-License-Identifier: LicenseRef-MITNC-1.0
// Validacao e calculo de DV para CNPJ Alfanumerico (Receita Federal — Modulo 11 ASCII-48).
using System;
using System.Text.RegularExpressions;

namespace ZaptVupt.Fiscal;

public static class CnpjAlfanumerico
{
    private static readonly int[] W1 = { 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2 };
    private static readonly int[] W2 = { 6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2 };
    private static readonly Regex Pattern = new(@"^[0-9A-Z]{12}[0-9]{2}$", RegexOptions.Compiled);
    private static readonly Regex AllSame = new(@"^(.)\1{13}$", RegexOptions.Compiled);

    public static string Normalizar(string valor) =>
        Regex.Replace(valor ?? string.Empty, @"[.\-/\s]", string.Empty).ToUpperInvariant();

    public static int CalcularDv(string baseStr, int[] weights)
    {
        var sum = 0;
        for (var i = 0; i < weights.Length; i++)
            sum += (baseStr[i] - 48) * weights[i];
        var rem = sum % 11;
        return rem < 2 ? 0 : 11 - rem;
    }

    public static bool Validar(string valor)
    {
        var s = Normalizar(valor);
        if (!Pattern.IsMatch(s) || AllSame.IsMatch(s)) return false;
        var base12 = s.Substring(0, 12);
        var dv1 = CalcularDv(base12, W1);
        var dv2 = CalcularDv(base12 + dv1, W2);
        return s.Substring(12, 2) == $"{dv1}{dv2}";
    }

    public static string Formatar(string valor)
    {
        var s = Normalizar(valor);
        return s.Length == 14
            ? $"{s[..2]}.{s[2..5]}.{s[5..8]}/{s[8..12]}-{s[12..]}"
            : s;
    }
}
