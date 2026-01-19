#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#include "TRSINCLUDE.ch"
#include 'totvs.ch'
static _oWSDL

CLASS WSBionexoBeanService   // 21/12/21
	// -- atributos para fazer conexao
	DATA   _URL                      AS String
	DATA   _HEADOUT                  AS String
	DATA   _COOKIES                  AS String
	DATA   clogin                    AS string
	DATA   cpassword                 AS string
	DATA   coperation                AS string
	DATA   cparameters               AS string
	DATA   cxml                      AS string
	DATA   creturn                   AS string
	DATA   cPathWS                   AS string
	DATA   lIsConnect				 AS Logical

	METHOD New() CONSTRUCTOR
	// -- metodo para requisitar cotacoes
	METHOD conecta()
	// -- metodo para Conectar ao BioAnexo
	METHOD request()
	// -- metodo para postar cotacoes
	METHOD post()
	// -- reset
	METHOD reset()
	// -- clone
	METHOD clone()
ENDCLASS


//-----------------------------------------------------------------
METHOD New() CLASS WSBionexoBeanService
	If !FindFunction("XMLCHILDEX")
		UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
	EndIf
	::reset()
Return Self

METHOD clone() CLASS WSBionexoBeanService
	oClone := WSBionexoBeanService():New()
	oClone:clogin       := ::clogin
	oClone:cpassword    := ::cpassword
	oClone:coperation   := ::coperation
	oClone:cparameters  := ::cparameters
	oClone:cxml         := ::cxml
	oClone:creturn      := ::creturn
	oClone:cPathWS      := ::cPathWS
Return oClone

METHOD reset() CLASS WSBionexoBeanService
	::clogin      := ""
	::cpassword   := ""
	::coperation  := ""
	::cparameters := ""
	::cxml        := ""
	::creturn     := ""
	::cPathWS     := "https://ws.bionexo.com.br/BionexoBean?wsdl"
	::lIsConnect  := .F.
Return .T.

// -- metodo para requisitar cotacoes
METHOD request() CLASS WSBionexoBeanService
	Local cError := ""
	Local cWarning := ""
	Local _cResposta := ""
	Local lAuxWs := .T.
	if  _oWsdl == NIL    // VARIAVEL STATIC do FONTE  - Assis 14/12/22
		::conecta()
		lAuxWs:= ::lIsConnect
	ENDIF
	//u_lfconout('METODO REQUEST')
	If !lAuxWs
		u_lfconout("Erro ao conectar WebService do Bionexo: " + _oWSDL:cError )
		Return .F.
	Endif
	//u_lfconout("cPathWS : "+::cPathWS)
	// -- Busca lista de operações disponíveis
	aOps := _oWSDL:ListOperations()
	//Varinfo('aOps',aOps)
	if len(aOps) <= 0
		u_lfconout("Lista de operações não encontrada.")
		u_lfconout("---->RETURN")
		Return .F.
	else
		// -- fazer login
		If _oWSDL:SetOperation( "request" )
			//u_lfconout('entrou no login')
			aSimple := _oWSDL:SimpleInput()

			nPos := aScan( aSimple, {|x| x[2] == "login" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::clogin )

			nPos := aScan( aSimple, {|x| x[2] == "password" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::cpassword )

			nPos := aScan( aSimple, {|x| x[2] == "operation" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::coperation )

			nPos := aScan( aSimple, {|x| x[2] == "parameters" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::cparameters )

			_oWSDL:SetWssHeader( 'xmlns:web="http://webservice.bionexo.com/"' )

			if !lAuxWs
				u_lfconout("Erro ao setar atributos para conexao" + _oWSDL:cError )
				u_lfconout("---->RETURN")
				Return .F.
			else

				cSoap :='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:web="http://webservice.bionexo.com/">'
				cSoap +='<soapenv:Header/>'
				cSoap +='<soapenv:Body>'
				cSoap +='  <web:request>'
				cSoap +='     <login>'+::clogin+'</login>'
				cSoap +='     <password>'+::cpassword+'</password>'
				cSoap +='     <operation>'+::coperation+'</operation>'
				cSoap +='     <parameters>'+::cparameters+'</parameters>'
				cSoap +='  </web:request>'
				cSoap +='</soapenv:Body>'
				cSoap +='</soapenv:Envelope>'
				//u_lfconout("cSoap : "+cSoap)
				lAuxWs := _oWSDL:SendSoapMsg(cSoap)
				//If !lAuxWs
				//	//u_lfconout("Erro ao executar método (doLogin): " + _oWSDL:cError )
				//	Return .F.
				//else
				//	alert("foi")
				//endif

				// -- faz parse no xml recebido
				oXml := XmlParser(_oWSDL:GetSoapResponse(), "_", @cError, @cWarning )
				if oXml <> nil
					_cResposta := oXml:_ENV_ENVELOPE:_ENV_BODY:_WEB_REQUESTRESPONSE:_RETURN
				endif
				::creturn := _cResposta
			endif
		EndIf
	endif
Return .T.

// -- metodo para postar cotacoes
METHOD post() CLASS WSBionexoBeanService
	Local cError := ""
	Local cWarning := ""
	local nTent:=0
	Local lAuxWs := .t.
	if  _oWsdl == NIL   // VARIAVEL STATIC do FONTE  - Assis 14/12/22
		::conecta()
		lAuxWs:=::lIsConnect
	ENDIF
	//u_lfconout('METODO post')
	If !lAuxWs
		u_lfconout("Erro ao conectar WebService do Bionexo: " + _oWSDL:cError )
		Return .F.
	Endif
	// -- Busca lista de operações disponíveis
	aOps := _oWSDL:ListOperations()
	if len(aOps) <= 0
		u_lfconout("Lista de operações não encontrada.")
		Return .F.
	else
		// -- fazer login
		If _oWSDL:SetOperation( "post" )

			aSimple := _oWSDL:SimpleInput()


			nPos := aScan( aSimple, {|x| x[2] == "login" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::clogin )

			nPos := aScan( aSimple, {|x| x[2] == "password" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::cpassword )

			nPos := aScan( aSimple, {|x| x[2] == "operation" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::coperation )

			nPos := aScan( aSimple, {|x| x[2] == "parameters" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::cparameters )

			//alert(::cxml)
			cAuxXml:= ::cxml

			::cxml := EncodeUTF8(::cxml)

			//alert(::cxml)

			if empty(::cXml)
				::cxml := cAuxXml
			endif

			nPos := aScan( aSimple, {|x| x[2] == "xml" } )
			//alert(::cxml)

			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::cxml)

			_oWSDL:SetWssHeader( 'xmlns:web="http://webservice.bionexo.com/"' )

			if !lAuxWs
				u_lfconout("Erro ao setar atributos para conexao" + _oWSDL:cError )
				Return .F.
			else

				cSoap :='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:web="http://webservice.bionexo.com/">'
				cSoap +='<soapenv:Header/>'
				cSoap +='<soapenv:Body>'
				cSoap +='  <web:post>'
				cSoap +='     <login>'+::clogin+'</login>'
				cSoap +='     <password>'+::cpassword+'</password>'
				cSoap +='     <operation>'+::coperation+'</operation>'
				cSoap +='     <parameters>'+::cparameters+'</parameters>'
				cSoap +='     <xml>'+::cxml+'</xml>'
				cSoap +='  </web:post>'
				cSoap +='</soapenv:Body>'
				cSoap +='</soapenv:Envelope>'

				//memowrite("c:\temp\alisson_bionexo.txt",cSoap)

				If Type(_oWSDL:GetSoapMsg()) <> "U"
					memowrite("C:\temp\Bionexo_POST.txt",EncodeUTF8(_oWSDL:GetSoapMsg()))
				EndIf

				for nTent:=1 to 15
					lAuxWs := _oWSDL:SendSoapMsg(cSoap)
					if lAuxWs
						exit
					endif
					//u_lfconout("Tentativa Bionexo.SendSoap() "+str(nTent,2,0))
					sleep(500)
				next


				// -- faz parse no xml recebido
				oXml := XmlParser(_oWSDL:GetSoapResponse(), "_", @cError, @cWarning )

				_cResposta := ""

				if oXml <> nil

					_cResposta := oXml:_ENV_ENVELOPE:_ENV_BODY:_WEB_POSTRESPONSE:_RETURN:TEXT
					//oXml:_ENV_ENVELOPE:_ENV_BODY:_NS1_POSTRESPONSE:_RETURN:TEXT
				endif

				//alert(_cResposta)

				::creturn := _cResposta

			endif
		EndIf
	endif
Return .T.


METHOD CONECTA() CLASS WSBionexoBeanService
	Local nTent
	Local  lAuxWs := .F.
	u_lfconout("METHOD CONECTA INICIO - lIsConnect -> " + CVALTOCHAR( ::lIsConnect ) )
	if  _oWSDL == NIL
		u_lfconout("METHOD CONECTA - Objeto está Nulo Criando Iniciando a Classe TWSDLManager")
		_oWSDL := TWsdlManager():New()
		_oWSDL:lSSLInsecure := .T.
		_oWsdl:bNoCheckPeerCert := .T.
		for nTent:=1 to 50
			lAuxWs := _oWSDL:ParseURL( ::cPathWS )
			if lAuxWs
				::lIsConnect := .T.
				exit
			endif
			u_lfconout("Tentativa Bionexo -> "+str(nTent,2,0))
			sleep(500)
		next
		if !(lAuxWs)
			u_lfconout("Erro ao conectar WebService do Bionexo: " + _oWSDL:cError )
		else
			//u_lfconout("Conectado com Sucesso no WebService do Bionexo: ")
		endif
		//u_lfconout("METHOD CONECTA FIM ")
		//u_lfconout("---->RETURN")
	else
		u_lfconout("METHOD CONECTA - Objeto da Clasee TWSDLManager já Inicializado")
	endif
RETURN Self
