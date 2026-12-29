# CNPJ Alfanumérico (Módulo 11 ASCII-48) — JS, Python, PHP, C#, Go e Delphi

Implementações standalone, sem dependências externas, da validação, cálculo de DV, formatação e geração de **CNPJ Alfanumérico** conforme a especificação oficial da Receita Federal (posições 1–12 em `[0-9A-Z]`, dígitos verificadores 13–14 numéricos, conversão `ASCII - 48`).

**Validador e gerador em lote online (100% no navegador, sem upload):**  
https://zaptvupt.com.br/ferramentas/cnpj-alfanumerico/

## Regra Matemática (ASCII - 48)
- Remove máscara (`.`, `/`, `-`) e converte para maiúsculas.
- Valida `^[0-9A-Z]{12}[0-9]{2}$` e rejeita sequências de 14 caracteres idênticos.
- Converte cada caractere da base com `valor = ord(c) - 48` (`'0'` = `0`, `'9'` = `9`, `'A'` = `17`, ..., `'Z'` = `42`).
- Aplica Módulo 11 com os pesos:
  - DV1: `[5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2]`
  - DV2: `[6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2]`
- Se `soma % 11 < 2`, DV = `0`; caso contrário, `11 - (soma % 11)`.

Compatível retroativamente com todos os CNPJs numéricos tradicionais.

## Arquivos
| Linguagem | Arquivo | Funções |
|---|---|---|
| JavaScript / Node.js | `js/cnpjAlfanumerico.js` | `normalizarCnpj`, `calcularDv`, `validarCnpjAlfanumerico`, `formatarCnpj` |
| Python 3.10+ | `python/cnpj_alfanumerico.py` | `normalizar_cnpj`, `calcular_dv`, `validar_cnpj_alfanumerico`, `formatar_cnpj` |
| PHP 8.0+ | `php/CnpjAlfanumerico.php` | `normalizar`, `calcularDv`, `validar`, `formatar` |
| C# (.NET) | `csharp/CnpjAlfanumerico.cs` | `Normalizar`, `CalcularDv`, `Validar`, `Formatar` |
| Go (1.22+, stdlib) | `go/cnpj_alfanumerico.go` + `go/cnpj_alfanumerico_test.go` | `Normalizar`, `CalcularDV`, `Validar`, `Formatar` |
| Delphi (10.3–13.2, RTL puro) | `delphi/CnpjAlfanumerico.pas` + `delphi/TestCnpjAlfanumerico.dpr` | `NormalizarCnpj`, `CalcularDvCnpj`, `ValidarCnpjAlfanumerico`, `FormatarCnpj` |

## Exemplo Oficial de Teste
- `12.ABC.345/01DE-35` -> **válido** (`12ABC34501DE35`)
- `11.222.333/0001-81` -> **válido** (CNPJ numérico legado)
- `12.ABC.345/01DE-36` -> **inválido**

## Ferramentas Online e Ecossistema
- **Validador online gratuito de CNPJ Alfanumérico:** [https://zaptvupt.com.br/ferramentas/cnpj-alfanumerico/](https://zaptvupt.com.br/ferramentas/cnpj-alfanumerico/)
- **Validador online NT 2025.002 (`IBS/CBS`):** [https://zaptvupt.com.br/ferramentas/validador-nt-2025-002/](https://zaptvupt.com.br/ferramentas/validador-nt-2025-002/)
- **Emissão NF-e, NFC-e, NFS-e Nacional e DF-e:** [https://ecossistemafiscal.com.br/](https://ecossistemafiscal.com.br/)
- **Outros repositórios gratuitos:** [`linces/sefaz-simulador`](https://github.com/linces/sefaz-simulador), [`linces/nfe-xml-lint-go`](https://github.com/linces/nfe-xml-lint-go), [`linces/cnpj-alfanumerico-go`](https://github.com/linces/cnpj-alfanumerico-go)

## Licença
Publicado sob **MIT + NO CLAUDE License (`MITNC-1.0`)** — veja [`LICENSE`](./LICENSE).
