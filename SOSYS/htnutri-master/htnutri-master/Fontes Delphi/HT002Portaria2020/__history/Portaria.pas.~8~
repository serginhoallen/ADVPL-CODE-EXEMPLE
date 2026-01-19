unit Portaria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, System.UITypes,
  Vcl.Graphics,  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Grids,jpeg,
  Vcl.DBGrids, Vcl.ComCtrls, Data.DB, Data.Win.ADODB, Vcl.DBCtrls, frxClass,IniFiles, Printers,
  frxDBSet, Vcl.ImgList, Datasnap.DBClient, MidasLib;

type
  TForm1 = class(TForm)
    PageControl1: TPageControl;
    tbsEntrada: TTabSheet;
    tbsFila: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    dbgPatio: TDBGrid;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtNome: TEdit;
    edtCpf: TEdit;
    edtPlaca2: TEdit;
    edtPlaca1: TEdit;
    edtPlaca3: TEdit;
    GroupBox3: TGroupBox;
    btnTicket: TButton;
    btnSaida: TButton;
    edtEmp: TEdit;
    edtDest: TEdit;
    cbEmp: TComboBox;
    cbMov: TComboBox;
    Label7: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    lblEmpresa: TLabel;
    edtProd: TEdit;
    Label4: TLabel;
    GroupBox4: TGroupBox;
    Panel1: TPanel;
    TabSheet5: TTabSheet;
    btnTroca: TButton;
    sGrid: TStringGrid;
    Label14: TLabel;
    Shape3: TShape;
    Shape2: TShape;
    Label13: TLabel;
    Label12: TLabel;
    Shape1: TShape;
    Label9: TLabel;
    BancoHTTEC: TADOConnection;
    qMOV: TADOQuery;
    dtsMOV: TDataSource;
    qAux: TADOQuery;
    Label6: TLabel;
    Label10: TLabel;
    btnSobeCarga: TButton;
    btnDesCarga: TButton;
    btnDesDesc: TButton;
    btnSobeDesc: TButton;
    lblTCarg: TLabel;
    lblTDesc: TLabel;
    qCarga: TADOQuery;
    dtsCarga: TDataSource;
    dtsDesc: TDataSource;
    dbgCarga: TDBGrid;
    dbgDesc: TDBGrid;
    qDesc: TADOQuery;
    qDescCODIGO: TAutoIncField;
    qDescPLACA1: TStringField;
    qDescNOME: TStringField;
    qDescDATAENT: TDateTimeField;
    qDescPORTENT: TStringField;
    qDescEMPRESA: TStringField;
    qDescPRODUTO: TStringField;
    qDescEMPOPE: TStringField;
    qCargaCODIGO: TAutoIncField;
    qCargaPLACA1: TStringField;
    qCargaPLACA2: TStringField;
    qCargaPLACA3: TStringField;
    qCargaNOME: TStringField;
    qCargaDATAENT: TDateTimeField;
    qCargaPORTENT: TStringField;
    qCargaEMPRESA: TStringField;
    qCargaPRODUTO: TStringField;
    qCargaEMPOPE: TStringField;
    qCargaORDEM: TIntegerField;
    qDescORDEM: TIntegerField;
    GroupBox5: TGroupBox;
    edtSetorTerc: TLabeledEdit;
    edtNomeTerc: TLabeledEdit;
    edtCpfTerc: TLabeledEdit;
    edtEmpTerc: TLabeledEdit;
    edtCodTerc: TLabeledEdit;
    edtBarrasTerc: TLabeledEdit;
    edtDataTerc: TLabeledEdit;
    edtUltEnt: TLabeledEdit;
    Panel2: TPanel;
    btnFoto: TButton;
    btnIncluirTerc: TButton;
    btnAlterarTerc: TButton;
    GroupBox6: TGroupBox;
    dbgTerc: TDBGrid;
    edtBuscaNome: TLabeledEdit;
    edtBuscaCPF: TLabeledEdit;
    btnBuscaTerc: TButton;
    fotoTerc: TImage;
    qTerc: TADOQuery;
    dtsTerc: TDataSource;
    Foto: TImage;
    btnFicou: TButton;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    gbCadastros: TGroupBox;
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    GroupBox10: TGroupBox;
    btnAdm: TButton;
    btnAdmSair: TButton;
    DBGrid4: TDBGrid;
    GroupBox11: TGroupBox;
    GroupBox12: TGroupBox;
    dtmBuscaIni: TDateTimePicker;
    dtmBuscaFim: TDateTimePicker;
    edtPlacaBusca: TLabeledEdit;
    edtNomeBusca: TLabeledEdit;
    rdgTipo: TRadioGroup;
    Label20: TLabel;
    Label21: TLabel;
    btnBusca: TButton;
    btnRelatorio: TButton;
    btnCancSaida: TButton;
    dtsBusca: TDataSource;
    qBusca: TADOQuery;
    qCad: TADOQuery;
    dtsCad: TDataSource;
    cbCad: TComboBox;
    Label22: TLabel;
    Shape5: TShape;
    Label15: TLabel;
    lblPort: TLabel;
    BancoProducao: TADOConnection;
    qBalanca: TADOQuery;
    Label23: TLabel;
    Label24: TLabel;
    btnReimp: TButton;
    frxReport: TfrxReport;
    frxDtsBusca: TfrxDBDataset;
    rdgMov: TRadioGroup;
    btnLimpa: TButton;
    btnLibCarga: TButton;
    qCargaLIBERA: TIntegerField;
    qDescLIBERA: TIntegerField;
    edtHorade: TLabeledEdit;
    edtHoraate: TLabeledEdit;
    edtPeso: TEdit;
    Label11: TLabel;
    Label16: TLabel;
    lblFarelo: TLabel;
    qDescPESO: TIntegerField;
    cbRMov: TComboBox;
    Label27: TLabel;
    Panel3: TPanel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Timer1: TTimer;
    qryAlerta: TADOQuery;
    Label31: TLabel;
    Button1: TButton;
    TabSheet1: TTabSheet;
    Memo2: TMemo;
    Label32: TLabel;
    lblSoja: TLabel;
    qDescPLACA2: TStringField;
    qDescPLACA3: TStringField;
    Panel4: TPanel;
    btnAmostra: TButton;
    Panel5: TPanel;
    btnLibDesc: TButton;
    btnImpressora: TButton;
    PrinterSetupDialog1: TPrinterSetupDialog;
    chkTicket: TCheckBox;
    rdgTipoImp: TRadioGroup;
    Memo1: TMemo;
    Edit1: TEdit;
    btnRlFila: TButton;
    frxDtsFila: TfrxDBDataset;
    frxFila: TfrxReport;
    Label25: TLabel;
    Label26: TLabel;
    edtDataNF: TEdit;
    frxRastro: TfrxReport;
    rdgRel: TRadioGroup;
    qDescDESTINO: TStringField;
    cdsRastro: TClientDataSet;
    cdsRastroTICKET: TIntegerField;
    cdsRastroPLACA1: TStringField;
    cdsRastroFORNECE: TStringField;
    cdsRastroDATANOT: TDateTimeField;
    cdsRastroDATAENT: TDateTimeField;
    cdsRastroHORAS: TIntegerField;
    cdsRastroMINUTOS: TIntegerField;
    qDescTEMPO: TIntegerField;
    procedure sGridKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure cbMovChange(Sender: TObject);
    procedure edtPlaca1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnTicketClick(Sender: TObject);
    procedure edtPlaca1Exit(Sender: TObject);
    procedure LimpaCampos(tela:string);
    procedure LimpaOcup();
    procedure BloqueiaCampos(tipoBloq:string);
    function BuscaCodigo(tipoCod:string):Integer;
    function BuscaOrdem(tipoMov:string):Integer;
    procedure SobeFila(tipoMov:string);
    procedure DesceFila(tipoMov:string);
    procedure AtualizaFila(tipoMov:string);
    procedure Terceiro(ID:string);
    procedure ImprimeTicket(codigo:string);
    function ValidaCampos(tela:string):integer;
    procedure btnSobeCargaClick(Sender: TObject);
    procedure btnSaidaClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure PageControl1Change(Sender: TObject);
    procedure btnDesCargaClick(Sender: TObject);
    procedure btnSobeDescClick(Sender: TObject);
    procedure btnDesDescClick(Sender: TObject);
    procedure btnFotoClick(Sender: TObject);
    procedure btnIncluirTercClick(Sender: TObject);
    procedure dbgTercCellClick(Column: TColumn);
    procedure btnBuscaTercClick(Sender: TObject);
    procedure btnAlterarTercClick(Sender: TObject);
    procedure edtCpfTercExit(Sender: TObject);
    procedure btnFicouClick(Sender: TObject);
    procedure tbsEntradaShow(Sender: TObject);
    procedure btnTrocaClick(Sender: TObject);
    procedure btnCancSaidaClick(Sender: TObject);
    procedure cbCadChange(Sender: TObject);
    procedure btnBuscaClick(Sender: TObject);
    procedure btnAdmClick(Sender: TObject);
    procedure btnAdmSairClick(Sender: TObject);
    procedure btnReimpClick(Sender: TObject);
    procedure btnRelatorioClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbgPatioCellClick(Column: TColumn);
    procedure sGridKeyPress(Sender: TObject; var Key: Char);
    procedure rdgMovClick(Sender: TObject);
    procedure btnLimpaClick(Sender: TObject);
    procedure dbgCargaDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure btnLibCargaClick(Sender: TObject);
    procedure btnLibDescClick(Sender: TObject);
    procedure dbgDescDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure edtBuscaNomeKeyPress(Sender: TObject; var Key: Char);
    procedure edtBuscaCPFKeyPress(Sender: TObject; var Key: Char);
    procedure qDescAfterOpen(DataSet: TDataSet);
    procedure DBGrid4DblClick(Sender: TObject);
    procedure TabSheet5Show(Sender: TObject);
    procedure edtPlaca1Enter(Sender: TObject);
    procedure dbgPatioEnter(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure dbgTercTitleClick(Column: TColumn);
    procedure qMOVAfterScroll(DataSet: TDataSet);
    procedure dbgPatioTitleClick(Column: TColumn);
    procedure Button1Click(Sender: TObject);
    procedure btnAmostraClick(Sender: TObject);
    procedure gravaini;
    procedure FormResize(Sender: TObject);
    procedure tbsFilaResize(Sender: TObject);
    procedure btnImpressoraClick(Sender: TObject);
    procedure btnRlFilaClick(Sender: TObject);
    procedure edtDataNFExit(Sender: TObject);
    function datanf(ps: string): string;
    procedure rdgRelClick(Sender: TObject);
    function horas(minutos: integer):integer;
    function minutos(minutos: integer):integer;
    procedure idusuario;
  private
    { Private declarations }
  public

  end;

var
  Form1: TForm1;
  fecha,mFoto: integer;
  mTemp,cTemp,dTemp:string;
  timerligado: boolean;
  horalimite: TTime;
  filtroterceiros, nomeimp: string;

implementation

{$R *.dfm}

uses webcam,Saida, Ticket, uSenha;

procedure TForm1.btnDesDescClick(Sender: TObject);
begin
  DesceFila('MPR');
end;

procedure TForm1.btnFotoClick(Sender: TObject);
begin
  fototerc.Picture:=NIL;
  form2.ShowModal;
end;

procedure TForm1.btnIncluirTercClick(Sender: TObject);
var codigo:string;
  img: TJPEGImage;
  imgS: TMemoryStream;
  bmp: tBitmap;
begin
  //CADASTRO DE TERCEIROS
  if ValidaCampos('Terceiros') > 0 then begin
    ShowMessage('Favor preencher todos os campos obrigatórios');
    exit;
  end;

  codigo:=intToStr(BuscaCodigo('TERCEIRO')+1);
  codigo:=StringOfChar('0', 7-Length(codigo))+codigo;

  qaux.SQL.Clear;

  qaux.SQL.Add('INSERT INTO PRT_TERC(CODIGO,CPF,NOME,EMPRESA,DTCADAS,SETORDEST,IDBARRA,FOTO)');
  qaux.SQL.Add('VALUES (');
  qaux.SQL.Add(QuotedStr(codigo)+',');
  qaux.SQL.Add(QuotedStr(edtCpfTerc.text)+',');
  qaux.SQL.Add(QuotedStr(edtNomeTerc.text)+',');
  qaux.SQL.Add(QuotedStr(edtEmpTerc.text)+',');
  qaux.SQL.Add(QuotedStr(formatDateTime('dd/mm/yyyy hh:mm:ss',now))+',');
  qaux.SQL.Add(QuotedStr(edtSetorTerc.text)+',');
  qaux.SQL.Add(QuotedStr(edtBarrasTerc.text)+',');
  qaux.SQL.Add(':FOTO');
  qaux.SQL.Add(')');

  bmp:=TBitmap.Create;
  if mFoto=1 then begin
    bmp.LoadFromFile('c:\httec\foto.bmp');
    img:=TJPEGImage.Create;
    img.Assign(bmp);
    img.Compress;
    imgs:= TMemoryStream.Create;
    img.SaveToStream(imgs);
    imgs.Position := 0;
    qaux.Parameters.ParamByName('FOTO').LoadFromStream(imgs,ftblob);
    img.Free;
    imgs.Free;
    end
  else with qaux.Parameters.ParamByName('FOTO') do begin
    DataType:= ftBlob;
    null;
  end;

  qaux.ExecSQL;

  qTerc.Close;
  qTerc.Open;
  qTerc.Last;

  LimpaCampos('TERCEIROS');
  Showmessage('Cadastro incluído com sucesso!');
  mFoto:=0;
end;


procedure TForm1.btnLibCargaClick(Sender: TObject);
begin
  //LIBERA VEICULO PARA CARREGAMENTO
  qAux.SQL.Clear;
  if qCarga.FieldByName('LIBERA').IsNull then begin
    qAux.SQL.Add('UPDATE PRT_MOV SET');
    qAux.SQL.Add(' LIBERA=1');
    qAux.SQL.Add(' WHERE CODIGO='+quotedstr(qCarga.FieldByName('CODIGO').Text));
  end
  else begin
    qAux.SQL.Add('UPDATE PRT_MOV SET');
    qAux.SQL.Add(' LIBERA=NULL');
    qAux.SQL.Add(' WHERE CODIGO='+quotedstr(qCarga.FieldByName('CODIGO').Text));
  end;
  qAux.ExecSQL;
  qCarga.Close;
  qCarga.Open;
end;

procedure TForm1.btnLibDescClick(Sender: TObject);
begin
  //LIBERA VEICULO PARA DESCARGA
  qAux.SQL.Clear;
  if qDesc.FieldByName('LIBERA').IsNull then begin
    showmessage('Tire Amostra Primeiro !')
    end
  else if qDesc.FieldByName('LIBERA').AsInteger=1 then begin
    // ja foi tirada amostra, libera
    qAux.SQL.Add('UPDATE PRT_MOV SET');
    qAux.SQL.Add(' LIBERA=2');
    qAux.SQL.Add(' WHERE CODIGO='+quotedstr(qDesc.FieldByName('CODIGO').Text));
    qAux.ExecSQL;
    end
  else if qDesc.FieldByName('LIBERA').AsInteger=2 then Begin
    // ja tinha sido liberado, volta para amostra
    qAux.SQL.Add('UPDATE PRT_MOV SET');
    qAux.SQL.Add(' LIBERA=1');
    qAux.SQL.Add(' WHERE CODIGO='+quotedstr(qDesc.FieldByName('CODIGO').Text));
    qAux.ExecSQL;
  end;
   qDesc.Close;
   qDesc.Open;
end;

procedure TForm1.btnLimpaClick(Sender: TObject);
begin
  LimpaCampos('TERCEIROS');
end;

procedure TForm1.btnSaidaClick(Sender: TObject);
begin
  //EFETUA SAIDA DO VEICULO
  if edtplaca1.Text='' then begin
    Showmessage('Entre com a placa do veiculo!');
    exit;
  end;
  //Valida pessagem na balança
  qBalanca.SQL.Clear;
  qBalanca.SQL.Add('SELECT * FROM ZBB010 WHERE ZBB_PLACAV='+quotedstr(edtPlaca1.Text));
  qBalanca.SQL.Add(' AND ZBB_PESOSA=0 AND ZBB_CANCEL<>9');
  qBalanca.Close;
  qBalanca.Open;

  if not qBalanca.Eof then begin
    Showmessage('Saida CANCELADA!, Veiculo com pessagem incompleta, Ticket Balança: '+qBalanca.FieldByName('ZBB_TCK').Text);
    exit;
    end
  else begin
    if cbMov.Text='NVE' then begin //trata NVE
      saida.Form4.ShowModal;
      end
    else begin
      qaux.SQL.Clear;
      qaux.SQL.Add('UPDATE PRT_MOV SET');
      qaux.SQL.Add(' DATASAI='+QuotedStr(formatDateTime('dd/mm/yyyy hh:mm:ss',now)));
      qaux.SQL.Add(', ORDEM=NULL');
      qaux.SQL.Add(', PORTSAI='+QuotedStr(lblPort.Caption));
      qaux.SQL.Add(' WHERE PLACA1='+QuotedStr(edtPlaca1.text));
      qaux.SQL.Add(' AND DATASAI IS NULL');
      qaux.ExecSQL;
    end;

    qAux.SQL.Clear;
    qaux.SQL.Add('UPDATE PRT_MOV SET');
    qaux.SQL.Add(' DATASAI='+QuotedStr(formatDateTime('dd/mm/yyyy hh:mm:ss',now)));
    qaux.SQL.Add(', PORTSAI='+QuotedStr(lblPort.Caption));
    qaux.SQL.Add(' WHERE CARONA='+QuotedStr(edtPlaca1.text));
    qaux.SQL.Add(' AND DATASAI IS NULL');
    qaux.ExecSQL;

    qMov.Close;
    qMov.Open;

    AtualizaFila(cbMov.Text);
    LimpaCampos('ENTRADA');
    Showmessage('Saída Completa!');
  end;
end;

procedure TForm1.btnTicketClick(Sender: TObject);
var i,codigo,ordem,codMov:integer;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT * FROM PRT_MOV WHERE PLACA1='+quotedstr(edtPlaca1.Text));
  qAux.SQL.Add(' AND DATASAI IS NULL');
  qAux.Open;

  if not qAux.Eof then begin
     if MessageBox(handle, 'Reimprimir Ticket?','Placa já está no pátio!', MB_ICONQUESTION+ MB_YESNO) = ID_YES then begin
          ImprimeTicket(qAux.FieldByName('CODIGO').Text);
     end;
     //else ShowMessage('Não');
    end
  else begin
    if edtplaca1.Text='' then begin
      Showmessage('Digite a Placa ou Código!');
      edtPlaca1.SetFocus;
      exit;
    end;
    if edtNome.Text='' then begin
      Showmessage('Digite o Nome!');
      edtNome.SetFocus;
      exit;
    end;
    if cbMov.Text='' then begin
      Showmessage('Selecione o tipo de Movimento!');
      cbMov.SetFocus;
      exit;
    end;
    if ((copy(edtProd.text,1,6)='FARELO') and
        ((datanf(edtDataNf.Text)='') OR (edtDest.Text=''))) then begin
      Showmessage('Informe a data de Saida da NF e ORIGEM!');
      edtDataNF.SetFocus;
      exit;
    end;
    if (edtcpf.Text='00000000000') then begin
      showmessage ('!!!MOTORISTA PROIBIDO DE ENTRAR NA EMPRESA!!!');
      edtplaca1.Text:='';
      edtplaca2.Text:='';
      edtplaca3.Text:='';
      edtnome.Text:='';
      edtcpf.Text:='';
      edtemp.Text:='';
      edtprod.Text:='';
      edtpeso.Text:='';
      edtdest.Text:='';
    end
    else begin
        //Grava Veiculo/Pessoa
    ordem:=(BuscaOrdem(cbMov.text)+1);
    qaux.Close;
    qaux.SQL.Clear;
    qaux.SQL.Add('INSERT INTO PRT_MOV(PLACA1,PLACA2,PLACA3,DATAENT,NOME,CPF_RG,EMPRESA,TMOV,EMPOPE,PRODUTO,PESO,DESTINO,PORTENT,ORDEM');
    if copy(edtProd.text,1,6)='FARELO' then
      qaux.SQL.Add(', DATANOTA) ')
    else
      qaux.SQL.Add(') ');
    qaux.SQL.Add('VALUES (');
    qaux.SQL.Add(QuotedStr(edtPlaca1.text)+',');
    qaux.SQL.Add(QuotedStr(edtPlaca2.text)+',');
    qaux.SQL.Add(QuotedStr(edtPlaca3.text)+',');
    qaux.SQL.Add(QuotedStr(formatDateTime('dd/mm/yyyy hh:mm:ss',NOW))+',');
    qaux.SQL.Add(QuotedStr(edtNome.text)+',');
    qaux.SQL.Add(QuotedStr(edtCpf.text)+',');
    qaux.SQL.Add(QuotedStr(cbEmp.text)+',');
    qaux.SQL.Add(QuotedStr(cbMov.text)+',');
    qaux.SQL.Add(QuotedStr(edtEmp.text)+',');
    qaux.SQL.Add(QuotedStr(edtProd.text)+',');
    qaux.SQL.Add(QuotedStr(edtPeso.text)+',');
    qaux.SQL.Add(QuotedStr(edtDest.text)+',');
    qaux.SQL.Add(QuotedStr(lblPort.Caption)+',');
    qaux.SQL.Add(QuotedStr(intToStr(ordem)));
    if (copy(edtProd.text,1,6)='FARELO') then
      qaux.SQL.Add(','+QuotedStr(datanf(edtDataNf.Text))+')')
    else
      qaux.SQL.Add(')');


    qaux.ExecSQL;

    codMov:=BuscaCodigo('MOV');
    //Grava Ocupantes
    for i := 0 to 4 do begin
      if sGrid.Cells[0,i]<>'' then begin
        codigo:=BuscaCodigo('MOV'); //busca o ultimo codigo
        qaux.Close;
        qaux.SQL.Clear;
        qaux.SQL.Add('INSERT INTO PRT_MOV(PLACA1,DATAENT,NOME,EMPRESA,TMOV,EMPOPE,PRODUTO,DESTINO,PORTENT,CARONA)');
        qaux.SQL.Add('VALUES (');
        qaux.SQL.Add(QuotedStr('Z'+(intToStr(codigo+1)))+','); //cria o codigo do ocupante
        qaux.SQL.Add(QuotedStr(formatDateTime('dd/mm/yyyy hh:mm:ss',now))+',');
        qaux.SQL.Add(QuotedStr(sGrid.Cells[0,i])+',');
        qaux.SQL.Add(QuotedStr(cbEmp.text)+',');
        qaux.SQL.Add(QuotedStr(cbMov.text)+',');
        qaux.SQL.Add(QuotedStr(edtEmp.text)+',');
        qaux.SQL.Add(QuotedStr(edtProd.text)+',');
        qaux.SQL.Add(QuotedStr(edtDest.text)+',');
        qaux.SQL.Add(QuotedStr(lblPort.Caption)+',');
        qaux.SQL.Add(QuotedStr(edtPlaca1.text)+')');
        qaux.ExecSQL;
      end;
    end;

     //grava ultima entrada se for terceiro
    if copy(edtPlaca1.Text,1,1)='0' then begin
      qaux.Close;
      qaux.SQL.Clear;
      qaux.SQL.Add('UPDATE PRT_TERC SET');
      qaux.SQL.Add(' ULTENT='+QuotedStr(formatDateTime('dd/mm/yyyy hh:mm:ss',now)));
      qaux.SQL.Add(' WHERE CODIGO='+QuotedStr(edtPlaca1.Text));
      qaux.ExecSQL;
    end;

    qMov.Close;
    qMov.Open;
    //qMov.Last;

    if (cbMov.Text='FUN') or (cbMov.Text='NVE') or
       (cbMov.Text='CAS') or (cbMov.Text='MOR') or
       (cbMov.Text='TER') then
       // nao imprime ticket
    else
      ImprimeTicket(inttoSTR(codMov));
  end;
  foto.Picture:=nil;
  LimpaCampos('ENTRADA');
end;

end;
procedure TForm1.btnSobeCargaClick(Sender: TObject);
begin
  SobeFila('CAR');
end;

procedure TForm1.btnSobeDescClick(Sender: TObject);
begin
  SobeFila('MPR');  //AQUI
end;

procedure TForm1.cbCadChange(Sender: TObject);
begin
  if cbCad.Text='EMPRESAS' then begin
    qCad.SQL.Clear;
    qCad.SQL.Add('SELECT * FROM PRT_EMP');
  end;
  if cbCad.Text='OPERAÇÕES' then begin
    qCad.SQL.Clear;
    qCad.SQL.Add('SELECT * FROM PRT_TMOV');
  end;

  qCad.Close;
  qCad.Open;
end;

procedure TForm1.cbMovChange(Sender: TObject);
begin
  lblEmpresa.Caption:='Destino/Origem';
  if (cbMov.Text='ENT') or (cbMov.Text='VIS') or (cbMov.Text='MPR')
    then lblEmpresa.Caption:='Empresa Origem'
  else if (cbMov.Text='CAR') or (cbMov.Text='FUN') or (cbMov.Text='NVE') then
    lblEmpresa.Caption:='Empresa Destino';

  if (cbMov.Text='NVE') then begin
    edtEmp.Text :='';
    edtNome.Text:='';
  end;
end;

procedure TForm1.edtBuscaCPFKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
    btnBuscaTerc.Click;
end;

procedure TForm1.edtBuscaNomeKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then
    btnBuscaTerc.Click;
end;

procedure TForm1.edtCpfTercExit(Sender: TObject);
begin
  //VALIDA CPF DO TERCEIRO
  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT * FROM PRT_TERC WHERE CPF='+QuotedStr(edtCpfTerc.Text));
  qAux.Open;

  if not qAux.Eof then begin
    showmessage('Esse CPF já esta cadastrado para: '+qAux.FieldByName('NOME').Text);
    edtNomeTerc.SetFocus;
  end;
end;

procedure TForm1.edtDataNFExit(Sender: TObject);
begin
  if copy(edtProd.Text,1,6)='FARELO' then begin
    if edtDataNF.Text='' then begin
      showmessage('Informe Origem, Data e Hora da nota nas entradas de Farelo !');
      edtDest.SetFocus;
    end;
  end;
end;

procedure TForm1.edtPlaca1Enter(Sender: TObject);
begin
  timerligado:=false;
  if (time>horalimite) then begin
    qryAlerta.Close;
    qryAlerta.Open;
    timerligado:=(qryAlerta.RecordCount>0);
  end;
  if (timerligado<>timer1.Enabled) then timer1.Enabled:=timerligado;
  panel3.Visible := timerligado;
end;

procedure TForm1.edtPlaca1Exit(Sender: TObject);
var i: integer;
begin
  //VALIDA PLACA OU CODIGO DO TERCEIRO
  limpaOcup();
  Foto.Picture:=nil;
  //Terceiro
  if copy(edtPlaca1.Text,1,1)='0' then begin
    if (length(edtPlaca1.Text)=10) or (length(edtPlaca1.Text)=7)  then begin
      Terceiro(edtPlaca1.Text);
    end
    else begin
      showmessage('DIGITE A PLACA OU O CÓDIGO DE BARRAS.');
      edtplaca1.Text:='';
      edtPlaca1.SetFocus;
      exit;
    end;
  end
  else begin
    if edtPlaca1.Text='DLL3469' then begin
      showmessage ('!!PLACA PROIBIDA DE ENTRAR NA EMPRESA!!');
      edtplaca1.Text:='';
      edtPlaca1.SetFocus;
      exit;
    end;
  end;

  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT TOP 1 * FROM PRT_MOV WHERE PLACA1='+QuotedStr(edtPlaca1.text));
  qAux.SQL.Add(' ORDER BY CODIGO DESC');
  qAux.Open;
  //Novo cadastro
  if qAux.IsEmpty then begin
    edtplaca1.Color:=clRed;
    edtPlaca1.Font.Color:=clWindow;
    BloqueiaCampos('LIBERA');

  end  //Busca dados da entrada
  else if qAux.FieldByName('DATASAI').Text='' then begin
    edtPlaca1.Color:=clLime;
    edtPlaca1.Font.Color:=clBlack;
    edtNome.Text  :=TRIM(qAux.FieldByName('NOME').Text);
    edtCpf.Text   :=TRIM(qAux.FieldByName('CPF_RG').Text);
    edtEmp.Text   :=TRIM(qAux.FieldByName('EMPOPE').Text);
    edtProd.Text  :=TRIM(qAux.FieldByName('PRODUTO').Text);
    edtDest.Text  :=TRIM(qAux.FieldByName('DESTINO').Text);
    cbMov.Text    :=qAux.FieldByName('TMOV').Text;
    cbEmp.Text    :=qAux.FieldByName('EMPRESA').Text;
    edtPeso.Text  :=inttostr(qAux.FieldByName('PESO').AsInteger);
    sGrid.Options :=sGrid.Options+[goRowSelect];
    mTemp         :=TRIM(edtNome.Text);
    dTemp         :=edtDest.Text;
    cTemp         :=TRIM(qAux.FieldByName('CODIGO').Text);

    //carrega o grid dos ocupantes
    sGrid.RowCount:=1;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT TOP 5 * FROM PRT_MOV WHERE CARONA='+QuotedStr(edtPlaca1.text));
    qAux.SQL.Add(' AND DATASAI IS NULL');
    qAux.Open;

    i:=0;
    while not qAux.Eof do begin
      sgrid.Cells[0,i]:=qAux.FieldByName('NOME').Text;
      sGrid.RowCount:=sGrid.RowCount+1;
      qaux.Next;
      i:=i+1;
    end;
    BloqueiaCampos('BLOQUEIA');

    end
  else begin //busca dados da ultima visita
    for i := 0 to 4 do
      sGrid.Cells[0,i]:='';

    sGrid.RowCount:=1;
    edtPlaca2.Text:=qAux.FieldByName('PLACA2').Text;
    edtPlaca3.Text:=qAux.FieldByName('PLACA3').Text;
    if qAux.FieldByName('NOMESAIDA').IsNull then begin
       edtNome.Text:=trim(qAux.FieldByName('NOME').Text);
    end
    else
      edtNome.Text:=trim(qAux.FieldByName('NOMESAIDA').Text);

    edtCpf.Text   :=TRIM(qAux.FieldByName('CPF_RG').Text);
    edtEmp.Text   :=TRIM(qAux.FieldByName('EMPOPE').Text);
    cbMov.Text    :=qAux.FieldByName('TMOV').Text;
    cbEmp.Text    :=qAux.FieldByName('EMPRESA').Text;
    edtProd.Text  :=TRIM(qAux.FieldByName('PRODUTO').Text);
    edtDest.Text  :=TRIM(qAux.FieldByName('DESTINO').Text);
    edtPlaca1.Color:=clYellow;
    edtPlaca1.Font.Color:=clBlack;
    BloqueiaCampos('LIBERA');
  end;

  if edtPlaca1.Text='' then  begin
    edtPlaca1.Color:=clWindow;
    edtPlaca1.Font.Color:=clBlack;
    BloqueiaCampos('LIBERA');
  end;
end;

procedure TForm1.edtPlaca1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F4 then begin
    edtplaca1.Text:='Z'+(intToStr(BuscaCodigo('MOV')+1));
    edtNome.SetFocus;
  end;

end;

procedure TForm1.FormCreate(Sender: TObject);
var
  aIni:TIniFile;
begin
  label31.Caption :='18:30:00';
  timerligado     :=false;
  horalimite      :=strtotime(label31.Caption);
  timer1.Enabled  :=timerligado;

  MEMO1.Clear;

  //CARREGA .INI ref porta de impressão
  if not fileexists('C:\htinfo\HTPortaria\htportaria.ini') then
    showmessage('Falta o arquivo de configuração C:\htinfo\HTPortaria\htportaria.ini')
  ELSE BEGIN
    aIni:= TIniFile.Create('C:\htinfo\HTPortaria\htportaria.ini');
    rdgTipoImp.ItemIndex:=strtoint(aini.ReadString('HT','TIPOIMP',''));
    nomeimp             :=aini.ReadString('HT','NOMEIMP','');
    chkTicket.Checked   :=('SIM'=aini.ReadString('HT','TICKET',''));
    memo1.Lines.Add('Tipo Impressora: '+aini.ReadString('HT','TIPOIMP',''));
    memo1.Lines.Add('Impressora : '+aini.ReadString('HT','NOMEIMP',''));
    aIni.Free;
  END;

  //carrega combo tipo movimento
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT * FROM PRT_TMOV');
  qAux.Open;
  cbMov.Items.Clear;
  cbRMov.Items.Clear;
  cbRMov.Items.Add('');
  while not qAux.eof do begin
    cbMov.Items.Add(qAux.FieldByName('CODIGO').Text);
    cbRMov.Items.Add(qAux.FieldByName('CODIGO').Text);
    qAux.Next;
  end;
  //carrega combo empresas
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT * FROM PRT_EMP');
  qAux.Open;
  while not qAux.eof do begin
    cbEmp.Items.Add(qAux.FieldByName('CODIGO').Text);
    qAux.Next;
  end;

  dtmBuscaIni.Date:=date;
  dtmBuscaFim.Date:=date;
end;

procedure TForm1.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F9 then
    btnTicket.Click;

  if Key = VK_F8 then
    btnSaida.Click;

  if Key = VK_ESCAPE then
    limpaCampos('ENTRADA');
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  // AJUSTA TELA DA FILA


end;

procedure TForm1.FormShow(Sender: TObject);
begin
  idusuario;
  pagecontrol1.ActivePageIndex:=0;

  //carrega grid de entradas
  qMov.SQL.Clear;
  qMov.SQL.Add('SELECT * FROM PRT_MOV WHERE DATASAI IS NULL ORDER BY CODIGO DESC');
  qMov.Close;
  qMov.Open;
end;

procedure TForm1.gravaini;
var ArqIni: TIniFile;
begin
  //Grava configuração no arquivo INI
  if (not DirectoryExists('c:\htinfo\htportaria')) then  ForceDirectories('c:\htinfo\htportaria');
  ArqIni := TIniFile.Create('c:\htinfo\htportaria\htportaria.ini');
  try
    if (chkTICKET.checked) then begin
      ArqIni.WriteString('HT','TICKET','SIM');
      end
    else begin
      ArqIni.WriteString('HT','TICKET','NAO');
    end;
    ArqIni.WriteString('HT','TIPOIMP',INTTOSTR(rdgTipoImp.ItemIndex));
    ArqIni.WriteString('HT','NOMEIMP', Printer.Printers[printer.PrinterIndex]);
    ArqIni.WriteInteger('HT','WEBCAM',0);
  finally
    ArqIni.Free;
  end;
end;

function TForm1.horas(minutos: integer): integer;
begin
  result:=trunc(minutos/60);
end;

procedure TForm1.idusuario;
begin
  htusu.modulo:='HT002';
  htusu.wincap:='PORTARIA';
  htusu.ShowModal;
  if htusu.usuniv=0 then
    application.Terminate;

  form1.lblPort.Caption:=htusu.usunom;

  if htusu.usuniv=4 then begin
    form1.rdgTipoImp.Enabled    :=true;
    form1.btnImpressora.Enabled :=True;
    form1.chkTicket.Enabled     :=true;
    form1.btnAdmSair.Enabled    :=true;
    form1.gbCadastros.Enabled   :=true;
    end
  else begin
    form1.rdgTipoImp.Enabled    :=false;
    form1.btnImpressora.Enabled :=false;
    form1.chkTicket.Enabled     :=false;
    form1.btnAdmSair.Enabled    :=false;
    form1.gbCadastros.Enabled   :=false;
  end;
end;

procedure TForm1.sGridKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Ord(Key) = VK_TAB) and (sgrid.Cells[sgrid.Col,sgrid.Row]='') then begin
    form1.cbMov.SetFocus;
  end
  else if (Ord(Key) = VK_TAB) and (sgrid.Cells[sgrid.Col,sgrid.Row]<>'') then begin
    sGrid.RowCount:=sGrid.RowCount+1;
  end;

    if (Ord(Key) = VK_TAB) and (sgrid.Cells[sgrid.Col,4]<>'') then begin
    form1.cbMov.SetFocus;
  end;
end;


procedure TForm1.sGridKeyPress(Sender: TObject; var Key: Char);
begin
  Key := AnsiUpperCase(Key)[1];
end;

procedure TForm1.LimpaCampos(tela:string);
begin
  if tela='ENTRADA' then begin
    edtPlaca1.Text:='';
    edtPlaca2.Text:='';
    edtPlaca3.Text:='';
    edtNome.Text:='';
    edtCpf.Text:='';
    edtEmp.Text:='';
    edtPeso.Text:='';
    edtProd.Text:='';
    edtDest.Text:='';
    cbEmp.Text:='';
    cbMov.Text:='';
    edtPlaca1.Color:=clWindow;
    edtPlaca1.Font.Color:=clBlack;
    EDTdATAnf.Text:='';
    LimpaOcup();

    sGrid.SetFocus;
    edtPlaca1.SetFocus;
  end;

  if tela='TERCEIROS' then begin
    edtCodTerc.Text:='';
    edtNomeTerc.Text:='';
    edtCpfTerc.Text:='';
    edtEmpTerc.Text:='';
    edtSetorTerc.Text:='';
    edtBarrasTerc.Text:='';
    edtDataTerc.Text:='';
    edtUltEnt.Text:='';
    fototerc.Picture:=nil;
  end;
end;

procedure TForm1.PageControl1Change(Sender: TObject);
begin
  //atualiza grids ao mudar de page
  if pagecontrol1.ActivePageIndex=1 then begin
    qCarga.SQL.Clear;
    qCarga.SQL.Add('SELECT * FROM PRT_MOV WHERE TMOV='+QuotedStr('CAR')+' AND DATASAI IS NULL AND ORDEM IS NOT NULL AND CARONA IS NULL ORDER BY ORDEM');
    qCarga.Open;

    qDesc.SQL.Clear;
    qDesc.SQL.Add('SELECT CODIGO, EMPRESA, PLACA1, NOME, DATAENT, PORTENT, PRODUTO, EMPOPE, PESO, ORDEM, LIBERA, PLACA2, PLACA3, DESTINO,');
    qDesc.SQL.Add(' DATEDIFF(MINUTE, DATAENT, GETDATE()) AS TEMPO');
    qDesc.SQL.Add(' FROM PRT_MOV WHERE (TMOV='+QuotedStr('ENT')+' OR TMOV='+quotedstr('MPR'));
    qDesc.SQL.Add(' ) AND DATASAI IS NULL AND ORDEM IS NOT NULL AND CARONA IS NULL ORDER BY ORDEM');
    qDesc.Open;

    lblTCarg.Caption:=intToStr(qCarga.RecordCount);
    lblTDesc.Caption:=intToStr(qDesc.RecordCount);
  end;
  {
  if pagecontrol1.ActivePageIndex=3 then begin
    qTerc.SQL.Clear;
    qTerc.SQL.Add('SELECT * FROM PRT_TERC ORDER BY CODIGO');
    qTerc.Close;
    qTerc.Open;
  end;
   }
end;

procedure TForm1.qDescAfterOpen(DataSet: TDataSet);
begin
 lblfarelo.Caption:='00000';
 lblSoja.Caption  :='00000';
 qDesc.First;
 while not qDesc.Eof do begin
  if qDesc.FieldByName('LIBERA').AsInteger<>2 then begin
    if copy(qDesc.FieldByName('PRODUTO').AsString,1,5)='FAREL' then
      lblfarelo.Caption:=inttostr(strtoint(lblfarelo.Caption)+qDesc.FieldByName('PESO').AsInteger)
    else if copy(qDesc.FieldByName('PRODUTO').AsString,1,5)='SOJA ' then
      lblSoja.Caption:=inttostr(strtoint(lblSoja.Caption)+qDesc.FieldByName('PESO').AsInteger)
  end;
  qDesc.Next;
 end;
end;

procedure TForm1.qMOVAfterScroll(DataSet: TDataSet);
begin
  //CARREGA DADOS DO VEICULO SELECIONADO
  edtplaca1.Text:=qMov.FieldByName('PLACA1').Text;
  edtplaca1.SetFocus;
  //form1.btnSaida.SetFocus;
  dbgPatio.SetFocus;
end;

procedure TForm1.rdgMovClick(Sender: TObject);
begin
  //atualiza grid de entrada conforme item selecionado
  if rdgMov.ItemIndex=0 then begin
    // TODOS
    qMov.SQL.Clear;
    qMov.SQL.Add('SELECT * FROM PRT_MOV WHERE DATASAI IS NULL');
  end;
  if rdgMov.ItemIndex=1 then begin
    // SOMENTE VEICULOS
    qMov.SQL.Clear;
    qMov.SQL.Add('SELECT * FROM PRT_MOV WHERE DATASAI IS NULL');
    qMov.SQL.Add(' AND PLACA1 NOT LIKE '+quotedstr('Z'+'%'));
    qMov.SQL.Add(' AND PLACA1 NOT LIKE '+quotedstr('0'+'%'));
  end;
  if rdgMov.ItemIndex=2 then begin
    // TERCEIROS
    qMov.SQL.Clear;
    qMov.SQL.Add('SELECT * FROM PRT_MOV WHERE DATASAI IS NULL');
    qMov.SQL.Add(' AND (((PLACA1 LIKE '+quotedstr('0%')+' OR PLACA1 LIKE '+quotedstr('Z%')+') AND TMOV<>'+quotedstr('MOR')+')');
    qMov.SQL.Add(' OR TMOV IN ('+quotedstr('VIS')+','+quotedstr('TER')+','+quotedstr('CAS')+'))');
  end;
  if rdgMov.ItemIndex=3 then begin
    // PEDESTRES E TERCEIROS
    qMov.SQL.Clear;
    qMov.SQL.Add('SELECT * FROM PRT_MOV WHERE DATASAI IS NULL');
    qMov.SQL.Add(' AND ((PLACA1 LIKE '+quotedstr('0%')+' OR PLACA1 LIKE '+quotedstr('Z%')+') AND TMOV<>'+quotedstr('MOR')+')');
  end;
  qMov.SQL.Add(' ORDER BY CODIGO DESC');
  qMov.Close;
  qMov.Open;
end;

procedure TForm1.rdgRelClick(Sender: TObject);
begin
  btnBuscaClick(Self);
end;

function TForm1.BuscaCodigo(tipoCod:string):Integer;
begin
  //busca de códigos
  qAux.Close;
  qAux.SQL.Clear;
  if tipoCod='MOV' then
    qAux.SQL.Add('SELECT MAX(CODIGO) AS CODIGO FROM PRT_MOV');
  if tipoCod='TERCEIRO' then
    qAux.SQL.Add('SELECT MAX(CODIGO) AS CODIGO FROM PRT_TERC');

  qAux.Open;
  result:=strtoint(qAux.FieldByName('CODIGO').Text);
end;

function TForm1.BuscaOrdem(tipoMov:string):Integer;
begin
  //BUSCA ORDEM PARA FILA
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT MAX(ORDEM) AS ORDEM FROM PRT_MOV');
  if tipoMov='CAR' then
    qAux.SQL.Add(' WHERE TMOV='+QuotedStr(tipoMov))
  else
    qAux.SQL.Add(' WHERE TMOV='+QuotedStr('ENT')+' OR TMOV='+QUOTEDSTR('MPR'));
  qAux.Open;
  if not qAux.FieldByName('ORDEM').IsNull then begin
    result:=strtoint(qAux.FieldByName('ORDEM').Text);
    end
  else begin
    result:=0
  end;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  qMov.Close;
  qMov.Open;
end;

procedure TForm1.btnReimpClick(Sender: TObject);
begin
  if TRIM(lblPort.Caption)='MACHADO' then BEGIN
    showmessage('MACHADO !');
    ImprimeTicket(qBusca.FieldByName('CODIGO').Text);
  END ELSE BEGIN
    if qBusca.FieldByName('TMOV').AsString='MPR' then
      showmessage('Não Reimprime MPR !')
    else
      ImprimeTicket(qBusca.FieldByName('CODIGO').Text)
  END;
end;

procedure TForm1.btnRelatorioClick(Sender: TObject);
var tipo:string;
begin
  //GERA RELATÓRIO
  tipo:=rdgTipo.Items[rdgTipo.ItemIndex];
  if rdgRel.ItemIndex=0 then begin
    frxDtsBusca.DataSet:=qBusca;
    frxReport.Variables['tipomov']:=quotedstr(tipo);
    frxReport.Variables['dataini']:=dtmBuscaIni.Date;
    frxReport.Variables['datafim']:=dtmBuscaFim.Date;
    frxReport.ShowReport();
    end
  else begin
    cdsRastro.EmptyDataSet;
    qBusca.last;
    while not qBusca.Bof do begin
      cdsRastro.Insert;
      cdsRastroTICKET.AsInteger   :=qBusca.FieldByName('CODIGO').AsInteger;
      cdsRastroPLACA1.AsString    :=qBusca.FieldByName('PLACA1').AsString;
      cdsRastroFORNECE.Asstring   :=qBusca.FieldByName('EMPOPE').AsString;
      cdsRastroDATANOT.AsDateTime :=qBusca.FieldByName('DATANOTA').AsDatetime;
      cdsRastroDATAENT.AsDateTime :=qBusca.FieldByName('DATAENT').AsDatetime;
      cdsRastroHORAS.AsInteger    :=horas(qBusca.FieldByName('MINUTOS').AsInteger);
      cdsRastroMINUTOS.AsInteger  :=minutos(qBusca.FieldByName('MINUTOS').AsInteger);
      cdsRastro.Post;
      qbusca.Prior
    end;
    qBusca.First;
    cdsRastro.First;
    frxDtsBusca.DataSet:=cdsRastro;
    frxRastro.Variables['tipomov']:=quotedstr(tipo);
    frxRastro.Variables['dataini']:=dtmBuscaIni.Date;
    frxRastro.Variables['datafim']:=dtmBuscaFim.Date;
    frxRastro.ShowReport();
  end;
end;

procedure TForm1.btnRlFilaClick(Sender: TObject);
begin
  frxFila.PrepareReport();
  frxFila.Print;
end;

procedure TForm1.btnAdmClick(Sender: TObject);
begin
  btnTroca.Click;
end;

procedure TForm1.btnAdmSairClick(Sender: TObject);
begin
  GRAVAINI;
  SHOWMESSAGE('CONFIGURAÇÃO GRAVADA !');
  btnTroca.Click;
  qCad.Close;
end;

procedure TForm1.btnTrocaClick(Sender: TObject);
begin
  idusuario;
end;

procedure TForm1.btnFicouClick(Sender: TObject);
begin
  //DESMEMBRA OCUPANTE DO VEICULO
  qAux.SQL.Clear;
  qAux.SQL.Add('UPDATE PRT_MOV SET CARONA='+QuotedStr(' '));
  qAux.SQL.Add(' WHERE CARONA='+QuotedStr(edtPlaca1.Text));
  qAux.SQL.Add(' AND NOME='+QuotedStr(sgrid.Cells[sgrid.Col,sgrid.Row]));
  qAux.SQL.Add(' AND DATASAI IS NULL');
  qAux.ExecSQL;
  qMov.Close;
  qMov.Open;
  sgrid.Rows[sgrid.Row].Clear;
end;

procedure TForm1.btnAlterarTercClick(Sender: TObject);
var  img: TJPEGImage;
  imgS: TMemoryStream;
  bmp: tBitmap;
begin
  //ALTERAR CADASTRO DE TERCEIROS
  if ValidaCampos('Terceiros') > 0 then begin
    ShowMessage('Favor preencher todos os campos obrigatórios');
    exit;
  end;

  qAux.SQL.Clear;
  qaux.SQL.Add('UPDATE PRT_TERC SET');
  qaux.SQL.Add(' CPF='+QuotedStr(edtCPFTerc.Text));
  qaux.SQL.Add(' ,NOME='+QuotedStr(edtNomeTerc.Text));
  qaux.SQL.Add(' ,EMPRESA='+QuotedStr(edtEmpTerc.Text));
  qaux.SQL.Add(' ,SETORDEST='+QuotedStr(edtSetorTerc.Text));
  qaux.SQL.Add(' ,IDBARRA='+QuotedStr(edtBarrasTerc.Text));
  qaux.SQL.Add(' ,FOTO=:FOTO');
  qaux.SQL.Add(' WHERE CODIGO='+QuotedStr(edtCodTerc.text));
  //trata foto para gravar
  bmp:=TBitmap.Create;
  if mFoto=1 then begin
    bmp.LoadFromFile('c:\httec\foto.bmp');
    img:=TJPEGImage.Create;
    img.Assign(bmp);
    img.Compress;
    imgs:= TMemoryStream.Create;
    img.SaveToStream(imgs);
    imgs.Position := 0;
    qaux.Parameters.ParamByName('FOTO').LoadFromStream(imgs,ftblob);
  end
  else begin
      qaux.Parameters.ParamByName('FOTO').Assign(foto.Picture);
  end;

  qaux.ExecSQL;
  qTerc.Close;
  qTerc.Open;
  Showmessage('Dados atualizados !');
  mFoto:=0;
end;

procedure TForm1.btnAmostraClick(Sender: TObject);
begin
  //CARGA EM AMOSTRA
  qAux.SQL.Clear;
  if qDesc.FieldByName('LIBERA').IsNull then begin
    // marca amostra
    qAux.SQL.Add('UPDATE PRT_MOV SET');
    qAux.SQL.Add(' LIBERA=1');
    qAux.SQL.Add(' WHERE CODIGO='+quotedstr(qDesc.FieldByName('CODIGO').Text));
    qAux.ExecSQL;
    end
  else if qDesc.FieldByName('LIBERA').AsInteger=1 then begin
    qAux.SQL.Add('UPDATE PRT_MOV SET');
    qAux.SQL.Add(' LIBERA=NULL');
    qAux.SQL.Add(' WHERE CODIGO='+quotedstr(qDesc.FieldByName('CODIGO').Text));
    qAux.ExecSQL;
    end
  else begin
    showmessage('Veiculo Liberado, cancele liberação primeiro !');
  end;
  qDesc.Close;
  qDesc.Open;
end;

procedure TForm1.btnBuscaClick(Sender: TObject);
var ini,fim:TDateTime;
    datai,dataf:string;
begin
  datai:= datetostr(dtmBuscaini.Date);
  dataf:= datetostr(dtmBuscafim.Date);
  ini:=strtodatetime(datai+' '+edtHorade.Text);
  fim:=strtodatetime(dataf+' '+edtHoraate.Text);

  //BUSCA MOVIMENTOS
  qBusca.Close;
  qBusca.SQL.Clear;
  if rdgRel.ItemIndex=0 then begin
    //entrada
    if rdgTipo.ItemIndex=0 then begin
      qBusca.SQL.Add('SELECT * FROM PRT_MOV WHERE DATAENT BETWEEN '+quotedStr(formatdatetime('yyyymmdd hh:mm:ss',ini)));
      qBusca.SQL.Add(' AND '+quotedStr(formatdatetime('yyyymmdd hh:mm:ss',fim)));
    end;
    //saida
    if rdgTipo.ItemIndex=1 then begin
      qBusca.SQL.Add('SELECT * FROM PRT_MOV WHERE DATASAI BETWEEN '+quotedStr(formatdatetime('yyyymmdd hh:mm:ss',ini)));
      qBusca.SQL.Add(' AND '+quotedStr(formatdatetime('yyyymmdd hh:mm:ss',fim)));
    end;
    //no pátio
    if rdgTipo.ItemIndex=2 then begin
      qBusca.SQL.Add('SELECT * FROM PRT_MOV WHERE DATASAI IS NULL');
    end;
    //terceiros
    if rdgTipo.ItemIndex=3 then begin
      qBusca.SQL.Add('SELECT * FROM PRT_MOV WHERE DATAENT BETWEEN '+quotedStr(formatdatetime('yyyymmdd hh:mm:ss',dtmBuscaINI.Date)));
      qBusca.SQL.Add(' AND '+quotedStr(formatdatetime('yyyymmdd hh:mm:ss',fim)));
      qMov.SQL.Add(' AND (((PLACA1 LIKE '+quotedstr('0%')+' OR PLACA1 LIKE '+quotedstr('Z%')+') AND TMOV<>'+quotedstr('MOR')+')');
      qMov.SQL.Add(' OR TMOV IN ('+quotedstr('VIS')+','+quotedstr('TER')+','+quotedstr('CAS')+'))');
    end;

    if edtPlacaBusca.Text<>'' then
      qBusca.SQL.Add(' AND PLACA1='+quotedstr(edtPlacaBusca.Text));
    if edtNomeBusca.Text<>'' then
      qBusca.SQL.Add(' AND NOME LIKE '+quotedstr('%'+edtNomeBusca.Text+'%'));
    if cbRmov.Text<>'' then
        qBusca.SQL.Add(' AND TMOV='+quotedstr(cbRMov.text));
    end
  else begin
    datai:= datetostr(dtmBuscaini.Date);
    dataf:= datetostr(dtmBuscafim.Date);
    ini:=strtodatetime(datai+' '+edtHorade.Text);
    fim:=strtodatetime(dataf+' '+edtHoraate.Text);
    qBusca.Close;
    qBusca.SQL.Clear;
    qBusca.SQL.Add('SELECT CODIGO, PLACA1, DATAENT, DESTINO, EMPOPE, DATANOTA, ');
    qBusca.SQL.Add('DATEDIFF(MINUTE, DATANOTA, DATAENT) AS MINUTOS');
    qBusca.SQL.Add(' FROM PRT_MOV WHERE DATAENT BETWEEN '+quotedStr(formatdatetime('yyyymmdd hh:mm:ss',ini)));
    qBusca.SQL.Add(' AND '+quotedStr(formatdatetime('yyyymmdd hh:mm:ss',fim)));
    if edtPlacaBusca.Text<>'' then
      qBusca.SQL.Add(' AND PLACA1='+quotedstr(edtPlacaBusca.Text));
    if edtNomeBusca.Text<>'' then
      qBusca.SQL.Add(' AND NOME LIKE '+quotedstr('%'+edtNomeBusca.Text+'%'));
    qBusca.SQL.Add(' AND TMOV='+quotedstr('MPR'));
  end;
  qBusca.SQL.Add(' ORDER BY CODIGO');
  qBusca.Open;
end;

procedure TForm1.btnBuscaTercClick(Sender: TObject);
begin
  //BUSCA TERCEIROS
  qTerc.SQL.Clear;
  qTerc.SQL.Add('SELECT * FROM PRT_TERC WHERE CODIGO IS NOT NULL');
  if edtBuscaNome.Text<>'' then
    qTerc.SQL.Add(' AND NOME LIKE '+Quotedstr('%'+edtBuscaNome.Text+'%'));

  if edtBuscaCpf.text<>'' then
     qTerc.SQL.Add(' AND CPF='+Quotedstr(edtBuscaCpf.Text));

  qTerc.Close;
  qTerc.Open;
end;

procedure TForm1.btnCancSaidaClick(Sender: TObject);
var ordem:integer;
begin
  //CANCELA SAIDA DO VEICULO E COLOCA NO FINAL DA FILA
  ordem:=(BuscaOrdem(qBusca.FieldByName('TMOV').Text)+1);
  qaux.SQL.Clear;
  qaux.SQL.Add('UPDATE PRT_MOV SET');
  qaux.SQL.Add(' DATASAI=NULL');
  qaux.SQL.Add(',ORDEM='+quotedstr(inttostr(ordem)));
  qaux.SQL.Add(' WHERE CODIGO='+QuotedStr(qBusca.FieldByName('CODIGO').Text));
  qaux.SQL.Add(' AND DATASAI IS NOT NULL');
  qaux.ExecSQL;
  qBusca.Close;
  qBusca.Open;

  showmessage('Veiculo voltou para fila!');
end;

procedure TForm1.btnDesCargaClick(Sender: TObject);
begin
  DesceFila('CAR');
end;

procedure TForm1.SobeFila(tipoMov: string);
var vOrdem:integer;
begin
  //SOBE 1 POSIÇÃO O VEICULO SELECIONADO
  if tipoMov='CAR' then begin
      vOrdem:=qCarga.FieldByName('ORDEM').AsInteger;//ORDEM
    end
  else begin
    vOrdem:=qDesc.FieldByName('ORDEM').AsInteger;//ORDEM
  end;

  qAux.SQL.Clear;
  qAux.SQL.Add('UPDATE PRT_MOV SET');
  qAux.SQL.Add(' ORDEM='+QuotedStr('00'));
  qAux.SQL.Add(' WHERE ORDEM='+QuotedStr(inttostr(vOrdem)));
  qAux.SQL.Add(' AND TMOV='+QuotedStr(tipoMov));
  qAux.ExecSQL;

  qAux.SQL.Clear;
  qAux.SQL.Add('UPDATE PRT_MOV SET');
  qAux.SQL.Add(' ORDEM='+QuotedStr(inttostr(vOrdem)));
  qAux.SQL.Add(' WHERE ORDEM='+QuotedStr(inttostr(vOrdem-1)));
  qAux.SQL.Add(' AND TMOV='+QuotedStr(tipoMov));
  qAux.ExecSQL;

  qAux.SQL.Clear;
  qAux.SQL.Add('UPDATE PRT_MOV SET');
  qAux.SQL.Add(' ORDEM='+QuotedStr(inttostr(vOrdem-1)));
  qAux.SQL.Add(' WHERE ORDEM='+QuotedStr('00'));
  qAux.SQL.Add(' AND TMOV='+QuotedStr(tipoMov));
  qAux.ExecSQL;

  if tipoMov='CAR' then begin
    qCarga.Close;
    qCarga.Open;
    end
  else begin
    qDesc.Close;
    qDesc.Open;
  end;

end;

procedure TForm1.TabSheet5Show(Sender: TObject);
begin
  qTerc.Close;
  qTerc.Open;
end;

procedure TForm1.tbsEntradaShow(Sender: TObject);
begin
  sGrid.SetFocus;
  edtPlaca1.SetFocus;
end;

procedure TForm1.tbsFilaResize(Sender: TObject);
begin
  btnLibCarga.Left:=tbsfila.Width-108;
  btnSobeCarga.Left:=tbsfila.Width-108;
  btnDesCarga.Left:=tbsfila.Width-108;
  lblTCarg.Left:=tbsfila.Width-108;
  panel4.Left:=tbsfila.Width-108;
  panel5.Left:=tbsfila.Width-108;
  btnSobeDesc.Left:=tbsfila.Width-108;
  btnDesDesc.Left:=tbsfila.Width-108;
  lblTDesc.Left:=tbsfila.Width-108;
  label32.Left:=tbsfila.Width-108;
  lblSoja.Left:=tbsfila.Width-108;
  label16.Left:=tbsfila.Width-108;
  lblFarelo.Left:=tbsfila.Width-108;
  dbgCarga.Width:=tbsfila.Width-122;
  dbgDesc.Width:=tbsfila.Width-122;
  dbgdesc.Height:=tbsFila.Height-331;
end;

function TForm1.datanf(ps: string): string;
var d,m,a,h,n,x: string;
begin
  result:='';
  if ((ps='') or (length(trim(ps))<10)) then
    result:=''
  else begin
    d:=copy(ps,01,2);
    m:=copy(ps,03,2);
    a:=copy(ps,05,2);
    h:=copy(ps,07,2);
    n:=copy(ps,09,2);
    x:=d+'/'+m+'/20'+a+' '+h+':'+n+':00';
    try
      if StrToDateTime(x)<now then
        result:=d+'/'+m+'/20'+a+' '+h+':'+n+':00'
      else
        showmessage('A data e hora Inválidos !');
    except
      showmessage('Informe Data e Hora no formato ddmmaahhmm');
    end;
  end;
end;

procedure TForm1.dbgCargaDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  holdColor: TColor;
begin
  //Pinta de amarelo a linha do veiculo liberado para CARGA
  holdColor := dbgCARGA.Canvas.Brush.Color;
  if qCarga.FieldByName('LIBERA').Text='1' then
  begin
    dbgCARGA.Canvas.Brush.Color := clYellow;
    dbgCARGA.DefaultDrawColumnCell(Rect, DataCol, Column, State);
    dbgCARGA.Canvas.Brush.Color := holdColor;
  end;

end;

procedure TForm1.dbgDescDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  holdColor: TColor;
begin
  //Pinta linhas liberadas e em amostra na DESCARGA
  holdColor := dbgCARGA.Canvas.Brush.Color;
  if qDesc.FieldByName('LIBERA').Text='1' then  begin
    dbgDesc.Canvas.Brush.Color := clYellow;
    dbgDesc.Canvas.Font.Color  :=clMaroon;
    dbgDesc.DefaultDrawColumnCell(Rect, DataCol, Column, State);
    dbgDesc.Canvas.Brush.Color := holdColor;
    end
  else if qDesc.FieldByName('LIBERA').Text='2' then begin
    dbgDesc.Canvas.Brush.Color := clGreen;
    dbgDesc.DefaultDrawColumnCell(Rect, DataCol, Column, State);
    dbgDesc.Canvas.Brush.Color := holdColor;
  end;
end;

procedure TForm1.dbgPatioCellClick(Column: TColumn);
begin
  //CARREGA DADOS DO VEICULO SELECIONADO
  edtplaca1.Text:=qMov.FieldByName('PLACA1').Text;
  edtplaca1.SetFocus;
  //form1.btnSaida.SetFocus;
   dbgPatio.SetFocus;
end;

procedure TForm1.dbgPatioEnter(Sender: TObject);
begin
  timerligado:=false;
  if (time>horalimite) then begin
    qryAlerta.Close;
    qryAlerta.Open;
    timerligado:=(qryAlerta.RecordCount>0);
  end;
  if (timerligado<>timer1.Enabled) then timer1.Enabled:=timerligado;
  panel3.Visible := timerligado;
end;

procedure TForm1.dbgPatioTitleClick(Column: TColumn);
begin
  qMov.Sort:=Column.FieldName;
end;

procedure TForm1.DBGrid4DblClick(Sender: TObject);
var codigo, ope,placa1,tipo, dataent:string;
begin
  codigo:=qbusca.FieldByName('CODIGO').AsString;

  //GERA IMPRESSÃO DO TICKET EM POP UP
  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT * FROM PRT_MOV WHERE CODIGO='+quotedstr(codigo));
  qAux.Close;
  qAux.Open;

  if qAux.FieldByName('TMOV').Text='CAR' then ope:='CARREGAMENTO';
  if ((qAux.FieldByName('TMOV').Text='ENT') or (qAux.FieldByName('TMOV').Text='MPR'))
    then ope:='DESCARGA';
  if qAux.FieldByName('TMOV').Text='VIS' then ope:='VISITANTE';
  if qAux.FieldByName('TMOV').Text='NVE' then ope:='NOSSO VEIC';

  tipo:=copy(qAux.FieldByName('PLACA1').Text,1,1);

  frmPopUp.Memo1.Clear;
  frmPopUp.Memo1.Lines.Add( '================================================');
  frmPopUp.Memo1.Lines.Add( 'CLW ALIMENTOS LTDA.        ');
  frmPopUp.Memo1.Lines.Add( 'HELMUT TESSMANN IND DE OLEOS VEGETAIS LTDA.');
  frmPopUp.Memo1.Lines.Add( 'WALTER TESSMANN E OUTROS.');
  frmPopUp.Memo1.Lines.Add( '------------------------------------------------');
  frmPopUp.Memo1.Lines.Add( 'ENTRADA.: ' + qAux.FieldByName('DATAENT').Text);
  frmPopUp.Memo1.Lines.Add( 'PORTEIRO: ' + qAux.FieldByName('PORTENT').Text);
  frmPopUp.Memo1.Lines.Add( '');
  frmPopUp.Memo1.Lines.Add( 'FICHA DE IDENTIFICACAO------------NUMERO:' + codigo);  //BUSCAR CÓDIGO
  frmPopUp.Memo1.Lines.Add( '');
  frmPopUp.Memo1.Lines.Add( 'OPERACAO: '+ope);
  if (tipo<>'0') AND (tipo<>'Z') then frmPopUp.Memo1.Lines.Add( '--------------------VEICULO---------------------');
  if tipo='0' then frmPopUp.Memo1.Lines.Add( '--------------------TERCEIRO--------------------');
  if tipo='Z' then frmPopUp.Memo1.Lines.Add( '--------------------PEDESTRE--------------------');

  frmPopUp.Memo1.Lines.Add('PLACAS...: ' + qAux.FieldByName('PLACA1').Text + '  ' + qAux.FieldByName('PLACA2').Text + '  '  + qAux.FieldByName('PLACA3').Text);
  frmPopUp.Memo1.Lines.Add('PRODUTO..: ' + qAux.FieldByName('PRODUTO').Text);
  frmPopUp.Memo1.Lines.Add('ORIGEM...: ' + qAux.FieldByName('EMPOPE').Text);
  frmPopUp.Memo1.Lines.Add('DESTINO..: ' +qAux.FieldByName('DESTINO').Text);
  if (tipo<>'0') AND (tipo<>'Z') then begin
    frmPopUp.Memo1.Lines.Add('MOTORISTA: ' + trim(qAux.FieldByName('NOME').Text));
    frmPopUp.Memo1.Lines.Add('PESO.....: ' + trim(qAux.FieldByName('PESO').Text));
  end
  else
    frmPopUp.Memo1.Lines.Add('NOME.....: ' + trim(qAux.FieldByName('NOME').Text));
  frmPopUp.Memo1.Lines.Add('CPF......: ' + qAux.FieldByName('CPF_RG').Text);

  placa1:=qAux.FieldByName('PLACA1').Text;
  dataent:=qAux.FieldByName('DATAENT').Text;
  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT * FROM PRT_MOV WHERE CARONA='+quotedstr(placa1));
  qAux.SQL.Add(' AND DATAENT='+QUOTEDSTR(DATAENT));
  qAux.Close;
  qAux.Open;

  if not qAux.Eof then begin
    frmPopUp.Memo1.Lines.Add( '------------------PASSAGEIROS-------------------');

    while not qAux.Eof do begin
      frmPopUp.Memo1.Lines.Add(qAux.FieldByName('PLACA1').Text+'  -  '+trim(qAux.FieldByName('NOME').Text));
      qAux.Next;
    end;
  end;
  frmPopUp.Memo1.Lines.Add( '------------------------------------------------');
  frmPopUp.Memo1.Lines.Add( '');
  frmPopUp.Memo1.Lines.Add( '');
  frmPopUp.Memo1.Lines.Add( '                      -----------------------');
  frmPopUp.Memo1.Lines.Add( '                            ATENDIDO POR');
  frmPopUp.Memo1.Lines.Add( '================================================');
  frmPopUp.ShowModal;
end;

procedure TForm1.dbgTercCellClick(Column: TColumn);
var jpg: TJPEGImage;

begin
  //CARREGA DADOS DO TERCEIRO SELECIONADO
  fototerc.Picture:=nil;

  if not qTerc.FieldByName('FOTO').IsNull then begin
    jpg := TJPEGImage.Create;
    jpg.Assign(qTerc.FieldByName('FOTO'));
    fototerc.Picture.Assign(jpg);
  end;

  edtCodTerc.Text   :=qTerc.FieldByName('CODIGO').Text;
  edtNomeTerc.Text  :=qTerc.FieldByName('NOME').Text;
  edtCpfTerc.Text   :=qTerc.FieldByName('CPF').Text;
  edtEmpTerc.Text   :=qTerc.FieldByName('EMPRESA').Text;
  edtSetorTerc.Text :=qTerc.FieldByName('SETORDEST').Text;
  edtUltEnt.Text    :=qTerc.FieldByName('ULTENT').Text;
  edtDataTerc.Text  :=qTerc.FieldByName('DTCADAS').Text;
  edtBarrasTerc.Text:=qTerc.FieldByName('IDBARRA').Text;

end;


procedure TForm1.dbgTercTitleClick(Column: TColumn);
begin
  qTerc.Sort:= Column.Field.FieldName;
end;

procedure TForm1.DesceFila(tipoMov: string);
var vOrdem:integer;
begin
  //DESCE 1 POSIÇÃO O VEICULO SELECIONADO
  if tipoMov='CAR' then begin
      vOrdem:=qCarga.FieldByName('ORDEM').AsInteger;//ORDEM
    end
  else begin
    vOrdem:=qDesc.FieldByName('ORDEM').AsInteger;//ORDEM
  end;
  qAux.SQL.Clear;
  qAux.SQL.Add('UPDATE PRT_MOV SET');
  qAux.SQL.Add(' ORDEM='+QuotedStr('00'));
  qAux.SQL.Add(' WHERE ORDEM='+QuotedStr(inttostr(vOrdem)));
  qAux.SQL.Add(' AND TMOV='+QuotedStr(tipoMov));
  qAux.ExecSQL;

  qAux.SQL.Clear;
  qAux.SQL.Add('UPDATE PRT_MOV SET');
  qAux.SQL.Add(' ORDEM='+QuotedStr(inttostr(vOrdem)));
  qAux.SQL.Add(' WHERE ORDEM='+QuotedStr(inttostr(vOrdem+1)));
  qAux.SQL.Add(' AND TMOV='+QuotedStr(tipoMov));
  qAux.ExecSQL;

  qAux.SQL.Clear;
  qAux.SQL.Add('UPDATE PRT_MOV SET');
  qAux.SQL.Add(' ORDEM='+QuotedStr(inttostr(vOrdem+1)));
  qAux.SQL.Add(' WHERE ORDEM='+QuotedStr('00'));
  qAux.SQL.Add(' AND TMOV='+QuotedStr(tipoMov));
  qAux.ExecSQL;

  if tipoMov='CAR' then begin
    qCarga.Close;
    qCarga.Open;
  end
  else begin
    qDesc.Close;
    qDesc.Open;
  end;
end;

procedure TForm1.Terceiro(ID:string);
var jpg : TJPEGImage;
begin
  //BUSCA OS DADOS DO TERCEIRO PARA SER DADA A ENTRADA
  qAux.SQL.Clear;
  if (length(edtPlaca1.Text)=10) then
    qAux.SQL.Add('SELECT * FROM PRT_TERC WHERE IDBARRA='+QuotedSTR(ID));
  if (length(edtPlaca1.Text)=7) then
    qAux.SQL.Add('SELECT * FROM PRT_TERC WHERE CODIGO='+QuotedSTR(ID));

  qAux.Close;
  qAux.Open;

  edtCpf.Text:=Trim(qAux.FieldByName('CPF').Text);
  edtNome.Text:=trim(qAux.FieldByName('NOME').Text);
  edtDest.Text:=trim(qAux.FieldByName('SETORDEST').Text);
  edtEmp.Text:=trim(qAux.FieldByName('EMPRESA').Text);
  edtPlaca1.Text:=qAux.FieldByName('CODIGO').Text;
  if not qAux.FieldByName('FOTO').IsNull then begin
    jpg := TJPEGImage.Create;
    jpg.Assign(qAux.FieldByName('FOTO'));
    foto.Picture.Assign(jpg);
  end;
end;

procedure TForm1.Timer1Timer(Sender: TObject);
begin
  panel3.Visible:=not panel3.Visible;
end;

procedure TForm1.LimpaOcup();
var i:integer;
begin
  //LIMPA GRID OCUPANTES
  for i := 0 to 4 do
    sGrid.Cells[0,i]:='';
  sGrid.RowCount:=1;
  sGrid.Options:=sGrid.Options-[goRowSelect]
end;

function TForm1.minutos(minutos: integer): integer;
var h:integer;
begin
  h:=trunc(minutos/60);
  result:=minutos-(h*60);
end;

procedure TForm1.BloqueiaCampos(tipoBloq:string);
begin
  if tipoBloq='BLOQUEIA' then begin
      edtPlaca2.ReadOnly:=true;
      edtPlaca3.ReadOnly:=true;
      edtNome.ReadOnly:=true;
      edtCpf.ReadOnly:=true;
      edtEmp.ReadOnly:=true;
      edtProd.ReadOnly:=true;
      edtDest.ReadOnly:=true;
      cbEmp.Enabled:=false;
      cbMov.Enabled:=false;
      //btnTicket.Enabled:=false;
   end;

   if tipoBloq='LIBERA' then begin
      edtPlaca2.ReadOnly:=false;
      edtPlaca3.ReadOnly:=false;
      edtNome.ReadOnly:=false;
      edtCpf.ReadOnly:=false;
      edtEmp.ReadOnly:=false;
      edtProd.ReadOnly:=false;
      edtDest.ReadOnly:=false;
      cbEmp.Enabled:=true;
      cbMov.Enabled:=true;
      //btnTicket.Enabled:=true;
   end;
end;

procedure TForm1.AtualizaFila(tipoMov:string);
var ordem:integer;
begin
  //ATUALIZA ORDEM DA FILA
  if tipoMov='CAR' then begin
    ordem:=1;
    qCarga.Close;
    qCarga.Open;
    while not qCarga.Eof do begin
      qAux.SQL.Clear;
      qAux.SQL.Add('UPDATE PRT_MOV SET');
      qAux.SQL.Add(' ORDEM='+QuotedStr(inttostr(ordem)));
      qAux.SQL.Add(' WHERE TMOV='+QuotedStr(tipoMov));
      qAux.SQL.Add(' AND CODIGO='+QuotedStr(qCarga.FieldByName('CODIGO').Text));
      qAux.ExecSQL;
      qCarga.Next;
      ordem:=ordem+1;
    end;
  end;

  if ((tipoMov='ENT') or (tipoMov='MPR')) then begin
    ordem:=1;
    qDesc.Close;
    qDesc.Open;
    while not qDesc.Eof do begin
      qAux.SQL.Clear;
      qAux.SQL.Add('UPDATE PRT_MOV SET');
      qAux.SQL.Add(' ORDEM='+QuotedStr(inttostr(ordem)));
      qAux.SQL.Add(' WHERE TMOV='+QuotedStr(tipoMov));
      qAux.SQL.Add(' AND CODIGO='+QuotedStr(qDesc.FieldByName('CODIGO').Text));
      qAux.ExecSQL;
      qDesc.Next;
      ordem:=ordem+1;
    end;
  end;
end;

function TForm1.ValidaCampos(tela: string):integer;
var conta:integer;
begin
  conta:=0;
  Result:=0;
  if tela='Terceiros' then begin
    if edtNomeTerc.Text='' then
      conta:=conta+1;
    if edtCpfTerc.Text='' then
      conta:=conta+1;
    if edtBarrasTerc.Text='' then
      conta:=conta+1;
    result:=conta;
  end;
end;

procedure TForm1.ImprimeTicket(codigo:string);
var ope,placa1,tipo, sigla, DATAENT:string;
    printertouse, salto, lini, linha: integer;
begin
  IF NOT chkTicket.Checked THEN BEGIN
    SHOWMESSAGE('NÃO SERÁ IMPRESSO, FORCA IMP.TICKET DESMARCADO !');
    EXIT;
  END;

  printertouse:=printer.Printers.IndexOf(nomeimp);
  if printertouse<0 then begin
    showmessage('Configure uma impressora !');
    exit;
  end;

  //GERA IMPRESSÃO DO TICKET
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT * FROM PRT_MOV WHERE CODIGO='+quotedstr(codigo));
  qAux.Open;

  sigla:=qAux.FieldByName('TMOV').Text;
  if sigla='CAR' then ope:='CARREGAMENTO';
  if ((sigla='ENT') or (sigla='MPR')) then ope:='DESCARGA';
  if sigla='VIS' then ope:='VISITANTE';
  if sigla='NVE' then ope:='NOSSO VEIC';

  tipo:=copy(qAux.FieldByName('PLACA1').Text,1,1);

  printer.PrinterIndex:=printertouse;
  salto:=32; // termica
  if rdgTipoImp.ItemIndex=2 then salto:=70;  // laser

  lini  :=0;

  //IMPRIME O TICKET
  printer.BeginDoc;
  Printer.Canvas.Font.Name:='Lucida Console';
  Printer.Canvas.TextOut(0,(01*salto)+lini,'==========================================');
  Printer.Canvas.TextOut(0,(02*salto)+lini, 'CLW ALIMENTOS LTDA.        ');
  Printer.Canvas.TextOut(0,(03*salto)+lini, 'HELMUT TESSMANN IND DE OLEOS VEGETAIS LTD');
  Printer.Canvas.TextOut(0,(04*salto)+lini, 'WALTER TESSMANN E OUTROS.');
  Printer.Canvas.TextOut(0,(05*salto)+lini, '-----------------------------------------');
  //if ((qAux.FieldByName('TMOV').AsString='MPR') OR
  //  (qAux.FieldByName('TMOV').AsString='CAR') OR
  //  (qAux.FieldByName('TMOV').AsString='DES')) then begin
    // NAO IMPRIME DATA E HORA - ALEXANDRO 23/07/15
  //  end
  //else begin
    Printer.Canvas.TextOut(0,(06*salto)+lini, 'ENTRADA: ' + qAux.FieldByName('DATAENT').Text);
  //end;
  Printer.Canvas.TextOut(0,(07*salto)+lini, 'PORTEIRO: ' + qAux.FieldByName('PORTENT').Text);
  Printer.Canvas.TextOut(0,(08*salto)+lini, 'FICHA DE IDENTIFICACAO------NUMERO:' + codigo);  //BUSCAR CÓDIGO
  Printer.Canvas.TextOut(0,(09*salto)+lini, 'OPERACAO: '+ope);
  linha:=10;
  if (tipo<>'0') AND (tipo<>'Z') then begin
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '----------------VEICULO-------------------');
    linha:=linha+1;
  end;
  if tipo='0' then begin
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '-----------------TERCEIRO-----------------');
    linha:=linha+1;
  end;
  if tipo='Z' then begin
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '-----------------PEDESTRE-----------------');
    linha:=linha+1;
  end;

  Printer.Canvas.TextOut(0,(linha*salto)+lini, 'PLACAS: ' + qAux.FieldByName('PLACA1').Text + '  ' + qAux.FieldByName('PLACA2').Text + '  '  + qAux.FieldByName('PLACA3').Text);linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, 'PRODUTO: ' + qAux.FieldByName('PRODUTO').Text);linha:=linha+1;
  if (qAux.FieldByName('EMPOPE').AsString='MPR') then begin
    Printer.Canvas.TextOut(0,(linha*salto)+lini, 'FORNECE: ' + qAux.FieldByName('EMPOPE').Text);linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, 'CIDADE : ' +qAux.FieldByName('DESTINO').Text);linha:=linha+1;
    end
  else begin
    Printer.Canvas.TextOut(0,(linha*salto)+lini, 'ORIGEM: ' + qAux.FieldByName('EMPOPE').Text);linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, 'DESTINO: ' +qAux.FieldByName('DESTINO').Text);linha:=linha+1;
  end;
  if (tipo<>'0') AND (tipo<>'Z') then begin
    Printer.Canvas.TextOut(0,(linha*salto)+lini, 'MOTORISTA: ' + trim(qAux.FieldByName('NOME').Text));linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, 'PESO: ' + trim(qAux.FieldByName('PESO').Text));linha:=linha+1;
  end
  else
    Printer.Canvas.TextOut(0,(linha*salto)+lini, 'NOME: ' + trim(qAux.FieldByName('NOME').Text));linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, 'CPF: ' + qAux.FieldByName('CPF_RG').Text);linha:=linha+1;

  placa1:=qAux.FieldByName('PLACA1').Text;
  DATAENT:=qAux.FieldByName('DATAENT').Text;
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT * FROM PRT_MOV WHERE CARONA='+quotedstr(placa1));
  qAux.SQL.Add(' AND DATAENT='+QUOTEDSTR(DATAENT));
  qAux.Open;

  if not qAux.Eof then begin
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '---------------PASSAGEIROS----------------');linha:=linha+1;

    while not qAux.Eof do begin
      Printer.Canvas.TextOut(0,(linha*salto)+lini,qAux.FieldByName('PLACA1').Text+'  -  '+trim(qAux.FieldByName('NOME').Text));linha:=linha+1;
      qAux.Next;
    end;
  end;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '---------------ATENDIMENTO---------------');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, 'O ATENDIMENTO FOI FINALIZADO EM:');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '   ____/____/________ ÀS ____h____min');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, 'ATENDIDO POR: ___________________________');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '');linha:=linha+1;
  Printer.Canvas.TextOut(0,(linha*salto)+lini, '==========================================');linha:=linha+1;

 // if ((sigla='CAR') OR (sigla='MPR') OR (sigla='ENT')) THEN BEGIN - PASSOU A VALER PARA TODOS OS TICKETS EM 31/01/2020 A PEDIDO DO EVERTON + SENAI
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '     LEIA COM ATENCAO - NORMAS INTERNAS'  );linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '1.Use calça comprida, camisa/camiseta com');linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '  manga e calçado fechado;'               );linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '2.Mantenha-se na cabine do caminhão nas'  );linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '  áreas de produção;'                     );linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '3.Não consuma ou prepare alimentos na'    );linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '  área industrial (interna e externa);'   );linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '4.Estacione o caminhão próximo a portaria');linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '  de frente para o muro;'                 );linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '5.Proibido entrada de caminhões com lona' );linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '  danificada;'                            );linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '6.Velocidade máxima 30 Km/h.'             );linha:=linha+1;
    Printer.Canvas.TextOut(0,(linha*salto)+lini, '==========================================');
 // END;
  printer.EndDoc;
end;

procedure TForm1.btnImpressoraClick(Sender: TObject);
begin
  printersetupdialog1.Execute;
end;

end.
