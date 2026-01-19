#Include 'Protheus.ch'
#Include 'TopConn.ch'

/*/{Protheus.doc} FB922FAT
Rotina desenvolvida para calculo de total acumulado, margem de lucro e margem de contribuição por CLIENTE.
O total do faturamento SOMA(D2_TOTAL) deverá bater com o valor do relatorio de Faturamento por Cliente.
Sempre que executar a chamada dessa função, faça da seguinte forma:
	Private _dDataDe := CTOD( "01/04/2016" )
	Private _dDataAte := CTOD( "30/04/2016" )
	Private _cClieDe := ""
	Private _cClieAte := "ZZZZZZ"
	
	U_FB922FAT()

Declare as variáveis acima como privates.

@author Everson da Costa Almeida
@since 25/05/2016
@version 1.0

@param aFatSA1, array de dados, estrutura que receberá os dados resultantes para amostragem
@param nTipo, identifica se é gerencial(1) ou analitica(2) a consulta de dados

@return nil
/*/
User Function FB922FAT( aFatSA1, nTipo )
	Local cQuery := ""
	Local aDados := {}
	Local nCount := 0
	Local nConta := 0
	
	Default nTipo := 1 //gerencial    2=analitico
	
	cQuery += " SELECT " + CRLF
	
	If nTipo == 1
	
		cQuery += " 	SF2.F2_CLIENTE, " + CRLF
		cQuery += " 	SF2.F2_LOJA, " + CRLF	
		cQuery += " 	SA1.A1_NOME, " + CRLF
		cQuery += " 	ROUND( SUM( SD2.D2_TOTAL ), 5 ) AS TOTALD2, " + CRLF
		cQuery += " 	ROUND( SUM( SD2.D2_TOTAL * ( SC6.C6_MPLUCRO / 100 ) ), 5 ) AS TOTLUCRO, " + CRLF
		cQuery += " 	ROUND( SUM( SD2.D2_TOTAL * ( SC6.C6_MPERCS / 100 ) ), 5 ) AS TOTCONTRI " + CRLF

	Else
		
		cQuery += " 	SD2.D2_DOC, " + CRLF
		cQuery += " 	SD2.D2_SERIE, " + CRLF
		cQuery += " 	SD2.D2_ITEM, " + CRLF
		cQuery += " 	SA3.A3_COD, " + CRLF
		cQuery += " 	SA3.A3_NOME, " + CRLF		
		cQuery += " 	SD2.D2_PEDIDO, " + CRLF
		cQuery += " 	SD2.D2_ITEMPV, " + CRLF
		cQuery += " 	SF2.F2_CLIENTE, " + CRLF
		cQuery += " 	SF2.F2_LOJA, " + CRLF
		cQuery += " 	SA1.A1_NOME, " + CRLF
		cQuery += " 	SD2.D2_COD, " + CRLF
		cQuery += " 	SD2.D2_CODFAB, " + CRLF
		cQuery += " 	SB1.B1_DESC, " + CRLF
		cQuery += " 	SB1.B1_GRUPO, " + CRLF
		cQuery += " 	SBM.BM_DESC, " + CRLF		
		cQuery += " 	SB1.B1_MCODF, " + CRLF
		cQuery += " 	SB1.B1_LOJFAB, " + CRLF		
		cQuery += " 	SA2.A2_NOME, " + CRLF
		cQuery += " 	SD2.D2_QUANT, " + CRLF
		cQuery += " 	SD2.D2_PRCVEN, " + CRLF
		cQuery += " 	SD2.D2_TOTAL, " + CRLF
		cQuery += " 	SC6.C6_MPLUCRO, " + CRLF
		cQuery += " 	SC6.C6_MPERCS, " + CRLF
		cQuery += " 	SD2.D2_TES, " + CRLF
		cQuery += " 	SD2.D2_CF, " + CRLF
		cQuery += " 	SC5.C5_EMPENH, " + CRLF
		cQuery += " 	SC5.C5_MDCONTR " + CRLF
	
	Endif	
	
	/*
	cQuery += " FROM " + RetSQLName( "SD2" ) + " SD2 " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SF4" ) + " SF4 " + CRLF
	cQuery += " 		ON SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' " + CRLF
	cQuery += " 		AND SD2.D2_TES = SF4.F4_CODIGO " + CRLF
	cQuery += " 		AND SF4.F4_DUPLIC = 'S' " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SF2" ) + " SF2 " + CRLF
	cQuery += " 		ON SF2.F2_FILIAL = '" + xFilial( "SF2" ) + "' " + CRLF
	cQuery += " 		AND SD2.D2_SERIE = SF2.F2_SERIE " + CRLF
	cQuery += " 		AND SD2.D2_DOC = SF2.F2_DOC " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SC6" ) + " SC6 " + CRLF
	cQuery += " 		ON SC6.C6_FILIAL = '" + xFilial( "SC6" ) + "' " + CRLF
	cQuery += " 		AND SD2.D2_PEDIDO = SC6.C6_NUM " + CRLF
	cQuery += " 		AND SD2.D2_ITEMPV = SC6.C6_ITEM " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SA1" ) + " SA1 " + CRLF
	cQuery += " 		ON SA1.A1_FILIAL = '" + xFilial( "SA1" ) + "' " + CRLF
	cQuery += " 		AND SF2.F2_CLIENTE = SA1.A1_COD " + CRLF
	cQuery += " 		AND SF2.F2_LOJA = SA1.A1_LOJA " + CRLF

	If nTipo == 2
	
		cQuery += " 	INNER JOIN " + RetSQLName( "SB1" ) + " SB1 " + CRLF
		cQuery += " 		ON SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' " + CRLF
		cQuery += " 		AND SD2.D2_COD = SB1.B1_COD " + CRLF
		cQuery += " 	INNER JOIN " + RetSQLName( "SBM" ) + " SBM " + CRLF
		cQuery += " 		ON SBM.BM_FILIAL = '" + xFilial( "SBM" ) + "' " + CRLF
		cQuery += " 		AND SBM.BM_GRUPO = SB1.B1_GRUPO " + CRLF			
		cQuery += " 	INNER JOIN " + RetSQLName( "SA3" ) + " SA3 " + CRLF
		cQuery += " 		ON SA3.A3_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
		cQuery += " 		AND SF2.F2_VEND1 = SA3.A3_COD " + CRLF
		cQuery += " 	INNER JOIN " + RetSQLName( "SA2" ) + " SA2 " + CRLF
		cQuery += " 		ON SA2.A2_FILIAL = '" + xFilial( "SA2" ) + "' " + CRLF
		cQuery += " 		AND SB1.B1_MCODF = SA2.A2_COD " + CRLF
		cQuery += " 		AND SB1.B1_LOJFAB = SA2.A2_LOJA " + CRLF
		cQuery += " 	INNER JOIN " + RetSQLName( "SC5" ) + " SC5 " + CRLF
		cQuery += " 		ON SC5.C5_FILIAL = '" + xFilial( "SC5" ) + "' " + CRLF
		cQuery += " 		AND SD2.D2_PEDIDO = SC5.C5_NUM " + CRLF					
	
	Endif
	
	cQuery += " WHERE SD2.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SD2.D2_FILIAL = '" + xFilial( "SD2" ) + "' " + CRLF
	cQuery += " 	AND SD2.D2_EMISSAO BETWEEN '" + DTOS( _dDataDe ) + "' AND '" + DTOS( _dDataAte ) + "' " + CRLF
	cQuery += " 	AND SF2.F2_CLIENTE >= '"+ _cClieDe +"' " + CRLF
	cQuery += " 	AND SF2.F2_LOJA >= '"+ _cLojaDe +"' " + CRLF
	cQuery += " 	AND SF2.F2_CLIENTE <= '"+ _cClieAte +"' " + CRLF
	cQuery += " 	AND SF2.F2_LOJA <= '"+ _cLojaAte +"' " + CRLF
	cQuery += " 	AND SF4.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SF2.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SC6.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SA1.D_E_L_E_T_ = '' " + CRLF
	*/
	
	cQuery += " FROM " + RetSQLName( "SD2" ) + " SD2 " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SF4" ) + " SF4 " + CRLF
	cQuery += " 		ON SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' " + CRLF
	cQuery += " 		AND SD2.D2_TES = SF4.F4_CODIGO " + CRLF
	cQuery += " 		AND SF4.F4_DUPLIC = 'S' " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SF2" ) + " SF2 " + CRLF
	cQuery += " 		ON SF2.F2_FILIAL = '" + xFilial( "SF2" ) + "' " + CRLF
	cQuery += " 		AND SD2.D2_SERIE = SF2.F2_SERIE " + CRLF
	cQuery += " 		AND SD2.D2_DOC = SF2.F2_DOC " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SC6" ) + " SC6 " + CRLF
	cQuery += " 		ON SC6.C6_FILIAL = '" + xFilial( "SC6" ) + "' " + CRLF
	cQuery += " 		AND SD2.D2_PEDIDO = SC6.C6_NUM " + CRLF
	cQuery += " 		AND SD2.D2_ITEMPV = SC6.C6_ITEM " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SA3" ) + " SA3 " + CRLF
	cQuery += " 		ON SA3.A3_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
	cQuery += " 		AND SF2.F2_VEND1 = SA3.A3_COD " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SB1" ) + " SB1 " + CRLF
	cQuery += " 		ON SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' " + CRLF
	cQuery += " 		AND SD2.D2_COD = SB1.B1_COD " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SBM" ) + " SBM " + CRLF
	cQuery += " 		ON SBM.BM_FILIAL = '" + xFilial( "SBM" ) + "' " + CRLF
	cQuery += " 		AND SBM.BM_GRUPO = SB1.B1_GRUPO " + CRLF		
	cQuery += " 	INNER JOIN " + RetSQLName( "SA1" ) + " SA1 " + CRLF
	cQuery += " 		ON SA1.A1_FILIAL = '" + xFilial( "SA3" ) + "' " + CRLF
	cQuery += " 		AND SF2.F2_CLIENTE = SA1.A1_COD " + CRLF
	cQuery += " 		AND SF2.F2_LOJA = SA1.A1_LOJA " + CRLF	
	cQuery += " 	LEFT JOIN " + RetSQLName( "SA2" ) + " SA2 " + CRLF
	cQuery += " 		ON SA2.A2_FILIAL = '" + xFilial( "SA2" ) + "' " + CRLF
	cQuery += " 		AND SB1.B1_MCODF = SA2.A2_COD " + CRLF
	cQuery += " 		AND SB1.B1_LOJFAB = SA2.A2_LOJA " + CRLF
	cQuery += " 	INNER JOIN " + RetSQLName( "SC5" ) + " SC5 " + CRLF
	cQuery += " 		ON SC5.C5_FILIAL = '" + xFilial( "SC5" ) + "' " + CRLF
	cQuery += " 		AND SD2.D2_PEDIDO = SC5.C5_NUM " + CRLF	
	cQuery += " WHERE SD2.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SD2.D2_FILIAL = '" + xFilial( "SD2" ) + "' " + CRLF
	cQuery += " 	AND SD2.D2_EMISSAO BETWEEN '" + DTOS( _dDataDe ) + "' AND '" + DTOS( _dDataAte ) + "' " + CRLF
	cQuery += " 	AND SF2.F2_CLIENTE >= '"+ _cClieDe +"' " + CRLF
	cQuery += " 	AND SF2.F2_LOJA >= '"+ _cLojaDe +"' " + CRLF
	cQuery += " 	AND SF2.F2_CLIENTE <= '"+ _cClieAte +"' " + CRLF
	cQuery += " 	AND SF2.F2_LOJA <= '"+ _cLojaAte +"' " + CRLF
	cQuery += " 	AND SF4.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SF2.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SC6.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SC6.C6_PROMO  = '' " + CRLF //adicionado por Everson da Costa Almeida
	cQuery += " 	AND SA3.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SC5.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SBM.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SA3.D_E_L_E_T_ = '' " + CRLF			
	cQuery += " 	AND SB1.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SA1.D_E_L_E_T_ = '' " + CRLF
	cQuery += " 	AND SA2.D_E_L_E_T_ = '' " + CRLF
		
	If nTipo == 1

		cQuery += " GROUP BY SF2.F2_CLIENTE, " + CRLF
		cQuery += " 	SF2.F2_LOJA, " + CRLF
		cQuery += " 	SA1.A1_NOME " + CRLF
		cQuery += " ORDER BY TOTALD2 DESC " + CRLF
		
		memowrite( "c:\temp\fb922fat.txt", cQuery )
		
		TcQuery cQuery New Alias "TRB"
		
		dbSelectArea( "TRB" )	
		
		TRB->( dbGoTop() )
		While !TRB->( EOF() )
	
			AADD( aFatSA1, { TRB->F2_CLIENTE, TRB->F2_LOJA, TRB->A1_NOME, TRB->TOTALD2, ( TRB->TOTLUCRO / TRB->TOTALD2 ) * 100, TRB->TOTLUCRO, ( TRB->TOTCONTRI / TRB->TOTALD2 ) * 100, TRB->TOTCONTRI } )
	
			TRB->( dbSkip() )
	
		End
	
		If Len( aFatSA1 ) < 1
		
			AADD( aFatSA1, { Space( TamSX3( "A1_COD" )[1] ), Space( TamSX3( "A1_LOJA" )[1] ), Space( TamSX3( "A1_NOME" )[1] ), 0, 0, 0, 0, 0 } )
		
		Endif
				
		TRB->( dbCloseArea() )	
	
	Else

		cQuery += " 	AND SC5.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND SBM.D_E_L_E_T_ = '' " + CRLF
		cQuery += " 	AND SA3.D_E_L_E_T_ = '' " + CRLF	
		cQuery += " 	AND SB1.D_E_L_E_T_ = '' " + CRLF
		cQuery += " ORDER BY SD2.D2_DOC, SD2.D2_SERIE  " + CRLF
		
		memowrite( "c:\temp\fb922fat.txt", cQuery )
		
		aFatSA1 := U_Qry2Array( cQuery )	
	
	Endif
	
Return

