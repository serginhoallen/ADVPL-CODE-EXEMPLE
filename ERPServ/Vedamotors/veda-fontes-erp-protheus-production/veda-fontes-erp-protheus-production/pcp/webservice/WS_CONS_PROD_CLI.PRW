#INCLUDE "protheus.ch"
#INCLUDE "apwebsrv.ch"

/* ===============================================================================
WSDL Location    http://192.168.0.75:8084/wsce7/WS_CONS_PROD.apw?WSDL
Gerado em        03/16/21 16:25:45
Observa��es      C�digo-Fonte gerado por ADVPL WSDL Client 1.120703
                 Altera��es neste arquivo podem causar funcionamento incorreto
                 e ser�o perdidas caso o c�digo-fonte seja gerado novamente.
=============================================================================== */

User Function _PKAINFO ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWS_CONS_PROD
------------------------------------------------------------------------------- */

WSCLIENT WSWS_CONS_PROD

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CONSPRODUT

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cXBARCODE                 AS string
	WSDATA   oWSCONSPRODUTRESULT       AS WS_CONS_PROD_STDADOS

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWS_CONS_PROD
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O C�digo-Fonte Client atual requer os execut�veis do Protheus Build [7.00.170117A-20200102] ou superior. Atualize o Protheus ou gere o C�digo-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWS_CONS_PROD
	::oWSCONSPRODUTRESULT := WS_CONS_PROD_STDADOS():New()
Return

WSMETHOD RESET WSCLIENT WSWS_CONS_PROD
	::cXBARCODE          := NIL 
	::oWSCONSPRODUTRESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWS_CONS_PROD
Local oClone := WSWS_CONS_PROD():New()
	oClone:_URL          := ::_URL 
	oClone:cXBARCODE     := ::cXBARCODE
	oClone:oWSCONSPRODUTRESULT :=  IIF(::oWSCONSPRODUTRESULT = NIL , NIL ,::oWSCONSPRODUTRESULT:Clone() )
Return oClone

// WSDL Method CONSPRODUT of Service WSWS_CONS_PROD

WSMETHOD CONSPRODUT WSSEND cXBARCODE WSRECEIVE oWSCONSPRODUTRESULT WSCLIENT WSWS_CONS_PROD
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CONSPRODUT xmlns="http://192.168.0.75:8084/">'
cSoap += WSSoapValue("XBARCODE", ::cXBARCODE, cXBARCODE , "string", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</CONSPRODUT>"

oXmlRet := SvcSoapCall(Self,cSoap,; 
	"http://192.168.0.75:8084/CONSPRODUT",; 
	"DOCUMENT","http://192.168.0.75:8084/",,"1.031217",; 
	"http://192.168.0.75:8084/wsce7/WS_CONS_PROD.apw")

::Init()
::oWSCONSPRODUTRESULT:SoapRecv( WSAdvValue( oXmlRet,"_CONSPRODUTRESPONSE:_CONSPRODUTRESULT","STDADOS",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STDADOS

WSSTRUCT WS_CONS_PROD_STDADOS
	WSDATA   oWSADADOS                 AS WS_CONS_PROD_ARRAYOFITENSSB1 OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_CONS_PROD_STDADOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_CONS_PROD_STDADOS
Return

WSMETHOD CLONE WSCLIENT WS_CONS_PROD_STDADOS
	Local oClone := WS_CONS_PROD_STDADOS():NEW()
	oClone:oWSADADOS            := IIF(::oWSADADOS = NIL , NIL , ::oWSADADOS:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_CONS_PROD_STDADOS
	Local oNode1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_ADADOS","ARRAYOFITENSSB1",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSADADOS := WS_CONS_PROD_ARRAYOFITENSSB1():New()
		::oWSADADOS:SoapRecv(oNode1)
	EndIf
Return

// WSDL Data Structure ARRAYOFITENSSB1

WSSTRUCT WS_CONS_PROD_ARRAYOFITENSSB1
	WSDATA   oWSITENSSB1               AS WS_CONS_PROD_ITENSSB1 OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_CONS_PROD_ARRAYOFITENSSB1
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_CONS_PROD_ARRAYOFITENSSB1
	::oWSITENSSB1          := {} // Array Of  WS_CONS_PROD_ITENSSB1():New()
Return

WSMETHOD CLONE WSCLIENT WS_CONS_PROD_ARRAYOFITENSSB1
	Local oClone := WS_CONS_PROD_ARRAYOFITENSSB1():NEW()
	oClone:oWSITENSSB1 := NIL
	If ::oWSITENSSB1 <> NIL 
		oClone:oWSITENSSB1 := {}
		aEval( ::oWSITENSSB1 , { |x| aadd( oClone:oWSITENSSB1 , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_CONS_PROD_ARRAYOFITENSSB1
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_ITENSSB1","ITENSSB1",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSITENSSB1 , WS_CONS_PROD_ITENSSB1():New() )
			::oWSITENSSB1[len(::oWSITENSSB1)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ITENSSB1

WSSTRUCT WS_CONS_PROD_ITENSSB1
	WSDATA   cDESCPROD                 AS string OPTIONAL
	WSDATA   cLOCAL                    AS string OPTIONAL
	WSDATA   cPRODUTO                  AS string OPTIONAL
	WSDATA   nQTDEEST                  AS float OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_CONS_PROD_ITENSSB1
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_CONS_PROD_ITENSSB1
Return

WSMETHOD CLONE WSCLIENT WS_CONS_PROD_ITENSSB1
	Local oClone := WS_CONS_PROD_ITENSSB1():NEW()
	oClone:cDESCPROD            := ::cDESCPROD
	oClone:cLOCAL               := ::cLOCAL
	oClone:cPRODUTO             := ::cPRODUTO
	oClone:nQTDEEST             := ::nQTDEEST
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_CONS_PROD_ITENSSB1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cDESCPROD          :=  WSAdvValue( oResponse,"_DESCPROD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cLOCAL             :=  WSAdvValue( oResponse,"_LOCAL","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cPRODUTO           :=  WSAdvValue( oResponse,"_PRODUTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nQTDEEST           :=  WSAdvValue( oResponse,"_QTDEEST","float",NIL,NIL,NIL,"N",NIL,NIL) 
Return


