unit uAviso;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls;

type

  { TfrmAviso }

  TfrmAviso = class(TForm)
    mmoAviso: TMemo;
    TimerAviso: TTimer;
    procedure FormShow(Sender: TObject);
    procedure TimerAvisoTimer(Sender: TObject);
  private

  public

  end;

var
  frmAviso: TfrmAviso;

implementation

{$R *.lfm}

{ TfrmAviso }

procedure TfrmAviso.FormShow(Sender: TObject);
begin
  TimerAviso.Enabled:=true;
end;

procedure TfrmAviso.TimerAvisoTimer(Sender: TObject);
begin
  TimerAviso.Enabled:=false;
  close;
end;

end.

