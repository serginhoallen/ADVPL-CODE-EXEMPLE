#INCLUDE "protheus.ch"
#INCLUDE "apwebsrv.ch"

/* ===============================================================================
WSDL Location    http://192.168.0.75:8084/wsce7/WS_IMP_ETIQUETA.apw?WSDL
Gerado em        03/11/21 10:49:16
Observa��es      C�digo-Fonte gerado por ADVPL WSDL Client 1.120703
                 Altera��es neste arquivo podem causar funcionamento incorreto
                 e ser�o perdidas caso o c�digo-fonte seja gerado novamente.
=============================================================================== */

User Function _ZVOSDET ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWS_IMP_ETIQUETA
------------------------------------------------------------------------------- */

WSCLIENT WSWS_IMP_ETIQUETA

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD IMPETIQUET

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cXBARCODE                 AS string
	WSDATA   cXETIQUETA                AS string
	WSDATA   cXNUMIMPRES               AS string
	WSDATA   cIMPETIQUETRESULT         AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWS_IMP_ETIQUETA
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O C�digo-Fonte Client atual requer os execut�veis do Protheus Build [7.00.170117A-20200102] ou superior. Atualize o Protheus ou gere o C�digo-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWS_IMP_ETIQUETA
Return

WSMETHOD RESET WSCLIENT WSWS_IMP_ETIQUETA
	::cXBARCODE          := NIL 
	::cXETIQUETA         := NIL 
	::cXNUMIMPRES        := NIL 
	::cIMPETIQUETRESULT  := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWS_IMP_ETIQUETA
Local oClone := WSWS_IMP_ETIQUETA():New()
	oClone:_URL          := ::_URL 
	oClone:cXBARCODE     := ::cXBARCODE
	oClone:cXETIQUETA    := ::cXETIQUETA
	oClone:cXNUMIMPRES   := ::cXNUMIMPRES
	oClone:cIMPETIQUETRESULT := ::cIMPETIQUETRESULT
Return oClone

// WSDL Method IMPETIQUET of Service WSWS_IMP_ETIQUETA

WSMETHOD IMPETIQUET WSSEND cXBARCODE,cXETIQUETA,cXNUMIMPRES WSRECEIVE cIMPETIQUETRESULT WSCLIENT WSWS_IMP_ETIQUETA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<IMPETIQUET xmlns="http://192.168.0.75:8084/">'
cSoap += WSSoapValue("XBARCODE", ::cXBARCODE, cXBARCODE , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("XETIQUETA", ::cXETIQUETA, cXETIQUETA , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("XNUMIMPRES", ::cXNUMIMPRES, cXNUMIMPRES , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</IMPETIQUET>"

oXmlRet := SvcSoapCall(Self,cSoap,; 
	"http://192.168.0.75:8084/IMPETIQUET",; 
	"DOCUMENT","http://192.168.0.75:8084/",,"1.031217",; 
	"http://192.168.0.75:8084/wsce7/WS_IMP_ETIQUETA.apw")

::Init()
::cIMPETIQUETRESULT  :=  WSAdvValue( oXmlRet,"_IMPETIQUETRESPONSE:_IMPETIQUETRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



