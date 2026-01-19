object Form2: TForm2
  Left = 360
  Top = 0
  Caption = 'HT015 Manuten'#231#227'o de Documentos Fiscais -17112019 1453'
  ClientHeight = 781
  ClientWidth = 1033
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
  object PageControl1: TPageControl
    Left = 8
    Top = 8
    Width = 1018
    Height = 769
    ActivePage = TabSheet1
    TabOrder = 0
    object tbsView: TTabSheet
      Caption = 'GERAL'
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label1: TLabel
        Left = 3
        Top = 72
        Width = 36
        Height = 13
        Caption = 'CAB NF'
      end
      object Label2: TLabel
        Left = 3
        Top = 91
        Width = 40
        Height = 13
        Caption = 'SF1/SF2'
      end
      object Label3: TLabel
        Left = 3
        Top = 180
        Width = 45
        Height = 13
        Caption = 'ITENS NF'
      end
      object Label4: TLabel
        Left = 3
        Top = 199
        Width = 42
        Height = 13
        Caption = 'SD1/SD2'
      end
      object Label5: TLabel
        Left = 3
        Top = 285
        Width = 49
        Height = 13
        Caption = 'LIVRO FIS'
      end
      object Label6: TLabel
        Left = 3
        Top = 304
        Width = 18
        Height = 13
        Caption = 'SF3'
      end
      object Label7: TLabel
        Left = 3
        Top = 357
        Width = 19
        Height = 13
        Caption = 'EFD'
      end
      object Label8: TLabel
        Left = 3
        Top = 376
        Width = 18
        Height = 13
        Caption = 'SFT'
      end
      object Label9: TLabel
        Left = 3
        Top = 462
        Width = 70
        Height = 13
        Caption = 'LANC DOC FIS'
      end
      object Label10: TLabel
        Left = 3
        Top = 481
        Width = 21
        Height = 13
        Caption = 'CDA'
      end
      object Label11: TLabel
        Left = 4
        Top = 567
        Width = 80
        Height = 13
        Caption = 'IMPOSTOS SPED'
      end
      object Label12: TLabel
        Left = 4
        Top = 586
        Width = 20
        Height = 13
        Caption = 'CD2'
      end
      object Label13: TLabel
        Left = 3
        Top = 672
        Width = 55
        Height = 13
        Caption = 'COMPL IMP'
      end
      object Label14: TLabel
        Left = 3
        Top = 691
        Width = 20
        Height = 13
        Caption = 'CD5'
      end
      object Label21: TLabel
        Left = 856
        Top = 75
        Width = 78
        Height = 13
        Caption = 'Valor Destacado'
      end
      object Label22: TLabel
        Left = 856
        Top = 121
        Width = 98
        Height = 13
        Caption = 'Campos Com o Valor'
      end
      object Label15: TLabel
        Left = 8
        Top = 7
        Width = 20
        Height = 13
        Caption = 'Filial'
      end
      object Label16: TLabel
        Left = 72
        Top = 8
        Width = 47
        Height = 13
        Caption = 'Opera'#231#227'o'
      end
      object Label17: TLabel
        Left = 129
        Top = 8
        Width = 54
        Height = 13
        Caption = 'Documento'
      end
      object Label18: TLabel
        Left = 216
        Top = 8
        Width = 24
        Height = 13
        Caption = 'S'#233'rie'
      end
      object Label19: TLabel
        Left = 255
        Top = 8
        Width = 31
        Height = 13
        Caption = 'Cli/For'
      end
      object Label20: TLabel
        Left = 328
        Top = 8
        Width = 70
        Height = 13
        Caption = 'Destacar Valor'
      end
      object Label23: TLabel
        Left = 870
        Top = 3
        Width = 107
        Height = 36
        Caption = 'Visualiza'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -29
        Font.Name = 'Impact'
        Font.Style = []
        ParentFont = False
      end
      object dbgCab: TDBGrid
        Left = 90
        Top = 75
        Width = 752
        Height = 99
        DataSource = dtm.dtscab
        TabOrder = 8
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgCabDrawColumnCell
      end
      object dbgIt: TDBGrid
        Left = 90
        Top = 180
        Width = 752
        Height = 99
        DataSource = dtm.dtsit
        TabOrder = 9
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgCabDrawColumnCell
      end
      object dbgF3: TDBGrid
        Left = 90
        Top = 285
        Width = 752
        Height = 66
        DataSource = dtm.dtsf3
        TabOrder = 10
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgCabDrawColumnCell
      end
      object dbgFt: TDBGrid
        Left = 90
        Top = 357
        Width = 752
        Height = 99
        DataSource = dtm.dtsft
        TabOrder = 11
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgCabDrawColumnCell
      end
      object dbgCDA: TDBGrid
        Left = 90
        Top = 462
        Width = 752
        Height = 99
        DataSource = dtm.dtscda
        TabOrder = 12
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgCabDrawColumnCell
      end
      object dbgCD2: TDBGrid
        Left = 90
        Top = 567
        Width = 752
        Height = 99
        DataSource = dtm.dtscd2
        TabOrder = 13
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgCabDrawColumnCell
      end
      object dbgCD5: TDBGrid
        Left = 90
        Top = 672
        Width = 752
        Height = 66
        DataSource = dtm.dtscd5
        TabOrder = 14
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        OnDrawColumnCell = dbgCabDrawColumnCell
      end
      object vDestac: TEdit
        Left = 856
        Top = 94
        Width = 121
        Height = 21
        TabStop = False
        ReadOnly = True
        TabOrder = 15
      end
      object Memo1: TMemo
        Left = 848
        Top = 140
        Width = 137
        Height = 420
        TabStop = False
        ReadOnly = True
        TabOrder = 16
      end
      object vdoc: TEdit
        Left = 125
        Top = 26
        Width = 72
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 2
      end
      object vserie: TEdit
        Left = 216
        Top = 26
        Width = 33
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 3
      end
      object cbbFil: TComboBox
        Left = 8
        Top = 26
        Width = 47
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 0
        Text = '01'
        Items.Strings = (
          '01'
          '21'
          '41'
          '45')
      end
      object cbbTm: TComboBox
        Left = 72
        Top = 26
        Width = 41
        Height = 21
        CharCase = ecUpperCase
        ItemIndex = 0
        TabOrder = 1
        Text = 'E'
        Items.Strings = (
          'E'
          'S')
      end
      object OK: TButton
        Left = 771
        Top = 8
        Width = 75
        Height = 39
        Caption = 'OK'
        TabOrder = 7
        OnClick = OKClick
      end
      object vclifor: TEdit
        Left = 255
        Top = 26
        Width = 57
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 4
      end
      object vValor: TEdit
        Left = 328
        Top = 26
        Width = 121
        Height = 21
        CharCase = ecUpperCase
        TabOrder = 5
      end
      object rdgCampos: TRadioGroup
        Left = 472
        Top = 0
        Width = 273
        Height = 47
        Caption = 'Campos'
        Columns = 3
        ItemIndex = 0
        Items.Strings = (
          'Nfe'
          'Cte'
          'Todos')
        TabOrder = 6
      end
    end
    object ComplExportacao: TTabSheet
      Caption = 'ComplExportacao'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ImageIndex = 1
      ParentFont = False
      OnShow = ComplExportacaoShow
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label24: TLabel
        Left = 184
        Top = 123
        Width = 45
        Height = 13
        Caption = 'Data Reg'
      end
      object Label25: TLabel
        Left = 28
        Top = 120
        Width = 39
        Height = 13
        Caption = 'Data DE'
      end
      object Label26: TLabel
        Left = 344
        Top = 123
        Width = 47
        Height = 13
        Caption = 'Data CHC'
      end
      object Label27: TLabel
        Left = 504
        Top = 77
        Width = 55
        Height = 13
        Caption = 'Data Averb'
      end
      object btnSeleFat: TButton
        Left = 206
        Top = 30
        Width = 131
        Height = 25
        Caption = 'Seleciona Notas'
        TabOrder = 11
        OnClick = btnSeleFatClick
      end
      object lblInvoice: TLabeledEdit
        Left = 79
        Top = 32
        Width = 121
        Height = 22
        CharCase = ecUpperCase
        EditLabel.Width = 35
        EditLabel.Height = 13
        EditLabel.Caption = 'Invoice'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object lblNumDE: TLabeledEdit
        Left = 26
        Top = 96
        Width = 97
        Height = 22
        CharCase = ecUpperCase
        EditLabel.Width = 37
        EditLabel.Height = 13
        EditLabel.Caption = 'Num DE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        MaxLength = 14
        ParentFont = False
        TabOrder = 2
      end
      object lblNumReg: TLabeledEdit
        Left = 179
        Top = 96
        Width = 97
        Height = 22
        CharCase = ecUpperCase
        EditLabel.Width = 43
        EditLabel.Height = 13
        EditLabel.Caption = 'Num Reg'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        MaxLength = 12
        ParentFont = False
        TabOrder = 4
      end
      object lblCHCEmb: TLabeledEdit
        Left = 344
        Top = 96
        Width = 121
        Height = 22
        CharCase = ecUpperCase
        EditLabel.Width = 44
        EditLabel.Height = 13
        EditLabel.Caption = 'CHC Emb'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        MaxLength = 16
        ParentFont = False
        TabOrder = 6
      end
      object lblTpCHC: TLabeledEdit
        Left = 504
        Top = 139
        Width = 49
        Height = 22
        CharCase = ecUpperCase
        EditLabel.Width = 44
        EditLabel.Height = 13
        EditLabel.Caption = 'Tipo CHC'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        MaxLength = 2
        ParentFont = False
        TabOrder = 9
      end
      object cbbFilCpl: TComboBox
        Left = 26
        Top = 32
        Width = 47
        Height = 21
        ItemIndex = 0
        TabOrder = 0
        Text = '01'
        Items.Strings = (
          '01'
          '21')
      end
      object dbgComplemento: TDBGrid
        Left = 26
        Top = 176
        Width = 972
        Height = 433
        DataSource = dtm.dtsCpl
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 10
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
      end
      object btnGravaCompl: TButton
        Left = 828
        Top = 30
        Width = 75
        Height = 25
        Caption = 'Grava'
        TabOrder = 12
        OnClick = btnGravaComplClick
      end
      object dtpDataReg: TDateTimePicker
        Left = 179
        Top = 139
        Width = 97
        Height = 22
        Date = 42255.568659351850000000
        Time = 42255.568659351850000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
      end
      object dtpDataDE: TDateTimePicker
        Left = 26
        Top = 139
        Width = 97
        Height = 22
        Date = 42255.568659351850000000
        Time = 42255.568659351850000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object dtpDataCHC: TDateTimePicker
        Left = 344
        Top = 139
        Width = 97
        Height = 22
        Date = 42255.568659351850000000
        Time = 42255.568659351850000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        TabOrder = 7
      end
      object dtpDataAverb: TDateTimePicker
        Left = 504
        Top = 96
        Width = 97
        Height = 22
        Date = 42255.568659351850000000
        Time = 42255.568659351850000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
      object btnNovaCpl: TButton
        Left = 504
        Top = 30
        Width = 113
        Height = 25
        Caption = 'Nova Consulta'
        TabOrder = 13
        OnClick = btnNovaCplClick
      end
    end
    object TabSheet1: TTabSheet
      Caption = 'TabSheet1'
      ImageIndex = 2
      object rdgcnx: TRadioGroup
        Left = 32
        Top = 24
        Width = 249
        Height = 281
        Caption = 'Banco'
        ItemIndex = 0
        Items.Strings = (
          'Producao - P12'
          'Developer - P11 Teste'
          'Httec'
          'PROCEP'
          'Almox'
          'Posto')
        TabOrder = 0
      end
      object btnConecta: TButton
        Left = 320
        Top = 24
        Width = 75
        Height = 25
        Caption = 'Conecta'
        TabOrder = 1
        OnClick = btnConectaClick
      end
    end
  end
end
