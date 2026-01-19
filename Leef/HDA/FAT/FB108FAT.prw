#include 'totvs.ch'

/*/{Protheus.doc} FB108FAT
Atualiza o campo B1_HTABPRC após alteração das tabelas de preço.
@type function
@author Bruno Silva
@since 20/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB108FAT(nOpc)

	Local aAreaDA1 := DA1->(GetArea())
	Local aAreaDA0 := DA0->(GetArea())
	Local aAreaSB1 := SB1->(GetArea())	
	Local cCodTab

	dbSelectArea("SB1")
	SB1->(dbSetOrder(1)) 
	dbSelectArea("DA1")
	DA1->(dbSetOrder(1)) // CODTAB + CODPRO	
	dbSelectArea("DA0")
	DA0->(dbSetOrder(2)) // ATIVO
	
	If nOpc == 3 .Or. nOpc == 4 // ALterou ou Incluiu 		
		If DA0->(dbSeek(xFilial("DA0") + "1"))
			While ! DA0->(EOF()) .And. DA0->(DA0_FILIAL + DA0_ATIVO) == xFilial("DA1") + "1"
				cCodTab := DA0->DA0_CODTAB		
				If DA1->(dbSeek(xFilial("DA1") + cCodTab))
					While ! DA1->(EOF()) .And. DA1->(DA1_FILIAL + DA1_CODTAB) == xFilial("DA1") + cCodTab
						If SB1->(dbSeek(xFilial("SB1") + DA1->DA1_CODPRO))																			
							If ! Alltrim(cCodTab) $ Alltrim(SB1->B1_HTABPRC)
								RecLock("SB1",.F.)
								SB1->B1_HTABPRC := AllTrim(SB1->B1_HTABPRC) +  Alltrim(cCodTab) + ";"
								MsUnlock()											
							EndIf					
						EndIf
						DA1->(dbSkip())
					EndDo
				EndIf				
				DA0->(dbSkip())
			EndDo
		EndIf
	Else
		fAtuSB1()		
	EndIf	
	
	RestArea(aAreaDA1)
	RestArea(aAreaDA0)
	RestArea(aAreaSB1)
Return

// Quando exclui a tabela de preco, limpa essa tabela do campo B1_HTABPRC.
Static Function fAtuSB1()

	Local cQry
	Local nI
	Local aCods
	Local _cEnt := CHR(13) + CHR(10)
	Local cCodTab  := DA0->DA0_CODTAB
	
	dbSelectArea("SB1")
	SB1->(dbSetOrder(1)) 
	
	If Empty(cCodTab)
		Return
	EndIf	
	 
	cQry := " SELECT B1_COD " + _cEnt
	cQry += " FROM "+ RetSQLName("SB1") +" SB1 " + _cEnt
	cQry += " WHERE SB1.D_E_L_E_T_ = '' " + _cEnt
	cQry += " AND B1_FILIAL = '"+ xFilial("SB1") +"' " + _cEnt
	cQry += " AND B1_HTABPRC LIKE '%"+ Alltrim(cCodTab) +"%'" + _cEnt
	
	//MemoWrite("C:\TEMP\fAtuSB1"+ cCodTab +".txt",cQry)
	aCods := U_Qry2Array(cQry)
	For nI := 1 To Len(aCods)
		If SB1->(dbSeek(xFilial("SB1") + aCods[nI,1]))
			If Alltrim(cCodTab) $ Alltrim(SB1->B1_HTABPRC)
				RecLock("SB1",.F.)
					SB1->B1_HTABPRC := StrTran(AllTrim(SB1->B1_HTABPRC),Alltrim(cCodTab)+";","")
				MsUnlock()											
			EndIf					
		EndIf
	Next nI
		
Return

