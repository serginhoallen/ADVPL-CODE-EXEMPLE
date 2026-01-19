object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Captura WebCam'
  ClientHeight = 345
  ClientWidth = 356
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object btnStart: TButton
    Left = 127
    Top = 4
    Width = 75
    Height = 25
    Caption = 'Start'
    TabOrder = 0
    OnClick = btnStartClick
  end
  object cbVideo: TComboBox
    Left = 8
    Top = 8
    Width = 113
    Height = 21
    TabOrder = 1
  end
  object btnCaptura: TButton
    Left = 32
    Top = 311
    Width = 89
    Height = 25
    Caption = 'Captura'
    TabOrder = 2
    OnClick = btnCapturaClick
  end
  object Panel1: TPanel
    Left = 8
    Top = 35
    Width = 337
    Height = 254
    Caption = 'Panel1'
    TabOrder = 3
    object cap: TVideoCapture
      Left = 1
      Top = 1
      Width = 335
      Height = 252
      DVResolution = dvrDontWorry
      WantBitmaps = True
      BitmapPixelFormat = pf24bit
      WantAudio = True
      WantDVAudio = True
      WantAudioPreview = True
      WantPreview = True
      WantCapture = True
      UseFrameRate = False
      CaptureFileName = 'c:\httec\foto.bmp'
      UseTempFile = False
      UseTimeLimit = False
      TimeLimit = 0
      DoPreallocFile = False
      PreallocFileSize = 1
      OnBitmapGrabbed = capBitmapGrabbed
      Align = alClient
      Color = clBackground
    end
  end
  object btnSairWeb: TButton
    Left = 224
    Top = 311
    Width = 89
    Height = 25
    Caption = 'Sair'
    TabOrder = 4
    OnClick = btnSairWebClick
  end
end
