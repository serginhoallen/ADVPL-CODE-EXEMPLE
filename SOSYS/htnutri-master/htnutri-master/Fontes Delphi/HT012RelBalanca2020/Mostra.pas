unit Mostra;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls,Grids, DBGrids, StdCtrls, Mask, DBCtrls,
  Db, ADODB,Printers, System.UITypes;

type
  TfrmMostra = class(TForm)
    grpEmpresa: TGroupBox;
    Label24: TLabel;
    Label5: TLabel;
    lblTicket: TLabel;
    cbCodEmp: TComboBox;
    grpVeiculo: TGroupBox;
    Label30: TLabel;
    Label31: TLabel;
    Label33: TLabel;
    Label26: TLabel;
    cbUF: TComboBox;
    edtCavalo: TEdit;
    edtReboque: TEdit;
    edtCarreta: TEdit;
    gprNotas: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtNota: TEdit;
    edtPesoNF: TMaskEdit;
    grpContrato: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    edtVenda: TEdit;
    edtCompra: TEdit;
    grpProprietario: TGroupBox;
    edtProprietarioCodigo: TEdit;
    edtProprietarioNome: TEdit;
    grpCliente: TGroupBox;
    edtClienteCodigo: TEdit;
    edtClienteNome: TEdit;
    grpEntrada: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    edtEntradaPeso: TEdit;
    edtEntradaData: TEdit;
    edtEntradaHora: TEdit;
    StaticText1: TStaticText;
    edtObs: TEdit;
    grpFrete: TGroupBox;
    Label29: TLabel;
    edtFrete: TEdit;
    grpGraos: TGroupBox;
    Label15: TLabel;
    Label32: TLabel;
    Label34: TLabel;
    edtInteiro: TEdit;
    edtQuebrado: TEdit;
    grpSaida: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtSaidaPeso: TEdit;
    edtSaidaData: TEdit;
    edtSaidaHora: TEdit;
    grpProduto: TGroupBox;
    edtProdutoCodigo: TEdit;
    edtProdutoNome: TEdit;
    grpMotorista: TGroupBox;
    edtMotoristaNome: TEdit;
    grpPeso: TGroupBox;
    Label14: TLabel;
    Label25: TLabel;
    Label13: TLabel;
    edtDiferenca: TEdit;
    edtLiquido: TEdit;
    edtCorrigido: TEdit;
    grpCorrecoes: TGroupBox;
    dbgCorrecoes: TDBGrid;
    //Calculadora: TMathParser;
    btnImprime: TButton;
    btnBusca: TButton;
    dbNavigator: TDBNavigator;
    lblCancelado: TLabel;
    sqlZBB: TADOQuery;
    dtsZBB: TDataSource;
    StaticText4: TStaticText;
    cbbLocal: TComboBox;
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
    sqlZBBZBB_DATAEN: TStringField;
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
    sqlZBBZBB_LOCAL: TStringField;
    sqlZBBZBB_TS: TStringField;
    sqlZBBZBB_TE: TStringField;
    procedure btnExcluiClick(Sender: TObject);
    procedure btnBuscaClick(Sender: TObject);
    procedure carga;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnImprimeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grava;
    procedure BuscaProprietario;
    procedure BuscaFornecedor;
    procedure BuscaCliente;
    procedure BuscaProduto;
    procedure edtProprietarioCodigoExit(Sender: TObject);
    procedure edtProdutoCodigoExit(Sender: TObject);
    procedure edtClienteCodigoExit(Sender: TObject);
    procedure sqlZBBAfterScroll(DataSet: TDataSet);
    function  DesconverteData(data:string):string;
    procedure ImprimeTicket(ticket:string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var    
  //CODIGOS DAS EMPRESAS CONFORME BASE DE DADOS PROTHEUS
  cod_emp: array[0..6] of STRING =('01','21','22','41','45','61','62');

  frmMostra: TfrmMostra;

implementation

uses grid_consulta, dados, MDI_balanca, busca, uLib;

{$R *.dfm}

procedure TfrmMostra.btnBuscaClick(Sender: TObject);
begin
  consulta.edtPlaca.Text:=edtcavalo.Text;
  consulta.show;
end;

procedure TfrmMostra.grava;
begin
  Screen.Cursor:=crHourGlass;
  with dados.DataModulo do begin
    sqlAux.Close;
    sqlAux.SQL.Clear;
    sqlAux.SQL.Add('UPDATE ZBB010 SET ');
    sqlAux.SQL.Add(' ZBB_FILIAL='+#39+copy(cbCodEmp.Items[cbCodEmp.ItemIndex],1,2)+#39+','); //ZBB_FILIAL
    sqlAux.SQL.Add(' ZBB_CONTRA='+#39+edtCompra.Text+#39+',');  //ZBB_CONTRA
    sqlAux.SQL.Add(' ZBB_ORDVEN='+#39+edtVenda.Text+#39+',');   //ZBB_ORDVEN
    sqlAux.SQL.Add(' ZBB_PESONF='+edtPesoNF.Text+',');
    sqlAux.SQL.Add(' ZBB_PLACAR='+#39+edtCarreta.Text+#39+',');
    sqlAux.SQL.Add(' ZBB_PLAREB='+#39+edtReboque.Text+#39+',');
    sqlAux.SQL.Add(' ZBB_NOTAFI='+#39+edtNota.Text+#39+',');
    sqlAux.SQL.Add(' ZBB_MOTORI='+#39+edtMotoristaNome.Text+#39+',');      //ZBB_MOTORI
    sqlAux.SQL.Add(' ZBB_CDTRAN='+#39+edtProprietarioCodigo.Text+#39+','); //ZBB_CDTRAN
    sqlAux.SQL.Add(' ZBB_DSTRAN='+#39+edtProprietarioNome.Text+#39+',');   //ZBB_DSTRAN
    sqlAux.SQL.Add(' ZBB_CDFORN='+#39+edtClienteCodigo.Text+#39+',');      //ZBB_CDFORN
    sqlAux.SQL.Add(' ZBB_DSFORN='+#39+edtClienteNome.Text+#39+',');        //ZBB_DSFORN
    sqlAux.SQL.Add(' ZBB_CDPROD='+#39+edtProdutoCodigo.Text+#39+',');      //ZBB_CDPROD
    sqlAux.SQL.Add(' ZBB_DSPROD='+#39+edtProdutoNome.Text+#39+',');            //ZBB_DSPROD
    sqlAux.SQL.Add(' ZBB_OBS='+#39+edtOBS.Text+#39);            //ZBB_OBS
    sqlAux.SQL.Add(' WHERE ZBB_TCK='+#39+lblTicket.Caption+#39);
    sqlAux.ExecSQL;
    sqlZBB.Refresh;
 end;
 Screen.Cursor:=crDefault;
end;

function TfrmMostra.DesconverteData(data:string):string;
begin
  result:=copy(data,7,2)+'/'+copy(data,5,2)+'/'+copy(data,3,2);
end;

procedure TfrmMostra.carga;
var i:integer;
begin
  with DataModulo do begin
  if sqlZBB.fieldbyname('ZBB_CANCEL').asinteger=9 then
      lblCancelado.Visible:=true
  else
      lblCancelado.Visible:=false;

  for  i:=0 to cbCodEmp.Items.Count-1 do
     if (sqlZBB.fieldbyname('ZBB_FILIAL').asstring=copy(cbCodEmp.Items[i],1,2)) then cbCodEmp.ItemIndex:=i;

  lblTicket.Caption:= sqlZBB.fieldbyname('ZBB_TCK').asstring;

  for  i:=0 to cbUF.Items.Count-1 do
       if (cbUF.Items[i]=sqlZBB.fieldbyname('ZBB_UF').asstring) then cbUF.ItemIndex:=i;

  edtCavalo.Text  := sqlZBB.fieldbyname('ZBB_PLACAV').asstring; //ZBB_PLACAV
  edtCarreta.Text := sqlZBB.fieldbyname('ZBB_PLACAR').asstring; //ZBB_PLACAR
  edtReboque.Text := sqlZBB.fieldbyname('ZBB_PLAREB').asstring; //ZBB_PLAREB

  edtNota.Text    := sqlZBB.fieldbyname('ZBB_NOTAFI').asstring; //ZBB_NOTAFI
  edtPesoNF.Text  := sqlZBB.fieldbyname('ZBB_PESONF').asstring; //ZBB_PESONF

  edtCompra.Text  := sqlZBB.fieldbyname('ZBB_CONTRA').asstring; //ZBB_CONTRA
  edtVenda.Text   := sqlZBB.fieldbyname('ZBB_ORDVEN').asstring; //ZBB_ORDVEN

  edtEntradaPeso.Text := sqlZBB.fieldbyname('ZBB_PESOEN').asstring; //ZBB_PESOEN
  edtEntradaData.Text := STOC(sqlZBB.fieldbyname('ZBB_DATAEN').AsString);
  edtEntradaHora.Text := sqlZBB.fieldbyname('ZBB_HORAEN').AsString;

  edtSaidaPeso.Text   := sqlZBB.fieldbyname('ZBB_PESOSA').asstring;   //ZBB_PESOSA
  edtSaidaData.Text   := STOC(sqlZBB.fieldbyname('ZBB_DATASA').AsString);
  edtSaidaHora.Text   := sqlZBB.fieldbyname('ZBB_HORASA').AsString;

  edtProprietarioCodigo.Text:= trim(sqlZBB.fieldbyname('ZBB_CDTRAN').asstring);//ZBB_CDTRAN
  edtProprietarioNome.Text  := sqlZBB.fieldbyname('ZBB_DSTRAN').asstring; //ZBB_DSTRAN
  edtClienteCodigo.Text     := trim(sqlZBB.fieldbyname('ZBB_CDFORN').asstring); //ZBB_CDFORN
  edtClienteNome.Text       := sqlZBB.fieldbyname('ZBB_DSFORN').asstring; //ZBB_DSFORN

  cbbLocal.ItemIndex        := strtoint(sqlZBB.fieldbyname('ZBB_LOCAL').asstring)-1;
  edtProdutoCodigo.Text     := trim(sqlZBB.fieldbyname('ZBB_CDPROD').asstring); //ZBB_CDPROD
  edtProdutoNome.Text       := sqlZBB.fieldbyname('ZBB_DSPROD').asstring; //ZBB_DSPROD
  edtMotoristaNome.Text     := sqlZBB.fieldbyname('ZBB_MOTORI').asstring; //ZBB_MOTORI
  edtOBS.Text               := sqlZBB.fieldbyname('ZBB_OBS').asstring; //ZBB_OBS

  edtLiquido.Text   := sqlZBB.fieldbyname('ZBB_PESOLQ').asstring; //ZBB_PESOLQ
  edtCorrigido.Text := sqlZBB.fieldbyname('ZBB_PESOCR').asstring; //ZBB_PESOCR

  sqlZ9.Close;
  sqlZ9.SQL.Clear;
  sqlZ9.SQL.Add('SELECT Z9_TITULO, Z9_MEDICAO, Z9_INDAPLI, Z9_DESCONT FROM SZ9010 WHERE ');
  sqlZ9.SQL.Add(' Z9_TCK='+#39+trim(sqlZBB.fieldbyname('ZBB_TCK').asstring+#39));
  sqlZ9.Open;

  if (((trim(edtCompra.Text)<>'0')and(trim(edtCompra.text)<>''))or((trim(edtVenda.Text)<>'0')and(trim(edtVenda.text)<>'')))then begin
          edtClienteCodigo.Enabled:=false;
          edtClienteNome.Enabled:=false;
          edtProdutoCodigo.Enabled:=false;
          edtProdutoNome.Enabled:=false;
          cbCodEmp.Enabled:=false;
      end
  else begin
        edtClienteCodigo.Enabled:=true;
        edtClienteNome.Enabled:=true;
        edtProdutoCodigo.Enabled:=true;
        edtProdutoNome.Enabled:=true;
        cbCodEmp.Enabled:=true;
   end;
   if (StrToIntDef(TRIM(edtSaidaPeso.text),0)>0) then
     edtDiferenca.text:=IntToStr(sqlZBB.FieldByName('ZBB_PESOLQ').AsInteger-sqlZBB.FieldByName('ZBB_PESONF').AsInteger)
   else
    edtDiferenca.text:='0';
    
 end;
end;

procedure TfrmMostra.btnExcluiClick(Sender: TObject);
var  z9_contador:integer;
     NovoTicket:string;
     buttonSelected,rec_contador : Integer;
begin

    with dados.DataModulo do    begin
      if sqlZBB.fieldbyname('ZBB_CANCEL').asinteger=9 then begin
        ShowMessage('Ticket Já EXCLUIDO!');
        exit;
      end;

      if sqlZBB.fieldbyname('ZBB_DATASA').AsString='' then
        buttonSelected := MessageDlg('EXLUIR TODO TICKET?(all)',mtCustom, [mbAll,mbCancel],0)
      else
        buttonSelected := MessageDlg('EXLUIR SOMENTE A SAÍDA? (yes) ou EXLUIR TODO TICKET?(all)',mtCustom, [mbYes,mbAll,mbCancel],0);
       Screen.Cursor:=crHourGlass;
      //'EXLUIR SOMENTE A SAÍDA? (yes)
      if buttonSelected = mrYes  then  begin

        // pega o numero do proximo ticket
        sqlAux.Close;
        sqlAux.SQL.Clear;
        sqlAux.SQL.Add('select MAX(ZBB_TCK)+1 AS "VALOR" from ZBB010');
        sqlAux.Open;
        NovoTicket:=sqlAux.fieldbyname('VALOR').asString;
        sqlAux.close;

        // pega o proximo RECNO
        sqlAux.sql.clear;
        sqlAux.SQL.Add('select MAX(R_E_C_N_O_)+1 AS "VALOR" from ZBB010');
        sqlAux.ExecSQL;
        sqlAux.Open;
        rec_contador:=sqlAux.fieldbyname('VALOR').asinteger;
        sqlAux.Close;

        // grava novo ticket com as informacoes de entrada do original
        sqlAux.SQL.Clear;
        sqlAux.SQL.Add('Insert into ZBB010 (');
        sqlAux.SQL.Add('ZBB_TCK,');
        sqlAux.SQL.Add('R_E_C_N_O_,');
        sqlAux.SQL.Add('ZBB_FILIAL,');
        sqlAux.SQL.Add('ZBB_PLACAV,');
        sqlAux.SQL.Add('ZBB_PLACAR,');
        sqlAux.SQL.Add('ZBB_PLAREB,');
        sqlAux.SQL.Add('ZBB_NOTAFI,');
        sqlAux.SQL.Add('ZBB_PESONF,');
        sqlAux.SQL.Add('ZBB_CONTRA,');
        sqlAux.SQL.Add('ZBB_ORDVEN,');
        sqlAux.SQL.Add('ZBB_PESOEN,');
        sqlAux.SQL.Add('ZBB_DATAEN,');
        sqlAux.SQL.Add('ZBB_CDTRAN,');
        sqlAux.SQL.Add('ZBB_DSTRAN,');
        sqlAux.SQL.Add('ZBB_CDFORN,');
        sqlAux.SQL.Add('ZBB_DSFORN,');
        sqlAux.SQL.Add('ZBB_CDPROD,');
        sqlAux.SQL.Add('ZBB_DSPROD,');
        sqlAux.SQL.Add('ZBB_MOTORI) values (');
        sqlAux.SQL.Add(#39+NovoTicket+#39+',');  //ZBB_TCK
        sqlAux.SQL.Add(IntToStr(rec_contador)+',');  //R_E_C_N_O_
        sqlAux.SQL.Add(#39+copy(cbCodEmp.Items[cbCodEmp.itemIndex],1,2)+#39+','); //ZBB_FILIAL
        sqlAux.SQL.Add(#39+edtCavalo.Text+#39+',');  //ZBB_PLACAV
        sqlAux.SQL.Add(#39+edtCarreta.Text+#39+','); //ZBB_PLACAR
        sqlAux.SQL.Add(#39+edtReboque.Text+#39+','); //ZBB_PLAREB
        sqlAux.SQL.Add(#39+edtNota.Text+#39+',');    //ZBB_NOTAFI
        sqlAux.SQL.Add(edtPesoNF.Text+',');          //ZBB_PESONF
        sqlAux.SQL.Add(#39+edtCompra.Text+#39+',');  //ZBB_CONTRA
        sqlAux.SQL.Add(#39+edtVenda.Text+#39+',');   //ZBB_ORDVEN
        sqlAux.SQL.Add(edtEntradaPeso.Text+',');     //ZBB_PESOEN
        sqlAux.SQL.Add(#39+FormatDateTime('YYYYMMDD',strToDateTime(edtEntradaData.Text))+#39+',');
        sqlAux.SQL.Add(#39+edtProprietarioCodigo.Text+#39+','); //ZBB_CDTRAN
        sqlAux.SQL.Add(#39+edtProprietarioNome.Text+#39+',');   //ZBB_DSTRAN
        sqlAux.SQL.Add(#39+edtClienteCodigo.Text+#39+',');      //ZBB_CDFORN
        sqlAux.SQL.Add(#39+edtClienteNome.Text+#39+',');        //ZBB_DSFORN
        sqlAux.SQL.Add(#39+edtProdutoCodigo.Text+#39+',');      //ZBB_CDPROD
        sqlAux.SQL.Add(#39+edtProdutoNome.Text+#39+',');        //ZBB_DSPROD
        sqlAux.SQL.Add(#39+edtMotoristaNome.Text+#39+')');      //ZBB_MOTORI
        sqlAux.ExecSQL;
        sqlAux.Close;

        if ((trim(edtCompra.Text)<>'0') and (trim(edtCompra.Text)<>'')) then begin
          // copia titulos de descontos para o novo ticket
          // para isso pega o RECNO inicial
          sqlAux.SQL.Clear;
          sqlAux.SQL.Add('select MAX(R_E_C_N_O_) AS "VALOR" from SZ9010');
          sqlAux.Open;
          z9_contador:=sqlAux.fieldbyname('VALOR').asinteger;
          sqlAux.Close;

          sqlCorrecoes.Close;
          sqlCorrecoes.SQL.Clear;
          sqlCorrecoes.SQL.Add('SELECT * FROM SZ8010 WHERE ');
          sqlCorrecoes.SQL.Add(' Z8_FILIAL='+#39+trim(cod_emp[cbCodEmp.ItemIndex])+#39);
          sqlCorrecoes.SQL.Add(' AND Z8_CONTRAT='+#39+trim(edtCompra.Text)+#39);
          sqlCorrecoes.SQL.Add(' AND D_E_L_E_T_<>'+#39+'*'+#39);
          sqlCorrecoes.ExecSQL;
          sqlCorrecoes.Open;

          sqlCorrecoes.First;
          while (not sqlCorrecoes.Eof) do begin
            z9_contador:=z9_contador+1;
            sqlAux.SQL.Clear;
            sqlAux.SQL.Add('INSERT INTO SZ9010 (Z9_FILIAL,Z9_TCK,Z9_ITEM,R_E_C_N_O_,Z9_TITULO) VALUES');
            sqlAux.SQL.Add(' ('+#39+trim(cod_emp[cbCodEmp.ItemIndex])+#39+',');
            sqlAux.SQL.Add(#39+trim(NovoTicket)+#39+',');
            sqlAux.SQL.Add(#39+trim(sqlCorrecoes.fieldbyname('Z8_ITEM').asstring)+#39+',');
            sqlAux.SQL.Add(#39+IntToStr(z9_contador)+#39+',');
            sqlAux.SQL.Add(#39+trim(sqlCorrecoes.fieldbyname('Z8_TITULO').asstring)+#39+')');
            sqlAux.ExecSQL;
            sqlAux.Close;
            sqlCorrecoes.Next;
          end;
        end;

        // marca o ticket original como cancelado.
        sqlAux.SQL.Clear;
        sqlAux.SQL.Add('UPDATE ZBB010 SET ZBB_CANCEL=9 , ZBB_PESOLQ=0 , ZBB_PESOCR=0 , ZBB_PESONF=0 WHERE ZBB_TCK='+#39+trim(lblTicket.Caption)+#39);
        sqlAux.ExecSQL;

        ShowMessage('SAÍDA EXCLUÍDA! Foi reaberto com o Numero : '+NovoTicket);
      end;

      //EXCLUIR TUDO
      if buttonSelected = mrAll then begin
        sqlAux.Close;
        sqlAux.SQL.Clear;
        sqlAux.SQL.Add('UPDATE ZBB010 SET ZBB_CANCEL=9 , ZBB_PESOLQ=0 , ZBB_PESOCR=0 , ZBB_PESONF=0 WHERE ZBB_TCK='+#39+trim(lblTicket.Caption)+#39);
        sqlAux.ExecSQL;
        ShowMessage('TICKET EXCLUÍDO!');
        sqlAux.Close;
      end;
      if (sqlZBB.Active) then
          sqlZBB.Refresh;
    end;
    CARGA;
    Screen.Cursor:=crDefault;
end;

procedure TfrmMostra.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if VK_ESCAPE=key then begin
        if (not edtCavalo.Focused) then
            edtCavalo.setfocus
        else begin
            edtCavalo.Clear;
            MDI.mostramenu;
        end;
    end;
end;

procedure TfrmMostra.FormKeyPress(Sender: TObject; var Key: Char);
begin
if CharInSet(Key,[',','.']) then Key := ',';
  if key=#13 then begin
    key:=#0;
    if ((dbgCorrecoes.Focused) or (dbgCorrecoes.EditorMode)) then begin
      with datamodulo do begin
        if (sqlZ9.Active) then begin
          sqlZ9.Next;
          if (sqlZ9.Eof) then Perform (CM_DialogKey, VK_TAB, 0);
          dbgCorrecoes.SelectedIndex:=1;
        end;
      end;
      end
    else begin
      Perform (CM_DialogKey, VK_TAB, 0);
    end;
  end;
end;


procedure TfrmMostra.btnImprimeClick(Sender: TObject);
begin
  ImprimeTicket(lblTicket.Caption);
end;

procedure TfrmMostra.ImprimeTicket(ticket:string);
begin

  showmessage('IMPRESSAO DE SEGUNDA VIA BLOQUEADA !');

end;

procedure TfrmMostra.FormShow(Sender: TObject);
begin
  edtCavalo.SetFocus;
end;
// BUSCA PROPRIETARIO/TRANSPORTADOR
procedure TfrmMostra.BuscaProprietario;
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
        if (edtClienteCodigo.CanFocus) then edtClienteCodigo.setfocus;
        end
      else begin
        edtProprietarioCodigo.Text:='0';
        if (edtProprietarioCodigo.CanFocus) then edtProprietarioCodigo.setfocus;
      end;
    end;
  end;
end;


// BUSCA PRODUTO
procedure TfrmMostra.BuscaProduto;
begin

  if ((trim(edtProdutoCodigo.text)='') or (trim(edtProdutoCodigo.text)='0')) then
    exit;

  with dados.DataModulo do begin
    sqlAux.Close;
    sqlAux.SQL.Clear;
    sqlAux.SQL.Add(' select B1_COD, B1_DESC FROM SB1010');
    sqlAux.SQL.Add(' WHERE B1_COD='+#39+trim(edtProdutoCodigo.text)+#39);
    sqlAux.SQL.Add(' AND B1_FILIAL='+quotedstr(copy(cbCodEmp.Text,1,2)));
    sqlAux.SQL.Add(' AND D_E_L_E_T_<>'+#39+'*'+#39);
    sqlAux.ExecSQL;
    sqlAux.open;

    if (sqlAux.recordcount>0) then begin
      edtProdutoNome.Text:=trim(sqlAux.fieldbyname('B1_DESC').asstring);
      edtMotoristaNome.setfocus;
      end
    else begin
      sqlBusca.Close;
      sqlBusca.SQL.Clear;
      sqlBusca.SQL.Add(' select B1_COD AS "CODIGO", B1_DESC "DESCRICAO" FROM SB1010');
      sqlBusca.SQL.Add(' WHERE D_E_L_E_T_<>'#39+'*'+#39);
      sqlBusca.SQL.Add(' AND B1_FILIAL='+quotedstr(copy(cbCodEmp.Text,1,2)));
      sqlBusca.SQL.Add(' ORDER BY B1_DESC');
      sqlBusca.ExecSQL;
      sqlBusca.open;
      sqlBusca.Locate('DESCRICAO',trim(edtProdutoCodigo.Text), [loCaseInsensitive, loPartialKey]);

      POP_BUSCA.dbgBusca.Columns[0].Width:=100; //CODIGO
      POP_BUSCA.dbgBusca.Columns[1].Width:=450; //DESCRICAO

      pop_busca.ShowModal;
      if (pop_busca.retorno) then begin
        edtProdutoCodigo.Text:=trim(sqlBusca.fieldbyname('CODIGO').asstring);
        edtProdutoNome.Text:=trim(sqlBusca.fieldbyname('DESCRICAO').asstring);
        edtMotoristaNome.setfocus;
        end
      else begin
        edtProdutoCodigo.Text:='0';
        edtProdutoNome.clear;
        edtProdutoCodigo.setfocus;
      end;
    end;
  end;
end;

//BUSCA FORNECEDOR
procedure TfrmMostra.BuscaFornecedor;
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

//BUSCA CLIENTE
procedure TfrmMostra.BuscaCliente;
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



procedure TfrmMostra.edtProprietarioCodigoExit(Sender: TObject);
begin
        BuscaProprietario;
end;

procedure TfrmMostra.edtProdutoCodigoExit(Sender: TObject);
begin
    BuscaProduto;
end;

procedure TfrmMostra.edtClienteCodigoExit(Sender: TObject);
begin
 if (trim(edtVenda.Text)<>'') then
    BuscaCliente
  else
    BuscaFornecedor;
end;

procedure TfrmMostra.sqlZBBAfterScroll(DataSet: TDataSet);
begin
  carga;
end;

end.
