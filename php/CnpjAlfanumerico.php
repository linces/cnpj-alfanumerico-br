<?php
// SPDX-License-Identifier: LicenseRef-MITNC-1.0
declare(strict_types=1);

/**
 * Validacao e calculo de DV para CNPJ Alfanumerico (Receita Federal — Modulo 11 ASCII-48).
 */
final class CnpjAlfanumerico
{
    private const W1 = [5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
    private const W2 = [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];

    public static function normalizar(string $valor): string
    {
        return strtoupper((string) preg_replace('/[.\-\/\s]/', '', $valor));
    }

    /** @param int[] $weights */
    public static function calcularDv(string $base, array $weights): int
    {
        $sum = 0;
        $len = count($weights);
        for ($i = 0; $i < $len; $i++) {
            $sum += (ord($base[$i]) - 48) * $weights[$i];
        }
        $rem = $sum % 11;
        return $rem < 2 ? 0 : 11 - $rem;
    }

    public static function validar(string $valor): bool
    {
        $s = self::normalizar($valor);
        if (!preg_match('/^[0-9A-Z]{12}[0-9]{2}$/', $s)) {
            return false;
        }
        if (preg_match('/^(.)\1{13}$/', $s)) {
            return false;
        }
        $base = substr($s, 0, 12);
        $dv1 = self::calcularDv($base, self::W1);
        $dv2 = self::calcularDv($base . $dv1, self::W2);
        return substr($s, 12, 2) === "{$dv1}{$dv2}";
    }

    public static function formatar(string $valor): string
    {
        $s = self::normalizar($valor);
        if (strlen($s) !== 14) {
            return $s;
        }
        return substr($s, 0, 2) . '.' . substr($s, 2, 3) . '.' . substr($s, 5, 3) . '/' . substr($s, 8, 4) . '-' . substr($s, 12, 2);
    }
}
