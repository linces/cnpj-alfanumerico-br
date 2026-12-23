// SPDX-License-Identifier: LicenseRef-MITNC-1.0
package cnpjalfa

import "testing"

func TestValidarCnpjAlfanumerico(t *testing.T) {
	cases := []struct {
		input string
		want  bool
	}{
		{"12.ABC.345/01DE-35", true},
		{"12abc34501de35", true},
		{"11.222.333/0001-81", true},
		{"12.ABC.345/01DE-36", false},
		{"00.000.000/0000-00", false},
		{"12.ABC.345/01DE-3A", false},
		{"123", false},
	}
	for _, tc := range cases {
		if got := Validar(tc.input); got != tc.want {
			t.Errorf("Validar(%q) = %v, want %v", tc.input, got, tc.want)
		}
	}
}

func TestFormatar(t *testing.T) {
	if got := Formatar("12abc34501de35"); got != "12.ABC.345/01DE-35" {
		t.Fatalf("Formatar = %q, want 12.ABC.345/01DE-35", got)
	}
}
