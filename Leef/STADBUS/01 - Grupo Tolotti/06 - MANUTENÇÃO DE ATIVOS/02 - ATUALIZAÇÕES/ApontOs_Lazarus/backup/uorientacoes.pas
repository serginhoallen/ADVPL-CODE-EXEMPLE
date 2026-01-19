unit uOrientacoes;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

  { TfrmAjuda }

  TfrmAjuda = class(TForm)
    Button1: TButton;
    Memo1: TMemo;
    procedure Button1Click(Sender: TObject);
  private

  public

  end;

var
  frmAjuda: TfrmAjuda;

implementation

{$R *.lfm}

{ TfrmAjuda }

procedure TfrmAjuda.Button1Click(Sender: TObject);
begin
  Close;
end;

end.

