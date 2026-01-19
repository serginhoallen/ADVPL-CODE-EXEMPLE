unit busca;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids,DB, ADODB, dados; //, DBTables;

type
  Tpop_busca = class(TForm)
    dbgBusca: TDBGrid;
    procedure dbgBuscaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    retorno:boolean;

  end;

var
  pop_busca: Tpop_busca;

implementation

{$R *.dfm}

procedure Tpop_busca.dbgBuscaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if (VK_RETURN=key) then
        begin
            retorno:=true;
            pop_busca.Close;
        end;

    if (VK_ESCAPE=key) then
        begin
            retorno:=false;
           pop_busca.Close;
        end;
end;

procedure Tpop_busca.FormCreate(Sender: TObject);
begin
  left:=Screen.Width-410;
  top:=screen.Height-490;
end;

end.
