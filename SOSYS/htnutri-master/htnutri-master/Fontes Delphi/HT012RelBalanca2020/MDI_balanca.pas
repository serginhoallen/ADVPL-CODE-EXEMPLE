unit MDI_balanca;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, ADODB, ComCtrls, ExtCtrls,Menus, System.Types,
  MidasLib;

type
  TMDI = class(TForm)
    Menu: TPopupMenu;
    CONSULTA1: TMenuItem;
    SAIRDOPROGRAMA1: TMenuItem;
    RELATRIOS1: TMenuItem;
    VERSO1: TMenuItem;
    procedure CONSULTA1Click(Sender: TObject);
    procedure SAIRDOPROGRAMA1Click(Sender: TObject);
    procedure RELATRIOS1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure VERSO1Click(Sender: TObject);
  private
    { Private declarations }
  public
    procedure mostramenu;
    { Public declarations }
  end;

var
  MDI: TMDI;

implementation

uses Mostra, Relata, busca, grid_consulta; //uAbout;

{$R *.dfm}

procedure TMDI.CONSULTA1Click(Sender: TObject);
begin
  consulta.Show;
end;

procedure TMDI.SAIRDOPROGRAMA1Click(Sender: TObject);
begin
  mdi.Close;
end;

procedure TMDI.RELATRIOS1Click(Sender: TObject);
begin
  frmRelata.Show;
end;

//FUNÇÃO CRIADA PARA EVITAR BARRA DE ROLAGENS NO MDI
function ClientWindowProc(wnd: HWND; msg: Cardinal; wparam, lparam: Integer ): Integer; stdcall;
var
  f: Pointer;
begin
  f := Pointer( GetWindowLong( wnd, GWL_USERDATA ));
  if msg=WM_NCCALCSIZE then begin
    if ((GetWindowLong( wnd, GWL_STYLE ) and (WS_HSCROLL or WS_VSCROLL))) <> 0 then
      SetWindowLong(wnd, GWL_STYLE, GetWindowLong(wnd, GWL_STYLE) and not (WS_HSCROLL or WS_VSCROLL));
  end;
  Result := CallWindowProc(f, wnd, msg, wparam, lparam);
end;

procedure TMDI.FormCreate(Sender: TObject);
begin
 if ClientHandle <> 0 then begin
    if (not (GetWindowLong(ClientHandle, GWL_USERDATA) <> 0)) then begin
      SetWindowLong(ClientHandle, GWL_USERDATA, SetWindowLong(ClientHandle, GWL_WNDPROC, integer(@ClientWindowProc)));
    end;
  end;
end;

procedure TMDI.mostramenu;
begin
  if (MDI.WindowState=wsMaximized) then begin
      MDI.Menu.Popup(0,0);
  end
  else begin
    MDI.Refresh;
    MDI.Menu.Popup(MDI.Left,MDI.Top);
  end;
end;



procedure TMDI.VERSO1Click(Sender: TObject);
begin
  //frmAbout.showmodal;
end;

end.
