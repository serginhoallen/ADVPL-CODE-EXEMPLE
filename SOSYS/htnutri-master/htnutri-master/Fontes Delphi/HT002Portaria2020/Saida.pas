unit Saida;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TForm4 = class(TForm)
    edtMot: TLabeledEdit;
    edtDest: TLabeledEdit;
    btnGravar: TButton;
    procedure FormShow(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation

uses Portaria;

{$R *.dfm}

procedure TForm4.btnGravarClick(Sender: TObject);
begin

    form1.qaux.SQL.Clear;
    form1.qaux.SQL.Add('UPDATE PRT_MOV SET');
    form1.qaux.SQL.Add(' DATASAI='+QuotedStr(formatDateTime('dd/mm/yyyy hh:mm:ss',NOW)));
    form1.qaux.SQL.Add(', ORDEM=NULL');
    form1.qaux.SQL.Add(', NOMESAIDA='+QuotedStr(edtMot.Text));
    form1.qaux.SQL.Add(', PORTSAI='+QuotedStr(form1.lblPort.Caption));
    form1.qaux.SQL.Add(', DESTINO='+QuotedStr(edtDest.Text));
    form1.qaux.SQL.Add(', EMPOPE='+QuotedStr(form1.edtEmp.Text));
    form1.qaux.SQL.Add(', PRODUTO='+QuotedStr(form1.edtProd.Text));
    form1.qaux.SQL.Add(' WHERE PLACA1='+QuotedStr(form1.edtPlaca1.text));
    form1.qaux.SQL.Add(' AND DATASAI IS NULL');
    form1.qaux.ExecSQL;

    close;


end;

procedure TForm4.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F8 then
    btnGravar.Click;
end;

procedure TForm4.FormShow(Sender: TObject);
begin
  edtMot.Text:=Portaria.mTemp;
  edtDest.Text:=Portaria.dTemp;
  edtMot.SetFocus;
  edtMot.SelectAll;
end;

end.
