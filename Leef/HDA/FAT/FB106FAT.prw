#include 'totvs.ch'

/*/{Protheus.doc} FB106FAT
Funcao que retorna a situação de pedido de venda considerado como aprovado para a produção.
@type function
@author Bruno Silva
@since 08/12/2016
@version 1.0
@param lFatura, Logico, .T. = Retorna Status de Liberação para Faturamento, .F. = Retorna Status de Liberação para producao
@return ${return}, ${return_description}
@example
U_FB106FAT()
@see (links_or_references)
/*/
User Function FB106FAT(lFatura)	
	Local cQry
	Local cSit := ""
	Local aSit := {}
	Local aRet
	Local nI
	Default lFatura := .F.
		
	If lFatura // Retorna Status de liberação para Faturamento
		cQry := " SELECT MAX(Z4_SEQUEN) "
		cQry += " FROM "+ RetSQLName("SZ4") +" SZ4 "
		cQry += " WHERE SZ4.D_E_L_E_T_ = '' "
		cQry += " AND Z4_FILIAL = '"+ xFilial("SZ4") +"' "
		cQry += " AND Z4_ATIVO = '1' "
	ELse // Retorna Status de liberação para Producao	
		cQry := " SELECT Z4_SEQUEN "
		cQry += " FROM "+ RetSQLName("SZ4") +" SZ4 "
		cQry += " WHERE SZ4.D_E_L_E_T_ = '' "
		cQry += " AND Z4_FILIAL = '"+ xFilial("SZ4") +"' "
		cQry += " AND Z4_ATIVO = '1' "
		cQry += " AND Z4_LIBPROD = 'S' "	
		cQry += " ORDER BY Z4_SEQUEN " 	 
	EndIf
			
	aRet := U_Qry2Array(cQry)
	If Len(aRet) > 0	
		If lFatura	
			cSit := aRet[1,1]		
		Else
			For nI := 1 To Len(aRet)
				aAdd(aSit,aRet[nI,1])
			Next nI
		EndIf	
	Else 
		MsgAlert("Não foi encontrada situação válida para Pedidos de Venda. Verifique o cadastro de Permissões de Liberação de Pedidos de Venda.", "ATENÇÃO") 
	EndIf
	
	If lFatura	
		Return cSit		
	Else
		Return aSit
	EndIf
				
Return cSit

User Function fRetOpcZ4()
	Local aOpcoes := {} 		

	dbSelectArea("SZ4")
	SZ4->(dbSetOrder(1))
	If SZ4->(dbSeek(xFilial("SZ4") + "1"))
		While ! SZ4->(EOF()) .and. SZ4->(Z4_FILIAL + Z4_ATIVO) == xFilial("SZ4") + "1"
			If Alltrim(__cUserID) $ SZ4->Z4_USUARIO 
				aAdd(aOpcoes,{ SZ4->Z4_SEQUEN, SZ4->Z4_SEQAPRO })
				aAdd(aOpcoes,{ SZ4->Z4_SEQUEN, SZ4->Z4_SEQREPR })
			EndIf	
			SZ4->(dbSkip())			
		EndDo 
	EndIf	
	
Return aOpcoes

