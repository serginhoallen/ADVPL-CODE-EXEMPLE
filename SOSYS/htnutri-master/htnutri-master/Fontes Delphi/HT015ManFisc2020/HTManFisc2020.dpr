program HTManFisc2020;

uses
  Vcl.Forms,
  Unit2 in 'Unit2.pas' {Form2},
  Vcl.Themes,
  Vcl.Styles,
  uSenha in '..\HTLIB\uSenha.pas' {htusu},
  uDtm in 'uDtm.pas' {dtm: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  TStyleManager.TrySetStyle('Cyan Dusk');
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(Thtusu, htusu);
  Application.CreateForm(Tdtm, dtm);
  Application.Run;
end.
