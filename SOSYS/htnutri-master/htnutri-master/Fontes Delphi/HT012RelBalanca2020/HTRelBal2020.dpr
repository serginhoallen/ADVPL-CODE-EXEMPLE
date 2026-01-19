program HTRelBal2020;

uses
  Forms,
  MDI_balanca in 'MDI_balanca.pas' {MDI},
  dados in 'dados.pas' {DataModulo: TDataModule},
  busca in 'busca.pas' {pop_busca},
  grid_consulta in 'grid_consulta.pas' {consulta},
  Mostra in 'Mostra.pas' {frmMostra},
  Relata in 'Relata.pas' {frmRelata},
  Vcl.Themes,
  Vcl.Styles,
  uLib in '..\HTLIB\uLib.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'HTRelBal';
  Application.CreateForm(TMDI, MDI);
  Application.CreateForm(TDataModulo, DataModulo);
  Application.CreateForm(TfrmMostra, frmMostra);
  Application.CreateForm(Tpop_busca, pop_busca);
  Application.CreateForm(TfrmRelata, frmRelata);
  Application.CreateForm(Tconsulta, consulta);
  Application.Run;
end.
