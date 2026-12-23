// SPDX-License-Identifier: LicenseRef-MITNC-1.0
// Validacao, calculo de DV, formatacao e normalizacao de CNPJ Alfanumerico
// (Receita Federal — Modulo 11 ASCII - 48). Zero dependencias externas.
package cnpjalfa

import (
	"strconv"
	"strings"
)

var (
	weightsDV1 = [...]int{5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2}
	weightsDV2 = [...]int{6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2}
)

// Normalizar remove mascara (., -, /, espacos) e converte para maiusculas.
func Normalizar(valor string) string {
	var b strings.Builder
	b.Grow(len(valor))
	for _, r := range valor {
		switch r {
		case '.', '-', '/', ' ', '\t', '\r', '\n':
			continue
		default:
			if r >= 'a' && r <= 'z' {
				r -= 'a' - 'A'
			}
			b.WriteRune(r)
		}
	}
	return b.String()
}

// CalcularDV aplica Modulo 11 com conversao ASCII - 48 sobre a base informada.
func CalcularDV(base string, weights []int) int {
	sum := 0
	for i := 0; i < len(weights); i++ {
		sum += (int(base[i]) - 48) * weights[i]
	}
	rem := sum % 11
	if rem < 2 {
		return 0
	}
	return 11 - rem
}

func isAlphaNumASCII(c byte) bool {
	return (c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z')
}

func isDigitASCII(c byte) bool {
	return c >= '0' && c <= '9'
}

func allSame(s string) bool {
	for i := 1; i < len(s); i++ {
		if s[i] != s[0] {
			return false
		}
	}
	return true
}

// Validar verifica um CNPJ alfanumerico ou numerico legado.
func Validar(valor string) bool {
	s := Normalizar(valor)
	if len(s) != 14 || allSame(s) {
		return false
	}
	for i := 0; i < 12; i++ {
		if !isAlphaNumASCII(s[i]) {
			return false
		}
	}
	if !isDigitASCII(s[12]) || !isDigitASCII(s[13]) {
		return false
	}
	dv1 := CalcularDV(s[:12], weightsDV1[:])
	dv2 := CalcularDV(s[:12]+strconv.Itoa(dv1), weightsDV2[:])
	return s[12:] == strconv.Itoa(dv1)+strconv.Itoa(dv2)
}

// Formatar aplica a mascara XX.XXX.XXX/XXXX-XX quando houver 14 caracteres.
func Formatar(valor string) string {
	s := Normalizar(valor)
	if len(s) != 14 {
		return s
	}
	return s[:2] + "." + s[2:5] + "." + s[5:8] + "/" + s[8:12] + "-" + s[12:]
}
