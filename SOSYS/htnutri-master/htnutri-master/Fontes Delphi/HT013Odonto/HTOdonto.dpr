program HTOdonto;

uses
  Vcl.Forms,
  uOdonto in 'uOdonto.pas' {frmOdonto},
  uSenha in '..\HTLIB\uSenha.pas' {htusu},
  Vcl.Themes,
  Vcl.Styles;

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  TStyleManager.TrySetStyle('Cyan Dusk');
  Application.CreateForm(TfrmOdonto, frmOdonto);
  Application.CreateForm(Thtusu, htusu);
  Application.Run;
end.
