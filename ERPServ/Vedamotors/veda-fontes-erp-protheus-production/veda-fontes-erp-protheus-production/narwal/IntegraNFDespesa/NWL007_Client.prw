#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.50.37.221:99/wsplasson/NWL_NFDINTEGRA.apw?WSDL
Gerado em        09/24/18 10:56:52
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _SDMJPSK ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNWL_NFDINTEGRA
------------------------------------------------------------------------------- */

WSCLIENT WSNWL_NFDINTEGRA

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD DEL_NF_D
	WSMETHOD PUT_NF_D

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cCHAVENF                  AS string
	WSDATA   oWSDEL_NF_DRESULT         AS NWL_NFDINTEGRA_RETWSNFD
	WSDATA   oWSDADOSNF                AS NWL_NFDINTEGRA_CABEC
	WSDATA   oWSPUT_NF_DRESULT         AS NWL_NFDINTEGRA_RETWSNFD

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSCABEC                  AS NWL_NFDINTEGRA_CABEC

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNWL_NFDINTEGRA
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20180425 NG] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNWL_NFDINTEGRA
	::oWSDEL_NF_DRESULT  := NWL_NFDINTEGRA_RETWSNFD():New()
	::oWSDADOSNF         := NWL_NFDINTEGRA_CABEC():New()
	::oWSPUT_NF_DRESULT  := NWL_NFDINTEGRA_RETWSNFD():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSCABEC           := ::oWSDADOSNF
Return

WSMETHOD RESET WSCLIENT WSNWL_NFDINTEGRA
	::cCHAVENF           := NIL 
	::oWSDEL_NF_DRESULT  := NIL 
	::oWSDADOSNF         := NIL 
	::oWSPUT_NF_DRESULT  := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSCABEC           := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNWL_NFDINTEGRA
Local oClone := WSNWL_NFDINTEGRA():New()
	oClone:_URL          := ::_URL 
	oClone:cCHAVENF      := ::cCHAVENF
	oClone:oWSDEL_NF_DRESULT :=  IIF(::oWSDEL_NF_DRESULT = NIL , NIL ,::oWSDEL_NF_DRESULT:Clone() )
	oClone:oWSDADOSNF    :=  IIF(::oWSDADOSNF = NIL , NIL ,::oWSDADOSNF:Clone() )
	oClone:oWSPUT_NF_DRESULT :=  IIF(::oWSPUT_NF_DRESULT = NIL , NIL ,::oWSPUT_NF_DRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSCABEC      := oClone:oWSDADOSNF
Return oClone

// WSDL Method DEL_NF_D of Service WSNWL_NFDINTEGRA

WSMETHOD DEL_NF_D WSSEND cCHAVENF WSRECEIVE oWSDEL_NF_DRESULT WSCLIENT WSNWL_NFDINTEGRA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DEL_NF_D xmlns="http://integracao.totvs.com.br/NWL_NFDINTEGRA">'
cSoap += WSSoapValue("CHAVENF", ::cCHAVENF, cCHAVENF , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</DEL_NF_D>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_NFDINTEGRA/DEL_NF_D",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_NFDINTEGRA",,"1.031217",; 
	"http://172.50.37.221:99/wsplasson/NWL_NFDINTEGRA.apw")

::Init()
::oWSDEL_NF_DRESULT:SoapRecv( WSAdvValue( oXmlRet,"_DEL_NF_DRESPONSE:_DEL_NF_DRESULT","RETWSNFD",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PUT_NF_D of Service WSNWL_NFDINTEGRA

WSMETHOD PUT_NF_D WSSEND oWSDADOSNF WSRECEIVE oWSPUT_NF_DRESULT WSCLIENT WSNWL_NFDINTEGRA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUT_NF_D xmlns="http://integracao.totvs.com.br/NWL_NFDINTEGRA">'
cSoap += WSSoapValue("DADOSNF", ::oWSDADOSNF, oWSDADOSNF , "CABEC", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</PUT_NF_D>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_NFDINTEGRA/PUT_NF_D",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_NFDINTEGRA",,"1.031217",; 
	"http://172.50.37.221:99/wsplasson/NWL_NFDINTEGRA.apw")

::Init()
::oWSPUT_NF_DRESULT:SoapRecv( WSAdvValue( oXmlRet,"_PUT_NF_DRESPONSE:_PUT_NF_DRESULT","RETWSNFD",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure RETWSNFD

WSSTRUCT NWL_NFDINTEGRA_RETWSNFD
	WSDATA   cCODIGO                   AS string
	WSDATA   oWSITRET                  AS NWL_NFDINTEGRA_ARRAYOFITENSRETORNO
	WSDATA   cMENSAGEM                 AS string
	WSDATA   cNUMNF                    AS string
	WSDATA   cRETORNO                  AS string
	WSDATA   cSERNF                    AS string
	WSDATA   lSUCESSO                  AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFDINTEGRA_RETWSNFD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFDINTEGRA_RETWSNFD
Return

WSMETHOD CLONE WSCLIENT NWL_NFDINTEGRA_RETWSNFD
	Local oClone := NWL_NFDINTEGRA_RETWSNFD():NEW()
	oClone:cCODIGO              := ::cCODIGO
	oClone:oWSITRET             := IIF(::oWSITRET = NIL , NIL , ::oWSITRET:Clone() )
	oClone:cMENSAGEM            := ::cMENSAGEM
	oClone:cNUMNF               := ::cNUMNF
	oClone:cRETORNO             := ::cRETORNO
	oClone:cSERNF               := ::cSERNF
	oClone:lSUCESSO             := ::lSUCESSO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_NFDINTEGRA_RETWSNFD
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCODIGO            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,"Property cCODIGO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_ITRET","ARRAYOFITENSRETORNO",NIL,"Property oWSITRET as s0:ARRAYOFITENSRETORNO on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSITRET := NWL_NFDINTEGRA_ARRAYOFITENSRETORNO():New()
		::oWSITRET:SoapRecv(oNode2)
	EndIf
	::cMENSAGEM          :=  WSAdvValue( oResponse,"_MENSAGEM","string",NIL,"Property cMENSAGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNUMNF             :=  WSAdvValue( oResponse,"_NUMNF","string",NIL,"Property cNUMNF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cRETORNO           :=  WSAdvValue( oResponse,"_RETORNO","string",NIL,"Property cRETORNO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cSERNF             :=  WSAdvValue( oResponse,"_SERNF","string",NIL,"Property cSERNF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lSUCESSO           :=  WSAdvValue( oResponse,"_SUCESSO","boolean",NIL,"Property lSUCESSO as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return

// WSDL Data Structure CABEC

WSSTRUCT NWL_NFDINTEGRA_CABEC
	WSDATA   nBASEIPIENTRADA           AS float OPTIONAL
	WSDATA   nBASEIPISAIDA             AS float OPTIONAL
	WSDATA   cCHAVEELETRONICA          AS string OPTIONAL
	WSDATA   cCONDICAOPAGAMENTO        AS string OPTIONAL
	WSDATA   cDATAEMISSAO              AS string
	WSDATA   cESPECIE                  AS string
	WSDATA   cFORMULARIO               AS string
	WSDATA   cFORNECEDOR               AS string
	WSDATA   cGIDCONTASPAGAR           AS string OPTIONAL
	WSDATA   oWSITENS                  AS NWL_NFDINTEGRA_ARRAYOFITENSNFD
	WSDATA   cNATUREZA                 AS string OPTIONAL
	WSDATA   cNUMERO                   AS string
	WSDATA   cOBSERVACAO               AS string OPTIONAL
	WSDATA   nPESOBRUTO                AS float OPTIONAL
	WSDATA   cPROCESSO                 AS string
	WSDATA   cSERIE                    AS string OPTIONAL
	WSDATA   nTAXADI                   AS float OPTIONAL
	WSDATA   cTIPO                     AS string
	WSDATA   cTIPOFRETE                AS string OPTIONAL
	WSDATA   cVENCIMENTO               AS string OPTIONAL
	WSDATA   nVLRACRESCIMOS            AS float OPTIONAL
	WSDATA   nVLRCIF                   AS float OPTIONAL
	WSDATA   nVLRDESPESA               AS float OPTIONAL
	WSDATA   nVLRFOBR                  AS float OPTIONAL
	WSDATA   nVLRFRETE                 AS float OPTIONAL
	WSDATA   nVLRII                    AS float OPTIONAL
	WSDATA   nVLRIPIENTRADA            AS float OPTIONAL
	WSDATA   nVLRIPISAIDA              AS float OPTIONAL
	WSDATA   nVLRSEGURO                AS float OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFDINTEGRA_CABEC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFDINTEGRA_CABEC
Return

WSMETHOD CLONE WSCLIENT NWL_NFDINTEGRA_CABEC
	Local oClone := NWL_NFDINTEGRA_CABEC():NEW()
	oClone:nBASEIPIENTRADA      := ::nBASEIPIENTRADA
	oClone:nBASEIPISAIDA        := ::nBASEIPISAIDA
	oClone:cCHAVEELETRONICA     := ::cCHAVEELETRONICA
	oClone:cCONDICAOPAGAMENTO   := ::cCONDICAOPAGAMENTO
	oClone:cDATAEMISSAO         := ::cDATAEMISSAO
	oClone:cESPECIE             := ::cESPECIE
	oClone:cFORMULARIO          := ::cFORMULARIO
	oClone:cFORNECEDOR          := ::cFORNECEDOR
	oClone:cGIDCONTASPAGAR      := ::cGIDCONTASPAGAR
	oClone:oWSITENS             := IIF(::oWSITENS = NIL , NIL , ::oWSITENS:Clone() )
	oClone:cNATUREZA            := ::cNATUREZA
	oClone:cNUMERO              := ::cNUMERO
	oClone:cOBSERVACAO          := ::cOBSERVACAO
	oClone:nPESOBRUTO           := ::nPESOBRUTO
	oClone:cPROCESSO            := ::cPROCESSO
	oClone:cSERIE               := ::cSERIE
	oClone:nTAXADI              := ::nTAXADI
	oClone:cTIPO                := ::cTIPO
	oClone:cTIPOFRETE           := ::cTIPOFRETE
	oClone:cVENCIMENTO          := ::cVENCIMENTO
	oClone:nVLRACRESCIMOS       := ::nVLRACRESCIMOS
	oClone:nVLRCIF              := ::nVLRCIF
	oClone:nVLRDESPESA          := ::nVLRDESPESA
	oClone:nVLRFOBR             := ::nVLRFOBR
	oClone:nVLRFRETE            := ::nVLRFRETE
	oClone:nVLRII               := ::nVLRII
	oClone:nVLRIPIENTRADA       := ::nVLRIPIENTRADA
	oClone:nVLRIPISAIDA         := ::nVLRIPISAIDA
	oClone:nVLRSEGURO           := ::nVLRSEGURO
Return oClone

WSMETHOD SOAPSEND WSCLIENT NWL_NFDINTEGRA_CABEC
	Local cSoap := ""
	cSoap += WSSoapValue("BASEIPIENTRADA", ::nBASEIPIENTRADA, ::nBASEIPIENTRADA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BASEIPISAIDA", ::nBASEIPISAIDA, ::nBASEIPISAIDA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CHAVEELETRONICA", ::cCHAVEELETRONICA, ::cCHAVEELETRONICA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CONDICAOPAGAMENTO", ::cCONDICAOPAGAMENTO, ::cCONDICAOPAGAMENTO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DATAEMISSAO", ::cDATAEMISSAO, ::cDATAEMISSAO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ESPECIE", ::cESPECIE, ::cESPECIE , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("FORMULARIO", ::cFORMULARIO, ::cFORMULARIO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, ::cFORNECEDOR , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("GIDCONTASPAGAR", ::cGIDCONTASPAGAR, ::cGIDCONTASPAGAR , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ITENS", ::oWSITENS, ::oWSITENS , "ARRAYOFITENSNFD", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NATUREZA", ::cNATUREZA, ::cNATUREZA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NUMERO", ::cNUMERO, ::cNUMERO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("OBSERVACAO", ::cOBSERVACAO, ::cOBSERVACAO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PESOBRUTO", ::nPESOBRUTO, ::nPESOBRUTO , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, ::cPROCESSO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("SERIE", ::cSERIE, ::cSERIE , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TAXADI", ::nTAXADI, ::nTAXADI , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TIPO", ::cTIPO, ::cTIPO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TIPOFRETE", ::cTIPOFRETE, ::cTIPOFRETE , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VENCIMENTO", ::cVENCIMENTO, ::cVENCIMENTO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRACRESCIMOS", ::nVLRACRESCIMOS, ::nVLRACRESCIMOS , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRCIF", ::nVLRCIF, ::nVLRCIF , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRDESPESA", ::nVLRDESPESA, ::nVLRDESPESA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRFOBR", ::nVLRFOBR, ::nVLRFOBR , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRFRETE", ::nVLRFRETE, ::nVLRFRETE , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRII", ::nVLRII, ::nVLRII , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRIPIENTRADA", ::nVLRIPIENTRADA, ::nVLRIPIENTRADA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRIPISAIDA", ::nVLRIPISAIDA, ::nVLRIPISAIDA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRSEGURO", ::nVLRSEGURO, ::nVLRSEGURO , "float", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

// WSDL Data Structure ARRAYOFITENSRETORNO

WSSTRUCT NWL_NFDINTEGRA_ARRAYOFITENSRETORNO
	WSDATA   oWSITENSRETORNO           AS NWL_NFDINTEGRA_ITENSRETORNO OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFDINTEGRA_ARRAYOFITENSRETORNO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFDINTEGRA_ARRAYOFITENSRETORNO
	::oWSITENSRETORNO      := {} // Array Of  NWL_NFDINTEGRA_ITENSRETORNO():New()
Return

WSMETHOD CLONE WSCLIENT NWL_NFDINTEGRA_ARRAYOFITENSRETORNO
	Local oClone := NWL_NFDINTEGRA_ARRAYOFITENSRETORNO():NEW()
	oClone:oWSITENSRETORNO := NIL
	If ::oWSITENSRETORNO <> NIL 
		oClone:oWSITENSRETORNO := {}
		aEval( ::oWSITENSRETORNO , { |x| aadd( oClone:oWSITENSRETORNO , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_NFDINTEGRA_ARRAYOFITENSRETORNO
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_ITENSRETORNO","ITENSRETORNO",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSITENSRETORNO , NWL_NFDINTEGRA_ITENSRETORNO():New() )
			::oWSITENSRETORNO[len(::oWSITENSRETORNO)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFITENSNFD

WSSTRUCT NWL_NFDINTEGRA_ARRAYOFITENSNFD
	WSDATA   oWSITENSNFD               AS NWL_NFDINTEGRA_ITENSNFD OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFDINTEGRA_ARRAYOFITENSNFD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFDINTEGRA_ARRAYOFITENSNFD
	::oWSITENSNFD          := {} // Array Of  NWL_NFDINTEGRA_ITENSNFD():New()
Return

WSMETHOD CLONE WSCLIENT NWL_NFDINTEGRA_ARRAYOFITENSNFD
	Local oClone := NWL_NFDINTEGRA_ARRAYOFITENSNFD():NEW()
	oClone:oWSITENSNFD := NIL
	If ::oWSITENSNFD <> NIL 
		oClone:oWSITENSNFD := {}
		aEval( ::oWSITENSNFD , { |x| aadd( oClone:oWSITENSNFD , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT NWL_NFDINTEGRA_ARRAYOFITENSNFD
	Local cSoap := ""
	aEval( ::oWSITENSNFD , {|x| cSoap := cSoap  +  WSSoapValue("ITENSNFD", x , x , "ITENSNFD", .F. , .F., 0 , NIL, .F.,.F.)  } ) 
Return cSoap

// WSDL Data Structure ITENSRETORNO

WSSTRUCT NWL_NFDINTEGRA_ITENSRETORNO
	WSDATA   cCHAVE                    AS string
	WSDATA   cORDEM                    AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFDINTEGRA_ITENSRETORNO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFDINTEGRA_ITENSRETORNO
Return

WSMETHOD CLONE WSCLIENT NWL_NFDINTEGRA_ITENSRETORNO
	Local oClone := NWL_NFDINTEGRA_ITENSRETORNO():NEW()
	oClone:cCHAVE               := ::cCHAVE
	oClone:cORDEM               := ::cORDEM
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_NFDINTEGRA_ITENSRETORNO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCHAVE             :=  WSAdvValue( oResponse,"_CHAVE","string",NIL,"Property cCHAVE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cORDEM             :=  WSAdvValue( oResponse,"_ORDEM","string",NIL,"Property cORDEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ITENSNFD

WSSTRUCT NWL_NFDINTEGRA_ITENSNFD
	WSDATA   nBASECOF                  AS float OPTIONAL
	WSDATA   nBASEICMS                 AS float OPTIONAL
	WSDATA   nBASEIPIENTRADA           AS float OPTIONAL
	WSDATA   nBASEIPISAIDA             AS float OPTIONAL
	WSDATA   nBASEPIS                  AS float OPTIONAL
	WSDATA   cCODPRODUTO               AS string
	WSDATA   cDTDESEMB                 AS string OPTIONAL
	WSDATA   cDTDI                     AS string OPTIONAL
	WSDATA   cEXPORTADOR               AS string OPTIONAL
	WSDATA   cFABRICANTE               AS string OPTIONAL
	WSDATA   cITEMNFCOMPL              AS string OPTIONAL
	WSDATA   cITEMPEDREF               AS string OPTIONAL
	WSDATA   cITORDEM                  AS string
	WSDATA   cLOCDESEMB                AS string OPTIONAL
	WSDATA   cNUMADICAO                AS string OPTIONAL
	WSDATA   cNUMDI                    AS string OPTIONAL
	WSDATA   nPERCCOF                  AS float OPTIONAL
	WSDATA   nPERCICMS                 AS float OPTIONAL
	WSDATA   nPERCIPIENTRADA           AS float OPTIONAL
	WSDATA   nPERCIPISAIDA             AS float OPTIONAL
	WSDATA   nPERCPIS                  AS float OPTIONAL
	WSDATA   nPESOLIQ                  AS float OPTIONAL
	WSDATA   nQUANTIDADE               AS float OPTIONAL
	WSDATA   cSEQADICAO                AS string OPTIONAL
	WSDATA   cTESENTRADA               AS string OPTIONAL
	WSDATA   cTESSAIDA                 AS string OPTIONAL
	WSDATA   cUFDESEMB                 AS string OPTIONAL
	WSDATA   nVLRACRES                 AS float OPTIONAL
	WSDATA   nVLRANTIDUMP              AS float OPTIONAL
	WSDATA   nVLRCIFITEM               AS float OPTIONAL
	WSDATA   nVLRCOF                   AS float OPTIONAL
	WSDATA   nVLRDESCONTO              AS float OPTIONAL
	WSDATA   nVLRFRETE                 AS float OPTIONAL
	WSDATA   nVLRICMS                  AS float OPTIONAL
	WSDATA   nVLRIPIENTRADA            AS float OPTIONAL
	WSDATA   nVLRIPISAIDA              AS float OPTIONAL
	WSDATA   nVLRPIS                   AS float OPTIONAL
	WSDATA   nVLRSEGURO                AS float OPTIONAL
	WSDATA   nVLRSISCOMEX              AS float OPTIONAL
	WSDATA   nVLRTOTAL                 AS float OPTIONAL
	WSDATA   nVLRUNITARIO              AS float OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFDINTEGRA_ITENSNFD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFDINTEGRA_ITENSNFD
Return

WSMETHOD CLONE WSCLIENT NWL_NFDINTEGRA_ITENSNFD
	Local oClone := NWL_NFDINTEGRA_ITENSNFD():NEW()
	oClone:nBASECOF             := ::nBASECOF
	oClone:nBASEICMS            := ::nBASEICMS
	oClone:nBASEIPIENTRADA      := ::nBASEIPIENTRADA
	oClone:nBASEIPISAIDA        := ::nBASEIPISAIDA
	oClone:nBASEPIS             := ::nBASEPIS
	oClone:cCODPRODUTO          := ::cCODPRODUTO
	oClone:cDTDESEMB            := ::cDTDESEMB
	oClone:cDTDI                := ::cDTDI
	oClone:cEXPORTADOR          := ::cEXPORTADOR
	oClone:cFABRICANTE          := ::cFABRICANTE
	oClone:cITEMNFCOMPL         := ::cITEMNFCOMPL
	oClone:cITEMPEDREF          := ::cITEMPEDREF
	oClone:cITORDEM             := ::cITORDEM
	oClone:cLOCDESEMB           := ::cLOCDESEMB
	oClone:cNUMADICAO           := ::cNUMADICAO
	oClone:cNUMDI               := ::cNUMDI
	oClone:nPERCCOF             := ::nPERCCOF
	oClone:nPERCICMS            := ::nPERCICMS
	oClone:nPERCIPIENTRADA      := ::nPERCIPIENTRADA
	oClone:nPERCIPISAIDA        := ::nPERCIPISAIDA
	oClone:nPERCPIS             := ::nPERCPIS
	oClone:nPESOLIQ             := ::nPESOLIQ
	oClone:nQUANTIDADE          := ::nQUANTIDADE
	oClone:cSEQADICAO           := ::cSEQADICAO
	oClone:cTESENTRADA          := ::cTESENTRADA
	oClone:cTESSAIDA            := ::cTESSAIDA
	oClone:cUFDESEMB            := ::cUFDESEMB
	oClone:nVLRACRES            := ::nVLRACRES
	oClone:nVLRANTIDUMP         := ::nVLRANTIDUMP
	oClone:nVLRCIFITEM          := ::nVLRCIFITEM
	oClone:nVLRCOF              := ::nVLRCOF
	oClone:nVLRDESCONTO         := ::nVLRDESCONTO
	oClone:nVLRFRETE            := ::nVLRFRETE
	oClone:nVLRICMS             := ::nVLRICMS
	oClone:nVLRIPIENTRADA       := ::nVLRIPIENTRADA
	oClone:nVLRIPISAIDA         := ::nVLRIPISAIDA
	oClone:nVLRPIS              := ::nVLRPIS
	oClone:nVLRSEGURO           := ::nVLRSEGURO
	oClone:nVLRSISCOMEX         := ::nVLRSISCOMEX
	oClone:nVLRTOTAL            := ::nVLRTOTAL
	oClone:nVLRUNITARIO         := ::nVLRUNITARIO
Return oClone

WSMETHOD SOAPSEND WSCLIENT NWL_NFDINTEGRA_ITENSNFD
	Local cSoap := ""
	cSoap += WSSoapValue("BASECOF", ::nBASECOF, ::nBASECOF , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BASEICMS", ::nBASEICMS, ::nBASEICMS , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BASEIPIENTRADA", ::nBASEIPIENTRADA, ::nBASEIPIENTRADA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BASEIPISAIDA", ::nBASEIPISAIDA, ::nBASEIPISAIDA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BASEPIS", ::nBASEPIS, ::nBASEPIS , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CODPRODUTO", ::cCODPRODUTO, ::cCODPRODUTO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DTDESEMB", ::cDTDESEMB, ::cDTDESEMB , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DTDI", ::cDTDI, ::cDTDI , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("EXPORTADOR", ::cEXPORTADOR, ::cEXPORTADOR , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("FABRICANTE", ::cFABRICANTE, ::cFABRICANTE , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ITEMNFCOMPL", ::cITEMNFCOMPL, ::cITEMNFCOMPL , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ITEMPEDREF", ::cITEMPEDREF, ::cITEMPEDREF , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ITORDEM", ::cITORDEM, ::cITORDEM , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("LOCDESEMB", ::cLOCDESEMB, ::cLOCDESEMB , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NUMADICAO", ::cNUMADICAO, ::cNUMADICAO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NUMDI", ::cNUMDI, ::cNUMDI , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PERCCOF", ::nPERCCOF, ::nPERCCOF , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PERCICMS", ::nPERCICMS, ::nPERCICMS , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PERCIPIENTRADA", ::nPERCIPIENTRADA, ::nPERCIPIENTRADA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PERCIPISAIDA", ::nPERCIPISAIDA, ::nPERCIPISAIDA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PERCPIS", ::nPERCPIS, ::nPERCPIS , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PESOLIQ", ::nPESOLIQ, ::nPESOLIQ , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("QUANTIDADE", ::nQUANTIDADE, ::nQUANTIDADE , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("SEQADICAO", ::cSEQADICAO, ::cSEQADICAO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TESENTRADA", ::cTESENTRADA, ::cTESENTRADA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TESSAIDA", ::cTESSAIDA, ::cTESSAIDA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("UFDESEMB", ::cUFDESEMB, ::cUFDESEMB , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRACRES", ::nVLRACRES, ::nVLRACRES , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRANTIDUMP", ::nVLRANTIDUMP, ::nVLRANTIDUMP , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRCIFITEM", ::nVLRCIFITEM, ::nVLRCIFITEM , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRCOF", ::nVLRCOF, ::nVLRCOF , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRDESCONTO", ::nVLRDESCONTO, ::nVLRDESCONTO , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRFRETE", ::nVLRFRETE, ::nVLRFRETE , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRICMS", ::nVLRICMS, ::nVLRICMS , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRIPIENTRADA", ::nVLRIPIENTRADA, ::nVLRIPIENTRADA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRIPISAIDA", ::nVLRIPISAIDA, ::nVLRIPISAIDA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRPIS", ::nVLRPIS, ::nVLRPIS , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRSEGURO", ::nVLRSEGURO, ::nVLRSEGURO , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRSISCOMEX", ::nVLRSISCOMEX, ::nVLRSISCOMEX , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRTOTAL", ::nVLRTOTAL, ::nVLRTOTAL , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRUNITARIO", ::nVLRUNITARIO, ::nVLRUNITARIO , "float", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap


