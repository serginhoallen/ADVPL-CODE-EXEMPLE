program dscap;

uses
  Forms,
  MainForm in 'MainForm.pas' {FormMain},
  CaptureUtils in 'CaptureUtils.pas',
  GraphConfig in 'GraphConfig.pas' {FGraphConfig};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFormMain, FormMain);
  Application.Run;
end.
