#include "protheus.ch"
/*-----------------------------------------------------------------------
{Protheus.doc} 	LP650
				Lançamento Padrão 650
@type 			function
@version  		1.0
@author 		Carlos Eduardo Saturnino - Bird It
@since 			17/11/2022
-----------------------------------------------------------------------*/
User Function LP650()

	Local aArea     := GetArea()
	Local aAreaSF1  := SF1->(GetArea())
	Local aAreaSE2  := SE2->(GetArea())
	Local aAreaSED  := SED->(GetArea())
	Local aAreaCTT	:= CTT->(GetArea())
	Local cPrefixo	:= GetNewPar("MV_2DUPREF","")	
	Local cNatureza	:= ""	
	Local cConta	:= ""
	Local cNormal 	:= ""
	
	//----------------------------------------------------------------
	// Recupera o Prefixo da parcela do título criado
	//----------------------------------------------------------------
	cPrefixo := PadR(If(!Empty(cPrefixo),&(cPrefixo),SD1->D1_SERIE),Tamsx3("E2_PREFIXO")[1])

	//----------------------------------------------------------------
	// Recupera a Natureza Financeira do Documento de Entrada de acor-
	// do com o tipo de contabilização (On Line / Off Line)
	//----------------------------------------------------------------
	If !FwIsInCallStack("CTBANFE")				
		cNatureza := Alltrim(MaFisRet(,"NF_NATUREZA"))
	Else
		cNatureza := Alltrim(Posicione("SE2", 6, xFilial("SE2") + SF1->F1_FORNECE + SF1->F1_LOJA + cPrefixo  + SF1->F1_DOC,"E2_NATUREZ"))
	Endif

	//----------------------------------------------------------------
	// Valida se a Nota gerou Título no Contas a Receber, e nesse
	// caso (se encontrar) não se trata de nota do tipo N (Normal)
	//----------------------------------------------------------------
	If !dbSeek(xFilial("SE1")+SF1->F1_FORNECE+SF1->F1_LOJA+cPrefixo+SF1->F1_DOC)
		
		//----------------------------------------------------------------
		// Seleciona e ordena nas tabelas do sistema
		//----------------------------------------------------------------
		dbSelectArea("SED")
		SED->(dbSetOrder(1)) // FILIAL + NATUREZA

		dbSelectArea("CTT")
		CTT->(dbSetOrder(1)) // FILIAL + CC

		If SED->(dbSeek(xFilial("SED") + cNatureza))
			
			//----------------------------------------------------------------
			// Seleciona a conta de acordo com o tipo do rateio
			//----------------------------------------------------------------
			If Alltrim(SD1->D1_RATEIO)=='1' .And. CTT->(dbSeek(xFilial("CTT")+SDE->DE_CC))
				cNormal := CTT->CTT_XADMPR
			ElseIf Alltrim(SD1->D1_RATEIO)<>'1' .And. CTT->(dbSeek(xFilial("CTT")+SD1->D1_CC))
				cNormal := CTT->CTT_XADMPR
			ElseIf Empty(SD1->D1_CC)
				FWAlertWarning("O campo Centro de Custos não foi preenchido. Inclua a conta contábil manualmente", "Centro de Custos em branco")
			EndIf

			//----------------------------------------------------------------
			// Seleciona a conta contábil
			//----------------------------------------------------------------
			If !Empty(cNormal)
				If ALLTRIM(cNormal) == "1"
					cConta := SED->ED_XDEBADM
				Else
					cConta := SED->ED_CONTA
				Endif
			Else
				FWAlertWarning("O Campo Adm Produt (CTT_XADMPR) não está preenchido. Inclua a conta contábil manualmente", "Adm Produt em branco")
			EndIf
		EndIf
	Endif

	//----------------------------------------------------------------
	// Restaura area de trabalho
	//----------------------------------------------------------------
	CTT->(RestArea(aAreaCTT))
	SED->(RestArea(aAreaSED))
	SE2->(RestArea(aAreaSE2))
	SF1->(RestArea(aAreaSF1))
	RestArea(aArea)

Return(cConta)
