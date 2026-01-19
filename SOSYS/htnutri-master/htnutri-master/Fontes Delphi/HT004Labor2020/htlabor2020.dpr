program htlabor2020;

uses
  Forms,
  uAnalise in 'uAnalise.pas' {frmAnalise},
  uConsulta in 'uConsulta.pas' {frmConsulta},
  uSenha in '..\HTLIB\uSenha.pas' {htusu},
  uOp in 'uOp.pas' {frmOp};

//uBibliotecaUtil in 'T:\CPD\FONTES\httec\HTBalanca\uBibliotecaUtil.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'HTANALISE';
  Application.CreateForm(TfrmAnalise, frmAnalise);
  Application.CreateForm(TfrmOp, frmOp);
  Application.CreateForm(TfrmConsulta, frmConsulta);
  Application.CreateForm(Thtusu, htusu);
  Application.Run;
end.
