#Include 'Protheus.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} ATF060END
Ponto de Entrada na Gravação de dados adicionais após a transação da 
transferência de ativo
@author  Totvs
@since   02/05/2024
@obs 	 Konecta
@version P12
/*/
//-------------------------------------------------------------------
User Function ATF060END()

	Local aArea 	:= GetArea()
	Local aParam	:= PARAMIXB //Objeto que vem como parÃ¢metro.
	Local cFilDest := aParam[1]:GetModel("GridFNR"):Getvalue("FNR_FILDES")
	Local cBase		:= aParam[1]:GetModel("GridFNR"):Getvalue("FNR_CBAORI")
	Local cItem		:= aParam[1]:GetModel("GridFNR"):Getvalue("FNR_ITEORI")
	Local cCusto	:= POSICIONE("ZA9",1,cFilDest,"ZA9_CUSTO")
   Local cChave   := cFilDest + cBase + cItem

	dbSelectArea("SN1")
	dbSetOrder(1)

	If dbSeek(cChave)
		Reclock("SN1", .F.)
			N1_STATUS := '0' // CONTA NO DESTINO
		MsUnlock()
	EndIf

	dbSelectArea("SN3")
	DbSetOrder(1)//N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO

	If dbSeek(cChave)
		RecLock("SN3",.F.)
		//Centro de Custo
		SN3->N3_CUSTBEM:= cCusto
		//SN3->N3_CDEPREC:= cCusto
		SN3->N3_CCUSTO	:= cCusto
		SN3->(MsUnlock())
	EndIf

	dbSelectArea("SN4")
	dbSetOrder(1)
 
	If dbSeek(cChave)

		While SN4->(!EOF()) .And. cChave==SN4->(N4_FILIAL+N4_CBASE+N4_ITEM)

			Reclock("SN4", .F.)
				N4_CCUSTO := cCusto // CONTA NO DESTINO
			MsUnlock()

			SN4->(dbSkip())

		EndDo

	Endif

	RestArea(aArea)

Return
