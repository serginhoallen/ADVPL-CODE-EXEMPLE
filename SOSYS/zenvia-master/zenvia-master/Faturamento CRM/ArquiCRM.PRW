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
// Data......: 16/12/2020                                                               ##
// Objetivo..: Envia notificação de faturas emitidas pelo CRM							##
//                                                                                      ##
// #######################################################################################

Class ArquivosCRM 

	Data cContrato   AS STRING // E1_ZENCTRO
	Data cValor      AS STRING // E1_VALOR
	Data cValsva     AS STRING // E1_VALOR
	Data cValrps     AS STRING // E1_VALOR
	Data cEmissao    AS STRING // E1_EMISSAO
	Data cVencto     AS STRING // E1_VENCTO
	Data cNFSeNumber AS STRING // E1_NFELETR
	Data cCRM        AS STRING // C5_ZENINTE
	Data cPref       AS STRING // E1_PREFIXO
	Data cNum        AS STRING // E1_NUM
	Data cParcela    AS STRING // E1_PARCELA
	Data cJson	     AS STRING // Json a ser gerado
	Data cBol_NFSe   AS STRING // E1_LINKBOL
	Data cBol_FAT    AS STRING // E1_LINKFAT
	Data cNFSe       AS STRING // E1_LINKNOT
	Data cXML        AS STRING // E1_LINKXML
	Data cFrmPag     AS STRING // ZX_FORMPAG
	Data cSvaNumber  AS STRING // E1_NUM
	
    Method new() CONSTRUCTOR
	Method montarJson()

EndClass 

Method new(cContrato,nValor,nValsva,nValrps,cEmissao,cVencto,cNFSeNumber,cBol_NFSe,cBol_FAT,cNFSe,cXML,cPref,cNum,cParcela,cFrmPag,cSvaNumber,nCRM) class ArquivosCRM

	::cJson       := ''
	::cEmissao    := SubStr(cEmissao,0,4) + '-' + SubStr(cEmissao,5,2) + '-' + SubStr(cEmissao,7,2)  + " " + ZENMS()
	::cVencto     := SubStr(DTOS(cVencto),0,4) + '-' + SubStr(DTOS(cVencto),5,2) + '-' + SubStr(DTOS(cVencto),7,2)
	::cContrato   := AllTrim(cContrato) 
	::cValor      := AllTrim(Str(nValor,,2)) 
	::cValsva     := AllTrim(Str(nValsva,,2)) 
	::cValrps     := AllTrim(Str(nValrps,,2)) 
	::cPref       := AllTrim(cPref)
	::cNum        := AllTrim(cNum)
	::cParcela    := AllTrim(cParcela)
	::cnfseNumber := AllTrim(cnfseNumber)
	::cCRM        := AllTrim(Str(nCRM))
	::cBol_NFSe   := AllTrim(cBol_NFSe)
	::cBol_FAT    := AllTrim(cBol_FAT)
	::cNFSe       := AllTrim(cNFSe)
	::cXML        := AllTrim(cXML)
	::cFrmPag     := AllTrim(cFrmPag)
	::cSvaNumber  := AllTrim(cSvaNumber)

Return Self 

Method montarJson() class ArquivosCRM
	
	Local lOK     := .F. 
	Local lValid  := .F.

	Private aHeadOut := {}
	Private cUniJson := ''
	Private oRest := FWRest():New("https://protheus-connector.zenvia.com") 

	::cJson := '{'
	::cJson += '"contractNumber":"' + ::cContrato + '",'
	::cJson += '"documents":['

	If !Empty(::cBol_NFSe)
		::cJson += '{"type":"BOLETO_NFSE",'
		::cJson += '"url":"' + ::cBol_NFSe  + '"}'
		lValid := .T.
	EndIf 
	
	If !Empty(::cBol_FAT)
		If lValid == .T.
			::cJson += ','
		EndIf 
		::cJson += '{"type":"BOLETO_FAT",'
		::cJson += '"url":"' + ::cBol_FAT  + '"}'
		lValid := .T.
	EndIf 

	If !Empty(::cNFSe)
		If lValid == .T.
			::cJson += ','
		EndIf 
		::cJson += '{"type":"NFSE",'
		::cJson += '"url":"' + ::cNFSe  + '"}'"
		lValid := .T.
	EndIf 

	If !Empty(::cXML)
		If lValid == .T.
			::cJson += ','
		EndIf 
		::cJson += '{"type":"NFSE_XML",'
		::cJson += '"url":"' + ::cXML  + '"}'
	EndIf 

	::cJson += '],'
	::cJson += '"dueDate":"'     + ::cVencto + '",'
	::cJson += '"issuedAt":"'    + ::cEmissao + '",'
	
	If !Empty(::cnfseNumber)
		::cJson += '"nfseNumber":"'  + ::cnfseNumber + '",'
	EndIf 

	If !Empty(::cSvaNumber)
		::cJson += '"svaNumber":"'  + ::cSvaNumber + '",'
	EndIf 

	::cJson += '"svaTotalCharged":"'  + ::cValsva + '",'
	::cJson += '"nfseTotalCharged":"'  + ::cValrps + '",'
	::cJson += '"paymentMethodType":"' + ::cFrmPag + '",'
	::cJson += '"totalCharged":' + ::cValor + '}'

	oRest:SetPath("/api/v1/invoices-crm/"+::cCRM+"/actions/communicate-invoice-issuance")
	oRest:SetPostParams(::cJson)
	aadd(aHeadOut,"Content-Type: application/json")
	aadd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')

	If oRest:Post(aHeadOut) // Disparando Json
		ConOut('Json Enviado: ' + ::cJson)
		lOk := .T.
		
		// Grava o processamento em uma tabela de LOG
		U_ZENA010(::cCRM,;										// Campos Chave
	  		"ARQUICRM",;										// Rotina executada
			Date(),;											// Data da execucao
			Time(),;											// Hora da execucao
			"POST de invoice CRM enviada com sucesso.",;		// Mensagem resumida
			"Json enviado com sucesso",;						// Mensagem detalhada
			"POST",;											// Tipo de operacao
			"1",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
			::cJson)	 										// Estrutura Json enviada na requisicao

			DbSelectArea("SZX") // Salva os links na SZX
			DbSetOrder(2) // Filial + Prefixo + Num + Parcela
			If dbseek(xFilial("SE1") + ::cPref + ::cNum + ::cParcela )
				while (! SZX->(eof())) .and. SZX->ZX_NUM == ::cNum .AND. SZX->ZX_PREFIXO == ::cPref .AND. SZX->ZX_PARCELA == ::cParcela
					RecLock("SZX",.F.)
						SZX->ZX_ENVIADO := "1"
						SZX->ZX_LINKBOL := ::cBol_NFSe
						SZX->ZX_LINKNOT := ::cNFSe
						SZX->ZX_LINKXML := ::cXML
                	    SZX->ZX_LINKFAT := ::cBol_FAT
					MsUnLock()
					SZX->(dbskip())	
				EndDo
				SZX->(dbCloseArea())
			EndIf 

			dbSelectArea("SE1") // Salva os links na SE1
			dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO 
			If dbSeek( xFilial("SE1") + ::cPref + ::cNum + ::cParcela + 'NF ')
				while (! SE1->(eof())) .and. SE1->E1_NUM == ::cNum .AND. SE1->E1_PREFIXO == ::cPref .AND. SE1->E1_PARCELA == ::cParcela
			    	RecLock("SE1",.F.)
						SE1->E1_LINKBOL	:= ::cBol_NFSe
						SE1->E1_LINKXML	:= ::cXML
						SE1->E1_LINKNOT	:= ::cNFSe
                		SE1->E1_LINKFAT := ::cBol_FAT
			    	MsUnLock()
					SE1->(dbskip())	
				EndDo 
			EndIf
			SE1->( dbCloseArea() )
	Else 
		ConOut('Json Enviado: ' + ::cJson)
		conout(oRest:GetLastError()) 
		
		// Grava o processamento em uma tabela de LOG
		U_ZENA010(::cCRM,;										// Campos Chave
	  		"ARQUICRM",;										// Rotina executada
			Date(),;											// Data da execucao
			Time(),;											// Hora da execucao
			"Erro no POST de invoice CRM .",;					// Mensagem resumida
			oRest:GetLastError(),; 								// Mensagem detalhada
			"POST",;											// Tipo de operacao
			"2",;												// Tipo de ocorrencia (1 = OK, 2 = Erro)
			::cJson)	 										// Estrutura Json enviada na requisicao
		lOk := .F.

		DbSelectArea("SZX")
		DbSetOrder(2) // Filial + Prefixo + Num + Parcela
		If dbseek(xFilial("SE1") + ::cPref + ::cNum + ::cParcela )
			while (! SZX->(eof())) .and. SZX->ZX_NUM == ::cNum .AND. SZX->ZX_PREFIXO == ::cPref .AND. SZX->ZX_PARCELA == ::cParcela
		    	RecLock("SZX",.F.)
				   SZX->ZX_ENVIADO := "3"
		    	MsUnLock()
				SZX->(dbskip())
			EndDo
		    SZX->(dbCloseArea())
		EndIf
	EndIf

Return (lOk)

Static Function ZENMS() // Gera string de hora

Local nHH, nMM , nSS, nMS := seconds() 

nHH := int(nMS/3600) 
nMS -= (nHH*3600) 
nMM := int(nMS/60) 
nMS -= (nMM*60) 
nSS := int(nMS) 
nMS := (nMs - nSS)*1000 

Return strzero(nHH,2)+":"+strzero(nMM,2)+":"+strzero(nSS,2)
