#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.50.37.221:8383/ws/NWL_NFINTEGRA.apw?WSDL
Gerado em        05/21/18 16:49:40
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _TLWSRMB ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNWL_NFINTEGRA
------------------------------------------------------------------------------- */

WSCLIENT WSNWL_NFINTEGRA

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD DEL_NF
	WSMETHOD PUT_NF

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cCHAVENF                  AS string
	WSDATA   oWSDEL_NFRESULT           AS NWL_NFINTEGRA_RETWSNF
	WSDATA   oWSDADOSNF                AS NWL_NFINTEGRA_CABECNF
	WSDATA   oWSPUT_NFRESULT           AS NWL_NFINTEGRA_RETWSNF

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSCABECNF                AS NWL_NFINTEGRA_CABECNF

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNWL_NFINTEGRA
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20171002 NG] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNWL_NFINTEGRA
	::oWSDEL_NFRESULT    := NWL_NFINTEGRA_RETWSNF():New()
	::oWSDADOSNF         := NWL_NFINTEGRA_CABECNF():New()
	::oWSPUT_NFRESULT    := NWL_NFINTEGRA_RETWSNF():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSCABECNF         := ::oWSDADOSNF
Return

WSMETHOD RESET WSCLIENT WSNWL_NFINTEGRA
	::cCHAVENF           := NIL 
	::oWSDEL_NFRESULT    := NIL 
	::oWSDADOSNF         := NIL 
	::oWSPUT_NFRESULT    := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSCABECNF         := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNWL_NFINTEGRA
Local oClone := WSNWL_NFINTEGRA():New()
	oClone:_URL          := ::_URL 
	oClone:cCHAVENF      := ::cCHAVENF
	oClone:oWSDEL_NFRESULT :=  IIF(::oWSDEL_NFRESULT = NIL , NIL ,::oWSDEL_NFRESULT:Clone() )
	oClone:oWSDADOSNF    :=  IIF(::oWSDADOSNF = NIL , NIL ,::oWSDADOSNF:Clone() )
	oClone:oWSPUT_NFRESULT :=  IIF(::oWSPUT_NFRESULT = NIL , NIL ,::oWSPUT_NFRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSCABECNF    := oClone:oWSDADOSNF
Return oClone

// WSDL Method DEL_NF of Service WSNWL_NFINTEGRA

WSMETHOD DEL_NF WSSEND cCHAVENF WSRECEIVE oWSDEL_NFRESULT WSCLIENT WSNWL_NFINTEGRA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DEL_NF xmlns="http://integracao.totvs.com.br/NWL_NFINTEGRA">'
cSoap += WSSoapValue("CHAVENF", ::cCHAVENF, cCHAVENF , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</DEL_NF>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_NFINTEGRA/DEL_NF",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_NFINTEGRA",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_NFINTEGRA.apw")

::Init()
::oWSDEL_NFRESULT:SoapRecv( WSAdvValue( oXmlRet,"_DEL_NFRESPONSE:_DEL_NFRESULT","RETWSNF",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PUT_NF of Service WSNWL_NFINTEGRA

WSMETHOD PUT_NF WSSEND oWSDADOSNF WSRECEIVE oWSPUT_NFRESULT WSCLIENT WSNWL_NFINTEGRA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUT_NF xmlns="http://integracao.totvs.com.br/NWL_NFINTEGRA">'
cSoap += WSSoapValue("DADOSNF", ::oWSDADOSNF, oWSDADOSNF , "CABECNF", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</PUT_NF>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_NFINTEGRA/PUT_NF",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_NFINTEGRA",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_NFINTEGRA.apw")

::Init()
::oWSPUT_NFRESULT:SoapRecv( WSAdvValue( oXmlRet,"_PUT_NFRESPONSE:_PUT_NFRESULT","RETWSNF",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure RETWSNF

WSSTRUCT NWL_NFINTEGRA_RETWSNF
	WSDATA   cCODIGO                   AS string
	WSDATA   oWSITRET                  AS NWL_NFINTEGRA_ARRAYOFITENSRET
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

WSMETHOD NEW WSCLIENT NWL_NFINTEGRA_RETWSNF
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFINTEGRA_RETWSNF
Return

WSMETHOD CLONE WSCLIENT NWL_NFINTEGRA_RETWSNF
	Local oClone := NWL_NFINTEGRA_RETWSNF():NEW()
	oClone:cCODIGO              := ::cCODIGO
	oClone:oWSITRET             := IIF(::oWSITRET = NIL , NIL , ::oWSITRET:Clone() )
	oClone:cMENSAGEM            := ::cMENSAGEM
	oClone:cNUMNF               := ::cNUMNF
	oClone:cRETORNO             := ::cRETORNO
	oClone:cSERNF               := ::cSERNF
	oClone:lSUCESSO             := ::lSUCESSO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_NFINTEGRA_RETWSNF
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCODIGO            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,"Property cCODIGO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_ITRET","ARRAYOFITENSRET",NIL,"Property oWSITRET as s0:ARRAYOFITENSRET on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSITRET := NWL_NFINTEGRA_ARRAYOFITENSRET():New()
		::oWSITRET:SoapRecv(oNode2)
	EndIf
	::cMENSAGEM          :=  WSAdvValue( oResponse,"_MENSAGEM","string",NIL,"Property cMENSAGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNUMNF             :=  WSAdvValue( oResponse,"_NUMNF","string",NIL,"Property cNUMNF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cRETORNO           :=  WSAdvValue( oResponse,"_RETORNO","string",NIL,"Property cRETORNO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cSERNF             :=  WSAdvValue( oResponse,"_SERNF","string",NIL,"Property cSERNF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lSUCESSO           :=  WSAdvValue( oResponse,"_SUCESSO","boolean",NIL,"Property lSUCESSO as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return

// WSDL Data Structure CABECNF

WSSTRUCT NWL_NFINTEGRA_CABECNF
	WSDATA   nBASEIPIENTRADA           AS float OPTIONAL
	WSDATA   nBASEIPISAIDA             AS float OPTIONAL
	WSDATA   cCHAVE                    AS string OPTIONAL
	WSDATA   cCOURIER                  AS string OPTIONAL
	WSDATA   cDATAEMISSAO              AS string
	WSDATA   cESPECIEEMBALAGEM1        AS string OPTIONAL
	WSDATA   cESPECIEEMBALAGEM2        AS string OPTIONAL
	WSDATA   cESPECIEEMBALAGEM3        AS string OPTIONAL
	WSDATA   cESPECIEEMBALAGEM4        AS string OPTIONAL
	WSDATA   cFORMULARIO               AS string
	WSDATA   cFORNECEDOR               AS string
	WSDATA   cFORNECEDORDESPACHO       AS string OPTIONAL
	WSDATA   cGUID                     AS string OPTIONAL
	WSDATA   oWSINVOICES               AS NWL_NFINTEGRA_ARRAYOFITENSINVOICE OPTIONAL
	WSDATA   oWSITENS                  AS NWL_NFINTEGRA_ARRAYOFITENSNF
	WSDATA   cMENSAGEMNOTA             AS string OPTIONAL
	WSDATA   nMODALIDADEFRETE          AS integer OPTIONAL
	WSDATA   cNUMERO                   AS string
	WSDATA   cNUMERORNTC               AS string OPTIONAL
	WSDATA   nPESOBRUTO                AS float
	WSDATA   cPLACAVEICULO1            AS string OPTIONAL
	WSDATA   cPLACAVEICULO2            AS string OPTIONAL
	WSDATA   cPLACAVEICULO3            AS string OPTIONAL
	WSDATA   cPROCESSO                 AS string
	WSDATA   cREFERENCIADESPACHANTE    AS string OPTIONAL
	WSDATA   cSERIE                    AS string
	WSDATA   nTAXADI                   AS float OPTIONAL
	WSDATA   cTIPO                     AS string
	WSDATA   cTIPOFRETE                AS string OPTIONAL
	WSDATA   cTIPOSEGURO               AS string OPTIONAL
	WSDATA   cTRANSPORTADORA           AS string OPTIONAL
	WSDATA   nVLRACRESCIMOS            AS float OPTIONAL
	WSDATA   nVLRCIF                   AS float OPTIONAL
	WSDATA   nVLRDESPESA               AS float
	WSDATA   nVLRFOBR                  AS float
	WSDATA   nVLRFRETE                 AS float OPTIONAL
	WSDATA   nVLRII                    AS float
	WSDATA   nVLRIPIENTRADA            AS float OPTIONAL
	WSDATA   nVLRIPISAIDA              AS float OPTIONAL
	WSDATA   nVLRSEGURO                AS float OPTIONAL
	WSDATA   nVOLUMEEMBALAGEM1         AS integer OPTIONAL
	WSDATA   nVOLUMEEMBALAGEM2         AS integer OPTIONAL
	WSDATA   nVOLUMEEMBALAGEM3         AS integer OPTIONAL
	WSDATA   nVOLUMEEMBALAGEM4         AS integer OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFINTEGRA_CABECNF
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFINTEGRA_CABECNF
Return

WSMETHOD CLONE WSCLIENT NWL_NFINTEGRA_CABECNF
	Local oClone := NWL_NFINTEGRA_CABECNF():NEW()
	oClone:nBASEIPIENTRADA      := ::nBASEIPIENTRADA
	oClone:nBASEIPISAIDA        := ::nBASEIPISAIDA
	oClone:cCHAVE               := ::cCHAVE
	oClone:cCOURIER             := ::cCOURIER
	oClone:cDATAEMISSAO         := ::cDATAEMISSAO
	oClone:cESPECIEEMBALAGEM1   := ::cESPECIEEMBALAGEM1
	oClone:cESPECIEEMBALAGEM2   := ::cESPECIEEMBALAGEM2
	oClone:cESPECIEEMBALAGEM3   := ::cESPECIEEMBALAGEM3
	oClone:cESPECIEEMBALAGEM4   := ::cESPECIEEMBALAGEM4
	oClone:cFORMULARIO          := ::cFORMULARIO
	oClone:cFORNECEDOR          := ::cFORNECEDOR
	oClone:cFORNECEDORDESPACHO  := ::cFORNECEDORDESPACHO
	oClone:cGUID                := ::cGUID
	oClone:oWSINVOICES          := IIF(::oWSINVOICES = NIL , NIL , ::oWSINVOICES:Clone() )
	oClone:oWSITENS             := IIF(::oWSITENS = NIL , NIL , ::oWSITENS:Clone() )
	oClone:cMENSAGEMNOTA        := ::cMENSAGEMNOTA
	oClone:nMODALIDADEFRETE     := ::nMODALIDADEFRETE
	oClone:cNUMERO              := ::cNUMERO
	oClone:cNUMERORNTC          := ::cNUMERORNTC
	oClone:nPESOBRUTO           := ::nPESOBRUTO
	oClone:cPLACAVEICULO1       := ::cPLACAVEICULO1
	oClone:cPLACAVEICULO2       := ::cPLACAVEICULO2
	oClone:cPLACAVEICULO3       := ::cPLACAVEICULO3
	oClone:cPROCESSO            := ::cPROCESSO
	oClone:cREFERENCIADESPACHANTE := ::cREFERENCIADESPACHANTE
	oClone:cSERIE               := ::cSERIE
	oClone:nTAXADI              := ::nTAXADI
	oClone:cTIPO                := ::cTIPO
	oClone:cTIPOFRETE           := ::cTIPOFRETE
	oClone:cTIPOSEGURO          := ::cTIPOSEGURO
	oClone:cTRANSPORTADORA      := ::cTRANSPORTADORA
	oClone:nVLRACRESCIMOS       := ::nVLRACRESCIMOS
	oClone:nVLRCIF              := ::nVLRCIF
	oClone:nVLRDESPESA          := ::nVLRDESPESA
	oClone:nVLRFOBR             := ::nVLRFOBR
	oClone:nVLRFRETE            := ::nVLRFRETE
	oClone:nVLRII               := ::nVLRII
	oClone:nVLRIPIENTRADA       := ::nVLRIPIENTRADA
	oClone:nVLRIPISAIDA         := ::nVLRIPISAIDA
	oClone:nVLRSEGURO           := ::nVLRSEGURO
	oClone:nVOLUMEEMBALAGEM1    := ::nVOLUMEEMBALAGEM1
	oClone:nVOLUMEEMBALAGEM2    := ::nVOLUMEEMBALAGEM2
	oClone:nVOLUMEEMBALAGEM3    := ::nVOLUMEEMBALAGEM3
	oClone:nVOLUMEEMBALAGEM4    := ::nVOLUMEEMBALAGEM4
Return oClone

WSMETHOD SOAPSEND WSCLIENT NWL_NFINTEGRA_CABECNF
	Local cSoap := ""
	cSoap += WSSoapValue("BASEIPIENTRADA", ::nBASEIPIENTRADA, ::nBASEIPIENTRADA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BASEIPISAIDA", ::nBASEIPISAIDA, ::nBASEIPISAIDA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CHAVE", ::cCHAVE, ::cCHAVE , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("COURIER", ::cCOURIER, ::cCOURIER , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DATAEMISSAO", ::cDATAEMISSAO, ::cDATAEMISSAO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ESPECIEEMBALAGEM1", ::cESPECIEEMBALAGEM1, ::cESPECIEEMBALAGEM1 , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ESPECIEEMBALAGEM2", ::cESPECIEEMBALAGEM2, ::cESPECIEEMBALAGEM2 , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ESPECIEEMBALAGEM3", ::cESPECIEEMBALAGEM3, ::cESPECIEEMBALAGEM3 , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ESPECIEEMBALAGEM4", ::cESPECIEEMBALAGEM4, ::cESPECIEEMBALAGEM4 , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("FORMULARIO", ::cFORMULARIO, ::cFORMULARIO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, ::cFORNECEDOR , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("FORNECEDORDESPACHO", ::cFORNECEDORDESPACHO, ::cFORNECEDORDESPACHO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("GUID", ::cGUID, ::cGUID , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("INVOICES", ::oWSINVOICES, ::oWSINVOICES , "ARRAYOFITENSINVOICE", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ITENS", ::oWSITENS, ::oWSITENS , "ARRAYOFITENSNF", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("MENSAGEMNOTA", ::cMENSAGEMNOTA, ::cMENSAGEMNOTA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("MODALIDADEFRETE", ::nMODALIDADEFRETE, ::nMODALIDADEFRETE , "integer", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NUMERO", ::cNUMERO, ::cNUMERO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NUMERORNTC", ::cNUMERORNTC, ::cNUMERORNTC , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PESOBRUTO", ::nPESOBRUTO, ::nPESOBRUTO , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PLACAVEICULO1", ::cPLACAVEICULO1, ::cPLACAVEICULO1 , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PLACAVEICULO2", ::cPLACAVEICULO2, ::cPLACAVEICULO2 , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PLACAVEICULO3", ::cPLACAVEICULO3, ::cPLACAVEICULO3 , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, ::cPROCESSO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("REFERENCIADESPACHANTE", ::cREFERENCIADESPACHANTE, ::cREFERENCIADESPACHANTE , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("SERIE", ::cSERIE, ::cSERIE , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TAXADI", ::nTAXADI, ::nTAXADI , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TIPO", ::cTIPO, ::cTIPO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TIPOFRETE", ::cTIPOFRETE, ::cTIPOFRETE , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TIPOSEGURO", ::cTIPOSEGURO, ::cTIPOSEGURO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TRANSPORTADORA", ::cTRANSPORTADORA, ::cTRANSPORTADORA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRACRESCIMOS", ::nVLRACRESCIMOS, ::nVLRACRESCIMOS , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRCIF", ::nVLRCIF, ::nVLRCIF , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRDESPESA", ::nVLRDESPESA, ::nVLRDESPESA , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRFOBR", ::nVLRFOBR, ::nVLRFOBR , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRFRETE", ::nVLRFRETE, ::nVLRFRETE , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRII", ::nVLRII, ::nVLRII , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRIPIENTRADA", ::nVLRIPIENTRADA, ::nVLRIPIENTRADA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRIPISAIDA", ::nVLRIPISAIDA, ::nVLRIPISAIDA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRSEGURO", ::nVLRSEGURO, ::nVLRSEGURO , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VOLUMEEMBALAGEM1", ::nVOLUMEEMBALAGEM1, ::nVOLUMEEMBALAGEM1 , "integer", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VOLUMEEMBALAGEM2", ::nVOLUMEEMBALAGEM2, ::nVOLUMEEMBALAGEM2 , "integer", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VOLUMEEMBALAGEM3", ::nVOLUMEEMBALAGEM3, ::nVOLUMEEMBALAGEM3 , "integer", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VOLUMEEMBALAGEM4", ::nVOLUMEEMBALAGEM4, ::nVOLUMEEMBALAGEM4 , "integer", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

// WSDL Data Structure ARRAYOFITENSRET

WSSTRUCT NWL_NFINTEGRA_ARRAYOFITENSRET
	WSDATA   oWSITENSRET               AS NWL_NFINTEGRA_ITENSRET OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSRET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSRET
	::oWSITENSRET          := {} // Array Of  NWL_NFINTEGRA_ITENSRET():New()
Return

WSMETHOD CLONE WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSRET
	Local oClone := NWL_NFINTEGRA_ARRAYOFITENSRET():NEW()
	oClone:oWSITENSRET := NIL
	If ::oWSITENSRET <> NIL 
		oClone:oWSITENSRET := {}
		aEval( ::oWSITENSRET , { |x| aadd( oClone:oWSITENSRET , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSRET
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_ITENSRET","ITENSRET",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSITENSRET , NWL_NFINTEGRA_ITENSRET():New() )
			::oWSITENSRET[len(::oWSITENSRET)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFITENSINVOICE

WSSTRUCT NWL_NFINTEGRA_ARRAYOFITENSINVOICE
	WSDATA   oWSITENSINVOICE           AS NWL_NFINTEGRA_ITENSINVOICE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSINVOICE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSINVOICE
	::oWSITENSINVOICE      := {} // Array Of  NWL_NFINTEGRA_ITENSINVOICE():New()
Return

WSMETHOD CLONE WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSINVOICE
	Local oClone := NWL_NFINTEGRA_ARRAYOFITENSINVOICE():NEW()
	oClone:oWSITENSINVOICE := NIL
	If ::oWSITENSINVOICE <> NIL 
		oClone:oWSITENSINVOICE := {}
		aEval( ::oWSITENSINVOICE , { |x| aadd( oClone:oWSITENSINVOICE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSINVOICE
	Local cSoap := ""
	aEval( ::oWSITENSINVOICE , {|x| cSoap := cSoap  +  WSSoapValue("ITENSINVOICE", x , x , "ITENSINVOICE", .F. , .F., 0 , NIL, .F.,.F.)  } ) 
Return cSoap

// WSDL Data Structure ARRAYOFITENSNF

WSSTRUCT NWL_NFINTEGRA_ARRAYOFITENSNF
	WSDATA   oWSITENSNF                AS NWL_NFINTEGRA_ITENSNF OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSNF
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSNF
	::oWSITENSNF           := {} // Array Of  NWL_NFINTEGRA_ITENSNF():New()
Return

WSMETHOD CLONE WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSNF
	Local oClone := NWL_NFINTEGRA_ARRAYOFITENSNF():NEW()
	oClone:oWSITENSNF := NIL
	If ::oWSITENSNF <> NIL 
		oClone:oWSITENSNF := {}
		aEval( ::oWSITENSNF , { |x| aadd( oClone:oWSITENSNF , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT NWL_NFINTEGRA_ARRAYOFITENSNF
	Local cSoap := ""
	aEval( ::oWSITENSNF , {|x| cSoap := cSoap  +  WSSoapValue("ITENSNF", x , x , "ITENSNF", .F. , .F., 0 , NIL, .F.,.F.)  } ) 
Return cSoap

// WSDL Data Structure ITENSRET

WSSTRUCT NWL_NFINTEGRA_ITENSRET
	WSDATA   cCHAVE                    AS string
	WSDATA   cORDEM                    AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFINTEGRA_ITENSRET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFINTEGRA_ITENSRET
Return

WSMETHOD CLONE WSCLIENT NWL_NFINTEGRA_ITENSRET
	Local oClone := NWL_NFINTEGRA_ITENSRET():NEW()
	oClone:cCHAVE               := ::cCHAVE
	oClone:cORDEM               := ::cORDEM
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_NFINTEGRA_ITENSRET
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCHAVE             :=  WSAdvValue( oResponse,"_CHAVE","string",NIL,"Property cCHAVE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cORDEM             :=  WSAdvValue( oResponse,"_ORDEM","string",NIL,"Property cORDEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ITENSINVOICE

WSSTRUCT NWL_NFINTEGRA_ITENSINVOICE
	WSDATA   cAGENCIA                  AS string OPTIONAL
	WSDATA   cBANCO                    AS string OPTIONAL
	WSDATA   cCONTA                    AS string OPTIONAL
	WSDATA   cDATAEMISSAO              AS string OPTIONAL
	WSDATA   cDATAVENCIMENTO           AS string OPTIONAL
	WSDATA   cFORNECEDOR               AS string
	WSDATA   cMOEDA                    AS string OPTIONAL
	WSDATA   cNUMINVOICE               AS string
	WSDATA   cPARCELA                  AS string
	WSDATA   nVALOR                    AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFINTEGRA_ITENSINVOICE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFINTEGRA_ITENSINVOICE
Return

WSMETHOD CLONE WSCLIENT NWL_NFINTEGRA_ITENSINVOICE
	Local oClone := NWL_NFINTEGRA_ITENSINVOICE():NEW()
	oClone:cAGENCIA             := ::cAGENCIA
	oClone:cBANCO               := ::cBANCO
	oClone:cCONTA               := ::cCONTA
	oClone:cDATAEMISSAO         := ::cDATAEMISSAO
	oClone:cDATAVENCIMENTO      := ::cDATAVENCIMENTO
	oClone:cFORNECEDOR          := ::cFORNECEDOR
	oClone:cMOEDA               := ::cMOEDA
	oClone:cNUMINVOICE          := ::cNUMINVOICE
	oClone:cPARCELA             := ::cPARCELA
	oClone:nVALOR               := ::nVALOR
Return oClone

WSMETHOD SOAPSEND WSCLIENT NWL_NFINTEGRA_ITENSINVOICE
	Local cSoap := ""
	cSoap += WSSoapValue("AGENCIA", ::cAGENCIA, ::cAGENCIA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BANCO", ::cBANCO, ::cBANCO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CONTA", ::cCONTA, ::cCONTA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DATAEMISSAO", ::cDATAEMISSAO, ::cDATAEMISSAO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DATAVENCIMENTO", ::cDATAVENCIMENTO, ::cDATAVENCIMENTO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, ::cFORNECEDOR , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("MOEDA", ::cMOEDA, ::cMOEDA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NUMINVOICE", ::cNUMINVOICE, ::cNUMINVOICE , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PARCELA", ::cPARCELA, ::cPARCELA , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VALOR", ::nVALOR, ::nVALOR , "float", .T. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

// WSDL Data Structure ITENSNF

WSSTRUCT NWL_NFINTEGRA_ITENSNF
	WSDATA   nAFRMM                    AS float
	WSDATA   nBASECOF                  AS float OPTIONAL
	WSDATA   nBASEICMS                 AS float
	WSDATA   nBASEIPIENTRADA           AS float OPTIONAL
	WSDATA   nBASEIPISAIDA             AS float OPTIONAL
	WSDATA   nBASEPIS                  AS float OPTIONAL
	WSDATA   nBCIMPORTACAO             AS float
	WSDATA   cCNPJAE                   AS string
	WSDATA   cCODPRODUTO               AS string
	WSDATA   nDESPESAADU               AS float
	WSDATA   cDRAW                     AS string
	WSDATA   cDTDESEMB                 AS string
	WSDATA   cDTDI                     AS string
	WSDATA   cEXPORTADOR               AS string
	WSDATA   cFABRICANTE               AS string
	WSDATA   cFORNECEDOREXTERIOR       AS string OPTIONAL
	WSDATA   cITEMNFCOMPL              AS string
	WSDATA   cITEMPEDREF               AS string
	WSDATA   cITORDEM                  AS string
	WSDATA   cLOCDESEMB                AS string
	WSDATA   cNUMADICAO                AS string
	WSDATA   cNUMDI                    AS string
	WSDATA   nPERCCOF                  AS float OPTIONAL
	WSDATA   nPERCICMS                 AS float
	WSDATA   nPERCIPIENTRADA           AS float OPTIONAL
	WSDATA   nPERCIPISAIDA             AS float OPTIONAL
	WSDATA   nPERCPIS                  AS float OPTIONAL
	WSDATA   nPESOLIQ                  AS float
	WSDATA   nQUANTIDADE               AS float
	WSDATA   cSEQADICAO                AS string
	WSDATA   cTESENTRADA               AS string OPTIONAL
	WSDATA   cTPINTERMEDIO             AS string
	WSDATA   cUFDESEMB                 AS string
	WSDATA   cUFTERCEIRO               AS string
	WSDATA   nVALORII                  AS float
	WSDATA   nVALORIOF                 AS float
	WSDATA   cVIATRANSP                AS string
	WSDATA   nVLRACRES                 AS float OPTIONAL
	WSDATA   nVLRANTIDUMP              AS float OPTIONAL
	WSDATA   nVLRCIFITEM               AS float OPTIONAL
	WSDATA   nVLRCOF                   AS float OPTIONAL
	WSDATA   nVLRDESCONTO              AS float
	WSDATA   nVLRFRETE                 AS float OPTIONAL
	WSDATA   nVLRICMS                  AS float
	WSDATA   nVLRIPIENTRADA            AS float OPTIONAL
	WSDATA   nVLRIPISAIDA              AS float OPTIONAL
	WSDATA   nVLRPIS                   AS float OPTIONAL
	WSDATA   nVLRSEGURO                AS float OPTIONAL
	WSDATA   nVLRSISCOMEX              AS float OPTIONAL
	WSDATA   nVLRTOTAL                 AS float
	WSDATA   nVLRUNITARIO              AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_NFINTEGRA_ITENSNF
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_NFINTEGRA_ITENSNF
Return

WSMETHOD CLONE WSCLIENT NWL_NFINTEGRA_ITENSNF
	Local oClone := NWL_NFINTEGRA_ITENSNF():NEW()
	oClone:nAFRMM               := ::nAFRMM
	oClone:nBASECOF             := ::nBASECOF
	oClone:nBASEICMS            := ::nBASEICMS
	oClone:nBASEIPIENTRADA      := ::nBASEIPIENTRADA
	oClone:nBASEIPISAIDA        := ::nBASEIPISAIDA
	oClone:nBASEPIS             := ::nBASEPIS
	oClone:nBCIMPORTACAO        := ::nBCIMPORTACAO
	oClone:cCNPJAE              := ::cCNPJAE
	oClone:cCODPRODUTO          := ::cCODPRODUTO
	oClone:nDESPESAADU          := ::nDESPESAADU
	oClone:cDRAW                := ::cDRAW
	oClone:cDTDESEMB            := ::cDTDESEMB
	oClone:cDTDI                := ::cDTDI
	oClone:cEXPORTADOR          := ::cEXPORTADOR
	oClone:cFABRICANTE          := ::cFABRICANTE
	oClone:cFORNECEDOREXTERIOR  := ::cFORNECEDOREXTERIOR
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
	oClone:cTPINTERMEDIO        := ::cTPINTERMEDIO
	oClone:cUFDESEMB            := ::cUFDESEMB
	oClone:cUFTERCEIRO          := ::cUFTERCEIRO
	oClone:nVALORII             := ::nVALORII
	oClone:nVALORIOF            := ::nVALORIOF
	oClone:cVIATRANSP           := ::cVIATRANSP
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

WSMETHOD SOAPSEND WSCLIENT NWL_NFINTEGRA_ITENSNF
	Local cSoap := ""
	cSoap += WSSoapValue("AFRMM", ::nAFRMM, ::nAFRMM , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BASECOF", ::nBASECOF, ::nBASECOF , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BASEICMS", ::nBASEICMS, ::nBASEICMS , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BASEIPIENTRADA", ::nBASEIPIENTRADA, ::nBASEIPIENTRADA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BASEIPISAIDA", ::nBASEIPISAIDA, ::nBASEIPISAIDA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BASEPIS", ::nBASEPIS, ::nBASEPIS , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("BCIMPORTACAO", ::nBCIMPORTACAO, ::nBCIMPORTACAO , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CNPJAE", ::cCNPJAE, ::cCNPJAE , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CODPRODUTO", ::cCODPRODUTO, ::cCODPRODUTO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DESPESAADU", ::nDESPESAADU, ::nDESPESAADU , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DRAW", ::cDRAW, ::cDRAW , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DTDESEMB", ::cDTDESEMB, ::cDTDESEMB , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DTDI", ::cDTDI, ::cDTDI , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("EXPORTADOR", ::cEXPORTADOR, ::cEXPORTADOR , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("FABRICANTE", ::cFABRICANTE, ::cFABRICANTE , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("FORNECEDOREXTERIOR", ::cFORNECEDOREXTERIOR, ::cFORNECEDOREXTERIOR , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ITEMNFCOMPL", ::cITEMNFCOMPL, ::cITEMNFCOMPL , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ITEMPEDREF", ::cITEMPEDREF, ::cITEMPEDREF , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ITORDEM", ::cITORDEM, ::cITORDEM , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("LOCDESEMB", ::cLOCDESEMB, ::cLOCDESEMB , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NUMADICAO", ::cNUMADICAO, ::cNUMADICAO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NUMDI", ::cNUMDI, ::cNUMDI , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PERCCOF", ::nPERCCOF, ::nPERCCOF , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PERCICMS", ::nPERCICMS, ::nPERCICMS , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PERCIPIENTRADA", ::nPERCIPIENTRADA, ::nPERCIPIENTRADA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PERCIPISAIDA", ::nPERCIPISAIDA, ::nPERCIPISAIDA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PERCPIS", ::nPERCPIS, ::nPERCPIS , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("PESOLIQ", ::nPESOLIQ, ::nPESOLIQ , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("QUANTIDADE", ::nQUANTIDADE, ::nQUANTIDADE , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("SEQADICAO", ::cSEQADICAO, ::cSEQADICAO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TESENTRADA", ::cTESENTRADA, ::cTESENTRADA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("TPINTERMEDIO", ::cTPINTERMEDIO, ::cTPINTERMEDIO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("UFDESEMB", ::cUFDESEMB, ::cUFDESEMB , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("UFTERCEIRO", ::cUFTERCEIRO, ::cUFTERCEIRO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VALORII", ::nVALORII, ::nVALORII , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VALORIOF", ::nVALORIOF, ::nVALORIOF , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VIATRANSP", ::cVIATRANSP, ::cVIATRANSP , "string", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRACRES", ::nVLRACRES, ::nVLRACRES , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRANTIDUMP", ::nVLRANTIDUMP, ::nVLRANTIDUMP , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRCIFITEM", ::nVLRCIFITEM, ::nVLRCIFITEM , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRCOF", ::nVLRCOF, ::nVLRCOF , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRDESCONTO", ::nVLRDESCONTO, ::nVLRDESCONTO , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRFRETE", ::nVLRFRETE, ::nVLRFRETE , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRICMS", ::nVLRICMS, ::nVLRICMS , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRIPIENTRADA", ::nVLRIPIENTRADA, ::nVLRIPIENTRADA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRIPISAIDA", ::nVLRIPISAIDA, ::nVLRIPISAIDA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRPIS", ::nVLRPIS, ::nVLRPIS , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRSEGURO", ::nVLRSEGURO, ::nVLRSEGURO , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRSISCOMEX", ::nVLRSISCOMEX, ::nVLRSISCOMEX , "float", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRTOTAL", ::nVLRTOTAL, ::nVLRTOTAL , "float", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("VLRUNITARIO", ::nVLRUNITARIO, ::nVLRUNITARIO , "float", .T. , .F., 0 , NIL, .F.,.F.) 
Return cSoap


