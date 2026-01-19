#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.50.37.221:8383/ws/NWL_INTEGRAFECHFIN.apw?WSDL
Gerado em        11/07/16 17:18:11
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _QKSRNPM ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNWL_INTEGRAFECHFIN
------------------------------------------------------------------------------- */

WSCLIENT WSNWL_INTEGRAFECHFIN

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD DEL_FECHFIN
	WSMETHOD PUT_FECHFIN

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cPROCESSO                 AS string
	WSDATA   cPARCELA                  AS string
	WSDATA   cFORNECEDOR               AS string
	WSDATA   oWSDEL_FECHFINRESULT      AS NWL_INTEGRAFECHFIN_RETWSF
	WSDATA   cCOURIER                  AS string
	WSDATA   cBANCO                    AS string
	WSDATA   cAGENCIA                  AS string
	WSDATA   cCONTA                    AS string
	WSDATA   nVALOR                    AS float
	WSDATA   cEMISSAO                  AS string
	WSDATA   cVENCTO                   AS string
	WSDATA   cFATURA                   AS string
	WSDATA   oWSPUT_FECHFINRESULT      AS NWL_INTEGRAFECHFIN_RETWSF

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNWL_INTEGRAFECHFIN
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20151103] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNWL_INTEGRAFECHFIN
	::oWSDEL_FECHFINRESULT := NWL_INTEGRAFECHFIN_RETWSF():New()
	::oWSPUT_FECHFINRESULT := NWL_INTEGRAFECHFIN_RETWSF():New()
Return

WSMETHOD RESET WSCLIENT WSNWL_INTEGRAFECHFIN
	::cPROCESSO          := NIL 
	::cPARCELA           := NIL 
	::cFORNECEDOR        := NIL 
	::oWSDEL_FECHFINRESULT := NIL 
	::cCOURIER           := NIL 
	::cBANCO             := NIL 
	::cAGENCIA           := NIL 
	::cCONTA             := NIL 
	::nVALOR             := NIL 
	::cEMISSAO           := NIL 
	::cVENCTO            := NIL 
	::cFATURA            := NIL 
	::oWSPUT_FECHFINRESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNWL_INTEGRAFECHFIN
Local oClone := WSNWL_INTEGRAFECHFIN():New()
	oClone:_URL          := ::_URL 
	oClone:cPROCESSO     := ::cPROCESSO
	oClone:cPARCELA      := ::cPARCELA
	oClone:cFORNECEDOR   := ::cFORNECEDOR
	oClone:oWSDEL_FECHFINRESULT :=  IIF(::oWSDEL_FECHFINRESULT = NIL , NIL ,::oWSDEL_FECHFINRESULT:Clone() )
	oClone:cCOURIER      := ::cCOURIER
	oClone:cBANCO        := ::cBANCO
	oClone:cAGENCIA      := ::cAGENCIA
	oClone:cCONTA        := ::cCONTA
	oClone:nVALOR        := ::nVALOR
	oClone:cEMISSAO      := ::cEMISSAO
	oClone:cVENCTO       := ::cVENCTO
	oClone:cFATURA       := ::cFATURA
	oClone:oWSPUT_FECHFINRESULT :=  IIF(::oWSPUT_FECHFINRESULT = NIL , NIL ,::oWSPUT_FECHFINRESULT:Clone() )
Return oClone

// WSDL Method DEL_FECHFIN of Service WSNWL_INTEGRAFECHFIN

WSMETHOD DEL_FECHFIN WSSEND cPROCESSO,cPARCELA,cFORNECEDOR WSRECEIVE oWSDEL_FECHFINRESULT WSCLIENT WSNWL_INTEGRAFECHFIN
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DEL_FECHFIN xmlns="http://integracao.totvs.com.br/NWL_INTEGRAFECHFIN">'
cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, cPROCESSO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PARCELA", ::cPARCELA, cPARCELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, cFORNECEDOR , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</DEL_FECHFIN>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRAFECHFIN/DEL_FECHFIN",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRAFECHFIN",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_INTEGRAFECHFIN.apw")

::Init()
::oWSDEL_FECHFINRESULT:SoapRecv( WSAdvValue( oXmlRet,"_DEL_FECHFINRESPONSE:_DEL_FECHFINRESULT","RETWSF",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PUT_FECHFIN of Service WSNWL_INTEGRAFECHFIN

WSMETHOD PUT_FECHFIN WSSEND cCOURIER,cPROCESSO,cPARCELA,cFORNECEDOR,cBANCO,cAGENCIA,cCONTA,nVALOR,cEMISSAO,cVENCTO,cFATURA WSRECEIVE oWSPUT_FECHFINRESULT WSCLIENT WSNWL_INTEGRAFECHFIN
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUT_FECHFIN xmlns="http://integracao.totvs.com.br/NWL_INTEGRAFECHFIN">'
cSoap += WSSoapValue("COURIER", ::cCOURIER, cCOURIER , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, cPROCESSO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PARCELA", ::cPARCELA, cPARCELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, cFORNECEDOR , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("BANCO", ::cBANCO, cBANCO , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AGENCIA", ::cAGENCIA, cAGENCIA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CONTA", ::cCONTA, cCONTA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VALOR", ::nVALOR, nVALOR , "float", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("EMISSAO", ::cEMISSAO, cEMISSAO , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VENCTO", ::cVENCTO, cVENCTO , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FATURA", ::cFATURA, cFATURA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</PUT_FECHFIN>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRAFECHFIN/PUT_FECHFIN",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRAFECHFIN",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_INTEGRAFECHFIN.apw")

::Init()
::oWSPUT_FECHFINRESULT:SoapRecv( WSAdvValue( oXmlRet,"_PUT_FECHFINRESPONSE:_PUT_FECHFINRESULT","RETWSF",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure RETWSF

WSSTRUCT NWL_INTEGRAFECHFIN_RETWSF
	WSDATA   cCODIGO                   AS string
	WSDATA   cMENSAGEM                 AS string
	WSDATA   lSUCESSO                  AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_INTEGRAFECHFIN_RETWSF
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_INTEGRAFECHFIN_RETWSF
Return

WSMETHOD CLONE WSCLIENT NWL_INTEGRAFECHFIN_RETWSF
	Local oClone := NWL_INTEGRAFECHFIN_RETWSF():NEW()
	oClone:cCODIGO              := ::cCODIGO
	oClone:cMENSAGEM            := ::cMENSAGEM
	oClone:lSUCESSO             := ::lSUCESSO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_INTEGRAFECHFIN_RETWSF
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCODIGO            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,"Property cCODIGO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMENSAGEM          :=  WSAdvValue( oResponse,"_MENSAGEM","string",NIL,"Property cMENSAGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lSUCESSO           :=  WSAdvValue( oResponse,"_SUCESSO","boolean",NIL,"Property lSUCESSO as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return


