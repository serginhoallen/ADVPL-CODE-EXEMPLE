unit Relata;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, ExtCtrls, Buttons,DB, ADODB, IniFiles,Printers,
  Vcl.Grids, Vcl.DBGrids, frxClass, frxDBSet, Datasnap.DBClient; //, DBTables;;

type
  TfrmRelata = class(TForm)
    grpData: TGroupBox;
    data2: TDateTimePicker;
    data1: TDateTimePicker;
    grpCliente: TGroupBox;
    edtClienteCodigo: TEdit;
    edtClienteNome: TEdit;
    grpProprietario: TGroupBox;
    edtProprietarioCodigo: TEdit;
    edtProprietarioNome: TEdit;
    grpProduto: TGroupBox;
    edtProdutoCodigo: TEdit;
    edtProdutoNome: TEdit;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    cbRelatorio: TRadioGroup;
    GroupBox3: TGroupBox;
    edtCavalo: TEdit;
    StaticText3: TStaticText;
    btLimpar: TBitBtn;
    rdgEmp: TRadioGroup;
    rdgHora: TRadioGroup;
    rdgOrdem: TRadioGroup;
    chkCancel: TCheckBox;
    qReport: TADOQuery;
    Button1: TButton;
    RelData: TfrxReport;
    frxDBDataset1: TfrxDBDataset;
    RelForn: TfrxReport;
    RelProd: TfrxReport;
    RelCan: TfrxReport;
    RelTurn: TfrxReport;
    qTurno: TADOQuery;
    gbxTurno: TGroupBox;
    chk1: TCheckBox;
    chk2: TCheckBox;
    chk3: TCheckBox;
    chk4: TCheckBox;
    rdgArm: TRadioGroup;
    Memo1: TMemo;
    cdsReport: TClientDataSet;
    cdsReportZBB_TCK: TIntegerField;
    cdsReportZBB_FILIAL: TStringField;
    cdsReportZBB_DSTRAN: TStringField;
    cdsReportZBB_CDTRAN: TStringField;
    cdsReportTEMPO: TStringField;
    cdsReportZBB_PLACAV: TStringField;
    cdsReportZBB_CDFORN: TStringField;
    cdsReportZBB_NOTAFI: TStringField;
    cdsReportZBB_DSFORN: TStringField;
    cdsReportZBB_PESOLQ: TIntegerField;
    cdsReportZBB_PESOCR: TIntegerField;
    cdsReportZBB_PESOEN: TIntegerField;
    cdsReportZBB_PESONF: TIntegerField;
    cdsReportZBB_PLACAR: TStringField;
    cdsReportZBB_PESOSA: TIntegerField;
    cdsReportZBB_STATUS: TStringField;
    cdsReportZBB_CDPROD: TStringField;
    cdsReportZBB_DSPROD: TStringField;
    cdsReportZBB_CANCEL: TIntegerField;
    cdsReportZBB_LOCAL: TStringField;
    cdsReportSEQ: TIntegerField;
    cdsReportAGRUPA: TStringField;
    cdsReportZBB_DATAEN: TStringField;
    cdsReportTE: TStringField;
    cdsReportDATAENT: TStringField;
    cdsReportDATASAI: TStringField;
    qTurnoAGRUPA: TWideStringField;
    qTurnoZBB_TCK: TFloatField;
    qTurnoZBB_FILIAL: TStringField;
    qTurnoZBB_DSTRAN: TStringField;
    qTurnoZBB_CDTRAN: TStringField;
    qTurnoZBB_DATAEN: TStringField;
    qTurnoZBB_DATASA: TStringField;
    qTurnoZBB_HORAEN: TStringField;
    qTurnoZBB_HORASA: TStringField;
    qTurnoZBB_PLACAV: TStringField;
    qTurnoZBB_CDPROD: TStringField;
    qTurnoZBB_DSPROD: TStringField;
    qTurnoZBB_CANCEL: TFloatField;
    qTurnoZBB_CDFORN: TStringField;
    qTurnoZBB_NOTAFI: TStringField;
    qTurnoZBB_DSFORN: TStringField;
    qTurnoZBB_PESOLQ: TFloatField;
    qTurnoZBB_PESOCR: TFloatField;
    qTurnoZBB_PESOEN: TFloatField;
    qTurnoZBB_PESONF: TFloatField;
    qTurnoZBB_PLACAR: TStringField;
    qTurnoZBB_PESOSA: TFloatField;
    qTurnoZBB_STATUS: TStringField;
    qTurnoTE: TWideStringField;
    qTurnoZBB_LOCAL: TStringField;
    qReportAGRUPA: TStringField;
    qReportZBB_TCK: TFloatField;
    qReportZBB_FILIAL: TStringField;
    qReportZBB_DSTRAN: TStringField;
    qReportZBB_CDTRAN: TStringField;
    qReportZBB_DATAEN: TStringField;
    qReportZBB_DATASA: TStringField;
    qReportZBB_HORAEN: TStringField;
    qReportZBB_HORASA: TStringField;
    qReportZBB_PLACAV: TStringField;
    qReportZBB_CDPROD: TStringField;
    qReportZBB_DSPROD: TStringField;
    qReportZBB_CANCEL: TFloatField;
    qReportZBB_CDFORN: TStringField;
    qReportZBB_NOTAFI: TStringField;
    qReportZBB_DSFORN: TStringField;
    qReportZBB_PESOLQ: TFloatField;
    qReportZBB_PESOCR: TFloatField;
    qReportZBB_PESOEN: TFloatField;
    qReportZBB_PESONF: TFloatField;
    qReportZBB_PLACAR: TStringField;
    qReportZBB_PESOSA: TFloatField;
    qReportZBB_STATUS: TStringField;
    qReportZBB_TE: TStringField;
    qReportZBB_LOCAL: TStringField;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BuscaProprietario;
    procedure BuscaFornecedor;
    procedure BuscaCliente;
    procedure BuscaProduto;
    procedure edtProdutoCodigoExit(Sender: TObject);
    procedure edtClienteCodigoExit(Sender: TObject);
    procedure edtProprietarioCodigoExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    //procedure btRelatorioClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btLimparClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure rdgOrdemClick(Sender: TObject);
    procedure rdgEmpClick(Sender: TObject);
    procedure cdsReportTEMPOChange(Sender: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelata: TfrmRelata;

implementation

uses MDI_balanca, busca, dados, uLib;

{$R *.dfm}

procedure TfrmRelata.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if VK_ESCAPE=key then MDI.mostramenu;
end;


// BUSCA PRODUTO  OK
procedure TfrmRelata.BuscaProduto;
begin

  if ((trim(edtProdutoCodigo.text)='') or (trim(edtProdutoCodigo.text)='0')) then
    exit;

  with dados.DataModulo do begin
    sqlAux.Close;
    sqlAux.SQL.Clear;
    sqlAux.SQL.Add(' select B1_COD, B1_DESC FROM SB1010');
    sqlAux.SQL.Add(' WHERE B1_COD='+#39+trim(edtProdutoCodigo.text)+#39);
    sqlAux.SQL.Add(' AND B1_FILIAL='+quotedstr(copy(rdgEmp.Items[rdgEmp.ItemIndex],1,2)));
    sqlAux.SQL.Add(' AND D_E_L_E_T_<>'+#39+'*'+#39);
    sqlAux.ExecSQL;
    sqlAux.open;

    if (sqlAux.recordcount>0) then begin
      edtProdutoNome.Text:=trim(sqlAux.fieldbyname('B1_DESC').asstring);

      end
    else begin
      sqlBusca.Close;
      sqlBusca.SQL.Clear;
      sqlBusca.SQL.Add(' select B1_COD AS "CODIGO", B1_DESC "DESCRICAO" FROM SB1010');
      sqlBusca.SQL.Add(' WHERE D_E_L_E_T_<>'#39+'*'+#39);
      sqlBusca.SQL.Add(' AND B1_FILIAL='+quotedstr(copy(rdgEmp.Items[rdgEmp.ItemIndex],1,2)));
      sqlBusca.SQL.Add(' ORDER BY B1_DESC');
      sqlBusca.open;
      sqlBusca.Locate('DESCRICAO',trim(edtProdutoCodigo.Text), [loCaseInsensitive, loPartialKey]);

      POP_BUSCA.dbgBusca.Columns[0].Width:=100; //CODIGO
      POP_BUSCA.dbgBusca.Columns[1].Width:=450; //DESCRICAO

      pop_busca.ShowModal;
      if (pop_busca.retorno) then begin
        edtProdutoCodigo.Text:=trim(sqlBusca.fieldbyname('CODIGO').asstring);
        edtProdutoNome.Text:=trim(sqlBusca.fieldbyname('DESCRICAO').asstring);

        end
      else begin
        edtProdutoCodigo.Text:='0';
        edtProdutoNome.clear;
        edtProdutoCodigo.setfocus;

      end;
    end;
  end;
end;

 // BUSCA PROPRIETARIO/TRANSPORTADOR  ok
procedure TfrmRelata.BuscaProprietario;
begin
  if ((trim(edtProprietarioCodigo.text)='') OR (trim(edtProprietarioCodigo.text)='0'))then
    exit;

  with dados.DataModulo do begin
    sqlAux.Close;
    sqlAux.SQL.Clear;
    sqlAux.SQL.Add(' select A2_COD, A2_NOME FROM SA2010');
    sqlAux.SQL.Add(' WHERE A2_COD='+#39+trim(edtProprietarioCodigo.text)+#39+' AND D_E_L_E_T_<>'+#39+'*'+#39);
    sqlAux.open;

    if (sqlAux.RecordCount>0) then begin
      edtProprietarioNome.Text:=trim(sqlAux.fieldbyname('A2_NOME').asstring);
      if (edtClienteCodigo.CanFocus) then edtClienteCodigo.setfocus;
      end
    else begin
      sqlBusca.Close;
      sqlBusca.SQL.Clear;
      sqlBusca.SQL.Add(' select A2_COD AS "CODIGO", A2_NOME AS "NOME", A2_MUN AS "CIDADE" , A2_CGC AS "CGC", A2_INSCR AS "INSCR" FROM SA2010');
      sqlBusca.SQL.Add(' WHERE  A2_COD<>'+#39+#39+' AND A2_NOME<>'+#39+#39);
      sqlBusca.SQL.Add(' AND SA2010.D_E_L_E_T_<>'+#39+'*'+#39);

      if (strtointdef(trim(edtProprietarioCodigo.Text),-5)=-5) then
        sqlBusca.SQL.Add(' ORDER BY A2_NOME')
      else
        sqlBusca.SQL.Add(' ORDER BY A2_CGC');

      sqlBusca.ExecSQL;
      sqlBusca.open;

      if (strtointdef(trim(edtProprietarioCodigo.Text),-5)=-5) then
         sqlBusca.Locate('NOME',trim(edtProprietarioCodigo.Text), [loCaseInsensitive, loPartialKey])
      else
         sqlBusca.Locate('CGC',trim(edtProprietarioCodigo.Text), [loCaseInsensitive, loPartialKey]);

      POP_BUSCA.dbgBusca.Columns[0].Width:=100; //CODIGO
      POP_BUSCA.dbgBusca.Columns[1].Width:=350; //CNOME
      POP_BUSCA.dbgBusca.Columns[2].Width:=200; //CIDADE
      POP_BUSCA.dbgBusca.Columns[3].Width:=175; //CGC
      POP_BUSCA.dbgBusca.Columns[4].Width:=175; //INSCR

      pop_busca.ShowModal;

      if (pop_busca.retorno) then begin
        edtProprietarioCodigo.Text:=trim(sqlBusca.fieldbyname('CODIGO').asstring);
        edtProprietarioNome.Text:=trim(sqlBusca.fieldbyname('NOME').asstring);
        edtClienteCodigo.setfocus;
        end
      else begin
        edtProprietarioCodigo.Text:='0';
        edtProprietarioCodigo.setfocus;
      end;
    end;
  end;
end;


procedure TfrmRelata.Button1Click(Sender: TObject);
var
  campos, tipo, vturnos :string;
  Relatorio: TFrxReport;
  vseq: integer;
begin
  if ((rdgOrdem.ItemIndex=4) and ((trim(edtProdutoCodigo.Text)=''))) then begin
    showmessage('Na listagem por turno é obrigatório definir um produto !');
    edtProdutoCodigo.SetFocus;
    exit;
  end;

  vturnos:='';

  qReport.Close();
  qReport.SQL.Clear;
  qReport.SQL.Add('SELECT ');

  if rdgOrdem.ItemIndex=0      then qReport.SQL.Add(' (ZBB_DSPROD+ZBB_LOCAL) AS AGRUPA ')
  else if rdgOrdem.ItemIndex=1 then qReport.SQL.Add(' (ZBB_DSPROD+ZBB_LOCAL+ZBB_DSFORN) AS AGRUPA ')
  else if rdgOrdem.ItemIndex=2 then qReport.SQL.Add(' (ZBB_DSFORN+ZBB_LOCAL+ZBB_DSPROD) AS AGRUPA ')
  else if rdgOrdem.ItemIndex=3 then qReport.SQL.Add(' (ZBB_DATASA+ZBB_LOCAL+ZBB_DSPROD) AS AGRUPA ')
  else if rdgOrdem.ItemIndex=4 then qReport.SQL.Add(' (ZBB_DATAEN+ZBB_LOCAL+ZBB_TE) AS AGRUPA ');

  campos:=' ,ZBB_TCK, ZBB_FILIAL, ZBB_DSTRAN, ZBB_CDTRAN,';
  campos:=campos+' ZBB_DATAEN, ZBB_DATASA, ';
  campos:=campos+' ZBB_HORAEN, ZBB_HORASA, ';
  campos:=campos+' ZBB_PLACAV, ZBB_CDPROD, ZBB_DSPROD, ZBB_CANCEL,';
  campos:=campos+' ZBB_CDFORN, ZBB_NOTAFI, ZBB_DSFORN, ZBB_PESOLQ,ZBB_PESOCR,';
  campos:=campos+' ZBB_PESOEN, ZBB_PESONF, ZBB_PLACAR, ZBB_PESOSA, ZBB_STATUS, ';
  campos:=campos+' (CASE WHEN ZBB_LOCAL='+QUOTEDSTR('01')+' THEN '+QUOTEDSTR('01-EXP/MOEGA');
  campos:=campos+' ELSE '+QUOTEDSTR('02-SILOS')+' END) AS ZBB_LOCAL, ZBB_TE';


  qReport.SQL.Add(campos);
  qReport.SQL.Add(' FROM ZBB010 WHERE ZBB010.D_E_L_E_T_<>'+#39+'*'+#39);

  if copy(rdgEmp.Items[rdgEmp.ItemIndex],1,2)<>'99' then
    qReport.SQL.Add(' AND ZBB_FILIAL='+quotedstr(copy(rdgEmp.Items[rdgEmp.ItemIndex],1,2)));

  if rdgOrdem.ItemIndex=4 then begin
    if chk1.Checked then vturnos:=quotedstr('1');
    if chk2.Checked then if vturnos='' then vturnos:=quotedstr('2') else vturnos:=vturnos+(','+quotedstr('2'));
    if chk3.Checked then if vturnos='' then vturnos:=quotedstr('3') else vturnos:=vturnos+(','+quotedstr('3'));
    if chk4.Checked then if vturnos='' then vturnos:=quotedstr('4') else vturnos:=vturnos+(','+quotedstr('4'));
    if vturnos<>'' then vturnos:='('+vturnos+')';
    qReport.SQL.Add(' AND ZBB_TE IN '+vturnos);
  end;

  if (chkCancel.Checked=true) then begin //CANCELADOS
    qReport.SQL.Add(' AND ZBB_CANCEL=9');  // SOMENTE OS CANCELADOS.
    qReport.SQL.Add(' AND ZBB_DATAEN>='+#39+FormatDateTime('yyyymmdd',data1.Date)+#39);
    qReport.SQL.Add(' AND ZBB_DATAEN<='+#39+FormatDateTime('yyyymmdd',data2.Date)+#39);
    qReport.SQL.Add(' ORDER BY ZBB_DSFORN, ZBB_TCK');

    tipo:='Cancelados';
    Relatorio:=TFrxReport.Create(relcan);
    relatorio:=relcan;
    end
  else begin
    qReport.SQL.Add(' AND ZBB_CANCEL<9');  // NÃO TRAZ OS CANCELADOS.

    if cbRelatorio.ItemIndex=2 then begin
      //PATIO
      qReport.SQL.Add(' AND ZBB_DATASA='+QUOTEDSTR(''));
      tipo:='Pátio';
      end
    else begin
      // PERIODO DATA
      // PERIODO HORA
      if rdgOrdem.ItemIndex=4 then begin
        // relatorio por data de entrada
        if rdgHora.ItemIndex=0 then begin
          qReport.SQL.Add(' AND ZBB_DATAEN>='+#39+FormatDateTime('yyyymmdd',data1.Date)+#39);
          qReport.SQL.Add(' AND ZBB_DATAEN<='+#39+FormatDateTime('yyyymmdd',data2.Date)+#39);
          end
        else begin
          qReport.SQL.Add(' AND (ZBB_DATAEN+ZBB_HORAEN>='+QUOTEDSTR(FormatDateTime('yyyymmdd',data1.Date)+'07:30')+')');
          qReport.SQL.Add(' AND (ZBB_DATAEN+ZBB_HORAEN<='+QUOTEDSTR(FormatDateTime('yyyymmdd',data2.Date)+'07:29')+')');
        end;
        end
      else begin
        // relatorio por data de saida
        if rdgHora.ItemIndex=0 then begin
          qReport.SQL.Add(' AND ZBB_DATASA>='+#39+FormatDateTime('yyyymmdd',data1.Date)+#39);
          qReport.SQL.Add(' AND ZBB_DATASA<='+#39+FormatDateTime('yyyymmdd',data2.Date)+#39);
          end
        else begin
          qReport.SQL.Add(' AND (ZBB_DATASA+ZBB_HORASA>='+QUOTEDSTR(FormatDateTime('yyyymmdd',data1.Date)+'07:30')+')');
          qReport.SQL.Add(' AND (ZBB_DATASA+ZBB_HORASA<='+QUOTEDSTR(FormatDateTime('yyyymmdd',data2.Date)+'07:29')+')');
        end;
      end;
    end;

    //RECEBIMENTO
    if cbRelatorio.ItemIndex=0 then begin
      qReport.SQL.Add(' AND ZBB_PESOEN>ZBB_PESOSA AND ZBB_PESOSA>0');
      if rdgOrdem.ItemIndex=4 then
        tipo:='Recebimento por TURNO'
      else
        tipo:='Recebimento';
      end
    else if cbRelatorio.ItemIndex=1 then begin
      qReport.SQL.Add(' AND ZBB_PESOEN<ZBB_PESOSA ');
      tipo:='Expedição'
    end;
    //PLACA
    if (trim(edtCavalo.Text)<>'') then begin
       qReport.SQL.Add(' AND ZBB_PLACAV='+#39+trim(edtCavalo.Text)+#39);
    end;

    //PRODUTO
    if (trim(edtProdutoCodigo.Text)<>'') then begin
      if (trim(edtProdutoCodigo.Text)='0') then
        qReport.SQL.Add(' AND ZBB_DSPROD LIKE '+ quotedstr('%'+trim(edtProdutoNome.Text)+'%'))
    else
      qReport.SQL.Add(' AND ZBB_CDPROD='+#39+trim(edtProdutoCodigo.Text)+#39);
    end;

    //ARMAZEM
    case rdgArm.ItemIndex of
      1: qReport.SQL.Add(' AND ZBB_LOCAL='+quotedstr('01'));
      2: qReport.SQL.Add(' AND ZBB_LOCAL='+quotedstr('02'));
    end;

    //PROPRIETARIO
    if (trim(edtProprietarioCodigo.Text)<>'') then begin
      if (trim(edtProprietarioCodigo.Text)='0') then
        qReport.SQL.Add(' AND ZBB_DSTRAN LIKE '+ quotedstr(trim(edtProprietarioNome.Text)+'%'))
      else
        qReport.SQL.Add(' AND ZBB_CDTRAN='+#39+trim(edtProprietarioCodigo.Text)+#39);
    end;

    //FORNECEDOR
    if (trim(edtClienteCodigo.Text)<>'') then begin
      if (trim(edtClienteCodigo.Text)='0') then
        qReport.SQL.Add(' AND ZBB_DSFORN LIKE'+ quotedstr(trim(edtClienteNome.Text)+'%'))
      else
        qReport.SQL.Add(' AND ZBB_CDFORN='+#39+trim(edtClienteCodigo.Text)+#39);
    end;

    if rdgOrdem.ItemIndex=0 then begin
      qReport.SQL.Add(' ORDER BY ZBB_DSPROD, ZBB_LOCAL, ZBB_TCK');
      Relatorio:=TFrxReport.Create(relprod);
      relatorio:=relprod;
      end
    else if rdgOrdem.ItemIndex=1 then begin
      qReport.SQL.Add(' ORDER BY ZBB_DSPROD, ZBB_LOCAL, ZBB_DSFORN');
      Relatorio:=TFrxReport.Create(relProd);
      relatorio:=relprod;
      end
    else if rdgOrdem.ItemIndex=2 then begin
      qReport.SQL.Add(' ORDER BY ZBB_DSFORN, ZBB_LOCAL, ZBB_DSPROD, ZBB_TCK');
      Relatorio:=TFrxReport.Create(relforn);
      relatorio:=relforn;
      end
    else if rdgOrdem.ItemIndex=3 then begin
      qReport.SQL.Add(' ORDER BY ZBB_DATASA, ZBB_LOCAL, ZBB_DSPROD');
      Relatorio:=TFrxReport.Create(reldata);
      relatorio:=reldata;
      end
    else if rdgOrdem.ItemIndex=4 then begin  // turno
      qReport.SQL.Add(' ORDER BY ZBB_DATAEN, ZBB_LOCAL, ZBB_HORAEN, ZBB_TE, ZBB_DSPROD');
      Relatorio:=TFrxReport.Create(relturn);
      relatorio:=relturn;
    end;
  end;

  // variaveis

  relatorio.Variables['tipo']:=quotedstr(tipo);
  relatorio.Variables['dataini']:=QuotedStr(datetostr(data1.Date));
  relatorio.Variables['datafim']:=QuotedStr(datetostr(data2.Date));

  if length(edtClienteNome.Text)=0 then
    relatorio.Variables['cliente']:=quotedstr('Todos')
  else
    relatorio.Variables['cliente']:=quotedstr(edtClienteNome.Text);

  if length(edtProprietarioNome.Text)=0 then
     relatorio.Variables['transpo']:=quotedstr('Todos')
  else
    relatorio.Variables['transpo']:=quotedstr(edtProprietarioNome.Text);

  if length(edtCavalo.Text)=0 then
    relatorio.Variables['placa']:=quotedstr('Todos')
  else
    relatorio.Variables['placa']:=quotedstr(edtCavalo.Text);

  if length(edtProdutoNome.Text)=0 then
    relatorio.Variables['produto']:=quotedstr('Todos')
  else
    relatorio.Variables['produto']:=quotedstr(edtProdutoNome.Text);

  if rdgEmp.ItemIndex=8 then
    relatorio.Variables['empresa']:=quotedstr('Todos')
  else
    relatorio.Variables['empresa']:=quotedstr(rdgEmp.Items[rdgEmp.ItemIndex]);

  if rdghora.ItemIndex=0 then begin
    relatorio.Variables['horaini']:=quotedstr('00:00');
    relatorio.Variables['horafim']:=quotedstr('24:00');
    end
  else begin
    relatorio.Variables['horaini']:=quotedstr('07:30');
    relatorio.Variables['horafim']:=quotedstr('07:29');
  end;

  cdsReport.EmptyDataSet;
  vseq:=1;
  memo1.Lines:=qReport.SQL;
  qReport.Open;
  while not qReport.Eof do begin
    cdsReport.Insert;
    cdsReportZBB_TCK.AsInteger   :=qReportZBB_TCK.AsInteger;
    cdsReportZBB_FILIAL.AsString :=qReportZBB_FILIAL.AsString;
    cdsReportZBB_DSTRAN.AsString :=qReportZBB_DSTRAN.AsString;
    cdsReportZBB_CDTRAN.AsString :=qReportZBB_CDTRAN.AsString;
    cdsReportDATAENT.AsString    :=stoc(qReportZBB_DATAEN.asString)+' '+qReportZBB_HORAEN.asstring;
    cdsReportDATASAI.AsString    :=stoc(qReportZBB_DATASA.asString)+' '+qReportZBB_HORASA.asstring;
    cdsReportTEMPO.AsString      :=SecToFmt(Intervalo(qReportZBB_DATAEN.asString, qReportZBB_HORAEN.asString, qReportZBB_DATASA.asString, qReportZBB_HORASA.asString), true);
    cdsReportZBB_DATAEN.AsString :=qReportZBB_DATAEN.AsString;
    cdsReportZBB_PLACAV.AsString :=qReportZBB_PLACAV.AsString;
    cdsReportZBB_CDPROD.AsString :=qReportZBB_CDPROD.AsString;
    cdsReportZBB_DSPROD.AsString :=qReportZBB_DSPROD.AsString;
    cdsReportZBB_CANCEL.AsInteger:=qReportZBB_CANCEL.AsInteger;
    cdsReportZBB_CDFORN.AsString :=qReportZBB_CDFORN.AsString;
    cdsReportZBB_NOTAFI.AsString :=qReportZBB_NOTAFI.AsString;
    cdsReportZBB_DSFORN.AsString :=qReportZBB_DSFORN.AsString;
    cdsReportZBB_PESOLQ.AsInteger:=qReportZBB_PESOLQ.AsInteger;
    cdsReportZBB_PESOCR.AsInteger:=qReportZBB_PESOCR.AsInteger;
    cdsReportZBB_PESOEN.AsInteger:=qReportZBB_PESOEN.AsInteger;
    cdsReportZBB_PESONF.AsInteger:=qReportZBB_PESONF.AsInteger;
    cdsReportZBB_PLACAR.AsString :=qReportZBB_PLACAR.AsString;
    cdsReportZBB_PESOSA.AsInteger:=qReportZBB_PESOSA.AsInteger;
    cdsReportZBB_STATUS.AsString :=qReportZBB_STATUS.AsString;
    cdsReportAGRUPA.AsString     :=qReportAGRUPA.AsString;
    cdsReportTE.AsString         :=qReportZBB_TE.AsString;
    cdsReportZBB_LOCAL.AsString  :=qReportZBB_LOCAL.AsString;
    cdsReportSEQ.AsInteger       :=vseq;
    cdsReport.Post;
    vseq:=vseq+1;
     qReport.Next;
  end;
  relatorio.ShowReport();

  qReport.Close;
  cdsReport.EmptyDataSet;

end;

procedure TfrmRelata.cdsReportTEMPOChange(Sender: TField);
begin

end;

//BUSCA FORNECEDOR   ok
procedure TfrmRelata.BuscaFornecedor;
begin
 if ((trim(edtClienteCodigo.text)='') or (trim(edtClienteCodigo.text)='0')) then
    exit;

  with dados.DataModulo do begin
    sqlAux.Close;
    sqlAux.SQL.Clear;
    sqlAux.SQL.Add(' select A2_COD, A2_NOME FROM SA2010');
    sqlAux.SQL.Add(' WHERE A2_COD='+#39+trim(edtClienteCodigo.text)+#39+' AND D_E_L_E_T_<>'+#39+'*'+#39);
    sqlAux.ExecSQL;
    sqlAux.open;

    if (sqlAux.recordcount>0) then begin
      edtClienteNome.Text:=trim(sqlAux.fieldbyname('A2_NOME').asstring);
      edtProdutoCodigo.setfocus;
      end
    else begin
      sqlBusca.Close;
      sqlBusca.SQL.Clear;
      sqlBusca.SQL.Add(' select A2_COD AS "CODIGO", A2_NOME AS "NOME", A2_MUN  AS "CIDADE" , A2_CGC AS "CGC", A2_INSCR AS "INSCR" FROM SA2010');
      sqlBusca.SQL.Add(' WHERE D_E_L_E_T_<>'+#39+'*'+#39+ ' AND A2_NOME<>'+#39+#39+' AND A2_COD<>'+#39+#39);
      sqlBusca.ExecSQL;
      sqlBusca.open;

      if (strtointdef(trim(edtClienteCodigo.text),-5)=-5) then
        sqlBusca.SQL.Add(' ORDER BY A2_NOME')
      else
        sqlBusca.SQL.Add(' ORDER BY A2_CGC');

      sqlBusca.ExecSQL;
      sqlBusca.open;

      if (strtointdef(trim(edtClienteCodigo.text),-5)=-5) then
        sqlBusca.Locate('NOME',trim(edtClienteCodigo.text), [loCaseInsensitive, loPartialKey])
      else
        sqlBusca.Locate('CGC',trim(edtClienteCodigo.text), [loCaseInsensitive, loPartialKey]);

      POP_BUSCA.dbgBusca.Columns[0].Width:=100; //CODIGO
      POP_BUSCA.dbgBusca.Columns[1].Width:=350; //NOME
      POP_BUSCA.dbgBusca.Columns[2].Width:=200; //CIDADE
      POP_BUSCA.dbgBusca.Columns[3].Width:=175; //CGC
      POP_BUSCA.dbgBusca.Columns[4].Width:=175; //INSCR

      pop_busca.ShowModal;
      if (pop_busca.retorno) then begin
        edtClienteCodigo.Text:=trim(sqlBusca.fieldbyname('CODIGO').asstring);
        edtClienteNome.Text:=trim(sqlBusca.fieldbyname('NOME').asstring);
        edtProdutoCodigo.setfocus;
        end
      else begin
        edtClienteCodigo.Text:='0';
        edtClienteNome.clear;
        edtClienteCodigo.setfocus;
      end;
    end;
  end;

end;

//BUSCA CLIENTE    ok
procedure TfrmRelata.BuscaCliente;
begin
  if ((trim(edtClienteCodigo.text)='') or (trim(edtClienteCodigo.text)='0')) then
    exit;

  with dados.DataModulo do begin
    sqlAux.Close;
    sqlAux.SQL.Clear;
    sqlAux.SQL.Add(' select A1_COD, A1_NOME FROM SA1010');
    sqlAux.SQL.Add(' WHERE A1_COD='+#39+trim(edtClienteCodigo.text)+#39+' AND D_E_L_E_T_<>'+#39+'*'+#39);
    sqlAux.ExecSQL;
    sqlAux.open;


    if (sqlAux.recordcount>0) then begin
      edtClienteNome.Text:=trim(sqlAux.fieldbyname('A1_NOME').asstring);
      if (edtProdutoCodigo.CanFocus) then edtProdutoCodigo.setfocus;
      end
    else begin
      sqlBusca.Close;
      sqlBusca.SQL.Clear;
      sqlBusca.SQL.Add(' select A1_COD AS "CODIGO", A1_NOME AS "NOME", A1_MUN  AS "CIDADE" , A1_CGC AS "CGC", A1_INSCR AS "INSCR" FROM SA1010');
      sqlBusca.SQL.Add(' WHERE D_E_L_E_T_<>'+#39+'*'+#39+ ' AND A1_NOME<>'+#39+#39+' AND A1_COD<>'+#39+#39);
      sqlBusca.ExecSQL;
      sqlBusca.open;

      if (strtointdef(trim(edtClienteCodigo.text),-5)=-5) then
        sqlBusca.SQL.Add(' ORDER BY A1_NOME')
      else
        sqlBusca.SQL.Add(' ORDER BY A1_CGC');

      sqlBusca.ExecSQL;
      sqlBusca.open;

      if (strtointdef(trim(edtClienteCodigo.text),-5)=-5) then
        sqlBusca.Locate('NOME',trim(edtClienteCodigo.text), [loCaseInsensitive, loPartialKey])
      else
        sqlBusca.Locate('CGC',trim(edtClienteCodigo.text), [loCaseInsensitive, loPartialKey]);

      POP_BUSCA.dbgBusca.Columns[0].Width:=100; //CODIGO
      POP_BUSCA.dbgBusca.Columns[1].Width:=350; //NOME
      POP_BUSCA.dbgBusca.Columns[2].Width:=200; //CIDADE
      POP_BUSCA.dbgBusca.Columns[3].Width:=175; //CGC
      POP_BUSCA.dbgBusca.Columns[4].Width:=175; //INSCR

      pop_busca.ShowModal;
      if (pop_busca.retorno) then begin
        edtClienteCodigo.Text:=trim(sqlBusca.fieldbyname('CODIGO').asstring);
        edtClienteNome.Text:=trim(sqlBusca.fieldbyname('NOME').asstring);
        edtProdutoCodigo.setfocus;
        end
      else begin
        edtClienteCodigo.Text:='0';
        edtClienteNome.clear;
        edtClienteCodigo.setfocus;
      end;
    end;
  end;
end;

procedure TfrmRelata.edtProdutoCodigoExit(Sender: TObject);
begin
  BuscaProduto;
end;

procedure TfrmRelata.edtClienteCodigoExit(Sender: TObject);
begin
  if (cbRelatorio.Buttons[1].Checked) then
    BuscaCliente

  else if (cbRelatorio.Buttons[0].Checked) then
    BuscaFornecedor;
end;

procedure TfrmRelata.edtProprietarioCodigoExit(Sender: TObject);
begin
  BuscaProprietario;
end;

procedure TfrmRelata.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then  begin
    Perform (CM_DialogKey, VK_TAB, 0);
    key:=#0;
  end;
end;

procedure TfrmRelata.rdgEmpClick(Sender: TObject);
begin
  edtProdutoCodigo.Clear;
  edtProdutoNome.Clear;
end;

procedure TfrmRelata.rdgOrdemClick(Sender: TObject);
begin
  gbxTurno.Enabled:=(rdgOrdem.ItemIndex=4);
end;

procedure TfrmRelata.FormCreate(Sender: TObject);
begin
  TOP:=0;
  LEFT:=0;
  data1.Date:=date;
  data2.Date:=date;
end;

procedure TfrmRelata.btLimparClick(Sender: TObject);
begin
  edtcavalo.Clear;
  edtClientecodigo.Clear;
  edtClientenome.Clear;
  edtProprietariocodigo.Clear;
  edtProprietarionome.Clear;
  edtProdutocodigo.Clear;
  edtProdutonome.Clear;
  chkCancel.Checked:=false;
end;

end.


