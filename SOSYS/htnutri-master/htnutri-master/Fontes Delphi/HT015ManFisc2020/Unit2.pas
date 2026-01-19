unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.StdCtrls, Vcl.Grids,
  Vcl.DBGrids, Vcl.ComCtrls, Vcl.ExtCtrls, MidasLib;

type
  TForm2 = class(TForm)
    PageControl1: TPageControl;
    tbsView: TTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    dbgCab: TDBGrid;
    dbgIt: TDBGrid;
    dbgF3: TDBGrid;
    dbgFt: TDBGrid;
    dbgcda: TDBGrid;
    dbgcd2: TDBGrid;
    dbgcd5: TDBGrid;
    Label21: TLabel;
    vDestac: TEdit;
    Label22: TLabel;
    Memo1: TMemo;
    ComplExportacao: TTabSheet;
    btnSeleFat: TButton;
    lblInvoice: TLabeledEdit;
    lblNumDE: TLabeledEdit;
    lblNumReg: TLabeledEdit;
    lblCHCEmb: TLabeledEdit;
    lblTpCHC: TLabeledEdit;
    cbbFilCpl: TComboBox;
    dbgComplemento: TDBGrid;
    btnGravaCompl: TButton;
    dtpDataReg: TDateTimePicker;
    Label24: TLabel;
    dtpDataDE: TDateTimePicker;
    Label25: TLabel;
    Label26: TLabel;
    dtpDataCHC: TDateTimePicker;
    Label27: TLabel;
    dtpDataAverb: TDateTimePicker;
    btnNovaCpl: TButton;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label23: TLabel;
    vdoc: TEdit;
    vserie: TEdit;
    cbbFil: TComboBox;
    cbbTm: TComboBox;
    OK: TButton;
    vclifor: TEdit;
    vValor: TEdit;
    rdgCampos: TRadioGroup;
    TabSheet1: TTabSheet;
    rdgcnx: TRadioGroup;
    btnConecta: TButton;
    procedure OKClick(Sender: TObject);
    procedure dbgCabDrawColumnCell(Sender: TObject; const Rect: TRect; DataCol: Integer;
      Column: TColumn; State: TGridDrawState);
    procedure poplb(qry: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure cabnfBeforeInsert(DataSet: TDataSet);
    procedure cabnfAfterScroll(DataSet: TDataSet);
    procedure btnSeleFatClick(Sender: TObject);
    procedure ComplExportacaoShow(Sender: TObject);
    procedure btnGravaComplClick(Sender: TObject);
    procedure btnNovaCplClick(Sender: TObject);
    procedure btnConectaClick(Sender: TObject);
    function iif(lCond: boolean; r1, r2: variant):variant;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;
  valor: real;

implementation

{$R *.dfm}

uses uSenha, uDtm;

procedure TForm2.btnConectaClick(Sender: TObject);
begin
  dtm.ADOConnection1.Connected:=false;
  if rdgcnx.ItemIndex=3 then begin
    dtm.ADOConnection1.ConnectionString:='Provider=MSDASQL.1;Password=ppmdrax;Persist Security Info=True;User ID=root;Data Source=PROCEP;Extended Properties="DSN=PROCEP;UID=root;PWD=ppmdrax;";Initial Catalog=helmut';
    end
  else if rdgcnx.ItemIndex=5 then begin
    dtm.ADOConnection1.ConnectionString:='Provider=MSDASQL.1;Password=consulta;Persist Security Info=True;User ID=clw;Data Source=consulta;Initial Catalog=dbposto';
    end
  else begin
    if rdgcnx.ItemIndex=0 then
      dtm.ADOConnection1.ConnectionString:='Provider=SQLOLEDB.1;Password=ppmdrax;Persist Security Info=True;User ID=sa;Initial Catalog=TOTVS_PRODUCAO'
    else if rdgcnx.ItemIndex=1 then
      dtm.ADOConnection1.ConnectionString:='Provider=SQLOLEDB.1;Password=ppmdrax;Persist Security Info=True;User ID=sa;Initial Catalog=TOTVS_TESTE'
    else if rdgcnx.ItemIndex=2 then
      dtm.ADOConnection1.ConnectionString:='Provider=SQLOLEDB.1;Password=ppmdrax;Persist Security Info=True;User ID=sa;Initial Catalog=HTTEC'
    else if rdgcnx.ItemIndex=4 then
      dtm.ADOConnection1.ConnectionString:='Provider=SQLOLEDB.1;Password=ppmdrax;Persist Security Info=True;User ID=sa;Initial Catalog=ALMOX';
    dtm.ADOConnection1.ConnectionString:=dtm.ADOConnection1.ConnectionString+';Data Source=HTSQL2014\SQL2014;Use Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;Workstation ID=CLW1480;Use Encryption for Data=False;Tag with column collation when possible=False';
  end;
  dtm.ADOConnection1.Connected:=true;
  form2.Caption:='HTManFisc - Banco : '+dtm.ADOCOnnection1.DefaultDatabase;
end;

procedure TForm2.btnGravaComplClick(Sender: TObject);
begin
  if ((lblNumDE.Text='') or
    (lblNumReg.Text='') or
    (lblCHCEmb.Text='') or
    (lblTpCHC.Text='')) then begin
    showmessage('Faltam Dados !');
    exit;
  end;

  dtm.qryCpl.Close;
  dtm.qryCpl.Sql.Clear;
  dtm.qryCpl.Sql.Add('UPDATE CDL010 SET ');
  dtm.qryCpl.Sql.Add(' CDL_NUMDE ='+QUOTEDSTR(lblNumDE.Text)+',');
  dtm.qryCpl.Sql.Add(' CDL_DTDE  ='+QUOTEDSTR(formatdatetime('yyyymmdd',dtpDataDe.Date))+',');
  dtm.qryCpl.Sql.Add(' CDL_NRREG ='+QUOTEDSTR(lblNumReg.Text)+',');
  dtm.qryCpl.Sql.Add(' CDL_DTREG ='+QUOTEDSTR(formatdatetime('yyyymmdd',dtpDataReg.Date))+',');
  dtm.qryCpl.Sql.Add(' CDL_CHCEMB='+QUOTEDSTR(lblCHCEmb.Text)+',');
  dtm.qryCpl.Sql.Add(' CDL_DTCHC ='+QUOTEDSTR(formatdatetime('yyyymmdd',dtpDataCHC.Date))+',');
  dtm.qryCpl.Sql.Add(' CDL_DTAVB ='+QUOTEDSTR(formatdatetime('yyyymmdd',dtpDataAverb.Date))+',');
  dtm.qryCpl.Sql.Add(' CDL_TPCHC ='+QUOTEDSTR(lblTpCHC.Text));
  dtm.qryCpl.Sql.Add(' FROM SF2010 ');
  dtm.qryCpl.Sql.Add(' INNER JOIN CDL010 ON (F2_FILIAL=CDL_FILIAL AND F2_DOC=CDL_DOC AND F2_SERIE=CDL_SERIE AND F2_CLIENTE=CDL_CLIENT)');
  dtm.qryCpl.Sql.Add(' WHERE F2_FILIAL='+quotedstr(cbbFilCpl.text));
  dtm.qryCpl.Sql.Add(' AND F2_INVOICE='+quotedstr(lblInvoice.text));
  dtm.qryCpl.ExecSQL;
  btnSeleFatClick(Self);
end;

procedure TForm2.btnNovaCplClick(Sender: TObject);
begin
  dtm.qryCpl.Close;
  lblInvoice.Text   :='';
  lblNumDE.Text     :='';
  lblNumReg.Text    :='';
  lblCHCEmb.Text    :='';
  lblTpCHC.Text     :='';
end;

procedure TForm2.btnSeleFatClick(Sender: TObject);
begin
  dtm.qryCpl.Close;
  dtm.qryCpl.Sql.Clear;
  dtm.qryCpl.Sql.Add('SELECT F2_FILIAL, F2_DOC, F2_SERIE, F2_INVOICE, CDL_NUMDE, CDL_DTDE, CDL_NRREG,');
  dtm.qryCpl.Sql.Add(' CDL_DTREG, CDL_CHCEMB, CDL_DTCHC, CDL_DTAVB, CDL_TPCHC');
  dtm.qryCpl.Sql.Add(' FROM SF2010 F2');
  dtm.qryCpl.Sql.Add(' INNER JOIN CDL010 CDL ON (F2_FILIAL=CDL_FILIAL AND F2_DOC=CDL_DOC AND F2_SERIE=CDL_SERIE AND F2_CLIENTE=CDL_CLIENT)');
  dtm.qryCpl.Sql.Add(' WHERE F2_FILIAL='+quotedstr(cbbFilCpl.text));
  dtm.qryCpl.Sql.Add(' AND F2_INVOICE='+quotedstr(lblInvoice.text));
  dtm.qryCpl.Sql.Add(' AND F2.D_E_L_E_T_='+quotedstr(' '));
  dtm.qryCpl.Sql.Add(' AND CDL.D_E_L_E_T_='+quotedstr(' '));
  dtm.qryCpl.Sql.Add(' ORDER BY F2_DOC');
  dtm.qryCpl.Open;
end;

procedure TForm2.cabnfAfterScroll(DataSet: TDataSet);
begin
  if ((Dataset.State=dsInsert) or (Dataset.State=dsEdit))  then
    showmessage('Gravado !');
end;

procedure TForm2.cabnfBeforeInsert(DataSet: TDataSet);
begin
  abort;
  showmessage('Inclua novas linhas pelo SDU');
end;

procedure TForm2.ComplExportacaoShow(Sender: TObject);
begin
  lblInvoice.Text   :='';
  lblNumDE.Text     :='';
  lblNumReg.Text    :='';
  lblCHCEmb.Text    :='';
  lblTpCHC.Text     :='';
  dtpDataReg.Date   :=date;
  dtpDataDE.Date    :=date;
  dtpDataCHC.Date   :=date;
  dtpDataAverb.Date :=date;
end;

procedure TForm2.dbgCabDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
var dbg: TDBGrid;
begin
  //destaca o valor no dbgrid
  dbg:=(Sender as TDBGrid);
  if ((Column.Field.DataType=ftInteger)  or
    (Column.Field.DataType=ftSmallint)  or
    (Column.Field.DataType= ftInteger)  or
    (Column.Field.DataType=ftFloat)     or
    (Column.Field.DataType=ftLargeint)  or
    (Column.Field.DataType=ftShortint)  or
    (Column.Field.DataType=ftExtended)) then begin
    if Column.Field.CurValue=valor then begin
      dbg.Canvas.Brush.Color:=clRed;
      dbg.Canvas.Font.Style :=[fsBold];
      dbg.Canvas.FillRect(Rect);
      dbg.DefaultDrawColumnCell(Rect, DataCol, Column, State);
    end;
  end;
end;

procedure TForm2.FormShow(Sender: TObject);
begin
  htUsu.modulo:='HT015';
  htUsu.wincap:='Manutenção Fiscal';
  htusu.ShowModal;

  if htusu.usuniv=0 then application.Terminate;

  if htusu.usuniv>1 then label23.Caption:='ALTERA';
  left:=0;
  top:=0;
  PageControl1.ActivePageIndex:=0;
end;

function TForm2.iif(lCond: boolean; r1, r2: variant):variant;
begin
  if lCond then
    result:=r1
  else
    result:=r2;
end;

procedure TForm2.OKClick(Sender: TObject);
begin
  if ((cbbTm.Text='E') and (rdgCampos.ItemIndex=1)) then begin
    showmessage('Seleção Cte não existe para Entradas !');
    dtm.cabnf.Close;
    dtm.itnf.Close;
    dtm.sf3.Close;
    dtm.cd2.Close;
    dtm.cd5.Close;
    dtm.cda.Close;
    dtm.sft.Close;
    exit;
  end;
  MEMO1.Clear;
  vDestac.Text:=vValor.Text;
  valor:=-1;
  if vValor.Text<>'' then valor:=strtofloat(vValor.Text);
  vValor.Text:='';
  dtm.cabnf.Close;
  dtm.cabnf.sql.Clear;
  dtm.cabnf.sql.Add('SELECT');
  if cbbtm.Text='E' then begin
    if rdgCampos.ItemIndex=0 then begin
      // nfe
      dtm.cabnf.sql.Add(' F1_FILIAL, F1_DOC, F1_SERIE, F1_FORNECE, F1_EMISSAO, F1_DTDIGIT, F1_ESPECIE,');
      dtm.cabnf.sql.Add(' F1_VALMERC, F1_VALBRUT,F1_DESPESA, F1_FRETE, F1_DESCONT, F1_SEGURO,');
      dtm.cabnf.sql.Add(' F1_VALICM, F1_BASEICM, F1_BRICMS,F1_ICMSRET, F1_VNAGREG,');
      dtm.cabnf.sql.Add(' F1_VALIPI, F1_BASEIPI,');
      dtm.cabnf.sql.Add(' F1_BASEFUN,F1_INSS,F1_CONTSOC,F1_BASEINS,F1_VALSEST,');
      dtm.cabnf.sql.Add(' F1_VALIMP5,F1_VALIMP6,F1_BASIMP5,F1_BASIMP6,F1_VALCOFI,');
      dtm.cabnf.sql.Add(' F1_BASCSLL,F1_VALCSLL, F1_II_BASE, F1_II_VLR, F1_ISS,');
      dtm.cabnf.sql.Add(' F1_IRRF,F1_VALIRF, F1_CHVNFE');
      end
    else if rdgCampos.ItemIndex=2 then begin
      // todos
      dtm.cabnf.sql.Add(' *')
    end;
    dtm.cabnf.sql.Add(' FROM SF1010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
    dtm.cabnf.sql.Add(' AND F1_FILIAL='+QUOTEDSTR(CBBFIL.Text));
    dtm.cabnf.sql.Add(' AND F1_DOC='+QUOTEDSTR(VDOC.Text));
    dtm.cabnf.sql.Add(' AND F1_SERIE='+QUOTEDSTR(VSERIE.Text));
    if vclifor.Text<>'' then dtm.cabnf.sql.Add(' AND F1_FORNECE='+QUOTEDSTR(VCLIFOR.Text));
    end
  else begin
    if rdgCampos.ItemIndex=0 then begin
      // nfe
      dtm.cabnf.sql.Add(' F2_FILIAL, F2_DOC, F2_SERIE, F2_CLIENTE, F2_EMISSAO, F2_DTDIGIT, F2_ESPECIE,');
      dtm.cabnf.sql.Add(' F2_VALMERC, F2_VALBRUT,F2_DESPESA, F2_FRETE,');
      dtm.cabnf.sql.Add(' F2_VALICM, F2_BASEICM, F2_BRICMS,F2_ICMSRET,');
      dtm.cabnf.sql.Add(' F2_VALIPI, F2_BASEIPI,');
      dtm.cabnf.sql.Add(' F2_BASEFUN,F2_CONTSOC,F2_BASEINS,');
      dtm.cabnf.sql.Add(' F2_VALIMP5,F2_VALIMP6,F2_BASIMP5,F2_BASIMP6,');
      dtm.cabnf.sql.Add(' F2_BASEIRR, F2_CHVNFE');
      end
    else if rdgCampos.ItemIndex=1 then begin
      // cte
      dtm.cabnf.sql.Add(' F2_FILIAL, F2_DOC, F2_SERIE, F2_CLIENTE, F2_EMISSAO, F2_DTDIGIT, F2_ESPECIE,');
      dtm.cabnf.sql.Add(' F2_VALMERC, F2_VALBRUT, F2_VALICM, F2_BASEICM, F2_BRICMS,F2_ICMSRET');
      end
    else if rdgCampos.ItemIndex=2 then begin
      // todos
      dtm.cabnf.SQL.Add(' *')
    end;
    dtm.cabnf.sql.Add(' FROM SF2010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
    dtm.cabnf.sql.Add(' AND F2_FILIAL='+QUOTEDSTR(CBBFIL.Text));
    dtm.cabnf.sql.Add(' AND F2_DOC='+QUOTEDSTR(VDOC.Text));
    dtm.cabnf.sql.Add(' AND F2_SERIE='+QUOTEDSTR(VSERIE.Text));
    if vclifor.Text<>'' then dtm.cabnf.sql.Add(' AND F2_CLIENTE='+QUOTEDSTR(VCLIFOR.Text));
  end;
  dtm.cabnf.Open;
  if dtm.cabnf.RecordCount>1 then begin
    showmessage('Atenção : Existe mais de uma nota com estes parâmetros !');
    showmessage('Selecione um Cliente/Fornecedor e refaça a consulta !');
    dbgCab.ReadOnly :=true;
    dbgIt.ReadOnly  :=true;
    dbgF3.ReadOnly  :=true;
    dbgFt.ReadOnly  :=true;
    dbgcda.ReadOnly :=true;
    dbgcd2.ReadOnly :=true;
    dbgcd5.ReadOnly :=true;
    end
  else begin
    dbgcab.ReadOnly :=(htusu.usuniv<2);
    dbgit.ReadOnly  :=dbgcab.ReadOnly;
    dbgf3.ReadOnly  :=dbgcab.ReadOnly;
    dbgft.ReadOnly  :=dbgcab.ReadOnly;
    dbgcda.ReadOnly :=dbgcab.ReadOnly;
    dbgcd2.ReadOnly :=dbgcab.ReadOnly;
    dbgcd5.ReadOnly :=dbgcab.ReadOnly;
    if (htusu.usuniv>1) then label23.Caption:='ALTERA';
  end;
  dtm.itnf.Close;
  dtm.itnf.SQL.Clear;
  dtm.itnf.SQL.Add('SELECT');
  if cbbtm.Text='E' then begin
    if rdgCampos.ItemIndex=0 then begin
      dtm.itnf.sql.Add(' D1_FILIAL, D1_DOC, D1_SERIE, D1_FORNECE, D1_EMISSAO, D1_DTDIGIT, ');
      dtm.itnf.sql.Add(' D1_CF, D1_TES, D1_TOTAL, D1_DESPESA, D1_VALFRE, D1_SEGURO, D1_CLASFIS,');
      dtm.itnf.sql.Add(' D1_VALICM, D1_BASEICM, D1_BRICMS, D1_PICM, D1_ICMSDIF, D1_ICMSCOM, D1_ICMSRET,');
      dtm.itnf.sql.Add(' D1_VALIPI, D1_BASEIPI, D1_IPI,');
      dtm.itnf.sql.Add(' D1_BASEFUN, D1_VALINS, D1_VALFUN, D1_BASEINS, D1_VALSES, D1_ALIQFUN, D1_ALIQINS, D1_ALIQSES, D1_BASESES,');
      dtm.itnf.sql.Add(' D1_ALQIMP5 AS ALQ_COF, D1_ALQIMP6 AS ALQ_PIS, D1_VALIMP5 AS VAL_COF, D1_VALIMP6 AS VAL_PIS, D1_BASIMP5 AS BAS_COF, D1_BASIMP6 AS BAS_PIS,');
      dtm.itnf.sql.Add(' D1_BASECSL, D1_VALCSL, D1_ALQCSL,');
      dtm.itnf.sql.Add(' D1_BASEIRR, D1_VALIRR, D1_ALIQIRR, D1_NFORIGI, D1_SERIORI');
      end
    else if rdgCampos.ItemIndex=2 then begin
      dtm.itnf.sql.Add(' *')
    end;
    dtm.itnf.sql.Add(' FROM SD1010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
    dtm.itnf.sql.Add(' AND D1_FILIAL='+QUOTEDSTR(CBBFIL.Text));
    dtm.itnf.sql.Add(' AND D1_DOC='+QUOTEDSTR(VDOC.Text));
    dtm.itnf.sql.Add(' AND D1_SERIE='+QUOTEDSTR(VSERIE.Text));
    if vclifor.Text<>'' then dtm.itnf.sql.Add(' AND D1_FORNECE='+QUOTEDSTR(VCLIFOR.Text));
    end
  else begin
    if rdgCampos.ItemIndex=0 then begin
      dtm.itnf.sql.Add(' D2_FILIAL, D2_DOC, D2_SERIE, D2_CLIENTE, D2_EMISSAO, D2_DTDIGIT, ');
      dtm.itnf.sql.Add(' D2_CF, D2_TES, D2_TOTAL, D2_DESPESA, D2_VALFRE, D2_CLASFIS,');
      dtm.itnf.sql.Add(' D2_VALICM, D2_BASEICM, D2_BRICMS, D2_PICM, D2_ICMSRET,');
      dtm.itnf.sql.Add(' D2_VALIPI, D2_BASEIPI, D2_IPI,');
      dtm.itnf.sql.Add(' D2_BASEFUN, D2_VALINS, D2_VALFUN, D2_BASEINS, D2_ALIQFUN, D2_ALIQINS, ');
      dtm.itnf.sql.Add(' D2_ALQIMP5 AS ALQ_COF, D2_ALQIMP6 AS ALQ_PIS, D2_VALIMP5 AS VAL_COF, D2_VALIMP6 AS VAL_PIS, D2_BASIMP5 AS BAS_COF, D2_BASIMP6 AS BAS_PIS,');
      dtm.itnf.sql.Add(' D2_BASECSL, D2_VALCSL, D2_ALQCSL,');
      dtm.itnf.sql.Add(' D2_BASEIRR ');
      end
    else if rdgCampos.ItemIndex=1 then begin
      dtm.itnf.sql.Add(' D2_FILIAL, D2_DOC, D2_SERIE, D2_CLIENTE, D2_EMISSAO, D2_DTDIGIT, ');
      dtm.itnf.sql.Add(' D2_CF, D2_TES, D2_TOTAL, D2_CLASFIS,');
      dtm.itnf.sql.Add(' D2_VALICM, D2_BASEICM, D2_BRICMS, D2_PICM, D2_ICMSRET');
      end
    else if rdgCampos.ItemIndex=2 then begin
      dtm.itnf.sql.Add(' *')
    end;
    dtm.itnf.sql.Add(' FROM SD2010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
    dtm.itnf.sql.Add(' AND D2_FILIAL='+QUOTEDSTR(CBBFIL.Text));
    dtm.itnf.sql.Add(' AND D2_DOC='+QUOTEDSTR(VDOC.Text));
    dtm.itnf.sql.Add(' AND D2_SERIE='+QUOTEDSTR(VSERIE.Text));
    if vclifor.Text<>'' then dtm.itnf.sql.Add(' AND D2_FORNECE='+QUOTEDSTR(VCLIFOR.Text));
  end;
  dtm.itnf.Open;
  dtm.sf3.Close;
  dtm.sf3.SQL.Clear;
  dtm.sf3.SQL.Add('SELECT ');
  if rdgCampos.ItemIndex=0 then begin
    dtm.sf3.SQL.Add(' F3_FILIAL, F3_NFISCAL, F3_SERIE, F3_CLIEFOR, F3_ENTRADA, F3_ESPECIE,');
    dtm.sf3.SQL.Add(' F3_CFO, F3_VALCONT, F3_DESPESA, F3_VALOBSE, F3_BSREIN,');
    dtm.sf3.SQL.Add(' F3_VALICM,  F3_BASEICM, F3_ALIQICM, F3_ISENICM, F3_ICMSDIF, F3_ICMSCOM, F3_ICMSRET, F3_OUTRICM, F3_OBSICM, F3_TRFICM,');
    dtm.sf3.SQL.Add(' F3_VALIPI,  F3_BASEIPI, F3_OUTRIPI, F3_ISENIPI, F3_IPIOBS, F3_CHVNFE');
    end
  else if rdgCampos.ItemIndex=1 then begin
    dtm.sf3.SQL.Add(' F3_FILIAL, F3_NFISCAL, F3_SERIE, F3_CLIEFOR, F3_ENTRADA, F3_ESPECIE,');
    dtm.sf3.SQL.Add(' F3_CFO, F3_VALCONT,');
    dtm.sf3.SQL.Add(' F3_VALICM,  F3_BASEICM, F3_ALIQICM, F3_ISENICM, F3_OUTRICM,');
    dtm.sf3.SQL.Add(' F3_CHVNFE');
    end
  else if rdgCampos.ItemIndex=2 then begin
    dtm.sf3.SQL.Add(' *')
  end;
  dtm.sf3.sql.Add(' FROM SF3010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
  dtm.sf3.sql.Add(' AND F3_FILIAL='+QUOTEDSTR(CBBFIL.Text));
  dtm.sf3.sql.Add(' AND F3_NFISCAL='+QUOTEDSTR(VDOC.Text));
  dtm.sf3.sql.Add(' AND F3_SERIE='+QUOTEDSTR(VSERIE.Text));
  if dtm.cabnf.RecordCount=0 then begin
    dtm.sf3.sql.Add(' AND F3_SERIE='+QUOTEDSTR('xxx'));  // força retorno nulo quando não houver cabeçario de nota disponivel
  end;

  if vclifor.Text<>'' then dtm.sf3.sql.Add(' AND F3_CLIEFOR='+QUOTEDSTR(VCLIFOR.Text));
  dtm.sf3.Open;
  dtm.SFT.Close;
  dtm.SFT.SQL.Clear;
  dtm.SFT.SQL.Add('SELECT');
  if rdgCampos.ItemIndex=0 then begin
    dtm.SFT.SQL.Add(' FT_FILIAL , FT_CFOP   , FT_NFISCAL, FT_SERIE, FT_ESPECIE, FT_CLIEFOR, FT_ENTRADA, FT_DESCONT, FT_TOTAL,');
    dtm.SFT.SQL.Add(' FT_CLASFIS, FT_VALICM , FT_BASEICM, FT_ALIQICM, FT_ISENICM, FT_ICMSDIF, FT_ICMSCOM, FT_ICMSRET, FT_OUTRICM, FT_OBSICM, FT_TRFICM,');
    dtm.SFT.SQL.Add(' FT_VALIPI , FT_BASEIPI, FT_OUTRIPI, FT_ISENIPI, FT_ALIQIPI, FT_IPIOBS,');
    dtm.SFT.SQL.Add(' FT_VALINS , FT_BASEINS, FT_ALIQINS,');
    dtm.SFT.SQL.Add(' FT_ALIQCOF, FT_ALIQPIS, FT_VALPIS, FT_BASEPIS, FT_BASECOF, FT_VALCOF, FT_ARETCOF,');
    dtm.SFT.SQL.Add(' FT_CSTPIS , FT_CSTCOF ,');
    dtm.SFT.SQL.Add(' FT_BRETCSL, FT_SEGURO , FT_DESPESA, FT_BSREIN,');
    dtm.SFT.SQL.Add(' FT_BASEIRR, FT_VALIRR , FT_ALIQIRR, FT_CHVNFE ');
    end
  else if rdgCampos.ItemIndex=1 then begin
    dtm.SFT.SQL.Add(' FT_FILIAL, FT_CFOP, FT_NFISCAL, FT_SERIE, FT_ESPECIE, FT_CLIEFOR, FT_ENTRADA, FT_TOTAL,');
    dtm.SFT.SQL.Add(' FT_CLASFIS, FT_VALICM,  FT_BASEICM, FT_ALIQICM, FT_ISENICM, FT_OUTRICM,');
    dtm.SFT.SQL.Add(' FT_CHVNFE ');
    end
  else if rdgCampos.ItemIndex=2 then begin
    dtm.SFT.SQL.Add(' *')
  end;
  dtm.SFT.sql.Add(' FROM SFT010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
  dtm.SFT.sql.Add(' AND FT_FILIAL='+QUOTEDSTR(CBBFIL.Text));
  dtm.SFT.sql.Add(' AND FT_NFISCAL='+QUOTEDSTR(VDOC.Text));
  dtm.SFT.sql.Add(' AND FT_SERIE='+QUOTEDSTR(VSERIE.Text));
  if dtm.cabnf.RecordCount=0 then begin
    dtm.sft.sql.Add(' AND FT_SERIE='+QUOTEDSTR('xxx'));  // força retorno nulo quando não houver cabeçario de nota disponivel
  end;

  if vclifor.Text<>'' then dtm.SFT.sql.Add(' AND FT_CLIEFOR='+QUOTEDSTR(VCLIFOR.Text));
  dtm.SFT.Open;
  dtm.CDA.Close;
  dtm.CDA.SQL.Clear;
  dtm.CDA.SQL.Add('SELECT');
  if rdgCampos.ItemIndex=2 then
    dtm.CDA.SQL.Add(' *')
  else begin
    dtm.CDA.SQL.Add(' CDA_FILIAL, CDA_NUMERO, CDA_SERIE, CDA_ESPECI, CDA_CLIFOR, CDA_CODLAN,');
    dtm.CDA.SQL.Add(' CDA_BASE, CDA_ALIQ, CDA_VALOR');
  end;
  dtm.CDA.sql.Add(' FROM CDA010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
  dtm.CDA.sql.Add(' AND CDA_FILIAL='+QUOTEDSTR(CBBFIL.Text));
  dtm.CDA.sql.Add(' AND CDA_NUMERO='+QUOTEDSTR(VDOC.Text));
  dtm.CDA.sql.Add(' AND CDA_SERIE='+QUOTEDSTR(VSERIE.Text));
  if vclifor.Text<>'' then dtm.CDA.sql.Add(' AND CDA_CLIFOR='+QUOTEDSTR(VCLIFOR.Text));
  dtm.CDA.Open;
  dtm.CD2.Close;
  dtm.CD2.SQL.Clear;
  dtm.CD2.SQL.Add('SELECT');
  if rdgCampos.ItemIndex=2 then
    dtm.CD2.SQL.Add(' *')
  else begin
    dtm.CD2.SQL.Add(' CD2_FILIAL, CD2_DOC, CD2_SERIE, CD2_CODCLI, CD2_CODFOR, CD2_CODPRO,');
    dtm.CD2.SQL.Add(' CD2_IMP, CD2_ORIGEM, CD2_CST, CD2_BC, CD2_ALIQ, CD2_VLTRIB');
  end;
  dtm.CD2.sql.Add(' FROM CD2010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
  dtm.CD2.sql.Add(' AND CD2_FILIAL='+QUOTEDSTR(CBBFIL.Text));
  dtm.CD2.sql.Add(' AND CD2_DOC='+QUOTEDSTR(VDOC.Text));
  dtm.CD2.sql.Add(' AND CD2_SERIE='+QUOTEDSTR(VSERIE.Text));
  if dtm.cabnf.RecordCount=0 then begin
    dtm.cd2.sql.Add(' AND CD2_SERIE='+QUOTEDSTR('xxx'));  // força retorno nulo quando não houver cabeçario de nota disponivel
  end;

  if vclifor.Text<>'' then dtm.CD2.sql.Add(' AND (CD2_CODCLI='+QUOTEDSTR(VCLIFOR.Text)+' OR CD2_CODFOR='+QUOTEDSTR(VCLIFOR.Text)+')');
  dtm.CD2.sql.Add(' ORDER BY CD2_IMP');
  dtm.CD2.Open;
  dtm.CD5.Close;
  dtm.CD5.SQL.Clear;
  dtm.CD5.SQL.Add('SELECT');
  if rdgCampos.ItemIndex=2 then
    dtm.CD5.SQL.Add(' *')
  else begin
    dtm.CD5.SQL.Add(' CD5_FILIAL, CD5_DOC, CD5_SERIE, CD5_ESPEC, CD5_FORNEC,');
    dtm.CD5.SQL.Add(' CD5_BSPIS, CD5_ALPIS, CD5_VLPIS, CD5_BSCOF, CD5_ALCOF, CD5_VLCOF,');
    dtm.CD5.SQL.Add(' CD5_BCIMP, CD5_DSPAD, CD5_VLRII');
  end;
  dtm.CD5.sql.Add(' FROM CD5010 WHERE D_E_L_E_T_='+QUOTEDSTR(' '));
  dtm.CD5.sql.Add(' AND CD5_FILIAL='+QUOTEDSTR(CBBFIL.Text));
  dtm.CD5.sql.Add(' AND CD5_DOC='+QUOTEDSTR(VDOC.Text));
  dtm.CD5.sql.Add(' AND CD5_SERIE='+QUOTEDSTR(VSERIE.Text));
  if vclifor.Text<>'' then dtm.CD5.sql.Add(' AND CD5_FORNEC='+QUOTEDSTR(VCLIFOR.Text));
  dtm.CD5.Open;
  if valor>0 then begin
    poplb(dtm.cabnf);
    poplb(dtm.itnf);
    poplb(dtm.sf3);
    poplb(dtm.SFT);
    poplb(dtm.CDA);
    poplb(dtm.CD2);
    poplb(dtm.CD5);
  end;
end;

procedure TForm2.poplb(qry: TDataSet);
var f: integer;
begin
  // popula o listbox com os campos que tem o mesmo valor
  for f:=0 to qry.FieldCount-1 do begin
    if ((qry.Fields[f].DataType=ftInteger)  or
      (qry.Fields[f].DataType=ftSmallint)  or
      (qry.Fields[f].DataType= ftInteger)  or
      (qry.Fields[f].DataType=ftFloat)     or
      (qry.Fields[f].DataType=ftLargeint)  or
      (qry.Fields[f].DataType=ftShortint)  or
      (qry.Fields[f].DataType=ftExtended)) then
      if (qry.Fields[f].CurValue=valor) then memo1.Lines.Add(qry.Fields[f].FieldName);
  end;
end;

end.
