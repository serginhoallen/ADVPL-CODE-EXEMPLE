object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'HT002 HT Portaria 20200609 1526'
  ClientHeight = 723
  ClientWidth = 1014
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnResize = FormResize
  OnShow = FormShow
  DesignSize = (
    1014
    723)
  PixelsPerInch = 96
  TextHeight = 13
  object Shape5: TShape
    Left = -5
    Top = 0
    Width = 1022
    Height = 21
    Pen.Style = psClear
  end
  object Label15: TLabel
    Left = 835
    Top = 3
    Width = 60
    Height = 13
    Caption = 'PORTEIRO:'
    Color = clCream
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
  end
  object lblPort: TLabel
    Left = 901
    Top = 1
    Width = 38
    Height = 16
    Caption = 'NOME'
    Color = clCream
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 24
    Width = 1016
    Height = 721
    ActivePage = tbsEntrada
    Anchors = [akLeft, akTop, akRight, akBottom]
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnChange = PageControl1Change
    object tbsEntrada: TTabSheet
      Caption = 'Entrada/Sa'#237'da'
      OnShow = tbsEntradaShow
      DesignSize = (
        1008
        692)
      object GroupBox1: TGroupBox
        Left = 3
        Top = 3
        Width = 366
        Height = 223
        Caption = 'Identifica'#231#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label1: TLabel
          Left = 11
          Top = 23
          Width = 74
          Height = 13
          Caption = 'Placa/C'#243'digo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 11
          Top = 50
          Width = 93
          Height = 13
          Caption = 'Nome/Motorista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label3: TLabel
          Left = 213
          Top = 51
          Width = 42
          Height = 13
          Caption = 'CPF/RG'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label14: TLabel
          Left = 278
          Top = 142
          Width = 40
          Height = 13
          Caption = 'No P'#225'tio'
        end
        object Shape3: TShape
          Left = 255
          Top = 144
          Width = 17
          Height = 12
          Brush.Color = clLime
        end
        object Shape2: TShape
          Left = 255
          Top = 126
          Width = 17
          Height = 12
          Brush.Color = clYellow
        end
        object Label13: TLabel
          Left = 278
          Top = 123
          Width = 56
          Height = 13
          Caption = 'Cadastrado'
        end
        object Label12: TLabel
          Left = 278
          Top = 107
          Width = 78
          Height = 13
          Caption = 'N'#227'o Cadastrado'
        end
        object Shape1: TShape
          Left = 255
          Top = 108
          Width = 17
          Height = 12
          Brush.Color = clRed
        end
        object Label9: TLabel
          Left = 13
          Top = 97
          Width = 78
          Height = 21
          AutoSize = False
          Caption = 'Ocupantes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          WordWrap = True
        end
        object Label24: TLabel
          Left = 110
          Top = 52
          Width = 7
          Height = 13
          Caption = '*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label25: TLabel
          Left = 349
          Top = 20
          Width = 7
          Height = 13
          Caption = '*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object edtPlaca1: TEdit
          Left = 99
          Top = 22
          Width = 92
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          MaxLength = 10
          ParentFont = False
          TabOrder = 0
          OnEnter = edtPlaca1Enter
          OnExit = edtPlaca1Exit
          OnKeyDown = edtPlaca1KeyDown
        end
        object edtPlaca2: TEdit
          Left = 197
          Top = 22
          Width = 68
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          MaxLength = 7
          ParentFont = False
          TabOrder = 1
        end
        object edtNome: TEdit
          Left = 12
          Top = 71
          Width = 179
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          MaxLength = 20
          ParentFont = False
          TabOrder = 3
        end
        object edtCpf: TEdit
          Left = 213
          Top = 71
          Width = 124
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          MaxLength = 11
          NumbersOnly = True
          ParentFont = False
          TabOrder = 4
        end
        object edtPlaca3: TEdit
          Left = 271
          Top = 22
          Width = 66
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          MaxLength = 7
          ParentFont = False
          TabOrder = 2
        end
        object sGrid: TStringGrid
          Left = 13
          Top = 117
          Width = 220
          Height = 103
          ColCount = 1
          DefaultColWidth = 241
          DefaultRowHeight = 19
          DoubleBuffered = False
          FixedCols = 0
          RowCount = 1
          FixedRows = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs]
          ParentDoubleBuffered = False
          ParentFont = False
          ScrollBars = ssVertical
          TabOrder = 5
          OnKeyDown = sGridKeyDown
          OnKeyPress = sGridKeyPress
        end
        object btnFicou: TButton
          Left = 239
          Top = 179
          Width = 54
          Height = 30
          Caption = 'Ficou'
          TabOrder = 6
          OnClick = btnFicouClick
        end
      end
      object GroupBox2: TGroupBox
        Left = 3
        Top = 232
        Width = 1001
        Height = 441
        Anchors = [akLeft, akTop, akRight, akBottom]
        Caption = 'P'#225'tio'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        DesignSize = (
          1001
          441)
        object dbgPatio: TDBGrid
          Left = 9
          Top = 37
          Width = 981
          Height = 388
          Anchors = [akLeft, akTop, akRight, akBottom]
          DataSource = dtsMOV
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
          OnCellClick = dbgPatioCellClick
          OnEnter = dbgPatioEnter
          OnTitleClick = dbgPatioTitleClick
          Columns = <
            item
              Expanded = False
              FieldName = 'CODIGO'
              Title.Caption = 'TICKET'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TMOV'
              Title.Caption = 'OPER'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'PLACA1'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'PLACA2'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'PLACA3'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CARONA'
              Width = 55
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NOME'
              Width = 165
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DATAENT'
              Title.Caption = 'ENTRADA'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'PORTENT'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'EMPRESA'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DESTINO'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'PRODUTO'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'EMPOPE'
              Title.Caption = 'EMPRESA ORI/DES'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ORDEM'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'PESO'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TEMPO'
              Visible = True
            end>
        end
        object rdgMov: TRadioGroup
          Left = 691
          Top = 0
          Width = 299
          Height = 31
          Columns = 4
          ItemIndex = 0
          Items.Strings = (
            'Completo'
            'Veiculos'
            'Terceiros'
            'Pedestres')
          TabOrder = 1
          OnClick = rdgMovClick
        end
        object Button1: TButton
          Left = 360
          Top = 10
          Width = 75
          Height = 25
          Caption = 'Atualiza'
          TabOrder = 2
          OnClick = Button1Click
        end
        object Edit1: TEdit
          Left = 476
          Top = 10
          Width = 45
          Height = 21
          TabOrder = 3
          Text = '32'
        end
      end
      object GroupBox3: TGroupBox
        Left = 375
        Top = 3
        Width = 472
        Height = 223
        Caption = 'Opera'#231#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object Label7: TLabel
          Left = 124
          Top = 20
          Width = 49
          Height = 13
          Caption = 'Empresa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 19
          Top = 122
          Width = 45
          Height = 13
          Caption = 'Produto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label8: TLabel
          Left = 19
          Top = 171
          Width = 122
          Height = 13
          Caption = 'Local Origem/Destino'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblEmpresa: TLabel
          Left = 19
          Top = 69
          Width = 142
          Height = 13
          Caption = 'Empresa Origem/Destino'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 19
          Top = 20
          Width = 64
          Height = 13
          Caption = 'Movimento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label23: TLabel
          Left = 89
          Top = 20
          Width = 7
          Height = 13
          Caption = '*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label11: TLabel
          Left = 225
          Top = 20
          Width = 53
          Height = 13
          Caption = 'Peso / Kg'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label26: TLabel
          Left = 255
          Top = 171
          Width = 93
          Height = 13
          Caption = 'Data/Hora da NF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object btnTicket: TButton
          Left = 367
          Top = 131
          Width = 92
          Height = 34
          Caption = 'F9 - TICKET'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 7
          OnClick = btnTicketClick
        end
        object btnSaida: TButton
          Left = 367
          Top = 171
          Width = 92
          Height = 34
          Caption = 'F8 - SA'#205'DA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 8
          OnClick = btnSaidaClick
        end
        object edtEmp: TEdit
          Left = 19
          Top = 92
          Width = 334
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          MaxLength = 50
          ParentFont = False
          TabOrder = 3
        end
        object edtDest: TEdit
          Left = 19
          Top = 190
          Width = 174
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          MaxLength = 20
          ParentFont = False
          TabOrder = 5
        end
        object cbEmp: TComboBox
          Left = 125
          Top = 39
          Width = 70
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object cbMov: TComboBox
          Left = 19
          Top = 39
          Width = 70
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnChange = cbMovChange
        end
        object edtProd: TEdit
          Left = 19
          Top = 141
          Width = 334
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          MaxLength = 40
          ParentFont = False
          TabOrder = 4
        end
        object edtPeso: TEdit
          Left = 225
          Top = 39
          Width = 96
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          MaxLength = 5
          ParentFont = False
          TabOrder = 2
        end
        object Panel3: TPanel
          Left = 368
          Top = 20
          Width = 91
          Height = 105
          Color = clRed
          ParentBackground = False
          TabOrder = 9
          Visible = False
          object Label28: TLabel
            Left = 16
            Top = 22
            Width = 62
            Height = 13
            Caption = 'TERCEIROS'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clYellow
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label29: TLabel
            Left = 32
            Top = 41
            Width = 15
            Height = 13
            Caption = 'NO'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clYellow
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label30: TLabel
            Left = 24
            Top = 60
            Width = 41
            Height = 13
            Caption = 'P'#193'TIO !'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clYellow
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label31: TLabel
            Left = 24
            Top = 88
            Width = 37
            Height = 13
            Caption = 'Label31'
          end
        end
        object edtDataNF: TEdit
          Left = 255
          Top = 190
          Width = 98
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          MaxLength = 10
          ParentFont = False
          TabOrder = 6
          OnExit = edtDataNFExit
        end
      end
      object GroupBox4: TGroupBox
        Left = 853
        Top = 3
        Width = 151
        Height = 223
        TabOrder = 3
        object Panel1: TPanel
          Left = 7
          Top = 28
          Width = 137
          Height = 175
          Caption = 'Foto'
          TabOrder = 0
          object Foto: TImage
            Left = 1
            Top = 1
            Width = 135
            Height = 173
            Align = alClient
            AutoSize = True
            Center = True
            ExplicitLeft = -22
            ExplicitTop = -31
            ExplicitWidth = 320
            ExplicitHeight = 240
          end
        end
      end
    end
    object tbsFila: TTabSheet
      Caption = 'Fila'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 1
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      OnResize = tbsFilaResize
      object Label6: TLabel
        Left = 3
        Top = 4
        Width = 136
        Height = 13
        Caption = 'FILA DE CARREGAMENTO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 3
        Top = 277
        Width = 105
        Height = 13
        Caption = 'FILA DE DESCARGA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblTCarg: TLabel
        Left = 936
        Top = 231
        Width = 21
        Height = 40
        Alignment = taCenter
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -33
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblTDesc: TLabel
        Left = 936
        Top = 491
        Width = 21
        Height = 40
        Alignment = taCenter
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -33
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label16: TLabel
        Left = 895
        Top = 615
        Width = 96
        Height = 13
        Caption = 'Farelo N'#227'o Liberado'
      end
      object lblFarelo: TLabel
        Left = 895
        Top = 626
        Width = 45
        Height = 19
        Caption = '00000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
      end
      object Label32: TLabel
        Left = 895
        Top = 571
        Width = 87
        Height = 13
        Caption = 'Soja N'#227'o Liberada'
      end
      object lblSoja: TLabel
        Left = 895
        Top = 590
        Width = 45
        Height = 19
        Caption = '00000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
      end
      object btnSobeCarga: TButton
        Left = 909
        Top = 144
        Width = 75
        Height = 25
        Caption = 'Sobe'
        TabOrder = 0
        OnClick = btnSobeCargaClick
      end
      object btnDesCarga: TButton
        Left = 909
        Top = 175
        Width = 75
        Height = 25
        Caption = 'Desce'
        TabOrder = 1
        OnClick = btnDesCargaClick
      end
      object btnDesDesc: TButton
        Left = 909
        Top = 439
        Width = 75
        Height = 25
        Caption = 'Desce'
        TabOrder = 2
        OnClick = btnDesDescClick
      end
      object btnSobeDesc: TButton
        Left = 909
        Top = 408
        Width = 75
        Height = 25
        Caption = 'Sobe'
        TabOrder = 3
        OnClick = btnSobeDescClick
      end
      object dbgCarga: TDBGrid
        Left = 3
        Top = 23
        Width = 886
        Height = 248
        DataSource = dtsCarga
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        ParentFont = False
        TabOrder = 4
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgCargaDrawColumnCell
      end
      object dbgDesc: TDBGrid
        Left = 3
        Top = 296
        Width = 887
        Height = 361
        DataSource = dtsDesc
        DrawingStyle = gdsClassic
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        ParentFont = False
        TabOrder = 5
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgDescDrawColumnCell
      end
      object btnLibCarga: TButton
        Left = 909
        Top = 80
        Width = 75
        Height = 25
        Caption = 'Libera'
        TabOrder = 6
        OnClick = btnLibCargaClick
      end
      object Panel4: TPanel
        Left = 906
        Top = 296
        Width = 85
        Height = 41
        Color = clYellow
        ParentBackground = False
        TabOrder = 7
        object btnAmostra: TButton
          Left = 6
          Top = 8
          Width = 75
          Height = 25
          Caption = 'Amostra'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ImageIndex = 0
          ParentFont = False
          TabOrder = 0
          OnClick = btnAmostraClick
        end
      end
      object Panel5: TPanel
        Left = 906
        Top = 343
        Width = 85
        Height = 41
        Color = clLime
        ParentBackground = False
        TabOrder = 8
        object btnLibDesc: TButton
          Left = 6
          Top = 9
          Width = 75
          Height = 25
          Caption = 'Libera'
          ImageIndex = 1
          TabOrder = 0
          OnClick = btnLibDescClick
        end
      end
      object btnRlFila: TButton
        Left = 909
        Top = 540
        Width = 75
        Height = 25
        Caption = 'IMPRIME'
        TabOrder = 9
        OnClick = btnRlFilaClick
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Movimentos'
      ImageIndex = 2
      DesignSize = (
        1008
        692)
      object DBGrid4: TDBGrid
        Left = 3
        Top = 113
        Width = 1004
        Height = 544
        Anchors = [akLeft, akTop, akRight, akBottom]
        DataSource = dtsBusca
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDblClick = DBGrid4DblClick
      end
      object GroupBox11: TGroupBox
        Left = 3
        Top = 2
        Width = 839
        Height = 105
        Caption = 'Busca'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object Label20: TLabel
          Left = 263
          Top = 54
          Width = 17
          Height = 13
          Caption = 'De:'
        end
        object Label21: TLabel
          Left = 367
          Top = 54
          Width = 21
          Height = 13
          Caption = 'At'#233':'
        end
        object Label27: TLabel
          Left = 619
          Top = 55
          Width = 52
          Height = 13
          Caption = 'Movimento'
        end
        object dtmBuscaIni: TDateTimePicker
          Left = 263
          Top = 69
          Width = 98
          Height = 21
          Date = 41144.425390034720000000
          Time = 41144.425390034720000000
          TabOrder = 0
        end
        object dtmBuscaFim: TDateTimePicker
          Left = 367
          Top = 69
          Width = 98
          Height = 21
          Date = 41144.425390034720000000
          Time = 41144.425390034720000000
          TabOrder = 1
        end
        object edtPlacaBusca: TLabeledEdit
          Left = 263
          Top = 28
          Width = 98
          Height = 21
          CharCase = ecUpperCase
          EditLabel.Width = 62
          EditLabel.Height = 13
          EditLabel.Caption = 'Placa/C'#243'digo'
          MaxLength = 10
          TabOrder = 2
        end
        object edtNomeBusca: TLabeledEdit
          Left = 367
          Top = 28
          Width = 322
          Height = 21
          CharCase = ecUpperCase
          EditLabel.Width = 27
          EditLabel.Height = 13
          EditLabel.Caption = 'Nome'
          MaxLength = 40
          TabOrder = 3
        end
        object rdgTipo: TRadioGroup
          Left = 11
          Top = 20
          Width = 142
          Height = 73
          Caption = 'Relata Por'
          Columns = 2
          ItemIndex = 0
          Items.Strings = (
            'Entrada'
            'Sa'#237'da'
            'No P'#225'tio'
            'Terceiros')
          TabOrder = 4
        end
        object btnBusca: TButton
          Left = 736
          Top = 26
          Width = 75
          Height = 25
          Caption = 'Busca'
          TabOrder = 5
          OnClick = btnBuscaClick
        end
        object btnRelatorio: TButton
          Left = 736
          Top = 66
          Width = 75
          Height = 25
          Caption = 'Imprime'
          TabOrder = 6
          OnClick = btnRelatorioClick
        end
        object edtHorade: TLabeledEdit
          Left = 471
          Top = 69
          Width = 66
          Height = 21
          EditLabel.Width = 42
          EditLabel.Height = 13
          EditLabel.Caption = 'Hora de:'
          TabOrder = 7
          Text = '00:00'
        end
        object edtHoraate: TLabeledEdit
          Left = 543
          Top = 69
          Width = 66
          Height = 21
          EditLabel.Width = 46
          EditLabel.Height = 13
          EditLabel.Caption = 'Hora at'#233':'
          TabOrder = 8
          Text = '23:59'
        end
        object cbRMov: TComboBox
          Left = 619
          Top = 67
          Width = 70
          Height = 24
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 9
          OnChange = cbMovChange
        end
        object rdgRel: TRadioGroup
          Left = 159
          Top = 20
          Width = 98
          Height = 73
          Caption = 'Relatorio'
          ItemIndex = 0
          Items.Strings = (
            'Movimento'
            'Rastreio')
          TabOrder = 10
          OnClick = rdgRelClick
        end
      end
      object GroupBox12: TGroupBox
        Left = 848
        Top = 2
        Width = 145
        Height = 105
        Caption = 'Ajustes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        object btnCancSaida: TButton
          Left = 24
          Top = 54
          Width = 97
          Height = 25
          Caption = 'Cancela Sa'#237'da'
          TabOrder = 0
          OnClick = btnCancSaidaClick
        end
        object btnReimp: TButton
          Left = 24
          Top = 20
          Width = 97
          Height = 25
          Caption = 'Reimprimir Ticket'
          TabOrder = 1
          OnClick = btnReimpClick
        end
      end
    end
    object TabSheet5: TTabSheet
      Caption = 'Terceiros'
      ImageIndex = 4
      OnShow = TabSheet5Show
      object GroupBox5: TGroupBox
        Left = 0
        Top = 0
        Width = 993
        Height = 305
        Caption = 'Cadastro de Terceiros'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label17: TLabel
          Left = 351
          Top = 168
          Width = 7
          Height = 13
          Caption = '*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label18: TLabel
          Left = 487
          Top = 60
          Width = 7
          Height = 13
          Caption = '*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label19: TLabel
          Left = 279
          Top = 84
          Width = 7
          Height = 13
          Caption = '*'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object edtSetorTerc: TLabeledEdit
          Left = 96
          Top = 138
          Width = 249
          Height = 21
          CharCase = ecUpperCase
          EditLabel.Width = 26
          EditLabel.Height = 13
          EditLabel.Caption = 'Setor'
          LabelPosition = lpLeft
          TabOrder = 3
        end
        object edtNomeTerc: TLabeledEdit
          Left = 96
          Top = 57
          Width = 385
          Height = 21
          CharCase = ecUpperCase
          EditLabel.Width = 27
          EditLabel.Height = 13
          EditLabel.Caption = 'Nome'
          LabelPosition = lpLeft
          TabOrder = 0
        end
        object edtCpfTerc: TLabeledEdit
          Left = 96
          Top = 84
          Width = 177
          Height = 21
          CharCase = ecUpperCase
          EditLabel.Width = 22
          EditLabel.Height = 13
          EditLabel.Caption = 'CPF '
          LabelPosition = lpLeft
          MaxLength = 11
          NumbersOnly = True
          TabOrder = 1
          OnExit = edtCpfTercExit
        end
        object edtEmpTerc: TLabeledEdit
          Left = 96
          Top = 111
          Width = 385
          Height = 21
          CharCase = ecUpperCase
          EditLabel.Width = 41
          EditLabel.Height = 13
          EditLabel.Caption = 'Empresa'
          LabelPosition = lpLeft
          TabOrder = 2
        end
        object edtCodTerc: TLabeledEdit
          Left = 96
          Top = 30
          Width = 81
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          EditLabel.Width = 33
          EditLabel.Height = 13
          EditLabel.Caption = 'C'#243'digo'
          LabelPosition = lpLeft
          MaxLength = 10
          ReadOnly = True
          TabOrder = 7
        end
        object edtBarrasTerc: TLabeledEdit
          Left = 96
          Top = 165
          Width = 249
          Height = 21
          CharCase = ecUpperCase
          EditLabel.Width = 57
          EditLabel.Height = 13
          EditLabel.Caption = 'C'#243'd. Barras'
          LabelPosition = lpLeft
          MaxLength = 10
          NumbersOnly = True
          TabOrder = 4
        end
        object edtDataTerc: TLabeledEdit
          Left = 96
          Top = 192
          Width = 137
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          EditLabel.Width = 70
          EditLabel.Height = 13
          EditLabel.Caption = 'Data Cadastro'
          LabelPosition = lpLeft
          ReadOnly = True
          TabOrder = 8
        end
        object edtUltEnt: TLabeledEdit
          Left = 96
          Top = 219
          Width = 137
          Height = 21
          CharCase = ecUpperCase
          Color = clInfoBk
          EditLabel.Width = 70
          EditLabel.Height = 13
          EditLabel.Caption = 'Ultima Entrada'
          LabelPosition = lpLeft
          ReadOnly = True
          TabOrder = 9
        end
        object Panel2: TPanel
          Left = 624
          Top = 20
          Width = 330
          Height = 255
          Caption = 'Foto'
          TabOrder = 10
          object fotoTerc: TImage
            Left = 5
            Top = 10
            Width = 320
            Height = 240
            AutoSize = True
          end
        end
        object btnFoto: TButton
          Left = 534
          Top = 163
          Width = 75
          Height = 25
          Caption = 'Fotografar'
          TabOrder = 11
          OnClick = btnFotoClick
        end
        object btnIncluirTerc: TButton
          Left = 187
          Top = 263
          Width = 75
          Height = 25
          Caption = 'CONFIRMA'
          TabOrder = 5
          OnClick = btnIncluirTercClick
        end
        object btnAlterarTerc: TButton
          Left = 280
          Top = 263
          Width = 162
          Height = 25
          Caption = 'ATUALIZA DADOS'
          TabOrder = 6
          OnClick = btnAlterarTercClick
        end
        object btnLimpa: TButton
          Left = 86
          Top = 263
          Width = 75
          Height = 25
          Caption = 'INCLUI'
          TabOrder = 12
          OnClick = btnLimpaClick
        end
      end
      object GroupBox6: TGroupBox
        Left = 0
        Top = 311
        Width = 993
        Height = 354
        Caption = 'Busca Terceiros'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object dbgTerc: TDBGrid
          Left = 16
          Top = 64
          Width = 961
          Height = 281
          DataSource = dtsTerc
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
          ReadOnly = True
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
          OnCellClick = dbgTercCellClick
          OnTitleClick = dbgTercTitleClick
        end
        object edtBuscaNome: TLabeledEdit
          Left = 16
          Top = 37
          Width = 233
          Height = 21
          CharCase = ecUpperCase
          EditLabel.Width = 27
          EditLabel.Height = 13
          EditLabel.Caption = 'Nome'
          TabOrder = 1
          OnKeyPress = edtBuscaNomeKeyPress
        end
        object edtBuscaCPF: TLabeledEdit
          Left = 280
          Top = 37
          Width = 233
          Height = 21
          CharCase = ecUpperCase
          EditLabel.Width = 19
          EditLabel.Height = 13
          EditLabel.Caption = 'CPF'
          NumbersOnly = True
          TabOrder = 2
          OnKeyPress = edtBuscaCPFKeyPress
        end
        object btnBuscaTerc: TButton
          Left = 560
          Top = 33
          Width = 75
          Height = 25
          Caption = 'Busca'
          TabOrder = 3
          OnClick = btnBuscaTercClick
        end
      end
    end
    object TabSheet4: TTabSheet
      Caption = 'Configura'#231#227'o'
      ImageIndex = 3
      object gbCadastros: TGroupBox
        Left = 528
        Top = 3
        Width = 465
        Height = 582
        Caption = 'Cadastros'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object Label22: TLabel
          Left = 17
          Top = 26
          Width = 20
          Height = 13
          Caption = 'Tipo'
        end
        object DBGrid1: TDBGrid
          Left = 17
          Top = 50
          Width = 433
          Height = 454
          DataSource = dtsCad
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
        end
        object DBNavigator1: TDBNavigator
          Left = 25
          Top = 510
          Width = 427
          Height = 59
          DataSource = dtsCad
          VisibleButtons = [nbInsert, nbDelete, nbEdit, nbPost, nbCancel, nbRefresh, nbApplyUpdates]
          Flat = True
          Ctl3D = True
          ParentCtl3D = False
          TabOrder = 1
        end
        object cbCad: TComboBox
          Left = 43
          Top = 23
          Width = 142
          Height = 21
          CharCase = ecUpperCase
          TabOrder = 2
          OnChange = cbCadChange
          Items.Strings = (
            'EMPRESAS'
            'OPERA'#199#213'ES')
        end
      end
      object GroupBox10: TGroupBox
        Left = 0
        Top = 3
        Width = 522
        Height = 102
        Caption = 'Login Administrador'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object btnAdm: TButton
          Left = 154
          Top = 42
          Width = 75
          Height = 25
          Caption = 'Entra'
          TabOrder = 0
          OnClick = btnAdmClick
        end
        object btnAdmSair: TButton
          Left = 282
          Top = 42
          Width = 75
          Height = 25
          Caption = 'Grava/Sai'
          Enabled = False
          TabOrder = 1
          OnClick = btnAdmSairClick
        end
      end
      object btnImpressora: TButton
        Left = 272
        Top = 168
        Width = 153
        Height = 57
        Caption = 'Impressora'
        Enabled = False
        TabOrder = 2
        OnClick = btnImpressoraClick
      end
      object chkTicket: TCheckBox
        Left = 14
        Top = 121
        Width = 127
        Height = 17
        Caption = 'For'#231'a Imp.Ticket'
        Enabled = False
        TabOrder = 3
      end
      object rdgTipoImp: TRadioGroup
        Left = 13
        Top = 168
        Width = 216
        Height = 89
        Caption = 'Tipo Impressora'
        Enabled = False
        ItemIndex = 0
        Items.Strings = (
          'T'#233'rmica'
          'Matricial'
          'Laser/Jato')
        TabOrder = 4
      end
      object Memo1: TMemo
        Left = 32
        Top = 360
        Width = 441
        Height = 193
        Lines.Strings = (
          'Memo1')
        TabOrder = 5
      end
    end
    object TabSheet1: TTabSheet
      Caption = 'Ajuda'
      ImageIndex = 5
      object Memo2: TMemo
        Left = 24
        Top = 3
        Width = 713
        Height = 441
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        Lines.Strings = (
          'Condi'#231#227'o para TERCEIROS'
          ''
          'Interna :'
          
            'qMov.SQL.Add('#39' AND (((PLACA1 LIKE '#39'+quotedstr('#39'0%'#39')+'#39' OR PLACA1 ' +
            'LIKE '#39'+quotedstr('#39'Z%'#39')+'#39') AND '
          'TMOV<>'#39'+quotedstr('#39'MOR'#39')+'#39')'#39');'
          
            'qMov.SQL.Add('#39' OR TMOV IN ('#39'+quotedstr('#39'VIS'#39')+'#39','#39'+quotedstr('#39'TER' +
            #39')+'#39','#39'+quotedstr('#39'CAS'#39')+'#39'))'#39');'
          ''
          'SELECT CODIGO, TMOV, PLACA1, NOME'
          ' FROM PRT_MOV  '
          ' WHERE DATASAI IS NULL'
          ' AND (((PLACA1 LIKE '#39'0%'#39' OR PLACA1 LIKE '#39'Z%'#39') AND TMOV<>'#39'MOR'#39')'
          ' OR TMOV IN ('#39'VIS'#39','#39'TER'#39','#39'CAS'#39'))'
          ' ORDER BY CODIGO DESC'
          ''
          '======================='
          ''
          'NVE = Nosso ve'#237'culo (qualquer)'
          'FUN = Ve'#237'culo de funcion'#225'rio'
          'MOR = Morador'
          ''
          'VIS = Visitantes.'
          'TER = Funcion'#225'rios de empreiteiras (Terceiros)'
          'CAS = Descarga de Casca'
          ''
          'CAR = Carregamento (expedi'#231#227'o)'
          'MPR = Mat'#233'ria Prima (Vai para fila)'
          'ENT = Entregas gerais (N'#227'o vai para fila)'
          ''
          '============================='
          ''
          'S'#227'o considerados TERCEIROS'
          
            'Movimentos TER, VIS ou placas que comecem com 0 ou Z, desde que ' +
            'n'#227'o MOR.')
        ParentFont = False
        ReadOnly = True
        ScrollBars = ssVertical
        TabOrder = 0
      end
    end
  end
  object btnTroca: TButton
    Left = 901
    Top = 22
    Width = 76
    Height = 21
    Caption = 'Trocar'
    TabOrder = 1
    OnClick = btnTrocaClick
  end
  object BancoHTTEC: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=ppmdrax;Persist Security Info=True;' +
      'User ID=sa;Initial Catalog=HTTEC;Data Source=HTSQL2014\SQL2014;U' +
      'se Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;' +
      'Workstation ID=CLW1480;Use Encryption for Data=False;Tag with co' +
      'lumn collation when possible=False'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 576
    Top = 536
  end
  object qMOV: TADOQuery
    Connection = BancoHTTEC
    CursorType = ctStatic
    AfterScroll = qMOVAfterScroll
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM PRT_MOV WHERE DATASAI IS NULL '
      'OR DATASAI='#39' '#39' ORDER BY CODIGO')
    Left = 120
    Top = 416
  end
  object dtsMOV: TDataSource
    DataSet = qMOV
    Left = 184
    Top = 416
  end
  object qAux: TADOQuery
    Connection = BancoHTTEC
    Parameters = <>
    Left = 120
    Top = 368
  end
  object qCarga: TADOQuery
    Connection = BancoHTTEC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM PRT_MOV WHERE TMOV='#39'CAR'#39
      ' AND DATASAI IS NULL'
      ' AND ORDEM IS NOT NULL '
      'AND CARONA IS NULL '
      'ORDER BY ORDEM')
    Left = 120
    Top = 512
    object qCargaCODIGO: TAutoIncField
      DisplayWidth = 7
      FieldName = 'CODIGO'
      ReadOnly = True
    end
    object qCargaPLACA1: TStringField
      FieldName = 'PLACA1'
      FixedChar = True
      Size = 7
    end
    object qCargaPLACA2: TStringField
      FieldName = 'PLACA2'
      FixedChar = True
      Size = 7
    end
    object qCargaPLACA3: TStringField
      FieldName = 'PLACA3'
      FixedChar = True
      Size = 7
    end
    object qCargaNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
    end
    object qCargaDATAENT: TDateTimeField
      FieldName = 'DATAENT'
    end
    object qCargaPORTENT: TStringField
      FieldName = 'PORTENT'
      FixedChar = True
      Size = 10
    end
    object qCargaEMPRESA: TStringField
      FieldName = 'EMPRESA'
      FixedChar = True
      Size = 3
    end
    object qCargaPRODUTO: TStringField
      FieldName = 'PRODUTO'
      FixedChar = True
    end
    object qCargaEMPOPE: TStringField
      DisplayLabel = 'DESTINO'
      FieldName = 'EMPOPE'
      FixedChar = True
    end
    object qCargaORDEM: TIntegerField
      DisplayWidth = 8
      FieldName = 'ORDEM'
    end
    object qCargaLIBERA: TIntegerField
      FieldName = 'LIBERA'
    end
  end
  object dtsCarga: TDataSource
    DataSet = qCarga
    Left = 184
    Top = 512
  end
  object dtsDesc: TDataSource
    DataSet = qDesc
    Left = 184
    Top = 560
  end
  object qDesc: TADOQuery
    Connection = BancoHTTEC
    CursorType = ctStatic
    AfterOpen = qDescAfterOpen
    Parameters = <>
    SQL.Strings = (
      'SELECT DATEDIFF(MINUTE, DATAENT, DATASAI) AS TEMPO, * '
      ' FROM PRT_MOV WHERE TMOV='#39'DES'#39
      ' AND DATASAI IS NULL'
      ' AND ORDEM IS NOT NULL '
      ' AND CARONA IS NULL '
      ' ORDER BY ORDEM')
    Left = 120
    Top = 560
    object qDescCODIGO: TAutoIncField
      DisplayWidth = 7
      FieldName = 'CODIGO'
      ReadOnly = True
    end
    object qDescPLACA1: TStringField
      FieldName = 'PLACA1'
      FixedChar = True
      Size = 7
    end
    object qDescPLACA2: TStringField
      FieldName = 'PLACA2'
      FixedChar = True
      Size = 7
    end
    object qDescPLACA3: TStringField
      FieldName = 'PLACA3'
      FixedChar = True
      Size = 7
    end
    object qDescNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
    end
    object qDescDATAENT: TDateTimeField
      FieldName = 'DATAENT'
    end
    object qDescPORTENT: TStringField
      FieldName = 'PORTENT'
      FixedChar = True
      Size = 10
    end
    object qDescEMPRESA: TStringField
      FieldName = 'EMPRESA'
      FixedChar = True
      Size = 3
    end
    object qDescPRODUTO: TStringField
      FieldName = 'PRODUTO'
      FixedChar = True
    end
    object qDescEMPOPE: TStringField
      DisplayLabel = 'ORIGEM'
      FieldName = 'EMPOPE'
      FixedChar = True
    end
    object qDescPESO: TIntegerField
      FieldName = 'PESO'
    end
    object qDescORDEM: TIntegerField
      DisplayWidth = 8
      FieldName = 'ORDEM'
    end
    object qDescLIBERA: TIntegerField
      FieldName = 'LIBERA'
    end
    object qDescDESTINO: TStringField
      DisplayLabel = 'ORIGEM/DESTINO'
      FieldName = 'DESTINO'
      FixedChar = True
    end
    object qDescTEMPO: TIntegerField
      FieldName = 'TEMPO'
      ReadOnly = True
    end
  end
  object qTerc: TADOQuery
    Connection = BancoHTTEC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM PRT_TERC ORDER BY NOME')
    Left = 120
    Top = 464
  end
  object dtsTerc: TDataSource
    DataSet = qTerc
    Left = 184
    Top = 464
  end
  object dtsBusca: TDataSource
    DataSet = qBusca
    Left = 184
    Top = 608
  end
  object qBusca: TADOQuery
    Connection = BancoHTTEC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *,  '
      ' DATEDIFF(MINUTE, DATANOTA, DATAENT)  AS MINUTOS'
      ' FROM PRT_MOV '
      ' WHERE DATAENT>='#39'20141101'#39' '
      ' AND EMPOPE LIKE '#39'LINEU%'#39)
    Left = 120
    Top = 608
  end
  object qCad: TADOQuery
    Connection = BancoHTTEC
    CursorType = ctStatic
    Parameters = <>
    Left = 120
    Top = 656
  end
  object dtsCad: TDataSource
    DataSet = qCad
    Left = 184
    Top = 656
  end
  object BancoProducao: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=WTHT888@;Persist Security Info=True' +
      ';User ID=sa;Initial Catalog=P12125;Data Source=HTDBSRV\SQL2017;U' +
      'se Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;' +
      'Workstation ID=HT5027;Use Encryption for Data=False;Tag with col' +
      'umn collation when possible=False'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 344
    Top = 528
  end
  object qBalanca: TADOQuery
    Connection = BancoProducao
    Parameters = <>
    Left = 72
    Top = 296
  end
  object frxReport: TfrxReport
    Version = '4.13.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41148.592282002300000000
    ReportOptions.LastChange = 42214.447146759260000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 560
    Top = 240
    Datasets = <
      item
        DataSet = frxDtsBusca
        DataSetName = 'frxDtsBusca'
      end>
    Variables = <
      item
        Name = ' ht'
        Value = Null
      end
      item
        Name = 'tipomov'
        Value = Null
      end
      item
        Name = 'dataini'
        Value = Null
      end
      item
        Name = 'datafim'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        Height = 76.472480000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Left = 298.582870000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'HT NUTRI')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 207.874150000000000000
          Top = 22.677180000000000000
          Width = 287.244280000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsUnderline]
          HAlign = haCenter
          Memo.UTF8W = (
            'Relat'#243'rio de Movimento da Portaria.')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Top = 76.472480000000000000
          Width = 718.110700000000000000
          ShowHint = False
          Diagonal = True
        end
        object Picture1: TfrxPictureView
          Left = 15.118120000000000000
          Top = 3.779530000000000000
          Width = 117.165430000000000000
          Height = 68.031540000000000000
          ShowHint = False
          Picture.Data = {
            0A544A504547496D61676590290000FFD8FFE000104A46494600010101006000
            600000FFDB0043000302020302020303030304030304050805050404050A0707
            06080C0A0C0C0B0A0B0B0D0E12100D0E110E0B0B1016101113141515150C0F17
            1816141812141514FFDB00430103040405040509050509140D0B0D1414141414
            1414141414141414141414141414141414141414141414141414141414141414
            14141414141414141414141414FFC0001108010100AE03012200021101031101
            FFC4001F0000010501010101010100000000000000000102030405060708090A
            0BFFC400B5100002010303020403050504040000017D01020300041105122131
            410613516107227114328191A1082342B1C11552D1F02433627282090A161718
            191A25262728292A3435363738393A434445464748494A535455565758595A63
            6465666768696A737475767778797A838485868788898A92939495969798999A
            A2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6
            D7D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FAFFC4001F01000301
            01010101010101010000000000000102030405060708090A0BFFC400B5110002
            0102040403040705040400010277000102031104052131061241510761711322
            328108144291A1B1C109233352F0156272D10A162434E125F11718191A262728
            292A35363738393A434445464748494A535455565758595A636465666768696A
            737475767778797A82838485868788898A92939495969798999AA2A3A4A5A6A7
            A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3
            E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00F81B
            55D56F7FB4EF3FD327FF005CFF00F2D5BFBC7DEAAFF6ADEFFCFE5C7FDFD6FF00
            1A355FF90A5E7FD767FF00D08D55AC8E82D7F6ADEFFCFE5C7FDFD6FF001A3FB5
            6F7FE7F2E3FEFEB7F8D55A2802D7F6ADEFFCFE5C7FDFD6FF001A3FB56F7FE7F2
            E3FEFEB7F8D3E0D0F52BAB692E21D3EEA68234323CB1C2CCAAA0649240C00077
            AA54934F602D7F6ADEFF00CFE5C7FDFD6FF1A3FB56F7FE7F2E3FEFEB7F8D55A2
            9816BFB56F7FE7F2E3FEFEB7F8D1FDAB7BFF003F971FF7F5BFC6AAD14016BFB5
            6F7FE7F2E3FEFEB7F8D1FDAB7BFF003F971FF7F5BFC6AAD14016BFB56F7FE7F2
            E3FEFEB7F8D1FDAB7BFF003F971FF7F5BFC6AAD14016BFB56F7FE7F2E3FEFEB7
            F8D1FDAB7BFF003F971FF7F5BFC6AAD14016BFB56F7FE7F2E3FEFEB7F8D1FDAB
            7BFF003F971FF7F5BFC6AAD14016BFB56F7FE7F2E3FEFEB7F8D1FDAB7BFF003F
            971FF7F5BFC6AAD14016BFB56F7FE7F2E3FEFEB7F8D496FAA5E973FE993F4FF9
            EADFE3546A5B7FBE7E94D0992EABFF00214BCFFAECFF00FA11AEF7E0D6B5F0E3
            47BBD48FC41D12F75847117D88DA3305888DDBF7812267394C75E87A5705AAFF
            00C852F3FEBB3FFE846AAD63520AA41C1B6AFDB465C65CAEF63EE8F86FA8FECF
            FE2CBE86C746D27455D464204769AA597EF1CF60A650431F6049AF70D3FC27A2
            6918FB0E8DA7D963A7D9ED523C7E42BF2A6295E095248DDA391086575382A474
            20FAD7EA8F82B55975DF06E83A94E7335E584170E7D59E3563FA9AF8ACD708F0
            BCB28CDB4FBB3DBC255F6B74E2958CAF8C3FF2497C6BFF00605BDFFD10F5F983
            5FA7DF187FE492F8D7FEC0B7BFFA21EBF306BD2C87F853F5FD0E6C7FC510A28A
            2BEA0F2C2BF413F66DF07681A97C12F0BDCDDE89A6DD5C4914A5E69AD23776FD
            F48392464F15F9F75FA37FB307FC908F09FF00D7197FF47C95F3B9DB71C3C5A7
            D7F467A38149D477EDFE45AF8AFE08F0EDA7C2DF18CF0681A5C3345A35E3A491
            D9C6AC8C207208217820F7AF813E145A477FF147C1F6D34693432EB168924722
            86565332E4107A82335FA2BF17FF00E492F8DBFEC097BFFA21EBF3E3E0747E6F
            C62F062F5FF89ADBB7E4E0FF004AE4CA652786ACDBFEAC6B8B4BDAC3FAEA7E8B
            1F01785D5493E1CD20003249B18B8FFC76B8BD57C5BF06F459DA0BCBBF094732
            9C34691C0ECA7D0850715E37FB6BFC52BFB3BDB0F0569D72F6D6D25B8BBD40C4
            D832EE6212327D06D2C477CAFA57C935960B2B962292AB52A357D922EB629539
            38463B1FA15FF0B27E087FCFE785FF00F00D3FF88AEFAC3C1FE10D4EC6DEF2D7
            41D1E7B5B88D668A55B18B0E8C32A47CBD0820D7E5BD7EA3FC31FF00926BE13F
            FB045A7FE894AE7CCB06B0518CA136EFDD9786ADED9B524B41BAA784FC1DA2E9
            B757F7DA168D6D676B134D34CF6316D44519663F2F4005709FF0B27E087FCFE7
            85FF00F00D3FF88AEC7E33FF00C922F1A7FD81AEFF00F44B57E6253CB704B1B0
            94A736ACFA30C4D6F63249451FA39A478A3E0EEBB3AC16373E129A7738588C70
            2331F4018027F0AECC7807C31D47873483FF006E317FF135F9615F5D7EC53F15
            351D4AEAFF00C17A95D3DD410DBFDAEC1A562CD12AB0578C13FC3F32903B61BD
            6B7C6E593C3D27569D46EDBA6451C52A9251944F98FE205B25978F3C496F1A2C
            71C5A95CC6A8A3014095800076158D6FF7CFD2BA6F8B51F93F153C649FDDD66F
            07FE477AE66DFEF9FA57D75277845F923C89EEC9755FF90A5E7FD767FF00D08D
            55AB5AAFFC852F3FEBB3FF00E846AAD684857EA27C2AFF00925FE0FF00FB03D9
            FF00E884AFCBBAFD44F855FF0024BFC1FF00F607B3FF00D1095F2D9F7F0E9FAB
            3D4C07C5221F8C3FF2497C6BFF00605BDFFD10F5F9835FA7DF187FE492F8D7FE
            C0B7BFFA21EBF3069E43FC29FAFE818FF8A21451457D41E5857E8DFECC1FF242
            3C27FF005C65FF00D1F257E7257E8DFECC1FF2423C27FF005C65FF00D1F257CE
            679FEEF1F5FD19E9603F88FD3F54749F17FF00E492F8DBFEC097BFFA21EBF357
            C2BE24BCF07F88F4FD6EC3CB37B6332CF179CBB9370E991919AFD2AF8BFF00F2
            497C6DFF00604BDFFD10F5F9815864694A9544F6BFE85E39B538B4747F107C7D
            AAFC4BF134FAEEB26137D32246C204D8802A8030327D2B9CA28AFA78C6308A8C
            55923CB6DC9DD857EA3FC31FF926BE13FF00B045A7FE894AFCB8AFD47F863FF2
            4D7C27FF00608B4FFD1295F339F7F0E9FAB3D3C07C5229FC67FF009245E34FFB
            035DFF00E896AFCC4AFD3BF8CFFF00248BC69FF606BBFF00D12D5F9894F21FE1
            CFD7F4163FE38FA05757F0CBE246A5F0ABC529AF69505ADC5DA44F0F9778ACD1
            95618390ACA7F5AE528AFA59C23522E32574CF3537177469F89FC413F8AFC49A
            A6B5751C515CEA17325D4A90821159D8B10A0927193DC9AA36FF007CFD2A2A96
            DFEF9FA554528AB21377D592EABFF214BCFF00AECFFF00A11AAB56B55FF90A5E
            7FD767FF00D08D55A6015FA89F0ABFE497F83FFEC0F67FFA212BF2EEBF513E15
            7FC92FF07FFD81ECFF00F44257CB67DFC3A7EACF5301F1489FE2368F75E21F87
            DE26D2EC6312DEDEE99736D0465828691E2655193C0E48E4D7C31FF0C8BF143F
            E80507FE07C1FF00C5D7DE1E34D7DFC29E0ED775A8E15B87D36C67BC5859B687
            31C6CE149ED9C62BE51FF86F2D57FE851B3FFC0C7FFE26BCECB278C8C25F568A
            6AFADFFE1D1D38A545B5ED5B479EFF00C322FC50FF00A0141FF81F07FF001747
            FC322FC50FFA0141FF0081F07FF175E85FF0DE5AAFFD0A367FF818FF00FC4D1F
            F0DE5AAFFD0A367FF818FF00FC4D7B3ED735FF009F71FEBE67172E17F99FF5F2
            3CF7FE1917E287FD00A0FF00C0F83FF8BAFB3BE06785752F04FC29F0FE89ABC0
            2DF51B48E459A257570A4CAEC395241E08E95F39FF00C3796ABFF428D9FF00E0
            63FF00F135F4DFC29F1B4BF11BE1F68FE239AD52CA5BE4766811CB84DB232704
            819FBB9FC6BC9CCA78D9524B131495FA77FBD9D7865454DFB36DBB0DF8BFFF00
            2497C6DFF604BDFF00D10F5F9815FA7FF17FFE492F8DBFEC097BFF00A21EBF30
            2BBF21FE1D4F530C7FC510A28A2BEA0F2C2BF51FE18FFC935F09FF00D822D3FF
            0044A57E5C57EA3FC31FF926BE13FF00B045A7FE894AF96CFBF874FD59EA603E
            2914FE33FF00C922F1A7FD81AEFF00F44B57E6257E9DFC67FF009245E34FFB03
            5DFF00E896AFCC4A790FF0E7EBFA0B1FF1C7D028A28AFA83CC0A96DFEF9FA545
            52DBFDF3F4A684C9755FF90A5E7FD767FF00D08D55AB5AAFFC852F3FEBB3FF00
            E846AAD21857EA27C2AFF925FE0FFF00B03D9FFE884AFCBBAFD44F855FF24BFC
            1FFF00607B3FFD1095F2D9F7F0E9FAB3D4C07C5221F8C3FF002497C6BFF605BD
            FF00D10F5F9835FA7DF187FE492F8D7FEC0B7BFF00A21EBF3069E43FC29FAFE8
            18FF008A21451457D41E5857E8DFECC1FF002423C27FF5C65FFD1F257E7257E8
            DFECC1FF002423C27FF5C65FFD1F257CE679FEEF1F5FD19E9603F88FD3F54749
            F17FFE492F8DBFEC097BFF00A21EBF302BF4FF00E2FF00FC925F1B7FD812F7FF
            00443D7E6056590FF0EA7A958FF8A21451457D41E5857EA3FC31FF00926BE13F
            FB045A7FE894AFCB8AFD47F863FF0024D7C27FF608B4FF00D1295F2D9F7F0E9F
            AB3D4C07C5229FC67FF9245E34FF00B035DFFE896AFCC4AFD3BF8CFF00F248BC
            69FF00606BBFFD12D5F9894F21FE1CFD7F4163FE38FA0514515F50798152DBFD
            F3F4A8AA5B7FBE7E94D0992EABFF00214BCFFAECFF00FA11AAB56B55FF0090A5
            E7FD767FFD08D55A430AFD44F855FF0024BFC1FF00F607B3FF00D1095F9775FA
            89F0ABFE497F83FF00EC0F67FF00A212BE5B3EFE1D3F567A980F8A443F187FE4
            92F8D7FEC0B7BFFA21EBF306BF4FBE30FF00C925F1AFFD816F7FF443D7E60D3C
            87F853F5FD031FF14428A28AFA83CB0AFD1BFD983FE484784FFEB8CBFF00A3E4
            AFCE4AFD1BFD983FE484784FFEB8CBFF00A3E4AF9CCF3FDDE3EBFA33D2C07F11
            FA7EA8E93E2FFF00C925F1B7FD812F7FF443D7E6057E9FFC5FFF00924BE36FFB
            025EFF00E887AFCC0ACB21FE1D4F52B1FF0014428A28AFA83CB0AFD47F863FF2
            4D7C27FF00608B4FFD1295F9715FA8FF000C7FE49AF84FFEC1169FFA252BE5B3
            EFE1D3F567A980F8A453F8CFFF00248BC69FF606BBFF00D12D5F9895FA77F19F
            FE49178D3FEC0D77FF00A25ABF3129E43FC39FAFE82C7FC71F40A28A2BEA0F30
            2A5B7FBE7E95154B6FF7CFD29A1325D57FE42979FF005D9FFF00423556AD6ABF
            F214BCFF00AECFFF00A11AAB48615F57784BF6D8D3FC33E14D17477F0A5CCEFA
            7D94368655BC501CC71AAEE036719C66BE59BAD3AEACA1B596E2DE4862BA8FCD
            81DD4812A6E2BB94F71B9587D41AAF5C75F0D471692AAAE97F5D0DA9D59D2778
            9F55F8D3F6D4B0F15F83F5CD113C2B736EFA958CF66B335E2B043246C9B88D9C
            E339C57CA94F82096EA78E186379A691822471A966662700003A927B56E6B3F0
            F7C53E1DB16BDD57C35ABE9966A429B8BCB09628C13D06E650326950C3D0C22E
            4A7A5FCFFCC2752A56D65AD8C0A2B5F41F076BFE2A599B45D0F51D6160204A6C
            2D249C464E71BB6838CE0F5F4354F56D1EFF0041BF96C753B2B8D3AF62C7996D
            77134522640232AC0119041FA115D7CD16F96FA9959DAE54AFA63E157ED7B63F
            0E3E1FE91E1C97C35717D25823A9B84BB540FBA467E854E3EF63F0AF99EB6B42
            F04788FC516F24FA3681AA6AF046DB1E5B1B3926556C6704AA900E0F4AE6C4D0
            A388872D7D979D8D29549D395E1B9F48F8CFF6D5B0F15783F5DD113C2B736EFA
            9584F66B335E2B08CC91B26E236738DD9C57CA95B567E08F116A3ABDCE9569A0
            6A973AA5A8DD3D9436723CD10C819740B95E48EA3B8AD3FF008543E3BFFA12BC
            45FF0082A9FF00F88ACA852C361138D3695FCFFCCAA93A95B596A7254575BFF0
            A87C77FF00425788BFF0553FFF001154759F87DE29F0E589BDD5BC35ABE99661
            829B8BCB19618C13D06E650326BAD55A6DD9497DE65CB25D0C0AFABFC2BFB6D6
            9FE1CF0BE8FA4BF852E676B0B386D4CAB78A039440B9C6CE338CD7CE7A67C35F
            176B76115F69DE16D6AFECA604C7736BA7CD246E01C12ACAA41E411C7A55AFF8
            543E3BFF00A12BC45FF82A9FFF0088AE4C4D2C362528D669DBCEDFA9B539D5A5
            AC3F23DF3C6FFB695878BBC1BAE6869E16B9B67D46CA6B4599AF15821742BB88
            D9CE335F2B56F6AFE00F13F87EDCDC6A9E1CD5F4D807596EEC658947E2CA0560
            D5E1B0F430F16A86CFCEE4D5A93A8EF30A2BA0D1FE1E78ABC436097BA5F86758
            D4AC9C90B7167612CB1B10704065520E0F15832C4F0C8F1C88D1C884AB230C15
            23A822BAD4A326D27B1959A1B52DBFDF3F4A8AA5B7FBE7E9568964BAAFFC852F
            3FEBB3FF00E846AAD5AD57FE42979FF5D9FF00F42355690CFB87E1A7C25D1BE2
            EFECC3E17D33534F2AE638EE1AD2F914192DDFED12723D54F195E87D88047C89
            F10FE1E6B3F0C7C4B71A2EB76FE54F1FCD1CABCC73C7D9D0F707F31C83822BEF
            1FD96F8F80BE14FF00AE73FF00E944B54AEED7C19FB58FC37CA37957311215F0
            0DCE9D718E8477538E9D187A11C7C650C754C2E22AA92BD3E677F2BB67B33A11
            AB4E36F8ACBE67C23E05FF0091DFC3DFF611B7FF00D1AB5F717ED8FF00F2442F
            BFEBF2DFFF0043AF912EFE1CEB5F0BFE2E68BA2EB56FE5CC9A8DBB453264C73C
            7E6AE1D0F707F30783CD7D77FB63FF00C910BEFF00AFCB7FFD0EBB71D38CF178
            6945DD37FAA31A09C69544CF3FFD82BFE41FE34FFAEB69FCA5AF1DFDAC3FE4BF
            78A3FEDD7FF4961AF62FD82BFE41FE34FF00AEB69FCA5AF1DFDAC3FE4BF78A3F
            EDD7FF004961AAA1FF00235ABFE1FF00E442A7FBA47D7FCCF23AFB5BF614FF00
            910BC45FF6131FFA292BE29AFB5BF614FF00910BC45FF6131FFA292BA738FF00
            7497AAFCCC707FC6470B07C5CD2BE0EFED33F10755D5AD2F2EE0B9DF6CA964A8
            583168DB277328C614D7B6FC32FDA8BC37F153C570E81A6699AADADDCB1BCA24
            BB48C200A327EEB93FA57C75FB437FC96CF187FD7F37F215D57EC73FF25BEC3F
            EBD2E3FF0040AE5C46068D4C2FB792F79417E08D69D79C6AFB35B5FF0053EB3F
            8BFF001EF43F83171A5C3ABD8EA178DA8248F19B24460A10A839DCCBFDE1D2BE
            77F8F7FB50786FE2AFC3D9B40D334DD52D6E9EE229849769184C29C9FBAE4E7F
            0AD2FDBD3FE42DE0DFFAE175FF00A1455F2A54E5980A12A54F10D7BDBEFD9958
            9AF3539535B1FA37FB3236CF80FE146F48253FF91A4AE0BFE1B9FC17FF00404D
            7BFEFD43FF00C76BBBFD99FF00E482785BFEBDE6FF00D1D257E731EB5CB84C1D
            1C5D7AFED7A3FD59AD6AD3A34E1CBD57F91FA17F0F3F6A5F04FC4BD6A2D16117
            BA65FDCFC90C3A9448AB39C7DD56566193E8719E8335E1FF00B607C11D37C1ED
            69E2ED02D52CACAF27FB3DEDA42B88D2520B2BA81F7436181038C81EB5E3FF00
            053C15ACF8D3E2368516936D338B7BD86E27BA453B2DD11C31766E830071EA70
            075AFADFF6D2D62D6C7E0F8B29597ED37D7D0A409DFE5CBB37D0018FF810F5AD
            1D28E071D4E1877A4B74473BAF424EA2DB666A7EC81FF242F47FFAF8B9FF00D1
            CD5F05F89BFE463D57FEBEE5FF00D0CD7DE9FB207FC90BD1FF00EBE2E7FF0047
            357C17E26FF918F55FFAFB97FF004335D7977FBDE27D7F566588FE0D3F4FF233
            6A5B7FBE7E95154B6FF7CFD2BE8D1E6B25D57FE42979FF005D9FFF00423556AD
            6ABFF214BCFF00AECFFF00A11AAB4867E8BFECB7FF002413C29FF5CE7FFD2896
            BE16F875F12F5AF857E2C5D67469B6B062B3DB393E55C479E51C7F23D41E457D
            D3FB2DFF00C904F0A7FD739FFF004A25AFCEA9BFD749FEF1FE75F319742352BE
            2632574DFEACF4F12DC6149AEDFA23F45746D43C19FB4D783B4ED4553FD26C2E
            23B809902E6C2E1486C67FBA76FD187B8E31BF6C7FF92217DFF5F96FFF00A1D7
            C55F0DFE246B3F0B7C4D0EB3A34FB245F966B77C98EE23CF28E3B8F7EA0F22BE
            A3F8E5F15745F8B7FB355D6ABA4C9B255BCB65BAB29187996D26EFBADEA3D1BA
            11EF90396A606785C5527177A7CCADE5766D1AF1AB4A49FC56FBCC9FD82AFA20
            7C676458099BEC932AF72A3CD04FE04AFE75E73FB6368173A57C6ABEBF95185B
            EA96F04F0BE383B63589867D418FF51EB5C3FC1BF89F75F093C7369AE408D716
            D8305E5B29C79D0B11B80F704061EEA3B57DD9AAE8DE03FDA53C1503B491EA96
            59DF15C5BBECB9B472391EA8DEAAC3070383C574E2252C063BEB325784959F96
            DFE4654D2AF43D927AA3F36EBEEAFD89BC3F73A57C2ABBBEB88DA35D4B507960
            DC31BA35554DDFF7D2B8FC2A0D17F620F0669FA9A5C5EEA5AA6A76C8DB85A48E
            91AB7B332A8247D08AE83E387C73D0BE0B7859B46D15AD9BC41E4082CB4EB603
            6DA2E301DC0E1428E8A793C76C9196371B1C7C561B0C9B6D95428BC3B756ABB5
            8F8DFE3BDF45A8FC63F184D0B068FF00B4A58C30E84A9DA7F506BB3FD8E7FE4B
            7D87FD7A5C7FE815E2734CF712BCB2BB4923B16676392C4F24935ED9FB1CFF00
            C96FB0FF00AF4B8FFD02BDBC543D9E0A70ED1B7E071527CD593F33BDFDBD3FE4
            2DE0DFFAE175FF00A1455E3DFB3B78B346F047C57D2F57D7EE56D34B8639D649
            5A269402D132AFCAA093C91DABD87F6F4FF90B7837FEB85D7FE85157CA95CD97
            D3557011A6F669AFC59AE224E388725D2C7EABF85FC49A578B3C3D69AC68B702
            E74AB952D0CCB1B46180620FCAC011C83D4579AAFED3DF08DDC28F11400938E7
            4DB903F3F2AAE7ECCFFF002413C2DFF5EF37FE8E92BF398F5AF0B059752C455A
            B0937EEBB2FC7CBC8EEAD889538C2492D4FD51F136B53E85E11BFD5747D346B5
            3416E6E20B2B79027DA0019C2B007A8E4601CF6EB5F9C3F153E2BEB9F16FC45F
            DA7ACC8A8910296D670E4456E99E8A0F527B93C9FA0007D3DFB1CFC66FEDED23
            FE108D5A7CEA1A7C65F4F91CF32C03AC7F54EDFECFFBB5E6DFB5C7C13FF842BC
            427C57A45BEDD0F5494FDA238C7CB6D70793F457E48F4391C715D59742183C54
            A8565EF747DD7FC1FF0080658893AD495483D3AA3DFBF640FF009217A3FF00D7
            C5CFFE8E6AF82FC4DFF231EABFF5F72FFE866BEF4FD903FE485E8FFF005F173F
            FA39ABE0BF137FC8C7AAFF00D7DCBFFA19AECCBBFDEF13EBFAB31C47F069FA7F
            919B52DBFDF3F4A8AA5B7FBE7E95F468F3592EABFF00214BCFFAECFF00FA11AA
            B56B55FF0090A5E7FD767FFD08D55A4335ACBC5DAEE9B6A96D69AD6A16B6F1E7
            64305D4888B9393800E0724D64F5A28A9492D90EEC2A58AEA68619A18E5748A6
            00488AC42B8072323BE08CD454531055ED1B5ED4FC3B762EB4AD46EF4CB9031E
            759CCD13FE6A41AA3450D26ACC363B3BCF8CFE3CBFB636F3F8C35A7848C1517D
            22E47A1C1E7F1AE36491A5767762EEC72CCC7249F5349454461087C29229C9CB
            761562C352BBD2AE45C595D4D677001025B790A3807A8C839AAF455EE497753D
            7352D6DA36D4750BABF68C1086EA6690AE7AE37138E82A951450925A2035ACFC
            5DAEE9F6A96D6BAD6A36D6C830B0C37522228EBC00702B268A292496C87726B3
            BDB8D3AE52E6D2796D6E23394961728EBDB8239157EFBC59AE6A76AF6D79ACEA
            1776EF8DD0CF74EE8D8391904E3A8ACAA28714DDDA0B9A961E2BD6F4BB65B7B2
            D62FECEDD49222B7BA74419EBC038ACC77691D9DD8B3B1C9663924FAD2514249
            6A9082A5B7FBE7E95154B6FF007CFD2AD0992EABFF00214BCFFAECFF00FA11AA
            B56B55FF0090A5E7FD767FFD08D55A430A2BEE2FD927F67DF87FF13BE0C45A9F
            897C3B1EA3A81BE9E2FB48B89A27DA36E0651D7A66BD3EEFF619F84B72731E91
            7D6BED0EA129FF00D089AFCA71DE2465197632AE0B110A9CD4E4E2DA516B4EDE
            F5FF0003E82964989AD4A3560D59ABF5FF0023F33A8AFD227FD81FE1731E06B4
            BEC2F87F54A745FB05FC2C8C82D16B127B35F7F828AE77E28E416DAA7FE02BFC
            CBFEC1C6797DFF00F00FCDBA2BF4E2CFF622F8456A4193C3F73758FF009EDA8D
            C0FF00D05C5749A6FECB3F0A349C791E08D35F1D3ED3BE7FFD18CD9AE2ABE2BE
            4D1FE1D1A8FE515FFB71AC787F12F79457DFFE47E51D6C68BE0DD7FC4840D234
            3D4B5427A0B2B4926CFF00DF20D7EBAE91F0DBC23E1F20E99E16D174E23A1B5D
            3E28CFE61457440050001803B0AF0711E2EC76C360FF00F029FE8A3FA9D70E1C
            7F6EA7DCBFE09F957E1FFD93FE2BF88D93C8F06DEDAA31197D4192D828F52246
            07F219AF49D17FE09E7E3FBD0ADA8EB1A169A87AAACD2CD20FC0201FF8F57E86
            515F278AF14F3BADFC18C29AF24DBFC5B5F81E853C830B1F89B7F3FF0023E29D
            2FFE09BCA02B6A5E3B24F78ED74CC7FE3CD2FF004AE9ACBFE09D5E0A8C0FB5F8
            975E9CFF00D313047FCE36AFAC28AF9BADC7BC4959FBD8B6BD1457E513B63946
            0A3FF2EFF17FE67CCF07FC13F3E19C406FBCF10CDEEF7910FE510A9FFE1817E1
            7E31BB5BFAFDB97FF88AFA468AE07C63C40F578C9FDE6DFD9B83FF009F4BEE3E
            64B8FF00827CFC35981D9A8788A0FF0072F213FCE13589A87FC139FC27203F62
            F156B36E7B7DA238A5FE4AB5F5B515BD3E36E22A6EF1C64BE767F9A643CAF052
            DE9A3E1CD5FF00E09C17F18274BF1C5B5C1EC979A7B45FF8F2C8DFCABC07E37F
            ECF7E22F80B71A547AEDDE9D789A9F9A6DE4D3E4761FBBD9BB7064523FD62FAF
            7AFD61AF897FE0A49FEB3E1EFD350FFDB6AFD2F82F8DB3ACD339A380C6D45384
            F9AFEEA4F48C9AD525D51E266795E170F86956A51B356EAFBAEE7C5352DBFDF3
            F4A8AA5B7FBE7E95FD2E8F8664BAAFFC852F3FEBB3FF00E846AAD5AD57FE4297
            9FF5D9FF00F42355690CFD25FD82FF00E481C3FF00612B9FE6B5F45D7C15FB2E
            FED67E0EF841F0DE3F0D6BD67ABB5D2DDCB71F68B4823922DAF8C0E640D9E3D2
            BDE2C7F6E4F849778F3759BDB2CFFCF7D3A638FF00BE15ABF8EB8A78673AAD9C
            E2B114B093942536D3516EEAFE573F49C063B0B1C35384AA24D25D4F7DA2BC72
            DFF6BFF84174014F19C0B9FF009E967729FF00A1462AC37ED63F095464F8D6CB
            F08A63FF00B257C5BE1ECE13B3C1D4FF00C025FE47A9F5CC37FCFC8FDE8F5BA2
            BC5EEBF6C7F83F69F7BC60921F48AC2E9FF9458AC0D47F6EFF00855641BC9BBD
            52FF001D05BD830CFF00DF656BA29F0BE7957E0C154FFC024BF3444B1F858EF5
            63F7A3E87A2BE4AD5BFE0A2FE12801FECCF0B6B578474FB53C3003FF007CB3D7
            15A97FC144FC45A8C863D07C0F630487EE8B9B992E4FE48A95EED0F0FF0088EB
            EAF0DCABBCA515FADFF039259BE0A3A29DFD13FF0023EEAA2BF3FAE3F68EFDA2
            7C6A0AE97A4B69092F01ED74911AF3E8F3EE03EB9ACCB8F04FED03E31CFF006B
            78BEFACD1FEF4536B2E89F8A4391FA57AD4FC3CAF4FF00DF71B4A9F973393FBA
            CBF32E38EAB5BF81879CBE565F79FA1D75790594464B89E3B78C75795C28FCCD
            7377FF0015BC13A5922F7C61A05A11D44FA9C287F56AF81D7F643F116AB2F9BA
            BF8AED9A53D5C24939FCD8AD6ADAFEC6366807DA3C553CA7FE99592A7F3735DF
            0E0AC8E9FF001B32727FDDA6FF00CD9BA866F3F830B6F5923EC99FF688F8636C
            487F1E68248FF9E77C8FFF00A09355BFE1A63E16671FF09D68FF00F7FF00FF00
            AD5F2845FB1BF8747FACD77536FF007446BFFB29A94FEC75E17C71ACEAFF00F7
            D45FFC45742E13E175BE2EAFFE02BFC87F56CEDFFCB98FFE05FF0004FAD6DBF6
            86F86574709E3CD007FD74BF8D3FF4222B774EF899E10D5C8163E2BD12F49E82
            DF51864CFE4D5F134DFB1B68047EEB5FD493FDF48DBF90159977FB18444136BE
            2B753D966B10DFA8907F2A89707F0DCFF878F9C7D617FC9213A19D477C3C5FA4
            97EACFD0F8E449915E375911864329C83F8D7C4FFF000524FF0059F0F7E9A87F
            EDB579BC5FB2CF8E3C3AE65D03C5B6F038390D14F35AB1FF00BE41FE75E7DF1A
            74AF887A3AE8B6DE3BD62EB578D44DF607B9BE375B7EE79982C770FF00967D7D
            2BE8F8578470B96E75431B86C7C6AA8F37BBCAE32778B5A26DED7BBF23C6CD6A
            633EA9386230D282D35DD6EBB1E6552DBFDF3F4A8AA5B7FBE7E95FD108FCF992
            EABFF214BCFF00AECFFF00A11AAB56B55FF90A5E7FD767FF00D08D55A433E94F
            811F03FC29F107E1DA6A7ABDA4ED7C6EA588CD0DC327CA318E3A77F4AECAE3F6
            43F054C72977AC41EC97119FE719AB9FB287FC9268FF00EBF66FFD96BD8EBF05
            CDB38CC30F9857A74ABC94549D95F4DCFDC32BCA30188C0509D5A316DC55DDB5
            D8F056FD8EBC284FCBABEB007BBC47FF0069D3A3FD8EFC240FCFAB6B4C3FD996
            21FF00B4EBDE28AF37FD61CD7FE7FBFC3FC8F47FB032CFF9F0BF1FF33C56DFF6
            49F03C07E79355B8F692E547FE8282B6ACBF668F87966413A1B5CB0EF3DDCC7F
            40C07E95EA14573CF3ACCAA7C58897DED7E46F0C9F2E87C3423F727F99C969DF
            08FC17A560DBF85F4A0C3A3496AB230FC58135D359E9F6BA7C7E5DADB436D1FF
            007618C20FC854F4579B53115AB7F166E5EADB3D1A742952D29C12F449051451
            5CE6E1451556EB55B2B1CFDA6F2DEDF1FF003D6555FE66A945CB44AE26D455DB
            2D51585378F3C356E712F88B4A8CFF00B77B10FF00D9AA1FF8591E12271FF094
            E8B9FF00B0843FFC556EB0D5DED4DFDCCC1E2682DE6BEF47474561C3E39F0DDC
            9C45E20D2A5FF72F623FFB356ADADFDADF0CDBDCC3703D629037F2A8951A90F8
            A2D7C8B8D5A73F8649FCC9EBE63FDB4BEFF83FE979FF00B42BE9CAF98FF6D2FB
            FE0FFA5E7FED0AFA6E16FF0091C51FFB7BFF004967CE7137FC8AAB7CBFF4A47C
            CD52DBFDF3F4A8AA5B7FBE7E95FD068FC1992EABFF00214BCFFAECFF00FA11AA
            B56B55FF0090A5E7FD767FFD08D55A433E93F801F1C7C29E04F03268FACDD5C5
            B5D0B99252CB6ECE9B5B18E573E9E95EB96BFB43FC3CBB03678921427B4B04B1
            FF00E8482BE59F02FC3AD33C51E1D5BCBA92E639CC8C9985D40C0E9C106B5E4F
            825A71FF0057A8DD2FFBCAA7FA0AFCCB30C9B28C462AA54AB52719B6EF6B5AFF
            00733F6DCAB07C4BF51A33C352A73A6E2B96EECEDD2FAAD4FA8A1F8CDE069C7C
            BE2AD2C7FBF70ABFCF1531F8B9E09519FF0084B347FC2F633FD6BE513F042DBB
            6AB28FAC23FC69CBF042D73F36AB311ED101FD6BCB7C3B94F4C44BEEFF00807A
            EB0FC53B3C1C3FF035FF00C91F51CFF1B3C096F9DFE29D38FF00B92EFF00E59A
            C9BCFDA47E1E5983FF0013F1330FE186D666CFE3B31FAD7CF317C13D287FACBE
            BC7FF7762FF4357A0F83FE1F8B1B85D4DFF5D25C7F2028590E4F1F8AACDFA597
            E86D1C071454FF009754A3EB26FF0026CF56D43F6B9F05DA822DEDB55BD6EDE5
            C08ABF9B383FA572FA9FED9D0AE469FE1777F47BABC0BFF8EAA9FE75896DF0E7
            C396B8D9A5C4C7FE9A333FF326B5ED344D3AC31F66B0B6B723BC50AAFF00215D
            31CBB25A5B5194BD656FC8E9870EF10D6FE362E10FF0C79BF348C2B9FDA7FE21
            6BA0A693A25A5B2B70AF0DA492B0FC4B6DFD2B22E7C53F18BC419336AF796A8D
            DE2922B6C7E09835E83457642784A1FC0C2C17AABBFBD9D90E0A753FDF31D567
            FE16A2BEED4F2A9FC07E35D672752F10BCD9EBF68BD9A53FA8FEB5145F042E1B
            997578D4F7DB096FFD9857AD515D4B34C4455A168AF248EB8F02649BD484A6FC
            E72FD1A3CB97E07463EF6B0C7E96E07FECD4FF00F851F6F8FF0090B4B9FF00AE
            23FC6BD3A8A9FED4C67F3FE0BFC8E95C15902FF9865FF814BFF923CB5FE0721F
            B9ACB0FF007ADB3FFB35557F8277B136E835588B0E85A364FE44D7AE5154B35C
            5AFB7F82FF002329F036413DA85BD252FF0033CBADBC33F10F40C1D37C477080
            745B6D42541F91C0AE73E236B1E32D4974D87C5B752DD083CCFB2B4A636233B7
            7FCCBC9E8BD7FC6BDD2BCABE3975D17FEDB7FEC95DD80C57B7C5414E9C6FAEB6
            D76EE7C671470A60F2BCA6B62B0D52A2E5E5F75CAF177925AAB79DF73CB2A5B7
            FBE7E95154B6FF007CFD2BED51F81B25D57FE42979FF005D9FFF00423556AD6A
            BFF214BCFF00AECFFF00A11AAB4867B97C20FF00913D3FEBBBFF004AEDABCBBE
            1A78CF46D17C38B697B7A2DEE04ACDB59188C1E9C818AED62F1BE8137DDD5ED0
            7FBF285FE75F9E63A855FACD49723B36FA33FACF86B33C02CA70D49D78732845
            35CCAE9DBAABDCDCA2B393C47A4CBF7354B26FA5C21FEB4F3AE69A073A85A8FF
            00B6EBFE35E6FB39FF002B3EB562F0ED5D548FDE8BD456649E27D1E2FBFAAD92
            FD6E107F5AA73F8F7C3D6F9DDAB5B1FF0071B7FF002CD5AA1565B41FDCCC6A66
            582A5AD4AF05EB24BF537E8AE3AE7E2C78720CECB996E31DA385BFF6602B26EB
            E3669C99FB3E9F7331FF00A68CA9FC89AE98E5F8A9ED4DFE5F99E357E29C930F
            F1E2A3F27CDFFA4DCF47A2BC7EF3E36DFC808B5D3ADE0F432BB498FCB158777F
            14BC4775902F56053DA28947EA4135DB0C9B152F8ACBE7FE573E7311E21E4B47
            F86E53F48DBFF4A68F7CA2BE6DB8F16EB7779F3756BC607B09980FC81ACE9AF2
            7B8CF9B3C9267FBEE4D7647229FDAA8BEEFF00863C0ABE2761D7F0B0ADFAC92F
            C933E9E7BA8633879A35FAB014CFED1B5CE3ED30FF00DFC15F2FD15AFF00612E
            B53F0FF8270BF13EA74C22FF00C0FF00FB53EA34B98A4FB92A37FBAC0D4B5F2B
            D4F06A1756DFEA6E668BFDC723F954BC87B54FC3FE09B53F13D7FCBCC27DD3FF
            00ED4FA86BCABE3975D17FEDB7FEC95C35AF8DB5EB3C797AB5D103B492171F93
            6699AF78AB52F12A5B2EA3389CDBEED8C1154F38CE7007A0AD7079555C362235
            5C934BFC8E1CFF008E3059CE5557050A528CE5CB6BD9AD249EF7BF4EC6454B6F
            F7CFD2A2A96DFEF9FA57D4A3F1564BAAFF00C852F3FEBB3FFE846AAD5AD57FE4
            2979FF005D9FFF0042355690C28A28A0028A28A0028A28A0028A28A0028A28A0
            028A28A0028A28A0028A28A0028A28A002A5B7FBE7E95154B6FF007CFD29A133
            D4F51FF9085D7FD756FE66ABD145318514514005145140051451400514514005
            14514005145140051451400514514005145140053E2FBC7E945140743FFFD9}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Date: TfrxMemoView
          Left = 646.299630000000000000
          Top = 56.692950000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
        object dataini: TfrxMemoView
          Left = 283.464750000000000000
          Top = 52.913420000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Memo.UTF8W = (
            '[dataini]')
        end
        object datafim: TfrxMemoView
          Left = 377.953000000000000000
          Top = 52.913420000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Memo.UTF8W = (
            '[datafim]')
        end
        object Memo11: TfrxMemoView
          Left = 102.047310000000000000
          Top = 52.913420000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Tipo:')
        end
        object Memo12: TfrxMemoView
          Left = 264.567100000000000000
          Top = 52.913420000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'De:')
        end
        object Memo13: TfrxMemoView
          Left = 355.275820000000000000
          Top = 52.913420000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'At'#233':')
        end
        object tipomov: TfrxMemoView
          Left = 128.504020000000000000
          Top = 52.913420000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            '[tipomov]')
        end
        object Memo15: TfrxMemoView
          Left = 616.063390000000000000
          Top = 56.692950000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Data:')
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        Height = 22.677180000000000000
        Top = 117.165430000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Top = 3.779530000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220470000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'TICKET')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 49.133890000000000000
          Top = 3.779530000000000000
          Width = 22.677180000000000000
          Height = 15.118110236220470000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'OPE')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 79.370130000000000000
          Top = 3.779530000000000000
          Width = 56.692950000000000000
          Height = 15.118110236220470000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'PLACA1')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 136.063080000000000000
          Top = 3.779530000000000000
          Width = 56.692950000000000000
          Height = 15.118110236220470000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'PLACA2')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 619.842920000000000000
          Top = 3.779530000000000000
          Width = 98.267780000000000000
          Height = 15.118110236220470000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'PRODUTO')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 192.756030000000000000
          Top = 3.779530000000000000
          Width = 113.385900000000000000
          Height = 15.118110236220470000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'ENTRADA')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 400.630180000000000000
          Top = 3.779530000000000000
          Width = 124.724490000000000000
          Height = 15.118110236220470000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'SAIDA')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Top = 20.897650000000000000
          Width = 718.110700000000000000
          ShowHint = False
          Diagonal = True
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 200.315090000000000000
        Width = 718.110700000000000000
        DataSet = frxDtsBusca
        DataSetName = 'frxDtsBusca'
        RowCount = 0
        object frxDtsBuscaCODIGO: TfrxMemoView
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'CODIGO'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."CODIGO"]')
        end
        object frxDtsBuscaTMOV: TfrxMemoView
          Left = 45.354360000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'TMOV'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."TMOV"]')
        end
        object frxDtsBuscaPLACA1: TfrxMemoView
          Left = 79.370130000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'PLACA1'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."PLACA1"]')
        end
        object frxDtsBuscaPLACA2: TfrxMemoView
          Left = 136.063080000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'PLACA2'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."PLACA2"]')
        end
        object frxDtsBuscaNOME: TfrxMemoView
          Left = 306.141930000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'NOME'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."NOME"]')
        end
        object frxDtsBuscaPRODUTO: TfrxMemoView
          Left = 619.842920000000000000
          Width = 98.267780000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'PRODUTO'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."PRODUTO"]')
        end
        object frxDtsBuscaDATAENT: TfrxMemoView
          Left = 192.756030000000000000
          Width = 113.385900000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'DATAENT'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."DATAENT"]')
        end
        object frxDtsBuscaDATASAI: TfrxMemoView
          Left = 400.630180000000000000
          Width = 124.724490000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'DATASAI'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."DATASAI"]')
        end
        object frxDtsBuscaNOMESAIDA: TfrxMemoView
          Left = 525.354670000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'NOMESAIDA'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."NOMESAIDA"]')
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 279.685220000000000000
        Width = 718.110700000000000000
        object Memo14: TfrxMemoView
          Left = 646.299630000000000000
          Top = 3.779530000000020000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'P'#225'gina:')
        end
        object Page: TfrxMemoView
          Left = 684.094930000000000000
          Top = 3.779529999999970000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Page]')
          ParentFont = False
        end
      end
    end
  end
  object frxDtsBusca: TfrxDBDataset
    UserName = 'frxDtsBusca'
    CloseDataSource = False
    DataSet = cdsRastro
    BCDToCurrency = False
    Left = 632
    Top = 280
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 728
    Top = 24
  end
  object qryAlerta: TADOQuery
    Connection = BancoHTTEC
    Parameters = <>
    SQL.Strings = (
      'SELECT CODIGO, TMOV, PLACA1, NOME'
      ' FROM PRT_MOV  '
      ' WHERE DATASAI IS NULL'
      ' AND (((PLACA1 LIKE '#39'0%'#39' OR PLACA1 LIKE '#39'Z%'#39') AND TMOV<>'#39'MOR'#39')'
      ' OR TMOV IN ('#39'VIS'#39','#39'TER'#39','#39'CAS'#39'))'
      ' ORDER BY CODIGO DESC')
    Left = 488
    Top = 424
  end
  object PrinterSetupDialog1: TPrinterSetupDialog
    Left = 412
    Top = 385
  end
  object frxDtsFila: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSet = qDesc
    BCDToCurrency = False
    Left = 620
    Top = 129
  end
  object frxFila: TfrxReport
    Version = '4.13.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41831.711025034700000000
    ReportOptions.LastChange = 42214.446363125000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 524
    Top = 129
    Datasets = <
      item
        DataSet = frxDtsFila
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        Height = 34.015770000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Width = 222.992270000000000000
          Height = 22.677180000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Fila para Descarga.')
          ParentFont = False
        end
        object Date: TfrxMemoView
          Left = 453.543600000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
        object Time: TfrxMemoView
          Left = 778.583180000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Top = 28.015770000000000000
          Width = 1046.929810000000000000
          ShowHint = False
          Frame.Width = 3.000000000000000000
          Diagonal = True
        end
      end
      object MasterData1: TfrxMasterData
        Height = 22.677180000000000000
        Top = 162.519790000000000000
        Width = 1046.929810000000000000
        DataSet = frxDtsFila
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object frxDBDataset1PLACA1: TfrxMemoView
          Left = 3.779530000000000000
          Width = 64.251968503937010000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'PLACA1'
          DataSet = frxDtsFila
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."PLACA1"]')
        end
        object frxDBDataset1PLACA2: TfrxMemoView
          Left = 75.590600000000000000
          Width = 64.251968503937010000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'PLACA2'
          DataSet = frxDtsFila
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."PLACA2"]')
        end
        object frxDBDataset1NOME: TfrxMemoView
          Left = 211.653680000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'NOME'
          DataSet = frxDtsFila
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."NOME"]')
        end
        object frxDBDataset1PLACA3: TfrxMemoView
          Left = 143.622140000000000000
          Width = 64.251968503937010000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'PLACA3'
          DataSet = frxDtsFila
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."PLACA3"]')
        end
        object frxDBDataset1DATAENT: TfrxMemoView
          Left = 381.732530000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'DATAENT'
          DataSet = frxDtsFila
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."DATAENT"]')
        end
        object frxDBDataset1EMPRESA: TfrxMemoView
          Left = 540.472790000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'EMPRESA'
          DataSet = frxDtsFila
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."EMPRESA"]')
        end
        object frxDBDataset1PRODUTO: TfrxMemoView
          Left = 585.827150000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'PRODUTO'
          DataSet = frxDtsFila
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."PRODUTO"]')
        end
        object frxDBDataset1EMPOPE: TfrxMemoView
          Left = 778.583180000000000000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'EMPOPE'
          DataSet = frxDtsFila
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."EMPOPE"]')
        end
        object frxDBDataset1PESO: TfrxMemoView
          Left = 963.780150000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'PESO'
          DataSet = frxDtsFila
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."PESO"]')
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        Height = 26.456710000000000000
        Top = 75.590600000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Placa1')
        end
        object Memo3: TfrxMemoView
          Left = 75.590600000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Placa2')
        end
        object Memo4: TfrxMemoView
          Left = 143.622140000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Placa3')
        end
        object Memo5: TfrxMemoView
          Left = 211.653680000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Motorista')
        end
        object Memo6: TfrxMemoView
          Left = 381.732530000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Entrada')
        end
        object Memo7: TfrxMemoView
          Left = 540.472790000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Emp')
        end
        object Memo8: TfrxMemoView
          Left = 585.827150000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Produto')
        end
        object Memo9: TfrxMemoView
          Left = 778.583180000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Fornecedor')
        end
        object Memo10: TfrxMemoView
          Left = 963.780150000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Peso')
        end
        object Line2: TfrxLineView
          Left = 3.779530000000000000
          Top = 22.677180000000000000
          Width = 1039.370750000000000000
          ShowHint = False
          Diagonal = True
        end
      end
    end
  end
  object frxRastro: TfrxReport
    Version = '4.13.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41148.592282002300000000
    ReportOptions.LastChange = 42214.447425196760000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 556
    Top = 297
    Datasets = <
      item
        DataSet = frxDtsBusca
        DataSetName = 'frxDtsBusca'
      end>
    Variables = <
      item
        Name = ' ht'
        Value = Null
      end
      item
        Name = 'tipomov'
        Value = Null
      end
      item
        Name = 'dataini'
        Value = Null
      end
      item
        Name = 'datafim'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        Height = 76.472480000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo9: TfrxMemoView
          Left = 298.582870000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'HT NUTRI')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 207.874150000000000000
          Top = 22.677180000000000000
          Width = 287.244280000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsUnderline]
          HAlign = haCenter
          Memo.UTF8W = (
            'Relat'#243'rio de Rastreamento de Carga. - Portaria')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Top = 76.472480000000000000
          Width = 1043.150280000000000000
          ShowHint = False
          Diagonal = True
        end
        object Picture1: TfrxPictureView
          Left = 15.118120000000000000
          Top = 3.779530000000000000
          Width = 117.165430000000000000
          Height = 68.031540000000000000
          ShowHint = False
          Picture.Data = {
            0A544A504547496D61676590290000FFD8FFE000104A46494600010101006000
            600000FFDB0043000302020302020303030304030304050805050404050A0707
            06080C0A0C0C0B0A0B0B0D0E12100D0E110E0B0B1016101113141515150C0F17
            1816141812141514FFDB00430103040405040509050509140D0B0D1414141414
            1414141414141414141414141414141414141414141414141414141414141414
            14141414141414141414141414FFC0001108010100AE03012200021101031101
            FFC4001F0000010501010101010100000000000000000102030405060708090A
            0BFFC400B5100002010303020403050504040000017D01020300041105122131
            410613516107227114328191A1082342B1C11552D1F02433627282090A161718
            191A25262728292A3435363738393A434445464748494A535455565758595A63
            6465666768696A737475767778797A838485868788898A92939495969798999A
            A2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6
            D7D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FAFFC4001F01000301
            01010101010101010000000000000102030405060708090A0BFFC400B5110002
            0102040403040705040400010277000102031104052131061241510761711322
            328108144291A1B1C109233352F0156272D10A162434E125F11718191A262728
            292A35363738393A434445464748494A535455565758595A636465666768696A
            737475767778797A82838485868788898A92939495969798999AA2A3A4A5A6A7
            A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3
            E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00F81B
            55D56F7FB4EF3FD327FF005CFF00F2D5BFBC7DEAAFF6ADEFFCFE5C7FDFD6FF00
            1A355FF90A5E7FD767FF00D08D55AC8E82D7F6ADEFFCFE5C7FDFD6FF001A3FB5
            6F7FE7F2E3FEFEB7F8D55A2802D7F6ADEFFCFE5C7FDFD6FF001A3FB56F7FE7F2
            E3FEFEB7F8D3E0D0F52BAB692E21D3EEA68234323CB1C2CCAAA0649240C00077
            AA54934F602D7F6ADEFF00CFE5C7FDFD6FF1A3FB56F7FE7F2E3FEFEB7F8D55A2
            9816BFB56F7FE7F2E3FEFEB7F8D1FDAB7BFF003F971FF7F5BFC6AAD14016BFB5
            6F7FE7F2E3FEFEB7F8D1FDAB7BFF003F971FF7F5BFC6AAD14016BFB56F7FE7F2
            E3FEFEB7F8D1FDAB7BFF003F971FF7F5BFC6AAD14016BFB56F7FE7F2E3FEFEB7
            F8D1FDAB7BFF003F971FF7F5BFC6AAD14016BFB56F7FE7F2E3FEFEB7F8D1FDAB
            7BFF003F971FF7F5BFC6AAD14016BFB56F7FE7F2E3FEFEB7F8D1FDAB7BFF003F
            971FF7F5BFC6AAD14016BFB56F7FE7F2E3FEFEB7F8D496FAA5E973FE993F4FF9
            EADFE3546A5B7FBE7E94D0992EABFF00214BCFFAECFF00FA11AEF7E0D6B5F0E3
            47BBD48FC41D12F75847117D88DA3305888DDBF7812267394C75E87A5705AAFF
            00C852F3FEBB3FFE846AAD63520AA41C1B6AFDB465C65CAEF63EE8F86FA8FECF
            FE2CBE86C746D27455D464204769AA597EF1CF60A650431F6049AF70D3FC27A2
            6918FB0E8DA7D963A7D9ED523C7E42BF2A6295E095248DDA391086575382A474
            20FAD7EA8F82B55975DF06E83A94E7335E584170E7D59E3563FA9AF8ACD708F0
            BCB28CDB4FBB3DBC255F6B74E2958CAF8C3FF2497C6BFF00605BDFFD10F5F983
            5FA7DF187FE492F8D7FEC0B7BFFA21EBF306BD2C87F853F5FD0E6C7FC510A28A
            2BEA0F2C2BF413F66DF07681A97C12F0BDCDDE89A6DD5C4914A5E69AD23776FD
            F48392464F15F9F75FA37FB307FC908F09FF00D7197FF47C95F3B9DB71C3C5A7
            D7F467A38149D477EDFE45AF8AFE08F0EDA7C2DF18CF0681A5C3345A35E3A491
            D9C6AC8C207208217820F7AF813E145A477FF147C1F6D34693432EB168924722
            86565332E4107A82335FA2BF17FF00E492F8DBFEC097BFFA21EBF3E3E0747E6F
            C62F062F5FF89ADBB7E4E0FF004AE4CA652786ACDBFEAC6B8B4BDAC3FAEA7E8B
            1F01785D5493E1CD20003249B18B8FFC76B8BD57C5BF06F459DA0BCBBF094732
            9C34691C0ECA7D0850715E37FB6BFC52BFB3BDB0F0569D72F6D6D25B8BBD40C4
            D832EE6212327D06D2C477CAFA57C935960B2B962292AB52A357D922EB629539
            38463B1FA15FF0B27E087FCFE785FF00F00D3FF88AEFAC3C1FE10D4EC6DEF2D7
            41D1E7B5B88D668A55B18B0E8C32A47CBD0820D7E5BD7EA3FC31FF00926BE13F
            FB045A7FE894AE7CCB06B0518CA136EFDD9786ADED9B524B41BAA784FC1DA2E9
            B757F7DA168D6D676B134D34CF6316D44519663F2F4005709FF0B27E087FCFE7
            85FF00F00D3FF88AEC7E33FF00C922F1A7FD81AEFF00F44B57E6253CB704B1B0
            94A736ACFA30C4D6F63249451FA39A478A3E0EEBB3AC16373E129A7738588C70
            2331F4018027F0AECC7807C31D47873483FF006E317FF135F9615F5D7EC53F15
            351D4AEAFF00C17A95D3DD410DBFDAEC1A562CD12AB0578C13FC3F32903B61BD
            6B7C6E593C3D27569D46EDBA6451C52A9251944F98FE205B25978F3C496F1A2C
            71C5A95CC6A8A3014095800076158D6FF7CFD2BA6F8B51F93F153C649FDDD66F
            07FE477AE66DFEF9FA57D75277845F923C89EEC9755FF90A5E7FD767FF00D08D
            55AB5AAFFC852F3FEBB3FF00E846AAD684857EA27C2AFF00925FE0FF00FB03D9
            FF00E884AFCBBAFD44F855FF0024BFC1FF00F607B3FF00D1095F2D9F7F0E9FAB
            3D4C07C5221F8C3FF2497C6BFF00605BDFFD10F5F9835FA7DF187FE492F8D7FE
            C0B7BFFA21EBF3069E43FC29FAFE818FF8A21451457D41E5857E8DFECC1FF242
            3C27FF005C65FF00D1F257E7257E8DFECC1FF2423C27FF005C65FF00D1F257CE
            679FEEF1F5FD19E9603F88FD3F54749F17FF00E492F8DBFEC097BFFA21EBF357
            C2BE24BCF07F88F4FD6EC3CB37B6332CF179CBB9370E991919AFD2AF8BFF00F2
            497C6DFF00604BDFFD10F5F9815864694A9544F6BFE85E39B538B4747F107C7D
            AAFC4BF134FAEEB26137D32246C204D8802A8030327D2B9CA28AFA78C6308A8C
            55923CB6DC9DD857EA3FC31FF926BE13FF00B045A7FE894AFCB8AFD47F863FF2
            4D7C27FF00608B4FFD1295F339F7F0E9FAB3D3C07C5229FC67FF009245E34FFB
            035DFF00E896AFCC4AFD3BF8CFFF00248BC69FF606BBFF00D12D5F9894F21FE1
            CFD7F4163FE38FA05757F0CBE246A5F0ABC529AF69505ADC5DA44F0F9778ACD1
            95618390ACA7F5AE528AFA59C23522E32574CF3537177469F89FC413F8AFC49A
            A6B5751C515CEA17325D4A90821159D8B10A0927193DC9AA36FF007CFD2A2A96
            DFEF9FA554528AB21377D592EABFF214BCFF00AECFFF00A11AAB56B55FF90A5E
            7FD767FF00D08D55A6015FA89F0ABFE497F83FFEC0F67FFA212BF2EEBF513E15
            7FC92FF07FFD81ECFF00F44257CB67DFC3A7EACF5301F1489FE2368F75E21F87
            DE26D2EC6312DEDEE99736D0465828691E2655193C0E48E4D7C31FF0C8BF143F
            E80507FE07C1FF00C5D7DE1E34D7DFC29E0ED775A8E15B87D36C67BC5859B687
            31C6CE149ED9C62BE51FF86F2D57FE851B3FFC0C7FFE26BCECB278C8C25F568A
            6AFADFFE1D1D38A545B5ED5B479EFF00C322FC50FF00A0141FF81F07FF001747
            FC322FC50FFA0141FF0081F07FF175E85FF0DE5AAFFD0A367FF818FF00FC4D1F
            F0DE5AAFFD0A367FF818FF00FC4D7B3ED735FF009F71FEBE67172E17F99FF5F2
            3CF7FE1917E287FD00A0FF00C0F83FF8BAFB3BE06785752F04FC29F0FE89ABC0
            2DF51B48E459A257570A4CAEC395241E08E95F39FF00C3796ABFF428D9FF00E0
            63FF00F135F4DFC29F1B4BF11BE1F68FE239AD52CA5BE4766811CB84DB232704
            819FBB9FC6BC9CCA78D9524B131495FA77FBD9D7865454DFB36DBB0DF8BFFF00
            2497C6DFF604BDFF00D10F5F9815FA7FF17FFE492F8DBFEC097BFF00A21EBF30
            2BBF21FE1D4F530C7FC510A28A2BEA0F2C2BF51FE18FFC935F09FF00D822D3FF
            0044A57E5C57EA3FC31FF926BE13FF00B045A7FE894AF96CFBF874FD59EA603E
            2914FE33FF00C922F1A7FD81AEFF00F44B57E6257E9DFC67FF009245E34FFB03
            5DFF00E896AFCC4A790FF0E7EBFA0B1FF1C7D028A28AFA83CC0A96DFEF9FA545
            52DBFDF3F4A684C9755FF90A5E7FD767FF00D08D55AB5AAFFC852F3FEBB3FF00
            E846AAD21857EA27C2AFF925FE0FFF00B03D9FFE884AFCBBAFD44F855FF24BFC
            1FFF00607B3FFD1095F2D9F7F0E9FAB3D4C07C5221F8C3FF002497C6BFF605BD
            FF00D10F5F9835FA7DF187FE492F8D7FEC0B7BFF00A21EBF3069E43FC29FAFE8
            18FF008A21451457D41E5857E8DFECC1FF002423C27FF5C65FFD1F257E7257E8
            DFECC1FF002423C27FF5C65FFD1F257CE679FEEF1F5FD19E9603F88FD3F54749
            F17FFE492F8DBFEC097BFF00A21EBF302BF4FF00E2FF00FC925F1B7FD812F7FF
            00443D7E6056590FF0EA7A958FF8A21451457D41E5857EA3FC31FF00926BE13F
            FB045A7FE894AFCB8AFD47F863FF0024D7C27FF608B4FF00D1295F2D9F7F0E9F
            AB3D4C07C5229FC67FF9245E34FF00B035DFFE896AFCC4AFD3BF8CFF00F248BC
            69FF00606BBFFD12D5F9894F21FE1CFD7F4163FE38FA0514515F50798152DBFD
            F3F4A8AA5B7FBE7E94D0992EABFF00214BCFFAECFF00FA11AAB56B55FF0090A5
            E7FD767FFD08D55A430AFD44F855FF0024BFC1FF00F607B3FF00D1095F9775FA
            89F0ABFE497F83FF00EC0F67FF00A212BE5B3EFE1D3F567A980F8A443F187FE4
            92F8D7FEC0B7BFFA21EBF306BF4FBE30FF00C925F1AFFD816F7FF443D7E60D3C
            87F853F5FD031FF14428A28AFA83CB0AFD1BFD983FE484784FFEB8CBFF00A3E4
            AFCE4AFD1BFD983FE484784FFEB8CBFF00A3E4AF9CCF3FDDE3EBFA33D2C07F11
            FA7EA8E93E2FFF00C925F1B7FD812F7FF443D7E6057E9FFC5FFF00924BE36FFB
            025EFF00E887AFCC0ACB21FE1D4F52B1FF0014428A28AFA83CB0AFD47F863FF2
            4D7C27FF00608B4FFD1295F9715FA8FF000C7FE49AF84FFEC1169FFA252BE5B3
            EFE1D3F567A980F8A453F8CFFF00248BC69FF606BBFF00D12D5F9895FA77F19F
            FE49178D3FEC0D77FF00A25ABF3129E43FC39FAFE82C7FC71F40A28A2BEA0F30
            2A5B7FBE7E95154B6FF7CFD29A1325D57FE42979FF005D9FFF00423556AD6ABF
            F214BCFF00AECFFF00A11AAB48615F57784BF6D8D3FC33E14D17477F0A5CCEFA
            7D94368655BC501CC71AAEE036719C66BE59BAD3AEACA1B596E2DE4862BA8FCD
            81DD4812A6E2BB94F71B9587D41AAF5C75F0D471692AAAE97F5D0DA9D59D2778
            9F55F8D3F6D4B0F15F83F5CD113C2B736EFA958CF66B335E2B043246C9B88D9C
            E339C57CA94F82096EA78E186379A691822471A966662700003A927B56E6B3F0
            F7C53E1DB16BDD57C35ABE9966A429B8BCB09628C13D06E650326950C3D0C22E
            4A7A5FCFFCC2752A56D65AD8C0A2B5F41F076BFE2A599B45D0F51D6160204A6C
            2D249C464E71BB6838CE0F5F4354F56D1EFF0041BF96C753B2B8D3AF62C7996D
            77134522640232AC0119041FA115D7CD16F96FA9959DAE54AFA63E157ED7B63F
            0E3E1FE91E1C97C35717D25823A9B84BB540FBA467E854E3EF63F0AF99EB6B42
            F04788FC516F24FA3681AA6AF046DB1E5B1B3926556C6704AA900E0F4AE6C4D0
            A388872D7D979D8D29549D395E1B9F48F8CFF6D5B0F15783F5DD113C2B736EFA
            9584F66B335E2B08CC91B26E236738DD9C57CA95B567E08F116A3ABDCE9569A0
            6A973AA5A8DD3D9436723CD10C819740B95E48EA3B8AD3FF008543E3BFFA12BC
            45FF0082A9FF00F88ACA852C361138D3695FCFFCCAA93A95B596A7254575BFF0
            A87C77FF00425788BFF0553FFF001154759F87DE29F0E589BDD5BC35ABE99661
            829B8BCB19618C13D06E650326BAD55A6DD9497DE65CB25D0C0AFABFC2BFB6D6
            9FE1CF0BE8FA4BF852E676B0B386D4CAB78A039440B9C6CE338CD7CE7A67C35F
            176B76115F69DE16D6AFECA604C7736BA7CD246E01C12ACAA41E411C7A55AFF8
            543E3BFF00A12BC45FF82A9FFF0088AE4C4D2C362528D669DBCEDFA9B539D5A5
            AC3F23DF3C6FFB695878BBC1BAE6869E16B9B67D46CA6B4599AF15821742BB88
            D9CE335F2B56F6AFE00F13F87EDCDC6A9E1CD5F4D807596EEC658947E2CA0560
            D5E1B0F430F16A86CFCEE4D5A93A8EF30A2BA0D1FE1E78ABC436097BA5F86758
            D4AC9C90B7167612CB1B10704065520E0F15832C4F0C8F1C88D1C884AB230C15
            23A822BAD4A326D27B1959A1B52DBFDF3F4A8AA5B7FBE7E9568964BAAFFC852F
            3FEBB3FF00E846AAD5AD57FE42979FF5D9FF00F42355690CFB87E1A7C25D1BE2
            EFECC3E17D33534F2AE638EE1AD2F914192DDFED12723D54F195E87D88047C89
            F10FE1E6B3F0C7C4B71A2EB76FE54F1FCD1CABCC73C7D9D0F707F31C83822BEF
            1FD96F8F80BE14FF00AE73FF00E944B54AEED7C19FB58FC37CA37957311215F0
            0DCE9D718E8477538E9D187A11C7C650C754C2E22AA92BD3E677F2BB67B33A11
            AB4E36F8ACBE67C23E05FF0091DFC3DFF611B7FF00D1AB5F717ED8FF00F2442F
            BFEBF2DFFF0043AF912EFE1CEB5F0BFE2E68BA2EB56FE5CC9A8DBB453264C73C
            7E6AE1D0F707F30783CD7D77FB63FF00C910BEFF00AFCB7FFD0EBB71D38CF178
            6945DD37FAA31A09C69544CF3FFD82BFE41FE34FFAEB69FCA5AF1DFDAC3FE4BF
            78A3FEDD7FF4961AF62FD82BFE41FE34FF00AEB69FCA5AF1DFDAC3FE4BF78A3F
            EDD7FF004961AAA1FF00235ABFE1FF00E442A7FBA47D7FCCF23AFB5BF614FF00
            910BC45FF6131FFA292BE29AFB5BF614FF00910BC45FF6131FFA292BA738FF00
            7497AAFCCC707FC6470B07C5CD2BE0EFED33F10755D5AD2F2EE0B9DF6CA964A8
            583168DB277328C614D7B6FC32FDA8BC37F153C570E81A6699AADADDCB1BCA24
            BB48C200A327EEB93FA57C75FB437FC96CF187FD7F37F215D57EC73FF25BEC3F
            EBD2E3FF0040AE5C46068D4C2FB792F79417E08D69D79C6AFB35B5FF0053EB3F
            8BFF001EF43F83171A5C3ABD8EA178DA8248F19B24460A10A839DCCBFDE1D2BE
            77F8F7FB50786FE2AFC3D9B40D334DD52D6E9EE229849769184C29C9FBAE4E7F
            0AD2FDBD3FE42DE0DFFAE175FF00A1455F2A54E5980A12A54F10D7BDBEFD9958
            9AF3539535B1FA37FB3236CF80FE146F48253FF91A4AE0BFE1B9FC17FF00404D
            7BFEFD43FF00C76BBBFD99FF00E482785BFEBDE6FF00D1D257E731EB5CB84C1D
            1C5D7AFED7A3FD59AD6AD3A34E1CBD57F91FA17F0F3F6A5F04FC4BD6A2D16117
            BA65FDCFC90C3A9448AB39C7DD56566193E8719E8335E1FF00B607C11D37C1ED
            69E2ED02D52CACAF27FB3DEDA42B88D2520B2BA81F7436181038C81EB5E3FF00
            053C15ACF8D3E2368516936D338B7BD86E27BA453B2DD11C31766E830071EA70
            075AFADFF6D2D62D6C7E0F8B29597ED37D7D0A409DFE5CBB37D0018FF810F5AD
            1D28E071D4E1877A4B74473BAF424EA2DB666A7EC81FF242F47FFAF8B9FF00D1
            CD5F05F89BFE463D57FEBEE5FF00D0CD7DE9FB207FC90BD1FF00EBE2E7FF0047
            357C17E26FF918F55FFAFB97FF004335D7977FBDE27D7F566588FE0D3F4FF233
            6A5B7FBE7E95154B6FF7CFD2BE8D1E6B25D57FE42979FF005D9FFF00423556AD
            6ABFF214BCFF00AECFFF00A11AAB4867E8BFECB7FF002413C29FF5CE7FFD2896
            BE16F875F12F5AF857E2C5D67469B6B062B3DB393E55C479E51C7F23D41E457D
            D3FB2DFF00C904F0A7FD739FFF004A25AFCEA9BFD749FEF1FE75F319742352BE
            2632574DFEACF4F12DC6149AEDFA23F45746D43C19FB4D783B4ED4553FD26C2E
            23B809902E6C2E1486C67FBA76FD187B8E31BF6C7FF92217DFF5F96FFF00A1D7
            C55F0DFE246B3F0B7C4D0EB3A34FB245F966B77C98EE23CF28E3B8F7EA0F22BE
            A3F8E5F15745F8B7FB355D6ABA4C9B255BCB65BAB29187996D26EFBADEA3D1BA
            11EF90396A606785C5527177A7CCADE5766D1AF1AB4A49FC56FBCC9FD82AFA20
            7C676458099BEC932AF72A3CD04FE04AFE75E73FB6368173A57C6ABEBF95185B
            EA96F04F0BE383B63589867D418FF51EB5C3FC1BF89F75F093C7369AE408D716
            D8305E5B29C79D0B11B80F704061EEA3B57DD9AAE8DE03FDA53C1503B491EA96
            59DF15C5BBECB9B472391EA8DEAAC3070383C574E2252C063BEB325784959F96
            DFE4654D2AF43D927AA3F36EBEEAFD89BC3F73A57C2ABBBEB88DA35D4B507960
            DC31BA35554DDFF7D2B8FC2A0D17F620F0669FA9A5C5EEA5AA6A76C8DB85A48E
            91AB7B332A8247D08AE83E387C73D0BE0B7859B46D15AD9BC41E4082CB4EB603
            6DA2E301DC0E1428E8A793C76C9196371B1C7C561B0C9B6D95428BC3B756ABB5
            8F8DFE3BDF45A8FC63F184D0B068FF00B4A58C30E84A9DA7F506BB3FD8E7FE4B
            7D87FD7A5C7FE815E2734CF712BCB2BB4923B16676392C4F24935ED9FB1CFF00
            C96FB0FF00AF4B8FFD02BDBC543D9E0A70ED1B7E071527CD593F33BDFDBD3FE4
            2DE0DFFAE175FF00A1455E3DFB3B78B346F047C57D2F57D7EE56D34B8639D649
            5A269402D132AFCAA093C91DABD87F6F4FF90B7837FEB85D7FE85157CA95CD97
            D3557011A6F669AFC59AE224E388725D2C7EABF85FC49A578B3C3D69AC68B702
            E74AB952D0CCB1B46180620FCAC011C83D4579AAFED3DF08DDC28F11400938E7
            4DB903F3F2AAE7ECCFFF002413C2DFF5EF37FE8E92BF398F5AF0B059752C455A
            B0937EEBB2FC7CBC8EEAD889538C2492D4FD51F136B53E85E11BFD5747D346B5
            3416E6E20B2B79027DA0019C2B007A8E4601CF6EB5F9C3F153E2BEB9F16FC45F
            DA7ACC8A8910296D670E4456E99E8A0F527B93C9FA0007D3DFB1CFC66FEDED23
            FE108D5A7CEA1A7C65F4F91CF32C03AC7F54EDFECFFBB5E6DFB5C7C13FF842BC
            427C57A45BEDD0F5494FDA238C7CB6D70793F457E48F4391C715D59742183C54
            A8565EF747DD7FC1FF0080658893AD495483D3AA3DFBF640FF009217A3FF00D7
            C5CFFE8E6AF82FC4DFF231EABFF5F72FFE866BEF4FD903FE485E8FFF005F173F
            FA39ABE0BF137FC8C7AAFF00D7DCBFFA19AECCBBFDEF13EBFAB31C47F069FA7F
            919B52DBFDF3F4A8AA5B7FBE7E95F468F3592EABFF00214BCFFAECFF00FA11AA
            B56B55FF0090A5E7FD767FFD08D55A4335ACBC5DAEE9B6A96D69AD6A16B6F1E7
            64305D4888B9393800E0724D64F5A28A9492D90EEC2A58AEA68619A18E5748A6
            00488AC42B8072323BE08CD454531055ED1B5ED4FC3B762EB4AD46EF4CB9031E
            759CCD13FE6A41AA3450D26ACC363B3BCF8CFE3CBFB636F3F8C35A7848C1517D
            22E47A1C1E7F1AE36491A5767762EEC72CCC7249F5349454461087C29229C9CB
            761562C352BBD2AE45C595D4D677001025B790A3807A8C839AAF455EE497753D
            7352D6DA36D4750BABF68C1086EA6690AE7AE37138E82A951450925A2035ACFC
            5DAEE9F6A96D6BAD6A36D6C830B0C37522228EBC00702B268A292496C87726B3
            BDB8D3AE52E6D2796D6E23394961728EBDB8239157EFBC59AE6A76AF6D79ACEA
            1776EF8DD0CF74EE8D8391904E3A8ACAA28714DDDA0B9A961E2BD6F4BB65B7B2
            D62FECEDD49222B7BA74419EBC038ACC77691D9DD8B3B1C9663924FAD2514249
            6A9082A5B7FBE7E95154B6FF007CFD2AD0992EABFF00214BCFFAECFF00FA11AA
            B56B55FF0090A5E7FD767FFD08D55A430A2BEE2FD927F67DF87FF13BE0C45A9F
            897C3B1EA3A81BE9E2FB48B89A27DA36E0651D7A66BD3EEFF619F84B72731E91
            7D6BED0EA129FF00D089AFCA71DE2465197632AE0B110A9CD4E4E2DA516B4EDE
            F5FF0003E82964989AD4A3560D59ABF5FF0023F33A8AFD227FD81FE1731E06B4
            BEC2F87F54A745FB05FC2C8C82D16B127B35F7F828AE77E28E416DAA7FE02BFC
            CBFEC1C6797DFF00F00FCDBA2BF4E2CFF622F8456A4193C3F73758FF009EDA8D
            C0FF00D05C5749A6FECB3F0A349C791E08D35F1D3ED3BE7FFD18CD9AE2ABE2BE
            4D1FE1D1A8FE515FFB71AC787F12F79457DFFE47E51D6C68BE0DD7FC4840D234
            3D4B5427A0B2B4926CFF00DF20D7EBAE91F0DBC23E1F20E99E16D174E23A1B5D
            3E28CFE61457440050001803B0AF0711E2EC76C360FF00F029FE8A3FA9D70E1C
            7F6EA7DCBFE09F957E1FFD93FE2BF88D93C8F06DEDAA31197D4192D828F52246
            07F219AF49D17FE09E7E3FBD0ADA8EB1A169A87AAACD2CD20FC0201FF8F57E86
            515F278AF14F3BADFC18C29AF24DBFC5B5F81E853C830B1F89B7F3FF0023E29D
            2FFE09BCA02B6A5E3B24F78ED74CC7FE3CD2FF004AE9ACBFE09D5E0A8C0FB5F8
            975E9CFF00D313047FCE36AFAC28AF9BADC7BC4959FBD8B6BD1457E513B63946
            0A3FF2EFF17FE67CCF07FC13F3E19C406FBCF10CDEEF7910FE510A9FFE1817E1
            7E31BB5BFAFDB97FF88AFA468AE07C63C40F578C9FDE6DFD9B83FF009F4BEE3E
            64B8FF00827CFC35981D9A8788A0FF0072F213FCE13589A87FC139FC27203F62
            F156B36E7B7DA238A5FE4AB5F5B515BD3E36E22A6EF1C64BE767F9A643CAF052
            DE9A3E1CD5FF00E09C17F18274BF1C5B5C1EC979A7B45FF8F2C8DFCABC07E37F
            ECF7E22F80B71A547AEDDE9D789A9F9A6DE4D3E4761FBBD9BB7064523FD62FAF
            7AFD61AF897FE0A49FEB3E1EFD350FFDB6AFD2F82F8DB3ACD339A380C6D45384
            F9AFEEA4F48C9AD525D51E266795E170F86956A51B356EAFBAEE7C5352DBFDF3
            F4A8AA5B7FBE7E95FD2E8F8664BAAFFC852F3FEBB3FF00E846AAD5AD57FE4297
            9FF5D9FF00F42355690CFD25FD82FF00E481C3FF00612B9FE6B5F45D7C15FB2E
            FED67E0EF841F0DE3F0D6BD67ABB5D2DDCB71F68B4823922DAF8C0E640D9E3D2
            BDE2C7F6E4F849778F3759BDB2CFFCF7D3A638FF00BE15ABF8EB8A78673AAD9C
            E2B114B093942536D3516EEAFE573F49C063B0B1C35384AA24D25D4F7DA2BC72
            DFF6BFF84174014F19C0B9FF009E967729FF00A1462AC37ED63F095464F8D6CB
            F08A63FF00B257C5BE1ECE13B3C1D4FF00C025FE47A9F5CC37FCFC8FDE8F5BA2
            BC5EEBF6C7F83F69F7BC60921F48AC2E9FF9458AC0D47F6EFF00855641BC9BBD
            52FF001D05BD830CFF00DF656BA29F0BE7957E0C154FFC024BF3444B1F858EF5
            63F7A3E87A2BE4AD5BFE0A2FE12801FECCF0B6B578474FB53C3003FF007CB3D7
            15A97FC144FC45A8C863D07C0F630487EE8B9B992E4FE48A95EED0F0FF0088EB
            EAF0DCABBCA515FADFF039259BE0A3A29DFD13FF0023EEAA2BF3FAE3F68EFDA2
            7C6A0AE97A4B69092F01ED74911AF3E8F3EE03EB9ACCB8F04FED03E31CFF006B
            78BEFACD1FEF4536B2E89F8A4391FA57AD4FC3CAF4FF00DF71B4A9F973393FBA
            CBF32E38EAB5BF81879CBE565F79FA1D75790594464B89E3B78C75795C28FCCD
            7377FF0015BC13A5922F7C61A05A11D44FA9C287F56AF81D7F643F116AB2F9BA
            BF8AED9A53D5C24939FCD8AD6ADAFEC6366807DA3C553CA7FE99592A7F3735DF
            0E0AC8E9FF001B32727FDDA6FF00CD9BA866F3F830B6F5923EC99FF688F8636C
            487F1E68248FF9E77C8FFF00A09355BFE1A63E16671FF09D68FF00F7FF00FF00
            AD5F2845FB1BF8747FACD77536FF007446BFFB29A94FEC75E17C71ACEAFF00F7
            D45FFC45742E13E175BE2EAFFE02BFC87F56CEDFFCB98FFE05FF0004FAD6DBF6
            86F86574709E3CD007FD74BF8D3FF4222B774EF899E10D5C8163E2BD12F49E82
            DF51864CFE4D5F134DFB1B68047EEB5FD493FDF48DBF90159977FB18444136BE
            2B753D966B10DFA8907F2A89707F0DCFF878F9C7D617FC9213A19D477C3C5FA4
            97EACFD0F8E449915E375911864329C83F8D7C4FFF000524FF0059F0F7E9A87F
            EDB579BC5FB2CF8E3C3AE65D03C5B6F038390D14F35AB1FF00BE41FE75E7DF1A
            74AF887A3AE8B6DE3BD62EB578D44DF607B9BE375B7EE79982C770FF00967D7D
            2BE8F8578470B96E75431B86C7C6AA8F37BBCAE32778B5A26DED7BBF23C6CD6A
            633EA9386230D282D35DD6EBB1E6552DBFDF3F4A8AA5B7FBE7E95FD108FCF992
            EABFF214BCFF00AECFFF00A11AAB56B55FF90A5E7FD767FF00D08D55A433E94F
            811F03FC29F107E1DA6A7ABDA4ED7C6EA588CD0DC327CA318E3A77F4AECAE3F6
            43F054C72977AC41EC97119FE719AB9FB287FC9268FF00EBF66FFD96BD8EBF05
            CDB38CC30F9857A74ABC94549D95F4DCFDC32BCA30188C0509D5A316DC55DDB5
            D8F056FD8EBC284FCBABEB007BBC47FF0069D3A3FD8EFC240FCFAB6B4C3FD996
            21FF00B4EBDE28AF37FD61CD7FE7FBFC3FC8F47FB032CFF9F0BF1FF33C56DFF6
            49F03C07E79355B8F692E547FE8282B6ACBF668F87966413A1B5CB0EF3DDCC7F
            40C07E95EA14573CF3ACCAA7C58897DED7E46F0C9F2E87C3423F727F99C969DF
            08FC17A560DBF85F4A0C3A3496AB230FC58135D359E9F6BA7C7E5DADB436D1FF
            007618C20FC854F4579B53115AB7F166E5EADB3D1A742952D29C12F449051451
            5CE6E1451556EB55B2B1CFDA6F2DEDF1FF003D6555FE66A945CB44AE26D455DB
            2D51585378F3C356E712F88B4A8CFF00B77B10FF00D9AA1FF8591E12271FF094
            E8B9FF00B0843FFC556EB0D5DED4DFDCCC1E2682DE6BEF47474561C3E39F0DDC
            9C45E20D2A5FF72F623FFB356ADADFDADF0CDBDCC3703D629037F2A8951A90F8
            A2D7C8B8D5A73F8649FCC9EBE63FDB4BEFF83FE979FF00B42BE9CAF98FF6D2FB
            FE0FFA5E7FED0AFA6E16FF0091C51FFB7BFF004967CE7137FC8AAB7CBFF4A47C
            CD52DBFDF3F4A8AA5B7FBE7E95FD068FC1992EABFF00214BCFFAECFF00FA11AA
            B56B55FF0090A5E7FD767FFD08D55A433E93F801F1C7C29E04F03268FACDD5C5
            B5D0B99252CB6ECE9B5B18E573E9E95EB96BFB43FC3CBB03678921427B4B04B1
            FF00E8482BE59F02FC3AD33C51E1D5BCBA92E639CC8C9985D40C0E9C106B5E4F
            825A71FF0057A8DD2FFBCAA7FA0AFCCB30C9B28C462AA54AB52719B6EF6B5AFF
            00733F6DCAB07C4BF51A33C352A73A6E2B96EECEDD2FAAD4FA8A1F8CDE069C7C
            BE2AD2C7FBF70ABFCF1531F8B9E09519FF0084B347FC2F633FD6BE513F042DBB
            6AB28FAC23FC69CBF042D73F36AB311ED101FD6BCB7C3B94F4C44BEEFF00807A
            EB0FC53B3C1C3FF035FF00C91F51CFF1B3C096F9DFE29D38FF00B92EFF00E59A
            C9BCFDA47E1E5983FF0013F1330FE186D666CFE3B31FAD7CF317C13D287FACBE
            BC7FF7762FF4357A0F83FE1F8B1B85D4DFF5D25C7F2028590E4F1F8AACDFA597
            E86D1C071454FF009754A3EB26FF0026CF56D43F6B9F05DA822DEDB55BD6EDE5
            C08ABF9B383FA572FA9FED9D0AE469FE1777F47BABC0BFF8EAA9FE75896DF0E7
            C396B8D9A5C4C7FE9A333FF326B5ED344D3AC31F66B0B6B723BC50AAFF00215D
            31CBB25A5B5194BD656FC8E9870EF10D6FE362E10FF0C79BF348C2B9FDA7FE21
            6BA0A693A25A5B2B70AF0DA492B0FC4B6DFD2B22E7C53F18BC419336AF796A8D
            DE2922B6C7E09835E83457642784A1FC0C2C17AABBFBD9D90E0A753FDF31D567
            FE16A2BEED4F2A9FC07E35D672752F10BCD9EBF68BD9A53FA8FEB5145F042E1B
            997578D4F7DB096FFD9857AD515D4B34C4455A168AF248EB8F02649BD484A6FC
            E72FD1A3CB97E07463EF6B0C7E96E07FECD4FF00F851F6F8FF0090B4B9FF00AE
            23FC6BD3A8A9FED4C67F3FE0BFC8E95C15902FF9865FF814BFF923CB5FE0721F
            B9ACB0FF007ADB3FFB35557F8277B136E835588B0E85A364FE44D7AE5154B35C
            5AFB7F82FF002329F036413DA85BD252FF0033CBADBC33F10F40C1D37C477080
            745B6D42541F91C0AE73E236B1E32D4974D87C5B752DD083CCFB2B4A636233B7
            7FCCBC9E8BD7FC6BDD2BCABE3975D17FEDB7FEC95DD80C57B7C5414E9C6FAEB6
            D76EE7C671470A60F2BCA6B62B0D52A2E5E5F75CAF177925AAB79DF73CB2A5B7
            FBE7E95154B6FF007CFD2BED51F81B25D57FE42979FF005D9FFF00423556AD6A
            BFF214BCFF00AECFFF00A11AAB4867B97C20FF00913D3FEBBBFF004AEDABCBBE
            1A78CF46D17C38B697B7A2DEE04ACDB59188C1E9C818AED62F1BE8137DDD5ED0
            7FBF285FE75F9E63A855FACD49723B36FA33FACF86B33C02CA70D49D78732845
            35CCAE9DBAABDCDCA2B393C47A4CBF7354B26FA5C21FEB4F3AE69A073A85A8FF
            00B6EBFE35E6FB39FF002B3EB562F0ED5D548FDE8BD456649E27D1E2FBFAAD92
            FD6E107F5AA73F8F7C3D6F9DDAB5B1FF0071B7FF002CD5AA1565B41FDCCC6A66
            582A5AD4AF05EB24BF537E8AE3AE7E2C78720CECB996E31DA385BFF6602B26EB
            E3669C99FB3E9F7331FF00A68CA9FC89AE98E5F8A9ED4DFE5F99E357E29C930F
            F1E2A3F27CDFFA4DCF47A2BC7EF3E36DFC808B5D3ADE0F432BB498FCB158777F
            14BC4775902F56053DA28947EA4135DB0C9B152F8ACBE7FE573E7311E21E4B47
            F86E53F48DBFF4A68F7CA2BE6DB8F16EB7779F3756BC607B09980FC81ACE9AF2
            7B8CF9B3C9267FBEE4D7647229FDAA8BEEFF00863C0ABE2761D7F0B0ADFAC92F
            C933E9E7BA8633879A35FAB014CFED1B5CE3ED30FF00DFC15F2FD15AFF00612E
            B53F0FF8270BF13EA74C22FF00C0FF00FB53EA34B98A4FB92A37FBAC0D4B5F2B
            D4F06A1756DFEA6E668BFDC723F954BC87B54FC3FE09B53F13D7FCBCC27DD3FF
            00ED4FA86BCABE3975D17FEDB7FEC95C35AF8DB5EB3C797AB5D103B492171F93
            6699AF78AB52F12A5B2EA3389CDBEED8C1154F38CE7007A0AD7079555C362235
            5C934BFC8E1CFF008E3059CE5557050A528CE5CB6BD9AD249EF7BF4EC6454B6F
            F7CFD2A2A96DFEF9FA57D4A3F1564BAAFF00C852F3FEBB3FFE846AAD5AD57FE4
            2979FF005D9FFF0042355690C28A28A0028A28A0028A28A0028A28A0028A28A0
            028A28A0028A28A0028A28A0028A28A002A5B7FBE7E95154B6FF007CFD29A133
            D4F51FF9085D7FD756FE66ABD145318514514005145140051451400514514005
            14514005145140051451400514514005145140053E2FBC7E945140743FFFD9}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Date: TfrxMemoView
          Left = 646.299630000000000000
          Top = 56.692950000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
        object dataini: TfrxMemoView
          Left = 283.464750000000000000
          Top = 52.913420000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Memo.UTF8W = (
            '[dataini]')
        end
        object datafim: TfrxMemoView
          Left = 377.953000000000000000
          Top = 52.913420000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Memo.UTF8W = (
            '[datafim]')
        end
        object Memo11: TfrxMemoView
          Left = 102.047310000000000000
          Top = 52.913420000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Tipo:')
        end
        object Memo12: TfrxMemoView
          Left = 264.567100000000000000
          Top = 52.913420000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'De:')
        end
        object Memo13: TfrxMemoView
          Left = 355.275820000000000000
          Top = 52.913420000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'At'#233':')
        end
        object tipomov: TfrxMemoView
          Left = 128.504020000000000000
          Top = 52.913420000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            '[tipomov]')
        end
        object Memo15: TfrxMemoView
          Left = 616.063390000000000000
          Top = 56.692950000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Data:')
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        Height = 22.677180000000000000
        Top = 117.165430000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Top = 3.779527559055120000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'TICKET')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 52.913420000000000000
          Top = 3.779527559055120000
          Width = 56.692950000000000000
          Height = 15.118110236220500000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'PLACA1')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 502.677490000000000000
          Top = 3.779527560000000000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Ent. HTNUTRI')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Top = 20.897650000000000000
          Width = 1043.150280000000000000
          ShowHint = False
          Diagonal = True
        end
        object Memo2: TfrxMemoView
          Left = 113.385900000000000000
          Top = 3.779527560000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'FORNECEDOR')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 359.055350000000000000
          Top = 3.779527560000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'H.Saida Forn.')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 616.063390000000000000
          Top = 3.779527560000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Transito')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 782.362710000000000000
          Top = 3.779527560000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Observa'#231#227'o')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 22.677180000000000000
        Top = 200.315090000000000000
        Width = 1046.929810000000000000
        DataSet = frxDtsBusca
        DataSetName = 'frxDtsBusca'
        RowCount = 0
        object frxDtsBuscaPLACA1: TfrxMemoView
          Left = 49.133890000000000000
          Top = 3.779527559055120000
          Width = 56.692950000000000000
          Height = 15.118110236220500000
          ShowHint = False
          DataField = 'PLACA1'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."PLACA1"]')
        end
        object frxDtsBuscaDATAENT: TfrxMemoView
          Left = 502.677490000000000000
          Top = 3.779527560000000000
          Width = 113.385900000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'DATAENT'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."DATAENT"]')
        end
        object Line3: TfrxLineView
          Left = 782.362710000000000000
          Top = 18.897650000000000000
          Width = 260.787570000000000000
          ShowHint = False
          Frame.Typ = [ftTop]
        end
        object mMin: TfrxMemoView
          Left = 729.449290000000000000
          Top = 3.779530000000000000
          Width = 37.795275590000000000
          Height = 15.118110240000000000
          ShowHint = False
          Memo.UTF8W = (
            'MIN')
        end
        object mHora: TfrxMemoView
          Left = 653.858690000000000000
          Top = 3.779530000000000000
          Width = 37.795275590000000000
          Height = 15.118110240000000000
          ShowHint = False
          Memo.UTF8W = (
            'HOR')
        end
        object frxDtsBuscaTICKET: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000000000
          Width = 45.354335590000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'TICKET'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."TICKET"]')
        end
        object frxDtsBuscaHORAS: TfrxMemoView
          Left = 616.063390000000000000
          Top = 3.779530000000000000
          Width = 37.795275590000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'HORAS'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDtsBusca."HORAS"]')
        end
        object frxDtsBuscaMINUTOS: TfrxMemoView
          Left = 691.653990000000000000
          Top = 3.779530000000000000
          Width = 37.795275590000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'MINUTOS'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDtsBusca."MINUTOS"]')
        end
        object frxDtsBuscaFORNECE: TfrxMemoView
          Left = 113.385900000000000000
          Top = 3.779527559055118000
          Width = 238.110390000000000000
          Height = 15.118110236220470000
          ShowHint = False
          DataField = 'FORNECE'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."FORNECE"]')
        end
        object frxDtsBuscaDATANOT: TfrxMemoView
          Left = 359.055350000000000000
          Top = 3.779530000000000000
          Width = 143.622140000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'DATANOT'
          DataSet = frxDtsBusca
          DataSetName = 'frxDtsBusca'
          Memo.UTF8W = (
            '[frxDtsBusca."DATANOT"]')
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 283.464750000000000000
        Width = 1046.929810000000000000
        object Memo14: TfrxMemoView
          Left = 646.299630000000000000
          Top = 3.779530000000020000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'P'#225'gina:')
        end
        object Page: TfrxMemoView
          Left = 684.094930000000000000
          Top = 3.779529999999970000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Page]')
          ParentFont = False
        end
      end
    end
  end
  object cdsRastro: TClientDataSet
    Active = True
    Aggregates = <>
    Params = <>
    Left = 588
    Top = 393
    Data = {
      9E0000009619E0BD0100000018000000070000000000030000009E0006544943
      4B4554040001000000000006504C414341310100490000000100055749445448
      02000200080007464F524E454345010049000000010005574944544802000200
      1E0007444154414E4F5408000800000000000744415441454E54080008000000
      000005484F5241530400010000000000074D494E55544F530400010000000000
      0000}
    object cdsRastroTICKET: TIntegerField
      FieldName = 'TICKET'
    end
    object cdsRastroPLACA1: TStringField
      FieldName = 'PLACA1'
      Size = 8
    end
    object cdsRastroFORNECE: TStringField
      FieldName = 'FORNECE'
      Size = 30
    end
    object cdsRastroDATANOT: TDateTimeField
      FieldName = 'DATANOT'
    end
    object cdsRastroDATAENT: TDateTimeField
      FieldName = 'DATAENT'
    end
    object cdsRastroHORAS: TIntegerField
      FieldName = 'HORAS'
    end
    object cdsRastroMINUTOS: TIntegerField
      FieldName = 'MINUTOS'
    end
  end
end
