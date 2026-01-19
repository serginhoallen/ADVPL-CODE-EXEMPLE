unit uDtm;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Data.Win.ADODB;

type
  Tdtm = class(TDataModule)
    ADOConnection1: TADOConnection;
    cabnf: TADOQuery;
    itnf: TADOQuery;
    dtscab: TDataSource;
    dtsit: TDataSource;
    dtsf3: TDataSource;
    sf3: TADOQuery;
    sft: TADOQuery;
    dtsft: TDataSource;
    dtscda: TDataSource;
    cda: TADOQuery;
    cd2: TADOQuery;
    dtscd2: TDataSource;
    dtscd5: TDataSource;
    cd5: TADOQuery;
    qryCpl: TADOQuery;
    dtsCpl: TDataSource;
    procedure cabnfNewRecord(DataSet: TDataSet);
    procedure itnfNewRecord(DataSet: TDataSet);
    procedure cd2NewRecord(DataSet: TDataSet);
    procedure sf3NewRecord(DataSet: TDataSet);
    procedure cdaNewRecord(DataSet: TDataSet);
    procedure cd5NewRecord(DataSet: TDataSet);
    procedure sftNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dtm: Tdtm;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure Tdtm.cabnfNewRecord(DataSet: TDataSet);
begin
  abort;
end;

procedure Tdtm.cd2NewRecord(DataSet: TDataSet);
begin
  abort;
end;

procedure Tdtm.cd5NewRecord(DataSet: TDataSet);
begin
  abort;
end;

procedure Tdtm.cdaNewRecord(DataSet: TDataSet);
begin
  abort;
end;

procedure Tdtm.itnfNewRecord(DataSet: TDataSet);
begin
  abort;
end;

procedure Tdtm.sf3NewRecord(DataSet: TDataSet);
begin
  abort;
end;

procedure Tdtm.sftNewRecord(DataSet: TDataSet);
begin
  abort;
end;

end.
