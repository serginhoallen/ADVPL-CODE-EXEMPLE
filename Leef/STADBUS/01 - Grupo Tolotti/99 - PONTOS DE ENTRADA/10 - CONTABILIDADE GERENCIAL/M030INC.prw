#include 'totvs.ch'

/*/{Protheus.doc} M030Inc
Ponto de Entrada para complementar a inclusão no cadastro do Cliente.
Adiciona registro na tabela CTD, referente ao cliente.
@type function
@author TOTVS RS - Bruno Silva
@since 29/04/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function M030Inc
	
	Local _aArea := GetArea()

	If PARAMIXB == 0 // Confirmou a inclusão			
		// Cria registro na tabela CTD
		U_CriaCTD(cEmpAnt ,SA1->A1_COD, SA1->A1_NOME ,"SA1")	
	EndIf	
	
	RestArea(_aArea)
	
Return


User Function CriaCTD(_cFilial, _cCodigo, _cDesc, _cAlias)

	Local _aArea := GetArea()
	Local _cFilCTD := ""
	
	dbSelectArea("CTD")
	CTD->(dbSetOrder(1))
	_cFilCTD := "01    "
	
	For nX := 1 to 2 // Vai criar duas linhas, uma para cada empresa (01 e 02)
		If ! CTD->(dbSeek(_cFilCTD + IIf(_cAlias == "SA1","1","2") + _cCodigo))
			RecLock("CTD",.T.)
			CTD->CTD_FILIAL := _cFilCTD// xFilial("CTD")
			CTD->CTD_ITEM   := IIf(_cAlias == "SA1","1","2") + _cCodigo 
			CTD->CTD_DESC01 := Alltrim(_cDesc)
			CTD_CLASSE := "2"
			CTD_NORMAL := "0"
			CTD_BLOQ   := "2"
			MsUnlock()
		EndIf
		_cFilCTD := "02    "
	Next	 		
	
	RestArea(_aArea)

Return Nil




User Function AtuCTD()
	
	Local _aArea := GetArea()
	Local cQry
	Local aRet := {} 
	Local nI
	Local nSA1 := 0
	Local nSA2 := 0
	
	MsgYesNo("Deseja executar a rotina de criação dos registro da tabela CTD para clientes e fornecedores?")
	
	// Clientes		
	cQry := " SELECT A1_FILIAL, A1_COD, A1_NOME "
 	cQry += " FROM " + RetSQLName("SA1") + " SA1 "
 	cQry += " WHERE SA1.D_E_L_E_T_ = '' "
 	cQry += " AND A1_FILIAL = '"+ xFilial("SA1") +"'"
 	cQry += " AND A1_ITEM <> '' "
 	cQry += " AND '1'+A1_COD NOT IN "
	cQry += " 				 (SELECT CTD_ITEM "
	cQry += " 				  FROM " + RetSQLName("CTD") + " CTD "
 	cQry += " 				  WHERE CTD.D_E_L_E_T_ = ''  "
	cQry += " 				  AND CTD_ITEM = '1'+SA1.A1_COD) "
	//cQry += " AND A1_COD BETWEEN '00000001' AND '00000843' "
	cQry += " ORDER BY  A1_COD "
	
	MemoWrite("C:\Temp\AtuCTDSA1.log", cQry)
	
	aRet := U_Qry2Array(cQry)
			
	For nI := 1 To Len(aRet)
		U_CriaCTD(aRet[nI,1], aRet[nI,2], aRet[nI,3], "SA1")
		nSA1 ++
	Next
	
	// Fornecedores		
	cQry := " SELECT A2_FILIAL, A2_COD, A2_NOME "
 	cQry += " FROM " + RetSQLName("SA2") + " SA2 "
 	cQry += " WHERE SA2.D_E_L_E_T_ = '' "
 	cQry += " AND A2_FILIAL = '"+ xFilial("SA2") +"'"
 	cQry += " AND A2_ITEMCTB <> '' "
 	cQry += " AND '2'+A2_COD NOT IN "
	cQry += " 				 (SELECT CTD_ITEM "
	cQry += " 				  FROM " + RetSQLName("CTD") + " CTD "
 	cQry += " 				  WHERE CTD.D_E_L_E_T_ = ''  "
	cQry += " 				  AND CTD_ITEM = '2'+SA2.A2_COD) "
	//cQry += " AND A2_COD BETWEEN '00000001' AND '00000843' "
	cQry += " ORDER BY A2_COD "
	
	MemoWrite("C:\Temp\AtuCTDSA2.log", cQry)
	
	aRet := U_Qry2Array(cQry)
	
	For nI := 1 To Len(aRet)
		U_CriaCTD(aRet[nI,1], aRet[nI,2], aRet[nI,3], "SA2")
		nSA2 ++
	Next
	
	If nSA1 + nSA2 > 0
		MsgInfo("Processo concluído, " + cValtoChar(nSA1 + nSA2) + " registros foram incluídos na tabela CTD. ")
	EndIf
	
	RestArea(_aArea)
	
Return

