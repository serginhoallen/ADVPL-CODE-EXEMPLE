#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.50.37.221:8383/ws/NWL_INTEGRAPRDESPESA.apw?WSDL
Gerado em        04/28/17 17:58:49
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _OKMDBRN ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNWL_INTEGRAPRDESPESA
------------------------------------------------------------------------------- */

WSCLIENT WSNWL_INTEGRAPRDESPESA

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
	WSDATA   oWSDEL_PRRESULT           AS NWL_INTEGRAPRDESPESA_RETPR
	WSDATA   cBANCO                    AS string
	WSDATA   cAGENCIA                  AS string
	WSDATA   cCONTA                    AS string
	WSDATA   cMOEDA                    AS string
	WSDATA   nVALOR                    AS float
	WSDATA   cVENCIMENTO               AS string
	WSDATA   nCALCULODESPESA           AS float
	WSDATA   cOBSERVACAO               AS string
	WSDATA   oWSPUT_PRRESULT           AS NWL_INTEGRAPRDESPESA_RETPR

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNWL_INTEGRAPRDESPESA
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20151103] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNWL_INTEGRAPRDESPESA
	::oWSDEL_PRRESULT    := NWL_INTEGRAPRDESPESA_RETPR():New()
	::oWSPUT_PRRESULT    := NWL_INTEGRAPRDESPESA_RETPR():New()
Return

WSMETHOD RESET WSCLIENT WSNWL_INTEGRAPRDESPESA
	::cPROCESSO          := NIL 
	::cPARCELA           := NIL 
	::cFORNECEDOR        := NIL 
	::oWSDEL_PRRESULT    := NIL 
	::cBANCO             := NIL 
	::cAGENCIA           := NIL 
	::cCONTA             := NIL 
	::cMOEDA             := NIL 
	::nVALOR             := NIL 
	::cVENCIMENTO        := NIL 
	::nCALCULODESPESA    := NIL 
	::cOBSERVACAO        := NIL 
	::oWSPUT_PRRESULT    := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNWL_INTEGRAPRDESPESA
Local oClone := WSNWL_INTEGRAPRDESPESA():New()
	oClone:_URL          := ::_URL 
	oClone:cPROCESSO     := ::cPROCESSO
	oClone:cPARCELA      := ::cPARCELA
	oClone:cFORNECEDOR   := ::cFORNECEDOR
	oClone:oWSDEL_PRRESULT :=  IIF(::oWSDEL_PRRESULT = NIL , NIL ,::oWSDEL_PRRESULT:Clone() )
	oClone:cBANCO        := ::cBANCO
	oClone:cAGENCIA      := ::cAGENCIA
	oClone:cCONTA        := ::cCONTA
	oClone:cMOEDA        := ::cMOEDA
	oClone:nVALOR        := ::nVALOR
	oClone:cVENCIMENTO   := ::cVENCIMENTO
	oClone:nCALCULODESPESA := ::nCALCULODESPESA
	oClone:cOBSERVACAO   := ::cOBSERVACAO
	oClone:oWSPUT_PRRESULT :=  IIF(::oWSPUT_PRRESULT = NIL , NIL ,::oWSPUT_PRRESULT:Clone() )
Return oClone

// WSDL Method DEL_PR of Service WSNWL_INTEGRAPRDESPESA

WSMETHOD DEL_PR WSSEND cPROCESSO,cPARCELA,cFORNECEDOR WSRECEIVE oWSDEL_PRRESULT WSCLIENT WSNWL_INTEGRAPRDESPESA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DEL_PR xmlns="http://integracao.totvs.com.br/NWL_INTEGRAPRDESPESA">'
cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, cPROCESSO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("PARCELA", ::cPARCELA, cPARCELA , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, cFORNECEDOR , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</DEL_PR>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRAPRDESPESA/DEL_PR",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRAPRDESPESA",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_INTEGRAPRDESPESA.apw")

::Init()
::oWSDEL_PRRESULT:SoapRecv( WSAdvValue( oXmlRet,"_DEL_PRRESPONSE:_DEL_PRRESULT","RETPR",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PUT_PR of Service WSNWL_INTEGRAPRDESPESA

WSMETHOD PUT_PR WSSEND cPROCESSO,cPARCELA,cFORNECEDOR,cBANCO,cAGENCIA,cCONTA,cMOEDA,nVALOR,cVENCIMENTO,nCALCULODESPESA,cOBSERVACAO WSRECEIVE oWSPUT_PRRESULT WSCLIENT WSNWL_INTEGRAPRDESPESA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUT_PR xmlns="http://integracao.totvs.com.br/NWL_INTEGRAPRDESPESA">'
cSoap += WSSoapValue("PROCESSO", ::cPROCESSO, cPROCESSO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("PARCELA", ::cPARCELA, cPARCELA , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("FORNECEDOR", ::cFORNECEDOR, cFORNECEDOR , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("BANCO", ::cBANCO, cBANCO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("AGENCIA", ::cAGENCIA, cAGENCIA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("CONTA", ::cCONTA, cCONTA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("MOEDA", ::cMOEDA, cMOEDA , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("VALOR", ::nVALOR, nVALOR , "float", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("VENCIMENTO", ::cVENCIMENTO, cVENCIMENTO , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("CALCULODESPESA", ::nCALCULODESPESA, nCALCULODESPESA , "float", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("OBSERVACAO", ::cOBSERVACAO, cOBSERVACAO , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</PUT_PR>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://integracao.totvs.com.br/NWL_INTEGRAPRDESPESA/PUT_PR",; 
	"DOCUMENT","http://integracao.totvs.com.br/NWL_INTEGRAPRDESPESA",,"1.031217",; 
	"http://172.50.37.221:8383/ws/NWL_INTEGRAPRDESPESA.apw")

::Init()
::oWSPUT_PRRESULT:SoapRecv( WSAdvValue( oXmlRet,"_PUT_PRRESPONSE:_PUT_PRRESULT","RETPR",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure RETPR

WSSTRUCT NWL_INTEGRAPRDESPESA_RETPR
	WSDATA   cCODIGO                   AS string
	WSDATA   cMENSAGEM                 AS string
	WSDATA   lSUCESSO                  AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NWL_INTEGRAPRDESPESA_RETPR
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NWL_INTEGRAPRDESPESA_RETPR
Return

WSMETHOD CLONE WSCLIENT NWL_INTEGRAPRDESPESA_RETPR
	Local oClone := NWL_INTEGRAPRDESPESA_RETPR():NEW()
	oClone:cCODIGO              := ::cCODIGO
	oClone:cMENSAGEM            := ::cMENSAGEM
	oClone:lSUCESSO             := ::lSUCESSO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NWL_INTEGRAPRDESPESA_RETPR
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCODIGO            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,"Property cCODIGO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMENSAGEM          :=  WSAdvValue( oResponse,"_MENSAGEM","string",NIL,"Property cMENSAGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lSUCESSO           :=  WSAdvValue( oResponse,"_SUCESSO","boolean",NIL,"Property lSUCESSO as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return


