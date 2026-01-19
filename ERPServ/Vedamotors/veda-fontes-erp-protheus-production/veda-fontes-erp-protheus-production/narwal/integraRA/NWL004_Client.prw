#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.50.37.221:8383/ws/NWL_INTEGRARA.apw?WSDL
Gerado em        03/31/16 15:40:47
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _MQAUWRW ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNWL_INTEGRARA
------------------------------------------------------------------------------- */

WSCLIENT WSNWL_INTEGRARA

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD DEL_RA
	WSMETHOD PUT_RA

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cPROCESSO                 AS string
	WSDATA   cPARCELA                  AS string
	WSDATA   cCLIENTE                  AS string
	WSDATA   cDEL_RARESULT             AS string
	WSDATA   cBANCO                    AS string
	WSDATA   cAGENCIA                  AS string
	WSDATA   cCONTA                    AS string
	WSDATA   nVALOR                    AS float
	WSDATA   cPUT_RARESULT             AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNWL_INTEGRARA
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20140829] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNWL_INTEGRARA
Return

WSMETHOD RESET WSCLIENT WSNWL_INTEGRARA
	::cPROCESSO          := NIL 
	::cPARCELA           := NIL 
	::cCLIENTE           := NIL 
	::cDEL_RARESULT      := NIL 
	::cBANCO             := NIL 
	::cAGENCIA           := NIL 
	::cCONTA             := NIL 
	::nVALOR             := NIL 
	::cPUT_RARESULT      := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNWL_INTEGRARA
Local oClone := WSNWL_INTEGRARA():New()
	oClone:_URL          := ::_URL 
	oClone:cPROCESSO     := ::cPROCESSO
	oClone:cPARCELA      := ::cPARCELA
	oClone:cCLIENTE      := ::cCLIENTE
	oClone:cDEL_RARESULT := ::cDEL_RARESULT
	oClone:cBANCO        := ::cBANCO
	oClone:cAGENCIA      := ::cAGENCIA
	oClone:cCONTA        := ::cCONTA
	oClone:nVALOR        := ::nVALOR
	oClone:cPUT_RARESULT := ::cPUT_RARESULT
Return oClone

// WSDL Method DEL_RA of Service WSNWL_INTEGRARA

WSMETHOD DEL_RA WSSEND cPROCESSO,cPARCELA,cCLIENTE WSRECEIVE cDEL_RARESULT WSCLIENT WSNWL_INTEGRARA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DEL_RA xmlns="http://172.50.37.221:8383/">'
cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, cPROCESSO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PARCELA", ::cPARCELA, cPARCELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CLIENTE", ::cCLIENTE, cCLIENTE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</DEL_RA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.50.37.221:8383/DEL_RA",; 
	"DOCUMENT","http://172.50.37.221:8383/",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_INTEGRARA.apw")

::Init()
::cDEL_RARESULT      :=  WSAdvValue( oXmlRet,"_DEL_RARESPONSE:_DEL_RARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PUT_RA of Service WSNWL_INTEGRARA

WSMETHOD PUT_RA WSSEND cPROCESSO,cPARCELA,cCLIENTE,cBANCO,cAGENCIA,cCONTA,nVALOR WSRECEIVE cPUT_RARESULT WSCLIENT WSNWL_INTEGRARA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUT_RA xmlns="http://172.50.37.221:8383/">'
cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, cPROCESSO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PARCELA", ::cPARCELA, cPARCELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CLIENTE", ::cCLIENTE, cCLIENTE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("BANCO", ::cBANCO, cBANCO , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AGENCIA", ::cAGENCIA, cAGENCIA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CONTA", ::cCONTA, cCONTA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VALOR", ::nVALOR, nVALOR , "float", .F. , .F., 0 , NIL, .F.) 
cSoap += "</PUT_RA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.50.37.221:8383/PUT_RA",; 
	"DOCUMENT","http://172.50.37.221:8383/",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_INTEGRARA.apw")

::Init()
::cPUT_RARESULT      :=  WSAdvValue( oXmlRet,"_PUT_RARESPONSE:_PUT_RARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



