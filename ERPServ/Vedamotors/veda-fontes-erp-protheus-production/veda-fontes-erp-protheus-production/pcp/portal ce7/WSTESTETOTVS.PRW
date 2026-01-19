#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://192.168.0.4:8084/wsce7/TESTETOTVS.apw?WSDL
Gerado em        09/11/17 15:35:26
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _RLQLLWK ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSTESTETOTVS
------------------------------------------------------------------------------- */

WSCLIENT WSTESTETOTVS

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD TESTESOAP

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cCERRO                    AS string
	WSDATA   cTESTESOAPRESULT          AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSTESTETOTVS
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20170601 NG] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSTESTETOTVS
Return

WSMETHOD RESET WSCLIENT WSTESTETOTVS
	::cCERRO             := NIL 
	::cTESTESOAPRESULT   := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSTESTETOTVS
Local oClone := WSTESTETOTVS():New()
	oClone:_URL          := ::_URL 
	oClone:cCERRO        := ::cCERRO
	oClone:cTESTESOAPRESULT := ::cTESTESOAPRESULT
Return oClone

// WSDL Method TESTESOAP of Service WSTESTETOTVS

WSMETHOD TESTESOAP WSSEND cCERRO WSRECEIVE cTESTESOAPRESULT WSCLIENT WSTESTETOTVS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<TESTESOAP xmlns="http://192.168.0.4:8084/">'
cSoap += WSSoapValue("CERRO", ::cCERRO, cCERRO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</TESTESOAP>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://192.168.0.4:8084/TESTESOAP",; 
	"DOCUMENT","http://192.168.0.4:8084/",,"1.031217",; 
	"http://192.168.0.4:8084/wsce7/TESTETOTVS.apw")

::Init()
::cTESTESOAPRESULT   :=  WSAdvValue( oXmlRet,"_TESTESOAPRESPONSE:_TESTESOAPRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



