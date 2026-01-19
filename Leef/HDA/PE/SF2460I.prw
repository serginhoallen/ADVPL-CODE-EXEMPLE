#include 'totvs.ch'
#Include "Protheus.ch"

/*/{Protheus.doc} SF2460I
(long_description)
@type function
@author bruno.silva
@since 19/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function SF2460I()

	Local aAreaAnt := GETAREA()
	/*20180411 - Customizações copiadas do ponto M460FIM */
	Local cTransp    := SF2->F2_TRANSP  // Space(TamSX3("C5_TRANSP")[1])	
	Local nVol1      := IIF(SF2->F2_VOLUME1 == 0, SC5->C5_VOLUME1, SF2->F2_VOLUME1) // GW8_QTDE
	Local cEsp1      := IIF(! Empty(SF2->F2_ESPECI1),SF2->F2_ESPECI1,"VOLUME    ") // Space(TamSX3("C5_ESPECI1")[1])
	Local nVol2      := SF2->F2_VOLUME2
	Local cEsp2      := SF2->F2_ESPECI2 // Space(TamSX3("C5_ESPECI2")[1])
	Local nPesBrut   := SF2->F2_PBRUTO  // GW8_PESOR
	Local nPesLiq    := SF2->F2_PLIQUI  // GW8_PESOR
	Local cPlaca     := SF2->F2_PLACA   // Space(10)
	Local cUfPlaca   := SF2->F2_UFPLACA // Space(2)
	Local cObs       := SF2->F2_OBSNFE // Space(254)
	// Exportacao
	Local cUfEmb     := Space(TamSX3("CDL_UFEMB")[1])
	Local cLocEmb    := Space(TamSX3("CDL_LOCEMB")[1])

	Local nlin := 8
	local nDist:= 15
	Local lOk := .F.
	Local nTela := 530
	Local	_oDlg	
	Local lExp := IIF(SF2->F2_EST == "EX", .T., .F.)	

	Local aDadGFE := U_fDadNFE(SF2->F2_DOC,SF2->F2_SERIE)
	Private _cNomeTra := Alltrim(Posicione("SA4",1,xFilial("SA4") + cTransp,"A4_NOME"))
	/*Fim customizações copiadas do ponto M460FIM */

	dbSelectArea("SE1")
	SE1->(dbSetOrder(1))

	If SE1->(MsSeek(xFilial ("SE1") + SF2->F2_SERIE + SF2->F2_DOC))
		While SE1->(!EoF()) .AND. SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM == xFilial("SF2")+SF2->F2_SERIE+SF2->F2_DOC
			RecLock("SE1",.F.)
			If !Empty(SC5->C5_BANCO)
				SE1->E1_PORTADO := SC5->C5_BANCO
			Endif
			SE1->E1_HRAZAOS := fBuscaCpo("SA1",1,xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA , "A1_NOME")
			MsUnLock()
			SE1->(DbSkip())
		Enddo


	Endif

	/*20180411 - Customizações copiadas do ponto M460FIM */
	If ! lExp
		nTela := 530 - 100
	EndIf			

	nPesBrut := aDadGFE[1]//aDadGFE[1,1]
	nPesLiq  := aDadGFE[2]//aDadGFE[1,2]
	nVol1    := aDadGFE[3]//aDadGFE[1,3]

	While !lOk
		_oDlg := nil
		nlin := 8

		DEFINE MSDIALOG _oDlg TITLE "Dados Complementares" STYLE DS_MODALFRAME FROM 000,000 TO nTela,720 PIXEL	

		@ nlin,010 Say "Infome abaixo os dados complementares da NF " + Alltrim(SF2->F2_DOC)+":"	Size 150,008 PIXEL OF _oDlg

		nlin += nDist
		@ nlin,010 Say "Transportadora:"         Size 053,008 PIXEL OF _oDlg
		@ nlin,065 MsGet oTransp Var cTransp     Size 060,009 WHEN .T. PIXEL OF _oDlg F3 "SA4" VALID fValTranp(cTransp)//ExistCpo("SA4",cTransp)
		@ nlin,130 MsGet oNomeTra Var _cNomeTra  Size 160,009 WHEN .F. PICTURE "@!" PIXEL OF _oDlg

		nlin += nDist
		@ nlin,010 Say "Quantidade 1:"           Size 053,008 PIXEL OF _oDlg 
		@ nlin,065 MsGet oVol1 Var nVol1         Size 060,009 WHEN .T. PICTURE "999999" PIXEL OF _oDlg 

		nlin += nDist
		@ nlin,010 Say "Espécie 1:"				 Size 053,008 PIXEL OF _oDlg 
		@ nlin,065 MsGet oEsp1 Var cEsp1         Size 090,009 WHEN .T. PICTURE "@!" PIXEL OF _oDlg

		nlin += nDist
		@ nlin,010 Say "Quantidade 2:"           Size 053,008 PIXEL OF _oDlg 
		@ nlin,065 MsGet oVol2 Var nVol2         Size 060,009 WHEN .T. PICTURE "999999" PIXEL OF _oDlg 

		nlin += nDist
		@ nlin,010 Say "Espécie 2:"              Size 053,008 PIXEL OF _oDlg 
		@ nlin,065 MsGet oEsp2 Var cEsp2         Size 090,009 WHEN .T. PICTURE "@!" PIXEL OF _oDlg

		nlin += nDist
		@ nlin,010 Say "Peso Bruto:"             Size 053,008 PIXEL OF _oDlg 
		@ nlin,065 MsGet oPesBrut Var nPesBrut   Size 060,009 WHEN .T. PICTURE "@E 999999.9999" PIXEL OF _oDlg

		nlin += nDist
		@ nlin,010 Say "Peso Líquido:"           Size 053,008 PIXEL OF _oDlg 
		@ nlin,065 MsGet oPesLiq Var nPesLiq     Size 060,009 WHEN .T. PICTURE "@E 999999.9999" PIXEL OF _oDlg

		nlin += nDist
		@ nlin,010 Say "Placa Veículo:"          Size 053,008 PIXEL OF _oDlg 
		@ nlin,065 MsGet oPlaca Var cPlaca       Size 060,009 PICTURE "@R !!!-9999" PIXEL OF _oDlg

		nlin += nDist
		@ nlin,010 Say "UF Placa:"               Size 053,008 PIXEL OF _oDlg 
		@ nlin,065 MsGet oUfPlaca Var cUfPlaca   Size 020,009 PICTURE "@!" F3 "12 " VALID Empty(cUfPlaca) .Or. ExistCpo("SX5","12"+cUfPlaca) PIXEL OF _oDlg

		nlin += nDist
		@ nlin,010 Say "Observações:"            Size 053,008 PIXEL OF _oDlg 
		@ nlin,065 MsGet oObs Var cObs           Size 270,009 PICTURE "@!" PIXEL OF _oDlg

		//Se for Nota de Exportacao
		If lExp
			nlin += nDist*2
			@ nlin,010 Say "Dados para Exportação"	Size 100,008 PIXEL OF _oDlg
			nlin += nDist
			@ nlin,010 Say "UF Embarque:"           Size 053,008 PIXEL OF _oDlg 
			@ nlin,065 MsGet oUfEmb Var cUfEmb      Size 020,009 PICTURE X3Picture("CDL_UFEMB") F3 "12 " VALID Empty(cUfEmb) .Or. ExistCpo("SX5","12"+cUfEmb) PIXEL OF _oDlg

			nlin += nDist
			@ nlin,010 Say "Local Embarque:"        Size 053,008 PIXEL OF _oDlg 
			@ nlin,065 MsGet oLocEmb Var cLocEmb    Size 120,009 PICTURE X3Picture("CDL_LOCEMB") PIXEL OF _oDlg
		EndIf

		nlin += nDist * 2
		@ nlin,280 Button "Ok"                   		 	Size 040,016 PIXEL OF _oDlg Action ( lOk := .T. , _oDlg:End() )

		//@ 076,178 Button "Cancelar"                     Size 039,012 PIXEL OF _oDlg Action ( aadd( _aDados, { .F., "", "", "" } ) , _oDlg:End() )
		ACTIVATE MSDIALOG _oDlg CENTERED

		If nVol1 == 0
			//If ! MsgYesNo("Deseja emitir esta NF sem informar o número de Volumes?")
			//		lOk := .F.
			//EndIf
		EndIf				

	EndDo
	
	_GuiaTit() //ALTERAÇÃO DAS GUIAS E TITULOS

	If lOk
		// Grava as alteraçoes na SF2 
		dbSelectArea("SF2")
		If RecLock("SF2",.F.) .and. Empty(SF2->F2_CHVNFE)
			//MsgInfo("Atualizando Nota: " + SF2->F2_DOC)
			SF2->F2_TRANSP  := cTransp
			SF2->F2_VOLUME1 := nVol1  
			SF2->F2_ESPECI1 := cEsp1
			SF2->F2_VOLUME2 := nVol2
			SF2->F2_ESPECI2 := cEsp2
			SF2->F2_PBRUTO  := nPesBrut
			SF2->F2_PLIQUI  := nPesLiq		
			SF2->F2_PLACA   := cPlaca
			SF2->F2_UFPLACA := cUfPlaca
			SF2->F2_OBSNFE  := cObs	
			MsUnlock()
		EndIf
	EndIf

	// Gera Registro na CDL - Para NF Exportacao
	dbSelectArea("SD2")
	SD2->(dbSetOrder(3))
	dbSeek(xFilial("SD2") + SF2->F2_DOC + SF2->F2_SERIE)
	While ! EOF() .And. xFilial("SD2") + SF2->(F2_DOC + F2_SERIE) == SD2->D2_FILIAL + SD2->D2_DOC + SD2->D2_SERIE 	
		If lExp .and. Empty(SF2->F2_CHVNFE)
			dbSelectArea("CDL")
			CDL->(dbSetOrder(1)) // FILIAL + DOC + SERIE + CLIENT + LOJA + ITEMNF		
			//Cria registro CDL
			If CDL->(dbSeek(xFilial("CDL") + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA + SD2->D2_ITEM))
				RecLock("CDL", .F.)
			Else
				RecLock("CDL", .T.)
			EndIf
			//MsgInfo("Atualizando tabela CDL: " + CDL->CDL_DOC)
			CDL->CDL_FILIAL	:= xFilial("CDL")
			CDL->CDL_DOC	:= SF2->F2_DOC
			CDL->CDL_SERIE	:= SF2->F2_SERIE
			CDL->CDL_CLIENT	:= SF2->F2_CLIENTE
			CDL->CDL_LOJA	:= SF2->F2_LOJA
			CDL->CDL_UFEMB 	:= cUfEmb
			CDL->CDL_LOCEMB	:= cLocEmb		
			CDL->CDL_PRODNF := SD2->D2_COD
			CDL->CDL_ITEMNF := SD2->D2_ITEM					
			MsUnlock()
		EndIf
		SD2->(dbSkip())
	EndDo
	
	RestArea(aAreaAnt)

Return


Static Function fValTranp(cCodTransp)
	_cNomeTra   := Alltrim(Posicione("SA4",1,xFilial("SA4") + cCodTransp,"A4_NOME"))
Return ExistCpo("SA4",cCodTransp)


/*/{Protheus.doc} fDadNFE
Funcao que busca os dados de peso bruto, peso liquido e volume da NF.
@type function
@author Bruno Silva
@since 31/01/2017
@version 1.0
@param cDoc, character, Numero do Documento de Saida
@param cSerie, character, Serie do Documento de Saida
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function fDadNFE(cDoc,cSerie)
	Local aDados := {0,0,0} // PESBRU, PESOLIQ, VOLUMES
	Local cQry
	Local nVolQtd
	Local nVolProd := 0
	Local aQuant
	Local aPrdSemVol := {}
	Local cMsgVol := ""
	Local nI

	Default cDoc := '000006164'
	Default cSerie := '001'

	cQry := " SELECT SUM(B1_PESBRU * D2_QUANT) AS PESBRU, "
	cQry += " SUM(B1_PESO * D2_QUANT) AS PESOLIQ "
	//cQry += " SUM(D2_QUANT) AS QUANT "
	cQry += " FROM " + RetSQLName("SD2") + " SD2 "
	cQry += " 	INNER JOIN " + RetSQLName("SB1") + " SB1 "
	cQry += " 	ON SB1.D_E_L_E_T_ = '' "
	cQry += " 	AND B1_FILIAL = '"+ xFilial("SB1") +"' "
	cQry += " 	AND B1_COD = D2_COD "
	cQry += " WHERE SD2.D_E_L_E_T_ = '' "
	cQry += " AND D2_FILIAL = '"+ xFilial("SD2") +"' "
	cQry += " AND D2_DOC = '" + cDoc + "' "
	cQry += " AND D2_SERIE = '" + cSerie + "' "

	aRet := U_Qry2Array(cQry)

	If Len(aRet) > 0			
		aDados[1] := aRet[1,1] // PESBRU
		aDados[2] := aRet[1,2] // PESLIQ
	EndIf

	// Faz o calculo de volumes	
	cQry := " SELECT D2_COD, SUM(D2_QUANT) AS D2_QUANT "
	cQry += " FROM " + RetSQLName("SD2") + " SD2 "
	cQry += " WHERE SD2.D_E_L_E_T_ = '' "
	cQry += " AND D2_FILIAL = '"+ xFilial("SD2") +"' "
	cQry += " AND D2_DOC = '" + cDoc + "' "
	cQry += " AND D2_SERIE = '" + cSerie + "' "
	cQry += " GROUP BY D2_COD "
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), '_SD2', .F., .T.)
	_SD2->(dbGoTop())
	nVolQtd := 0
	While !_SD2->(EOF())
		// Busca os componentes do produto
		cQry := " SELECT G1_COMP "
		cQry += " FROM " + RetSQLName("SG1") + " SG1 "
		cQry += " WHERE SG1.D_E_L_E_T_ = '' "
		cQry += " AND G1_FILIAL = '"+ xFilial("SG1") +"' "
		cQry += " AND G1_COD = '"+ _SD2->D2_COD +"' "
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), '_SG1', .F., .T.)
		_SG1->(dbGoTop())
		While !_SG1->(EOF())		
			cQry := " SELECT MAX(G1_QUANT) AS G1_QUANT "
			cQry += " FROM " + RetSQLName("SG1") + " SG1 "
			cQry += " WHERE SG1.D_E_L_E_T_ = '' "
			cQry += " AND G1_COD = '"+ _SG1->G1_COMP +"' "
			cQry += " AND SUBSTRING(G1_COMP,1,3) = '215' "			
			aQuant :=U_Qry2Array(cQry)
			For nI := 1 To Len(aQuant)
				If aQuant[1,1] > nVolQtd 
					nVolQtd := aQuant[1,1]
				EndIf	
			Next nI
			_SG1->(dbSkip())	
		EndDo
		_SG1->(dbCloseArea())

		// Se o volume não foi encontrado na estutura, busca da SB1, se mesmo assim não existir
		// adicionar ao array aPrdSemVol, para mostrar mensagem ao final da rotina
		If nVolQtd == 0
			//If SB1->(FieldPos("B1_HQTDVOL")) > 0 
			If Posicione("SB1",1,xFilial("SB1")+_SD2->D2_COD,"B1_HQTDVOL") == 0 
				aAdd(aPrdSemVol,_SD2->D2_COD)
			Else
				nVolProd := _SD2->D2_QUANT * Posicione("SB1",1,xFilial("SB1")+_SD2->D2_COD,"B1_HQTDVOL")
			EndIf
			//Else
			//				aAdd(aPrdSemVol,_SD2->D2_COD)
			//		EndIf	
		Else
			nVolProd := _SD2->D2_QUANT * nVolQtd
		EndIf

		If Int(nVolProd) < nVolProd
			nVolProd := Int(nVolProd) + 1  
		EndIf	
		aDados[3] += nVolProd
		_SD2->(dbSkip())	
	EndDo
	_SD2->(dbCloseArea())

	cMsgVol := "Os produtos abaixo não possuem volumes cadastrados em sua estrura/cadastro: "+ Chr(13) + Chr(10)
	For nI := 1 To Len(aPrdSemVol)
		cMsgVol += Alltrim(aPrdSemVol[nI]) + ': '+ Alltrim(Posicione("SB1",1,xFilial("SB1")+aPrdSemVol[nI],"B1_DESC")) + Chr(13) + Chr(10)
	Next
	If Len(aPrdSemVol) > 0
		MsgAlert(cMsgVol,"Volumes Não Cadastrados")
	EndIf


	//U_ShowArray(aDados)
Return aDados

Static Function _GuiaTit()
	//Bloco que altera o número das guias e dos títulos para deixar com o mesmo número da nota

	//20130509 - Localiza guia gerada para alterar data de vencumento e incluir observação
	_cNumGuia := ""
	_cTipoImp := ""
	
	_lDifal	  := .F.
	_nCount := 1
	_cDoc     := SF2->F2_DOC
	_cSerie   := SF2->F2_SERIE 
	_cCliente := SF2->F2_CLIENTE 
	_cLoja    := SF2->F2_LOJA
	DbSelectArea("SF6")
	DbSetOrder(5)
	_cParc := "01"
	DbSeek(xFilial("SF6")+_cDoc+_cSerie+_cCliente+_cLoja)
	While SF6->F6_DOC == _cDoc .AND. SF6->F6_SERIE == _cSerie .AND. SF6->F6_CLIFOR == _cCliente .AND. SF6->F6_LOJA == _cLoja
		_cNumGuia := SF6->F6_NUMERO
		_cTipoImp := SF6->F6_TIPOIMP 
		_nValor   := SF6->F6_VALOR
		If SF6->F6_TIPOIMP = '3' .AND. _nCount > 1
			_cTipoImp := "B"
		EndIf

		RecLock("SF6",.F.)
		SF6->F6_NUMERO := _cDoc + " " + _cSerie //_cSerie+_cDoc
		SF6->F6_DTVENC := SF6->F6_DTARREC
		SF6->F6_OBSERV := "Ref. NF "+_cSerie+ _cDoc
		SF6->F6_TIPOIMP := _cTipoImp
		//20190327
		If _cTipoImp == '3' // ST 
			SF6->F6_CODREC:= "100099"
		ElseIf _cTipoImp == 'B' .AND. _lDifal == .F. //DIFAL
			SF6->F6_CODREC:= "100102"
			_lDifal := .T.
		ElseIf _cTipoImp == 'B' .AND. _lDifal == .T. //FCP
			SF6->F6_CODREC:= "100129"
		EndIf			
		MsUnlock()

		//20141015 - Localiza titulo da Guia para alterar

		if !Empty(_cNumGuia)
			//E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
			//_cParc := "01"
			DbSelectArea("SE2")
			DbSetOrder(1)
			DbSeek(xFilial("SE2")+ _cNumGuia)
			While SE2->(!EOF()) .AND. SE2->E2_PREFIXO + SE2->E2_NUM = _cNumGuia
				Reclock("SE2",.F.)
				SE2->E2_NUM := _cDoc
				_cNaturez := StrTran(AllTrim(SE2->E2_NATUREZ),'"','')
				//Independente de ser DIFAL ou FECP, sempre virá com o tipo = B, e a natureza do parâmetro da natureza da ST
				//não vai dar para diferenciar os tipos nesse caso - Marcos 20190509					
				If _cTipoImp == "B" .AND. SE2->E2_VALOR = _nValor
					SE2->E2_PREFIXO := "ICM" 
					//SE2->E2_NATUREZ := "30620"	
					//colocado essa chave pois estava dando indice duplicado quando tinha, por exemplo, difal e fecp
					SE2->E2_PARCELA := _cParc
					_cParc := Soma1(_cParc)
				ElseIf 	_cTipoImp == "3" .AND. SE2->E2_VALOR = _nValor
					SE2->E2_PREFIXO := "ST"
					//SE2->E2_NATUREZ := "30619"
					SE2->E2_PARCELA := _cParc
					_cParc := Soma1(_cParc)
				EndIf
				MsUnlock()
				SE2->(DBSKIP())
			Enddo
		Endif	
		_nCount++
		DbSelectArea("SF6")		
		SF6->(DbSkip())
	EndDo	




Return
