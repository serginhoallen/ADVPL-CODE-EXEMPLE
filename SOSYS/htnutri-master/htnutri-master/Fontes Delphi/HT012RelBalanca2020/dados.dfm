object DataModulo: TDataModulo
  OldCreateOrder = False
  Height = 446
  Width = 494
  object conectar: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=WTHT888@;Persist Security Info=True' +
      ';User ID=sa;Initial Catalog=P12125;Data Source=HTDBSRV\SQL2017;U' +
      'se Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;' +
      'Workstation ID=CLW091;Use Encryption for Data=False;Tag with col' +
      'umn collation when possible=False'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 48
    Top = 8
  end
  object dtsAux: TDataSource
    DataSet = sqlAux
    Left = 48
    Top = 120
  end
  object sqlAux: TADOQuery
    Connection = conectar
    CursorType = ctStatic
    Parameters = <>
    Left = 48
    Top = 64
  end
  object sqlBusca: TADOQuery
    Connection = conectar
    Parameters = <>
    Left = 104
    Top = 64
  end
  object dtsBusca: TDataSource
    DataSet = sqlBusca
    Left = 104
    Top = 120
  end
  object sqlCorrecoes: TADOQuery
    Connection = conectar
    Parameters = <>
    Left = 216
    Top = 64
  end
  object dtsCorrecoes: TDataSource
    DataSet = sqlCorrecoes
    Left = 216
    Top = 120
  end
  object dtsZ9: TDataSource
    DataSet = sqlZ9
    OnStateChange = dtsZ9StateChange
    Left = 280
    Top = 120
  end
  object sqlZ9: TADOQuery
    Connection = conectar
    BeforePost = sqlZ9BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM SZ9010')
    Left = 280
    Top = 64
    object sqlZ9Z9_TITULO: TStringField
      FieldName = 'Z9_TITULO'
      Size = 15
    end
    object sqlZ9Z9_MEDIDAS: TVariantField
      DisplayLabel = 'MEDICAO %'
      FieldName = 'Z9_MEDICAO'
    end
    object sqlZ9Z9_INDAPLI: TFloatField
      FieldName = 'Z9_INDAPLI'
      DisplayFormat = '#0.00'
    end
    object sqlZ9Z9_DESCONT: TFloatField
      DisplayLabel = 'KG'
      FieldName = 'Z9_DESCONT'
      DisplayFormat = '###,##0'
    end
  end
  object sqlAux2: TADOQuery
    Connection = conectar
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT ZBB_CDPROD, ZBB_DSPROD , '
      'SUM(ZBB_PESOCR) AS "CORRIGIDO" '
      'FROM ZBB010 '
      'WHERE D_E_L_E_T_<>'#39'*'#39
      'GROUP BY ZBB_CDPROD, ZBB_DSPROD ')
    Left = 336
    Top = 64
  end
  object dtsAux2: TDataSource
    DataSet = sqlAux2
    Left = 336
    Top = 120
  end
end
