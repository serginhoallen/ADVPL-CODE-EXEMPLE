object dtm: Tdtm
  OldCreateOrder = False
  Height = 406
  Width = 645
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=WTHT888@;Persist Security Info=True' +
      ';User ID=sa;Initial Catalog=P12125;Data Source=HTDBSRV\SQL2017;U' +
      'se Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;' +
      'Workstation ID=CLW091;Use Encryption for Data=False;Tag with col' +
      'umn collation when possible=False'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 29
    Top = 16
  end
  object cabnf: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    OnNewRecord = cabnfNewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      
        ' F1_FILIAL, F1_DOC, F1_SERIE, F1_FORNECE, F1_EMISSAO, F1_DTDIGIT' +
        ','
      ' F1_VALBRUT,F1_DESPESA,F1_FRETE,'
      ' F1_VALICM, F1_BASEICM, F1_BRICMS,F1_ICMSRET,'
      ' F1_VALIPI, F1_BASEIPI,'
      ' F1_BASEFUN,F1_INSS,F1_CONTSOC,F1_BASEINS,F1_VALSEST,'
      ' F1_VALIMP5,F1_VALIMP6,F1_BASIMP5,F1_BASIMP6,F1_VALCOFI,'
      ' F1_BASCSLL,F1_VALCSLL,'
      ' F1_IRRF,F1_VALIRF'
      ' FROM SF1010 WHERE D_E_L_E_T_='#39' '#39
      ' AND F1_FILIAL='#39'01'#39
      ' AND F1_DOC='#39'000001625'#39
      ' AND F1_SERIE='#39'5'#39)
    Left = 117
    Top = 16
  end
  object itnf: TADOQuery
    Connection = ADOConnection1
    OnNewRecord = itnfNewRecord
    Parameters = <>
    Left = 165
    Top = 16
  end
  object dtscab: TDataSource
    DataSet = cabnf
    Left = 117
    Top = 72
  end
  object dtsit: TDataSource
    DataSet = itnf
    Left = 165
    Top = 64
  end
  object dtsf3: TDataSource
    DataSet = sf3
    Left = 261
    Top = 72
  end
  object sf3: TADOQuery
    Connection = ADOConnection1
    OnNewRecord = sf3NewRecord
    Parameters = <>
    Left = 261
    Top = 16
  end
  object sft: TADOQuery
    Connection = ADOConnection1
    OnNewRecord = sftNewRecord
    Parameters = <>
    Left = 445
    Top = 16
  end
  object dtsft: TDataSource
    DataSet = sft
    Left = 445
    Top = 72
  end
  object dtscda: TDataSource
    DataSet = cda
    Left = 317
    Top = 72
  end
  object cda: TADOQuery
    Connection = ADOConnection1
    OnNewRecord = cdaNewRecord
    Parameters = <>
    Left = 317
    Top = 16
  end
  object cd2: TADOQuery
    Connection = ADOConnection1
    OnNewRecord = cd2NewRecord
    Parameters = <>
    Left = 213
    Top = 16
  end
  object dtscd2: TDataSource
    DataSet = cd2
    Left = 213
    Top = 64
  end
  object dtscd5: TDataSource
    DataSet = cd5
    Left = 381
    Top = 72
  end
  object cd5: TADOQuery
    Connection = ADOConnection1
    OnNewRecord = cd5NewRecord
    Parameters = <>
    Left = 381
    Top = 16
  end
  object qryCpl: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 117
    Top = 152
  end
  object dtsCpl: TDataSource
    DataSet = qryCpl
    Left = 117
    Top = 208
  end
end
