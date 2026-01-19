unit dados;

interface

uses
  Windows, Messages,SysUtils,  Dialogs,Classes, DB, ADODB; //, DBTables;

type
  TDataModulo = class(TDataModule)
    conectar: TADOConnection;
    dtsAux: TDataSource;
    sqlAux: TADOQuery;
    sqlBusca: TADOQuery;
    dtsBusca: TDataSource;
    sqlCorrecoes: TADOQuery;
    dtsCorrecoes: TDataSource;
    dtsZ9: TDataSource;
    sqlZ9: TADOQuery;
    sqlZ9Z9_TITULO: TStringField;
    sqlZ9Z9_INDAPLI: TFloatField;
    sqlZ9Z9_DESCONT: TFloatField;
    sqlZ9Z9_MEDIDAS: TVariantField;
    sqlAux2: TADOQuery;
    dtsAux2: TDataSource;
    procedure dtsZ9StateChange(Sender: TObject);
    procedure sqlZ9BeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataModulo: TDataModulo;

implementation

{$R *.dfm}

procedure TDataModulo.dtsZ9StateChange(Sender: TObject);
begin
    if (dtsZ9.State=dsInsert ) then
        begin
         sqlZ9.Refresh;
        end;
end;

procedure TDataModulo.sqlZ9BeforePost(DataSet: TDataSet);
var
    valor:string;
begin
    try
        valor:=Dataset.FieldByName('Z9_MEDICAO').asstring;
        valor:=StringReplace(valor, '.', ',',[rfReplaceAll, rfIgnoreCase]);
        if (strtofloatdef(valor,-5)=-5) then
            begin
              valor:='0';
            end;
        valor:=StringReplace(valor, ',', '.',[rfReplaceAll, rfIgnoreCase]);
        Dataset.FieldByName('Z9_MEDICAO').asstring:=valor;
    Except
        Dataset.FieldByName('Z9_MEDICAO').asstring:='0';
    end;
end;

end.
