unit uMonitor;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, FileUtil,
  LResources, StdCtrls, ComCtrls, DBGrids, ZConnection, ZDataset, Windows,
  ShellApi, db, Messages, IdMessage, IdComponent, IdTCPConnection, IdSMTP,
  IdAttachmentFile, IdSSLOpenSSL;
const
  WM_TRAYICON = WM_USER+1;

type

  { TfrmMonitor }

  TfrmMonitor = class(TForm)
    btnAtualiza: TButton;
    btnCiente: TButton;
    btnFecha: TButton;
    btnMinimiza: TButton;
    btnSobre: TButton;
    btnDevRec: TButton;
    btnDevAtu: TButton;
    dbgDev: TDBGrid;
    dtsDev: TDataSource;
    dbgLOG: TDBGrid;
    dtsDbg: TDataSource;
    IdMessage1: TIdMessage;
    Image1: TImage;
    PageControl1: TPageControl;
    Panel1: TPanel;
    Panel2: TPanel;
    qryDbg: TZQuery;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Timer1: TTimer;
    TrayIcon1: TTrayIcon;
    ZConx: TZConnection;
    ZQuery1: TZQuery;
    qryDev: TZQuery;
    procedure btnAtualizaClick(Sender: TObject);
    procedure btnCienteClick(Sender: TObject);
    procedure btnDevAtuClick(Sender: TObject);
    procedure btnDevRecClick(Sender: TObject);
    procedure btnDevTdsClick(Sender: TObject);
    procedure btnFechaClick(Sender: TObject);
    procedure btnMinimizaClick(Sender: TObject);
    procedure btnSobreClick(Sender: TObject);
    procedure dbgDevTitleClick(Column: TColumn);
    procedure FormCloseQuery(Sender: TObject; var CanClose: boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TabSheet2Exit(Sender: TObject);
  private
    procedure WMTrayIcon(var Msg: TMessage); message WM_TRAYICON;
  public

  end;

var
  frmMonitor: TfrmMonitor;

implementation

Uses uAviso, uSobre;

var
  Sufixo: string;
  InitialCatalog: string;
  UserId: string;
  Password: string;
  DataSource: string;

  
{$R *.lfm}

{ TfrmMonitor }

procedure TfrmMonitor.FormCreate(Sender: TObject);
var
  NotifyIconData: TNotifyIconDataW;
  lTeste: boolean;
begin
  lTeste:=False;
  if lTeste then begin
    InitialCatalog:='totvs';
    UserId        :='sa';
    Password      :='sa';
    DataSource    :='WIN7_TESTE\SQLEXPRESS';
    Sufixo        :='990';
  end else begin
    InitialCatalog:='TOTVS_PRODUCAO';
    UserId        :='sa';
    Password      :='Schwarzenegger99';
    DataSource    :='VSRV-SQL\SQLDBENGINE';
    Sufixo        :='010';
  end;
  //
  Application.ShowMainForm:=false;
  with NotifyIconData do begin
    hWnd:= Self.Handle;
    uId:=0;
    uCallBackMessage:=WM_TRAYICON;
    uFlags:=NIF_ICON or NIF_TIP or NIF_MESSAGE;
    hIcon:=Application.Icon.Handle;
    szTip:='Monitor de Eventos';
  end;
  Shell_NotifyIconW(NIM_ADD,@NotifyIconData);
  //
  ZConx.Database:='Provider=SQLOLEDB.1;Password='+Password+
  ';Persist Security Info=True;User ID='         +UserId+
  ';Initial Catalog='                            +InitialCatalog+
  ';Data Source='                                +DataSource;
  Zconx.Protocol:='ado';
  Zconx.LoginPrompt:=False;
  try
    zConx.Connected:=true;
    // verifica base totvs
    zquery1.Close;
    zquery1.SQL.Clear;
    zquery1.SQL.Add('USE ['+InitialCatalog+']');
    zquery1.SQL.Add('SELECT *');
    zquery1.SQL.Add(' FROM INFORMATION_SCHEMA.TABLES (NOLOCK)');
    zquery1.SQL.Add(' WHERE TABLE_NAME = '+quotedstr('SA1'+Sufixo));
    zquery1.Open;
    if zquery1.EOF then begin
      showmessage('Base TOTVS Não encontrada !');
    end else begin
      // verifica tabela de log
      zquery1.Close;
      zquery1.SQL.Clear;
      zquery1.SQL.Add('USE ['+InitialCatalog+']');
      zquery1.SQL.Add('SELECT *');
      zquery1.SQL.Add(' FROM INFORMATION_SCHEMA.TABLES (NOLOCK)');
      zquery1.SQL.Add(' WHERE TABLE_NAME = '+quotedstr('MONSCP'));
      zquery1.Open;
      if zquery1.EOF then begin
        // CRIA TABELA DE CONTROLE/LOG
        zquery1.Close;
        zquery1.SQL.Clear;
        zquery1.SQL.Add('USE ['+InitialCatalog+']');
        zquery1.SQL.Add(' SET ANSI_NULLS ON');
        zquery1.SQL.Add(' SET QUOTED_IDENTIFIER ON');
        zquery1.SQL.Add(' CREATE TABLE [dbo].[MONSCP](');
        zquery1.SQL.Add('	[CPNUM] [varchar](6) NULL,');
        zquery1.SQL.Add('	[CPSOLICIT] [varchar](25) NULL,');
        zquery1.SQL.Add('	[CPEMISSAO] [varchar](8) NULL,');
        zquery1.SQL.Add('	[CPPRODUTO] [varchar](15) NULL,');
        zquery1.SQL.Add('	[CPQUANT] [float] NULL,');
        zquery1.SQL.Add('	[LEITURA] [varchar](14) NULL,');
        zquery1.SQL.Add('	[CIENCIA] [varchar](14) NULL,');
        zquery1.SQL.Add('	[DTHRLEI] [varchar](14) NULL,');
        zquery1.SQL.Add('	[DTHRCIE] [varchar](14) NULL,');
        zquery1.SQL.Add('	[STATUS] [varchar](3) NULL');
        zquery1.SQL.Add('	[SLDATU] [float] NULL');
        zquery1.SQL.Add('	[SLDDSP] [float] NULL');
        zquery1.SQL.Add('	[ENTREGA] [varchar](14) NULL');
        zquery1.SQL.Add('	[STATUS] [varchar](4) NULL');
        zquery1.SQL.Add('	[DESCRI] [varchar](50) NULL');
        zquery1.SQL.Add(' ) ON [PRIMARY]');
        zquery1.ExecSQL;
      end;
      btnAtualizaClick(self);
    end;
  except
    showmessage('Nao foi possivel conectar o Servidor ou Base TOTVS');
    application.Terminate;
  end;
end;

procedure TfrmMonitor.btnAtualizaClick(Sender: TObject);
var
  ultscp: string;
  stts,hrcie, hrlei, leit, cien: string;
  pricarga: boolean;
  qtdantes: integer;
begin
  //
  ultscp:='      ';
  stts  :='   ';
  qtdantes:=0;
  hrcie :=stringofchar(' ',14);
  hrlei :=formatdatetime('yyyymmdd hh:mm', now);
  leit  :=formatdatetime('dd/mm/yy hh:mm', now);
  cien  :=hrcie;
  //
  zQuery1.Close;
  zQuery1.SQL.Clear;
  zQuery1.SQL.Add('SELECT COUNT(*) AS MXNUM FROM MONSCP (NOLOCK)');
  zquery1.Open;
  qtdantes:=zquery1.fieldbyname('MXNUM').AsInteger;
  //
  zQuery1.Close;
  zQuery1.SQL.Clear;
  zQuery1.SQL.Add('SELECT MAX(CPNUM) AS MXNUM FROM MONSCP (NOLOCK)');
  zquery1.Open;
  if not zquery1.EOF then ultscp:=zquery1.fieldbyname('MXNUM').AsString;
  pricarga:=(ultscp='      ');
  if pricarga then begin
    hrcie:=hrlei;
    cien :=leit;
  end;
  //
  zquery1.Close;
  zQuery1.SQL.Clear;
  zQuery1.SQL.Add('INSERT INTO MONSCP (CPNUM, CPSOLICIT, CPEMISSAO, CPPRODUTO, CPQUANT, LEITURA, CIENCIA, DTHRLEI, DTHRCIE, STATUS)');
  zQuery1.SQL.Add(' (SELECT CP_NUM, CP_SOLICIT, CONVERT(VARCHAR(8), CAST(CP_EMISSAO AS DATETIME),3), CP_PRODUTO, CP_QUANT, ');
  zQuery1.SQL.Add(quotedstr(leit) +',');
  zQuery1.SQL.Add(quotedstr(cien) +',');
  zQuery1.SQL.Add(quotedstr(hrlei)+',');
  zQuery1.SQL.Add(quotedstr(hrcie)+',');
  zQuery1.SQL.Add(quotedstr(stts));
  zQuery1.SQL.Add(' FROM SCP'+Sufixo+' CP (NOLOCK)');
  zQuery1.SQL.Add(' WHERE CP_NUM>'+quotedstr(ultscp)+' AND CP.D_E_L_E_T_='+quotedstr(' ')+')');
  zQuery1.ExecSQL;
  //
  qryDbg.Close;
  qryDbg.Open;
  //
  zQuery1.Close;
  zQuery1.SQL.Clear;
  zQuery1.SQL.Add('SELECT COUNT(*) AS MXNUM FROM MONSCP (NOLOCK)');
  zquery1.Open;
  if qtdantes<zquery1.fieldbyname('MXNUM').AsInteger then begin
    frmAviso.Label2.Caption:='EVENTO COLETADO AS '+leit;
    frmAviso.Label3.Caption:='Solicitação ao Armazém Incluida no Sistema.';
    frmAviso.ShowModal;
  end;
  Panel2.Caption:='Ult. Atualização : '+leit;
  //-----------------------------------------------------------
  // leef - machado - ch 62015 - 07/11/22
  // atualiza grid de devoluções de empenhos.
  qryDev.Close;
  qryDev.SQL.Clear;
  qryDev.SQL.Add('SELECT TOP 100 Z1_CODIGO, Z1_DESCRI, Z1_OP, Z1_QUANT, Z1_OBERV, Z1_DTINC, Z1_DTCON, Z1_DTBAI');
  qryDev.sql.add(' FROM SZ1010 WHERE D_E_L_E_T_<>'+quotedstr('*')+' ORDER BY Z1_DTCON, Z1_OP');
  qryDev.open;
  //-----------------------------------------------------------
end;

procedure TfrmMonitor.btnCienteClick(Sender: TObject);
var
  hrcie, cien, vcpnum: string;
begin
  hrcie :=formatdatetime('yyyymmdd hh:mm', now);
  cien  :=formatdatetime('dd/mm/yy hh:mm', now);
  vcpnum:=qrydbg.FieldByName('CPNUM').asstring;
  zquery1.Close;
  zQuery1.SQL.Clear;
  zQuery1.SQL.Add('UPDATE MONSCP SET DTHRCIE='+quotedstr(hrcie)+',');
  zQuery1.SQL.Add(' CIENCIA='+quotedstr(cien)+' WHERE CPNUM='+QUOTEDSTR(vcpnum));
  zQuery1.SQL.Add(' AND DTHRCIE='+quotedstr(''));
  zQuery1.ExecSQL;
  qryDbg.Close;
  qryDbg.Open;
  //
  qrydbg.Locate('CPNUM',vcpnum,[]);
end;

procedure TfrmMonitor.btnDevAtuClick(Sender: TObject);
begin
  qrydev.Close;
  qrydev.Open;
end;

procedure TfrmMonitor.btnDevRecClick(Sender: TObject);
var
  cCodigo, cOp, cDtCon, cDtInc: string;
begin
  cDtCon :=trim(qrydev.FieldByName('Z1_DTCON').asstring);
  cDtInc :=trim(qrydev.FieldByName('Z1_DTINC').asstring);
  if cDtCon='' then begin
    cDtCon :=formatdatetime('dd/mm/yy hh:mm', now);
    cCodigo:=qrydev.FieldByName('Z1_CODIGO').asstring;
    cOp    :=qrydev.FieldByName('Z1_OP').asstring;
    zquery1.Close;
    zQuery1.SQL.Clear;
    zQuery1.SQL.Add('UPDATE SZ1010 SET Z1_DTCON='+quotedstr(cDtCon));
    zQuery1.SQL.Add(' WHERE Z1_CODIGO='+QUOTEDSTR(cCodigo)+' AND Z1_OP='+quotedstr(cOp));
    zQuery1.SQL.Add(' AND Z1_DTINC='+QUOTEDSTR(cDtInc)+' AND Z1_DTCON='+QUOTEDSTR(''));
    zQuery1.ExecSQL;
    showmessage('Recebimento registrado.');
    qryDev.Close;
    qryDev.Open;
  end else begin
    showmessage('Recebimento já registrado em '+cDtCon);
  end;
end;

procedure TfrmMonitor.btnDevTdsClick(Sender: TObject);
begin

end;

procedure TfrmMonitor.btnFechaClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmMonitor.btnMinimizaClick(Sender: TObject);
begin
  timer1.Enabled:=true;
  frmMonitor.Hide;
end;

procedure TfrmMonitor.btnSobreClick(Sender: TObject);
begin
  frmSobre.ShowModal;
end;

procedure TfrmMonitor.dbgDevTitleClick(Column: TColumn);
begin
  qrydev.IndexFieldNames:=Column.FieldName;
end;

procedure TfrmMonitor.FormCloseQuery(Sender: TObject; var CanClose: boolean);
begin
  CanClose:=false;
  frmMonitor.Hide;
end;

procedure TfrmMonitor.FormDestroy(Sender: TObject);
var
  NotifyIconData: TNotifyIconDataW;
begin
  with NotifyIconData do begin
    hWnd:= Self.Handle;
    uId:=0;
    uFlags:=0;
  end;
  Shell_NotifyIconW(NIM_DELETE,@NotifyIconData);
end;

procedure TfrmMonitor.FormShow(Sender: TObject);
begin
  PageControl1.ActivePageIndex:=0;
end;

procedure TfrmMonitor.TabSheet2Exit(Sender: TObject);
begin
  timer1.Enabled:=true;
end;

procedure TfrmMonitor.WMTrayIcon(var Msg: TMessage);
var
  pt: TPoint;
begin
  if Msg.LParam=WM_RBUTTONDOWN then begin
    GetCursorPos(Pt);
    //PopUpMenu1.Popup(Pt.X,Pt.Y);
    end
  else if Msg.LParam= WM_LBUTTONDBLCLK then
    frmMonitor.Show;
end;


end.

