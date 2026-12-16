program TesteMD5;

{$mode objfpc}{$H+}

uses
  Interfaces, // this includes the LCL widgetset
  Forms,
  Un_TesteMD5 in 'Un_TesteMD5.pas' {frmTesteMD5},
  Un_MD5 in 'Un_MD5.pas', Unit1;

{$R *.res}

begin
  RequireDerivedFormResource:=True;
  Application.Initialize;
  Application.Title := 'Verificador de MD5';
  Application.Scaled := True;
  Application.CreateForm(TfrmTesteMD5, frmTesteMD5);
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
