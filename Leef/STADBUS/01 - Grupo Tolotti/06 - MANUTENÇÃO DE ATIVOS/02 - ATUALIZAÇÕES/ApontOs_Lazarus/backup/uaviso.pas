unit uAviso;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls;

type

  { TfrmAviso }

  TfrmAviso = class(TForm)
    Memo1: TMemo;
    Timer1: TTimer;
    procedure FormShow(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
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
  timer1.Enabled:=true;
end;

procedure TfrmAviso.Timer1Timer(Sender: TObject);
begin
  timer1.Enabled:=false;
  close;
end;

end.

