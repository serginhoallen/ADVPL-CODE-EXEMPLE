object frmConsulta: TfrmConsulta
  Left = 622
  Top = 195
  Caption = 'Consulta'
  ClientHeight = 505
  ClientWidth = 338
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object dbgConsulta: TDBGrid
    Left = 8
    Top = 16
    Width = 329
    Height = 481
    DataSource = dtsConsulta
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = dbgConsultaDblClick
  end
  object qryConsulta: TADOQuery
    Connection = frmAnalise.ADOConnection1
    Parameters = <>
    Left = 72
    Top = 32
  end
  object dtsConsulta: TDataSource
    DataSet = qryConsulta
    Left = 128
    Top = 32
  end
end
