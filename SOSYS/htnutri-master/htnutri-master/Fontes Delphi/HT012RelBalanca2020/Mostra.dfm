object frmMostra: TfrmMostra
  Left = 0
  Top = 0
  Caption = 'Mostra'
  ClientHeight = 514
  ClientWidth = 776
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poDesigned
  Visible = True
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object grpEmpresa: TGroupBox
    Left = 356
    Top = 16
    Width = 397
    Height = 54
    Caption = ' EMPRESA '
    Ctl3D = True
    ParentCtl3D = False
    TabOrder = 0
    object Label24: TLabel
      Left = 16
      Top = 13
      Width = 40
      Height = 13
      Caption = 'C'#243'digo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 256
      Top = 13
      Width = 37
      Height = 13
      Caption = 'Ticket'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblTicket: TLabel
      Left = 280
      Top = 28
      Width = 105
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = 'NAO GERADO'
      Color = clSilver
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object lblCancelado: TLabel
      Left = 299
      Top = 14
      Width = 75
      Height = 13
      Caption = 'CANCELADO'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object cbCodEmp: TComboBox
      Left = 16
      Top = 28
      Width = 241
      Height = 19
      AutoDropDown = True
      AutoCloseUp = True
      Style = csOwnerDrawFixed
      CharCase = ecUpperCase
      DragMode = dmAutomatic
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ItemHeight = 13
      ParentFont = False
      Sorted = True
      TabOrder = 0
      Items.Strings = (
        '01 - CLW ALIM. LTDA'
        '21 - HELMUT TESSMAN'
        '22 - HTO_CTM'
        '41 - HTAGRO'
        '45 - HTAGRO-CTE'
        '61 - FAZENDA BUTIA'
        '62 - PASSO D'#39'AMORA'
        '90 - BIOMASSA')
    end
  end
  object grpVeiculo: TGroupBox
    Left = 24
    Top = 16
    Width = 325
    Height = 54
    Caption = 'VE'#205'CULO'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 1
    object Label30: TLabel
      Left = 8
      Top = 13
      Width = 40
      Height = 13
      Caption = 'Cavalo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label31: TLabel
      Left = 88
      Top = 13
      Width = 17
      Height = 13
      Caption = 'UF'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label33: TLabel
      Left = 160
      Top = 13
      Width = 42
      Height = 13
      Caption = 'Carreta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label26: TLabel
      Left = 248
      Top = 13
      Width = 52
      Height = 13
      Caption = 'Reboque'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cbUF: TComboBox
      Left = 88
      Top = 28
      Width = 49
      Height = 19
      AutoDropDown = True
      AutoCloseUp = True
      Style = csOwnerDrawFixed
      CharCase = ecUpperCase
      DragMode = dmAutomatic
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ItemHeight = 13
      ItemIndex = 22
      MaxLength = 2
      ParentFont = False
      Sorted = True
      TabOrder = 1
      Text = 'RS'
      Items.Strings = (
        'AC'
        'AL'
        'AM'
        'AP'
        'BA'
        'CE'
        'DF'
        'ES'
        'GO'
        'MA'
        'MG'
        'MS'
        'MT'
        'PA'
        'PB'
        'PE'
        'PI'
        'PR'
        'RJ'
        'RN'
        'RO'
        'RR'
        'RS'
        'SC'
        'SE'
        'SP'
        'TO')
    end
    object edtCavalo: TEdit
      Left = 8
      Top = 28
      Width = 65
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 7
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
    end
    object edtReboque: TEdit
      Left = 248
      Top = 28
      Width = 65
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 7
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 3
    end
    object edtCarreta: TEdit
      Left = 160
      Top = 28
      Width = 65
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 7
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 2
    end
  end
  object gprNotas: TGroupBox
    Left = 192
    Top = 72
    Width = 157
    Height = 54
    Caption = 'NOTAS'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 2
    object Label1: TLabel
      Left = 8
      Top = 13
      Width = 28
      Height = 13
      Caption = 'Nota'
    end
    object Label2: TLabel
      Left = 88
      Top = 13
      Width = 55
      Height = 13
      Caption = 'Peso NFs'
    end
    object edtNota: TEdit
      Left = 8
      Top = 28
      Width = 73
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
    end
    object edtPesoNF: TMaskEdit
      Left = 88
      Top = 28
      Width = 57
      Height = 21
      AutoSize = False
      BiDiMode = bdLeftToRight
      CharCase = ecUpperCase
      Ctl3D = True
      EditMask = '99999;1; '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentBiDiMode = False
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
      Text = '     '
    end
  end
  object grpContrato: TGroupBox
    Left = 24
    Top = 72
    Width = 165
    Height = 54
    Caption = 'CONTRATOS'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 3
    object Label3: TLabel
      Left = 11
      Top = 13
      Width = 43
      Height = 13
      Caption = 'Compra'
    end
    object Label4: TLabel
      Left = 91
      Top = 13
      Width = 65
      Height = 13
      Caption = 'Ord. Venda'
    end
    object edtVenda: TEdit
      Left = 91
      Top = 28
      Width = 62
      Height = 21
      TabStop = False
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
    end
    object edtCompra: TEdit
      Left = 11
      Top = 28
      Width = 62
      Height = 21
      TabStop = False
      AutoSize = False
      CharCase = ecUpperCase
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
    end
  end
  object grpProprietario: TGroupBox
    Left = 24
    Top = 128
    Width = 325
    Height = 40
    Caption = 'TRANSPORTADOR / PROPRIETARIO'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 4
    object edtProprietarioCodigo: TEdit
      Left = 8
      Top = 16
      Width = 49
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnExit = edtProprietarioCodigoExit
    end
    object edtProprietarioNome: TEdit
      Left = 64
      Top = 16
      Width = 250
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 50
      ParentFont = False
      TabOrder = 1
    end
  end
  object grpCliente: TGroupBox
    Left = 25
    Top = 174
    Width = 325
    Height = 40
    Caption = 'FORNECEDOR/CLIENTE'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 5
    object edtClienteCodigo: TEdit
      Left = 8
      Top = 16
      Width = 49
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnExit = edtClienteCodigoExit
    end
    object edtClienteNome: TEdit
      Left = 64
      Top = 16
      Width = 250
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 50
      ParentFont = False
      TabOrder = 1
    end
  end
  object grpEntrada: TGroupBox
    Left = 356
    Top = 72
    Width = 197
    Height = 54
    Caption = 'ENTRADA'
    Ctl3D = True
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 6
    object Label9: TLabel
      Left = 8
      Top = 13
      Width = 29
      Height = 13
      Caption = 'Peso'
    end
    object Label10: TLabel
      Left = 72
      Top = 13
      Width = 28
      Height = 13
      Caption = 'Data'
    end
    object Label11: TLabel
      Left = 144
      Top = 13
      Width = 28
      Height = 13
      Caption = 'Hora'
    end
    object edtEntradaPeso: TEdit
      Left = 8
      Top = 28
      Width = 49
      Height = 21
      TabStop = False
      AutoSize = False
      CharCase = ecUpperCase
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Text = '0'
    end
    object edtEntradaData: TEdit
      Left = 72
      Top = 28
      Width = 65
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object edtEntradaHora: TEdit
      Left = 144
      Top = 28
      Width = 41
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
  end
  object StaticText1: TStaticText
    Left = 24
    Top = 360
    Width = 33
    Height = 17
    Caption = 'OBS:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
  end
  object edtObs: TEdit
    Left = 64
    Top = 353
    Width = 285
    Height = 21
    AutoSize = False
    CharCase = ecUpperCase
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    MaxLength = 74
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 8
  end
  object grpFrete: TGroupBox
    Left = 24
    Top = 384
    Width = 149
    Height = 54
    Caption = 'FRETE/TON'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 9
    object Label29: TLabel
      Left = 24
      Top = 28
      Width = 17
      Height = 13
      Caption = 'R$'
    end
    object edtFrete: TEdit
      Left = 56
      Top = 28
      Width = 81
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
  end
  object grpGraos: TGroupBox
    Left = 184
    Top = 384
    Width = 166
    Height = 54
    Caption = 'GR'#195'OS'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 10
    object Label15: TLabel
      Left = 72
      Top = 28
      Width = 9
      Height = 13
      Caption = 'X'
    end
    object Label32: TLabel
      Left = 8
      Top = 13
      Width = 43
      Height = 13
      Caption = 'Inteiros'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label34: TLabel
      Left = 88
      Top = 13
      Width = 62
      Height = 13
      Caption = 'Quebrados'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtInteiro: TEdit
      Left = 8
      Top = 28
      Width = 57
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object edtQuebrado: TEdit
      Left = 88
      Top = 28
      Width = 65
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object grpSaida: TGroupBox
    Left = 556
    Top = 72
    Width = 197
    Height = 54
    Caption = 'SA'#205'DA'
    Ctl3D = True
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 11
    object Label6: TLabel
      Left = 8
      Top = 13
      Width = 29
      Height = 13
      Caption = 'Peso'
    end
    object Label7: TLabel
      Left = 72
      Top = 13
      Width = 28
      Height = 13
      Caption = 'Data'
    end
    object Label8: TLabel
      Left = 152
      Top = 13
      Width = 28
      Height = 13
      Caption = 'Hora'
    end
    object edtSaidaPeso: TEdit
      Left = 8
      Top = 28
      Width = 49
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Text = '0'
    end
    object edtSaidaData: TEdit
      Left = 72
      Top = 28
      Width = 65
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object edtSaidaHora: TEdit
      Left = 152
      Top = 28
      Width = 41
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
  end
  object grpProduto: TGroupBox
    Left = 24
    Top = 220
    Width = 325
    Height = 74
    Caption = 'PRODUTO'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 12
    object edtProdutoCodigo: TEdit
      Left = 8
      Top = 49
      Width = 49
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnExit = edtProdutoCodigoExit
    end
    object edtProdutoNome: TEdit
      Left = 64
      Top = 49
      Width = 250
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 50
      ParentFont = False
      TabOrder = 1
    end
    object StaticText4: TStaticText
      Left = 78
      Top = 21
      Width = 69
      Height = 17
      Caption = 'ARMAZEM:'
      TabOrder = 2
    end
    object cbbLocal: TComboBox
      Left = 153
      Top = 17
      Width = 133
      Height = 21
      TabOrder = 3
      Items.Strings = (
        '01-EXPED/MOEGA'
        '02-OUTRO')
    end
  end
  object grpMotorista: TGroupBox
    Left = 24
    Top = 296
    Width = 325
    Height = 40
    Caption = 'MOTORISTA'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 13
    object edtMotoristaNome: TEdit
      Left = 8
      Top = 16
      Width = 305
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 50
      ParentFont = False
      TabOrder = 0
    end
  end
  object grpPeso: TGroupBox
    Left = 356
    Top = 128
    Width = 397
    Height = 54
    Caption = 'PESO'
    Ctl3D = True
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 14
    object Label14: TLabel
      Left = 8
      Top = 20
      Width = 44
      Height = 13
      Caption = 'L'#237'quido'
    end
    object Label25: TLabel
      Left = 272
      Top = 20
      Width = 51
      Height = 13
      Caption = 'Corrigido'
    end
    object Label13: TLabel
      Left = 144
      Top = 20
      Width = 56
      Height = 13
      Caption = 'Diferen'#231'a'
    end
    object edtDiferenca: TEdit
      Left = 208
      Top = 20
      Width = 47
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object edtLiquido: TEdit
      Left = 80
      Top = 20
      Width = 47
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object edtCorrigido: TEdit
      Left = 344
      Top = 20
      Width = 47
      Height = 21
      AutoSize = False
      CharCase = ecUpperCase
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
  end
  object grpCorrecoes: TGroupBox
    Left = 356
    Top = 184
    Width = 397
    Height = 255
    Caption = 'CORRE'#199#213'ES'
    Ctl3D = True
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 15
    object dbgCorrecoes: TDBGrid
      Left = 6
      Top = 14
      Width = 387
      Height = 235
      TabStop = False
      Color = clSilver
      DataSource = DataModulo.dtsZ9
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = [fsBold]
      Columns = <
        item
          Expanded = False
          FieldName = 'Z9_TITULO'
          Title.Alignment = taCenter
          Title.Caption = 'TITULO'
          Width = 89
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'Z9_MEDICAO'
          Title.Alignment = taCenter
          Title.Caption = 'MEDI'#199#195'O %'
          Width = 81
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Z9_INDAPLI'
          Title.Alignment = taCenter
          Title.Caption = 'INDICE %'
          Width = 67
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Z9_DESCONT'
          Title.Alignment = taCenter
          Width = 75
          Visible = True
        end>
    end
  end
  object btnImprime: TButton
    Left = 484
    Top = 447
    Width = 89
    Height = 33
    Caption = 'IMPRIME'
    TabOrder = 16
    OnClick = btnImprimeClick
  end
  object btnBusca: TButton
    Left = 380
    Top = 447
    Width = 89
    Height = 33
    Caption = '&BUSCA'
    TabOrder = 17
    OnClick = btnBuscaClick
  end
  object dbNavigator: TDBNavigator
    Left = 29
    Top = 442
    Width = 320
    Height = 41
    DataSource = dtsZBB
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbRefresh]
    TabOrder = 18
  end
  object sqlZBB: TADOQuery
    Connection = DataModulo.conectar
    CursorType = ctStatic
    AfterScroll = sqlZBBAfterScroll
    Parameters = <>
    SQL.Strings = (
      'SELECT TOP 20 *'
      'FROM ZBB010'
      'WHERE D_E_L_E_T_<>'#39'*'#39
      'ORDER BY R_E_C_N_O_ DESC')
    Left = 336
    Top = 96
    object sqlZBBZBB_FILIAL: TStringField
      DisplayLabel = 'Filial'
      FieldName = 'ZBB_FILIAL'
      Size = 2
    end
    object sqlZBBZBB_TCK: TFloatField
      DisplayLabel = 'Ticket'
      FieldName = 'ZBB_TCK'
    end
    object sqlZBBZBB_PLACAV: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'ZBB_PLACAV'
      Size = 7
    end
    object sqlZBBZBB_UF: TStringField
      FieldName = 'ZBB_UF'
      Size = 2
    end
    object sqlZBBZBB_PLACAR: TStringField
      DisplayLabel = 'Reboque'
      FieldName = 'ZBB_PLACAR'
      Size = 7
    end
    object sqlZBBZBB_PLAREB: TStringField
      FieldName = 'ZBB_PLAREB'
      Size = 7
    end
    object sqlZBBZBB_NOTAFI: TStringField
      DisplayLabel = 'NotaFiscal'
      FieldName = 'ZBB_NOTAFI'
      Size = 9
    end
    object sqlZBBZBB_PESONF: TFloatField
      FieldName = 'ZBB_PESONF'
    end
    object sqlZBBZBB_CONTRA: TStringField
      DisplayLabel = 'Contrato'
      FieldName = 'ZBB_CONTRA'
      Size = 6
    end
    object sqlZBBZBB_ORDVEN: TStringField
      DisplayLabel = 'Ord.Venda'
      FieldName = 'ZBB_ORDVEN'
      Size = 6
    end
    object sqlZBBZBB_PESOEN: TFloatField
      FieldName = 'ZBB_PESOEN'
    end
    object sqlZBBZBB_DATAEN: TStringField
      DisplayLabel = 'Dt.Entrada'
      FieldName = 'ZBB_DATAEN'
      Size = 8
    end
    object sqlZBBZBB_HORAEN: TStringField
      DisplayLabel = 'Hr.Entrada'
      FieldName = 'ZBB_HORAEN'
      Size = 5
    end
    object sqlZBBZBB_PESOSA: TFloatField
      FieldName = 'ZBB_PESOSA'
    end
    object sqlZBBZBB_DATASA: TStringField
      DisplayLabel = 'Dt.Saida'
      FieldName = 'ZBB_DATASA'
      Size = 8
    end
    object sqlZBBZBB_HORASA: TStringField
      DisplayLabel = 'Hr.Saida'
      FieldName = 'ZBB_HORASA'
      Size = 5
    end
    object sqlZBBZBB_PESOLQ: TFloatField
      FieldName = 'ZBB_PESOLQ'
    end
    object sqlZBBZBB_PESOCR: TFloatField
      DisplayLabel = 'PesoCorr'
      FieldName = 'ZBB_PESOCR'
    end
    object sqlZBBZBB_CDTRAN: TStringField
      FieldName = 'ZBB_CDTRAN'
      Size = 6
    end
    object sqlZBBZBB_DSTRAN: TStringField
      FieldName = 'ZBB_DSTRAN'
      Size = 40
    end
    object sqlZBBZBB_CDFORN: TStringField
      FieldName = 'ZBB_CDFORN'
      Size = 6
    end
    object sqlZBBZBB_DSFORN: TStringField
      DisplayLabel = 'Fornec/Cliente'
      FieldName = 'ZBB_DSFORN'
      Size = 40
    end
    object sqlZBBZBB_CDPROD: TStringField
      FieldName = 'ZBB_CDPROD'
      Size = 15
    end
    object sqlZBBZBB_DSPROD: TStringField
      FieldName = 'ZBB_DSPROD'
      Size = 60
    end
    object sqlZBBZBB_MOTORI: TStringField
      FieldName = 'ZBB_MOTORI'
      Size = 30
    end
    object sqlZBBZBB_OBS: TStringField
      FieldName = 'ZBB_OBS'
      Size = 75
    end
    object sqlZBBZBB_DAMBAL: TStringField
      FieldName = 'ZBB_DAMBAL'
      Size = 8
    end
    object sqlZBBZBB_NF: TStringField
      FieldName = 'ZBB_NF'
      Size = 9
    end
    object sqlZBBZBB_AE: TStringField
      FieldName = 'ZBB_AE'
      Size = 6
    end
    object sqlZBBD_E_L_E_T_: TStringField
      FieldName = 'D_E_L_E_T_'
      Size = 1
    end
    object sqlZBBR_E_C_N_O_: TIntegerField
      FieldName = 'R_E_C_N_O_'
    end
    object sqlZBBZBB_CANCEL: TFloatField
      DisplayLabel = 'Cancel'
      FieldName = 'ZBB_CANCEL'
    end
    object sqlZBBZBB_ENTSIM: TFloatField
      FieldName = 'ZBB_ENTSIM'
    end
    object sqlZBBZBB_SAISIM: TFloatField
      FieldName = 'ZBB_SAISIM'
    end
    object sqlZBBZBB_STATUS: TStringField
      FieldName = 'ZBB_STATUS'
      Size = 5
    end
    object sqlZBBZBB_RF: TStringField
      FieldName = 'ZBB_RF'
      Size = 9
    end
    object sqlZBBZBB_INCOT: TStringField
      FieldName = 'ZBB_INCOT'
      Size = 1
    end
    object sqlZBBZBB_FRPTON: TFloatField
      FieldName = 'ZBB_FRPTON'
    end
    object sqlZBBZBB_EHVIAG: TStringField
      FieldName = 'ZBB_EHVIAG'
      Size = 1
    end
    object sqlZBBZBB_OBSRF: TStringField
      FieldName = 'ZBB_OBSRF'
      Size = 40
    end
    object sqlZBBZBB_DATAAN: TStringField
      FieldName = 'ZBB_DATAAN'
      Size = 8
    end
    object sqlZBBZBB_ALT: TStringField
      FieldName = 'ZBB_ALT'
      Size = 1
    end
    object sqlZBBZBB_OPEENT: TStringField
      FieldName = 'ZBB_OPEENT'
      Size = 10
    end
    object sqlZBBZBB_OPESAI: TStringField
      FieldName = 'ZBB_OPESAI'
      Size = 10
    end
    object sqlZBBZBB_LOCAL: TStringField
      FieldName = 'ZBB_LOCAL'
      Size = 2
    end
    object sqlZBBZBB_TS: TStringField
      FieldName = 'ZBB_TS'
      Size = 1
    end
    object sqlZBBZBB_TE: TStringField
      FieldName = 'ZBB_TE'
      Size = 1
    end
  end
  object dtsZBB: TDataSource
    DataSet = sqlZBB
    Left = 336
    Top = 152
  end
end
