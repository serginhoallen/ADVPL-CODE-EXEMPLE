unit webcam;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, VCap, inifiles,ActiveX,DirectShow,
  Vcl.ExtCtrls,mask, JPEG;

type
  TForm2 = class(TForm)
    btnStart: TButton;
    cbVideo: TComboBox;
    btnCaptura: TButton;
    Panel1: TPanel;
    btnSairWeb: TButton;
    cap: TVideoCapture;
    procedure FormCreate(Sender: TObject);
    procedure btnStartClick(Sender: TObject);
    procedure btnCapturaClick(Sender: TObject);
    procedure capBitmapGrabbed(CapturedImage: TCapturedBitmap);
    procedure btnSairWebClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    config: TGraphConfig;
  public
    { Public declarations }
  end;

var
  Form2: TForm2;
  IniFile : TIniFile;

implementation

{$R *.dfm}

uses captureUtils,VCapStrings,Portaria;

procedure TForm2.btnStartClick(Sender: TObject);
begin
  //Configurações do componente TVideoCapture
  config.VCapSource:= cbVideo.Text;   //define o dispositivo fonte do video
  //config.VComp:='DV Video Encoder';   //encoder
  config.WantAudio:=false;            //desabilita audio
  config.WantPreview:=true;           //habilita o preview
  config.WantCapture:=true;           //habilita a captura
  config.WantBitmaps:=true;           //habilita captura bitmap

  cap.RestoreGraph(config);
  cap.StartPreview;
end;

procedure TForm2.btnSairWebClick(Sender: TObject);
begin
  cap.StopPreview;
  cap.StopCapture;
  form2.Close;
end;

procedure TForm2.btnCapturaClick(Sender: TObject);
begin
  if not cap.CaptureFrame then ShowMessage('Erro! Não foi capturado!');
end;

procedure TForm2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  cap.StopPreview;
  cap.StopCapture;
end;

procedure TForm2.FormCreate(Sender: TObject);
var
  s: TStringList;
  //aIni:TIniFile;
  //aWEB:string;
begin
  config:= TGraphConfig.Create;  //cria a classe de configurações
  //Lista dispotivios instalados no pc
  s:= GetVideoDevicesList;
  try
    cbVideo.Items.Assign(s);
  finally
    s.Free;
  end;
  cbVideo.ItemIndex:=0;
end;

procedure TForm2.FormShow(Sender: TObject);
begin
  btnstart.Click;
end;

procedure TForm2.capBitmapGrabbed(CapturedImage: TCapturedBitmap);
var
  quadro: TRect;
begin
  quadro.Top:=0;
  quadro.Left:=0;
  quadro.Bottom:=240;
  quadro.Right:=320;
  mFoto:=1;
  form1.fotoTerc.Canvas.StretchDraw(quadro,CapturedImage);
  form1.fotoTerc.Picture.SaveToFile('c:\httec\foto.bmp');
end;

end.
