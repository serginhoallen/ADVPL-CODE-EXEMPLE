object consulta: Tconsulta
  Left = 0
  Top = 0
  HorzScrollBar.Visible = False
  VertScrollBar.Visible = False
  BorderIcons = []
  BorderStyle = bsNone
  Caption = 'Consulta'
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
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 656
    Top = 17
    Width = 75
    Height = 41
    Caption = 'ULTIMOS'
    TabOrder = 0
    OnClick = Button1Click
  end
  object GroupBox1: TGroupBox
    Left = 16
    Top = 9
    Width = 617
    Height = 49
    Caption = 'FILTROS'
    TabOrder = 1
    object Label1: TLabel
      Left = 128
      Top = 16
      Width = 27
      Height = 13
      Caption = 'Placa'
    end
    object Label2: TLabel
      Left = 248
      Top = 16
      Width = 54
      Height = 13
      Caption = 'Fornecedor'
    end
    object Label3: TLabel
      Left = 392
      Top = 16
      Width = 37
      Height = 13
      Caption = 'Produto'
    end
    object Label4: TLabel
      Left = 16
      Top = 16
      Width = 30
      Height = 13
      Caption = 'Ticket'
    end
    object edtPlaca: TEdit
      Left = 168
      Top = 16
      Width = 75
      Height = 19
      AutoSelect = False
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 7
      ParentFont = False
      TabOrder = 0
    end
    object edtForn: TEdit
      Left = 312
      Top = 16
      Width = 75
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 1
    end
    object edtProd: TEdit
      Left = 440
      Top = 16
      Width = 75
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 2
    end
    object Button2: TButton
      Left = 528
      Top = 16
      Width = 75
      Height = 25
      Caption = 'FILTRA'
      TabOrder = 3
      OnClick = Button2Click
    end
    object edtTck: TEdit
      Left = 52
      Top = 13
      Width = 62
      Height = 19
      AutoSelect = False
      AutoSize = False
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 7
      ParentFont = False
      TabOrder = 4
    end
  end
  object DBGrid1: TDBGrid
    Left = 8
    Top = 80
    Width = 753
    Height = 426
    DataSource = frmMostra.dtsZBB
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ZBB_TCK'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_FILIAL'
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ZBB_DATAEN'
        Width = 64
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ZBB_HORAEN'
        Width = 64
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ZBB_DATASA'
        Width = 64
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ZBB_HORASA'
        Width = 64
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ZBB_PLACAV'
        Width = 56
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ZBB_PLACAR'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_DSFORN'
        Width = 182
        Visible = True
      end
      item
        Alignment = taRightJustify
        Expanded = False
        FieldName = 'ZBB_NOTAFI'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_PESONF'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_PESOEN'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_PESOCR'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_PESOSA'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_STATUS'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_CANCEL'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_UF'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_PLAREB'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_CONTRA'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_ORDVEN'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_PESOLQ'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_CDTRAN'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_DSTRAN'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_CDFORN'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_CDPROD'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_DSPROD'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_MOTORI'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_OBS'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_DAMBAL'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_NF'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_AE'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_ENTSIM'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_SAISIM'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_RF'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_INCOT'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_FRPTON'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_EHVIAG'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_OBSRF'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_DATAAN'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_ALT'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_OPEENT'
        Width = 64
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ZBB_OPESAI'
        Width = 64
        Visible = True
      end>
  end
end
