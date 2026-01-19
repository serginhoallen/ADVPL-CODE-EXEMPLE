object frmRelata: TfrmRelata
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsNone
  Caption = 'Relat'#243'rios'
  ClientHeight = 514
  ClientWidth = 760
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
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object cbRelatorio: TRadioGroup
    Left = 231
    Top = 8
    Width = 146
    Height = 162
    Caption = 'RELAT'#211'RIO'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemIndex = 0
    Items.Strings = (
      'RECEBIMENTO'
      'EXPEDI'#199#195'O'
      'P'#193'TIO')
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 1
    TabStop = True
  end
  object grpData: TGroupBox
    Left = 231
    Top = 186
    Width = 146
    Height = 145
    Caption = 'Per'#237'odo Data'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 2
    TabStop = True
    object TStaticText
      Left = 16
      Top = 56
      Width = 4
      Height = 4
      TabOrder = 0
    end
    object data2: TDateTimePicker
      Left = 16
      Top = 103
      Width = 113
      Height = 21
      Date = 40443.459055092600000000
      Time = 40443.459055092600000000
      TabOrder = 2
    end
    object data1: TDateTimePicker
      Left = 16
      Top = 39
      Width = 113
      Height = 21
      Date = 40443.458967337960000000
      Time = 40443.458967337960000000
      TabOrder = 1
    end
    object StaticText1: TStaticText
      Left = 15
      Top = 24
      Width = 21
      Height = 17
      Caption = 'DE'
      TabOrder = 3
    end
    object StaticText2: TStaticText
      Left = 16
      Top = 88
      Width = 28
      Height = 17
      Caption = 'AT'#201
      TabOrder = 4
    end
  end
  object grpCliente: TGroupBox
    Left = 392
    Top = 288
    Width = 361
    Height = 49
    Caption = 'FORNECEDOR/CLIENTE'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 9
    TabStop = True
    object edtClienteCodigo: TEdit
      Left = 8
      Top = 22
      Width = 81
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnExit = edtClienteCodigoExit
    end
    object edtClienteNome: TEdit
      Left = 96
      Top = 22
      Width = 257
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object grpProprietario: TGroupBox
    Left = 392
    Top = 239
    Width = 361
    Height = 49
    Caption = 'TRANSPORTADOR / PROPRIETARIO'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 8
    TabStop = True
    object edtProprietarioCodigo: TEdit
      Left = 8
      Top = 22
      Width = 81
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnExit = edtProprietarioCodigoExit
    end
    object edtProprietarioNome: TEdit
      Left = 96
      Top = 22
      Width = 257
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object grpProduto: TGroupBox
    Left = 392
    Top = 343
    Width = 361
    Height = 49
    Caption = 'PRODUTO'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 10
    TabStop = True
    object edtProdutoCodigo: TEdit
      Left = 8
      Top = 22
      Width = 81
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnExit = edtProdutoCodigoExit
    end
    object edtProdutoNome: TEdit
      Left = 96
      Top = 22
      Width = 257
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object GroupBox3: TGroupBox
    Left = 392
    Top = 176
    Width = 361
    Height = 57
    Caption = 'VE'#205'CULO'
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 7
    TabStop = True
    object edtCavalo: TEdit
      Left = 57
      Top = 23
      Width = 113
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 7
      ParentFont = False
      TabOrder = 1
    end
    object StaticText3: TStaticText
      Left = 8
      Top = 24
      Width = 43
      Height = 17
      Caption = 'PLACA'
      TabOrder = 0
    end
  end
  object btLimpar: TBitBtn
    Left = 597
    Top = 447
    Width = 156
    Height = 49
    Caption = 'LIMPAR'
    Glyph.Data = {
      36100000424D3610000000000000360000002800000020000000200000000100
      2000000000000010000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D1A072FFD9A875FFDAAE
      72FFDDB672FFE0BD72FFE2C372FFE5C972FFE6CD72FFE8D172FFE9D472FFE9D4
      72FFE9D472FFE8D172FFE6CD72FFE5C972FFE3C472FFE0BD72FFDDB672FFDAAE
      72FFD9A875FFCE9C6DFF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000E5CCB6FFD8AB87FFDDB287FFE4BB
      87FFE8C587FFEBCC87FFEED387FFF1DA87FFF3DF87FFF5E387FFF7E987FFF7E9
      87FFF6E687FFF6E687FFF3E087FFF1DA87FFEED487FFEED387FFE8C587FFE4BB
      87FFDDB287FFD2A077FF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000DDB89EFFBD7041FFC57A41FFD089
      41FFD89941FFDEA841FFE3B541FFE8C041FFECC941FFEFD141FFF1D741FFF2D9
      41FFF2D941FFEFD141FFECC941FFE8C041FFE4B641FFDEA841FFD89941FFDDA9
      6AFFDCAE7EFFD09B70FF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000D5A587FFA23600FFAE4400FFBE58
      00FFC96E00FFD28600FFDA9A00FFDFA700FFE5B400FFE9BE00FFECC800FFEECD
      00FFECC800FFE9C000FFE5B400FFE1AB00FFDA9A00FFD28600FFCA7100FFD189
      3BFFD9A875FFCE9667FF00000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000AF500FFFB85D0FFFC36E
      0FFFCA7F0FFFD08E0FFFD59C0FFFDAA80FFFDDB10FFFE1BB0FFFE4C10FFFE4C1
      0FFFE4C10FFFE1BB0FFFDDB10FFFDAA80FFFD59C0FFFD99600FFCA7100FFD086
      36FFD7A36CFFCB905FFF00000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D1920DFFCA7100FFCF83
      31FFD49C63FFC98A57FF00000000000000000000000000000000000000000000
      00000000000000000000000000000000000017A450FF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D1920DFFCA7100FFCF83
      31FFD29659FFC6854FFF00000000000000000000000000000000000000000000
      000000000000000000000000000044A369FF129144FF2EAD69FF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D1920DFFCA7100FFCD7E
      28FFD09150FFC47F47FF00000000000000000000000000000000000000000000
      000000000000000000000000000024914DFF129144FF029F4BFF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D1920DFFCA7100FFCD7E
      28FFCA8946FFC1793FFF00000000000000000000000000000000000000000000
      0000000000000000000032864EFF28904EFF129144FF009442FF18B26CFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D1920DFFCA7100FFCB78
      1FFFCB853FFFBE7338FF00000000000000000000000000000000000000000000
      0000000000007CAB8AFF287E44FF258E4CFF129144FF009442FF02A95CFF66C6
      9DFF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E6CD6AFFE3C469FFE1BE69FFD38D03FFCA7100FFCB78
      1FFFC97F38FFBA6C33FFCA9975FFCA9B7EFFC7967EFF00000000000000000000
      000000000000256F3AFF257D42FF258E4CFF129144FF009442FF00A458FF0ABD
      7CFF000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E0BC25FFE5B400FFDA9A00FFD28600FFCA7100FFC974
      1AFFC77A32FFBA6C33FFAD5D32FFA05132FFA96544FF00000000000000000000
      00005A9069FF286D3CFF287E44FF28904EFF129144FF009442FF00A458FF00B6
      71FF42C496FF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000E4B405FFDA9A00FFD28600FFCA7100FFC871
      14FFC3742AFFB6642AFFA9572CFF9E4C2BFF0000000000000000000000000000
      00002B6338FF2C7040FF2D844AFF2C9353FF1A954BFF009442FF00A458FF00B3
      6DFF05C88EFF0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000DCB742FFDA9A00FFD28600FFCA7100FFC871
      14FFC3742AFFB6642AFFA75428FFB97F5AFF0000000000000000000000004476
      51FF32673FFF327645FF32864EFF329658FF1A954BFF009442FF00A458FF00B6
      71FF00C386FF25CA9DFF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEA70AFFD28600FFCA7100FFC871
      14FFC27024FFB66025FFA95625FF000000000000000000000000000000007EA3
      87FF7CAB8AFF72AA84FF348951FF389A5EFF1F9750FF009442FF02A95CFF69CF
      A9FF69CFA9FF6AD5B4FF00000000000000000000000000000000000000000000
      000000000000000000000000000000000000DCBA66FFD38D03FFCA7100FFC76E
      12FFC27024FFB66025FFCCA07BFF000000000000000000000000000000000000
      00000000000000000000388D54FF3F9E64FF1F9750FF009442FF0DAB61FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D59A18FFCA7100FFC76E
      12FFC27024FFBA6E2FFF00000000000000000000000000000000000000000000
      0000000000000000000041945DFF44A369FF249A53FF029F4BFF0DAB61FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CF7D02FFC76E
      12FFC27024FF0000000000000000000000000000000000000000000000000000
      00000000000000000000479662FF53A372FF289C57FF009442FF0DAB61FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000D1942EFFC871
      14FFCA8946FF0000000000000000000000000000000000000000000000000000
      000000000000000000004F9B69FF59AC7BFF31A05EFF009442FF0DAB61FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000D081
      17FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000053A372FF63B183FF31A05EFF009442FF0DAB61FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000005FA478FF6CB58BFF36A262FF009442FF05AC60FF0FB2
      73FF0FBB81FF0FC18DFF0FC898FF0FCDA2FF0FCDA2FF0FCDA2FF0FC797FF0FC1
      8DFF0FBB81FF0FB273FF0DAB61FF0F9C4FFF0F8F3EFF0F7F32FF0F722BFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000067A97FFF73BC92FF3BA466FF009442FF00A458FF00B3
      6DFF00BE81FF00C991FF00D2A0FF00D8ABFF00DCB1FF00D8ABFF00D2A0FF00C9
      91FF00BE81FF00B36DFF00A355FF009442FF007F2BFF00681EFF005916FF87B5
      92FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000072AA84FF7EBE99FF6ABD8FFF41B379FF41BE89FF41C9
      98FF41D0A6FF41D8B1FF41DEBAFF41E3C4FF41E3C4FF41E3C4FF41DEBAFF41D8
      B1FF41D0A6FF41C896FF41BD87FF41B277FF44A369FF41945DFF418957FF9EC4
      A8FF000000000000000000000000000000000000000000000000000000000000
      0000000000000000000074B38BFF87C19EFF87CAA6FF87D2B0FF87D8B9FF87DE
      C2FF87E7D1FF87E7D1FF87EAD5FF87EEDCFF87EEDCFF87EEDCFF87EAD5FF87E7
      D1FF87E3CBFF87DEC2FF87D8B9FF87D2B0FF87CAA6FF87C19EFF87BA99FFB6D4
      BFFF000000000000000000000000000000000000000000000000000000000000
      000000000000000000006DAC82FF72B88DFF72C093FF72C59BFF72CAA2FF72CE
      ABFF72D3B4FF72D3B4FF72D8BCFF72DAC0FF72DAC0FF72DAC0FF72D8BCFF72D3
      B4FF72D3B4FF72CEABFF72CAA2FF72C59BFF72C093FF72B88DFF72B187FF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000}
    TabOrder = 13
    OnClick = btLimparClick
  end
  object rdgEmp: TRadioGroup
    Left = 24
    Top = 8
    Width = 201
    Height = 433
    Caption = 'EMPRESAS'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemIndex = 0
    Items.Strings = (
      '01 - CLW ALIM. LTDA'
      '21 - HELMUT TESSMANN'
      '22 - HTO_CTM'
      '41 - RECONEX'
      '45 - HTAGRO-CTE'
      '61 - FAZ. BUTIA'
      '62 - PASSO D'#39'AMORA'
      '90 - BIOMASSA')
    ParentFont = False
    TabOrder = 0
    TabStop = True
    OnClick = rdgEmpClick
  end
  object rdgHora: TRadioGroup
    Left = 230
    Top = 352
    Width = 156
    Height = 98
    Caption = 'Per'#237'odo Hora'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemIndex = 0
    Items.Strings = (
      'das 00:00 as 24:00'
      'das 07:30 as 07:29')
    ParentFont = False
    TabOrder = 3
    TabStop = True
  end
  object rdgOrdem: TRadioGroup
    Left = 392
    Top = 8
    Width = 169
    Height = 162
    Caption = 'Ordem'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemIndex = 0
    Items.Strings = (
      'Prod+Ticket'
      'Prod+Forn/Clien'
      'Forn/Clien'
      'Data + Prod'
      'Turno')
    ParentFont = False
    TabOrder = 4
    TabStop = True
    OnClick = rdgOrdemClick
  end
  object chkCancel: TCheckBox
    Left = 584
    Top = 138
    Width = 169
    Height = 17
    Caption = 'Somente Cancelados'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
  end
  object Button1: TButton
    Left = 392
    Top = 447
    Width = 156
    Height = 50
    Caption = 'GERAR RELAT'#211'RIO'
    TabOrder = 12
    OnClick = Button1Click
  end
  object gbxTurno: TGroupBox
    Left = 567
    Top = 8
    Width = 185
    Height = 113
    Caption = 'Turnos'
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    TabStop = True
    object chk1: TCheckBox
      Left = 24
      Top = 16
      Width = 97
      Height = 17
      Caption = '01:30->07:30'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 2
    end
    object chk2: TCheckBox
      Left = 24
      Top = 39
      Width = 97
      Height = 17
      Caption = '07:30->13:30'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 3
    end
    object chk3: TCheckBox
      Left = 24
      Top = 62
      Width = 97
      Height = 17
      Caption = '13:30->19:30'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 0
    end
    object chk4: TCheckBox
      Left = 24
      Top = 85
      Width = 97
      Height = 17
      Caption = '19:30->01:30'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 1
    end
  end
  object rdgArm: TRadioGroup
    Left = 392
    Top = 398
    Width = 361
    Height = 43
    Caption = 'ARMAZEM'
    Columns = 3
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ItemIndex = 0
    Items.Strings = (
      'Todos'
      'Exped/Moega'
      'Outros')
    ParentFont = False
    TabOrder = 11
  end
  object Memo1: TMemo
    Left = 24
    Top = 456
    Width = 362
    Height = 40
    Lines.Strings = (
      'Memo1')
    TabOrder = 14
  end
  object qReport: TADOQuery
    Connection = DataModulo.conectar
    CursorType = ctStatic
    Filtered = True
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      ' ZBB_DATAEN+ZBB_TE+ZBB_DSPROD AS AGRUPA,'
      ' ZBB_TCK, ZBB_FILIAL, ZBB_DSTRAN, ZBB_CDTRAN,  '
      ' ZBB_DATAEN, ZBB_DATASA,'
      ' ZBB_HORAEN, ZBB_HORASA,'
      ' ZBB_PLACAV, ZBB_CDPROD, ZBB_DSPROD, ZBB_CANCEL,'
      ' ZBB_CDFORN, ZBB_NOTAFI, ZBB_DSFORN, ZBB_PESOLQ,ZBB_PESOCR, '
      ' ZBB_PESOEN, ZBB_PESONF, ZBB_PLACAR, ZBB_PESOSA, ZBB_STATUS, '
      ' ZBB_TE, ZBB_LOCAL'
      ' FROM ZBB010 WHERE ZBB010.D_E_L_E_T_<>'#39'*'#39
      ' AND ZBB_FILIAL='#39'21'#39
      ' AND ZBB_CANCEL<9'
      ' AND ZBB_DATASA>='#39'20150202'#39
      ' AND ZBB_DATASA<='#39'20150205'#39
      ' AND ZBB_PESOEN>ZBB_PESOSA AND ZBB_PESOSA>0'
      ' AND ZBB_DSPROD LIKE '#39'%FARELO DE%'#39
      ' ORDER BY ZBB_DATAEN, ZBB_HORAEN, ZBB_TE, ZBB_DSPROD'
      '')
    Left = 208
    Top = 408
    object qReportAGRUPA: TStringField
      FieldName = 'AGRUPA'
      ReadOnly = True
      Size = 69
    end
    object qReportZBB_TCK: TFloatField
      FieldName = 'ZBB_TCK'
    end
    object qReportZBB_FILIAL: TStringField
      FieldName = 'ZBB_FILIAL'
      Size = 2
    end
    object qReportZBB_DSTRAN: TStringField
      FieldName = 'ZBB_DSTRAN'
      Size = 40
    end
    object qReportZBB_CDTRAN: TStringField
      FieldName = 'ZBB_CDTRAN'
      Size = 6
    end
    object qReportZBB_DATAEN: TStringField
      FieldName = 'ZBB_DATAEN'
      Size = 8
    end
    object qReportZBB_DATASA: TStringField
      FieldName = 'ZBB_DATASA'
      Size = 8
    end
    object qReportZBB_HORAEN: TStringField
      FieldName = 'ZBB_HORAEN'
      Size = 5
    end
    object qReportZBB_HORASA: TStringField
      FieldName = 'ZBB_HORASA'
      Size = 5
    end
    object qReportZBB_PLACAV: TStringField
      FieldName = 'ZBB_PLACAV'
      Size = 7
    end
    object qReportZBB_CDPROD: TStringField
      FieldName = 'ZBB_CDPROD'
      Size = 15
    end
    object qReportZBB_DSPROD: TStringField
      FieldName = 'ZBB_DSPROD'
      Size = 60
    end
    object qReportZBB_CANCEL: TFloatField
      FieldName = 'ZBB_CANCEL'
    end
    object qReportZBB_CDFORN: TStringField
      FieldName = 'ZBB_CDFORN'
      Size = 6
    end
    object qReportZBB_NOTAFI: TStringField
      FieldName = 'ZBB_NOTAFI'
      Size = 9
    end
    object qReportZBB_DSFORN: TStringField
      FieldName = 'ZBB_DSFORN'
      Size = 40
    end
    object qReportZBB_PESOLQ: TFloatField
      FieldName = 'ZBB_PESOLQ'
    end
    object qReportZBB_PESOCR: TFloatField
      FieldName = 'ZBB_PESOCR'
    end
    object qReportZBB_PESOEN: TFloatField
      FieldName = 'ZBB_PESOEN'
    end
    object qReportZBB_PESONF: TFloatField
      FieldName = 'ZBB_PESONF'
    end
    object qReportZBB_PLACAR: TStringField
      FieldName = 'ZBB_PLACAR'
      Size = 7
    end
    object qReportZBB_PESOSA: TFloatField
      FieldName = 'ZBB_PESOSA'
    end
    object qReportZBB_STATUS: TStringField
      FieldName = 'ZBB_STATUS'
      Size = 5
    end
    object qReportZBB_TE: TStringField
      FieldName = 'ZBB_TE'
      Size = 1
    end
    object qReportZBB_LOCAL: TStringField
      FieldName = 'ZBB_LOCAL'
      Size = 2
    end
  end
  object RelData: TfrxReport
    Version = '4.13.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41134.439850972200000000
    ReportOptions.LastChange = 42468.436148148150000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 80
    Top = 464
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <
      item
        Name = ' relatorio'
        Value = Null
      end
      item
        Name = 'empresa'
        Value = Null
      end
      item
        Name = 'cliente'
        Value = Null
      end
      item
        Name = 'transpo'
        Value = Null
      end
      item
        Name = 'produto'
        Value = Null
      end
      item
        Name = 'placa'
        Value = Null
      end
      item
        Name = 'dataini'
        Value = Null
      end
      item
        Name = 'datafim'
        Value = Null
      end
      item
        Name = 'horaini'
        Value = Null
      end
      item
        Name = 'horafim'
        Value = Null
      end
      item
        Name = 'tipo'
        Value = Null
      end>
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
      object MasterData1: TfrxMasterData
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Height = 15.118120000000000000
        ParentFont = False
        Top = 272.126160000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object frxDBDataset1ZBB_FILIAL: TfrxMemoView
          Left = 45.354360000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_FILIAL'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_FILIAL"]')
          ParentFont = False
        end
        object frxDBDataset1A2_NOME: TfrxMemoView
          Left = 559.370440000000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_DSFORN'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_DSFORN"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_TCK1: TfrxMemoView
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_TCK'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_TCK"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PLACAV: TfrxMemoView
          Left = 453.543600000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PLACAV'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PLACAV"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_NOTAFI: TfrxMemoView
          Left = 725.669760000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_NOTAFI'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_NOTAFI"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESONF: TfrxMemoView
          Left = 805.039890000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESONF'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESONF"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESOEN: TfrxMemoView
          Left = 861.732840000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESOLQ'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOLQ"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESOCR: TfrxMemoView
          Left = 918.425790000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESOCR'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOCR"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_STATUS: TfrxMemoView
          Left = 967.559680000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_STATUS'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_STATUS"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PLACAR: TfrxMemoView
          Left = 506.457020000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PLACAR'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PLACAR"]')
        end
        object frxDBDataset1DATAENT: TfrxMemoView
          Left = 83.149660000000000000
          Width = 143.622140000000000000
          Height = 15.118110236220500000
          ShowHint = False
          DataField = 'DATAENT'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."DATAENT"]')
        end
        object frxDBDataset1DATASAI1: TfrxMemoView
          Left = 257.008040000000000000
          Width = 143.622140000000000000
          Height = 15.118110236220500000
          ShowHint = False
          DataField = 'DATASAI'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."DATASAI"]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 110.606370000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo13: TfrxMemoView
          Left = 71.811070000000000000
          Top = 7.559060000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Movimento da Balan'#231'a  -')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          Top = 11.338590000000000000
          Width = 68.173160000000000000
          Height = 71.803030000000000000
          ShowHint = False
          Center = True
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
        object Memo14: TfrxMemoView
          Left = 71.811070000000000000
          Top = 30.236240000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Empresa:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 71.811070000000000000
          Top = 49.133890000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Fornec/Cliente:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 71.811070000000000000
          Top = 68.031540000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Transportador:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 411.968770000000000000
          Top = 49.133890000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Produto:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 411.968770000000000000
          Top = 68.031540000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Placa:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 411.968770000000000000
          Top = 11.338590000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Das:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 411.968770000000000000
          Top = 30.236240000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'At'#233':')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 468.661720000000000000
          Top = 11.338590000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'de')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 468.661720000000000000
          Top = 30.236240000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'de')
          ParentFont = False
        end
        object Line3: TfrxLineView
          Top = 86.929190000000000000
          Width = 1031.811690000000000000
          ShowHint = False
          Diagonal = True
        end
        object Memo1: TfrxMemoView
          Top = 87.929190000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Ticket')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 34.015770000000000000
          Top = 87.929190000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Filial')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 453.543600000000000000
          Top = 87.929190000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Placa')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 506.457020000000000000
          Top = 87.929190000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fornec/Cliente')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 725.669760000000000000
          Top = 87.929190000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nota Fiscal')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 805.039890000000000000
          Top = 87.929190000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Origem')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 865.512370000000000000
          Top = 87.929190000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Entrada')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 914.646260000000000000
          Top = 87.929190000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Corrigido')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 975.118740000000000000
          Top = 87.929190000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Top = 105.826840000000000000
          Width = 1028.032160000000000000
          ShowHint = False
          Diagonal = True
        end
        object Page: TfrxMemoView
          Left = 687.874460000000000000
          Top = 68.031540000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Page#]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 650.079160000000000000
          Top = 68.031540000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'P'#225'gina:')
          ParentFont = False
        end
        object tipo: TfrxMemoView
          Left = 230.551330000000000000
          Top = 7.559060000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsUnderline]
          Memo.UTF8W = (
            '[tipo]')
          ParentFont = False
        end
        object empresa: TfrxMemoView
          Left = 120.944960000000000000
          Top = 30.236240000000000000
          Width = 249.448980000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[empresa]')
          ParentFont = False
        end
        object cliente: TfrxMemoView
          Left = 151.181200000000000000
          Top = 49.133890000000000000
          Width = 234.330860000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[cliente]')
          ParentFont = False
        end
        object transpo: TfrxMemoView
          Left = 147.401670000000000000
          Top = 68.031540000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[transpo]')
          ParentFont = False
        end
        object horaini: TfrxMemoView
          Left = 438.425480000000000000
          Top = 11.338590000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[horaini]')
          ParentFont = False
        end
        object dataini: TfrxMemoView
          Left = 483.779840000000000000
          Top = 11.338590000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = 'dd/mm/yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dataini]')
          ParentFont = False
        end
        object datafim1: TfrxMemoView
          Left = 483.779840000000000000
          Top = 30.236240000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = 'dd/mm/yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[datafim]')
          ParentFont = False
        end
        object produto: TfrxMemoView
          Left = 457.323130000000000000
          Top = 49.133890000000000000
          Width = 230.551330000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[produto]')
          ParentFont = False
        end
        object placa: TfrxMemoView
          Left = 445.984540000000000000
          Top = 68.031540000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[placa]')
          ParentFont = False
        end
        object horafim: TfrxMemoView
          Left = 438.425480000000000000
          Top = 30.236240000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[horafim]')
          ParentFont = False
        end
        object Line5: TfrxLineView
          Top = 3.779530000000000000
          Width = 1035.591220000000000000
          ShowHint = False
          Diagonal = True
        end
        object Memo3: TfrxMemoView
          Left = 933.543910000000000000
          Top = 11.338590000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'RELDATA')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 188.976500000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."AGRUPA"'
        object Line1: TfrxLineView
          Top = 1.779530000000000000
          Width = 1039.370750000000000000
          ShowHint = False
          Diagonal = True
        end
        object Memo10: TfrxMemoView
          Top = 3.779530000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Data:')
          ParentFont = False
        end
        object frxDBDataset1DATASAI: TfrxMemoView
          Left = 37.795300000000000000
          Top = 3.779530000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'DATASAI'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."DATASAI"]')
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 22.677180000000000000
        Top = 309.921460000000000000
        Width = 1046.929810000000000000
        object Memo24: TfrxMemoView
          Left = 805.039890000000000000
          Top = 3.779530000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESONF">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 861.732840000000000000
          Top = 3.779530000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOLQ">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 918.425790000000000000
          Top = 3.779530000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOCR">'
            ',MasterData1,)]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        Height = 22.677180000000000000
        Top = 355.275820000000000000
        Width = 1046.929810000000000000
        object Memo29: TfrxMemoView
          Left = 733.228820000000000000
          Top = 3.779530000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totais:')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 805.039890000000000000
          Top = 3.779530000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESONF">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 861.732840000000000000
          Top = 3.779530000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOLQ">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 918.425790000000000000
          Top = 3.779530000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOCR">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          Width = 1039.370750000000000000
          ShowHint = False
          Diagonal = True
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 15.118120000000000000
        Top = 234.330860000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."ZBB_DSPROD"'
        object frxDBDataset1ZBB_CDPROD: TfrxMemoView
          Top = 0.000000000000028422
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_CDPROD'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_CDPROD"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_DSPROD: TfrxMemoView
          Left = 124.724490000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_DSPROD'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_DSPROD"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_LOCAL: TfrxMemoView
          Left = 491.338900000000000000
          Width = 105.826840000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'ZBB_LOCAL'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_LOCAL"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 396.850650000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'ARMAZEM:')
          ParentFont = False
        end
        object frxDBDataset1AGRUPA: TfrxMemoView
          Left = 650.079160000000000000
          Width = 313.700990000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'AGRUPA'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."AGRUPA"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ZBB_TCK=ZBB_TCK'
      'ZBB_FILIAL=ZBB_FILIAL'
      'ZBB_DSTRAN=ZBB_DSTRAN'
      'ZBB_CDTRAN=ZBB_CDTRAN'
      'TEMPO=TEMPO'
      'ZBB_DATAEN=ZBB_DATAEN'
      'ZBB_PLACAV=ZBB_PLACAV'
      'ZBB_CDPROD=ZBB_CDPROD'
      'ZBB_DSPROD=ZBB_DSPROD'
      'ZBB_CANCEL=ZBB_CANCEL'
      'ZBB_CDFORN=ZBB_CDFORN'
      'ZBB_NOTAFI=ZBB_NOTAFI'
      'ZBB_DSFORN=ZBB_DSFORN'
      'ZBB_PESOLQ=ZBB_PESOLQ'
      'ZBB_PESOCR=ZBB_PESOCR'
      'ZBB_PESOEN=ZBB_PESOEN'
      'ZBB_PESONF=ZBB_PESONF'
      'ZBB_PLACAR=ZBB_PLACAR'
      'ZBB_PESOSA=ZBB_PESOSA'
      'ZBB_STATUS=ZBB_STATUS'
      'AGRUPA=AGRUPA'
      'ZBB_LOCAL=ZBB_LOCAL'
      'SEQ=SEQ'
      'TE=TE'
      'DATAENT=DATAENT'
      'DATASAI=DATASAI')
    DataSet = cdsReport
    BCDToCurrency = False
    Left = 24
    Top = 408
  end
  object RelForn: TfrxReport
    Version = '4.13.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41134.439850972200000000
    ReportOptions.LastChange = 42528.581001122690000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 152
    Top = 408
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <
      item
        Name = ' relatorio'
        Value = Null
      end
      item
        Name = 'empresa'
        Value = Null
      end
      item
        Name = 'cliente'
        Value = Null
      end
      item
        Name = 'transpo'
        Value = Null
      end
      item
        Name = 'produto'
        Value = Null
      end
      item
        Name = 'placa'
        Value = Null
      end
      item
        Name = 'dataini'
        Value = Null
      end
      item
        Name = 'datafim'
        Value = Null
      end
      item
        Name = 'horaini'
        Value = Null
      end
      item
        Name = 'horafim'
        Value = Null
      end
      item
        Name = 'tipo'
        Value = Null
      end>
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
      object MasterData1: TfrxMasterData
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Height = 18.897637795275590000
        ParentFont = False
        Top = 238.110390000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object frxDBDataset1ZBB_FILIAL: TfrxMemoView
          Left = 45.354360000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_FILIAL'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_FILIAL"]')
          ParentFont = False
        end
        object frxDBDataset1A2_NOME: TfrxMemoView
          Left = 510.236550000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_DSPROD'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_DSPROD"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_TCK1: TfrxMemoView
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_TCK'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_TCK"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PLACAV: TfrxMemoView
          Left = 411.968770000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PLACAV'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PLACAV"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_NOTAFI: TfrxMemoView
          Left = 687.874460000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_NOTAFI'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_NOTAFI"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESONF: TfrxMemoView
          Left = 759.685530000000000000
          Width = 56.692913390000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESONF'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESONF"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESOEN: TfrxMemoView
          Left = 831.496062990000000000
          Width = 56.692913390000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESOLQ'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOLQ"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESOCR: TfrxMemoView
          Left = 899.527578580000000000
          Width = 56.692913390000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESOCR'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOCR"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_STATUS: TfrxMemoView
          Left = 967.559069760000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_STATUS'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_STATUS"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PLACAR: TfrxMemoView
          Left = 461.102660000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PLACAR'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PLACAR"]')
        end
        object frxDBDataset1DATAENT: TfrxMemoView
          Left = 79.370130000000000000
          Width = 143.622140000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'DATAENT'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."DATAENT"]')
        end
        object frxDBDataset1DATASAI: TfrxMemoView
          Left = 238.110390000000000000
          Width = 143.622140000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'DATASAI'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."DATASAI"]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 114.385900000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo13: TfrxMemoView
          Left = 71.811070000000000000
          Top = 11.338590000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Movimento da Balan'#231'a  -  ')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          Top = 11.338590000000000000
          Width = 68.173160000000000000
          Height = 71.803030000000000000
          ShowHint = False
          Center = True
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
        object Memo14: TfrxMemoView
          Left = 71.811070000000000000
          Top = 30.236240000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Empresa:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 71.811070000000000000
          Top = 49.133890000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Fornec/Cliente:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 71.811070000000000000
          Top = 68.031540000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Transportador:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 411.968770000000000000
          Top = 49.133890000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Produto:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 411.968770000000000000
          Top = 68.031540000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Placa:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 411.968770000000000000
          Top = 11.338590000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Das:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 411.968770000000000000
          Top = 30.236240000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'At'#233':')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 468.661720000000000000
          Top = 11.338590000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'de')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 468.661720000000000000
          Top = 30.236240000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'de')
          ParentFont = False
        end
        object Line3: TfrxLineView
          Top = 86.929190000000000000
          Width = 1031.811690000000000000
          ShowHint = False
          Diagonal = True
        end
        object Memo1: TfrxMemoView
          Top = 90.708661417322830000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Ticket')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 37.795300000000000000
          Top = 90.708661417322830000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Filial')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 411.968770000000000000
          Top = 90.708661417322830000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Placa')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 514.016080000000000000
          Top = 90.708661417322830000
          Width = 102.047310000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fornec/Cliente')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 676.535870000000000000
          Top = 90.708661417322830000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nota Fiscal')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 759.684992990000000000
          Top = 90.708661417322830000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Origem')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 831.496019060000000000
          Top = 90.708661417322830000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Entrada')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 899.527515120000000000
          Top = 90.708661417322830000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Corrigido')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Top = 109.606370000000000000
          Width = 1028.032160000000000000
          ShowHint = False
          Diagonal = True
        end
        object Page: TfrxMemoView
          Left = 687.874460000000000000
          Top = 68.031540000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Page#]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 650.079160000000000000
          Top = 68.031540000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'P'#225'gina:')
          ParentFont = False
        end
        object tipo: TfrxMemoView
          Left = 226.771800000000000000
          Top = 11.338590000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsUnderline]
          Memo.UTF8W = (
            '[tipo]')
          ParentFont = False
        end
        object empresa: TfrxMemoView
          Left = 120.944960000000000000
          Top = 30.236240000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[empresa]')
          ParentFont = False
        end
        object cliente: TfrxMemoView
          Left = 151.181200000000000000
          Top = 49.133890000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[cliente]')
          ParentFont = False
        end
        object transpo: TfrxMemoView
          Left = 143.622140000000000000
          Top = 68.031540000000000000
          Width = 241.889920000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[transpo]')
          ParentFont = False
        end
        object produto: TfrxMemoView
          Left = 457.323130000000000000
          Top = 49.133890000000000000
          Width = 215.433210000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[produto]')
          ParentFont = False
        end
        object placa: TfrxMemoView
          Left = 442.205010000000000000
          Top = 68.031540000000000000
          Width = 173.858380000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[placa]')
          ParentFont = False
        end
        object horaini: TfrxMemoView
          Left = 438.425480000000000000
          Top = 11.338590000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[horaini]')
          ParentFont = False
        end
        object datafim: TfrxMemoView
          Left = 487.559370000000000000
          Top = 30.236240000000000000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[datafim]')
          ParentFont = False
        end
        object horafim: TfrxMemoView
          Left = 438.425480000000000000
          Top = 30.236240000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[horafim]')
          ParentFont = False
        end
        object dataini: TfrxMemoView
          Left = 487.559370000000000000
          Top = 11.338590000000000000
          Width = 86.929190000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dataini]')
          ParentFont = False
        end
        object Line5: TfrxLineView
          Top = 3.779530000000000000
          Width = 1035.591220000000000000
          ShowHint = False
          Diagonal = True
        end
        object Memo10: TfrxMemoView
          Left = 967.559680000000000000
          Top = 90.708661420000000000
          Width = 56.692937800000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 929.764380000000000000
          Top = 11.338590000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'RELFORN')
        end
        object Memo3: TfrxMemoView
          Left = 79.370130000000000000
          Top = 90.708661420000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Entrada')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 238.110236220472400000
          Top = 90.708661420000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Sa'#237'da')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 192.756030000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."AGRUPA"'
        object frxDBDataset1ZBB_CDPROD: TfrxMemoView
          Top = 3.779529999999990000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_CDFORN"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_DSPROD: TfrxMemoView
          Left = 124.724490000000000000
          Top = 3.779530000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_DSFORN"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Top = 1.779530000000000000
          Width = 1031.811690000000000000
          ShowHint = False
          Diagonal = True
        end
        object frxDBDataset1ZBB_LOCAL: TfrxMemoView
          Left = 514.016080000000000000
          Top = 3.779530000000000000
          Width = 117.165430000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'ZBB_LOCAL'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_LOCAL"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 411.968770000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'ARMAZEM:')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 22.677180000000000000
        Top = 279.685220000000000000
        Width = 1046.929810000000000000
        object Memo24: TfrxMemoView
          Left = 759.685530000000000000
          Top = 3.779530000000000000
          Width = 56.692913390000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESONF">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 831.496062992126000000
          Top = 3.779530000000000000
          Width = 56.692913390000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOLQ">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 899.527559055118000000
          Top = 3.779530000000000000
          Width = 56.692913390000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOCR">'
            ',MasterData1,)]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        Height = 22.677180000000000000
        Top = 325.039580000000000000
        Width = 1046.929810000000000000
        object Memo29: TfrxMemoView
          Left = 759.685530000000000000
          Top = 3.779530000000000000
          Width = 56.692913390000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESONF">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 619.842920000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totais:')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 831.496062992126000000
          Top = 3.779530000000000000
          Width = 56.692913390000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOLQ">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 899.527559055118000000
          Top = 3.779530000000000000
          Width = 56.692913390000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOCR">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          Width = 1039.370750000000000000
          ShowHint = False
          Diagonal = True
        end
      end
    end
  end
  object RelProd: TfrxReport
    Version = '4.13.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41134.439850972200000000
    ReportOptions.LastChange = 43088.704977916670000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 80
    Top = 408
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <
      item
        Name = ' relatorio'
        Value = Null
      end
      item
        Name = 'empresa'
        Value = Null
      end
      item
        Name = 'cliente'
        Value = Null
      end
      item
        Name = 'transpo'
        Value = Null
      end
      item
        Name = 'produto'
        Value = Null
      end
      item
        Name = 'placa'
        Value = Null
      end
      item
        Name = 'dataini'
        Value = Null
      end
      item
        Name = 'datafim'
        Value = Null
      end
      item
        Name = 'horaini'
        Value = Null
      end
      item
        Name = 'horafim'
        Value = Null
      end
      item
        Name = 'tipo'
        Value = Null
      end>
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
      object MasterData1: TfrxMasterData
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Height = 18.897650000000000000
        ParentFont = False
        Top = 264.567100000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object frxDBDataset1ZBB_FILIAL: TfrxMemoView
          Left = 45.354360000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'ZBB_FILIAL'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_FILIAL"]')
          ParentFont = False
        end
        object frxDBDataset1A2_NOME: TfrxMemoView
          Left = 434.645596060000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'ZBB_DSFORN'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_DSFORN"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_TCK1: TfrxMemoView
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'ZBB_TCK'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_TCK"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PLACAV: TfrxMemoView
          Left = 317.480251500000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'ZBB_PLACAV'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PLACAV"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_NOTAFI: TfrxMemoView
          Left = 680.314924020000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'ZBB_NOTAFI'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_NOTAFI"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESONF: TfrxMemoView
          Left = 752.125945200000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'ZBB_PESONF'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESONF"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESOEN: TfrxMemoView
          Left = 899.527578580000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'ZBB_PESOLQ'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOLQ"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESOCR: TfrxMemoView
          Left = 944.881901970000000000
          Width = 45.354330710000000000
          Height = 15.118120000000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'ZBB_PESOCR'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOCR"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_STATUS: TfrxMemoView
          Left = 997.795285350000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'ZBB_STATUS'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_STATUS"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PLACAR: TfrxMemoView
          Left = 377.283550000000000000
          Width = 52.913385830000000000
          Height = 15.118120000000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'ZBB_PLACAR'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PLACAR"]')
        end
        object frxDBDataset1ZBB_PESOEN1: TfrxMemoView
          Left = 801.260360000000000000
          Width = 41.574800710000000000
          Height = 15.118110240000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'ZBB_PESOEN'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOEN"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESOSA: TfrxMemoView
          Left = 850.394250000000000000
          Width = 41.574800710000000000
          Height = 15.118110240000000000
          ShowHint = False
          Color = clScrollBar
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOSA"]')
        end
        object frxDBDataset1DATAENT: TfrxMemoView
          Left = 68.031540000000000000
          Width = 90.708661420000000000
          Height = 15.118110240000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'DATAENT'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."DATAENT"]')
          ParentFont = False
        end
        object frxDBDataset1DATASAI: TfrxMemoView
          Left = 162.519790000000000000
          Width = 90.708666300000000000
          Height = 15.118110240000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'DATASAI'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."DATASAI"]')
          ParentFont = False
        end
        object frxDBDataset1TEMPO: TfrxMemoView
          Left = 257.008040000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Color = clScrollBar
          DataField = 'TEMPO'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."TEMPO"]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 139.842610000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo13: TfrxMemoView
          Left = 71.811070000000000000
          Top = 7.559060000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Movimento da Balan'#231'a  -')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          Top = 11.338590000000000000
          Width = 68.173160000000000000
          Height = 71.803030000000000000
          ShowHint = False
          Center = True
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
        object Memo14: TfrxMemoView
          Left = 71.811070000000000000
          Top = 30.236240000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Empresa:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 71.811070000000000000
          Top = 49.133890000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Fornec/Cliente:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 71.811070000000000000
          Top = 68.031540000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Transportador:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 411.968770000000000000
          Top = 49.133890000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Produto:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 411.968770000000000000
          Top = 68.031540000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Placa:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 411.968770000000000000
          Top = 11.338590000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Das:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 411.968770000000000000
          Top = 30.236240000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'At'#233':')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 468.661720000000000000
          Top = 11.338590000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'de')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 468.661720000000000000
          Top = 30.236240000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'de')
          ParentFont = False
        end
        object Line3: TfrxLineView
          Top = 86.929190000000000000
          Width = 1039.370078740160000000
          ShowHint = False
          Diagonal = True
        end
        object Memo1: TfrxMemoView
          Top = 114.385900000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Ticket')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 34.015770000000000000
          Top = 114.385900000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Filial')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 181.417247170000000000
          Top = 114.385900000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '-------Saida-------')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 362.834611500000000000
          Top = 114.385900000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Placa')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 483.779486060000000000
          Top = 114.385900000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fornec/Cliente')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 657.637744020000000000
          Top = 114.385900000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nota Fiscal')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 729.448765200000000000
          Top = 114.385900000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Origem')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 884.409458580000000000
          Top = 114.385900000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Liquido')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 937.322841970000000000
          Top = 114.385900000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Liq.Corrig')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 997.795285350000000000
          Top = 114.385900000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Top = 136.063080000000000000
          Width = 1039.370078740000000000
          ShowHint = False
          Diagonal = True
        end
        object Page: TfrxMemoView
          Left = 687.874460000000000000
          Top = 68.031540000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Page#]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 650.079160000000000000
          Top = 68.031540000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'P'#225'gina:')
          ParentFont = False
        end
        object tipo: TfrxMemoView
          Left = 230.551330000000000000
          Top = 7.559060000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsUnderline]
          Memo.UTF8W = (
            '[tipo]')
          ParentFont = False
        end
        object empresa: TfrxMemoView
          Left = 120.944960000000000000
          Top = 30.236240000000000000
          Width = 249.448980000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[empresa]')
          ParentFont = False
        end
        object cliente: TfrxMemoView
          Left = 151.181200000000000000
          Top = 49.133890000000000000
          Width = 234.330860000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[cliente]')
          ParentFont = False
        end
        object transpo: TfrxMemoView
          Left = 147.401670000000000000
          Top = 68.031540000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[transpo]')
          ParentFont = False
        end
        object horaini: TfrxMemoView
          Left = 438.425480000000000000
          Top = 11.338590000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[horaini]')
          ParentFont = False
        end
        object dataini: TfrxMemoView
          Left = 483.779840000000000000
          Top = 11.338590000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = 'dd/mm/yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dataini]')
          ParentFont = False
        end
        object datafim1: TfrxMemoView
          Left = 483.779840000000000000
          Top = 30.236240000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = 'dd/mm/yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[datafim]')
          ParentFont = False
        end
        object produto: TfrxMemoView
          Left = 457.323130000000000000
          Top = 49.133890000000000000
          Width = 230.551330000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[produto]')
          ParentFont = False
        end
        object placa: TfrxMemoView
          Left = 445.984540000000000000
          Top = 68.031540000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[placa]')
          ParentFont = False
        end
        object horafim: TfrxMemoView
          Left = 438.425480000000000000
          Top = 30.236240000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[horafim]')
          ParentFont = False
        end
        object Line5: TfrxLineView
          Top = 3.779530000000000000
          Width = 1039.370750000000000000
          ShowHint = False
          Diagonal = True
        end
        object Memo10: TfrxMemoView
          Left = 75.590600000000000000
          Top = 113.385900000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '-----Entrada------')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 287.244280000000000000
          Top = 113.385900000000000000
          Width = 56.692891420000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Tempo')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 86.929190000000000000
          Top = 90.708720000000000000
          Width = 257.008040000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'M O V I M E N T O')
          ParentFont = False
        end
        object Line6: TfrxLineView
          Left = 86.929190000000000000
          Top = 109.606370000000000000
          Width = 257.008040000000000000
          ShowHint = False
          Frame.Typ = [ftTop]
        end
        object Memo37: TfrxMemoView
          Left = 729.449290000000000000
          Top = 90.708720000000000000
          Width = 260.787570000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'P E S A G E N S')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 782.362710000000000000
          Top = 114.519675280000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Entrada')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 835.276130000000000000
          Top = 114.519675280000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Saida')
          ParentFont = False
        end
        object Line7: TfrxLineView
          Left = 729.449290000000000000
          Top = 109.606370000000000000
          Width = 260.787570000000000000
          ShowHint = False
          Frame.Typ = [ftTop]
        end
        object Memo21: TfrxMemoView
          Left = 941.102970000000000000
          Top = 7.559060000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'RELPROD')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 219.212740000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."AGRUPA"'
        object frxDBDataset1ZBB_CDPROD: TfrxMemoView
          Top = 3.779529999999990000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_CDPROD'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_CDPROD"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_DSPROD: TfrxMemoView
          Left = 128.504020000000000000
          Top = 3.779530000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_DSPROD'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_DSPROD"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Top = 1.779530000000000000
          Width = 1039.370078740000000000
          ShowHint = False
          Diagonal = True
        end
        object frxDBDataset1ZBB_LOCAL: TfrxMemoView
          Left = 514.016080000000000000
          Top = 3.779530000000000000
          Width = 147.401670000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'ZBB_LOCAL'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_LOCAL"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 419.527830000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 15.118110236220500000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'ARMAZEM:')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 22.677180000000000000
        Top = 306.141930000000000000
        Width = 1046.929810000000000000
        object Memo24: TfrxMemoView
          Left = 729.448765200000000000
          Top = 3.779530000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESONF">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 884.409458580000000000
          Top = 3.779530000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOLQ">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 937.322841970000000000
          Top = 3.779530000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOCR">'
            ',MasterData1,)]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        Height = 49.133890000000000000
        Top = 351.496290000000000000
        Width = 1046.929810000000000000
        object Memo29: TfrxMemoView
          Left = 434.645950000000000000
          Top = 3.779530000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totais.....:')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 710.551115200000000000
          Top = 3.779530000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESONF">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 865.511808580000000000
          Top = 3.779530000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOLQ">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 918.425191970000000000
          Top = 3.779530000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOCR">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          Width = 1039.370078740160000000
          ShowHint = False
          Diagonal = True
        end
        object Memo27: TfrxMemoView
          Left = 434.645950000000000000
          Top = 22.677180000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cargas:')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 604.724800000000000000
          Top = 22.677180000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'M'#233'dia Kg/Carga:')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 498.897960000000000000
          Top = 22.677180000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 721.890230000000000000
          Top = 22.677180000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[AVG(<frxDBDataset1."ZBB_PESOLQ">,MasterData1)]')
          ParentFont = False
        end
      end
    end
    object Page2: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
    end
  end
  object RelCan: TfrxReport
    Version = '4.13.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41134.439850972200000000
    ReportOptions.LastChange = 42468.436670856480000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 152
    Top = 464
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <
      item
        Name = ' relatorio'
        Value = Null
      end
      item
        Name = 'empresa'
        Value = Null
      end
      item
        Name = 'cliente'
        Value = Null
      end
      item
        Name = 'transpo'
        Value = Null
      end
      item
        Name = 'produto'
        Value = Null
      end
      item
        Name = 'placa'
        Value = Null
      end
      item
        Name = 'dataini'
        Value = Null
      end
      item
        Name = 'datafim'
        Value = Null
      end
      item
        Name = 'horaini'
        Value = Null
      end
      item
        Name = 'horafim'
        Value = Null
      end
      item
        Name = 'tipo'
        Value = Null
      end>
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
      object MasterData1: TfrxMasterData
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Height = 15.118120000000000000
        ParentFont = False
        Top = 234.330860000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object frxDBDataset1ZBB_FILIAL: TfrxMemoView
          Left = 49.133890000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_FILIAL'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_FILIAL"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_TCK1: TfrxMemoView
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_TCK'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_TCK"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PLACAV: TfrxMemoView
          Left = 453.543600000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PLACAV'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PLACAV"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_NOTAFI: TfrxMemoView
          Left = 710.551640000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_NOTAFI'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_NOTAFI"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESONF: TfrxMemoView
          Left = 771.024120000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESONF'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESONF"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESOEN: TfrxMemoView
          Left = 831.496600000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESOLQ'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOLQ"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESOCR: TfrxMemoView
          Left = 884.410020000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESOCR'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOCR"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_STATUS: TfrxMemoView
          Left = 948.662030000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_STATUS'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_STATUS"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PLACAR: TfrxMemoView
          Left = 510.236550000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PLACAR'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PLACAR"]')
        end
        object frxDBDataset1DATAENT: TfrxMemoView
          Left = 90.708720000000000000
          Width = 143.622140000000000000
          Height = 15.118110236220500000
          ShowHint = False
          DataField = 'DATAENT'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."DATAENT"]')
        end
        object frxDBDataset1DATASAI: TfrxMemoView
          Left = 272.126160000000000000
          Width = 143.622140000000000000
          Height = 15.118110236220500000
          ShowHint = False
          DataField = 'DATASAI'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."DATASAI"]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 110.606370000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo13: TfrxMemoView
          Left = 71.811070000000000000
          Top = 11.338590000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Movimento da Balan'#231'a  -')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          Top = 11.338590000000000000
          Width = 68.173160000000000000
          Height = 71.803030000000000000
          ShowHint = False
          Center = True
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
        object Memo14: TfrxMemoView
          Left = 71.811070000000000000
          Top = 30.236240000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Empresa:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 71.811070000000000000
          Top = 49.133890000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Fornec/Cliente:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 71.811070000000000000
          Top = 68.031540000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Transportador:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 411.968770000000000000
          Top = 49.133890000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Produto:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 411.968770000000000000
          Top = 68.031540000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Placa:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 411.968770000000000000
          Top = 11.338590000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Das:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 411.968770000000000000
          Top = 30.236240000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'At'#233':')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 472.441250000000000000
          Top = 11.338590000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'de')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 472.441250000000000000
          Top = 30.236240000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'de')
          ParentFont = False
        end
        object Line3: TfrxLineView
          Top = 86.929190000000000000
          Width = 1031.811690000000000000
          ShowHint = False
          Diagonal = True
        end
        object Memo1: TfrxMemoView
          Top = 87.929190000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Ticket')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 45.354360000000000000
          Top = 87.929190000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Filial')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 453.543600000000000000
          Top = 87.929190000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Placa')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 702.992580000000000000
          Top = 87.929190000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nota Fiscal')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 771.024120000000000000
          Top = 87.929190000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Origem')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 827.717070000000000000
          Top = 87.929190000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Entrada')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 880.630490000000000000
          Top = 87.929190000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Corrigido')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 948.662030000000000000
          Top = 87.929190000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Top = 105.826840000000000000
          Width = 1028.032160000000000000
          ShowHint = False
          Diagonal = True
        end
        object Page: TfrxMemoView
          Left = 687.874460000000000000
          Top = 68.031540000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Page#]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 650.079160000000000000
          Top = 68.031540000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'P'#225'gina:')
          ParentFont = False
        end
        object tipo: TfrxMemoView
          Left = 226.771800000000000000
          Top = 11.338590000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsUnderline]
          Memo.UTF8W = (
            '[tipo]')
          ParentFont = False
        end
        object empresa: TfrxMemoView
          Left = 120.944960000000000000
          Top = 30.236240000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[empresa]')
          ParentFont = False
        end
        object cliente: TfrxMemoView
          Left = 147.401670000000000000
          Top = 49.133890000000000000
          Width = 230.551330000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[cliente]')
          ParentFont = False
        end
        object transpo: TfrxMemoView
          Left = 147.401670000000000000
          Top = 68.031540000000000000
          Width = 230.551330000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[transpo]')
          ParentFont = False
        end
        object placa: TfrxMemoView
          Left = 445.984540000000000000
          Top = 68.031540000000000000
          Width = 162.519790000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[placa]')
          ParentFont = False
        end
        object produto: TfrxMemoView
          Left = 453.543600000000000000
          Top = 49.133890000000000000
          Width = 226.771800000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[produto]')
          ParentFont = False
        end
        object horaini: TfrxMemoView
          Left = 438.425480000000000000
          Top = 11.338590000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[horaini]')
          ParentFont = False
        end
        object horafim: TfrxMemoView
          Left = 438.425480000000000000
          Top = 30.236240000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[horafim]')
          ParentFont = False
        end
        object dataini: TfrxMemoView
          Left = 491.338900000000000000
          Top = 11.338590000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dataini]')
          ParentFont = False
        end
        object datafim: TfrxMemoView
          Left = 491.338900000000000000
          Top = 30.236240000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[datafim]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          Top = 3.779530000000000000
          Width = 1035.591220000000000000
          ShowHint = False
          Diagonal = True
        end
        object Memo3: TfrxMemoView
          Left = 933.543910000000000000
          Top = 11.338590000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'RELCAN')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 188.976500000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."AGRUPA"'
        object frxDBDataset1ZBB_CDPROD: TfrxMemoView
          Top = 3.779529999999990000
          Width = 120.944960000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_CDPROD'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_CDPROD"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_DSPROD: TfrxMemoView
          Left = 124.724490000000000000
          Top = 3.779529999999990000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_DSPROD'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_DSPROD"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Top = 1.779530000000000000
          Width = 1031.811690000000000000
          ShowHint = False
          Diagonal = True
        end
        object frxDBDataset1ZBB_LOCAL: TfrxMemoView
          Left = 517.795610000000000000
          Top = 3.779530000000000000
          Width = 109.606370000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'ZBB_LOCAL'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_LOCAL"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 411.968770000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'ARMAZEM:')
          ParentFont = False
        end
      end
    end
  end
  object RelTurn: TfrxReport
    Version = '4.13.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41134.439850972200000000
    ReportOptions.LastChange = 42468.724877268520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 208
    Top = 464
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <
      item
        Name = ' relatorio'
        Value = Null
      end
      item
        Name = 'empresa'
        Value = Null
      end
      item
        Name = 'cliente'
        Value = Null
      end
      item
        Name = 'transpo'
        Value = Null
      end
      item
        Name = 'produto'
        Value = Null
      end
      item
        Name = 'placa'
        Value = Null
      end
      item
        Name = 'dataini'
        Value = Null
      end
      item
        Name = 'datafim'
        Value = Null
      end
      item
        Name = 'horaini'
        Value = Null
      end
      item
        Name = 'horafim'
        Value = Null
      end
      item
        Name = 'tipo'
        Value = Null
      end>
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
      object MasterData1: TfrxMasterData
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Height = 18.897650000000000000
        ParentFont = False
        Top = 234.330860000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object frxDBDataset1ZBB_FILIAL: TfrxMemoView
          Left = 45.354360000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_FILIAL'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_FILIAL"]')
          ParentFont = False
        end
        object frxDBDataset1A2_NOME: TfrxMemoView
          Left = 548.031496062992000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_DSFORN'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_DSFORN"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_TCK1: TfrxMemoView
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_TCK'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_TCK"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PLACAV: TfrxMemoView
          Left = 411.968501500000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PLACAV'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PLACAV"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_NOTAFI: TfrxMemoView
          Left = 737.007874020000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_NOTAFI'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_NOTAFI"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESONF: TfrxMemoView
          Left = 812.598425200000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESONF'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESONF"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESOEN: TfrxMemoView
          Left = 869.291338580000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESOLQ'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOLQ"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PESOCR: TfrxMemoView
          Left = 925.984251968504000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PESOCR'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PESOCR"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_STATUS: TfrxMemoView
          Left = 982.677165354331000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_STATUS'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_STATUS"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_PLACAR: TfrxMemoView
          Left = 479.330860000000000000
          Width = 52.913385830000000000
          Height = 15.118120000000000000
          ShowHint = False
          DataField = 'ZBB_PLACAR'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_PLACAR"]')
        end
        object frxDBDataset1DATAENT: TfrxMemoView
          Left = 86.929190000000000000
          Width = 102.047244094488000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'DATAENT'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."DATAENT"]')
          ParentFont = False
        end
        object frxDBDataset1DATASAI: TfrxMemoView
          Left = 200.315090000000000000
          Width = 102.047244090000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'DATASAI'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."DATASAI"]')
          ParentFont = False
        end
        object frxDBDataset1TEMPO: TfrxMemoView
          Left = 325.039580000000000000
          Width = 83.149660000000000000
          Height = 15.118110240000000000
          ShowHint = False
          DataField = 'TEMPO'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."TEMPO"]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 110.606370000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo13: TfrxMemoView
          Left = 71.811070000000000000
          Top = 7.559060000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Movimento da Balan'#231'a  -')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          Top = 11.338590000000000000
          Width = 68.173160000000000000
          Height = 71.803030000000000000
          ShowHint = False
          Center = True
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
        object Memo14: TfrxMemoView
          Left = 71.811070000000000000
          Top = 30.236240000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Empresa:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 71.811070000000000000
          Top = 49.133890000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Fornec/Cliente:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 71.811070000000000000
          Top = 68.031540000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Transportador:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 411.968770000000000000
          Top = 49.133890000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Produto:')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 411.968770000000000000
          Top = 68.031540000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Placa:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 411.968770000000000000
          Top = 11.338590000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Das:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 411.968770000000000000
          Top = 30.236240000000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'At'#233':')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 468.661720000000000000
          Top = 11.338590000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'de')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 468.661720000000000000
          Top = 30.236240000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'de')
          ParentFont = False
        end
        object Line3: TfrxLineView
          Top = 86.929190000000000000
          Width = 1039.370078740160000000
          ShowHint = False
          Diagonal = True
        end
        object Memo1: TfrxMemoView
          Top = 87.929190000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Ticket')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 34.015770000000000000
          Top = 87.929190000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Filial')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 200.314897170000000000
          Top = 87.929190000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '-------Saida-------')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 415.748031496063000000
          Top = 87.929190000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Placa')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 548.031496062992000000
          Top = 87.929190000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fornec/Cliente')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 737.007874015748000000
          Top = 87.929190000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nota Fiscal')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 812.598425196850000000
          Top = 87.929190000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Origem')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 869.291338582677000000
          Top = 87.929190000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Entrada')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 925.984251970000000000
          Top = 87.929190000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Corrigido')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 982.677165350000000000
          Top = 87.929190000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Top = 105.826840000000000000
          Width = 1039.370078740160000000
          ShowHint = False
          Diagonal = True
        end
        object Page: TfrxMemoView
          Left = 687.874460000000000000
          Top = 68.031540000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Page#]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 650.079160000000000000
          Top = 68.031540000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'P'#225'gina:')
          ParentFont = False
        end
        object tipo: TfrxMemoView
          Left = 230.551330000000000000
          Top = 7.559060000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsUnderline]
          Memo.UTF8W = (
            '[tipo]')
          ParentFont = False
        end
        object empresa: TfrxMemoView
          Left = 120.944960000000000000
          Top = 30.236240000000000000
          Width = 249.448980000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[empresa]')
          ParentFont = False
        end
        object cliente: TfrxMemoView
          Left = 151.181200000000000000
          Top = 49.133890000000000000
          Width = 234.330860000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[cliente]')
          ParentFont = False
        end
        object transpo: TfrxMemoView
          Left = 147.401670000000000000
          Top = 68.031540000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[transpo]')
          ParentFont = False
        end
        object horaini: TfrxMemoView
          Left = 438.425480000000000000
          Top = 11.338590000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[horaini]')
          ParentFont = False
        end
        object dataini: TfrxMemoView
          Left = 483.779840000000000000
          Top = 11.338590000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = 'dd/mm/yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dataini]')
          ParentFont = False
        end
        object datafim1: TfrxMemoView
          Left = 483.779840000000000000
          Top = 30.236240000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = 'dd/mm/yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[datafim]')
          ParentFont = False
        end
        object produto: TfrxMemoView
          Left = 457.323130000000000000
          Top = 49.133890000000000000
          Width = 230.551330000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[produto]')
          ParentFont = False
        end
        object placa: TfrxMemoView
          Left = 445.984540000000000000
          Top = 68.031540000000000000
          Width = 147.401670000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[placa]')
          ParentFont = False
        end
        object horafim: TfrxMemoView
          Left = 438.425480000000000000
          Top = 30.236240000000000000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[horafim]')
          ParentFont = False
        end
        object Line5: TfrxLineView
          Top = 3.779530000000000000
          Width = 1039.370750000000000000
          ShowHint = False
          Diagonal = True
        end
        object Memo10: TfrxMemoView
          Left = 86.929190000000000000
          Top = 86.929190000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '-----Entrada------')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 325.039580000000000000
          Top = 86.929190000000000000
          Width = 86.929131420000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Tempo em Min')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 925.984850000000000000
          Top = 11.338590000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Memo.UTF8W = (
            'RELTURN')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Description = 'Turno De entrada'
        Height = 22.677165350000000000
        Top = 188.976500000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."AGRUPA"'
        object Line1: TfrxLineView
          Left = 3.779530000000000000
          Width = 1039.370750000000000000
          ShowHint = False
          Frame.Typ = [ftTop]
        end
        object Memo27: TfrxMemoView
          Left = 162.519790000000000000
          Top = 3.779530000000000000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Turno de Entrada : ')
          ParentFont = False
        end
        object frxDBDataset1TE1: TfrxMemoView
          Left = 291.023810000000000000
          Top = 3.779530000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'TE'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."TE"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_CDPROD: TfrxMemoView
          Left = 328.819110000000000000
          Top = 3.779530000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'ZBB_CDPROD'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_CDPROD"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_DSPROD: TfrxMemoView
          Left = 464.882190000000000000
          Top = 3.779530000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'ZBB_DSPROD'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_DSPROD"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_DATAEN: TfrxMemoView
          Left = 7.559060000000000000
          Top = 3.779530000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'ZBB_DATAEN'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_DATAEN"]')
          ParentFont = False
        end
        object frxDBDataset1ZBB_LOCAL: TfrxMemoView
          Left = 835.276130000000000000
          Top = 3.779530000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          ShowHint = False
          DataField = 'ZBB_LOCAL'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDataset1."ZBB_LOCAL"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 737.008350000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'ARMAZEM:')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897637795275600000
        Top = 275.905690000000000000
        Width = 1046.929810000000000000
        object Memo24: TfrxMemoView
          Left = 812.598425200000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESONF">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 869.291338580000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOLQ">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 925.984251970000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOCR">'
            ',MasterData1,)]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        Height = 18.897637795275600000
        Top = 317.480520000000000000
        Width = 1046.929810000000000000
        object Memo29: TfrxMemoView
          Left = 434.645950000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          ShowHint = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Totais:')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 812.598425200000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESONF">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 869.291338580000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOLQ">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 925.984251970000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          ShowHint = False
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."ZBB_PESOCR">'
            ',MasterData1,)]')
          ParentFont = False
        end
        object Line4: TfrxLineView
          Width = 1039.370078740160000000
          ShowHint = False
          Diagonal = True
        end
      end
    end
  end
  object qTurno: TADOQuery
    Connection = DataModulo.conectar
    CursorType = ctStatic
    Filtered = True
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      ' ZBB_DATAEN+TE+ZBB_DSPROD AS AGRUPA,'
      ' ZBB_TCK, ZBB_FILIAL, ZBB_DSTRAN, ZBB_CDTRAN,  '
      ' ZBB_DATAEN, ZBB_DATASA,'
      ' ZBB_HORAEN, ZBB_HORASA,'
      ' ZBB_PLACAV, ZBB_CDPROD, ZBB_DSPROD, ZBB_CANCEL,'
      ' ZBB_CDFORN, ZBB_NOTAFI, ZBB_DSFORN, ZBB_PESOLQ,ZBB_PESOCR, '
      ' ZBB_PESOEN, ZBB_PESONF, ZBB_PLACAR, ZBB_PESOSA, ZBB_STATUS, '
      ' TE, ZBB_LOCAL'
      ' FROM ZBB010 WHERE ZBB010.D_E_L_E_T_<>'#39'*'#39
      ' AND ZBB_FILIAL='#39'21'#39
      ' AND ZBB_CANCEL<9'
      ' AND ZBB_DATASA>='#39'20150202'#39
      ' AND ZBB_DATASA<='#39'20150205'#39
      ' AND ZBB_PESOEN>ZBB_PESOSA AND ZBB_PESOSA>0'
      ' AND ZBB_DSPROD LIKE '#39'%FARELO DE%'#39
      ' ORDER BY ZBB_DATAEN, ZBB_HORAEN, TE, ZBB_DSPROD')
    Left = 264
    Top = 408
    object qTurnoAGRUPA: TWideStringField
      FieldName = 'AGRUPA'
      ReadOnly = True
      Size = 69
    end
    object qTurnoZBB_TCK: TFloatField
      FieldName = 'ZBB_TCK'
    end
    object qTurnoZBB_FILIAL: TStringField
      FieldName = 'ZBB_FILIAL'
      Size = 2
    end
    object qTurnoZBB_DSTRAN: TStringField
      FieldName = 'ZBB_DSTRAN'
      Size = 40
    end
    object qTurnoZBB_CDTRAN: TStringField
      FieldName = 'ZBB_CDTRAN'
      Size = 6
    end
    object qTurnoZBB_DATAEN: TStringField
      FieldName = 'ZBB_DATAEN'
      Size = 8
    end
    object qTurnoZBB_DATASA: TStringField
      FieldName = 'ZBB_DATASA'
      Size = 8
    end
    object qTurnoZBB_HORAEN: TStringField
      FieldName = 'ZBB_HORAEN'
      Size = 5
    end
    object qTurnoZBB_HORASA: TStringField
      FieldName = 'ZBB_HORASA'
      Size = 5
    end
    object qTurnoZBB_PLACAV: TStringField
      FieldName = 'ZBB_PLACAV'
      Size = 7
    end
    object qTurnoZBB_CDPROD: TStringField
      FieldName = 'ZBB_CDPROD'
      Size = 15
    end
    object qTurnoZBB_DSPROD: TStringField
      FieldName = 'ZBB_DSPROD'
      Size = 60
    end
    object qTurnoZBB_CANCEL: TFloatField
      FieldName = 'ZBB_CANCEL'
    end
    object qTurnoZBB_CDFORN: TStringField
      FieldName = 'ZBB_CDFORN'
      Size = 6
    end
    object qTurnoZBB_NOTAFI: TStringField
      FieldName = 'ZBB_NOTAFI'
      Size = 9
    end
    object qTurnoZBB_DSFORN: TStringField
      FieldName = 'ZBB_DSFORN'
      Size = 40
    end
    object qTurnoZBB_PESOLQ: TFloatField
      FieldName = 'ZBB_PESOLQ'
    end
    object qTurnoZBB_PESOCR: TFloatField
      FieldName = 'ZBB_PESOCR'
    end
    object qTurnoZBB_PESOEN: TFloatField
      FieldName = 'ZBB_PESOEN'
    end
    object qTurnoZBB_PESONF: TFloatField
      FieldName = 'ZBB_PESONF'
    end
    object qTurnoZBB_PLACAR: TStringField
      FieldName = 'ZBB_PLACAR'
      Size = 7
    end
    object qTurnoZBB_PESOSA: TFloatField
      FieldName = 'ZBB_PESOSA'
    end
    object qTurnoZBB_STATUS: TStringField
      FieldName = 'ZBB_STATUS'
      Size = 5
    end
    object qTurnoTE: TWideStringField
      FieldName = 'TE'
      FixedChar = True
      Size = 1
    end
    object qTurnoZBB_LOCAL: TStringField
      FieldName = 'ZBB_LOCAL'
      Size = 2
    end
  end
  object cdsReport: TClientDataSet
    Active = True
    Aggregates = <>
    IndexFieldNames = 'SEQ'
    Params = <>
    Left = 320
    Top = 456
    Data = {
      BE0200009619E0BD01000000180000001A000000000003000000BE02075A4242
      5F54434B04000100000000000A5A42425F46494C49414C010049000000010005
      57494454480200020002000A5A42425F44535452414E01004900000001000557
      494454480200020028000A5A42425F43445452414E0100490000000100055749
      4454480200020006000554454D504F0100490000000100055749445448020002
      000C000A5A42425F44415441454E010049000000010005574944544802000200
      08000A5A42425F504C4143415601004900000001000557494454480200020007
      000A5A42425F434450524F440100490000000100055749445448020002000F00
      0A5A42425F445350524F440100490000000100055749445448020002003C000A
      5A42425F43414E43454C04000100000000000A5A42425F4344464F524E010049
      00000001000557494454480200020006000A5A42425F4E4F5441464901004900
      000001000557494454480200020009000A5A42425F4453464F524E0100490000
      0001000557494454480200020028000A5A42425F5045534F4C51040001000000
      00000A5A42425F5045534F435204000100000000000A5A42425F5045534F454E
      04000100000000000A5A42425F5045534F4E4604000100000000000A5A42425F
      504C4143415201004900000001000557494454480200020007000A5A42425F50
      45534F534104000100000000000A5A42425F5354415455530100490000000100
      0557494454480200020005000641475255504101004900000001000557494454
      48020002002D00095A42425F4C4F43414C010049000000010005574944544802
      0002000200035345510400010000000000025445010049000000010005574944
      54480200020001000744415441454E5401004900000001000557494454480200
      0200130007444154415341490100490000000100055749445448020002001300
      0000}
    object cdsReportZBB_TCK: TIntegerField
      FieldName = 'ZBB_TCK'
    end
    object cdsReportZBB_FILIAL: TStringField
      FieldName = 'ZBB_FILIAL'
      Size = 2
    end
    object cdsReportZBB_DSTRAN: TStringField
      FieldName = 'ZBB_DSTRAN'
      Size = 40
    end
    object cdsReportZBB_CDTRAN: TStringField
      FieldName = 'ZBB_CDTRAN'
      Size = 6
    end
    object cdsReportTEMPO: TStringField
      FieldName = 'TEMPO'
      OnChange = cdsReportTEMPOChange
      Size = 12
    end
    object cdsReportZBB_DATAEN: TStringField
      FieldName = 'ZBB_DATAEN'
      Size = 8
    end
    object cdsReportZBB_PLACAV: TStringField
      FieldName = 'ZBB_PLACAV'
      Size = 7
    end
    object cdsReportZBB_CDPROD: TStringField
      FieldName = 'ZBB_CDPROD'
      Size = 15
    end
    object cdsReportZBB_DSPROD: TStringField
      FieldName = 'ZBB_DSPROD'
      Size = 60
    end
    object cdsReportZBB_CANCEL: TIntegerField
      FieldName = 'ZBB_CANCEL'
    end
    object cdsReportZBB_CDFORN: TStringField
      FieldName = 'ZBB_CDFORN'
      Size = 6
    end
    object cdsReportZBB_NOTAFI: TStringField
      FieldName = 'ZBB_NOTAFI'
      Size = 9
    end
    object cdsReportZBB_DSFORN: TStringField
      FieldName = 'ZBB_DSFORN'
      Size = 40
    end
    object cdsReportZBB_PESOLQ: TIntegerField
      FieldName = 'ZBB_PESOLQ'
    end
    object cdsReportZBB_PESOCR: TIntegerField
      FieldName = 'ZBB_PESOCR'
    end
    object cdsReportZBB_PESOEN: TIntegerField
      FieldName = 'ZBB_PESOEN'
    end
    object cdsReportZBB_PESONF: TIntegerField
      FieldName = 'ZBB_PESONF'
    end
    object cdsReportZBB_PLACAR: TStringField
      FieldName = 'ZBB_PLACAR'
      Size = 7
    end
    object cdsReportZBB_PESOSA: TIntegerField
      FieldName = 'ZBB_PESOSA'
    end
    object cdsReportZBB_STATUS: TStringField
      FieldName = 'ZBB_STATUS'
      Size = 5
    end
    object cdsReportAGRUPA: TStringField
      FieldName = 'AGRUPA'
      Size = 45
    end
    object cdsReportZBB_LOCAL: TStringField
      FieldName = 'ZBB_LOCAL'
      Size = 2
    end
    object cdsReportSEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object cdsReportTE: TStringField
      FieldName = 'TE'
      Size = 1
    end
    object cdsReportDATAENT: TStringField
      FieldName = 'DATAENT'
      Size = 19
    end
    object cdsReportDATASAI: TStringField
      FieldName = 'DATASAI'
      Size = 19
    end
  end
end
