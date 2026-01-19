unit uAnalise;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ADODB, ComCtrls, ExtCtrls, Grids, DBGrids, DBCtrls,
  Mask, Buttons, frxClass, frxDBSet, System.UITypes, Datasnap.DBClient, MidasLib ;

type
  TSZ9 = record
     Z9FIL: array[1..10] of string;
     Z9PED: array[1..10] of string;
     Z9IPC: array[1..10] of string;
     Z9ITE: array[1..10] of string;
     Z9TIT: array[1..10] of string;
     Z9MED: array[1..10] of real;
     Z9IND: array[1..10] of real;
     Z9DES: array[1..10] of real;
     Z9TCK: array[1..10] of string;
     Z9RES: array[1..10] of string;
     Z9NAN: array[1..10] of string;
  end;
  TfrmAnalise = class(TForm)
    pgcAnalise: TPageControl;
    tbsAnalise: TTabSheet;
    ADOConnection1: TADOConnection;
    qryPatio: TADOQuery;
    dtsPatio: TDataSource;
    qryPatioZBB_TCK: TFloatField;
    qryPatioZBB_DATAEN: TStringField;
    qryPatioZBB_PESONF: TFloatField;
    qryPatioZBB_CDPROD: TStringField;
    qryPatioZBB_DSPROD: TStringField;
    qryPatioZBB_DSFORN: TStringField;
    qryPatioZBB_CANCEL: TFloatField;
    qryPatioZBB_HORAEN: TStringField;
    qryPatioZBB_STATUS: TStringField;
    dtsSZ9: TDataSource;
    qrySZ9: TADOQuery;
    qrySZ9Z9_TITULO: TStringField;
    qrySZ9Z9_MEDICAO: TFloatField;
    qrySZ9Z9_INDAPLI: TFloatField;
    qrySZ9Z9_DESCONT: TFloatField;
    qrySZ9Z9_RESP: TStringField;
    qryAux: TADOQuery;
    qryAux2: TADOQuery;
    qryPatioZBB_FILIAL: TStringField;
    qryPatioZBB_PESOLQ: TFloatField;
    qryPatioZBB_PLACAV: TStringField;
    qryPatioDataEn: TStringField;
    tbsLibera: TTabSheet;
    dtsAna: TDataSource;
    dbgLibera: TDBGrid;
    btnAtualizar: TBitBtn;
    qryZBM: TADOQuery;
    qryZBMZBM_FILIAL: TStringField;
    qryZBMZBM_PLACA: TStringField;
    qryZBMZBM_DATAEN: TStringField;
    qryZBMZBM_DATAAN: TStringField;
    qryZBMZBM_PRODUT: TStringField;
    qryZBMZBM_STATUS: TStringField;
    qryZBMD_E_L_E_T_: TStringField;
    qryZBMR_E_C_N_O_: TIntegerField;
    qryZBMENTRADA: TStringField;
    qryZBMSAIDA: TStringField;
    dtsZBM: TDataSource;
    qrySZ9aux: TADOQuery;
    tbsRelata: TTabSheet;
    Label2: TLabel;
    dtpDe: TDateTimePicker;
    Label3: TLabel;
    dtpAte: TDateTimePicker;
    edtNomFor: TEdit;
    edtNomProd: TEdit;
    btnBuscaFor: TButton;
    btnBuscaProd: TButton;
    edtCodFor: TEdit;
    edtCodProd: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    rdgConf: TRadioGroup;
    rdgOrdem: TRadioGroup;
    Button2: TButton;
    Button1: TButton;
    report: TfrxReport;
    dtsReport: TfrxDBDataset;
    qReport: TADOQuery;
    GroupBox1: TGroupBox;
    btnConclui: TButton;
    btnTroca: TButton;
    rdg1: TRadioGroup;
    dtpData: TDateTimePicker;
    btnMedicao: TButton;
    dbgCorrecoes: TDBGrid;
    Label8: TLabel;
    sqlCorrecoes: TADOQuery;
    qryPatioANALISE: TDateTimeField;
    Label7: TLabel;
    sqlZBB: TADOQuery;
    sqlZBBZBB_FILIAL: TStringField;
    sqlZBBZBB_TCK: TFloatField;
    sqlZBBZBB_PLACAV: TStringField;
    sqlZBBZBB_UF: TStringField;
    sqlZBBZBB_PLACAR: TStringField;
    sqlZBBZBB_PLAREB: TStringField;
    sqlZBBZBB_NOTAFI: TStringField;
    sqlZBBZBB_PESONF: TFloatField;
    sqlZBBZBB_CONTRA: TStringField;
    sqlZBBZBB_ORDVEN: TStringField;
    sqlZBBZBB_PESOEN: TFloatField;
    sqlZBBZBB_HORAEN: TStringField;
    sqlZBBZBB_PESOSA: TFloatField;
    sqlZBBZBB_DATASA: TStringField;
    sqlZBBZBB_HORASA: TStringField;
    sqlZBBZBB_PESOLQ: TFloatField;
    sqlZBBZBB_PESOCR: TFloatField;
    sqlZBBZBB_CDTRAN: TStringField;
    sqlZBBZBB_DSTRAN: TStringField;
    sqlZBBZBB_CDFORN: TStringField;
    sqlZBBZBB_DSFORN: TStringField;
    sqlZBBZBB_CDPROD: TStringField;
    sqlZBBZBB_DSPROD: TStringField;
    sqlZBBZBB_MOTORI: TStringField;
    sqlZBBZBB_OBS: TStringField;
    sqlZBBZBB_DAMBAL: TStringField;
    sqlZBBZBB_NF: TStringField;
    sqlZBBZBB_AE: TStringField;
    sqlZBBD_E_L_E_T_: TStringField;
    sqlZBBR_E_C_N_O_: TIntegerField;
    sqlZBBZBB_CANCEL: TFloatField;
    sqlZBBZBB_ENTSIM: TFloatField;
    sqlZBBZBB_SAISIM: TFloatField;
    sqlZBBZBB_STATUS: TStringField;
    sqlZBBZBB_RF: TStringField;
    sqlZBBZBB_INCOT: TStringField;
    sqlZBBZBB_FRPTON: TFloatField;
    sqlZBBZBB_EHVIAG: TStringField;
    sqlZBBZBB_OBSRF: TStringField;
    sqlZBBZBB_DATAAN: TStringField;
    sqlZBBZBB_ALT: TStringField;
    sqlZBBZBB_OPEENT: TStringField;
    sqlZBBZBB_OPESAI: TStringField;
    sqlZBBDATAENT: TDateTimeField;
    sqlZBBDATASAI: TDateTimeField;
    sqlZBBZBB_DATAEN: TStringField;
    dtsZBB: TDataSource;
    rdgTipoRel: TRadioGroup;
    medias: TfrxReport;
    cdsMedias: TClientDataSet;
    cdsMediasZBB_DSFORN: TStringField;
    cdsMediasZBB_CDPROD: TStringField;
    cdsMediasZBB_CDFORN: TStringField;
    cdsMediasTIPO: TStringField;
    cdsMediasUMIDADE: TFloatField;
    cdsMediasGORDURA: TFloatField;
    cdsMediasIMPUREZA: TFloatField;
    cdsMediasACIDEZ: TFloatField;
    dtsMedias: TfrxDBDataset;
    cdsMediasPESOTOT: TFloatField;
    cdsMediasCARGAS: TIntegerField;
    chkIncFil: TCheckBox;
    GroupBox2: TGroupBox;
    dbgPatio: TDBGrid;
    Label1: TLabel;
    edtTck: TEdit;
    btnInc: TButton;
    btnAtualiza: TButton;
    Label9: TLabel;
    Label10: TLabel;
    stsBar: TStatusBar;
    qrySZ9Z9_NAN: TStringField;
    Memo1: TMemo;
    procedure completadados;
    procedure qryPatioCalcFields(DataSet: TDataSet);
    procedure dtsSZ9StateChange(Sender: TObject);
    procedure qrySZ9BeforePost(DataSet: TDataSet);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure qryPatioAfterScroll(DataSet: TDataSet);
    procedure dtsPatioStateChange(Sender: TObject);
    procedure btnMedicaoClick(Sender: TObject);
    procedure btnAtualizaClick(Sender: TObject);
    procedure btnIncClick(Sender: TObject);
    procedure btnConcluiClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function HtStoC(par: String): string;
    procedure qryZBMCalcFields(DataSet: TDataSet);
    procedure btnAtualizarClick(Sender: TObject);
    procedure dtsZBMStateChange(Sender: TObject);
    procedure dbgLiberaDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure qryZBMAfterScroll(DataSet: TDataSet);
    procedure qryZBMBeforePost(DataSet: TDataSet);
    procedure qrySZ9AfterPost(DataSet: TDataSet);
    procedure btnTrocaClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure edtCodForExit(Sender: TObject);
    procedure edtCodProdExit(Sender: TObject);
    procedure btnBuscaForClick(Sender: TObject);
    procedure btnBuscaProdClick(Sender: TObject);
    procedure tbsRelataShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure rdgTipoRelClick(Sender: TObject);
    procedure duplica(ptk: string);
  private
    { Private declarations }
  public
    var login2: INTEGER;
  end;

var
  frmAnalise: TfrmAnalise;

  //calculadora
  NBASE:INTEGER;
  NINDICE:real;
  NQTDEORIG:INTEGER;
  NQTDECORR:INTEGER;
  NTOTDSC:INTEGER;
  NDSC: array [1..10] of integer = (0,0,0,0,0,0,0,0,0,0);
  X:integer;

implementation

uses uConsulta, uSenha, uOp;

{$R *.dfm}
procedure TfrmAnalise.completadados;
var cfar: string;
begin

  rdg1.ItemIndex:=-1;
  cfar:=qryPatio.fieldbyname('ZBB_CDPROD').asstring;
  if cfar='1120005' then rdg1.ItemIndex:=0;
  if cfar='1120007' then rdg1.ItemIndex:=1;
  if cfar='2010033' then rdg1.ItemIndex:=2;

  if (qryPatio.fieldbyname('ZBB_STATUS').asstring='LABOR') then begin
    dbgCorrecoes.Enabled:=true;
    btnMedicao.Enabled:=true;
    dbgPatio.Columns[3].ReadOnly:=true;

    qrySZ9.Close;
    qrySZ9.SQL.Clear;
    qrySZ9.SQL.Add('SELECT Z9_NAN, Z9_TITULO, Z9_MEDICAO, Z9_INDAPLI, Z9_DESCONT , Z9_RESP FROM SZ9010 WHERE ');
    qrySZ9.SQL.Add(' Z9_TCK='+#39+trim(qryPatio.fieldbyname('ZBB_TCK').asstring+#39+ 'AND Z9_TCK<>'+#39+#39));
    qrySZ9.SQL.Add(' AND D_E_L_E_T_='+#39+' '+#39);
    qrySZ9.SQL.Add(' ORDER BY Z9_NAN, Z9_ITEM');
    qrySZ9.Open;

    qrySZ9aux.Close;
    qrySZ9aux.SQL.Clear;
    qrySZ9aux.SQL.Add('SELECT Z9_NAN, Z9_TITULO, Z9_MEDICAO, Z9_INDAPLI, Z9_DESCONT , Z9_RESP FROM SZ9010 WHERE ');
    qrySZ9aux.SQL.Add(' Z9_TCK='+#39+trim(qryPatio.fieldbyname('ZBB_TCK').asstring+#39+ 'AND Z9_TCK<>'+#39+#39));
    qrySZ9aux.SQL.Add(' AND D_E_L_E_T_='+#39+' '+#39);
    qrySZ9aux.SQL.Add(' ORDER BY Z9_NAN, Z9_ITEM');
    qrySZ9aux.Open;
  end else begin
    if (qryPatio.fieldbyname('ZBB_PESOLQ').AsInteger>0) then
      dbgPatio.Columns[3].ReadOnly:=true
    else
     dbgPatio.Columns[3].ReadOnly:=false;
    dbgCorrecoes.Enabled:=false;
    btnMedicao.Enabled:=false;

    qrySZ9.Close;
    qrySZ9.SQL.Clear;
    qrySZ9.SQL.Add('SELECT Z9_NAN,Z9_TITULO, Z9_MEDICAO, Z9_INDAPLI, Z9_DESCONT , Z9_RESP FROM SZ9010 WHERE ');
    qrySZ9.SQL.Add(' Z9_TCK='+#39+'-1'+#39+ 'AND Z9_TCK<>'+#39+#39);
    qrySZ9.SQL.Add(' ORDER BY Z9_NAN, Z9_ITEM');
    qrySZ9.Open;

    qrySZ9aux.Close;
    qrySZ9aux.SQL.Clear;
    qrySZ9aux.SQL.Add('SELECT Z9_NAN,Z9_TITULO, Z9_MEDICAO, Z9_INDAPLI, Z9_DESCONT , Z9_RESP FROM SZ9010 WHERE ');
    qrySZ9aux.SQL.Add(' Z9_TCK='+#39+'-1'+#39+ 'AND Z9_TCK<>'+#39+#39);
    qrySZ9aux.SQL.Add(' ORDER BY Z9_NAN, Z9_ITEM');
    qrySZ9aux.Open;
  end;
end;

procedure TfrmAnalise.qryPatioCalcFields(DataSet: TDataSet);
begin
  qryPatioDataen.AsString:=copy(qryPatioZBB_Dataen.AsString,7,2)+'/'+
    copy(qryPatioZBB_Dataen.AsString,5,2)+'/'+copy(qryPatioZBB_Dataen.AsString,3,2)+
    ' '+qryPatioZBB_Horaen.AsString;
end;

procedure TfrmAnalise.dtsSZ9StateChange(Sender: TObject);
begin
  if (dtssZ9.State=dsInsert ) then begin
    qrySZ9.Refresh;
  end;
end;

procedure TfrmAnalise.qrySZ9BeforePost(DataSet: TDataSet);
begin
  //correcoes;
  qrysz9.FieldByName('Z9_RESP').AsString:='LABOR';
end;

procedure TfrmAnalise.FormCreate(Sender: TObject);
begin
  dtpData.Date:=date;
end;

procedure TfrmAnalise.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if CharinSet(Key, [',','.']) then  Key := ',';
  if key=#13 then begin
    key:=#0;
    if ((dbgCorrecoes.Focused) or (dbgCorrecoes.EditorMode)) then begin
      if (qrySZ9.Active) then begin
        qrySZ9.Next;
        if (qrySZ9.Eof) then Perform (CM_DialogKey, VK_TAB, 0);
        dbgCorrecoes.SelectedIndex:=1;
      end;
    end;
  end;
end;

procedure TfrmAnalise.qryPatioAfterScroll(DataSet: TDataSet);
begin
  completadados;
end;

procedure TfrmAnalise.dtsPatioStateChange(Sender: TObject);
begin
  if (dtsPatio.State=dsInsert ) then  begin
    qryPatio.Refresh;
  end;
end;

procedure TfrmAnalise.btnMedicaoClick(Sender: TObject);
var
  z9_contador:integer;
begin
  //previne falha de preenchimento do campo Z9_NAN
  qryAux.Close;
  qryAux.SQL.Clear;
  qryAux.SQL.Add('UPDATE SZ9010 SET Z9_NAN='+QUOTEDSTR('1')+' WHERE Z9_NAN='+QUOTEDSTR(''));
  qryAux.ExecSQL;
  qryAux.Close;

  if (qrySZ9.RecordCount>0) then begin
    showmessage('JÁ FOI GERADO ');
    end
  else begin
    qryAux.SQL.Clear;
    qryAux.SQL.Add('select MAX(R_E_C_N_O_) AS "VALOR" from SZ9010');
    qryAux.Open;
    z9_contador:=qryAux.fieldbyname('VALOR').asinteger;
    qryAux.Close;

    qryAux.SQL.Clear;
    qryAux.SQL.Add('SELECT * FROM SZ9010 WHERE ');
    qryAux.SQL.Add(' Z9_TCK='+#39+qryPatio.fieldbyname('ZBB_TCK').asstring+#39);
    qryAux.SQL.Add(' AND D_E_L_E_T_='+#39+' '+#39);
    qryAux.Open;

    if qryAux.RecordCount<1 then begin
      qryAux2.Close;
      qryAux2.SQL.Clear;
      qryAux2.SQL.Add('SELECT * FROM SZ6010 WHERE ');
      qryAux2.SQL.Add(' Z6_FILIAL='+#39+qryPatio.fieldbyname('ZBB_FILIAL').asstring+#39);
      qryAux2.SQL.Add(' AND Z6_PRODUTO='+#39+qryPatio.fieldbyname('ZBB_CDPROD').asstring+#39);
      qryAux2.SQL.Add(' AND Z6_TITULO<>'+#39+#39);
      qryAux2.SQL.Add(' AND D_E_L_E_T_<>'+#39+'*'+#39);
      qryAux2.Open;
      qryAux2.First;

      while (not  qryAux2.Eof) do begin
        z9_contador:=z9_contador+1;
        qryAux.Close;
        qryAux.SQL.Clear;
        qryAux.SQL.Add('INSERT INTO SZ9010 (Z9_FILIAL,Z9_TCK,Z9_ITEM,R_E_C_N_O_,Z9_TITULO, Z9_NAN) VALUES');
        qryAux.SQL.Add(' ('+#39+qryPatio.fieldbyname('ZBB_FILIAL').asstring+#39+',');
        qryAux.SQL.Add(#39+qryPatio.fieldbyname('ZBB_TCK').asstring+#39+',');
        qryAux.SQL.Add(#39+qryAux2.fieldbyname('Z6_ITEM').asstring+#39+',');
        qryAux.SQL.Add(#39+IntToStr(z9_contador)+#39+',');
        qryAux.SQL.Add(#39+qryAux2.fieldbyname('Z6_TITULO').asstring+#39+',');
        qryAux.SQL.Add(QUOTEDSTR('1')+')');
        qryAux.ExecSQL;
        qryAux.Close;
        qryAux2.Next;
      end;
    end;
    completadados;
  end;
end;

procedure TfrmAnalise.btnAtualizaClick(Sender: TObject);
begin
  qryPatio.Close;
  qryPatio.Open;
  COMPLETADADOS;
end;

procedure TfrmAnalise.btnIncClick(Sender: TObject);
begin
  if (trim(edtTCK.Text)='') then begin
    showmessage('Digite o número do TICKET !');
    edtTck.SetFocus;
    exit;
  end;

  qryAux.close;
  qryAux.sql.Clear;
  // verifica se o ticket existe e está em situação regular.
  qryAux.SQL.Add('SELECT ZBB_TCK, ZBB_DATASA, ZBB_STATUS FROM ZBB010 WHERE D_E_L_E_T_<>');
  qryAux.SQL.Add(QUOTEDSTR('*')+' AND ZBB_CANCEL<9');
  qryAux.SQL.Add(' AND ZBB_TCK='+QUOTEDSTR(edtTCK.Text));
  qryAux.open;

  if qryAux.RecordCount<1 then begin
    showmessage('O ticket não existe ou não é válido !');
    qryAux.close;
    exit;
  end;

  if (trim(qryAux.FieldByName('ZBB_DATASA').AsString)='') then begin
    showmessage('O veiculo ainda está no pátio !');
    qryAux.close;
    exit;
  end;

  if (trim(qryAux.FieldByName('ZBB_STATUS').AsString)='LABO*') then begin
    // se STATUS='LABO*' ele já foi analisado e não está no grid
    if login2<3 then
       showmessage('O ticket já foi classificado. Para Alterar Acesse Como ADM')
    else begin
      qryAux.close;
      qryAux.SQL.Clear;
      qryAux.SQL.Add('UPDATE ZBB010 SET ZBB_STATUS='+QUOTEDSTR('LABOR'));
      qryAux.SQL.Add(' WHERE ZBB_TCK='+edtTCK.Text);
      qryAux.ExecSQL;
      showmessage('O ticket liberado para alteração/exclusão/duplicação.');
      // atualiza grid para que ele apareça na relação.
      qryPatio.Close;
      qryPatio.Open;
      exit;
    end;
  end;

  qryPatio.First;
  if qryPatio.Locate('ZBB_TCK',edtTck.Text,[loCaseInsensitive]) then begin
    // testa se o ticket já está no grid (no grid ficam apenas tickets que estão em análise STATUS='LABOR')
    // se o operador tentou incluir de novo (ao invéz de selecionar no grid)
    // supoe-se que queira criar um novo grupo de análise pro mesmo ticket.
    // ou excluir as analises e começar tudo de novo.
    if login2<3 then
       showmessage('Para exluir análises ou duplicar o ticket Acesse Como ADM')
    else begin
      frmOp.ShowModal;
      if frmOp.rOp=1 then begin
        // excluir
        qryAux.close;
        qryAux.SQL.Clear;
        qryAux.SQL.Add('DELETE FROM SZ9010 WHERE Z9_TCK='+QUOTEDSTR(edtTCK.Text));
        qryAux.ExecSQL;
        qryAux.close;
        qryAux.SQL.Clear;
        qryAux.SQL.Add('UPDATE ZBB010 SET ZBB_STATUS='+quotedstr(''));
        qryAux.SQL.Add(', ZBB_DATAAN='+quotedstr(''));
        qryAux.SQL.Add(', ZBB_ALT='+quotedstr(''));
        qryAux.SQL.Add(' WHERE ZBB_TCK='+edtTCK.Text);
        qryAux.ExecSQL;
        SHOWMESSAGE('Analises excluídas !');
      end else if frmOp.rOp=2 then begin
        // duplicar
        duplica(edtTCK.Text);
      end;
      qryPatio.Close;
      qryPatio.Open;
      exit;
    end;
  end;

  // se não está no grid, altera STATUS para LABOR, indicando que está em processo de análise
  qryAux.close;
  qryAux.sql.Clear;
  qryAux.sql.Add('UPDATE ZBB010 SET ZBB_STATUS='+quotedstr('LABOR'));
  qryAux.sql.add(' WHERE ZBB_TCK='+quotedstr(edtTCK.Text));
  qryAux.ExecSQL;
  qryAux.close;

  // e atualiza a tela.
  qryPatio.Close;
  qryPatio.Open;
end;

procedure TfrmAnalise.btnConcluiClick(Sender: TObject);
begin
  if formatdatetime('YYYYMMDD',dtpData.Date)>=qryPatio.fieldbyname('ZBB_DATAEN').asstring then begin
    with qryAux do begin
      qryAux.close;
      sql.Clear;
      // muda status de LABOR para LABO* indicando processo concluido.
      sql.Add('UPDATE ZBB010 SET ZBB_STATUS='+quotedstr(COPY(qryPatio.fieldbyname('ZBB_STATUS').asstring,1,4)+'*'));
      sql.Add(',ZBB_DATAAN='+formatdatetime('YYYYMMDD',dtpData.Date));
      sql.Add(',ZBB_ALT='+quotedstr('*'));
      sql.add(' WHERE ZBB_TCK='+quotedstr(qryPatio.fieldbyname('ZBB_TCK').asstring));
      qryAux.ExecSQL;
      close;
    end;  // with
    qryPatio.Close;
    qryPatio.Open;
    qrySZ9.Close;
    qrySZ9.Open;
  end else begin
    showmessage('A data de analise deve ser maior ou igual a data da pesagem de entrada !');
  end;
end;

procedure TfrmAnalise.FormShow(Sender: TObject);
begin
  htusu.wincap:='LABORATÓRIO';
  htusu.modulo:='HT004';
  htusu.ShowModal;

  login2:=htusu.usuniv;

  if login2=0 then application.Terminate;

  stsBar.SimpleText:='Usuário: '+htusu.usunom+' Nivel: '+inttostr(htusu.usuniv);

  qryPatio.Active:=true;
  tbsAnalise.Show;
  completadados;
end;

function TfrmAnalise.HtStoC(par: String): string;
begin
  Result:=copy(par,7,2)+'/'+copy(par,5,2)+'/'+copy(par,3,2);
end;

procedure TfrmAnalise.qryZBMCalcFields(DataSet: TDataSet);
var
  entrada,saida:string;
begin
  entrada:=qryZBM.FieldByName('ZBM_DATAEN').asString;
  saida:=qryZBM.FieldByName('ZBM_DATAAN').asString;
  qryZBM.FieldByName('ENTRADA').asString:=copy(entrada,7,2)+'/'+ copy(entrada,5,2)+'/'+copy(entrada,3,2);
  if (trim(saida)<>'') then
    qryZBM.FieldByName('SAIDA').asString:=copy(saida,7,2)+'/'+ copy(saida,5,2)+'/'+copy(saida,3,2);
end;

procedure TfrmAnalise.rdgTipoRelClick(Sender: TObject);
begin
  rdgOrdem.Enabled:=(rdgTipoRel.ItemIndex=0);
end;

procedure TfrmAnalise.btnAtualizarClick(Sender: TObject);
begin
  btnAtualiza.Enabled:=false;
  qryZBM.Close;
  qryZBM.Open;
  btnAtualiza.Enabled:=true;
end;

procedure TfrmAnalise.dtsZBMStateChange(Sender: TObject);
BEGIN
  if (dtsZBM.State=dsInsert ) then  begin
    qryZBM.Refresh;
  end;
end;

procedure TfrmAnalise.duplica(ptk: string);
var
  f, Z9_CONTADOR: integer;
  pxnan: string;
  linha: TSZ9;
begin
  qryAux.SQL.Clear;
  qryAux.SQL.Add('select MAX(R_E_C_N_O_) AS "VALOR" from SZ9010');
  qryAux.Open;
  z9_contador:=qryAux.fieldbyname('VALOR').asinteger+1;
  qryAux.Close;

  // duplica um ticket
  // obtem proximo Z9_NAN
  qryAux.Close;
  qryAux.SQL.Clear;
  qryAux.SQL.Add('SELECT MAX(Z9_NAN) AS Z9NAN FROM SZ9010 WHERE Z9_TCK='+quotedstr(ptk));
  qryAux.Open;
  pxnan:='1';
  if qryAux.RecordCount>0 then begin
    if qryAux.FieldByName('Z9NAN').AsString='' then begin
      showmessage('Não foi encontrado registro Pai');
      qryAux.Close;
      exit;
    end else
      pxnan:=inttostr(strtoint(qryAux.FieldByName('Z9NAN').AsString)+1);
  end ELSE BEGIN
    showmessage('As Analises ainda não foram criadas no registro Pai.');
    qryAux.Close;
    exit;
  END;
  qryAux.Close;
  // copia o registro pai
  qryAux.Close;
  qryAux.SQL.Clear;
  qryAux.SQL.Add('SELECT * FROM SZ9010 WHERE Z9_TCK='+quotedstr(ptk)+' AND Z9_NAN='+quotedstr('1'));
  qryAux.Open;
  if qryAux.RecordCount=0 then begin
    showmessage('Não foi encontrado registro Pai');
  end else begin
    F:=1;
    while not qryaux.Eof DO BEGIN
      linha.Z9FIL[f]:=qryAux.FieldByName('Z9_FILIAL').AsString;
      linha.Z9PED[f]:=qryAux.FieldByName('Z9_PEDIDO').AsString;
      linha.Z9IPC[f]:=qryAux.FieldByName('Z9_ITEMPC').AsString;
      linha.Z9ITE[f]:=qryAux.FieldByName('Z9_ITEM').AsString;
      linha.Z9TIT[f]:=qryAux.FieldByName('Z9_TITULO').AsString;
      linha.Z9TCK[f]:=qryAux.FieldByName('Z9_TCK').AsString;
      linha.Z9NAN[f]:=pxnan;
      f:=f+1;
      qryaux.Next;
    end;

    qryAux.Close;
    qryAux.SQL.Clear;
    qryAux.SQL.Add('INSERT INTO SZ9010 (Z9_FILIAL, Z9_PEDIDO, Z9_ITEMPC, Z9_ITEM, Z9_TITULO, Z9_MEDICAO, Z9_INDAPLI, Z9_DESCONT, Z9_TCK, Z9_RESP, Z9_NAN, R_E_C_N_O_)');
    qryAux.SQL.Add(' VALUES            (:AX      , :BX      , :CX      , :DX    , :EX      , 0.0       , 0.0       , 0.0       , :FX   , :GX    , :HX   , :IX)');
    for f:=1 to 10 do begin
      if linha.Z9FIL[f]<>'' then BEGIN
        qryAux.Parameters.ParamByName('AX').Value:=linha.Z9FIL[f];
        qryAux.Parameters.ParamByName('BX').Value:=linha.Z9PED[f];
        qryAux.Parameters.ParamByName('CX').Value:=linha.Z9IPC[f];
        qryAux.Parameters.ParamByName('DX').Value:=linha.Z9ITE[f];
        qryAux.Parameters.ParamByName('EX').Value:=linha.Z9TIT[f];
        qryAux.Parameters.ParamByName('FX').Value:=linha.Z9TCK[f];
        qryAux.Parameters.ParamByName('GX').Value:=linha.Z9RES[f];
        qryAux.Parameters.ParamByName('HX').Value:=linha.Z9NAN[f];
        qryAux.Parameters.ParamByName('IX').Value:=Z9_CONTADOR;
        qryAux.ExecSQL;
        Z9_CONTADOR:=Z9_CONTADOR+1;
      END;
    end;
    SHOWMESSAGE('Analise desdobrada !');
  end;
  qryAux.Close;
end;

procedure TfrmAnalise.dbgLiberaDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if (datacol=1) then begin
    if (qryZBM.fieldbyname('ZBM_STATUS').Asstring='LIBER') then begin
      dbgLibera.Canvas.Brush.Color:=clGreen;
      dbgLibera.canvas.FillRect(Rect);
      dbgLibera.DefaultDrawColumnCell(Rect, DataCol, Column, State);
    end;

    if (qryZBM.fieldbyname('ZBM_STATUS').Asstring='REJEI') then begin
      dbgLibera.Canvas.Brush.Color:=clRed;
      dbgLibera.canvas.FillRect(Rect);
      dbgLibera.DefaultDrawColumnCell(Rect, DataCol, Column, State);
    end;
  end;
end;

procedure TfrmAnalise.qryZBMAfterScroll(DataSet: TDataSet);
begin
  if (qryZBM.fieldbyname('ZBM_STATUS').asstring='LIBER') then
    dbgLibera.Columns[1].ReadOnly:=true
  else
    if (qryZBM.fieldbyname('ZBM_STATUS').asstring='REJEI') then
      dbgLibera.Columns[1].ReadOnly:=true
    else
      dbgLibera.Columns[1].ReadOnly:=false;
end;

procedure TfrmAnalise.qryZBMBeforePost(DataSet: TDataSet);
begin
  qryZBM.FieldByName('ZBM_DATAAN').asString:=(FormatDateTime('yyyymmdd',now));
end;

procedure TfrmAnalise.qrySZ9AfterPost(DataSet: TDataSet);
begin
  qrysz9aux.Close;
  qrysz9aux.open;
end;

procedure TfrmAnalise.btnTrocaClick(Sender: TObject);
begin
  with qryAux do begin
    qryAux.close;
    sql.Clear;
    sql.Add('UPDATE ZBB010 SET');
    if rdg1.ItemIndex=0 then begin
      sql.add(' ZBB_CDPROD='+QUOTEDSTR('1120005'));
      sql.add(' ,ZBB_DSPROD='+QUOTEDSTR('FARELO DE ARROZ GORDO BRANCO'));
    end;
    if rdg1.ItemIndex=1 then begin
      sql.add(' ZBB_CDPROD='+QUOTEDSTR('1120007'));
      sql.add(' ,ZBB_DSPROD='+QUOTEDSTR('FARELO DE ARROZ GORDO AMARELO'));
    end;
    if rdg1.ItemIndex=2 then begin
      sql.add(' ZBB_CDPROD='+QUOTEDSTR('2010033'));
      sql.add(' ,ZBB_DSPROD='+QUOTEDSTR('FARELO DE ARROZ GORDO MISTO'));
    end;
    sql.add(' WHERE ZBB_TCK='+quotedstr(qryPatio.fieldbyname('ZBB_TCK').asstring));
    qryAux.ExecSQL;
    close;
  end;  // with
  qryPatio.Close;
  qryPatio.Open;
end;

procedure TfrmAnalise.Button2Click(Sender: TObject);
begin
  edtCodFor.Clear;
  edtNomFor.Clear;
  edtCodProd.Clear;
  edtNomProd.Clear;
end;


procedure TfrmAnalise.Button1Click(Sender: TObject);
var u, g, i, a, p: real;
    x: integer;
    cdforn, dsforn, cdprod, tipo: string;
    cpdsforn, cpcdprod: string;
begin

  qReport.Close;
  qReport.SQL.Clear;
  qReport.SQL.Add('');
  if rdgTipoRel.ItemIndex=0 then begin
    // por analise
    qReport.SQL.Add('SELECT ZBB.ZBB_TCK,CAST(ZBB_DATAAN AS DATETIME) AS ANALISE,CAST(ZBB_DATAEN AS DATETIME) DATA, ZBB_CDFORN, ZBB_DSFORN,ZBB_CDPROD,');
    qReport.SQL.Add(' TIPO=CASE ZBB_CDPROD WHEN '+quotedstr('1120005')+' THEN '+quotedstr('BRANCO'));
    qReport.SQL.Add(' WHEN '+quotedstr('1120007')+' THEN '+quotedstr('AMARELO')+' WHEN '+quotedstr('2010033')+' THEN '+quotedstr('MISTO')+' END,');

    qReport.SQL.Add(' (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar) AND Z9_TITULO='+quotedstr('UMIDADE')+' AND Z9_RESP='+quotedstr('LABOR')+' AND D_E_L_E_T_='+quotedstr(' ')+') AS UMIDADE,');
    qReport.SQL.Add(' (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar) AND Z9_TITULO='+quotedstr('GORDURA')+' AND Z9_RESP='+quotedstr('LABOR')+' AND D_E_L_E_T_='+quotedstr(' ')+') AS GORDURA,');
    qReport.SQL.Add(' (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar) AND Z9_TITULO='+quotedstr('IMPUREZA')+' AND Z9_RESP='+quotedstr('LABOR')+' AND D_E_L_E_T_='+quotedstr(' ')+') AS IMPUREZA,');
    qReport.SQL.Add(' (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar) AND Z9_TITULO='+quotedstr('ACIDEZ')+' AND Z9_RESP='+quotedstr('LABOR')+' AND D_E_L_E_T_='+quotedstr(' ')+') AS ACIDEZ,');
    qReport.SQL.Add(' (SELECT TIPO_IMPUREZA=CASE Z9_MEDICAO  WHEN '+quotedstr('1')+' THEN '+quotedstr('C'));
    qReport.SQL.Add('    WHEN '+quotedstr('2')+' THEN '+quotedstr('Q')+'  WHEN '+quotedstr('12')+' THEN '+quotedstr('CQ')+' END');
    qReport.SQL.Add('    FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar) AND Z9_TITULO='+quotedstr('TIPO IMPUREZA')+' AND D_E_L_E_T_='+quotedstr(' ')+') AS TIPO_IMPUREZA');
    qReport.SQL.Add(' FROM ZBB010 ZBB INNER JOIN SZ9010 Z9 ON CAST(ZBB_TCK AS VARCHAR)=Z9_TCK');
    qReport.SQL.Add(' WHERE ZBB_CANCEL<9 AND ZBB.D_E_L_E_T_='+quotedstr(' ')+' AND Z9.D_E_L_E_T_='+quotedstr(' '));
    qReport.SQL.Add(' AND Z9_TITULO='+quotedstr('GORDURA')+' AND  Z9_RESP='+quotedstr('LABOR'));

    qReport.SQL.Add(' AND (ZBB_DATAEN>='+quotedstr(formatDateTime('yyyymmdd',dtpDe.DateTime)));
    qReport.SQL.Add(' AND ZBB_DATAEN<='+quotedstr(formatDateTime('yyyymmdd',dtpAte.DateTime))+')');

    if trim(edtCodFor.Text)<>''  then begin
      if chkIncFil.Checked then begin
        // inclui filiais criando uma lista de codigos baseada no cnpj
        qReport.SQL.Add(' AND ZBB_CDFORN IN ');
        qReport.SQL.Add(' (SELECT A2COD.A2_COD FROM SA2010 A2COD ');
        qReport.SQL.Add(' WHERE LEFT(A2COD.A2_CGC,8)=(SELECT LEFT(A2CGC.A2_CGC,8)');
        qReport.SQL.Add(' FROM SA2010 A2CGC WHERE A2CGC.A2_COD='+quotedstr(trim(edtCodFor.Text))+'))');
      end else begin
        qReport.SQL.Add(' AND ZBB_CDFORN='+quotedstr(trim(edtCodFor.Text)));
      end;
    end;
    if trim(edtCodProd.Text)<>'' then qReport.SQL.Add(' AND ZBB_CDPROD='+quotedstr(trim(edtCodProd.Text)));

    if rdgConf.ItemIndex=1 then begin //CONFORMES
      qReport.SQL.Add('AND (((SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('UMIDADE')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+') <=12'
        +' OR (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('UMIDADE')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+' AND D_E_L_E_T_<>'+quotedstr('*')+') IS NULL)'
        +' AND (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('GORDURA')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') >=16'
        +' AND (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('IMPUREZA')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') <=20'
        +' AND (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('ACIDEZ')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') <=12)');
    end;

    if rdgConf.ItemIndex=2 then begin //DESCONFORMES
      qReport.SQL.Add('AND (((SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('UMIDADE')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') >12'
        +' AND (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('UMIDADE')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') IS NULL)'
        +' OR (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('GORDURA')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') <16'
        +' OR (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('IMPUREZA')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') >20'
        +' OR (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('ACIDEZ')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') >12)');
    end;
    qReport.SQL.Add('GROUP BY ZBB.ZBB_TCK,ZBB.ZBB_DATAEN,ZBB_DATAAN,ZBB_CDFORN, ZBB_DSFORN,ZBB_CDPROD');
    if rdgOrdem.ItemIndex=0 then qReport.SQL.Add(' ORDER BY ZBB_TCK');
    if rdgOrdem.ItemIndex=1 then qReport.SQL.Add(' ORDER BY ZBB_DATAEN');
    if rdgOrdem.ItemIndex=2 then qReport.SQL.Add(' ORDER BY ZBB_DSFORN');

    MEMO1.Lines:=QREPORT.SQL;

    qReport.Open;

    report.Variables.Variables['linha1']:=quotedstr('Periodo: '+formatdatetime('dd/mm/YYYY',dtpDe.Date)+' até '+formatdatetime('dd/mm/YYYY', dtpAte.Date));
    if edtCodFor.Text<>'' then begin
      report.Variables.Variables['linha2']:=quotedstr('Fornecedor: '+trim(edtCodFor.Text)+' - '+edtNomfor.Text);
      end
    else
      report.Variables.Variables['linha2']:=quotedstr('Fornecedor: Todos');
    if edtCodProd.Text<>'' then begin
      report.Variables.Variables['linha3']:=quotedstr('Produto: '+trim(edtCodProd.Text)+' - '+edtNomProd.Text);
      end
    else
      report.Variables.Variables['linha3']:=quotedstr('Produto: Todos');
    report.ShowReport();
    end
  else begin
    // de médias ********************************************************************************************
    qReport.SQL.Add('SELECT ZBB_CDFORN, ZBB_DSFORN,ZBB_CDPROD, ZBB_PESOLQ, TIPO=CASE ZBB_CDPROD WHEN '+quotedstr('1120005')+' THEN '+quotedstr('BRANCO')+' WHEN '+quotedstr('1120007')+' THEN '+quotedstr('AMARELO')+' WHEN '+quotedstr('2010033')+' THEN '+quotedstr('MISTO')+' END,');

    qReport.SQL.Add(' (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar) AND Z9_TITULO='+quotedstr('UMIDADE') +' AND Z9_RESP='+quotedstr('LABOR')+' AND D_E_L_E_T_='+quotedstr(' ')+') AS UMIDADE,');
    qReport.SQL.Add(' (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar) AND Z9_TITULO='+quotedstr('GORDURA') +' AND Z9_RESP='+quotedstr('LABOR')+' AND D_E_L_E_T_='+quotedstr(' ')+') AS GORDURA,');
    qReport.SQL.Add(' (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar) AND Z9_TITULO='+quotedstr('IMPUREZA')+' AND Z9_RESP='+quotedstr('LABOR')+' AND D_E_L_E_T_='+quotedstr(' ')+') AS IMPUREZA,');
    qReport.SQL.Add(' (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar) AND Z9_TITULO='+quotedstr('ACIDEZ')  +' AND Z9_RESP='+quotedstr('LABOR')+' AND D_E_L_E_T_='+quotedstr(' ')+') AS ACIDEZ');
    qReport.SQL.Add(' FROM ZBB010 ZBB INNER JOIN SZ9010 Z9 ON (CAST(ZBB_TCK AS VARCHAR)=Z9_TCK AND Z9.D_E_L_E_T_='+quotedstr(' ')+' AND Z9_TITULO='+quotedstr('GORDURA')+' AND Z9_RESP='+quotedstr('LABOR')+')');
    qReport.SQL.Add(' WHERE ZBB_CANCEL<9 AND ZBB.D_E_L_E_T_='+quotedstr(' '));
    qReport.SQL.Add(' AND (ZBB_DATASA>='+quotedstr(formatDateTime('yyyymmdd',dtpDe.DateTime)));
    qReport.SQL.Add(' AND ZBB_DATASA<=' +quotedstr(formatDateTime('yyyymmdd',dtpAte.DateTime))+')');

    if trim(edtCodFor.Text)<>''  then qReport.SQL.Add(' AND ZBB_CDFORN='+quotedstr(trim(edtCodFor.Text)));
    if trim(edtCodProd.Text)<>'' then qReport.SQL.Add(' AND ZBB_CDPROD='+quotedstr(trim(edtCodProd.Text)));

    if rdgConf.ItemIndex=1 then begin //CONFORMES
      qReport.SQL.Add('AND (((SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('UMIDADE')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+') <=12'
        +' OR (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('UMIDADE')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+' AND D_E_L_E_T_<>'+quotedstr('*')+') IS NULL)'
        +' AND (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('GORDURA')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') >=16'
        +' AND (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('IMPUREZA')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') <=20'
        +' AND (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('ACIDEZ')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') <=12)');
    end;

    if rdgConf.ItemIndex=2 then begin //DESCONFORMES
      qReport.SQL.Add('AND (((SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('UMIDADE')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') >12'
        +' AND (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('UMIDADE')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') IS NULL)'
        +' OR (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('GORDURA')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') <16'
        +' OR (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('IMPUREZA')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') >20'
        +' OR (SELECT Z9_MEDICAO FROM SZ9010 WHERE Z9_TCK=cast(ZBB_TCK as varchar)  AND Z9_TITULO='+quotedstr('ACIDEZ')
        +'  AND  Z9_RESP='+quotedstr('LABOR')+'AND D_E_L_E_T_<>'+quotedstr('*')+') >12)');
    end;
    qReport.SQL.Add('ORDER BY ZBB_CDPROD, ZBB_DSFORN');

    qReport.Open;

    // PRE-PROCESSA
    cdsMedias.EmptyDataSet;
    qReport.First;
    while not qReport.Eof do begin
      u:=0;
      g:=0;
      i:=0;
      a:=0;
      x:=0;
      p:=0;
      cdforn  :=qReport.FieldByName('ZBB_CDFORN').AsString;
      dsforn  :=qReport.FieldByName('ZBB_DSFORN').AsString;
      cdprod  :=qReport.FieldByName('ZBB_CDPROD').AsString;
      tipo    :=qReport.FieldByName('TIPO').AsString;
      cpcdprod:=qReport.FieldByName('ZBB_CDPROD').AsString;
      cpdsforn:=qReport.FieldByName('ZBB_DSFORN').AsString;
      while not (qReport.Eof) do begin
        u:=u+(qReport.FieldByName('UMIDADE').AsFloat*qReport.FieldByName('ZBB_PESOLQ').AsFloat);
        g:=g+(qReport.FieldByName('GORDURA').AsFloat*qReport.FieldByName('ZBB_PESOLQ').AsFloat);
        i:=i+(qReport.FieldByName('IMPUREZA').AsFloat*qReport.FieldByName('ZBB_PESOLQ').AsFloat);
        a:=a+(qReport.FieldByName('ACIDEZ').AsFloat*qReport.FieldByName('ZBB_PESOLQ').AsFloat);
        p:=p+qReport.FieldByName('ZBB_PESOLQ').AsFloat;
        x:=x+1;
        qReport.Next;
        cpcdprod:=qReport.FieldByName('ZBB_CDPROD').AsString;
        cpdsforn:=qReport.FieldByName('ZBB_DSFORN').AsString;
        if (cdprod+dsforn)<>(cpcdprod+cpdsforn) then break;
      end;
      cdsMedias.Insert;
      cdsMediasZBB_CDFORN.AsString:=cdforn;
      cdsMediasZBB_DSFORN.AsString:=dsforn;
      cdsMediasZBB_CDPROD.AsString:=cdprod;
      cdsMediasTIPO.AsString      :=tipo;
      cdsMediasUMIDADE.AsFloat    :=u/p;
      cdsMediasGORDURA.AsFloat    :=g/p;
      cdsMediasIMPUREZA.AsFloat   :=i/p;
      cdsMediasACIDEZ.AsFloat     :=a/p;
      cdsMediasPESOTOT.AsFloat    :=p;
      cdsMediasCARGAS.Asinteger   :=x;
      cdsMedias.Post;
    end;

    medias.Variables.Variables['linha1']:=quotedstr('Periodo: '+formatdatetime('dd/mm/YYYY',dtpDe.Date)+' até '+formatdatetime('dd/mm/YYYY', dtpAte.Date));
    if edtCodFor.Text<>'' then begin
      medias.Variables.Variables['linha2']:=quotedstr('Fornecedor: '+trim(edtCodFor.Text)+' - '+edtNomfor.Text);
      end
    else
      medias.Variables.Variables['linha2']:=quotedstr('Fornecedor: Todos');
    if edtCodProd.Text<>'' then begin
      medias.Variables.Variables['linha3']:=quotedstr('Produto: '+trim(edtCodProd.Text)+' - '+edtNomProd.Text);
      end
    else
      medias.Variables.Variables['linha3']:=quotedstr('Produto: Todos');
    cdsMedias.First;
    u:=0;
    g:=0;
    i:=0;
    a:=0;
    p:=0;
    while not cdsMedias.Eof do begin
      u:=u+(cdsMediasUMIDADE.AsFloat*cdsMediasPESOTOT.AsFloat);
      g:=g+(cdsMediasGORDURA.AsFloat*cdsMediasPESOTOT.AsFloat);
      i:=i+(cdsMediasIMPUREZA.AsFloat*cdsMediasPESOTOT.AsFloat);
      a:=a+(cdsMediasACIDEZ.AsFloat*cdsMediasPESOTOT.AsFloat);
      p:=p+cdsMediasPESOTOT.AsFloat;
      cdsMedias.Next;
    end;
    cdsMedias.First;
    medias.Variables.Variables['mgumid'] :=quotedstr(FloatToStrF(u/p,ffNumber,10,2));
    medias.Variables.Variables['mggord'] :=quotedstr(FloatToStrF(g/p,ffNumber,10,2));
    medias.Variables.Variables['mgacid'] :=quotedstr(FloatToStrF(a/p,ffNumber,10,2));
    medias.Variables.Variables['mgimpur']:=quotedstr(FloatToStrF(i/p,ffNumber,10,2));
    medias.ShowReport();
  end;
end;

procedure TfrmAnalise.edtCodForExit(Sender: TObject);
begin
  if edtCodFor.Text<>'' then btnBuscaFor.Click;
end;

procedure TfrmAnalise.edtCodProdExit(Sender: TObject);
begin
  if edtCodProd.Text<>'' then btnBuscaProd.Click;
end;

procedure TfrmAnalise.btnBuscaForClick(Sender: TObject);
begin
  with frmconsulta do begin
    qryConsulta.close;
    qryConsulta.sql.Clear;
    qryConsulta.sql.Add('SELECT A2_COD, A2_NOME FROM SA2010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
    qryConsulta.sql.Add(' AND A2_COD='+QUOTEDSTR(edtCodFor.Text));
    qryConsulta.open;
    if qryConsulta.RecordCount<1 then begin
      qryConsulta.close;
      qryConsulta.sql.Clear;
      qryConsulta.sql.Add('SELECT A2_COD, A2_NOME FROM SA2010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
      qryConsulta.sql.Add(' AND A2_NOME LIKE '+QUOTEDSTR(TRIM(edtCodFor.Text)+'%'));
      qryConsulta.sql.Add(' ORDER BY A2_NOME');
      qryConsulta.open;

      showmodal;
    end;
    edtCodFor.Text:=qryConsulta.fieldbyname('A2_COD').AsString;
    edtNomFor.Text:=qryConsulta.fieldbyname('A2_NOME').AsString;
    qryConsulta.Close;
  end;  // with
end;

procedure TfrmAnalise.btnBuscaProdClick(Sender: TObject);
begin
  with frmconsulta do begin
    qryConsulta.close;
    qryConsulta.sql.Clear;
    qryConsulta.sql.Add('SELECT B1_COD, B1_DESC FROM SB1010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
    qryConsulta.sql.Add(' AND B1_COD='+QUOTEDSTR(edtCodProd.Text));
    qryConsulta.open;
    if qryConsulta.RecordCount<1 then begin
      qryConsulta.close;
      qryConsulta.sql.Clear;
      qryConsulta.sql.Add('SELECT B1_COD, B1_DESC FROM SB1010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
      qryConsulta.sql.Add(' AND B1_DESC LIKE '+QUOTEDSTR(edtCodProd.Text+'%'));
      qryConsulta.sql.Add(' ORDER BY B1_DESC');
      qryConsulta.open;
    end;
    showmodal;
    edtCodProd.Text:=qryConsulta.fieldbyname('B1_COD').AsString;
    edtNomProd.Text:=qryConsulta.fieldbyname('B1_DESC').AsString;
    qryConsulta.Close;
  end;  // with
end;

procedure TfrmAnalise.tbsRelataShow(Sender: TObject);
begin
  dtpde.Date  :=now;
  dtpAte.Date :=now;
  rdgOrdem.Enabled:=true;
end;

end.

