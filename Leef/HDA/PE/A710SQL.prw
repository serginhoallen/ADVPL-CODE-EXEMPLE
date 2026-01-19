#include 'totvs.ch'

/*/{Protheus.doc} A710SQL
 O ponto de entrada 'A710SQL' é utilizando no ambiente TopConnect para substituir o ponto de entrada A710FIL. 
 O PE é executado na montagem das query´s dos alias SB1, SC1, SC2, SC6, SC7 e SD4, 
 permitindo alterar o conteúdo da query que será executada.
@type function
@author Bruno Silva
@since 08/12/2016
@version 1.0
@return cQuery, Caracter, Nova query que será executada pela rotina de MRP.
@example
(examples)
@see (links_or_references)
/*/
User Function A710SQL()

	Local cAliasAtu := Paramixb[1]
	Local cQuery    := Paramixb[2]	
	Local aSit      := U_FB106FAT() // Retorna o Status considerado como liberado
	Local cSit
	
	//U_ShowArray(Paramixb)	
				
	If cAliasAtu == "SC6"
		For nI := 1 To Len(aSit)
			If Len(aSit) == 1
				cSit := "('" + aSit[nI] + "')
			Else		
				If nI == 1
					cSit := "("
				EndIf			
				If nI < Len(aSit)
					cSit += "'" + aSit[nI]+ "',"
				Else
					cSit += "'" + aSit[nI]+ "'"
				EndIf	
				If nI == Len(aSit)
					cSit += ")"
				EndIf
			EndIf							 		
		Next				
		// Query  para gerar apenas Pedidos de venda liberados pra produção
				
		cQuery := StrTran(cQuery,"ORDER BY  C6_FILIAL,C6_PRODUTO,C6_NUM,C6_ITEM","")
	 
		cQuery += " AND C6_NUM IN ( "
		cQuery += " 		SELECT C5_NUM "
		cQuery += " 		FROM "+ RetSQLName("SC5") +" SC5 "
		cQuery += "		WHERE SC5.D_E_L_E_T_ = '' "
		cQuery += " 		AND C5_NUM = C6_NUM "
		cQuery += " 		AND C5_FILIAL = C6_FILIAL "
		cQuery += " 		AND C5_HCTRPED IN "+ cSit // Pedido de venda liberado pra produção
		cQuery += " ) "
		
		cQuery += "ORDER BY  C6_FILIAL,C6_PRODUTO,C6_NUM,C6_ITEM "
		
		//cQuery += " 		AND F4_ESTOQUE = 'S' "	
		
		/*
		// Filtra somente TES que movimentam estoque
		cQuery += " AND C6_TES IN ( "
		cQuery += " 		SELECT F4_CODIGO "
		cQuery += " 		FROM "+ RetSQLName("SF4") +" SF4 "
		cQuery += "		WHERE SF4.D_E_L_E_T_ = '' "
		cQuery += " 		AND F4_CODIGO = C6_TES "
		cQuery += " 		AND F4_ESTOQUE = 'S' "		
		cQuery += " 		AND F4_FILIAL = '"+ xFilial("SF4") +"' "		
		*/
											
	EndIf
	
	//MemoWrite("C:\TEMP\MRP"+cAliasAtu+".txt",cQuery)	
	

Return cQuery