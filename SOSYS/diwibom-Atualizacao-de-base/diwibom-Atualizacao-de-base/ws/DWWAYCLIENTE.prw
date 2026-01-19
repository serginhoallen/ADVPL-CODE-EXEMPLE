#INCLUDE "protheus.ch"
#INCLUDE "apwebsrv.ch"
#INCLUDE "prtopdef.ch"

/* ===============================================================================
WSDL Location    http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx?WSDL
Gerado em        12/07/22 22:45:54
Observa��es      C�digo-Fonte gerado por ADVPL WSDL Client 1.120703
                 Altera��es neste arquivo podem causar funcionamento incorreto
                 e ser�o perdidas caso o c�digo-fonte seja gerado novamente.
=============================================================================== */

//20220908 - Marcelo Parou de funcionar e foi trocado link
// http://restrito.waydatasolution.com.br:8403/DWSCliente/Cliente.asmx
// trocou para http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx

User Function _HXGMGRN ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service DWSCliente
------------------------------------------------------------------------------- */

WSCLIENT DWSCliente

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ImportarClientesCidadeEstado
	WSMETHOD ImportarClientesIBGE
	WSMETHOD ImportarClientesEnderecoCompleto
	WSMETHOD ImportarClientesEnderecoCompletoV2
	WSMETHOD BuscarTodosClientes
	WSMETHOD BuscarTodosClientesV2
	WSMETHOD BuscarCliente
	WSMETHOD BuscarClientesPeriodo

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cEmail                    AS string
	WSDATA   cSenha                    AS string
	WSDATA   oWSListaClientesCidadeEstado AS Cliente_ListaClientesCidadeEstado
	WSDATA   lFlagSobrescrever         AS boolean
	WSDATA   oWSImportarClientesCidadeEstadoResult AS Cliente_ListaClientesCidadeEstado
	WSDATA   oWSListaClientesIBGE      AS Cliente_ListaClientesIBGE
	WSDATA   oWSImportarClientesIBGEResult AS Cliente_ListaClientesIBGE
	WSDATA   oWSListaClientesEnderecoCompleto AS Cliente_ListaClientesEnderecoCompleto
	WSDATA   oWSImportarClientesEnderecoCompletoResult AS Cliente_ListaClientesEnderecoCompleto
	WSDATA   oWSImportarClientesEnderecoCompletoV2Result AS Cliente_ListaClientesEnderecoCompleto
	WSDATA   oWSBuscarTodosClientesResult AS Cliente_ListaClientesCidadeEstado
	WSDATA   oWSBuscarTodosClientesV2Result AS Cliente_ListaClientesCidadeEstado
	WSDATA   nCodigoDoCliente          AS long
	WSDATA   oWSBuscarClienteResult    AS Cliente_ClienteCidadeEstado
	WSDATA   cPeriodo                  AS dateTime
	WSDATA   oWSBuscarClientesPeriodoResult AS Cliente_ListaClientesCidadeEstado

ENDWSCLIENT

WSMETHOD NEW WSCLIENT DWSCliente
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O C�digo-Fonte Client atual requer os execut�veis do Protheus Build [7.00.210324P-20220312] ou superior. Atualize o Protheus ou gere o C�digo-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT DWSCliente
	::oWSListaClientesCidadeEstado := Cliente_LISTACLIENTESCIDADEESTADO():New()
	::oWSImportarClientesCidadeEstadoResult := Cliente_LISTACLIENTESCIDADEESTADO():New()
	::oWSListaClientesIBGE := Cliente_LISTACLIENTESIBGE():New()
	::oWSImportarClientesIBGEResult := Cliente_LISTACLIENTESIBGE():New()
	::oWSListaClientesEnderecoCompleto := Cliente_LISTACLIENTESENDERECOCOMPLETO():New()
	::oWSImportarClientesEnderecoCompletoResult := Cliente_LISTACLIENTESENDERECOCOMPLETO():New()
	::oWSImportarClientesEnderecoCompletoV2Result := Cliente_LISTACLIENTESENDERECOCOMPLETO():New()
	::oWSBuscarTodosClientesResult := Cliente_LISTACLIENTESCIDADEESTADO():New()
	::oWSBuscarTodosClientesV2Result := Cliente_LISTACLIENTESCIDADEESTADO():New()
	::oWSBuscarClienteResult := Cliente_CLIENTECIDADEESTADO():New()
	::oWSBuscarClientesPeriodoResult := Cliente_LISTACLIENTESCIDADEESTADO():New()
Return

WSMETHOD RESET WSCLIENT DWSCliente
	::cEmail             := NIL 
	::cSenha             := NIL 
	::oWSListaClientesCidadeEstado := NIL 
	::lFlagSobrescrever  := NIL 
	::oWSImportarClientesCidadeEstadoResult := NIL 
	::oWSListaClientesIBGE := NIL 
	::oWSImportarClientesIBGEResult := NIL 
	::oWSListaClientesEnderecoCompleto := NIL 
	::oWSImportarClientesEnderecoCompletoResult := NIL 
	::oWSImportarClientesEnderecoCompletoV2Result := NIL 
	::oWSBuscarTodosClientesResult := NIL 
	::oWSBuscarTodosClientesV2Result := NIL 
	::nCodigoDoCliente   := NIL 
	::oWSBuscarClienteResult := NIL 
	::cPeriodo           := NIL 
	::oWSBuscarClientesPeriodoResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT DWSCliente
Local oClone := DWSCliente():New()
	oClone:_URL          := ::_URL 
	oClone:cEmail        := ::cEmail
	oClone:cSenha        := ::cSenha
	oClone:oWSListaClientesCidadeEstado :=  IIF(::oWSListaClientesCidadeEstado = NIL , NIL ,::oWSListaClientesCidadeEstado:Clone() )
	oClone:lFlagSobrescrever := ::lFlagSobrescrever
	oClone:oWSImportarClientesCidadeEstadoResult :=  IIF(::oWSImportarClientesCidadeEstadoResult = NIL , NIL ,::oWSImportarClientesCidadeEstadoResult:Clone() )
	oClone:oWSListaClientesIBGE :=  IIF(::oWSListaClientesIBGE = NIL , NIL ,::oWSListaClientesIBGE:Clone() )
	oClone:oWSImportarClientesIBGEResult :=  IIF(::oWSImportarClientesIBGEResult = NIL , NIL ,::oWSImportarClientesIBGEResult:Clone() )
	oClone:oWSListaClientesEnderecoCompleto :=  IIF(::oWSListaClientesEnderecoCompleto = NIL , NIL ,::oWSListaClientesEnderecoCompleto:Clone() )
	oClone:oWSImportarClientesEnderecoCompletoResult :=  IIF(::oWSImportarClientesEnderecoCompletoResult = NIL , NIL ,::oWSImportarClientesEnderecoCompletoResult:Clone() )
	oClone:oWSImportarClientesEnderecoCompletoV2Result :=  IIF(::oWSImportarClientesEnderecoCompletoV2Result = NIL , NIL ,::oWSImportarClientesEnderecoCompletoV2Result:Clone() )
	oClone:oWSBuscarTodosClientesResult :=  IIF(::oWSBuscarTodosClientesResult = NIL , NIL ,::oWSBuscarTodosClientesResult:Clone() )
	oClone:oWSBuscarTodosClientesV2Result :=  IIF(::oWSBuscarTodosClientesV2Result = NIL , NIL ,::oWSBuscarTodosClientesV2Result:Clone() )
	oClone:nCodigoDoCliente := ::nCodigoDoCliente
	oClone:oWSBuscarClienteResult :=  IIF(::oWSBuscarClienteResult = NIL , NIL ,::oWSBuscarClienteResult:Clone() )
	oClone:cPeriodo      := ::cPeriodo
	oClone:oWSBuscarClientesPeriodoResult :=  IIF(::oWSBuscarClientesPeriodoResult = NIL , NIL ,::oWSBuscarClientesPeriodoResult:Clone() )
Return oClone

// WSDL Method ImportarClientesCidadeEstado of Service DWSCliente

WSMETHOD ImportarClientesCidadeEstado WSSEND cEmail,cSenha,oWSListaClientesCidadeEstado,lFlagSobrescrever WSRECEIVE oWSImportarClientesCidadeEstadoResult WSCLIENT DWSCliente
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ImportarClientesCidadeEstado xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("ListaClientesCidadeEstado", ::oWSListaClientesCidadeEstado, oWSListaClientesCidadeEstado , "ListaClientesCidadeEstado", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("FlagSobrescrever", ::lFlagSobrescrever, lFlagSobrescrever , "boolean", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</ImportarClientesCidadeEstado>"

oXmlRet := SvcSoapCall(Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx/ImportarClientesCidadeEstado",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx")

::Init()
::oWSImportarClientesCidadeEstadoResult:SoapRecv( WSAdvValue( oXmlRet,"_IMPORTARCLIENTESCIDADEESTADORESPONSE:_IMPORTARCLIENTESCIDADEESTADORESULT","ListaClientesCidadeEstado",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ImportarClientesIBGE of Service DWSCliente

WSMETHOD ImportarClientesIBGE WSSEND cEmail,cSenha,oWSListaClientesIBGE,lFlagSobrescrever WSRECEIVE oWSImportarClientesIBGEResult WSCLIENT DWSCliente
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ImportarClientesIBGE xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("ListaClientesIBGE", ::oWSListaClientesIBGE, oWSListaClientesIBGE , "ListaClientesIBGE", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("FlagSobrescrever", ::lFlagSobrescrever, lFlagSobrescrever , "boolean", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</ImportarClientesIBGE>"

oXmlRet := SvcSoapCall(Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx/ImportarClientesIBGE",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx")

::Init()
::oWSImportarClientesIBGEResult:SoapRecv( WSAdvValue( oXmlRet,"_IMPORTARCLIENTESIBGERESPONSE:_IMPORTARCLIENTESIBGERESULT","ListaClientesIBGE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ImportarClientesEnderecoCompleto of Service DWSCliente

WSMETHOD ImportarClientesEnderecoCompleto WSSEND cEmail,cSenha,oWSListaClientesEnderecoCompleto,lFlagSobrescrever WSRECEIVE oWSImportarClientesEnderecoCompletoResult WSCLIENT DWSCliente
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ImportarClientesEnderecoCompleto xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("ListaClientesEnderecoCompleto", ::oWSListaClientesEnderecoCompleto, oWSListaClientesEnderecoCompleto , "ListaClientesEnderecoCompleto", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("FlagSobrescrever", ::lFlagSobrescrever, lFlagSobrescrever , "boolean", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</ImportarClientesEnderecoCompleto>"

oXmlRet := SvcSoapCall(Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx/ImportarClientesEnderecoCompleto",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx")

::Init()
::oWSImportarClientesEnderecoCompletoResult:SoapRecv( WSAdvValue( oXmlRet,"_IMPORTARCLIENTESENDERECOCOMPLETORESPONSE:_IMPORTARCLIENTESENDERECOCOMPLETORESULT","ListaClientesEnderecoCompleto",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ImportarClientesEnderecoCompletoV2 of Service DWSCliente

WSMETHOD ImportarClientesEnderecoCompletoV2 WSSEND cEmail,cSenha,oWSListaClientesEnderecoCompleto,lFlagSobrescrever WSRECEIVE oWSImportarClientesEnderecoCompletoV2Result WSCLIENT DWSCliente
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ImportarClientesEnderecoCompletoV2 xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("ListaClientesEnderecoCompleto", ::oWSListaClientesEnderecoCompleto, oWSListaClientesEnderecoCompleto , "ListaClientesEnderecoCompleto", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("FlagSobrescrever", ::lFlagSobrescrever, lFlagSobrescrever , "boolean", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</ImportarClientesEnderecoCompletoV2>"

oXmlRet := SvcSoapCall(Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx/ImportarClientesEnderecoCompletoV2",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx")

::Init()
::oWSImportarClientesEnderecoCompletoV2Result:SoapRecv( WSAdvValue( oXmlRet,"_IMPORTARCLIENTESENDERECOCOMPLETOV2RESPONSE:_IMPORTARCLIENTESENDERECOCOMPLETOV2RESULT","ListaClientesEnderecoCompleto",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method BuscarTodosClientes of Service DWSCliente

WSMETHOD BuscarTodosClientes WSSEND cEmail,cSenha WSRECEIVE oWSBuscarTodosClientesResult WSCLIENT DWSCliente
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<BuscarTodosClientes xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</BuscarTodosClientes>"

oXmlRet := SvcSoapCall(Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx/BuscarTodosClientes",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx")

::Init()
::oWSBuscarTodosClientesResult:SoapRecv( WSAdvValue( oXmlRet,"_BUSCARTODOSCLIENTESRESPONSE:_BUSCARTODOSCLIENTESRESULT","ListaClientesCidadeEstado",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method BuscarTodosClientesV2 of Service DWSCliente

WSMETHOD BuscarTodosClientesV2 WSSEND cEmail,cSenha WSRECEIVE oWSBuscarTodosClientesV2Result WSCLIENT DWSCliente
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<BuscarTodosClientesV2 xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</BuscarTodosClientesV2>"

oXmlRet := SvcSoapCall(Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx/BuscarTodosClientesV2",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx")

::Init()
::oWSBuscarTodosClientesV2Result:SoapRecv( WSAdvValue( oXmlRet,"_BUSCARTODOSCLIENTESV2RESPONSE:_BUSCARTODOSCLIENTESV2RESULT","ListaClientesCidadeEstado",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method BuscarCliente of Service DWSCliente

WSMETHOD BuscarCliente WSSEND cEmail,cSenha,nCodigoDoCliente WSRECEIVE oWSBuscarClienteResult WSCLIENT DWSCliente
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<BuscarCliente xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("CodigoDoCliente", ::nCodigoDoCliente, nCodigoDoCliente , "long", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</BuscarCliente>"

oXmlRet := SvcSoapCall(Self,cSoap,;
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx/BuscarCliente",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx")

::Init()
::oWSBuscarClienteResult:SoapRecv( WSAdvValue( oXmlRet,"_BUSCARCLIENTERESPONSE:_BUSCARCLIENTERESULT","ClienteCidadeEstado",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method BuscarClientesPeriodo of Service DWSCliente

WSMETHOD BuscarClientesPeriodo WSSEND cEmail,cSenha,cPeriodo WSRECEIVE oWSBuscarClientesPeriodoResult WSCLIENT DWSCliente
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<BuscarClientesPeriodo xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Periodo", ::cPeriodo, cPeriodo , "dateTime", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</BuscarClientesPeriodo>"

oXmlRet := SvcSoapCall(Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx/BuscarClientesPeriodo",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Cliente.asmx")

::Init()
::oWSBuscarClientesPeriodoResult:SoapRecv( WSAdvValue( oXmlRet,"_BUSCARCLIENTESPERIODORESPONSE:_BUSCARCLIENTESPERIODORESULT","ListaClientesCidadeEstado",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure ListaClientesCidadeEstado

WSSTRUCT Cliente_ListaClientesCidadeEstado
	WSDATA   cStatus                   AS string OPTIONAL
	WSDATA   oDWSClientes               AS Cliente_ArrayOfClienteCidadeEstado OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Cliente_ListaClientesCidadeEstado
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Cliente_ListaClientesCidadeEstado
Return

WSMETHOD CLONE WSCLIENT Cliente_ListaClientesCidadeEstado
	Local oClone := Cliente_ListaClientesCidadeEstado():NEW()
	oClone:cStatus              := ::cStatus
	oClone:oDWSClientes          := IIF(::oDWSClientes = NIL , NIL , ::oDWSClientes:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT Cliente_ListaClientesCidadeEstado
	Local cSoap := ""
	cSoap += WSSoapValue("Status", ::cStatus, ::cStatus , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Clientes", ::oDWSClientes, ::oDWSClientes , "ArrayOfClienteCidadeEstado", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Cliente_ListaClientesCidadeEstado
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cStatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_CLIENTES","ArrayOfClienteCidadeEstado",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oDWSClientes := Cliente_ArrayOfClienteCidadeEstado():New()
		::oDWSClientes:SoapRecv(oNode2)
	EndIf
Return

// WSDL Data Structure ListaClientesIBGE

WSSTRUCT Cliente_ListaClientesIBGE
	WSDATA   cStatus                   AS string OPTIONAL
	WSDATA   oDWSClientes               AS Cliente_ArrayOfClienteIBGE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Cliente_ListaClientesIBGE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Cliente_ListaClientesIBGE
Return

WSMETHOD CLONE WSCLIENT Cliente_ListaClientesIBGE
	Local oClone := Cliente_ListaClientesIBGE():NEW()
	oClone:cStatus              := ::cStatus
	oClone:oDWSClientes          := IIF(::oDWSClientes = NIL , NIL , ::oDWSClientes:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT Cliente_ListaClientesIBGE
	Local cSoap := ""
	cSoap += WSSoapValue("Status", ::cStatus, ::cStatus , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Clientes", ::oDWSClientes, ::oDWSClientes , "ArrayOfClienteIBGE", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Cliente_ListaClientesIBGE
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cStatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_CLIENTES","ArrayOfClienteIBGE",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oDWSClientes := Cliente_ArrayOfClienteIBGE():New()
		::oDWSClientes:SoapRecv(oNode2)
	EndIf
Return

// WSDL Data Structure ListaClientesEnderecoCompleto

WSSTRUCT Cliente_ListaClientesEnderecoCompleto
	WSDATA   cStatus                   AS string OPTIONAL
	WSDATA   oDWSClientes               AS Cliente_ArrayOfClienteEnderecoCompleto OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Cliente_ListaClientesEnderecoCompleto
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Cliente_ListaClientesEnderecoCompleto
Return

WSMETHOD CLONE WSCLIENT Cliente_ListaClientesEnderecoCompleto
	Local oClone := Cliente_ListaClientesEnderecoCompleto():NEW()
	oClone:cStatus              := ::cStatus
	oClone:oDWSClientes          := IIF(::oDWSClientes = NIL , NIL , ::oDWSClientes:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT Cliente_ListaClientesEnderecoCompleto
	Local cSoap := ""
	cSoap += WSSoapValue("Status", ::cStatus, ::cStatus , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Clientes", ::oDWSClientes, ::oDWSClientes , "ArrayOfClienteEnderecoCompleto", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Cliente_ListaClientesEnderecoCompleto
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cStatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_CLIENTES","ArrayOfClienteEnderecoCompleto",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oDWSClientes := Cliente_ArrayOfClienteEnderecoCompleto():New()
		::oDWSClientes:SoapRecv(oNode2)
	EndIf
Return

// WSDL Data Structure ArrayOfClienteCidadeEstado

WSSTRUCT Cliente_ArrayOfClienteCidadeEstado
	WSDATA   oDWSClienteCidadeEstado    AS Cliente_ClienteCidadeEstado OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Cliente_ArrayOfClienteCidadeEstado
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Cliente_ArrayOfClienteCidadeEstado
	::oDWSClienteCidadeEstado := {} // Array Of  Cliente_CLIENTECIDADEESTADO():New()
Return

WSMETHOD CLONE WSCLIENT Cliente_ArrayOfClienteCidadeEstado
	Local oClone := Cliente_ArrayOfClienteCidadeEstado():NEW()
	oClone:oDWSClienteCidadeEstado := NIL
	If ::oDWSClienteCidadeEstado <> NIL 
		oClone:oDWSClienteCidadeEstado := {}
		aEval( ::oDWSClienteCidadeEstado , { |x| aadd( oClone:oDWSClienteCidadeEstado , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT Cliente_ArrayOfClienteCidadeEstado
	Local cSoap := ""
	aEval( ::oDWSClienteCidadeEstado , {|x| cSoap := cSoap  +  WSSoapValue("ClienteCidadeEstado", x , x , "ClienteCidadeEstado", .F. , .F., 0 , NIL, .F.,.F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Cliente_ArrayOfClienteCidadeEstado
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLIENTECIDADEESTADO","ClienteCidadeEstado",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oDWSClienteCidadeEstado , Cliente_ClienteCidadeEstado():New() )
			::oDWSClienteCidadeEstado[len(::oDWSClienteCidadeEstado)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfClienteIBGE

WSSTRUCT Cliente_ArrayOfClienteIBGE
	WSDATA   oDWSClienteIBGE            AS Cliente_ClienteIBGE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Cliente_ArrayOfClienteIBGE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Cliente_ArrayOfClienteIBGE
	::oDWSClienteIBGE       := {} // Array Of  Cliente_CLIENTEIBGE():New()
Return

WSMETHOD CLONE WSCLIENT Cliente_ArrayOfClienteIBGE
	Local oClone := Cliente_ArrayOfClienteIBGE():NEW()
	oClone:oDWSClienteIBGE := NIL
	If ::oDWSClienteIBGE <> NIL 
		oClone:oDWSClienteIBGE := {}
		aEval( ::oDWSClienteIBGE , { |x| aadd( oClone:oDWSClienteIBGE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT Cliente_ArrayOfClienteIBGE
	Local cSoap := ""
	aEval( ::oDWSClienteIBGE , {|x| cSoap := cSoap  +  WSSoapValue("ClienteIBGE", x , x , "ClienteIBGE", .F. , .F., 0 , NIL, .F.,.F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Cliente_ArrayOfClienteIBGE
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLIENTEIBGE","ClienteIBGE",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oDWSClienteIBGE , Cliente_ClienteIBGE():New() )
			::oDWSClienteIBGE[len(::oDWSClienteIBGE)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfClienteEnderecoCompleto

WSSTRUCT Cliente_ArrayOfClienteEnderecoCompleto
	WSDATA   oDWSClienteEnderecoCompleto AS Cliente_ClienteEnderecoCompleto OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Cliente_ArrayOfClienteEnderecoCompleto
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Cliente_ArrayOfClienteEnderecoCompleto
	::oDWSClienteEnderecoCompleto := {} // Array Of  Cliente_CLIENTEENDERECOCOMPLETO():New()
Return

WSMETHOD CLONE WSCLIENT Cliente_ArrayOfClienteEnderecoCompleto
	Local oClone := Cliente_ArrayOfClienteEnderecoCompleto():NEW()
	oClone:oDWSClienteEnderecoCompleto := NIL
	If ::oDWSClienteEnderecoCompleto <> NIL 
		oClone:oDWSClienteEnderecoCompleto := {}
		aEval( ::oDWSClienteEnderecoCompleto , { |x| aadd( oClone:oDWSClienteEnderecoCompleto , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT Cliente_ArrayOfClienteEnderecoCompleto
	Local cSoap := ""
	aEval( ::oDWSClienteEnderecoCompleto , {|x| cSoap := cSoap  +  WSSoapValue("ClienteEnderecoCompleto", x , x , "ClienteEnderecoCompleto", .F. , .F., 0 , NIL, .F.,.F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Cliente_ArrayOfClienteEnderecoCompleto
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLIENTEENDERECOCOMPLETO","ClienteEnderecoCompleto",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oDWSClienteEnderecoCompleto , Cliente_ClienteEnderecoCompleto():New() )
			::oDWSClienteEnderecoCompleto[len(::oDWSClienteEnderecoCompleto)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ClienteCidadeEstado

WSSTRUCT Cliente_ClienteCidadeEstado
	WSDATA   cCodigo                   AS string OPTIONAL
	WSDATA   cNome                     AS string OPTIONAL
	WSDATA   cDDD                      AS string OPTIONAL
	WSDATA   cTelefone                 AS string OPTIONAL
	WSDATA   cLatitude                 AS string OPTIONAL
	WSDATA   cLongitude                AS string OPTIONAL
	WSDATA   cClassificacao            AS string OPTIONAL
	WSDATA   cHorarioInicioAtendimento AS string OPTIONAL
	WSDATA   cHorarioFimAtendimento    AS string OPTIONAL
	WSDATA   cMunucipio                AS string OPTIONAL
	WSDATA   cUF                       AS string OPTIONAL
	WSDATA   cStatus                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Cliente_ClienteCidadeEstado
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Cliente_ClienteCidadeEstado
Return

WSMETHOD CLONE WSCLIENT Cliente_ClienteCidadeEstado
	Local oClone := Cliente_ClienteCidadeEstado():NEW()
	oClone:cCodigo              := ::cCodigo
	oClone:cNome                := ::cNome
	oClone:cDDD                 := ::cDDD
	oClone:cTelefone            := ::cTelefone
	oClone:cLatitude            := ::cLatitude
	oClone:cLongitude           := ::cLongitude
	oClone:cClassificacao       := ::cClassificacao
	oClone:cHorarioInicioAtendimento := ::cHorarioInicioAtendimento
	oClone:cHorarioFimAtendimento := ::cHorarioFimAtendimento
	oClone:cMunucipio           := ::cMunucipio
	oClone:cUF                  := ::cUF
	oClone:cStatus              := ::cStatus
Return oClone

WSMETHOD SOAPSEND WSCLIENT Cliente_ClienteCidadeEstado
	Local cSoap := ""
	cSoap += WSSoapValue("Codigo", ::cCodigo, ::cCodigo , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Nome", ::cNome, ::cNome , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DDD", ::cDDD, ::cDDD , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Telefone", ::cTelefone, ::cTelefone , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Latitude", ::cLatitude, ::cLatitude , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Longitude", ::cLongitude, ::cLongitude , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Classificacao", ::cClassificacao, ::cClassificacao , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("HorarioInicioAtendimento", ::cHorarioInicioAtendimento, ::cHorarioInicioAtendimento , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("HorarioFimAtendimento", ::cHorarioFimAtendimento, ::cHorarioFimAtendimento , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Munucipio", ::cMunucipio, ::cMunucipio , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("UF", ::cUF, ::cUF , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Status", ::cStatus, ::cStatus , "string", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Cliente_ClienteCidadeEstado
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCodigo            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNome              :=  WSAdvValue( oResponse,"_NOME","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDDD               :=  WSAdvValue( oResponse,"_DDD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTelefone          :=  WSAdvValue( oResponse,"_TELEFONE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cLatitude          :=  WSAdvValue( oResponse,"_LATITUDE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cLongitude         :=  WSAdvValue( oResponse,"_LONGITUDE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cClassificacao     :=  WSAdvValue( oResponse,"_CLASSIFICACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cHorarioInicioAtendimento :=  WSAdvValue( oResponse,"_HORARIOINICIOATENDIMENTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cHorarioFimAtendimento :=  WSAdvValue( oResponse,"_HORARIOFIMATENDIMENTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMunucipio         :=  WSAdvValue( oResponse,"_MUNUCIPIO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUF                :=  WSAdvValue( oResponse,"_UF","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cStatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClienteIBGE

WSSTRUCT Cliente_ClienteIBGE
	WSDATA   cCodigo                   AS string OPTIONAL
	WSDATA   cNome                     AS string OPTIONAL
	WSDATA   cDDD                      AS string OPTIONAL
	WSDATA   cTelefone                 AS string OPTIONAL
	WSDATA   cLatitude                 AS string OPTIONAL
	WSDATA   cLongitude                AS string OPTIONAL
	WSDATA   cClassificacao            AS string OPTIONAL
	WSDATA   cHorarioInicioAtendimento AS string OPTIONAL
	WSDATA   cHorarioFimAtendimento    AS string OPTIONAL
	WSDATA   cCodigoIBGE               AS string OPTIONAL
	WSDATA   cStatus                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Cliente_ClienteIBGE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Cliente_ClienteIBGE
Return

WSMETHOD CLONE WSCLIENT Cliente_ClienteIBGE
	Local oClone := Cliente_ClienteIBGE():NEW()
	oClone:cCodigo              := ::cCodigo
	oClone:cNome                := ::cNome
	oClone:cDDD                 := ::cDDD
	oClone:cTelefone            := ::cTelefone
	oClone:cLatitude            := ::cLatitude
	oClone:cLongitude           := ::cLongitude
	oClone:cClassificacao       := ::cClassificacao
	oClone:cHorarioInicioAtendimento := ::cHorarioInicioAtendimento
	oClone:cHorarioFimAtendimento := ::cHorarioFimAtendimento
	oClone:cCodigoIBGE          := ::cCodigoIBGE
	oClone:cStatus              := ::cStatus
Return oClone

WSMETHOD SOAPSEND WSCLIENT Cliente_ClienteIBGE
	Local cSoap := ""
	cSoap += WSSoapValue("Codigo", ::cCodigo, ::cCodigo , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Nome", ::cNome, ::cNome , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DDD", ::cDDD, ::cDDD , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Telefone", ::cTelefone, ::cTelefone , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Latitude", ::cLatitude, ::cLatitude , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Longitude", ::cLongitude, ::cLongitude , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Classificacao", ::cClassificacao, ::cClassificacao , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("HorarioInicioAtendimento", ::cHorarioInicioAtendimento, ::cHorarioInicioAtendimento , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("HorarioFimAtendimento", ::cHorarioFimAtendimento, ::cHorarioFimAtendimento , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CodigoIBGE", ::cCodigoIBGE, ::cCodigoIBGE , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Status", ::cStatus, ::cStatus , "string", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Cliente_ClienteIBGE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCodigo            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNome              :=  WSAdvValue( oResponse,"_NOME","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDDD               :=  WSAdvValue( oResponse,"_DDD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTelefone          :=  WSAdvValue( oResponse,"_TELEFONE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cLatitude          :=  WSAdvValue( oResponse,"_LATITUDE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cLongitude         :=  WSAdvValue( oResponse,"_LONGITUDE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cClassificacao     :=  WSAdvValue( oResponse,"_CLASSIFICACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cHorarioInicioAtendimento :=  WSAdvValue( oResponse,"_HORARIOINICIOATENDIMENTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cHorarioFimAtendimento :=  WSAdvValue( oResponse,"_HORARIOFIMATENDIMENTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCodigoIBGE        :=  WSAdvValue( oResponse,"_CODIGOIBGE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cStatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClienteEnderecoCompleto

WSSTRUCT Cliente_ClienteEnderecoCompleto
	WSDATA   cCodigo                   AS string OPTIONAL
	WSDATA   cNome                     AS string OPTIONAL
	WSDATA   cDDD                      AS string OPTIONAL
	WSDATA   cTelefone                 AS string OPTIONAL
	WSDATA   cClassificacao            AS string OPTIONAL
	WSDATA   cHorarioInicioAtendimento AS string OPTIONAL
	WSDATA   cHorarioFimAtendimento    AS string OPTIONAL
	WSDATA   cEnderecoCompleto         AS string OPTIONAL
	WSDATA   cCEP                      AS string OPTIONAL
	WSDATA   cStatus                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Cliente_ClienteEnderecoCompleto
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Cliente_ClienteEnderecoCompleto
Return

WSMETHOD CLONE WSCLIENT Cliente_ClienteEnderecoCompleto
	Local oClone := Cliente_ClienteEnderecoCompleto():NEW()
	oClone:cCodigo              := ::cCodigo
	oClone:cNome                := ::cNome
	oClone:cDDD                 := ::cDDD
	oClone:cTelefone            := ::cTelefone
	oClone:cClassificacao       := ::cClassificacao
	oClone:cHorarioInicioAtendimento := ::cHorarioInicioAtendimento
	oClone:cHorarioFimAtendimento := ::cHorarioFimAtendimento
	oClone:cEnderecoCompleto    := ::cEnderecoCompleto
	oClone:cCEP                 := ::cCEP
	oClone:cStatus              := ::cStatus
Return oClone

WSMETHOD SOAPSEND WSCLIENT Cliente_ClienteEnderecoCompleto
	Local cSoap := ""
	cSoap += WSSoapValue("Codigo", ::cCodigo, ::cCodigo , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Nome", ::cNome, ::cNome , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DDD", ::cDDD, ::cDDD , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Telefone", ::cTelefone, ::cTelefone , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Classificacao", ::cClassificacao, ::cClassificacao , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("HorarioInicioAtendimento", ::cHorarioInicioAtendimento, ::cHorarioInicioAtendimento , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("HorarioFimAtendimento", ::cHorarioFimAtendimento, ::cHorarioFimAtendimento , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("EnderecoCompleto", ::cEnderecoCompleto, ::cEnderecoCompleto , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CEP", ::cCEP, ::cCEP , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Status", ::cStatus, ::cStatus , "string", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Cliente_ClienteEnderecoCompleto
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCodigo            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNome              :=  WSAdvValue( oResponse,"_NOME","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDDD               :=  WSAdvValue( oResponse,"_DDD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTelefone          :=  WSAdvValue( oResponse,"_TELEFONE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cClassificacao     :=  WSAdvValue( oResponse,"_CLASSIFICACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cHorarioInicioAtendimento :=  WSAdvValue( oResponse,"_HORARIOINICIOATENDIMENTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cHorarioFimAtendimento :=  WSAdvValue( oResponse,"_HORARIOFIMATENDIMENTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cEnderecoCompleto  :=  WSAdvValue( oResponse,"_ENDERECOCOMPLETO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCEP               :=  WSAdvValue( oResponse,"_CEP","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cStatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return


