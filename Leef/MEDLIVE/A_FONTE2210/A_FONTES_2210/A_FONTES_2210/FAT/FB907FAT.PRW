#Include 'Protheus.ch'
#Include 'Protheus.ch'
#Include 'TopConn.ch'

#define  ln chr(13) + chr(10)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB907FAT ³ Autor ³Alisson R. Teles             ³ Data ³ 28/08/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ alisson.teles@totv.com.br             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Rotina de Calculo de metas					                     ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			 ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

//****************************ALTERAÇÃO*********************************************
// TRS - Nícolas V.Chinellato   |  nicolas.chinellato@totvs.com.br   ( 15/01/2016) |
// Desc: Acrescentado valores nos campos E3_BAIEMI e E3_VENCTO					   |
//**********************************************************************************

User Function FB907FAT()
	Local cTitle    := 'Cálculo de Comissões' 
	Local aRet      := {}
	Local aParamBox := {}

	Local bOK		:= {|| .T.}
	Local aButtons  := {}
	Local lCentered := .T.
	Local lCanSave  := .F.
	Local lUserSave := .F.

	Local nFator    := 2
	Local cVendDe   := space(tamsx3('A3_COD')[1])
	Local cVendAte  := space(tamsx3('A3_COD')[1])
	Local aOpc      := {'1=bonus por margem acumulada','2=bonus por meta ind/global'}

	Private dDataIni:= ctod('')
	Private dDataFim:= ctod('')
	Private _nMargem := 0

/* 4 - CheckBox ( Com Say )
  [2] : Descrição
  [3] : Indicador Lógico contendo o inicial do Check
  [4] : Texto do CheckBox
  [5] : Tamanho do Radio
  [6] : Validação
  [7] : Flag .T./.F. Parâmetro Obrigatório ? */


	// -- prepara perguntas 
	AADD( aParamBox, { 1, "Fator Lucro Acumulado"			  , nFator	, "@e 999"						   , "", "", "", 25, .T. } )
	//AADD( aParamBox, { 1, "Dt. de Pagamento"				  , dDataBase	, PesqPict("SD1", "D1_DTDIGIT"), "", ""   , "", 50, .T. } )
	AADD( aParamBox, { 1, "Vendedor de "			          , cVendDe	, "@!"						   , "", "SA3", "", 50, .F. } )
	AADD( aParamBox, { 1, "Vendedor até"			          , cVendAte	, "@!"						   , "", "SA3", "", 50, .T. } )
	AADD( aParamBox, { 3, "Bonus"      , 1,aOpc, 150,"", .T. } )

	If ParamBox( aParamBox, cTitle, @aRet, bOK, aButtons, lCentered, , , , , lCanSave, lUserSave )
		
		for _nX := 1 to len(aRet)  
			&('mv_par' + strZero(_nX,2)) := aRet[_nX]
		next _nX

		// -- cria marametros de faixa de datas para analise
		aDia := StrTokArr( AllTrim( GetMV( "FS_INTMARG" ) ), ";" ) //quebra a string informada no parametro

		If Len( aDia ) >= 2 //se contem as duas datas
		
			dDtIni := CTOD( aDia[1] + Right( DTOC( MonthSub( dDataBase, 1 ) ), 8 ) )// sempre subtrai o mes da primeira data
			dDtFim := CTOD( aDia[2] + Right( DTOC( dDataBase ), 8 ) )
		
		Else
			
			//sem o parametro fecha a rotina
			MsgInfo( "Atenção!! Corrija o parametro 'FS_INTMARG' e tente novamente!", "Ação Cancelada!!" )
			
			Return
			
		Endif

		// -- executa rotina de calculo de comissoes
		Processa({|| U_calcBon() },"Calculando Comissões..." )

	Endif
Return Nil


User Function calcBon()
	Local aTRB      := GetArea()
	Local cQuery    := ''
	Local nTotalFat := 0
	Local nPecBonus := 0
	
	Local nBonGlob  := 0 	// -- valor de bonus global
	Local nBonInd   := 0 	// -- valor de bonus individual
	Local nBonVal   := 0 	// -- valor de bonus percentual acumulado
	
	Local aTotglb   := u_CalcFat()
	Local nTotGlob  := 0
	Local nComissao := 0
	Local dFirsData := LastDay(MonthSub(dDataBase,1),1)
	Local dLastData := LastDay(MonthSub(dDataBase,1),2)
	Local dVenc		:= ""
	
	// Trata a data de vencimento para pegar dia 05 do prox mês
	dVenc := DToC(MonthSum(dLastData,1))
	dVenc := "05" + SubStr(dVenc, 3, Len(dVenc))
	//alert(dVenc)
	dVenc := CToD(dVenc)
	
	dbSelectArea('SE3')
	dbSetOrder(1)

	// -- calcula total faturamento global 
	for _nX := 1 to len(aTotglb) 
		nTotGlob += aTotglb[_nX,1]
	next _nX

	// -- busca todos os vendedores conforme parametros de tela
	cQuery += 'SELECT *' + ln
	cQuery += 'FROM '+RetSQLTab('SA3')  + ln
	cQuery += 'WHERE ' + ln
	cQuery += RetSQLCond('SA3') + ln
	cQuery += "AND SA3.A3_COD BETWEEN '"+alltrim(mv_par02)+"' AND '"+mv_par03+"'" + ln
	cQuery += 'ORDER BY 1,2,3' + ln
	TCQUERY cQuery NEW ALIAS VEND

	dbSelectArea("VEND")
	dbGoTop()
	
	// -- varre lista de vendedores
	while VEND->(!EOF())
		
		// -- calcula percentual 
		PecAcum(VEND->A3_COD,@nTotalFat,@nPecBonus, dFirsData, dLastData)
		
		// -- calcula meta global e mensal
		campGIV(VEND->A3_COD,nTotalFat,nTotGlob,@nBonInd,@nBonGlob)
			
		// -- posiciona na comissão
		cQuery := 'SELECT SUM( E3_COMIS) AS COMISSAO' + ln
		cQuery += 'FROM '+RetSQLTab('SE3')  + ln
		cQuery += 'WHERE ' + ln
		cQuery += RetSQLCond('SE3') + ln
		cQuery += "AND SE3.E3_VEND = '"+VEND->A3_COD+"'" + ln
		cQuery += "AND SE3.E3_NUM <> ''" + ln
		cQuery += "AND SE3.E3_EMISSAO  BETWEEN '"+dtos(dFirsData)+"' AND '"+dtos(dLastData)+"'" + ln

		TCQUERY cQuery NEW ALIAS COMISSAO
		
		memowrite('C:\TEMP\COMISSAO.TXT',cQuery)
		
		dbSelectArea("COMISSAO")
		dbGoTop()

		nComissao := COMISSAO->COMISSAO
		//alert('nComissao')
		//alert(nComissao)
		 
		COMISSAO->(dbCloseArea())
		if nPecBonus < 0 
			nPecBonus := 0
		endIf
		
		if nBonInd < 0
			nBonInd := 0
		endif
		
		if nBonGlob < 0
			nBonGlob := 0
		endif
		
		// -- calcula nova comissao
		nComissao := nPecBonus * nComissao// + nBonInd + nBonGlob
		nComissao := round(nComissao,2)

		if mv_par04 == 1 
			// -- grava nova comissao
			reclock( 'SE3', .T. )
			SE3->E3_FILIAL := xFilial('SE3')
			SE3->E3_VEND   := VEND->A3_COD
			SE3->E3_EMISSAO:= dLastData
			SE3->E3_COMIS  := nComissao			
			
			// Adicionado 15/01/2016 - Nícolas Chinellato TRS 
			SE3->E3_BAIEMI := "E"
			SE3->E3_VENCTO := dVenc
			
			//Adicionado por Everson da Costa Almeida - TRS
			SE3->E3_MPMARGM := _nMargem
			SE3->E3_MFATOR := MV_PAR01
			SE3->E3_MBONUS := cValToChar( MV_PAR04 )
			//--------------------
	
		endIf
		
		
		if mv_par04 == 2 
			// -- grava nova comissao individual
			reclock( 'SE3', .T. )
			SE3->E3_FILIAL := xFilial('SE3')
			SE3->E3_VEND   := VEND->A3_COD
			SE3->E3_EMISSAO:= dLastData
			SE3->E3_COMIS  := nBonInd 
			
			// Adicionado 15/01/2016 - Nícolas Chinellato TRS 
			SE3->E3_BAIEMI := "E"
			SE3->E3_VENCTO := dVenc
			//--------------------
		
			// -- grava nova comissao global
			reclock( 'SE3', .T. )
			SE3->E3_FILIAL := xFilial('SE3')
			SE3->E3_VEND   := VEND->A3_COD
			SE3->E3_EMISSAO:= dLastData
			SE3->E3_COMIS := nBonGlob 
			
			// Adicionado 15/01/2016 - Nícolas Chinellato TRS
			SE3->E3_BAIEMI := "E"
			SE3->E3_VENCTO := dVenc
			
			//Adicionado por Everson da Costa Almeida - TRS
			SE3->E3_MPMARGM := _nMargem	
			SE3->E3_MFATOR := MV_PAR01
			SE3->E3_MBONUS := cValToChar( MV_PAR04 )
			//--------------------
			
		endif

		msUnlock()
		//alert(nComissao)
		VEND->(dbSkip())
	endDo
	
	// -- finaliza sessao da tabela de vendedores filtrados
	VEND->(dbclosearea())
	RestArea(aTRB)
Return Nil


// -- campanha Global e Individual do Vendedor
Static Function campGIV(cVendedor,nTotVend,nTotGlob,nBonInd,nBonGlob)
	Local cQuery := ''
	Local dData  := dDataBase

	Local cMes   := strZero((Month(dData)),2)
	Local cAno   := cValToChar(Year(dData))

	// -- busca todas as campanhas para o vendedor
	cQuery += 'SELECT *' + ln
	cQuery += 'FROM '+RetSQLTab('SZG')  + ln
	cQuery += 'WHERE ' + ln
	cQuery += RetSQLCond('SZG') + ln
	cQuery += "AND SZG.ZG_VEND ='" + cVendedor +"'" + ln
	cQuery += "AND SZG.ZG_MES  = '"+ cMes +"'" + ln
	cQuery += "AND SZG.ZG_ANO  = '"+ cAno +"'" + ln

	TCQUERY cQuery NEW ALIAS META

	dbSelectArea("META")
	dbGoTop()

	// -- varre tabela de metas
	While ! META->(EOF())
		
		// -- valida meta individual
		if nTotVend >= META->ZG_MINDM
			nBonInd += META->ZG_BONIND
		endif
		
		// -- valida meta global
		if nTotGlob >= META->ZG_MGLOMES
			nBonGlob+= META->ZG_BONGLO
		endif
		
		IncProc()
		META->(dbSkip())
	EndDo



	META->(dbclosearea())

Return Nil


Static Function PecAcum(cVendedor,nTotalFat,nPecBonus, dFirsData, dLastData)
	Local nBonus 	:= 0
	//Local nMargem   := 0
	Local nTotal    := 0
	
	//Local aSQL      := u_CalcFat(cVendedor) alterado por Everson da Costa Almeida
	//Alterado por Everson da Costa Almeida
	Local aFatSA3 := {}
	_cVendDe := cVendedor
	_cVendAte := cVendedor
 	_dDataDe := dFirsData 
 	_dDataAte := dLastData 	
	U_FB920FAT( aFatSA3 )
	
	_nMargem := aFatSA3[1][5]
	nTotal := aFatSA3[1][4]
	//fim  alteração nesse ponto
	//comentado por Everson da Costa Almeida
	/*
	//-- gera valor total de faturamento do vendedor 
	for _nX := 1 to len(aSQL)
		nTotal += aSQL[_nX,1]
	next

	// -- calcula margem 
	for _nX := 1 to len(aSQL)
		//_nMargem += ( aSQL[_nX][1] / nTotal ) * aSQL[_nX][2]
		
		_nMargem += ( aSQL[_nX][1] * aSQL[_nX][2] / 100 )
		
		
	next
	
	_nMargem := ( _nMargem / nTotal ) * 100
	
	//alert('total faturado')
	//alert(ntotal)
	
	//alert('margem')
	//alert(nMargem)
	*/
	//fim comentario por Everson da Costa Almeida
	
	// -- calcula bonus dividido pelo fator de conversao 
	nBonus := _nMargem/mv_par01
	
	//alert('nBonus')
	//alert(nBonus)
	
	// -- carrega valor total de faturamento e percentual de bonus
	nTotalFat := nTotal
	nPecBonus := nBonus
Return 

// -- calcula o total faturado vendendor/empresa
User Function CalcFat(cVendedor)
	Local aRetCal	:= {}
	Local cQuery 	:= ''
	Local cCampoSQL := "C6_MPLUCRO"
	
	// -- valida variavel de vendedor
	cVendedor := if(cVendedor == Nil,'',cVendedor)
	
	
	// -- query de totais
	cQuery :=" 	SELECT " + CRLF
	cQuery +=" 		SD2.D2_TOTAL, SC6." + cCampoSQL +  " " + CRLF 
	cQuery +=" 	FROM " + CRLF
	cQuery +=" 		" + RetSQLName( "SD2" ) + "  SD2 " + CRLF

	// -- itens pedido de venda
	cQuery +=" 			INNER JOIN  " + RetSQLName( "SC6" ) + "  SC6 " + CRLF
	cQuery +=" 				ON  SC6.C6_FILIAL  = '" + xFilial( "SD2" ) + "' " + CRLF
	cQuery +=" 				AND SC6.C6_NUM     = SD2.D2_PEDIDO    " + CRLF
	cQuery +=" 				AND SC6.C6_ITEM    = SD2.D2_ITEMPV " + CRLF
	cQuery +=" 				AND SC6.D_E_L_E_T_ ='' " + CRLF
		
	// -- cabecalho de documento de saida	
	cQuery +=" 			INNER JOIN  " + RetSQLName( "SF2" ) + "  SF2 " + CRLF
	cQuery +=" 				ON SF2.F2_FILIAL = '" + xFilial( "SF2" ) + "' " + CRLF
	cQuery +=" 				AND SF2.F2_DOC    = SD2.D2_DOC " + CRLF
	cQuery +=" 				AND SF2.F2_SERIE  = SD2.D2_SERIE " + CRLF
	cQuery +=" 				AND SF2.D_E_L_E_T_='' " + CRLF

	// -- TES
	cQuery +=" 			INNER JOIN  " + RetSQLName( "SF4" ) + "  SF4 " + CRLF
	cQuery +=" 				ON  SF4.F4_FILIAL = '" + xFilial( "SF4" ) + "' " + CRLF
	cQuery +=" 				AND SF4.F4_CODIGO = SD2.D2_TES " + CRLF
	cQuery +=" 				AND SF4.F4_DUPLIC = 'S' " + CRLF
	cQuery +=" 				AND SF4.D_E_L_E_T_='' " + CRLF

	cQuery +=" 	WHERE " + CRLF
	cQuery +=" 		SD2.D_E_L_E_T_ = '' " + CRLF
	cQuery+=" 		AND SD2.D2_FILIAL = '" + xFilial( "SD2" ) + "' " + CRLF
	cQuery +=" 		AND SF2.F2_EMISSAO BETWEEN '" + dtos(dDtIni) + "' AND '" + dtos(dDtFim) + "' " + CRLF
	cQuery +=" 		AND SC6.C6_PROMO = '' " + CRLF
	
	if !empty(cVendedor)
		cQuery +=" 		AND SF2.F2_VEND1 = '" + cVendedor + "' " + CRLF
	endif
	
	//memowrite('C:\TEMP\CalcFat.txt',cQuery)

	aRetCal := U_Qry2Array( cQuery )
	

Return aRetCal
