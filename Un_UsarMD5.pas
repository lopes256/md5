{
Sendo que para criptografar basta fazer:
Declarar na uses a unit criar, no caso md5
}

procedure TForm1.BitBtn1Click(Sender: TObject);
begin
	edit2.TexT:=MD5Print(MD5String(Edit1.Text));
end;