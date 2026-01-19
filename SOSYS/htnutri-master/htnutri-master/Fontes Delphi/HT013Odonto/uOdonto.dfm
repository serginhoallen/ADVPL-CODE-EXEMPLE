object frmOdonto: TfrmOdonto
  Left = 0
  Top = 0
  Caption = 'HT013 Recibo de Conv'#234'nio - 24062015 1211'
  ClientHeight = 628
  ClientWidth = 827
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object gbbCab: TGroupBox
    Left = 8
    Top = 0
    Width = 811
    Height = 433
    Caption = 'Recibo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 20
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
      FocusControl = DBEdit1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 104
      Top = 20
      Width = 70
      Height = 13
      Caption = 'Nome Pagante'
      FocusControl = DBEdit2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 16
      Top = 64
      Width = 91
      Height = 13
      Caption = 'CNPJ/CPF Pagante'
      FocusControl = DBEdit3
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 16
      Top = 104
      Width = 75
      Height = 13
      Caption = 'Ender. Pagante'
      FocusControl = DBEdit4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 16
      Top = 144
      Width = 96
      Height = 13
      Caption = 'cont.Ender Pagante'
      FocusControl = DBEdit5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 16
      Top = 184
      Width = 82
      Height = 13
      Caption = 'Nome Recebedor'
      FocusControl = DBEdit6
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 560
      Top = 184
      Width = 103
      Height = 13
      Caption = 'CNPJ/CPF Recebedor'
      FocusControl = DBEdit7
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 16
      Top = 224
      Width = 74
      Height = 13
      Caption = 'M'#234's Refer'#234'ncia'
      FocusControl = DBEdit9
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 16
      Top = 264
      Width = 55
      Height = 13
      Caption = 'Vencimento'
      FocusControl = DBEdit10
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object DBEdit1: TDBEdit
      Left = 16
      Top = 36
      Width = 82
      Height = 22
      DataField = 'CODIGO'
      DataSource = dtsCab
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 104
      Top = 36
      Width = 524
      Height = 22
      DataField = 'PAGNOM'
      DataSource = dtsCab
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object DBEdit3: TDBEdit
      Left = 16
      Top = 80
      Width = 238
      Height = 22
      DataField = 'PAGCPF'
      DataSource = dtsCab
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object DBEdit4: TDBEdit
      Left = 16
      Top = 120
      Width = 654
      Height = 22
      DataField = 'PAGEND1'
      DataSource = dtsCab
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object DBEdit5: TDBEdit
      Left = 16
      Top = 160
      Width = 654
      Height = 22
      DataField = 'PAGEND2'
      DataSource = dtsCab
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object DBEdit6: TDBEdit
      Left = 16
      Top = 200
      Width = 524
      Height = 22
      DataField = 'RECNOM'
      DataSource = dtsCab
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object DBEdit7: TDBEdit
      Left = 560
      Top = 200
      Width = 238
      Height = 22
      DataField = 'RECCPF'
      DataSource = dtsCab
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object DBEdit9: TDBEdit
      Left = 16
      Top = 240
      Width = 394
      Height = 22
      DataField = 'MESREF'
      DataSource = dtsCab
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object DBEdit10: TDBEdit
      Left = 16
      Top = 280
      Width = 394
      Height = 22
      DataField = 'VENCIM'
      DataSource = dtsCab
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object DBGrid1: TDBGrid
      Left = 16
      Top = 308
      Width = 782
      Height = 120
      TabStop = False
      DataSource = dtsCab
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      OnTitleClick = DBGrid1TitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'CODIGO'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PAGNOM'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RECNOM'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MESREF'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VENCIM'
          Visible = True
        end>
    end
    object btnInclui: TButton
      Left = 538
      Top = 246
      Width = 75
      Height = 25
      Caption = 'Inclui'
      TabOrder = 10
      OnClick = btnIncluiClick
    end
    object btnAltera: TButton
      Left = 619
      Top = 246
      Width = 75
      Height = 25
      Caption = 'Altera'
      TabOrder = 11
      OnClick = btnAlteraClick
    end
    object btnConfirma: TButton
      Left = 619
      Top = 277
      Width = 75
      Height = 25
      Caption = 'Confirma'
      TabOrder = 12
      OnClick = btnConfirmaClick
    end
    object btnExcPag: TButton
      Left = 538
      Top = 277
      Width = 75
      Height = 25
      Caption = 'Exclui'
      TabOrder = 13
      OnClick = btnExcPagClick
    end
    object btnImprime: TButton
      Left = 712
      Top = 277
      Width = 75
      Height = 25
      Caption = 'Imprime'
      TabOrder = 14
      OnClick = btnImprimeClick
    end
  end
  object gbbDepend: TGroupBox
    Left = 8
    Top = 439
    Width = 811
    Height = 181
    Caption = 'Dependentes/Segurados'
    TabOrder = 1
    object Label8: TLabel
      Left = 696
      Top = 40
      Width = 46
      Height = 19
      Caption = 'Label8'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object DBGrid2: TDBGrid
      Left = 16
      Top = 24
      Width = 473
      Height = 145
      DataSource = dtsDet
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'NOME'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALOR'
          Visible = True
        end>
    end
    object btnExcDep: TButton
      Left = 522
      Top = 140
      Width = 75
      Height = 25
      Caption = 'Exclui'
      TabOrder = 1
      OnClick = btnExcDepClick
    end
    object pnlStDet: TPanel
      Left = 522
      Top = 29
      Width = 113
      Height = 41
      Caption = 'CONSULTA'
      TabOrder = 2
    end
  end
  object pnlStCab: TPanel
    Left = 682
    Top = 25
    Width = 113
    Height = 41
    Caption = 'CONSULTA'
    TabOrder = 2
  end
  object adoHttec: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=ppmdrax;Persist Security Info=True;' +
      'User ID=sa;Initial Catalog=HTTEC;Data Source=HTSQL2014\SQL2014'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 40
    Top = 8
  end
  object qryCab: TADOQuery
    Active = True
    Connection = adoHttec
    CursorType = ctStatic
    BeforePost = qryCabBeforePost
    AfterScroll = qryCabAfterScroll
    Parameters = <>
    SQL.Strings = (
      'SELECT TOP 50 * FROM ODO_CAB')
    Left = 288
    Top = 64
    object qryCabCODIGO: TWideStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGO'
      FixedChar = True
      Size = 6
    end
    object qryCabPAGNOM: TWideStringField
      DisplayLabel = 'Nome Pagante'
      FieldName = 'PAGNOM'
      FixedChar = True
      Size = 40
    end
    object qryCabPAGCPF: TWideStringField
      DisplayLabel = 'CPF Pagante'
      FieldName = 'PAGCPF'
      FixedChar = True
      Size = 18
    end
    object qryCabPAGEND1: TWideStringField
      DisplayLabel = 'Ender. Pagante'
      FieldName = 'PAGEND1'
      FixedChar = True
      Size = 50
    end
    object qryCabPAGEND2: TWideStringField
      DisplayLabel = 'cont.Ender Pagante'
      FieldName = 'PAGEND2'
      FixedChar = True
      Size = 50
    end
    object qryCabRECNOM: TWideStringField
      DisplayLabel = 'Nome Recebedor'
      FieldName = 'RECNOM'
      FixedChar = True
      Size = 40
    end
    object qryCabRECCPF: TWideStringField
      DisplayLabel = 'CPF Recebedor'
      FieldName = 'RECCPF'
      FixedChar = True
      Size = 18
    end
    object qryCabRECIBO: TIntegerField
      DisplayLabel = 'Num. Recibo'
      FieldName = 'RECIBO'
      ReadOnly = True
    end
    object qryCabMESREF: TWideStringField
      DisplayLabel = 'M'#234's Refer'#234'ncia'
      FieldName = 'MESREF'
      FixedChar = True
      Size = 30
    end
    object qryCabVENCIM: TWideStringField
      DisplayLabel = 'Vencimento'
      FieldName = 'VENCIM'
      FixedChar = True
      Size = 30
    end
  end
  object qryDet: TADOQuery
    Active = True
    Connection = adoHttec
    CursorType = ctStatic
    BeforePost = qryDetBeforePost
    AfterPost = qryCabAfterScroll
    Parameters = <>
    SQL.Strings = (
      'SELECT TOP 50 * FROM ODO_DET')
    Left = 328
    Top = 64
    object qryDetCODIGO: TWideStringField
      FieldName = 'CODIGO'
      FixedChar = True
      Size = 6
    end
    object qryDetNOME: TWideStringField
      FieldName = 'NOME'
      Required = True
      FixedChar = True
      Size = 40
    end
    object qryDetVALOR: TFloatField
      FieldName = 'VALOR'
      currency = True
    end
    object qryDetSEQ: TIntegerField
      FieldName = 'SEQ'
    end
  end
  object qryAux: TADOQuery
    Connection = adoHttec
    Parameters = <>
    Left = 368
    Top = 64
  end
  object dtsCab: TDataSource
    AutoEdit = False
    DataSet = qryCab
    OnStateChange = dtsCabStateChange
    Left = 288
    Top = 112
  end
  object dtsDet: TDataSource
    DataSet = qryDet
    OnStateChange = dtsDetStateChange
    Left = 328
    Top = 112
  end
  object frxDataCab: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSource = dtsCab
    BCDToCurrency = False
    Left = 504
    Top = 64
  end
  object frxReport1: TfrxReport
    Version = '4.13.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41996.579315405100000000
    ReportOptions.LastChange = 41999.318818842590000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 584
    Top = 64
    Datasets = <
      item
        DataSet = frxDataCab
        DataSetName = 'frxDBDataset1'
      end
      item
        DataSet = frxDataDet
        DataSetName = 'frxDBDataset2'
      end>
    Variables = <
      item
        Name = ' Vars'
        Value = Null
      end
      item
        Name = 'Reais'
        Value = Null
      end
      item
        Name = 'Recebemos'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Shape1: TfrxShapeView
          Left = 3.779527560000000000
          Width = 710.551181100000000000
          Height = 117.165430000000000000
          ShowHint = False
          Frame.Width = 2.000000000000000000
        end
        object frxDBDataset1PAGNOM: TfrxMemoView
          Left = 13.228355000000000000
          Top = 3.779530000000000000
          Width = 691.653990000000000000
          Height = 37.795300000000000000
          ShowHint = False
          DataField = 'PAGNOM'
          DataSet = frxDataCab
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."PAGNOM"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 11.338590000000000000
          Top = 49.133890000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'CNPJ/CPF')
        end
        object frxDBDataset1PAGCPF: TfrxMemoView
          Left = 86.929190000000000000
          Top = 49.133890000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'PAGCPF'
          DataSet = frxDataCab
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."PAGCPF"]')
        end
        object Memo2: TfrxMemoView
          Left = 11.338590000000000000
          Top = 71.811070000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Endere'#231'o')
        end
        object frxDBDataset1PAGEND1: TfrxMemoView
          Left = 86.929190000000000000
          Top = 71.811070000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'PAGEND1'
          DataSet = frxDataCab
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."PAGEND1"]')
        end
        object frxDBDataset1PAGEND2: TfrxMemoView
          Left = 86.929190000000000000
          Top = 94.488250000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'PAGEND2'
          DataSet = frxDataCab
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."PAGEND2"]')
        end
        object frxDBDataset1RECIBO: TfrxMemoView
          Left = 585.827150000000000000
          Top = 79.370130000000000000
          Width = 113.385900000000000000
          Height = 26.456710000000000000
          ShowHint = False
          DataField = 'RECIBO'
          DataSet = frxDataCab
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '00000#'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."RECIBO"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 22.677180000000000000
        Top = 325.039580000000000000
        Width = 718.110700000000000000
        DataSet = frxDataDet
        DataSetName = 'frxDBDataset2'
        RowCount = 0
        object frxDBDataset2NOME: TfrxMemoView
          Left = 41.574830000000000000
          Width = 351.496290000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'NOME'
          DataSet = frxDataDet
          DataSetName = 'frxDBDataset2'
          Memo.UTF8W = (
            '[frxDBDataset2."NOME"]')
        end
        object frxDBDataset2VALOR: TfrxMemoView
          Left = 423.307360000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'VALOR'
          DataSet = frxDataDet
          DataSetName = 'frxDBDataset2'
          Memo.UTF8W = (
            '[frxDBDataset2."VALOR"]')
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        Height = 102.047310000000000000
        Top = 162.519790000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 306.141930000000000000
          Top = 3.779530000000000000
          Width = 105.826840000000000000
          Height = 26.456710000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'RECIBO')
          ParentFont = False
        end
        object Reais: TfrxMemoView
          Left = 578.268090000000000000
          Top = 3.779530000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[Reais]')
          ParentFont = False
        end
        object Recebemos: TfrxMemoView
          Left = 11.338590000000000000
          Top = 34.015770000000000000
          Width = 695.433520000000000000
          Height = 60.472480000000000000
          ShowHint = False
          Memo.UTF8W = (
            '[Recebemos]')
        end
      end
      object ColumnFooter1: TfrxColumnFooter
        Height = 162.519790000000000000
        Top = 408.189240000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Left = 11.338590000000000000
          Top = 34.015770000000000000
          Width = 355.275820000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Pelo que passo(amos) o presente recibo dando quita'#231#227'o.')
        end
        object Memo5: TfrxMemoView
          Left = 151.181200000000000000
          Top = 64.252010000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'Camaqu'#227',')
        end
        object frxDBDataset1VENCIM: TfrxMemoView
          Left = 226.771800000000000000
          Top = 64.252010000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'VENCIM'
          DataSet = frxDataCab
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."VENCIM"]')
        end
        object Line1: TfrxLineView
          Left = 132.283550000000000000
          Top = 113.385900000000000000
          Width = 385.512060000000000000
          ShowHint = False
          Frame.Typ = [ftTop]
        end
        object frxDBDataset1RECNOM: TfrxMemoView
          Left = 154.960730000000000000
          Top = 86.929190000000000000
          ShowHint = False
          DataField = 'RECNOM'
          DataSet = frxDataCab
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."RECNOM"]')
        end
        object frxDBDataset1RECNOM1: TfrxMemoView
          Left = 151.181200000000000000
          Top = 120.944960000000000000
          Width = 321.260050000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'RECNOM'
          DataSet = frxDataCab
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."RECNOM"]')
        end
        object frxDBDataset1RECCPF: TfrxMemoView
          Left = 230.551330000000000000
          Top = 139.842610000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'RECCPF'
          DataSet = frxDataCab
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."RECCPF"]')
        end
        object Memo6: TfrxMemoView
          Left = 151.181200000000000000
          Top = 139.842610000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'CNPJ/CPF')
        end
      end
    end
  end
  object frxDataDet: TfrxDBDataset
    UserName = 'frxDBDataset2'
    CloseDataSource = False
    DataSource = dtsDet
    BCDToCurrency = False
    Left = 440
    Top = 64
  end
end
