// SPDX-License-Identifier: LicenseRef-MITNC-1.0
// Validacao, calculo de DV, formatacao e normalizacao de CNPJ Alfanumerico
// Conforme especificacao oficial da Receita Federal (Modulo 11 ASCII - 48).
// Compativel com Delphi 10.3 Rio ao 13.2 Florence (Win32 / Win64, RTL puro, sem DLLs).
unit CnpjAlfanumerico;

interface

uses
  System.SysUtils;

function NormalizarCnpj(const AValor: string): string;
function CalcularDvCnpj(const ABase: string; const APesos: array of Integer): Integer;
function ValidarCnpjAlfanumerico(const AValor: string): Boolean;
function FormatarCnpj(const AValor: string): string;

implementation

const
  PESOS_DV1: array[0..11] of Integer = (5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2);
  PESOS_DV2: array[0..12] of Integer = (6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2);

function NormalizarCnpj(const AValor: string): string;
var
  Ch: Char;
begin
  Result := '';
  for Ch in AValor do
  begin
    if not CharInSet(Ch, ['.', '-', '/', ' ', #9, #10, #13]) then
      Result := Result + UpCase(Ch);
  end;
end;

function CalcularDvCnpj(const ABase: string; const APesos: array of Integer): Integer;
var
  I, Soma, Resto: Integer;
begin
  if Length(ABase) <> Length(APesos) then
    raise EArgumentException.Create('Tamanho da base incompativel com os pesos do DV.');

  Soma := 0;
  for I := 0 to High(APesos) do
    Soma := Soma + (Ord(ABase[I + 1]) - 48) * APesos[I];

  Resto := Soma mod 11;
  if Resto < 2 then
    Result := 0
  else
    Result := 11 - Resto;
end;

function TodosIguais(const S: string): Boolean;
var
  I: Integer;
begin
  Result := True;
  for I := 2 to Length(S) do
    if S[I] <> S[1] then
      Exit(False);
end;

function ValidarCnpjAlfanumerico(const AValor: string): Boolean;
var
  S: string;
  I, Dv1, Dv2: Integer;
begin
  S := NormalizarCnpj(AValor);
  if (Length(S) <> 14) or TodosIguais(S) then
    Exit(False);

  for I := 1 to 12 do
    if not CharInSet(S[I], ['0'..'9', 'A'..'Z']) then
      Exit(False);

  for I := 13 to 14 do
    if not CharInSet(S[I], ['0'..'9']) then
      Exit(False);

  Dv1 := CalcularDvCnpj(Copy(S, 1, 12), PESOS_DV1);
  Dv2 := CalcularDvCnpj(Copy(S, 1, 12) + IntToStr(Dv1), PESOS_DV2);
  Result := Copy(S, 13, 2) = IntToStr(Dv1) + IntToStr(Dv2);
end;

function FormatarCnpj(const AValor: string): string;
var
  S: string;
begin
  S := NormalizarCnpj(AValor);
  if Length(S) <> 14 then
    Exit(S);
  Result := Copy(S, 1, 2) + '.' + Copy(S, 3, 3) + '.' + Copy(S, 6, 3) + '/' +
            Copy(S, 9, 4) + '-' + Copy(S, 13, 2);
end;

end.
