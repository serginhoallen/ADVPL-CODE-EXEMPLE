unit uConsulta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, ADODB;

type
  TfrmConsulta = class(TForm)
    qryConsulta: TADOQuery;
    dtsConsulta: TDataSource;
    dbgConsulta: TDBGrid;
    procedure dbgConsultaDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConsulta: TfrmConsulta;

implementation

uses UAnalise;

{$R *.dfm}

procedure TfrmConsulta.dbgConsultaDblClick(Sender: TObject);
begin
  Close;
end;

end.
