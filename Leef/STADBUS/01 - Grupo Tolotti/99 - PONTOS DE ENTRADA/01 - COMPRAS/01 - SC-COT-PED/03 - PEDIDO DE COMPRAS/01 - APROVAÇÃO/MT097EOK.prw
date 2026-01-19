#include 'totvs.ch'
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT097EOK     º Autor ³ Bruno Silva        º Data ³  02/06/16º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUnidade  TRS     	   º Contato ³ bruno.fernando@totvs.com.br        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Valida Estorno da liberacao do documento de alçadas.         ±± 
±±?       	                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para Stadtbus                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ ±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function MT097EOK()

	Local _aArea   := GetArea()
	Local lRet := .T.
	Local aDadAprov
	
	
	// Validação para forcar que o processo de estorno seja feita de forma regressiva,
	// Exemplo: O aprovador 1 nao podera estornar uma liberacao quando algum superior 
	// esteja com sua liberacao ok.
	// Isso é necessario para o controle de saldos de alçadas.
	
	
	//aDadAprov := U_DadAprov(xFilial("SC7"), SCR->CR_NUM) //Retorno { CR_TOTAL, CR_APROV, CR_USER, CR_NIVEL }	
	//lRet := U_ValEstor(SCR->CR_NUM, aDadAprov[1,4])
	
	RestArea(_aArea)

Return lRet

// -- Retorna se a estorno pode ou nao ser efetuado
User Function ValEstor(cNumDoc, cNivel)

	Local lValid := .T.
	Local cQry
	Local nI
	Local cMsg := ""
	
	cQry := " SELECT CR_USER " 
	cQry += " FROM SCR010 SCR "
	cQry += " WHERE SCR.D_E_L_E_T_  = '' "
	cQry += " AND CR_FILIAL = '"+ xFilial("SCR") +"' " 
	cQry += " AND CR_NUM = '"+ cNumDoc +"' "
	cQry += " AND CR_STATUS = '03' "
	cQry += " AND CR_DATALIB <> '' "
	cQry += " AND CR_NIVEL > '"+ cNivel +"' "
	
	aRet := U_Qry2Array(cQry)
	
	If Len(aRet) > 0
		cMsg := "Estorno não permitido. O(s) aprovadore(s) abaixo, deve(m) fazer o estorno deste documento:" + CHR(13) + CHR(10)
		For	nI := 1 To Len(aRet) 			
			cMsg += "- "+ aRet[nI, 1] +": "+ Alltrim(UsrRetName(aRet[nI, 1])) + CHR(13) + CHR(10)		
		Next
		lValid := .F.
		MsgAlert(cMsg, "Estorno de Documentos")
	EndIf

Return lValid