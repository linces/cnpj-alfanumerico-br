// SPDX-License-Identifier: LicenseRef-MITNC-1.0
program TestCnpjAlfanumerico;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  CnpjAlfanumerico in 'CnpjAlfanumerico.pas';

procedure Check(ACond: Boolean; const AMsg: string);
begin
  if not ACond then
  begin
    Writeln('FAIL: ' + AMsg);
    Halt(1);
  end;
end;

begin
  try
    Check(ValidarCnpjAlfanumerico('12.ABC.345/01DE-35'), 'CNPJ alfanumerico oficial deve ser valido');
    Check(ValidarCnpjAlfanumerico('11.222.333/0001-81'), 'CNPJ numerico legado deve ser valido');
    Check(not ValidarCnpjAlfanumerico('12.ABC.345/01DE-36'), 'DV invalido deve falhar');
    Check(not ValidarCnpjAlfanumerico('00.000.000/0000-00'), 'Sequencia repetida deve falhar');
    Check(not ValidarCnpjAlfanumerico('12.ABC.345/01DE-3A'), 'DV nao numerico deve falhar');
    Check(FormatarCnpj('12abc34501de35') = '12.ABC.345/01DE-35', 'Formatacao deve retornar mascara oficial');
    Writeln('DELPHI_CNPJ_OK');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName + ': ' + E.Message);
      Halt(1);
    end;
  end;
end.
