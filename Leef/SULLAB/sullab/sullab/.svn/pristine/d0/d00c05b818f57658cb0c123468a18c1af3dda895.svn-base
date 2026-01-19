#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

User Function EH_USUARIO(_cParam1,_cParam2)
    _oWSTeste := WSWS_USUARIO():New()
    // A Variavel c_CLOGIN é o Nome do Usuario para Logar
    _oWSTeste:c_CLOGIN := "Assis"  // _cParam1
    // A Variavel c_CPASSWORD é o Senha para Logar
    _oWSTeste:c_CPASSWORD := "0804sullab" // _cParam2
    // Executa o metodo LOGAR
    _oWSTeste:LOGAR()        
    // Mostra o resultado
    MsgStop(_oWSTeste:oWSLOGARRESULT)
Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWS_USUARIO
------------------------------------------------------------------------------- */

WSCLIENT WSWS_USUARIO

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD LOGAR

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   c_CLOGIN                  AS string
	WSDATA   c_CPASSWORD               AS string
	WSDATA   oWSLOGARRESULT            AS WS_USUARIO_OWSSUSUARIO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWS_USUARIO
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20150911 NG] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWS_USUARIO
	::oWSLOGARRESULT     := WS_USUARIO_OWSSUSUARIO():New()
Return

WSMETHOD RESET WSCLIENT WSWS_USUARIO
	::c_CLOGIN           := NIL 
	::c_CPASSWORD        := NIL 
	::oWSLOGARRESULT     := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWS_USUARIO
Local oClone := WSWS_USUARIO():New()
	oClone:_URL          := ::_URL 
	oClone:c_CLOGIN      := ::c_CLOGIN
	oClone:c_CPASSWORD   := ::c_CPASSWORD
	oClone:oWSLOGARRESULT :=  IIF(::oWSLOGARRESULT = NIL , NIL ,::oWSLOGARRESULT:Clone() )
Return oClone

// WSDL Method LOGAR of Service WSWS_USUARIO

WSMETHOD LOGAR WSSEND c_CLOGIN,c_CPASSWORD WSRECEIVE oWSLOGARRESULT WSCLIENT WSWS_USUARIO
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<LOGAR xmlns="http://interno.sullab.com.br:8050/">'
cSoap += WSSoapValue("_CLOGIN", ::c_CLOGIN, c_CLOGIN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("_CPASSWORD", ::c_CPASSWORD, c_CPASSWORD , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</LOGAR>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://interno.sullab.com.br:8050/LOGAR",; 
	"DOCUMENT","http://interno.sullab.com.br:8050/",,"1.031217",; 
	"http://interno.sullab.com.br:8050/WS_USUARIO.apw")

::Init()
::oWSLOGARRESULT:SoapRecv( WSAdvValue( oXmlRet,"_LOGARRESPONSE:_LOGARRESULT","OWSSUSUARIO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure OWSSUSUARIO

WSSTRUCT WS_USUARIO_OWSSUSUARIO
	WSDATA   cCID                      AS string OPTIONAL
	WSDATA   cCNOME                    AS string OPTIONAL
	WSDATA   cCSTATUS                  AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_USUARIO_OWSSUSUARIO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_USUARIO_OWSSUSUARIO
Return

WSMETHOD CLONE WSCLIENT WS_USUARIO_OWSSUSUARIO
	Local oClone := WS_USUARIO_OWSSUSUARIO():NEW()
	oClone:cCID                 := ::cCID
	oClone:cCNOME               := ::cCNOME
	oClone:cCSTATUS             := ::cCSTATUS
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_USUARIO_OWSSUSUARIO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCID               :=  WSAdvValue( oResponse,"_CID","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCNOME             :=  WSAdvValue( oResponse,"_CNOME","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCSTATUS           :=  WSAdvValue( oResponse,"_CSTATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return


