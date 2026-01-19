unit uSobre;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

  { TfrmSobre }

  TfrmSobre = class(TForm)
    btnOk: TButton;
    Memo1: TMemo;
    procedure btnOkClick(Sender: TObject);
  private

  public

  end;

var
  frmSobre: TfrmSobre;

implementation

{$R *.lfm}

{ TfrmSobre }

procedure TfrmSobre.btnOkClick(Sender: TObject);
begin
  Close;
end;

end.

