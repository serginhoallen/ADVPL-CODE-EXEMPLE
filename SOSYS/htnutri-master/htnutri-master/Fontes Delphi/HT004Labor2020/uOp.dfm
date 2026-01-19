object frmOp: TfrmOp
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Ticket em An'#225'lise'
  ClientHeight = 191
  ClientWidth = 212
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
  object btnExc: TButton
    Left = 32
    Top = 24
    Width = 145
    Height = 57
    Caption = 'Excluir Analises'
    TabOrder = 0
    OnClick = btnExcClick
  end
  object btnInc: TButton
    Left = 32
    Top = 112
    Width = 145
    Height = 57
    Caption = 'Incluir Nova Analise'
    TabOrder = 1
    OnClick = btnIncClick
  end
end
