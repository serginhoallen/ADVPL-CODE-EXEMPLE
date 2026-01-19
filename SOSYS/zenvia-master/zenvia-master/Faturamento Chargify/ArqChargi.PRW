#include 'protheus.ch'
#include 'parmtype.ch'
#include "TOPCONN.CH"
#INCLUDE "TOTVS.CH"

// #######################################################################################
// ------------------------------------------------------------------------------------ ##
// Fonte: ArquiCRM.PRW                                                                  ##
// Tipo......: (X) Classe  ( ) Gatilho  ( ) Ponto de Entrada     	                    ##
// ------------------------------------------------------------------------------------ ##
// Autor.....: Guilherme Barrios - Sosys Business Insight       					    ##
// Data......: 07/01/2021                                                               ##
// Objetivo..: Envia notificação de faturas emitidas pelo Chargify						##
//                                                                                      ##
// #######################################################################################

Class ArquivosChargify

    Data cJson	    AS STRING
	Data cXml	    AS STRING
	Data cNota	    AS STRING
	Data cBoleto    AS STRING
	Data cContrato  AS STRING
	Data cNFSE	    AS STRING
	Data cInvoice   AS STRING
	Data cNum	    AS STRING
	Data cPref	    AS STRING
	Data cParcela   AS STRING
	Data cMoeda     AS STRING
	Data cSva       AS STRING
	Data cNfseTotal AS STRING
	Data cSvaTotal  AS STRING
	Data cTotal     AS STRING

    Method new() CONSTRUCTOR
	Method montarJson()

EndClass 

Method new(cContrato,cNFSE,cBoleto,cNota,cXml,cNum,cPref,cParcela,cInvoice,cMoeda,cSva,cNfseTotal,cSvaTotal,cTotal) class ArquivosChargify

	::cJson      := ''
	::cXml       := AllTrim(cXml)
	::cNota      := AllTrim(cNota)
	::cBoleto    := AllTrim(cBoleto)
	::cContrato  := AllTrim(cContrato)
	::cNfse      := AllTrim(cNFSE)
	::cInvoice   := AllTrim(cInvoice)
	::cNum       := AllTrim(cNum)
	::cPref      := AllTrim(cPref)
	::cParcela   := AllTrim(cParcela)
    ::cSva       := AllTrim(cSva)
	::cNfseTotal := AllTrim(cNfseTotal)
	::cSvaTotal  := AllTrim(cSvaTotal)
	::cTotal     := AllTrim(cTotal)
	::cMoeda     := cMoeda

Return Self 

Method montarJson() class ArquivosChargify
	
	Local lOK      := .F. 
	Local lValid   := .F.
    Local cSimbolo := SuperGetMV("MV_MOEDAZE", .F. , "BRL;USD;EUR;JPY;GBP;MXN;COP;CLP") + ";"
    lOCAL cSifraM  := U_P_CORTA(cSimbolo, ";", ::cMoeda)

	Private aHeadOut := {}
	Private oRest := FWRest():New("https://protheus-connector.zenvia.com")

	::cJson := '{"documents": [ '
	
	If !Empty(::cXml)
		::cJson += '{"documentType": "NFSE_XML",'
		::cJson += '"url": "' + ::cXml + '"}'
		lValid := .T.
	EndIf 
	
	If !Empty(::cNota)
		If lValid == .T.
			::cJson += ','
		EndIf 
		::cJson += '{"documentType":"NFSE",'
		::cJson += '"url":"' + ::cNota  + '"}'
		lValid := .T.
	EndIf 

	If !Empty(::cBoleto)
		If lValid == .T.
			::cJson += ','
		EndIf 
		::cJson += '{"documentType":"BOLETO",'
		::cJson += '"url":"' + ::cBoleto  + '"}'
		lValid := .T.
	EndIf 

	If !Empty(::cSva)
		If lValid == .T.
			::cJson += ','
		EndIf 
		::cJson += '{"documentType":"BOLETO_FAT",'
		::cJson += '"url":"' + ::cSva  + '"}'
		lValid := .T.
	EndIf 

	::cJson += '],'
	::cJson += '"subscriptionZenviaCode":"' + ::cContrato + '",'
	
	If !Empty(::cNfse)
		::cJson += '"nfseNumber":"' + ::cNfse + '",'
	EndIf 
	
	::cJson += '"nfseTotalCharged":"' + ::cNfseTotal + '",'
	::cJson += '"svaTotalCharged":"'+::cSvaTotal+'",'
	::cJson += '"currency": "' + cSifraM + '",'
	::cJson += '"totalCharged":' + ::cTotal
	::cJson += '}'

	oRest:SetPath("/api/v1/invoices/" + ::cInvoice + "/actions/communicate-invoice-issuance") 
	oRest:SetPostParams(::cJson)
	aadd(aHeadOut,"Content-Type: application/json")
	aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
	  
	If oRest:Post(aHeadOut) // Validando teste
		ConOut('Json Enviado: ' + ::cJson)
		lOk := .T.
		
		// Grava o processamento em uma tabela de LOG
		U_ZENA010(::cNum,;										    // Campos Chave
	     		  "ARQCHARGI",;										// Rotina executada
			      Date(),;											// Data da execucao
			      Time(),;											// Hora da execucao
			      ::cNum+" Enviado com sucesso",;					// Mensagem resumida
			      "POST de invoice Chargify enviada com sucesso.",;	// Mensagem detalhada
			      "POST",;											// Tipo de operacao
			      "1",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
			      ::cJson)	 										// Estrutura Json enviada na requisicao

		DbSelectArea("SZX")
		DbSetOrder(2) // Filial + Prefixo + Num + Parcela
		If dbseek(xFilial("SE1") + ::cPref + ::cNum + ::cParcela )
			while (! SZX->(eof())) .and. SZX->ZX_NUM == ::cNum .AND. SZX->ZX_PREFIXO == ::cPref .AND. SZX->ZX_PARCELA == ::cParcela
				RecLock("SZX",.F.)
					SZX->ZX_ENVIADO := "1"
					SZX->ZX_LINKBOL := ::cBoleto
					SZX->ZX_LINKNOT := ::cNota
					SZX->ZX_LINKXML := ::cXML
					SZX->ZX_LINKFAT := ::cSVA
				MsUnLock()
				SZX->(dbskip())	
			EndDo
			SZX->(dbCloseArea())
		EndIf 

		dbSelectArea("SE1")
		dbSetOrder(1)//F2_FILIAL
		If dbSeek( xFilial("SE1") + ::cPref + ::cNum + ::cParcela )
			while (! SE1->(eof())) .and. SE1->E1_NUM == ::cNum .AND. SE1->E1_PREFIXO == ::cPref .AND. SE1->E1_PARCELA == ::cParcela
		    	RecLock("SE1",.F.)
					SE1->E1_LINKBOL	:= ::cBoleto
					SE1->E1_LINKXML	:= ::cXML
					SE1->E1_LINKNOT	:= ::cNota
					SE1->E1_LINKFAT := ::cSva
		    	MsUnLock()
				SE1->(dbskip())	
			EndDo 
		EndIf
		SE1->( dbCloseArea() )
	Else 
		ConOut('Json Enviado: ' + ::cJson)
		conout(oRest:GetLastError())
		
		// Grava o processamento em uma tabela de LOG
		U_ZENA010(::cNum,;						    // Campos Chave
	  		      "ARQCHARGI",;						// Rotina executada
			      Date(),;							// Data da execucao
			      Time(),;							// Hora da execucao
			      "Erro no POST de invoice CRM .",;	// Mensagem resumida
			      oRest:GetLastError(),; 			// Mensagem detalhada
			      "POST",;							// Tipo de operacao
			      "2",;								// Tipo de ocorrencia (1 = OK, 2 = Erro)
			      ::cJson)	 						// Estrutura Json enviada na requisicao
		lOk := .F.

		DbSelectArea("SZX")
		DbSetOrder(2) // Filial + Prefixo + Num + Parcela
		If dbseek(xFilial("SE1") + ::cPref + ::cNum + ::cParcela )
			while (! SZX->(eof())) .AND. SZX->ZX_NUM == ::cNum .AND. SZX->ZX_PREFIXO == ::cPref .AND. SZX->ZX_PARCELA == ::cParcela
		    	RecLock("SZX",.F.)
				   SZX->ZX_ENVIADO := "3"
		    	MsUnLock()
				SZX->(dbskip())
			EndDo
		    SZX->(dbCloseArea())
		EndIf
	EndIf

Return (lOk)
