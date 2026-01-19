#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"

User Function M460FIM()

	Local cNotas := ""
	Local cDoc		:= SD2->D2_DOC
	Local cSerie    := SD2->D2_SERIE

	Local lIntPipd  := GetMV("ES_PIPED11",.F.,.F.)
	Local aArea     := FWGetArea()
	Local cPortador := ""
	Local cFiliLog  := ""
	Local nX        := 0
	Local aParc     := {" ","A","B","C","D","E","F","G"}

	// Parâmetros para portadores de Contas a Receber por filial
	local cPortR01 := SuperGetMV("PC_FINR1", .F., "001")  // Filial 01 - CONTAS A RECEBER
	local cPortR02 := SuperGetMV("PC_FINR2", .F., "341")  // Filial 02 - CONTAS A RECEBER
	local cPortR03 := SuperGetMV("PC_FINR3", .F., "001")  // Filial 03 - CONTAS A RECEBER

	//VERIFICA SE EXISTE CODIGO DE ISS NO PRODUTO
	If !Empty(SD2->D2_CODISS)

		//MUDAR A TABELA SF3 APOS GRAVACAO DA NOTA FISCAL
		If MsgYesNo("Retem ISS NFS-e?")
			nValRET := '1'
		Else
			nValRET := '2'
		EndIf

		cQuery := " UPDATE " + RetSqlName("SF3") + " SET F3_RECISS = '" + nValRET + "' WHERE D_E_L_E_T_= '' AND F3_NFISCAL = '"+cDoc+"' AND F3_SERIE = '" + cSerie + "' AND F3_FILIAL = '" + xFilial("SF3") + "'"
		TCSqlExec(cQuery)
		U_PLFAT001()
	Else
		//Rotina para Gravar Observações no Pedido de Vendas
		U_PLFAT001()
	EndIF

	If lIntPipd
		DbSelectArea("SC6")
		DbSetOrder(1)
		DbSeek(xFilial("SC6")+SC5->C5_NUM)
		While !SC5->(Eof()) .And.  xFilial("SC6")+SC5->C5_NUM == SC6->C6_FILIAL+SC6->C6_NUM
			If !Empty(SC6->C6_NOTA)
				cNotas += SC6->C6_NOTA+";"
			EndIf
			SC6->(DbSkip())
		EndDo

		FwMsgRun(, {|| GrvPedPipedrive(AllTrim(SC5->C5_XIDPIPD),cNotas) }, "Aguarde...", "Atualizando Negócio no Pipedrive...")
	EndIf

	cFiliLog := FWCodFil()

	Do Case
	Case cFiliLog == "01"
		For nX := 1 to len(aParc)
			IF DbSeek("01"+Alltrim(cSerie)+Alltrim(cDoc)+aParc[nX]+"NF")
				RecLock("SE1",.F.)
				SE1->E1_PORTADO := cPortR01
				MsUnlock()
			ENDIF
		NEXT
	Case cFiliLog == "02"
		For nX := 1 to len(aParc)
			IF DbSeek("02"+Alltrim(cSerie)+Alltrim(cDoc)+aParc[nX]+"NF")
				RecLock("SE1",.F.)
				SE1->E1_PORTADO := cPortR02
				MsUnlock()
			ENDIF
		NEXT
	Case cFiliLog == "03"
		For nX := 1 to len(aParc)
			IF DbSeek("03"+Alltrim(cSerie)+Alltrim(cDoc)+aParc[nX]+"NF")
				RecLock("SE1",.F.)
				SE1->E1_PORTADO := cPortR03
				MsUnlock()
			ENDIF
		NEXT
	Otherwise
		// Filial não mapeada - usa padrão da filial 01
		cPortador := ""
	EndCase

	FWRestArea(aArea)

Return

Static Function GrvPedPipedrive(cIdDeal, cNotas)

	Local oService
	Local lOk := .T. as logical

	oService := PipedriveService():new()

	oService:setDealCustomField('8ccf5c3b56b622cf8fe2cf13a9ba4a967b645b1c',cNotas)
	oService:SendAlterDeal(cIdDeal)
	If !oService:lOk
		lOk := .F.
		conout(oService:cMsgErr)
	EndIf

	FreeObj(oService)

Return lOk
