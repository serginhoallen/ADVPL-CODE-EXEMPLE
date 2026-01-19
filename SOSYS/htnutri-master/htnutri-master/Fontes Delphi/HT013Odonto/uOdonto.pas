unit uOdonto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.StdCtrls,
  Vcl.Mask, Vcl.DBCtrls, Vcl.Grids, Vcl.DBGrids, frxClass, frxDBSet,
  Vcl.ExtCtrls, system.Types, MidasLib;

type
  TfrmOdonto = class(TForm)
    adoHttec: TADOConnection;
    qryCab: TADOQuery;
    qryDet: TADOQuery;
    qryAux: TADOQuery;
    dtsCab: TDataSource;
    dtsDet: TDataSource;
    qryCabCODIGO: TWideStringField;
    qryCabPAGNOM: TWideStringField;
    qryCabPAGCPF: TWideStringField;
    qryCabPAGEND1: TWideStringField;
    qryCabPAGEND2: TWideStringField;
    qryCabRECNOM: TWideStringField;
    qryCabRECCPF: TWideStringField;
    qryCabRECIBO: TIntegerField;
    qryCabMESREF: TWideStringField;
    qryCabVENCIM: TWideStringField;
    gbbCab: TGroupBox;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label9: TLabel;
    DBEdit9: TDBEdit;
    Label10: TLabel;
    DBEdit10: TDBEdit;
    DBGrid1: TDBGrid;
    btnInclui: TButton;
    btnAltera: TButton;
    btnConfirma: TButton;
    btnExcPag: TButton;
    btnImprime: TButton;
    gbbDepend: TGroupBox;
    DBGrid2: TDBGrid;
    frxDataCab: TfrxDBDataset;
    frxReport1: TfrxReport;
    frxDataDet: TfrxDBDataset;
    Label8: TLabel;
    btnExcDep: TButton;
    pnlStCab: TPanel;
    pnlStDet: TPanel;
    qryDetCODIGO: TWideStringField;
    qryDetNOME: TWideStringField;
    qryDetVALOR: TFloatField;
    qryDetSEQ: TIntegerField;
    procedure qryCabAfterScroll(DataSet: TDataSet);
    procedure qryDetBeforePost(DataSet: TDataSet);
    procedure btnIncluiClick(Sender: TObject);
    function padl(s: string; c: char; t: integer): string;
    procedure qryCabBeforePost(DataSet: TDataSet);
    procedure btnConfirmaClick(Sender: TObject);
    function valorPorExtenso(vlr: real): string;
    procedure btnImprimeClick(Sender: TObject);
    procedure btnAlteraClick(Sender: TObject);
    procedure dtsCabStateChange(Sender: TObject);
    procedure btnExcPagClick(Sender: TObject);
    procedure btnExcDepClick(Sender: TObject);
    procedure DBGrid1TitleClick(Column: TColumn);
    procedure dtsDetStateChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOdonto: TfrmOdonto;

implementation

uses uSenha;

var
  reais: real;

{$R *.dfm}

procedure TfrmOdonto.btnAlteraClick(Sender: TObject);
begin
  QryDet.Cancel;
  qryCab.Cancel;
  qryCab.Edit;
end;

procedure TfrmOdonto.btnConfirmaClick(Sender: TObject);
begin
  if dtsCab.State in [dsInsert, dsEdit] then qryCab.Post;
end;

procedure TfrmOdonto.btnExcDepClick(Sender: TObject);
var
  vcodigo: string;
begin
  if application.MessageBox('Excluir Dependente ?','Excluir',MB_ICONQUESTION+MB_YESNO)=IDYES then begin
    vcodigo:=qryCabCODIGO.AsString;

    qryAux.Close;
    qryAux.SQL.Clear;
    qryAux.SQL.Add('DELETE FROM ODO_DET WHERE NOME='+quotedstr(qryDetNOME.AsString));
    qryAux.SQL.Add(' AND CODIGO='+qryDetCODIGO.AsString);
    qryAux.ExecSQL;
    qryAux.Close;

    qryCab.Close;
    qryCab.Open;
    qryDet.Close;
    qryDet.Open;

    qryCab.Locate('CODIGO',VCODIGO,[]);

    showmessage('Dependente) excluído !');
  end;
end;

procedure TfrmOdonto.btnExcPagClick(Sender: TObject);
begin
  if application.MessageBox('Excluir Modelo de Recibo','Excluir',MB_ICONQUESTION+MB_YESNO)=IDYES then begin
    qryAux.Close;
    qryAux.SQL.Clear;
    qryAux.SQL.Add('DELETE FROM ODO_DET WHERE CODIGO='+quotedstr(qryCabCODIGO.AsString));
    qryAux.ExecSQL;
    qryAux.Close;
    qryAux.SQL.Clear;
    qryAux.SQL.Add('DELETE FROM ODO_CAB WHERE CODIGO='+quotedstr(qryCabCODIGO.AsString));
    qryAux.ExecSQL;
    qryCab.Close;
    qryCab.Open;
    qryDet.Close;
    qryDet.Open;
    qryCab.First;
    showmessage('Modelo de Recibo (e dependentes) excluído !');
  end;
end;

procedure TfrmOdonto.btnImprimeClick(Sender: TObject);
var
  texto: string;
  nrecibo: integer;
  vcodigo: string;
begin
  qryCab.Cancel;
  QryDet.Cancel;
  texto:='Recebi(emos) de '+trim(qryCabPAGNOM.AsString)+' o valor de '+
    valorporextenso(reais)+' correspondente ao Plano Odontológico dos funcionários '+
    'ref. ao mês de '+trim(qryCabMESREF.AsString)+' abaixo :';
  vcodigo:=qryCabCODIGO.AsString;

  qryAux.Close;
  qryAux.SQL.Clear;
  qryAux.SQL.Add('SELECT MAX(RECIBO) AS ULTREC FROM ODO_CAB');
  qryAux.Open;
  if qryAux.RecordCount=0 then
    nrecibo:=1
  else
    nrecibo:=qryAux.FieldByName('ULTREC').AsInteger+1;
  qryAux.Close;
  qryAux.SQL.Clear;
  qryAux.SQL.Add('UPDATE ODO_CAB SET RECIBO='+inttostr(nrecibo)+' WHERE CODIGO='+qryCabCODIGO.AsString);
  qryAux.ExecSQL;

  qryCab.Close;
  qryCab.Open;
  qryDet.Close;
  qryDet.Open;

  qryCab.Locate('CODIGO',VCODIGO,[]);

  frxReport1.Variables['Reais']:=quotedstr(label8.Caption);
  frxReport1.Variables['Recebemos']:=quotedstr(texto);
  frxreport1.ShowReport();
end;

procedure TfrmOdonto.btnIncluiClick(Sender: TObject);
begin
  QryDet.Cancel;
  qryCab.Cancel;
  qryCab.Insert;
  dbedit2.setfocus;
end;

procedure TfrmOdonto.DBGrid1TitleClick(Column: TColumn);
begin
  qryCab.Sort:=Column.FieldName;
end;

procedure TfrmOdonto.dtsCabStateChange(Sender: TObject);
begin
  case dtsCab.State of
    dsEdit: pnlStCab.Caption:='ALTERA';
    dsInsert: pnlStCab.Caption:='INCLUI';
  else
    pnlStCab.Caption:='CONSULTA'
  end;
end;

procedure TfrmOdonto.dtsDetStateChange(Sender: TObject);
begin
  case dtsDet.State of
    dsEdit: pnlStDet.Caption:='ALTERA';
    dsInsert: pnlStDet.Caption:='INCLUI';
  else
    pnlStDet.Caption:='CONSULTA'
  end;
end;

procedure TfrmOdonto.FormShow(Sender: TObject);
begin
  htusu.modulo:='HT013';
  htusu.wincap:='Emissor de Recibos';
  htusu.ShowModal;

  if htusu.usuniv<2 then application.Terminate;

end;

function TfrmOdonto.padl(s: string; c: char; t: integer): string;
begin
  result:=stringofchar(c,t-length(s))+s;
end;

procedure TfrmOdonto.qryCabAfterScroll(DataSet: TDataSet);
begin
  qryDet.Close;
  qryDet.SQL.Clear;
  label8.Caption:='R$ 0,00';
  reais:=0;
  if dtsCab.State=dsBrowse then begin
    qryDet.SQL.Add('SELECT * FROM ODO_DET WHERE CODIGO='+inttostr(qryCabCodigo.AsInteger));
    qryDet.SQL.Add(' ORDER BY SEQ');
    qryDet.Open;
    qryDet.First;
    while not qryDet.Eof do begin
      reais:=reais+qryDetVALOR.AsFloat;
      qryDet.Next;
    end;
    label8.Caption:=formatfloat('R$ ###,##0.00',reais);
    qryDet.First;
  end;
end;

procedure TfrmOdonto.qryCabBeforePost(DataSet: TDataSet);
var
  n: integer;
begin
  if dtsCab.State=dsInsert then begin
    qryAux.Close;
    qryAux.SQL.Clear;
    qryAux.SQL.Add('SELECT MAX(CODIGO) AS ULTCOD FROM ODO_CAB');
    qryAux.Open;
    if ((qryAux.RecordCount=0) or (qryAux.FieldByName('ULTCOD').AsString=''))then
      qryCabCodigo.AsString:='000001'
    else begin
      n:=strtoint(qryAux.FieldByName('ULTCOD').AsString)+1;
      qryCabCodigo.AsString:=padl(inttostr(n),'0',6);
    end;
    qryAux.Close;
  end;
end;

procedure TfrmOdonto.qryDetBeforePost(DataSet: TDataSet);
var
  vseq: integer;
begin
  if ((qryCAB.RecordCount=0) or (qryCabCODIGO.AsInteger=0)) then begin
    showmessage('Não é possivel associar dependentes num recibo em branco');
    abort;
    exit;
  end;
  qryAux.Close;
  qryAux.SQL.Clear;
  qryAux.SQL.Add('SELECT MAX(SEQ) AS ULTSEQ FROM ODO_DET');
  qryAux.Open;
  if qryAux.RecordCount=0 then
    vseq:=1
  else
    vseq:=qryAux.FieldByName('ULTSEQ').AsInteger+1;


  qryDetCodigo.AsInteger:=qryCabCodigo.AsInteger;
  qryDetSeq.AsInteger   :=vSeq;
end;

function TfrmOdonto.valorPorExtenso(vlr: real): string;
const
  unidade: array[1..19] of string = ('um', 'dois', 'três', 'quatro', 'cinco', 'seis', 'sete', 'oito',
    'nove', 'dez', 'onze', 'doze', 'treze', 'quatorze', 'quinze', 'dezesseis', 'dezessete', 'dezoito',
    'dezenove'); centena: array[1..9] of string = ('cento', 'duzentos', 'trezentos', 'quatrocentos',
    'quinhentos', 'seiscentos', 'setecentos', 'oitocentos', 'novecentos');
  dezena: array[2..9] of string = ('vinte', 'trinta', 'quarenta', 'cinquenta', 'sessenta', 'setenta',
    'oitenta', 'noventa');
  qualificaS: array[0..4] of string = ('', 'mil', 'milhão', 'bilhão', 'trilhão');
  qualificaP: array[0..4] of string = ('', 'mil', 'milhões', 'bilhões', 'trilhões');
var
  inteiro: Int64;
  resto: real;
  vlrS, s, saux, vlrP, centavos: string;
  n, unid, dez, cent, tam, i: integer;
  umReal, tem: boolean;
begin
  if (vlr = 0) then begin
    valorPorExtenso := 'zero';
    exit;
  end;
  inteiro := trunc(vlr); // parte inteira do valor
  resto   := vlr - inteiro; // parte fracionária do valor
  vlrS    := inttostr(inteiro);
  if (length(vlrS) > 15) then begin
    valorPorExtenso := 'Erro: valor superior a 999 trilhões.';
    exit;
  end;
  s := '';
  centavos := inttostr(round(resto * 100)); // definindo o extenso da parte inteira do valor
  i := 0;
  umReal := false;
  tem := false;
  while (vlrS <> '0') do begin
    tam := length(vlrS); // retira do valor a 1a. parte, 2a. parte, por exemplo, para 123456789:
      // 1a. parte = 789 (centena)
      // 2a. parte = 456 (mil)
      // 3a. parte = 123 (milhões)
    if (tam > 3) then begin
      vlrP := copy(vlrS, tam-2, tam);
      vlrS := copy(vlrS, 1, tam-3);
      end
    else begin // última parte do valor
      vlrP := vlrS;
      vlrS := '0';
    end;
    if (vlrP <> '000') then begin
      saux := '';
      if (vlrP = '100') then
        saux := 'cem'
      else begin
        n := strtoint(vlrP); // para n = 371, tem-se:
        cent := n div 100; // cent = 3 (centena trezentos)
        dez := (n mod 100) div 10; // dez = 7 (dezena setenta)
        unid := (n mod 100) mod 10; // unid = 1 (unidade um)
        if (cent <> 0) then saux := centena[cent];
        if ((dez <> 0) or (unid <> 0)) then begin
          if ((n mod 100) <= 19) then begin
            if (length(saux) <> 0) then
              saux := saux + ' e ' + unidade[n mod 100]
            else
              saux := unidade[n mod 100];
            end
          else begin
            if (length(saux) <> 0) then
              saux := saux + ' e ' + dezena[dez]
            else
              saux := dezena[dez];
            if (unid <> 0) then
              if (length(saux) <> 0) then
                saux := saux + ' e ' + unidade[unid]
              else
                saux := unidade[unid];
          end;
        end;
      end;
      if ((vlrP = '1') or (vlrP = '001')) then begin
        if (i = 0) then
          umReal := true
        else
          saux := saux + ' ' + qualificaS[i];
      end
      else if (i <> 0) then
        saux := saux + ' ' + qualificaP[i];
      if (length(s) <> 0) then
        s := saux + ', ' + s
      else
        s := saux;
      end;
      if (((i = 0) or (i = 1)) and (length(s) <> 0)) then
        tem := true; // tem centena ou mil no valor
      i := i + 1; // próximo qualificador: 1- mil, 2- milhão, 3- bilhão, ...
    end;
    if (length(s) <> 0) then begin
      if (umReal) then
        s := s + ' real'
      else if (tem) then
        s := s + ' reais'
      else
        s := s + ' de reais';
    end; // definindo o extenso dos centavos do valor
    if (centavos <> '0') then begin
      if (length(s) <> 0) then
        s := s + ' e ';
      if (centavos = '1') then
        s := s + 'um centavo'
      else begin
        n := strtoint(centavos);
        if (n <= 19) then
          s := s + unidade[n]
        else begin // para n = 37, tem-se:
          unid := n mod 10; // unid = 37 % 10 = 7 (unidade sete)
          dez := n div 10; // dez = 37 / 10 = 3 (dezena trinta)
          s := s + dezena[dez];
          if (unid <> 0) then
            s := s + ' e ' + unidade[unid];
        end; s := s + ' centavos';
      end;
    end;
    valorPorExtenso := s;
  end;
end.
