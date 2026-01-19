unit grid_consulta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids,dados, StdCtrls, ExtCtrls,Buttons;

type
  Tconsulta = class(TForm)
    Button1: TButton;
    GroupBox1: TGroupBox;
    edtPlaca: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    edtForn: TEdit;
    Label3: TLabel;
    edtProd: TEdit;
    Button2: TButton;
    Label4: TLabel;
    edtTck: TEdit;
    DBGrid1: TDBGrid;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure buscadados;
    procedure FormShow(Sender: TObject);
    procedure dbgConsultaTitleClick(Column: TColumn);
    procedure Button1Click(Sender: TObject);
    procedure dbgConsultaDblClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  consulta: Tconsulta;

implementation

uses MDI_balanca,mostra;

{$R *.dfm}

procedure Tconsulta.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if VK_ESCAPE=key then MDI.mostramenu;
end;

procedure Tconsulta.buscadados;
var sdia: string;
begin
  sdia:=formatdatetime('yyyymmdd',date-180);
  with frmMostra.sqlZBB do begin
   close;
    sql.Clear;
    sql.Add('SELECT * FROM ZBB010 WHERE D_E_L_E_T_='+QUOTEDSTR(''));
    SQL.Add(' AND ZBB_DATAEN>'+QUOTEDSTR(sDIA));
    if edtPlaca.Text<>'' then
      SQL.Add(' AND ZBB_PLACAV LIKE '+QUOTEDSTR(edtPlaca.Text+'%'));
    sql.Add(' ORDER BY ZBB_DAMBAL DESC');
    OPEN;
  END;
end;

procedure Tconsulta.dbgConsultaTitleClick(Column: TColumn);
var sdia: string;
begin
  sdia:=formatdatetime('yyyymmdd',date-180);
  with frmMostra.sqlZBB do begin
    close;
    sql.Clear;
    sql.Add('SELECT * FROM ZBB010 WHERE D_E_L_E_T_='+QUOTEDSTR(''));
    SQL.Add(' AND ZBB_DATAEN>'+QUOTEDSTR(sDIA));
    if edtPlaca.Text<>'' then
      SQL.Add(' AND ZBB_PLACAV LIKE '+QUOTEDSTR(edtPlaca.Text+'%'));
    if edtForn.Text<>'' then
      SQL.Add(' AND ZBB_DSFORN LIKE '+QUOTEDSTR(edtForn.Text+'%'));
    if edtProd.Text<>'' then
      SQL.Add(' AND ZBB_DSPROD LIKE '+QUOTEDSTR(edtProd.Text+'%'));
    sql.Add(' ORDER BY '+column.fieldname);
    OPEN;
   END;
end;

procedure Tconsulta.DBGrid1DblClick(Sender: TObject);
begin
  frmmostra.carga;
  frmmostra.Show;
end;

procedure Tconsulta.FormShow(Sender: TObject);
begin
  buscadados;
end;

procedure Tconsulta.Button1Click(Sender: TObject);
begin
  buscadados;
  edtPlaca.Text:='';
  edtForn.Text:='';
  edtProd.Text:='';
end;

procedure Tconsulta.dbgConsultaDblClick(Sender: TObject);
begin
    frmmostra.carga;
    frmmostra.Show;
end;

procedure Tconsulta.Button2Click(Sender: TObject);
var sdia: string;
begin
  sdia:=formatdatetime('yyyymmdd',date-720);
  with frmMostra.sqlZBB do begin
    close;
    sql.Clear;
    sql.Add('SELECT * FROM ZBB010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
    if edtTck.Text='' then
      SQL.Add(' AND ZBB_DATAEN>'+QUOTEDSTR(sDIA));
    if edtTck.Text<>'' then
      SQL.Add(' AND ZBB_TCK='+QUOTEDSTR(edtTck.Text));
    if edtPlaca.Text<>'' then
      SQL.Add(' AND ZBB_PLACAV LIKE '+QUOTEDSTR(edtPlaca.Text+'%'));
    if edtForn.Text<>'' then
      SQL.Add(' AND ZBB_DSFORN LIKE '+QUOTEDSTR(edtForn.Text+'%'));
    if edtProd.Text<>'' then
      SQL.Add(' AND ZBB_DSPROD LIKE '+QUOTEDSTR(edtProd.Text+'%'));
    sql.Add(' ORDER BY ZBB_DAMBAL DESC');
    OPEN;
  END;
end;

end.
