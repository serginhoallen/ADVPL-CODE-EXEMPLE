object pop_busca: Tpop_busca
  Left = 604
  Top = 237
  HorzScrollBar.Visible = False
  VertScrollBar.Style = ssFlat
  VertScrollBar.Visible = False
  BorderIcons = []
  BorderStyle = bsNone
  BorderWidth = 1
  Caption = 'Busca'
  ClientHeight = 451
  ClientWidth = 390
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object dbgBusca: TDBGrid
    Left = 8
    Top = 8
    Width = 377
    Height = 441
    DataSource = DataModulo.dtsBusca
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = dbgBuscaKeyDown
  end
end
