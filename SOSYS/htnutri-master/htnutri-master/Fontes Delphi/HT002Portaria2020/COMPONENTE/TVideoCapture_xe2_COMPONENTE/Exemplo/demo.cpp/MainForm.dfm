object FMain: TFMain
  Left = 243
  Top = 149
  Width = 595
  Height = 472
  Caption = 'Video and Bitmap capture sample'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object StatusBar: TStatusBar
    Left = 0
    Top = 426
    Width = 587
    Height = 19
    Panels = <>
    SimplePanel = False
  end
  object Panel2: TPanel
    Left = 160
    Top = 66
    Width = 427
    Height = 360
    Align = alClient
    BevelOuter = bvLowered
    Caption = ' '
    TabOrder = 1
    object cap: TVideoCapture
      Left = 1
      Top = 1
      Width = 425
      Height = 358
      DVResolution = dvrDontWorry
      WantBitmaps = True
      BitmapPixelFormat = pf24bit
      WantAudio = True
      WantDVAudio = True
      WantPreview = True
      WantCapture = True
      UseFrameRate = False
      FrameRate = 25
      CaptureFileName = 'capture.avi'
      UseTempFile = True
      TempCaptureFileName = 'captemp.avi'
      UseTimeLimit = True
      TimeLimit = 30
      DoPreallocFile = False
      PreallocFileSize = 1
      OnChangeDevice = capChangeDevice
      OnCaptureProgress = capCaptureProgress
      OnStopPreview = capStopPreview
      OnStartPreview = capStartPreview
      OnBitmapGrabbed = capBitmapGrabbed
      OnFrameRendered = capFrameRendered
      Align = alClient
      Color = clBlue
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 66
    Width = 160
    Height = 360
    Align = alLeft
    BevelOuter = bvNone
    Caption = ' '
    TabOrder = 2
    object Image: TImage
      Left = 0
      Top = 240
      Width = 160
      Height = 120
      Align = alBottom
      Center = True
      Stretch = True
    end
    object Panel6: TPanel
      Left = 0
      Top = 0
      Width = 160
      Height = 78
      Align = alTop
      BevelOuter = bvNone
      Caption = ' '
      TabOrder = 0
      object lbFrames: TLabel
        Left = 0
        Top = 0
        Width = 160
        Height = 16
        Align = alTop
        Caption = ' '
      end
      object btStart: TBitBtn
        Left = 10
        Top = 20
        Width = 141
        Height = 25
        Caption = 'Start Capture'
        TabOrder = 0
        OnClick = btStartClick
      end
      object btStop: TBitBtn
        Left = 10
        Top = 50
        Width = 141
        Height = 25
        Caption = 'Stop Capture'
        Enabled = False
        TabOrder = 1
        OnClick = btStopClick
      end
    end
    object Panel4: TPanel
      Left = 0
      Top = 78
      Width = 160
      Height = 162
      Align = alClient
      BevelOuter = bvNone
      BorderWidth = 2
      Caption = ' '
      TabOrder = 1
      object Label7: TLabel
        Left = 2
        Top = 2
        Width = 156
        Height = 16
        Align = alTop
        Caption = 'Dialogs'
      end
      object lbDialogs: TListBox
        Left = 2
        Top = 18
        Width = 156
        Height = 142
        Align = alClient
        ItemHeight = 16
        TabOrder = 0
        OnClick = lbDialogsClick
      end
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 587
    Height = 66
    Align = alTop
    Caption = ' '
    TabOrder = 3
    object Panel1: TPanel
      Left = 465
      Top = 1
      Width = 121
      Height = 64
      Align = alRight
      BevelOuter = bvNone
      Caption = ' '
      TabOrder = 0
      object Button2: TButton
        Left = 8
        Top = 6
        Width = 107
        Height = 25
        Caption = 'Configure Graph'
        TabOrder = 0
        OnClick = Button2Click
      end
      object Button1: TButton
        Left = 8
        Top = 34
        Width = 107
        Height = 25
        Caption = 'SaveGraph'
        TabOrder = 1
        OnClick = Button1Click
      end
    end
    object Panel7: TPanel
      Left = 1
      Top = 1
      Width = 464
      Height = 64
      Align = alClient
      BevelOuter = bvNone
      Caption = ' '
      TabOrder = 1
      object Bevel1: TBevel
        Left = 0
        Top = 0
        Width = 464
        Height = 33
        Align = alTop
        Shape = bsBottomLine
      end
      object Label3: TLabel
        Left = 7
        Top = 10
        Width = 74
        Height = 16
        Caption = 'Video Mode'
      end
      object Label4: TLabel
        Left = 252
        Top = 10
        Width = 73
        Height = 16
        Caption = 'Audio Mode'
      end
      object Label5: TLabel
        Left = 7
        Top = 41
        Width = 62
        Height = 16
        Caption = 'Bitmap file'
      end
      object cbVModes: TComboBox
        Left = 90
        Top = 6
        Width = 159
        Height = 24
        Style = csDropDownList
        ItemHeight = 16
        TabOrder = 0
        OnChange = cbVModesChange
      end
      object cbAModes: TComboBox
        Left = 326
        Top = 6
        Width = 137
        Height = 24
        Style = csDropDownList
        ItemHeight = 16
        TabOrder = 1
        OnChange = cbAModesChange
      end
      object btCaptureFrame: TBitBtn
        Left = 271
        Top = 36
        Width = 116
        Height = 25
        Caption = 'Capture Bitmap'
        TabOrder = 2
        OnClick = btCaptureFrameClick
      end
      object feBitmap: TEdit
        Left = 75
        Top = 36
        Width = 188
        Height = 24
        TabOrder = 3
      end
    end
  end
  object Timer: TTimer
    Enabled = False
    Interval = 200
    OnTimer = TimerTimer
    Left = 123
    Top = 251
  end
end
