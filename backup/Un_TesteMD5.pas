unit Un_TesteMD5;

{$mode delphi}

interface

uses
  LCLType, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Un_MD5, ComCtrls, ExtCtrls;

type

  { TfrmTesteMD5 }

  TfrmTesteMD5 = class(TForm)
    opdMD5Arquivo: TOpenDialog;
    GroupBox1: TGroupBox;
    cmdTextos: TButton;
    Label1: TLabel;
    GroupBox2: TGroupBox;
    cmdAbrir: TButton;
    Label3: TLabel;
    txtCompardor: TEdit;
    stbStatus: TStatusBar;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    memArqSel: TMemo;
    txtResArquivo: TEdit;
    memTextos: TMemo;
    txtRespTexto: TEdit;
    cmdLimpar: TButton;
    cmdSair: TButton;
    tmrHora: TTimer;
    procedure cmdTextosClick(Sender: TObject);
    procedure cmdAbrirClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cmdLimparClick(Sender: TObject);
    procedure cmdSairClick(Sender: TObject);
    procedure tmrHoraTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTesteMD5: TfrmTesteMD5;

implementation

{$R *.lfm}

procedure TfrmTesteMD5.cmdTextosClick(Sender: TObject);
begin
   if memTextos.Lines.Count = 0 then begin
      Beep;
      Exit;
   end;
   txtRespTexto.Text := MD5Print(MD5String(memTextos.Lines.Text));
end;

procedure TfrmTesteMD5.cmdAbrirClick(Sender: TObject);
var
   Val1, Val2, MsgErro : String;
begin
   memArqSel.Lines.Clear;
   MsgErro := 'Atenção ' + #13 + #13;
   MsgErro := MsgErro + 'Este arquivo que foi selecionado não é o Original.' + #13;
   MsgErro := MsgErro + 'De posse desta informação não posso garantir a ' + #13;
   MsgErro := MsgErro + 'integridade do mesmo';

   Val2 := '';
   try
      if opdMD5Arquivo.Execute then begin
         Val2 := MD5Print(MD5File(opdMD5Arquivo.FileName));
         txtResArquivo.Text := Val2;
         memArqSel.Lines.Add(opdMD5Arquivo.FileName);
      end;
   except
      Application.MessageBox('Erro no aplicativo consulte o Administrador','Erro inesperado', MB_OK);
      Exit;
   end;

   // Nenhum arquivo foi selecionado (diálogo cancelado)
   if Val2 = '' then
      Exit;

   if txtCompardor.Text <> '' then
      Val1 := trim(txtCompardor.Text)
   else
      Exit;

   if Val1 <> Val2 then
      MessageDlg(MsgErro,mtError,[mbOK],0)
   else
      Application.MessageBox('Este é o arquivo Original . . .','MD5 Confere', MB_OK + MB_ICONWARNING)

end;

procedure TfrmTesteMD5.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if Application.MessageBox('Deseja mesmo sair do programa?', 'Confirmação',  MB_ICONQUESTION + MB_YESNO + MB_DEFBUTTON2) = IDYES then
    CanClose := True
  else
    CanClose := False;
end;

procedure TfrmTesteMD5.cmdLimparClick(Sender: TObject);
begin
   memTextos.Lines.Clear;
   memArqSel.Lines.Clear;
   txtRespTexto.Text := '';
   txtCompardor.Text := '';
   txtResArquivo.Text := '';

end;

procedure TfrmTesteMD5.cmdSairClick(Sender: TObject);
begin
   Close;
end;

procedure TfrmTesteMD5.tmrHoraTimer(Sender: TObject);
begin
   stbStatus.Panels[1].Text := FormatDateTime('dddd, d "de" mmmm "de" yyyy "-" hh:mm:ss',Now);
end;

end.
