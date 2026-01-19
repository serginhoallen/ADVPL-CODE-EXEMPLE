unit uAviso;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls;

type

  { TfrmAviso }

  TfrmAviso = class(TForm)
    btnOk: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Timer1: TTimer;
    procedure btnOkClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private

  public

  end;

var
  frmAviso: TfrmAviso;

implementation

{$R *.lfm}

{ TfrmAviso }

procedure TfrmAviso.btnOkClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmAviso.Timer1Timer(Sender: TObject);
begin
  if frmAviso.Showing then Beep;
end;

end.

