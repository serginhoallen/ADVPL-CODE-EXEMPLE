program HTPortaria202001jan;

uses
  Vcl.Forms,
  Portaria in 'Portaria.pas' {Form1},
  CaptureUtils in 'CaptureUtils.pas',
  webcam in 'webcam.pas' {Form2},
  Vcl.Themes,
  Vcl.Styles,
  Saida in 'Saida.pas' {Form4},
  Ticket in 'Ticket.pas' {frmPopUp},
  VCap in 'VCap.pas',
  uSenha in '..\HTLIB\uSenha.pas' {htusu};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(TForm4, Form4);
  Application.CreateForm(TfrmPopUp, frmPopUp);
  Application.CreateForm(Thtusu, htusu);
  Application.Run;
end.
