#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.50.37.221:8383/ws/NWL_INTEGRAPR.apw?WSDL
Gerado em        05/18/16 17:22:55
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _TSMUJTV ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNWL_INTEGRAPR
------------------------------------------------------------------------------- */

WSCLIENT WSNWL_INTEGRAPR

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD DEL_PR
	WSMETHOD PUT_PR

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cPROCESSO                 AS string
	WSDATA   cPARCELA                  AS string
	WSDATA   cFORNECEDOR               AS string
	WSDATA   cNUMINVOICE               AS string
	WSDATA   oWSDEL_PRRESULT           AS NWL_INTEGRAPR_RETPR
	WSDATA   cBANCO                    AS string
	WSDATA   cAGENCIA                  AS string
	WSDATA   cCONTA                    AS string
	WSDATA   cMOEDA                    AS string
	WSDATA   nVALOR                    AS float
	WSDATA   cVENCIMENTO               AS string
	WSDATA   oWSPUT_PRRESULT           AS NWL_INTEGRAPR_RETPR

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNWL_INTEGRAPR
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20151103] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNWL_INTEGRAPR
	::oWSDEL_PRRESULT    := NWL_INTEGRAPR_RETPR():New()
	::oWSPUT_PRRESULT    := NWL_INTEGRAPR_RETPR():New()
Return

WSMETHOD RESET WSCLIENT WSNWL_INTEGRAPR
	::cPROCESSO          := NIL 
	::cPARCELA           := NIL 
	::cFORNECEDOR        := NIL 
	::cNUMINVOICE        := NIL 
	::oWSDEL_PRRESULT    := NIL 
	::cBANCO             := NIL 
	::cAGENCIA           := NIL 
	::cCONTA             := NIL 
	::cMOEDA             := NIL 
	::nVALOR             := NIL 
	::cVENCIMENTO        := NIL 
	::oWSPUT_PRRESULT    := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNWL_INTEGRAPR
Local oClone := WSNWL_INTEGRAPR():New()
	oClone:_URL          := ::_URL 
	oClone:cPROCESSO     := ::cPROCESSO
	oClone:cPARCELA      := ::cPARCELA
	oClone:cFORNECEDOR   := ::cFORNECEDOR
	oClone:cNUMINVOICE   := ::cNUMINVOICE
	oClone:oWSDEL_PRRESULT :=  IIF(::oWSDEL_PRRESULT = NIL , NIL ,::oWSDEL_PRRESULT:Clone() )
	oClone:cBANCO        := ::cBANCO
	oClone:cAGENCIA      := ::cAGENCIA
	oClone:cCONTA        := ::cCONTA
	oClone:cMOEDA        := ::cMOEDA
	oClone:nVALOR        := ::nVALOR
	oClone:cVENCIMENTO   := ::cVENCIMENTO
	oClone:oWSPUT_PRRESULT :=  IIF(::oWSPUT_PRRESULT = NIL , NIL ,::oWSPUT_PRRESULT:Clone() )
Return oClone

// WSDL Method DEL_PR of Service WSNWL_INTEGRAPR

WSMETHOD DEL_PR WSSEND cPROCESSO,cPARCELA,cFORNECEDOR,cNUMINVOICE WSRECEIVE oWSDEL_PRRESULT WSCLIENT WSNWL_INTEGRAPR
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DEL_PR xmlns="http://integracao.totvs.com.br/NWL_INTEGRAPR">'
cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, cPROCESSO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PARCELA", ::cPARCELA, cPARCELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, cFORNECEDOR , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("NUMINVOICE", ::cNUMINVOICE, cNUMINVOICE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</DEL_PR>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRAPR/DEL_PR",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRAPR",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_INTEGRAPR.apw")

::Init()
::oWSDEL_PRRESULT:SoapRecv( WSAdvValue( oXmlRet,"_DEL_PRRESPONSE:_DEL_PRRESULT","RETPR",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PUT_PR of Service WSNWL_INTEGRAPR

WSMETHOD PUT_PR WSSEND cPROCESSO,cPARCELA,cFORNECEDOR,cNUMINVOICE,cBANCO,cAGENCIA,cCONTA,cMOEDA,nVALOR,cVENCIMENTO WSRECEIVE oWSPUT_PRRESULT WSCLIENT WSNWL_INTEGRAPR
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUT_PR xmlns="http://integracao.totvs.com.br/NWL_INTEGRAPR">'
cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, cPROCESSO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PARCELA", ::cPARCELA, cPARCELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, cFORNECEDOR , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("NUMINVOICE", ::cNUMINVOICE, cNUMINVOICE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("BANCO", ::cBANCO, cBANCO , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AGENCIA", ::cAGENCIA, cAGENCIA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CONTA", ::cCONTA, cCONTA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MOEDA", ::cMOEDA, cMOEDA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VALOR", ::nVALOR, nVALOR , "float", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VENCIMENTO", ::cVENCIMENTO, cVENCIMENTO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</PUT_PR>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRAPR/PUT_PR",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRAPR",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_INTEGRAPR.apw")

::Init()
::oWSPUT_PRRESULT:SoapRecv( WSAdvValue( oXmlRet,"_PUT_PRRESPONSE:_PUT_PRRESULT","RETPR",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure RETPR

WSSTRUCT NWL_INTEGRAPR_RETPR
	WSDATA   cCODIGO                   AS string
	WSDATA   cMENSAGEM                 AS string
	WSDATA   lSUCESSO                  AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_INTEGRAPR_RETPR
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_INTEGRAPR_RETPR
Return

WSMETHOD CLONE WSCLIENT NWL_INTEGRAPR_RETPR
	Local oClone := NWL_INTEGRAPR_RETPR():NEW()
	oClone:cCODIGO              := ::cCODIGO
	oClone:cMENSAGEM            := ::cMENSAGEM
	oClone:lSUCESSO             := ::lSUCESSO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_INTEGRAPR_RETPR
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCODIGO            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,"Property cCODIGO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMENSAGEM          :=  WSAdvValue( oResponse,"_MENSAGEM","string",NIL,"Property cMENSAGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lSUCESSO           :=  WSAdvValue( oResponse,"_SUCESSO","boolean",NIL,"Property lSUCESSO as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return


