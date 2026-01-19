#include 'totvs.ch'

/*/{Protheus.doc} M030INC
Ponto de Entrada para complementar a inclusão no cadastro do Cliente.
@type function
@author Bruno Silva
@since 07/01/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function M030INC()
 	Local _aArea := GetArea()
	Local nGRVALT := PARAMIXB  // Assis leef, contendo se foi clicado em salvar ou cancelar (250221)
	If nGRVALT # 3
	    if INCLUI 
		//  	U_SA12RD()//   Retirado o cadastro automatico na RD Station (reunião do ida 17/03/21)
		endif	
	EndIf
	If PARAMIXB == 0 // Confirmou a inclusão			
		//Adiciona registro na tabela CTD, referente ao cliente.
		U_CriaCTD(cEmpAnt ,SA1->A1_COD, SA1->A1_LOJA, SA1->A1_NOME ,"SA1")	
	EndIf	
	
	RestArea(_aArea)	
Return


User Function CriaCTD(_cFilial, _cCodigo, _cLoja, _cDesc, _cAlias)

	Local _aArea := GetArea()
	//Local _cFilCTD := ""
	
	dbSelectArea("CTD")
	CTD->(dbSetOrder(1))
	//_cFilCTD := "01    "
	
	//For nX := 1 to 2 // Vai criar duas linhas, uma para cada empresa (01 e 02)
	If ! CTD->(dbSeek(xFilial("CTD") + IIf(_cAlias == "SA1","1","2") + _cCodigo))
		RecLock("CTD",.T.)
		CTD->CTD_FILIAL := xFilial("CTD")
		CTD->CTD_ITEM   := IIf(_cAlias == "SA1","1","2") + _cCodigo 
		CTD->CTD_DESC01 := Alltrim(_cDesc)
		CTD_CLASSE := "2"
		CTD_NORMAL := "0"
		CTD_BLOQ   := "2"
		MsUnlock()
	EndIf
		//_cFilCTD := "02    "
	//Next	 
	
	// Atualiza Registro SA1 ou SA2		
	If _cAlias == "SA1"
		dbSelectArea("SA1")
		SA1->(dbSetOrder(1))
		If SA1->(dbSeek(xFilial("SA1") + _cCodigo + _cLoja)) //.and. Empty(SA1->A1_ITEM)
			RecLock("SA1",.F.)
			SA1->A1_ITEM  := "1" + _cCodigo 
			MsUnlock()			
		EndIf			
	ElseIf _cAlias == "SA2"
		dbSelectArea("SA2")
		SA2->(dbSetOrder(1))
		If SA2->(dbSeek(xFilial("SA2") + _cCodigo + _cLoja)) //.and. Empty(SA2->A2_ITEM) 
			RecLock("SA2",.F.)
			SA2->A2_ITEM  := "2" + _cCodigo 
			MsUnlock()			
		EndIf
	EndIf
	
	RestArea(_aArea)

Return Nil


User Function AtuCTD()
	
	Local _aArea := GetArea()
	Local cQry
	Local aRet := {}
	Local nI
	Local nSA1 := 0
	Local nSA2 := 0
	Local _cEnt := CHR(13) + CHR(10)

	If MsgYesNo("Deseja executar a rotina de criação dos registro da tabela CTD para clientes e fornecedores?")
	
		// Clientes		
		cQry := " SELECT A1_FILIAL, A1_COD, A1_LOJA, A1_NOME " + _cEnt
	 	cQry += " FROM " + RetSQLName("SA1") + " SA1 " + _cEnt
	 	cQry += " WHERE SA1.D_E_L_E_T_ = '' " + _cEnt
	 	cQry += " AND A1_FILIAL = '"+ xFilial("SA1") +"'" + _cEnt
	 	//cQry += " AND A1_ITEM <> '' " + _cEnt
	 	cQry += " AND '1'+A1_COD NOT IN " + _cEnt
		cQry += " 				 (SELECT CTD_ITEM " + _cEnt
		cQry += " 				  FROM " + RetSQLName("CTD") + " CTD " + _cEnt
	 	cQry += " 				  WHERE CTD.D_E_L_E_T_ = ''  " + _cEnt
		cQry += " 				  AND CTD_ITEM = '1'+SA1.A1_COD) " + _cEnt
		//cQry += " AND A1_COD BETWEEN '000021' AND '000021' " + _cEnt
		cQry += " ORDER BY  A1_COD "
		
		MemoWrite("C:\Temp\AtuCTDSA1.log", cQry)
		
		aRet := U_Qry2Array(cQry)
				
		For nI := 1 To Len(aRet)
			U_CriaCTD(aRet[nI,1], aRet[nI,2], aRet[nI,3],aRet[nI,4] , "SA1")
			nSA1 ++
		Next
		
		// Fornecedores		
		cQry := " SELECT A2_FILIAL, A2_COD, A2_LOJA, A2_NOME " + _cEnt
	 	cQry += " FROM " + RetSQLName("SA2") + " SA2 " + _cEnt
	 	cQry += " WHERE SA2.D_E_L_E_T_ = '' " + _cEnt
	 	cQry += " AND A2_FILIAL = '"+ xFilial("SA2") +"'" + _cEnt
	 	//cQry += " AND A2_ITEM <> '' " + _cEnt
	 	cQry += " AND '2'+A2_COD NOT IN " + _cEnt
		cQry += " 				 (SELECT CTD_ITEM " + _cEnt
		cQry += " 				  FROM " + RetSQLName("CTD") + " CTD "  + _cEnt
	 	cQry += " 				  WHERE CTD.D_E_L_E_T_ = ''  " + _cEnt
		cQry += " 				  AND CTD_ITEM = '2'+SA2.A2_COD) " + _cEnt
		//cQry += " AND A2_COD BETWEEN '000007' AND '000007' " + _cEnt
		cQry += " ORDER BY A2_COD "
		
		MemoWrite("C:\Temp\AtuCTDSA2.log", cQry)
		
		aRet := U_Qry2Array(cQry)
		
		For nI := 1 To Len(aRet)
			U_CriaCTD(aRet[nI,1], aRet[nI,2], aRet[nI,3],aRet[nI,4], "SA2")
			nSA2 ++
		Next
		
		If nSA1 + nSA2 > 0
			MsgInfo("Processo concluído, " + cValtoChar(nSA1 + nSA2) + " registros foram incluídos na tabela CTD. ")
		ELse	
			Msgalert("Processo concluído, nenhum registro criado na tabela CTD.")
		EndIf
	EndIf
	RestArea(_aArea)
	
Return
