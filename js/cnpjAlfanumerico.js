// SPDX-License-Identifier: LicenseRef-MITNC-1.0
// Validacao e calculo de DV para CNPJ Alfanumerico (Receita Federal — Modulo 11 ASCII-48)

const W1 = [5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];
const W2 = [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2];

export function normalizarCnpj(valor) {
  return String(valor ?? "").replace(/[.\-\/\s]/g, "").toUpperCase();
}

export function calcularDv(base, weights) {
  let sum = 0;
  for (let i = 0; i < weights.length; i++) {
    sum += (base.charCodeAt(i) - 48) * weights[i];
  }
  const rem = sum % 11;
  return rem < 2 ? 0 : 11 - rem;
}

export function validarCnpjAlfanumerico(valor) {
  const s = normalizarCnpj(valor);
  if (!/^[0-9A-Z]{12}[0-9]{2}$/.test(s)) return false;
  if (/^(.)\1{13}$/.test(s)) return false;
  const dv1 = calcularDv(s.slice(0, 12), W1);
  const dv2 = calcularDv(s.slice(0, 12) + String(dv1), W2);
  return s.slice(12) === `${dv1}${dv2}`;
}

export function formatarCnpj(valor) {
  const s = normalizarCnpj(valor);
  if (s.length !== 14) return s;
  return `${s.slice(0, 2)}.${s.slice(2, 5)}.${s.slice(5, 8)}/${s.slice(8, 12)}-${s.slice(12)}`;
}
