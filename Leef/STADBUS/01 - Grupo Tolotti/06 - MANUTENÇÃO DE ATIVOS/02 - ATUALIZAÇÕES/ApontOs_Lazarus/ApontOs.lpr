program ApontOs;

{$mode objfpc}{$H+}

uses
  {$IFDEF UNIX}{$IFDEF UseCThreads}
  cthreads,
  {$ENDIF}{$ENDIF}
  Interfaces, // this includes the LCL widgetset
  Forms, uApontOs, zcomponent, uAviso, uOrientacoes
  { you can add units after this };

{$R *.res}

begin
  RequireDerivedFormResource:=True;
  Application.Scaled:=True;
  Application.Initialize;
  Application.CreateForm(TfrmOs, frmOs);
  Application.CreateForm(TfrmAviso, frmAviso);
  Application.CreateForm(TfrmAjuda, frmAjuda);
  Application.Run;
end.

