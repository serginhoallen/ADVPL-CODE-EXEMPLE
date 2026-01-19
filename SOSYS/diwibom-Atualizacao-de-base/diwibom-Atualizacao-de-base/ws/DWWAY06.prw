#INCLUDE "protheus.ch"
#INCLUDE "apwebsrv.ch"

/* ===============================================================================
WSDL Location    http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx?WSDL
Gerado em        08/21/19 14:17:38
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _BJZSBBJ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSRoteirizacao
------------------------------------------------------------------------------- */

WSCLIENT WSRoteirizacao

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ImportarRoteirizacaoComVeiculos
	WSMETHOD BuscarStatusRoteirizacao
	WSMETHOD BuscarStatusEntregasV2
	WSMETHOD BuscarStatusEntregas
	WSMETHOD BuscarRoteirizacao
	WSMETHOD ExcluirRoteirizacao

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cEmail                    AS string
	WSDATA   cSenha                    AS string
	WSDATA   oWSRoteirizacao           AS Roteirizacao_RoteirizacaoComVeiculo
	WSDATA   oWSImportarRoteirizacaoComVeiculosResult AS Roteirizacao_RetornoRoteirizacao
	WSDATA   nCodigoRoteirizacao       AS int
	WSDATA   oWSBuscarStatusRoteirizacaoResult AS Roteirizacao_RetornoBuscarStatusRoteirizacao
	WSDATA   oWSBuscarStatusEntregasV2Result AS Roteirizacao_StatusEntrega
	WSDATA   cData                     AS dateTime
	WSDATA   cNomeVeiculo              AS string
	WSDATA   oWSBuscarStatusEntregasResult AS Roteirizacao_StatusEntrega
	WSDATA   oWSBuscarRoteirizacaoResult AS Roteirizacao_RetornoBuscarRoteirizacao
	WSDATA   cExcluirRoteirizacaoResult AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSRoteirizacao
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20180425 NG] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSRoteirizacao
	::oWSRoteirizacao    := Roteirizacao_ROTEIRIZACAOCOMVEICULO():New()
	::oWSImportarRoteirizacaoComVeiculosResult := Roteirizacao_RETORNOROTEIRIZACAO():New()
	::oWSBuscarStatusRoteirizacaoResult := Roteirizacao_RETORNOBUSCARSTATUSROTEIRIZACAO():New()
	::oWSBuscarStatusEntregasV2Result := Roteirizacao_STATUSENTREGA():New()
	::oWSBuscarStatusEntregasResult := Roteirizacao_STATUSENTREGA():New()
	::oWSBuscarRoteirizacaoResult := Roteirizacao_RETORNOBUSCARROTEIRIZACAO():New()
Return

WSMETHOD RESET WSCLIENT WSRoteirizacao
	::cEmail             := NIL 
	::cSenha             := NIL 
	::oWSRoteirizacao    := NIL 
	::oWSImportarRoteirizacaoComVeiculosResult := NIL 
	::nCodigoRoteirizacao := NIL 
	::oWSBuscarStatusRoteirizacaoResult := NIL 
	::oWSBuscarStatusEntregasV2Result := NIL 
	::cData              := NIL 
	::cNomeVeiculo       := NIL 
	::oWSBuscarStatusEntregasResult := NIL 
	::oWSBuscarRoteirizacaoResult := NIL 
	::cExcluirRoteirizacaoResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSRoteirizacao
Local oClone := WSRoteirizacao():New()
	oClone:_URL          := ::_URL 
	oClone:cEmail        := ::cEmail
	oClone:cSenha        := ::cSenha
	oClone:oWSRoteirizacao :=  IIF(::oWSRoteirizacao = NIL , NIL ,::oWSRoteirizacao:Clone() )
	oClone:oWSImportarRoteirizacaoComVeiculosResult :=  IIF(::oWSImportarRoteirizacaoComVeiculosResult = NIL , NIL ,::oWSImportarRoteirizacaoComVeiculosResult:Clone() )
	oClone:nCodigoRoteirizacao := ::nCodigoRoteirizacao
	oClone:oWSBuscarStatusRoteirizacaoResult :=  IIF(::oWSBuscarStatusRoteirizacaoResult = NIL , NIL ,::oWSBuscarStatusRoteirizacaoResult:Clone() )
	oClone:oWSBuscarStatusEntregasV2Result :=  IIF(::oWSBuscarStatusEntregasV2Result = NIL , NIL ,::oWSBuscarStatusEntregasV2Result:Clone() )
	oClone:cData         := ::cData
	oClone:cNomeVeiculo  := ::cNomeVeiculo
	oClone:oWSBuscarStatusEntregasResult :=  IIF(::oWSBuscarStatusEntregasResult = NIL , NIL ,::oWSBuscarStatusEntregasResult:Clone() )
	oClone:oWSBuscarRoteirizacaoResult :=  IIF(::oWSBuscarRoteirizacaoResult = NIL , NIL ,::oWSBuscarRoteirizacaoResult:Clone() )
	oClone:cExcluirRoteirizacaoResult := ::cExcluirRoteirizacaoResult
Return oClone

// WSDL Method ImportarRoteirizacaoComVeiculos of Service WSRoteirizacao

WSMETHOD ImportarRoteirizacaoComVeiculos WSSEND cEmail,cSenha,oWSRoteirizacao WSRECEIVE oWSImportarRoteirizacaoComVeiculosResult WSCLIENT WSRoteirizacao
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ImportarRoteirizacaoComVeiculos xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Roteirizacao", ::oWSRoteirizacao, oWSRoteirizacao , "RoteirizacaoComVeiculo", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</ImportarRoteirizacaoComVeiculos>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx/ImportarRoteirizacaoComVeiculos",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx")

::Init()
::oWSImportarRoteirizacaoComVeiculosResult:SoapRecv( WSAdvValue( oXmlRet,"_IMPORTARROTEIRIZACAOCOMVEICULOSRESPONSE:_IMPORTARROTEIRIZACAOCOMVEICULOSRESULT","RetornoRoteirizacao",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method BuscarStatusRoteirizacao of Service WSRoteirizacao

WSMETHOD BuscarStatusRoteirizacao WSSEND cEmail,cSenha,nCodigoRoteirizacao WSRECEIVE oWSBuscarStatusRoteirizacaoResult WSCLIENT WSRoteirizacao
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<BuscarStatusRoteirizacao xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("CodigoRoteirizacao", ::nCodigoRoteirizacao, nCodigoRoteirizacao , "int", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</BuscarStatusRoteirizacao>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx/BuscarStatusRoteirizacao",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx")

::Init()
::oWSBuscarStatusRoteirizacaoResult:SoapRecv( WSAdvValue( oXmlRet,"_BUSCARSTATUSROTEIRIZACAORESPONSE:_BUSCARSTATUSROTEIRIZACAORESULT","RetornoBuscarStatusRoteirizacao",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method BuscarStatusEntregasV2 of Service WSRoteirizacao

WSMETHOD BuscarStatusEntregasV2 WSSEND cEmail,cSenha,nCodigoRoteirizacao WSRECEIVE oWSBuscarStatusEntregasV2Result WSCLIENT WSRoteirizacao
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<BuscarStatusEntregasV2 xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("CodigoRoteirizacao", ::nCodigoRoteirizacao, nCodigoRoteirizacao , "int", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</BuscarStatusEntregasV2>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx/BuscarStatusEntregasV2",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx")

::Init()
::oWSBuscarStatusEntregasV2Result:SoapRecv( WSAdvValue( oXmlRet,"_BUSCARSTATUSENTREGASV2RESPONSE:_BUSCARSTATUSENTREGASV2RESULT","StatusEntrega",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method BuscarStatusEntregas of Service WSRoteirizacao

WSMETHOD BuscarStatusEntregas WSSEND cEmail,cSenha,cData,cNomeVeiculo WSRECEIVE oWSBuscarStatusEntregasResult WSCLIENT WSRoteirizacao
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<BuscarStatusEntregas xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Data", ::cData, cData , "dateTime", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("NomeVeiculo", ::cNomeVeiculo, cNomeVeiculo , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</BuscarStatusEntregas>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx/BuscarStatusEntregas",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx")

::Init()
::oWSBuscarStatusEntregasResult:SoapRecv( WSAdvValue( oXmlRet,"_BUSCARSTATUSENTREGASRESPONSE:_BUSCARSTATUSENTREGASRESULT","StatusEntrega",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method BuscarRoteirizacao of Service WSRoteirizacao

WSMETHOD BuscarRoteirizacao WSSEND cEmail,cSenha,nCodigoRoteirizacao WSRECEIVE oWSBuscarRoteirizacaoResult WSCLIENT WSRoteirizacao
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<BuscarRoteirizacao xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("CodigoRoteirizacao", ::nCodigoRoteirizacao, nCodigoRoteirizacao , "int", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</BuscarRoteirizacao>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx/BuscarRoteirizacao",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx")

::Init()
::oWSBuscarRoteirizacaoResult:SoapRecv( WSAdvValue( oXmlRet,"_BUSCARROTEIRIZACAORESPONSE:_BUSCARROTEIRIZACAORESULT","RetornoBuscarRoteirizacao",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ExcluirRoteirizacao of Service WSRoteirizacao

WSMETHOD ExcluirRoteirizacao WSSEND cEmail,cSenha,nCodigoRoteirizacao WSRECEIVE cExcluirRoteirizacaoResult WSCLIENT WSRoteirizacao
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ExcluirRoteirizacao xmlns="http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx">'
cSoap += WSSoapValue("Email", ::cEmail, cEmail , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("Senha", ::cSenha, cSenha , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("CodigoRoteirizacao", ::nCodigoRoteirizacao, nCodigoRoteirizacao , "int", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</ExcluirRoteirizacao>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx/ExcluirRoteirizacao",; 
	"DOCUMENT","http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx",,,; 
	"http://restrito.waydatasolution.com.br:8403/WSCliente/Roteirizacao.asmx")

::Init()
::cExcluirRoteirizacaoResult :=  WSAdvValue( oXmlRet,"_EXCLUIRROTEIRIZACAORESPONSE:_EXCLUIRROTEIRIZACAORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure RetornoRoteirizacao

WSSTRUCT Roteirizacao_RetornoRoteirizacao
	WSDATA   cstatus                   AS string OPTIONAL
	WSDATA   nCodigoRoteirizacao       AS int
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_RetornoRoteirizacao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_RetornoRoteirizacao
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_RetornoRoteirizacao
	Local oClone := Roteirizacao_RetornoRoteirizacao():NEW()
	oClone:cstatus              := ::cstatus
	oClone:nCodigoRoteirizacao  := ::nCodigoRoteirizacao
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_RetornoRoteirizacao
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cstatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nCodigoRoteirizacao :=  WSAdvValue( oResponse,"_CODIGOROTEIRIZACAO","int",NIL,"Property nCodigoRoteirizacao as s:int on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure RetornoBuscarStatusRoteirizacao

WSSTRUCT Roteirizacao_RetornoBuscarStatusRoteirizacao
	WSDATA   cstatus                   AS string OPTIONAL
	WSDATA   oWSStatusVeiculos         AS Roteirizacao_ArrayOfStatusVeiculo OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_RetornoBuscarStatusRoteirizacao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_RetornoBuscarStatusRoteirizacao
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_RetornoBuscarStatusRoteirizacao
	Local oClone := Roteirizacao_RetornoBuscarStatusRoteirizacao():NEW()
	oClone:cstatus              := ::cstatus
	oClone:oWSStatusVeiculos    := IIF(::oWSStatusVeiculos = NIL , NIL , ::oWSStatusVeiculos:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_RetornoBuscarStatusRoteirizacao
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cstatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_STATUSVEICULOS","ArrayOfStatusVeiculo",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSStatusVeiculos := Roteirizacao_ArrayOfStatusVeiculo():New()
		::oWSStatusVeiculos:SoapRecv(oNode2)
	EndIf
Return

// WSDL Data Structure StatusEntrega

WSSTRUCT Roteirizacao_StatusEntrega
	WSDATA   cStatus                   AS string OPTIONAL
	WSDATA   oWSListaDeEntregas        AS Roteirizacao_ArrayOfEntrega OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_StatusEntrega
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_StatusEntrega
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_StatusEntrega
	Local oClone := Roteirizacao_StatusEntrega():NEW()
	oClone:cStatus              := ::cStatus
	oClone:oWSListaDeEntregas   := IIF(::oWSListaDeEntregas = NIL , NIL , ::oWSListaDeEntregas:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_StatusEntrega
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cStatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_LISTADEENTREGAS","ArrayOfEntrega",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSListaDeEntregas := Roteirizacao_ArrayOfEntrega():New()
		::oWSListaDeEntregas:SoapRecv(oNode2)
	EndIf
Return

// WSDL Data Structure RetornoBuscarRoteirizacao

WSSTRUCT Roteirizacao_RetornoBuscarRoteirizacao
	WSDATA   cstatus                   AS string OPTIONAL
	WSDATA   oWSRoteirizacao           AS Roteirizacao_RoteirizacaoComVeiculo
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_RetornoBuscarRoteirizacao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_RetornoBuscarRoteirizacao
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_RetornoBuscarRoteirizacao
	Local oClone := Roteirizacao_RetornoBuscarRoteirizacao():NEW()
	oClone:cstatus              := ::cstatus
	oClone:oWSRoteirizacao      := IIF(::oWSRoteirizacao = NIL , NIL , ::oWSRoteirizacao:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_RetornoBuscarRoteirizacao
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cstatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_ROTEIRIZACAO","RoteirizacaoComVeiculo",NIL,"Property oWSRoteirizacao as tns:RoteirizacaoComVeiculo on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSRoteirizacao := Roteirizacao_RoteirizacaoComVeiculo():New()
		::oWSRoteirizacao:SoapRecv(oNode2)
	EndIf
Return

// WSDL Data Structure ArrayOfStatusVeiculo

WSSTRUCT Roteirizacao_ArrayOfStatusVeiculo
	WSDATA   oWSStatusVeiculo          AS Roteirizacao_StatusVeiculo OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_ArrayOfStatusVeiculo
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_ArrayOfStatusVeiculo
	::oWSStatusVeiculo     := {} // Array Of  Roteirizacao_STATUSVEICULO():New()
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_ArrayOfStatusVeiculo
	Local oClone := Roteirizacao_ArrayOfStatusVeiculo():NEW()
	oClone:oWSStatusVeiculo := NIL
	If ::oWSStatusVeiculo <> NIL 
		oClone:oWSStatusVeiculo := {}
		aEval( ::oWSStatusVeiculo , { |x| aadd( oClone:oWSStatusVeiculo , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_ArrayOfStatusVeiculo
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STATUSVEICULO","StatusVeiculo",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSStatusVeiculo , Roteirizacao_StatusVeiculo():New() )
			::oWSStatusVeiculo[len(::oWSStatusVeiculo)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfEntrega

WSSTRUCT Roteirizacao_ArrayOfEntrega
	WSDATA   oWSEntrega                AS Roteirizacao_Entrega OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_ArrayOfEntrega
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_ArrayOfEntrega
	::oWSEntrega           := {} // Array Of  Roteirizacao_ENTREGA():New()
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_ArrayOfEntrega
	Local oClone := Roteirizacao_ArrayOfEntrega():NEW()
	oClone:oWSEntrega := NIL
	If ::oWSEntrega <> NIL 
		oClone:oWSEntrega := {}
		aEval( ::oWSEntrega , { |x| aadd( oClone:oWSEntrega , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_ArrayOfEntrega
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_ENTREGA","Entrega",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSEntrega , Roteirizacao_Entrega():New() )
			::oWSEntrega[len(::oWSEntrega)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure RoteirizacaoComVeiculo

WSSTRUCT Roteirizacao_RoteirizacaoComVeiculo
	WSDATA   cNomeRoteirizacao         AS string OPTIONAL
	WSDATA   cDataInicial              AS dateTime
	WSDATA   cDataFinal                AS dateTime
	WSDATA   nCodigoClientePontoPartina AS long
	WSDATA   nCodigoRoteirizacao       AS int
	WSDATA   lFlagCustoFrete           AS boolean
	WSDATA   oWSListaClientesVeiculos  AS Roteirizacao_ArrayOfClientesVeiculos OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_RoteirizacaoComVeiculo
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_RoteirizacaoComVeiculo
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_RoteirizacaoComVeiculo
	Local oClone := Roteirizacao_RoteirizacaoComVeiculo():NEW()
	oClone:cNomeRoteirizacao    := ::cNomeRoteirizacao
	oClone:cDataInicial         := ::cDataInicial
	oClone:cDataFinal           := ::cDataFinal
	oClone:nCodigoClientePontoPartina := ::nCodigoClientePontoPartina
	oClone:nCodigoRoteirizacao  := ::nCodigoRoteirizacao
	oClone:lFlagCustoFrete      := ::lFlagCustoFrete
	oClone:oWSListaClientesVeiculos := IIF(::oWSListaClientesVeiculos = NIL , NIL , ::oWSListaClientesVeiculos:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT Roteirizacao_RoteirizacaoComVeiculo
	Local cSoap := ""
	cSoap += WSSoapValue("NomeRoteirizacao", ::cNomeRoteirizacao, ::cNomeRoteirizacao , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DataInicial", ::cDataInicial, ::cDataInicial , "dateTime", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("DataFinal", ::cDataFinal, ::cDataFinal , "dateTime", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CodigoClientePontoPartina", ::nCodigoClientePontoPartina, ::nCodigoClientePontoPartina , "long", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CodigoRoteirizacao", ::nCodigoRoteirizacao, ::nCodigoRoteirizacao , "int", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("FlagCustoFrete", ::lFlagCustoFrete, ::lFlagCustoFrete , "boolean", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ListaClientesVeiculos", ::oWSListaClientesVeiculos, ::oWSListaClientesVeiculos , "ArrayOfClientesVeiculos", .F. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_RoteirizacaoComVeiculo
	Local oNode7
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cNomeRoteirizacao  :=  WSAdvValue( oResponse,"_NOMEROTEIRIZACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDataInicial       :=  WSAdvValue( oResponse,"_DATAINICIAL","dateTime",NIL,"Property cDataInicial as s:dateTime on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cDataFinal         :=  WSAdvValue( oResponse,"_DATAFINAL","dateTime",NIL,"Property cDataFinal as s:dateTime on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nCodigoClientePontoPartina :=  WSAdvValue( oResponse,"_CODIGOCLIENTEPONTOPARTINA","long",NIL,"Property nCodigoClientePontoPartina as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nCodigoRoteirizacao :=  WSAdvValue( oResponse,"_CODIGOROTEIRIZACAO","int",NIL,"Property nCodigoRoteirizacao as s:int on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::lFlagCustoFrete    :=  WSAdvValue( oResponse,"_FLAGCUSTOFRETE","boolean",NIL,"Property lFlagCustoFrete as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
	oNode7 :=  WSAdvValue( oResponse,"_LISTACLIENTESVEICULOS","ArrayOfClientesVeiculos",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode7 != NIL
		::oWSListaClientesVeiculos := Roteirizacao_ArrayOfClientesVeiculos():New()
		::oWSListaClientesVeiculos:SoapRecv(oNode7)
	EndIf
Return

// WSDL Data Structure StatusVeiculo

WSSTRUCT Roteirizacao_StatusVeiculo
	WSDATA   cNomeVeiculo              AS string OPTIONAL
	WSDATA   cStatusProcessamento      AS string OPTIONAL
	WSDATA   nCustoRota                AS decimal
	WSDATA   nTotalFrete               AS decimal
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_StatusVeiculo
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_StatusVeiculo
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_StatusVeiculo
	Local oClone := Roteirizacao_StatusVeiculo():NEW()
	oClone:cNomeVeiculo         := ::cNomeVeiculo
	oClone:cStatusProcessamento := ::cStatusProcessamento
	oClone:nCustoRota           := ::nCustoRota
	oClone:nTotalFrete          := ::nTotalFrete
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_StatusVeiculo
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cNomeVeiculo       :=  WSAdvValue( oResponse,"_NOMEVEICULO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cStatusProcessamento :=  WSAdvValue( oResponse,"_STATUSPROCESSAMENTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nCustoRota         :=  WSAdvValue( oResponse,"_CUSTOROTA","decimal",NIL,"Property nCustoRota as s:decimal on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTotalFrete        :=  WSAdvValue( oResponse,"_TOTALFRETE","decimal",NIL,"Property nTotalFrete as s:decimal on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure Entrega

WSSTRUCT Roteirizacao_Entrega
	WSDATA   cNomeVeiculo              AS string OPTIONAL
	WSDATA   nCodigoCliente            AS long
	WSDATA   cNomeCliente              AS string OPTIONAL
	WSDATA   oWSListaDePedidos         AS Roteirizacao_ArrayOfPedido OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_Entrega
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_Entrega
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_Entrega
	Local oClone := Roteirizacao_Entrega():NEW()
	oClone:cNomeVeiculo         := ::cNomeVeiculo
	oClone:nCodigoCliente       := ::nCodigoCliente
	oClone:cNomeCliente         := ::cNomeCliente
	oClone:oWSListaDePedidos    := IIF(::oWSListaDePedidos = NIL , NIL , ::oWSListaDePedidos:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_Entrega
	Local oNode4
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cNomeVeiculo       :=  WSAdvValue( oResponse,"_NOMEVEICULO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nCodigoCliente     :=  WSAdvValue( oResponse,"_CODIGOCLIENTE","long",NIL,"Property nCodigoCliente as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cNomeCliente       :=  WSAdvValue( oResponse,"_NOMECLIENTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode4 :=  WSAdvValue( oResponse,"_LISTADEPEDIDOS","ArrayOfPedido",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode4 != NIL
		::oWSListaDePedidos := Roteirizacao_ArrayOfPedido():New()
		::oWSListaDePedidos:SoapRecv(oNode4)
	EndIf
Return

// WSDL Data Structure ArrayOfClientesVeiculos

WSSTRUCT Roteirizacao_ArrayOfClientesVeiculos
	WSDATA   oWSClientesVeiculos       AS Roteirizacao_ClientesVeiculos OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_ArrayOfClientesVeiculos
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_ArrayOfClientesVeiculos
	::oWSClientesVeiculos  := {} // Array Of  Roteirizacao_CLIENTESVEICULOS():New()
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_ArrayOfClientesVeiculos
	Local oClone := Roteirizacao_ArrayOfClientesVeiculos():NEW()
	oClone:oWSClientesVeiculos := NIL
	If ::oWSClientesVeiculos <> NIL 
		oClone:oWSClientesVeiculos := {}
		aEval( ::oWSClientesVeiculos , { |x| aadd( oClone:oWSClientesVeiculos , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT Roteirizacao_ArrayOfClientesVeiculos
	Local cSoap := ""
	aEval( ::oWSClientesVeiculos , {|x| cSoap := cSoap  +  WSSoapValue("ClientesVeiculos", x , x , "ClientesVeiculos", .F. , .F., 0 , NIL, .F.,.F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_ArrayOfClientesVeiculos
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLIENTESVEICULOS","ClientesVeiculos",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSClientesVeiculos , Roteirizacao_ClientesVeiculos():New() )
			::oWSClientesVeiculos[len(::oWSClientesVeiculos)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfPedido

WSSTRUCT Roteirizacao_ArrayOfPedido
	WSDATA   oWSPedido                 AS Roteirizacao_Pedido OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_ArrayOfPedido
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_ArrayOfPedido
	::oWSPedido            := {} // Array Of  Roteirizacao_PEDIDO():New()
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_ArrayOfPedido
	Local oClone := Roteirizacao_ArrayOfPedido():NEW()
	oClone:oWSPedido := NIL
	If ::oWSPedido <> NIL 
		oClone:oWSPedido := {}
		aEval( ::oWSPedido , { |x| aadd( oClone:oWSPedido , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_ArrayOfPedido
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_PEDIDO","Pedido",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSPedido , Roteirizacao_Pedido():New() )
			::oWSPedido[len(::oWSPedido)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ClientesVeiculos

WSSTRUCT Roteirizacao_ClientesVeiculos
	WSDATA   cNomeVeiculo              AS string OPTIONAL
	WSDATA   nCodigoCliente            AS long
	WSDATA   cCodigoPedido             AS string OPTIONAL
	WSDATA   nVolume                   AS decimal
	WSDATA   nPeso                     AS decimal
	WSDATA   nValor                    AS decimal
	WSDATA   nValorFrete               AS decimal
	WSDATA   nCodigoMotorista          AS int
	WSDATA   nCodigoVendedor           AS int
	WSDATA   nNotaFiscal               AS int
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_ClientesVeiculos
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_ClientesVeiculos
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_ClientesVeiculos
	Local oClone := Roteirizacao_ClientesVeiculos():NEW()
	oClone:cNomeVeiculo         := ::cNomeVeiculo
	oClone:nCodigoCliente       := ::nCodigoCliente
	oClone:cCodigoPedido        := ::cCodigoPedido
	oClone:nVolume              := ::nVolume
	oClone:nPeso                := ::nPeso
	oClone:nValor               := ::nValor
	oClone:nValorFrete          := ::nValorFrete
	oClone:nCodigoMotorista     := ::nCodigoMotorista
	oClone:nCodigoVendedor      := ::nCodigoVendedor
	oClone:nNotaFiscal          := ::nNotaFiscal
Return oClone

WSMETHOD SOAPSEND WSCLIENT Roteirizacao_ClientesVeiculos
	Local cSoap := ""
	cSoap += WSSoapValue("NomeVeiculo", ::cNomeVeiculo, ::cNomeVeiculo , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CodigoCliente", ::nCodigoCliente, ::nCodigoCliente , "long", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CodigoPedido", ::cCodigoPedido, ::cCodigoPedido , "string", .F. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Volume", ::nVolume, ::nVolume , "decimal", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Peso", ::nPeso, ::nPeso , "decimal", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("Valor", ::nValor, ::nValor , "decimal", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("ValorFrete", ::nValorFrete, ::nValorFrete , "decimal", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CodigoMotorista", ::nCodigoMotorista, ::nCodigoMotorista , "int", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("CodigoVendedor", ::nCodigoVendedor, ::nCodigoVendedor , "int", .T. , .F., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("NotaFiscal", ::nNotaFiscal, ::nNotaFiscal , "int", .T. , .F., 0 , NIL, .F.,.F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_ClientesVeiculos
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cNomeVeiculo       :=  WSAdvValue( oResponse,"_NOMEVEICULO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nCodigoCliente     :=  WSAdvValue( oResponse,"_CODIGOCLIENTE","long",NIL,"Property nCodigoCliente as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cCodigoPedido      :=  WSAdvValue( oResponse,"_CODIGOPEDIDO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nVolume            :=  WSAdvValue( oResponse,"_VOLUME","decimal",NIL,"Property nVolume as s:decimal on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nPeso              :=  WSAdvValue( oResponse,"_PESO","decimal",NIL,"Property nPeso as s:decimal on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nValor             :=  WSAdvValue( oResponse,"_VALOR","decimal",NIL,"Property nValor as s:decimal on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nValorFrete        :=  WSAdvValue( oResponse,"_VALORFRETE","decimal",NIL,"Property nValorFrete as s:decimal on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nCodigoMotorista   :=  WSAdvValue( oResponse,"_CODIGOMOTORISTA","int",NIL,"Property nCodigoMotorista as s:int on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nCodigoVendedor    :=  WSAdvValue( oResponse,"_CODIGOVENDEDOR","int",NIL,"Property nCodigoVendedor as s:int on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nNotaFiscal        :=  WSAdvValue( oResponse,"_NOTAFISCAL","int",NIL,"Property nNotaFiscal as s:int on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure Pedido

WSSTRUCT Roteirizacao_Pedido
	WSDATA   cCodigoPedido             AS string OPTIONAL
	WSDATA   cDataHoraMarcacao         AS dateTime
	WSDATA   cStatusEntrega            AS string OPTIONAL
	WSDATA   cObservaEntregadoMotorista AS string OPTIONAL
	WSDATA   nLatitude                 AS decimal
	WSDATA   nLongitude                AS decimal
	WSDATA   oWSLinksFotos             AS Roteirizacao_ArrayOfString OPTIONAL
	WSDATA   cNomeMotoristaMarcacao    AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_Pedido
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_Pedido
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_Pedido
	Local oClone := Roteirizacao_Pedido():NEW()
	oClone:cCodigoPedido        := ::cCodigoPedido
	oClone:cDataHoraMarcacao    := ::cDataHoraMarcacao
	oClone:cStatusEntrega       := ::cStatusEntrega
	oClone:cObservaEntregadoMotorista := ::cObservaEntregadoMotorista
	oClone:nLatitude            := ::nLatitude
	oClone:nLongitude           := ::nLongitude
	oClone:oWSLinksFotos        := IIF(::oWSLinksFotos = NIL , NIL , ::oWSLinksFotos:Clone() )
	oClone:cNomeMotoristaMarcacao := ::cNomeMotoristaMarcacao
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_Pedido
	Local oNode7
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCodigoPedido      :=  WSAdvValue( oResponse,"_CODIGOPEDIDO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDataHoraMarcacao  :=  WSAdvValue( oResponse,"_DATAHORAMARCACAO","dateTime",NIL,"Property cDataHoraMarcacao as s:dateTime on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cStatusEntrega     :=  WSAdvValue( oResponse,"_STATUSENTREGA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cObservaEntregadoMotorista :=  WSAdvValue( oResponse,"_OBSERVAENTREGADOMOTORISTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nLatitude          :=  WSAdvValue( oResponse,"_LATITUDE","decimal",NIL,"Property nLatitude as s:decimal on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nLongitude         :=  WSAdvValue( oResponse,"_LONGITUDE","decimal",NIL,"Property nLongitude as s:decimal on SOAP Response not found.",NIL,"N",NIL,NIL) 
	oNode7 :=  WSAdvValue( oResponse,"_LINKSFOTOS","ArrayOfString",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode7 != NIL
		::oWSLinksFotos := Roteirizacao_ArrayOfString():New()
		::oWSLinksFotos:SoapRecv(oNode7)
	EndIf
	::cNomeMotoristaMarcacao :=  WSAdvValue( oResponse,"_NOMEMOTORISTAMARCACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ArrayOfString

WSSTRUCT Roteirizacao_ArrayOfString
	WSDATA   cstring                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Roteirizacao_ArrayOfString
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Roteirizacao_ArrayOfString
	::cstring              := {} // Array Of  ""
Return

WSMETHOD CLONE WSCLIENT Roteirizacao_ArrayOfString
	Local oClone := Roteirizacao_ArrayOfString():NEW()
	oClone:cstring              := IIf(::cstring <> NIL , aClone(::cstring) , NIL )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Roteirizacao_ArrayOfString
	Local oNodes1 :=  WSAdvValue( oResponse,"_STRING","string",{},NIL,.T.,"S",NIL,"a") 
	::Init()
	If oResponse = NIL ; Return ; Endif 
	aEval(oNodes1 , { |x| aadd(::cstring ,  x:TEXT  ) } )
Return


