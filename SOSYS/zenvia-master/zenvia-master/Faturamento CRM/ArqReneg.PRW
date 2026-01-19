#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"
#INCLUDE "TOTVS.CH"

// #######################################################################################
// ------------------------------------------------------------------------------------ ##
// Fonte: ArqReneg.PRW                                                                  ##
// Tipo......: (X) Classe  ( ) Gatilho  ( ) Ponto de Entrada     	                    ##
// ------------------------------------------------------------------------------------ ##
// Autor.....: Guilherme Barrios - Sosys Business Insight       					    ##
// Data......: 18/03/2021                                                               ##
// Objetivo..: Envia notificação de faturas CRM renegociadas   							##
//                                                                                      ##
// #######################################################################################

Class arquivosRenegociacao 

	Data cContrato      AS STRING // E1_ZENCTRO
	Data cTotal         AS STRING // E1_VALOR
	Data cValsva        AS STRING // E1_VALOR
	Data cValrps        AS STRING // E1_VALOR
	Data cEmissao       AS STRING // E1_EMISSAO
	Data cVencto        AS STRING // E1_VENCTO
	Data cEmiReneg      AS STRInG // ZX_DATE
	Data cNFSeNumber    AS STRING // E1_NFELETR atual
	Data cCRM           AS STRING // C5_ZENINTE
	Data cPref          AS STRING // E1_PREFIXO
	Data cNum           AS STRING // E1_NUM
	Data cParcela       AS STRING // E1_PARCELA
	Data cJson	        AS STRING // Json gerado
	Data cFrmPag        AS STRING // ZX_FORMPAG
	Data cSvaNumber		AS STRING // E1_NUM
	Data aLinkFat       AS ARRAY  // E1_LINKFAT
	Data aBol_NFSe      AS ARRAY  // E1_LINKBOL
	
    Method new() CONSTRUCTOR
	Method montarJson()

EndClass 

Method new(cContrato,nTotal,nOldValsva,noldValrps,nValReneg,cEmissao,cVencto,cEmiReneg,cNFSeNumber,aBol_NFSe,aLinkFat,cPref,cNum,cParcela,cFrmPag,cSvaNumber,nCRM) class arquivosRenegociacao

	::cJson          := ''
	::cContrato      := AllTrim(cContrato)
	::cEmissao       := SubStr(cEmissao,0,4) + '-' + SubStr(cEmissao,5,2) + '-' + SubStr(cEmissao,7,2)  + " " + ZENMS()
	::cVencto        := SubStr(cVencto,0,4) + '-' + SubStr(cVencto,5,2) + '-' + SubStr(cVencto,7,2)
	::cEmiReneg      := SubStr(cEmiReneg,0,4) + '-' + SubStr(cEmiReneg,5,2) + '-' + SubStr(cEmiReneg,7,2)  + " " + ZENMS()
	::cTotal         := AllTrim(Str(nTotal,,2)) 
	::cValsva        := AllTrim(Str(noldValsva,,2)) 
	::cValrps        := AllTrim(Str(noldValrps,,2)) 
	::cPref          := AllTrim(cPref)
	::cNum           := AllTrim(cNum)
	::cParcela       := AllTrim(cParcela)
	::cCRM           := AllTrim(Str(nCRM))
	::aBol_NFSe      := aBol_NFSe
	::aLinkFat       := aLinkFat
	::cNFSeNumber    := AllTrim(cNFSeNumber)
	::cFrmPag        := AllTrim(cFrmPag)
	::cSvaNumber	 := AllTrim(cSvaNumber)

Return Self 

Method montarJson() class arquivosRenegociacao
	
	Local lOK := .F. 
	Local nI := 0

	Private aHeadOut := {}
	Private cUniJson := ''
	Private oRest := FWRest():New("https://protheus-connector.zenvia.com") 

	::cJson := '{'
	::cJson += '"contractNumber": "' + ::cContrato + '",'
	::cJson += '"totalCharged": ' + ::cTotal + ','
	::cJson += '"svaTotalCharged": ' + ::cValsva + ','
	::cJson += '"nfseTotalCharged": ' + ::cValrps + ','
	::cJson += '"issuedAt": "' + ::cEmissao + '",'
	::cJson += '"dueDate": "' + ::cVencto + '",'
	::cJson += '"crmLegacyId": ' + ::cCRM + ','
	::cJson += '"paymentMethodType": "' + ::cFrmPag + '",'
	
	If Len(::aBol_NFSe) <> 0
		::cJson += '"nfseNumber": "' + ::cNFSeNumber + '",'
		::cJson += '"svaNumber": null,'
	Else 
		::cJson += '"nfseNumber": null,'
		::cJson += '"svaNumber": "' + ::cSvaNumber + '",'
	EndIf 

	If Len(::aLinkFat) == 0
		::cJson += '"svaRenegotiation": null,'
		::cJson += '"nfseRenegotiation": {'
		::cJson += '"renegotiatedAt": "' + ::cEmiReneg + '",'
		::cJson += '"installments": ['
	Else 
		::cJson += '"nfseRenegotiation": null,'
		::cJson += '"svaRenegotiation": {'
		::cJson += '"renegotiatedAt": "' + ::cEmiReneg + '",'
		::cJson += '"installments": ['
	EndIf 

    For nI := 1 to Len(::aLinkFat)
        If nI >= 2
			::cJson += ','
		EndIf 

		::cJson += '{"index": ' + AllTrim(Str(nI)) + ','
        ::cJson += '"value": ' + AllTrim(Str(::aLinkFat[nI][01],,2)) + ','
        ::cJson += '"dueDate":"' + SubStr(::aLinkFat[nI][02],0,4) + '-' + SubStr(::aLinkFat[nI][02],5,2) + '-' + SubStr(::aLinkFat[nI][02],7,2) + '",'
        If !Empty(::aLinkFat[nI][03])
			::cJson += '"document": {'
			::cJson += '"type": "BOLETO_FAT",'
        	::cJson += '"url": "' + ::aLinkFat[nI][03] + '"}}]}}'
		Else 
			::cJson += '"document": null}]}}'
		EndIf 
	Next nI

	For nI := 1 to Len(::aBol_NFSe)
        If nI >= 2
			::cJson += ','
		EndIf 

		::cJson += '{"index": ' + AllTrim(Str(nI)) + ','
		::cJson += '"value": ' + AllTrim(Str(::aBol_NFSe[nI][01],,2)) + ','
		::cJson += '"dueDate":"' + SubStr(::aBol_NFSe[nI][02],0,4) + '-' + SubStr(::aBol_NFSe[nI][02],5,2) + '-' + SubStr(::aBol_NFSe[nI][02],7,2) + '",'
		
		If !Empty(::aBol_NFSe[nI][03])
			::cJson += '"document": {'
			::cJson += '"type": "BOLETO_FAT",'
			::cJson += '"url": "' + ::aBol_NFSe[nI][03] + '"}}]}}'
		Else 
			::cJson += '"document": null}]}}'
		EndIf 
	Next nI

	oRest:SetPath("/api/v1/invoices-crm/"+::cCRM+"/actions/communicate-invoice-renegotiation")
	oRest:SetPostParams(::cJson)
	aadd(aHeadOut,"Content-Type: application/json")
	aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')

	If oRest:Post(aHeadOut) // Validando teste
		ConOut('Json Enviado: ' + ::cJson)
		lOk := .T.
		
		// Grava o processamento em uma tabela de LOG
		U_ZENA010(::cCRM,;										// Campos Chave
	  		"ARQRENEG",;										// Rotina executada
			Date(),;											// Data da execucao
			Time(),;											// Hora da execucao
			"POST de renegociacao CRM enviada com sucesso.",;	// Mensagem resumida
			"Json enviado com sucesso",;						// Mensagem detalhada
			"POST",;											// Tipo de operacao
			"1",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
			::cJson)	 										// Estrutura Json enviada na requisicao

		DbSelectArea("SZX")
		DbSetOrder(2) // Filial + Prefixo + Num + Parcela
		If dbseek( xFilial("SE1") + ::cPref + ::cNum + ::cParcela )
			while (! SZX->(eof())) .and. SZX->ZX_NUM == ::cNum .AND. SZX->ZX_PREFIXO == ::cPref .AND. SZX->ZX_PARCELA == ::cParcela
				RecLock("SZX",.F.)
					SZX->ZX_ENVIADO := "1"
				MsUnLock()
				SZX->(dbskip())	
			EndDo
			SZX->(dbCloseArea())
		EndIf 
	Else 
		ConOut('Json Enviado: ' + ::cJson)
		conout(oRest:GetLastError()) 
		
		// Grava o processamento em uma tabela de LOG
		U_ZENA010(::cCRM,;							// Campos Chave
	  		"ARQRENEG",;							// Rotina executada
			Date(),;								// Data da execucao
			Time(),;								// Hora da execucao
			"Erro no POST de renegociacao CRM.",;	// Mensagem resumida
			oRest:GetLastError(),; 					// Mensagem detalhada
			"POST",;								// Tipo de operacao
			"2",;									// Tipo de ocorrencia (1 = OK, 2 = Erro)
			::cJson)	 							// Estrutura Json enviada na requisicao
		lOk := .F.

		DbSelectArea("SZX")
		DbSetOrder(2) // Filial + Prefixo + Num + Parcela
		If dbseek( xFilial("SE1") + ::cPref + ::cNum + ::cParcela )
			while (! SZX->(eof())) .and. SZX->ZX_NUM == ::cNum .AND. SZX->ZX_PREFIXO == ::cPref .AND. SZX->ZX_PARCELA == ::cParcela
		    	RecLock("SZX",.F.)
					SZX->ZX_ENVIADO := "3"
					SZX->ZX_LINKBOL := 'ERRO NO ENVIO RENEGOCIACAO CRM'
					SZX->ZX_LINKNOT := 'ERRO NO ENVIO RENEGOCIACAO CRM'
		    	MsUnLock()
				SZX->(dbskip())
			EndDo
		    SZX->(dbCloseArea())
		EndIf
	EndIf
Return (lOk)

Static Function ZENMS()

Local nHH, nMM , nSS, nMS := seconds() 

nHH := int(nMS/3600) 
nMS -= (nHH*3600) 
nMM := int(nMS/60) 
nMS -= (nMM*60) 
nSS := int(nMS) 
nMS := (nMs - nSS)*1000 

Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)
