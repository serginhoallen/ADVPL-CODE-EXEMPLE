unit uApontOs;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, db, Forms, Controls, Graphics, Dialogs, DBCtrls, DBGrids,
  StdCtrls, ExtCtrls, ZConnection, ZDataset, fpjson, jsonparser, fphttpclient,
  Grids, UniqueInstance, DateUtils;

type

  { TfrmOs }

  TfrmOs = class(TForm)
    btnSai: TButton;
    btnAjuda: TButton;
    btnTesta: TButton;
    btnAtualiza: TButton;
    dbgEmAtend: TDBGrid;
    dtsSZO: TDataSource;
    edtNomFun: TEdit;
    edtOs: TEdit;
    edtFunc: TEdit;
    edtCodBarra: TEdit;
    Image1: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    lbltEmUso: TLabel;
    Panel1: TPanel;
    qrySZOR_E_C_N_O_: TLargeintField;
    qrySZOT1_NOME: TStringField;
    qrySZOT9_NOME: TStringField;
    qrySZOTJ_CODBEM: TStringField;
    qrySZOZODTFIM: TDateTimeField;
    qrySZOZODTINICI: TDateTimeField;
    qrySZOZO_CODIGO: TStringField;
    qrySZOZO_DTFIM: TStringField;
    qrySZOZO_DTINICI: TStringField;
    qrySZOZO_FILIAL: TStringField;
    qrySZOZO_HOFIM: TStringField;
    qrySZOZO_HOINICI: TStringField;
    qrySZOZO_ORDEM: TStringField;
    qrySZOZO_PLANO: TStringField;
    qrySZOZO_TIPOREG: TStringField;
    TimerAtualiza: TTimer;
    TimerEmUso: TTimer;
    UniqueInstance1: TUniqueInstance;
    ZConLite: TZConnection;
    ZConMSSQL: TZConnection;
    qrySZO: TZQuery;
    qryAux: TZQuery;
    qryRecno: TZReadOnlyQuery;
    procedure btnAtualizaClick(Sender: TObject);
    procedure btnSaiClick(Sender: TObject);
    procedure btnAjudaClick(Sender: TObject);
    procedure btnTestaClick(Sender: TObject);
    procedure dbgEmAtendDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure edtCodBarraExit(Sender: TObject);
    procedure edtCodBarraKeyPress(Sender: TObject; var Key: char);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: char);
    procedure FormShow(Sender: TObject);
    procedure TimerAtualizaTimer(Sender: TObject);
    procedure TimerOciosoStartTimer(Sender: TObject);
    procedure TimerEmUsoTimer(Sender: TObject);
    function prxrecno(palias: string): integer;
    function prxrela: string;
    procedure GravaSTL(zorecno: integer);
    function tanoutra: boolean;
    function ehfinal: boolean;
  private

  public

  end;

var
  frmOs: TfrmOs;

implementation

uses
  uAviso, uOrientacoes;

var
  cFilAnt, cAdmin: String;
  tEmUso: integer;
{$R *.lfm}

{ TfrmOs }

procedure TfrmOs.TimerEmUsoTimer(Sender: TObject);
begin
  tEmUso:=tEmUso+1;
  if tEmUso>15 then begin
    tEmUso:=0;
    // timer que controla o tempo maximo de preenchimento (30 s)
    TimerEmUso.Enabled:=false;
    TimerAtualiza.Enabled:=True;
    edtCodBarra.Clear;
    edtOs.Clear;
    edtFunc.Clear;
    edtNomFun.Clear;
    edtCodBarra.SetFocus;
  end;
  lbltEmUso.Caption:='U = '+inttostr(tEmUso);
end;

procedure TfrmOs.FormShow(Sender: TObject);
begin
  tEmUso:=0;
  cFilAnt:=paramstr(1);
  cAdmin :=paramstr(2);
  if cFilAnt='' then begin
    frmAjuda.ShowModal;
    application.Terminate;
  end;
  ZConMSSQL.Connected:=True;
  if ZConMSSQL.Connected then begin
    qrySZO.Close;
    qrySZO.ParamByName('ZOFILIAL').AsString:=cFilAnt;
    qrySZO.Open;
  end;
  btnTesta.Enabled:=(cAdmin='Admin');
  frmOs.Caption:=frmOs.Caption+' - '+cFilAnt;
  if fileexists('logo.jpg') then begin
    Image1.Picture.LoadFromFile('logo.jpg');
  end else begin
    frmAjuda.ShowModal;
  end;
end;

procedure TfrmOs.TimerAtualizaTimer(Sender: TObject);
begin
  qrySzo.Close;
  qrySzo.Open;
  edtCodBarra.Clear;
  edtOs.Clear;
  edtFunc.Clear;
  edtNomFun.Clear;
  edtCodBarra.SetFocus;
end;

procedure TfrmOs.TimerOciosoStartTimer(Sender: TObject);
begin
  tEmUso:=0;
end;

procedure TfrmOs.edtCodBarraExit(Sender: TObject);
var
  vAgora: string;
  tjcodbar, t1codfunc, seqrela, tjplano: string;
  valbar, r_e_c_n_o_, zorecno:integer;
begin
  qryAux.Close;
  qryAux.SQL.Clear;
  vAgora  :='';
  tjplano :='';
  if edtCodBarra.Text='' then exit;
  valbar  :=strtoint(copy(edtCodBarra.Text,5,7));
  if valbar<999999 then begin
    {cracha}
    t1codfunc:=copy(edtCodBarra.Text,6,6);
    qryAux.SQL.Add('SELECT * FROM ST1010 WITH (NOLOCK) WHERE T1_CODFUNC='+quotedstr(t1codfunc)+' AND D_E_L_E_T_='+quotedstr(' '));
    qryAux.SQL.Add(' AND T1_FILIAL='+quotedstr(copy(cFilAnt,1,2)));
    qryAux.Open;
    if qryAux.EOF then begin
      frmAviso.mmoAviso.Clear;
      frmAviso.mmoAviso.Lines:=qryAux.SQL;
      frmAviso.mmoAviso.lines.Add('Crachá Inválido !');
      frmAviso.mmoAviso.lines.Add(copy(cFilAnt,1,2)+'/'+t1codfunc);
      frmaviso.ShowModal;
      edtCodBarra.Clear;
      edtCodBarra.SetFocus;
      exit;
    end;
    edtfunc.Text  :=qryAux.FieldByName('T1_CODFUNC').AsString;
    edtNomFun.Text:=qryAux.FieldByName('T1_NOME').AsString;
    edtCodBarra.Clear;
    edtCodBarra.SetFocus;
    qryAux.Close;
    TimerAtualiza.Enabled:=False;
    timerEmUso.Enabled:=true;
  end else begin
    {O.S.}
    tjcodbar:=copy(edtCodBarra.Text,6,6);
    qryAux.SQL.Add('SELECT * FROM STJ010 WITH (NOLOCK) WHERE TJ_ORDEM='+quotedstr(tjcodbar)+' AND D_E_L_E_T_='+quotedstr(' '));
    qryAux.SQL.Add(' AND TJ_FILIAL='+quotedstr(copy(cFilAnt,1,6)));
    qryAux.Open;
    if qryAux.EOF then begin
      frmAviso.mmoAviso.Clear;
      frmAviso.mmoAviso.Clear;
      frmAviso.mmoAviso.Lines:=qryAux.SQL;
      frmAviso.mmoAviso.lines.Add('O.S. Inválida para esta Filial !');
      frmaviso.ShowModal;
      edtCodBarra.Clear;
      edtCodBarra.SetFocus;
      exit;
    end;
    edtOS.Text    :=qryAux.FieldByName('TJ_ORDEM').AsString;
    edtCodBarra.Clear;
    edtCodBarra.SetFocus;
    qryAux.Close;
    TimerAtualiza.Enabled:=False;
    timerEmUso.Enabled:=true;
  end;
  // -------------------------------------------------------------------------
  {// verifica se o func ja esta em uma OS, se estiver, encerra.
  qryAux.Close;
  qryAux.sql.Clear;
  qryAux.sql.Add('SELECT * FROM SZO010 WHERE ZO_FILIAL='+quotedstr(cFilAnt));
  qryAux.sql.Add(' AND ZO_CODIGO='+quotedstr(edtFunc.Text));                       VERIFICAR
  qryAux.sql.Add(' AND ZO_DTFIM='+quotedstr(''));
  qryAux.Open;
  if not qryAux.Eof then begin
    edtOS.Text:=qryAux.FieldByName('ZO_ORDEM').AsString;
  end;
  qryAux.Close;}
  // -------------------------------------------------------------------------
  vAgora:=formatdatetime('hh:mm',now);
  if (edtOs.Text<>'') and (edtfunc.Text<>'') then begin
    {verifica se o funcionario ja esta associado a outra OS}
    if tanoutra then begin
      frmAviso.mmoAviso.Clear;
      frmAviso.mmoAviso.lines.Add('Funcionario Já Atendendo outra OS : '+qryAux.FieldByName('ZO_ORDEM').AsString);
      frmaviso.ShowModal;
      edtOs.Clear;
      edtFunc.Clear;
      edtNomFun.Clear;
      exit;
    end;
    if ehfinal then begin
      {eh finalização}
      zorecno:=qryAux.FieldByName('R_E_C_N_O_').AsInteger;  // recno da os que estiver aberta no momento.
      qryAux.Close;
      qryAux.sql.Clear;
      qryAux.sql.Add('UPDATE SZO010 SET ZO_DTFIM='+quotedstr(formatdatetime('yyyymmdd',date)));
      qryAux.sql.Add(' , ZO_HOFIM='+quotedstr(vAgora));
      qryAux.sql.Add(' WHERE R_E_C_N_O_='+inttostr(zorecno));
      qryAux.ExecSQL;
      qrySZO.Close;
      qrySZO.Open;
      //
      //rotina para lancar no protheus via REST
      GravaSTL( zorecno );
      //
      edtOs.Clear;
      edtFunc.Clear;
      edtNomFun.Clear;
      TimerEmUso.Enabled:=False;
      TimerAtualiza.Enabled:=True;
      exit;
    end else begin
      {inclusao nova. procura na STJ para obter dados.}
      qryAux.Close;
      qryAux.sql.Clear;
      qryAux.sql.Add('SELECT TJ_FILIAL, TJ_ORDEM, TJ_PLANO');
      qryAux.sql.Add(' FROM STJ010 TJ WITH (NOLOCK)');
      qryAux.sql.Add(' WHERE TJ_FILIAL='+quotedstr(cFilAnt));
      qryAux.sql.Add(' AND TJ_ORDEM='+quotedstr(edtOS.Text));
      qryAux.sql.Add(' AND D_E_L_E_T_='+quotedstr(' '));
      qryAux.Open;
      if qryAux.EOF then begin
        frmAviso.mmoAviso.Clear;
        frmAviso.mmoAviso.lines.Add('O.S. Não Localizada !');
        frmaviso.ShowModal;
      end else begin
        tjplano:=qryAux.FieldByName('TJ_PLANO').AsString;
        r_e_c_n_o_:=prxrecno('SZO010');
        seqrela   :=prxrela;
        qryAux.Close;
        qryAux.sql.Clear;
        qryAux.sql.Add('INSERT INTO SZO010 (ZO_FILIAL, ZO_TIPOREG, ZO_ORDEM, ZO_CODIGO, ZO_DTINICI, ZO_HOINICI, R_E_C_N_O_, ZO_SEQRELA, ZO_PLANO) VALUES (');
        qryAux.sql.Add( quotedstr(cFilAnt)+','+quotedstr('M')+','+ quotedstr(edtOS.Text)+','+quotedstr(edtFunc.Text)+','+quotedstr(formatdatetime('yyyymmdd',date))+','+quotedstr(vAgora)+','+INTTOSTR(R_E_C_N_O_)+','+quotedstr(seqrela)+','+quotedstr(tjplano)+')');
        qryAux.ExecSQL;
        qryAux.close;
        qrySZO.Close;
        qrySZO.Open;
        dbgEmAtend.Repaint;
        frmAviso.mmoAviso.Clear;
        frmAviso.mmoAviso.lines.Add('Apontamento Iniciado Com Sucesso !');
        frmaviso.ShowModal;
        // chave unica : TL_FILIAL+TL_ORDEM+TL_PLANO+TL_TAREFA+TL_TIPOREG+TL_CODIGO+TL_SEQRELA+TL_SEQTARE //
        // qrySZO.Locate('ZO_FILIAL, ZO_ORDEM, ZO_CODIGO, ZO_HOFIM',cFilAnt+edtOS.Text+edtFunc.Text+vhofim, []);
      end;
      TimerEmUso.Enabled:=False;
      TimerAtualiza.Enabled:=True;
      edtOs.Clear;
      edtFunc.Clear;
      edtNomFun.Clear;
    end;
  end;
  edtCodBarra.Clear;
end;

procedure TfrmOs.edtCodBarraKeyPress(Sender: TObject; var Key: char);
begin  // forca onexit
  if length(edtCodBarra.Text)=11 then begin
    SelectNext(Sender as tWinControl, True, True);
    Key := #0;
  end;
end;

procedure TfrmOs.FormCreate(Sender: TObject);
begin
end;

procedure TfrmOs.FormKeyPress(Sender: TObject; var Key: char);
begin
  with Sender do begin
    if Key = #13 then begin
      SelectNext(Sender as tWinControl, True, True);
      Key := #0;
    end;
  end;
end;

procedure TfrmOs.dbgEmAtendDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  zodtfim, strdtinici: string;
  antes: TDateTime;
  tempo: integer;
begin
  // destaca tarefas com mais de 6 horas ininterruptas
  strdtinici:=formatdatetime('dd/mm/yyyy',  qrySZO.FieldByName('ZODTINICI').AsDateTime);
  strdtinici:=strdtinici+' '+qrySZO.FieldByName('ZO_HOINICI').AsString;
  antes:= StrToDAteTime(strdtinici);
  tempo:= SecondsBetween(now, antes);
  zodtfim  :=qrySZO.FieldByName('ZODTFIM').AsString;
  If ((zodtfim='') and (tempo>21600)) then begin
    DbgEmAtend.Canvas.Font.Color:= clRed;
    DbgEmAtend.Canvas.Font.Style:= [fsBold];
  end;
  dbgEmAtend.Canvas.FillRect(Rect);
  dbgEmAtend.DefaultDrawColumnCell(Rect, DataCol, Column, State);
end;

procedure TfrmOs.btnSaiClick(Sender: TObject);
begin
  close;
end;

procedure TfrmOs.btnAtualizaClick(Sender: TObject);
begin
  qrySZO.Close;
  qrySZO.Open;
end;

procedure TfrmOs.btnAjudaClick(Sender: TObject);
begin
  frmAjuda.ShowModal;
end;

procedure TfrmOs.btnTestaClick(Sender: TObject);
var
  zorecno: integer;
begin
  edtos.Text  :=qrySZO.FieldByName('ZO_ORDEM').ASSTRING;
  edtFunc.Text:=qrySZO.FieldByName('ZO_CODIGO').ASSTRING;
  zorecno     :=qrySZO.FieldByName('R_E_C_N_O_').AsInteger;
  gravastl(zorecno);
end;

function TfrmOs.prxrecno(palias: string): integer;
var
  r_e_c_n_o_: integer;
begin
   qryRecno.Close;
   qryRecno.SQL.Clear;
   qryRecno.SQL.Add('SELECT MAX(R_E_C_N_O_) AS R_E_C_N_O_ FROM '+palias+' (NOLOCK)');
   qryRecno.Open;
   r_e_c_n_o_:=qryRecno.FieldByName('R_E_C_N_O_').AsInteger+1;
   result:=r_e_c_n_o_;
end;

function TfrmOs.prxrela: String;
var
  seqrela: string;
begin
  qryRecno.Close;
  qryRecno.SQL.Clear;
  qryRecno.SQL.Add('SELECT MAX(ZO_SEQRELA) AS SEQRELA FROM SZO010 (NOLOCK) WHERE ZO_FILIAL='+cFilAnt+' AND ZO_ORDEM='+QUOTEDSTR(edtOS.Text));
  qryRecno.Open;
  seqrela:=qryRecno.FieldByName('SEQRELA').AsString;
  if seqrela='' then seqrela:='0';
  seqrela:=inttostr(strtoint(seqrela)+1);
  result:=seqrela
end;

procedure TfrmOs.GravaSTL(zorecno: integer);
const url = 'http://192.168.0.11:8099/rest/gravastl';
var
  postJson: TJSONObject;
  responseData: String;
  oldcursor: TCursor;
begin
  edtCodBarra.Enabled:=false;
  oldcursor:=screen.Cursor;
  Screen.Cursor := crHourGlass;
  qryAux.Close;
  qryAux.SQL.Clear;
  qryAux.SQL.Add('SELECT * FROM SZO010 WITH (NOLOCK) WHERE R_E_C_N_O_='+INTTOSTR(zorecno));
  qryAux.Open;
  postJson := TJSONObject.Create;
  postJson.Add('zofilial' , qryAux.fieldbyname('ZO_FILIAL').AsString);
  postJson.Add('zoordem'  , qryAux.fieldbyname('ZO_ORDEM' ).AsString);
  postJson.Add('zoseqrela', qryAux.fieldbyname('ZO_SEQRELA').AsString);
  postJson.Add('zocodigo' , qryAux.fieldbyname('ZO_CODIGO').AsString);
  postJson.Add('zodtinici', qryAux.fieldbyname('ZO_DTINICI').AsString);
  postJson.Add('zohoinici', qryAux.fieldbyname('ZO_HOINICI').AsString);
  postJson.Add('zodtfim'  , qryAux.fieldbyname('ZO_DTFIM').AsString);
  postJson.Add('zohofim'  , qryAux.fieldbyname('ZO_HOFIM').AsString);
  postJson.Add('zoplano'  , qryAux.fieldbyname('ZO_PLANO').AsString);
  postJson.Add('zorecno'  , qryAux.fieldbyname('R_E_C_N_O_').AsInteger);
  //postJson.Add('body'   , 'It is so much fun');
  //postJson.Add('friends', TJSONArray.Create(['Bob', 'Anne']));
  //postJson.Add('userId' , 1);
  With TFPHttpClient.Create(Nil) do
  try
    AddHeader('Content-Type', 'application/json; charset=UTF-8');
    AddHeader('Accept'      , 'application/json');
    RequestBody := TStringStream.Create(postJson.AsJSON);
    responseData:= Post(url);
  finally
    Free;
  end;
  frmAviso.mmoAviso.Clear;
  //frmAviso.mmoAviso.lines.Add(responseData);
  // varifica se o registro foi corretamente incluido na STL
  qryRecno.Close;
  qryRecno.SQL.Clear;
  qryRecno.SQL.Add('SELECT COALESCE(TL_ZORECNO,0) AS TL_ZORECNO FROM STL010 WITH (NOLOCK) WHERE TL_ZORECNO='+inttostr(qryAux.fieldbyname('R_E_C_N_O_').AsInteger));
  qryRecno.Open;
  if qryRecno.FieldByName('TL_ZORECNO').asinteger>0 then
    frmAviso.mmoAviso.lines.Add('Registro Incluido com Sucesso')
  else
    frmAviso.mmoAviso.lines.Add('FALHA NO REGISTRO - AVISE TI');
  frmaviso.ShowModal;
  Screen.Cursor := OldCursor;
  edtCodBarra.Enabled:=true;
  edtCodBarra.setfocus;
end;

function TfrmOs.tanoutra: boolean;
begin
  qryAux.Close;
  qryAux.sql.Clear;
  qryAux.sql.Add('SELECT * FROM SZO010 WITH (NOLOCK) WHERE ZO_FILIAL='+quotedstr(cFilAnt));
  qryAux.sql.Add(' AND ZO_CODIGO='+quotedstr(edtFunc.Text));
  qryAux.sql.Add(' AND ZO_DTFIM='+quotedstr(''));
  qryAux.sql.Add(' AND ZO_ORDEM<>'+quotedstr(edtOS.Text));
  qryAux.Open;
  result:=not qryAux.EOF;
end;

function TfrmOs.ehfinal: boolean;
begin
  { procura primeiro em SZO pois pode ser finalização.}
  qryAux.Close;
  qryAux.sql.Clear;
  qryAux.sql.Add('SELECT * FROM SZO010 WITH (NOLOCK) WHERE ZO_FILIAL='+quotedstr(cFilAnt));
  qryAux.sql.Add(' AND ZO_ORDEM='+quotedstr(edtOS.Text));
  qryAux.sql.Add(' AND ZO_CODIGO='+quotedstr(edtFunc.Text));
  qryAux.sql.Add(' AND ZO_DTFIM='+quotedstr(''));
  qryAux.Open;
  result:=not qryAux.EOF;
end;

{
SELECT ZO_FILIAL, ZO_ORDEM, ZO_CODIGO, CAST(ZO_DTINICI AS DATETIME) AS ZODTINICI
 , ZO_HOINICI
 , ZODTFIM=CASE ZO_DTFIM WHEN '' THEN NULL ELSE CAST(ZO_DTFIM  AS DATETIME) END
 , ZO_DTFIM
 , ZO_HOFIM, ZO_TIPOREG
 ,TJ_CODBEM
 ,T9_NOME
 ,T1_NOME
, ZO.R_E_C_N_O_ AS R_E_C_N_O_
, ZO_PLANO
 FROM SZO010 ZO
 LEFT JOIN STJ010 TJ ON (ZO_FILIAL=TJ_FILIAL AND ZO_ORDEM=TJ_ORDEM AND TJ.D_E_L_E_T_=' ')
 LEFT JOIN ST9010 T9 ON (TJ_FILIAL=T9_FILIAL AND TJ_CODBEM=T9_CODBEM AND T9.D_E_L_E_T_=' ')
 LEFT JOIN ST1010 T1 ON (ZO_CODIGO=T1_CODFUNC AND T1.D_E_L_E_T_=' ')
 WHERE ZO_DTINICI>=CONVERT(VARCHAR,DATEADD(DD,-30,GETDATE()),112)
 AND (ZO_DTFIM='' OR ZO_DTFIM>=CONVERT(VARCHAR,DATEADD(DD,-10,GETDATE()),112))
 AND ZO_TIPOREG='M'
 AND ZO.D_E_L_E_T_=' '
 ORDER BY ZO_ORDEM, ZO_DTFIM DESC
}


end.

