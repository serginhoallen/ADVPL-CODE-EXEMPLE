unit uOp;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TfrmOp = class(TForm)
    btnExc: TButton;
    btnInc: TButton;
    procedure FormShow(Sender: TObject);
    procedure btnExcClick(Sender: TObject);
    procedure btnIncClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      rOp: integer;
  end;

var
  frmOp: TfrmOp;

implementation

{$R *.dfm}

procedure TfrmOp.btnExcClick(Sender: TObject);
begin
  rOp:=1;
  Close;
end;

procedure TfrmOp.btnIncClick(Sender: TObject);
begin
  rOp:=2;
  Close;
end;

procedure TfrmOp.FormShow(Sender: TObject);
begin
  rOp:=0;
end;

end.
