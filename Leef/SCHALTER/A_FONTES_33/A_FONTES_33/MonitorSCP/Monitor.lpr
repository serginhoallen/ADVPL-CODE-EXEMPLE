program Monitor;

{$mode objfpc}{$H+}

uses
  {$IFDEF UNIX}{$IFDEF UseCThreads}
  cthreads,
  {$ENDIF}{$ENDIF}
  Interfaces, // this includes the LCL widgetset
  Forms, indylaz, zcomponent, uMonitor, uAviso, uSobre, Windows;

{$R *.res}

var
  hant: THandle;
begin
  hant := FindWindow(nil , pChar('Monitor'));
  if hant = 0 then begin
    RequireDerivedFormResource:=True;
    Application.Scaled:=True;
    Application.Initialize;
    Application.CreateForm(TfrmMonitor, frmMonitor);
    Application.CreateForm(TfrmAviso, frmAviso);
    Application.CreateForm(TfrmSobre, frmSobre);
    Application.Run;
  end else
    application.Terminate;
end.

