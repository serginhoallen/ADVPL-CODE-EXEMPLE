#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.50.37.221:8383/ws/NWL_INTEGRANUMERARIO.apw?WSDL
Gerado em        05/17/16 16:22:36
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _ZJNKASG ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNWL_INTEGRANUMERARIO
------------------------------------------------------------------------------- */

WSCLIENT WSNWL_INTEGRANUMERARIO

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD DEL_NUMERARIO
	WSMETHOD PUT_NUMERARIO

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cPROCESSO                 AS string
	WSDATA   cPARCELA                  AS string
	WSDATA   cFORNECEDOR               AS string
	WSDATA   oWSDEL_NUMERARIORESULT    AS NWL_INTEGRANUMERARIO_RETWS
	WSDATA   cBANCO                    AS string
	WSDATA   cAGENCIA                  AS string
	WSDATA   cCONTA                    AS string
	WSDATA   nVALOR                    AS float
	WSDATA   cEMISSAO                  AS string
	WSDATA   oWSPUT_NUMERARIORESULT    AS NWL_INTEGRANUMERARIO_RETWS

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNWL_INTEGRANUMERARIO
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20151103] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNWL_INTEGRANUMERARIO
	::oWSDEL_NUMERARIORESULT := NWL_INTEGRANUMERARIO_RETWS():New()
	::oWSPUT_NUMERARIORESULT := NWL_INTEGRANUMERARIO_RETWS():New()
Return

WSMETHOD RESET WSCLIENT WSNWL_INTEGRANUMERARIO
	::cPROCESSO          := NIL 
	::cPARCELA           := NIL 
	::cFORNECEDOR        := NIL 
	::oWSDEL_NUMERARIORESULT := NIL 
	::cBANCO             := NIL 
	::cAGENCIA           := NIL 
	::cCONTA             := NIL 
	::nVALOR             := NIL 
	::cEMISSAO           := NIL 
	::oWSPUT_NUMERARIORESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNWL_INTEGRANUMERARIO
Local oClone := WSNWL_INTEGRANUMERARIO():New()
	oClone:_URL          := ::_URL 
	oClone:cPROCESSO     := ::cPROCESSO
	oClone:cPARCELA      := ::cPARCELA
	oClone:cFORNECEDOR   := ::cFORNECEDOR
	oClone:oWSDEL_NUMERARIORESULT :=  IIF(::oWSDEL_NUMERARIORESULT = NIL , NIL ,::oWSDEL_NUMERARIORESULT:Clone() )
	oClone:cBANCO        := ::cBANCO
	oClone:cAGENCIA      := ::cAGENCIA
	oClone:cCONTA        := ::cCONTA
	oClone:nVALOR        := ::nVALOR
	oClone:cEMISSAO      := ::cEMISSAO
	oClone:oWSPUT_NUMERARIORESULT :=  IIF(::oWSPUT_NUMERARIORESULT = NIL , NIL ,::oWSPUT_NUMERARIORESULT:Clone() )
Return oClone

// WSDL Method DEL_NUMERARIO of Service WSNWL_INTEGRANUMERARIO

WSMETHOD DEL_NUMERARIO WSSEND cPROCESSO,cPARCELA,cFORNECEDOR WSRECEIVE oWSDEL_NUMERARIORESULT WSCLIENT WSNWL_INTEGRANUMERARIO
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DEL_NUMERARIO xmlns="http://integracao.totvs.com.br/NWL_INTEGRANUMERARIO">'
cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, cPROCESSO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PARCELA", ::cPARCELA, cPARCELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, cFORNECEDOR , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</DEL_NUMERARIO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRANUMERARIO/DEL_NUMERARIO",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRANUMERARIO",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_INTEGRANUMERARIO.apw")

::Init()
::oWSDEL_NUMERARIORESULT:SoapRecv( WSAdvValue( oXmlRet,"_DEL_NUMERARIORESPONSE:_DEL_NUMERARIORESULT","RETWS",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PUT_NUMERARIO of Service WSNWL_INTEGRANUMERARIO

WSMETHOD PUT_NUMERARIO WSSEND cPROCESSO,cPARCELA,cFORNECEDOR,cBANCO,cAGENCIA,cCONTA,nVALOR,cEMISSAO WSRECEIVE oWSPUT_NUMERARIORESULT WSCLIENT WSNWL_INTEGRANUMERARIO
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUT_NUMERARIO xmlns="http://integracao.totvs.com.br/NWL_INTEGRANUMERARIO">'
cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, cPROCESSO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PARCELA", ::cPARCELA, cPARCELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, cFORNECEDOR , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("BANCO", ::cBANCO, cBANCO , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AGENCIA", ::cAGENCIA, cAGENCIA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CONTA", ::cCONTA, cCONTA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VALOR", ::nVALOR, nVALOR , "float", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("EMISSAO", ::cEMISSAO, cEMISSAO , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</PUT_NUMERARIO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRANUMERARIO/PUT_NUMERARIO",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRANUMERARIO",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_INTEGRANUMERARIO.apw")

::Init()
::oWSPUT_NUMERARIORESULT:SoapRecv( WSAdvValue( oXmlRet,"_PUT_NUMERARIORESPONSE:_PUT_NUMERARIORESULT","RETWS",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure RETWS

WSSTRUCT NWL_INTEGRANUMERARIO_RETWS
	WSDATA   cCODIGO                   AS string
	WSDATA   cMENSAGEM                 AS string
	WSDATA   lSUCESSO                  AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_INTEGRANUMERARIO_RETWS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_INTEGRANUMERARIO_RETWS
Return

WSMETHOD CLONE WSCLIENT NWL_INTEGRANUMERARIO_RETWS
	Local oClone := NWL_INTEGRANUMERARIO_RETWS():NEW()
	oClone:cCODIGO              := ::cCODIGO
	oClone:cMENSAGEM            := ::cMENSAGEM
	oClone:lSUCESSO             := ::lSUCESSO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_INTEGRANUMERARIO_RETWS
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCODIGO            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,"Property cCODIGO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMENSAGEM          :=  WSAdvValue( oResponse,"_MENSAGEM","string",NIL,"Property cMENSAGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lSUCESSO           :=  WSAdvValue( oResponse,"_SUCESSO","boolean",NIL,"Property lSUCESSO as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return


