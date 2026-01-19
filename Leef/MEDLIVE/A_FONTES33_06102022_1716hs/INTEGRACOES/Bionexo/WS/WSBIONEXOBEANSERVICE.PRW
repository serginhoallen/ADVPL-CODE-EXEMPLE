#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#include "TRSINCLUDE.ch"
#include 'totvs.ch'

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

	METHOD New() CONSTRUCTOR
	// -- metodo para requisitar cotacoes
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

::clogin      := ""
::cpassword   := ""
::coperation  := ""
::cparameters := ""
::cxml        := ""
::creturn     := ""
//::cPathWS     := "http://sandbox.bionexo.com.br/ws2/BionexoBean?wsdl"
::cPathWS     := "https://ws.bionexo.com.br/BionexoBean?wsdl"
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
	//::cPathWS   := "http://sandbox.bionexo.com.br/ws2/BionexoBean?wsdl"
	::cPathWS     := "https://ws.bionexo.com.br/BionexoBean?wsdl"
Return .T.


// -- metodo para requisitar cotacoes
METHOD request() CLASS WSBionexoBeanService
	
	Local cError := ""
	Local cWarning := ""
	Local _cResposta := ""
	
	Private _oWSDL := TWsdlManager():New()
	
	// -- chama certificado SSL
	//_oWSDL:cSSLCACertFile := "\certs\bionexo\ca.pem"
	
	
	_oWSDL:lSSLInsecure := .T.
	
	//_oWSDL:cSSLCACertFile := "\certs\bionexo\teste.pem"
	//_oWSDL:cSSLCertFile := "\certs\bionexo\teste.intermediate.pem"

	//u_lfconout('resquest')
	//u_lfconout('------------')
	//u_lfconout(_oWSDL:cSSLCACertFile)
	
	u_lfconout("cPathWS : "+::cPathWS)
	
	lAuxWs := _oWSDL:ParseURL( ::cPathWS )
	If !lAuxWs
		u_lfconout("Erro ao conectar WebService do Bionexo: " + _oWSDL:cError )
		u_lfconout("---->RETURN")
		Return .F.
	Endif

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
			u_lfconout('entrou no login')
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
				u_lfconout("cSoap : "+cSoap)
				lAuxWs := _oWSDL:SendSoapMsg(cSoap)
				/*If !lAuxWs
					u_lfconout("Erro ao executar método (doLogin): " + _oWSDL:cError )
					Return .F.
				else
					alert("foi")
				endif*/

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
	
	Private _oWSDL := TWsdlManager():New()
	
	// -- chama certificado SSL
	//_oWSDL:cSSLCACertFile := "\certs\bionexo\ca.pem"
	
	_oWSDL:lSSLInsecure := .T.
	
	//_oWSDL:cSSLCACertFile := "\certs\bionexo\teste.pem"
	//_oWSDL:cSSLCertFile := "\certs\bionexo\teste.intermediate.pem"
	
	u_lfconout('METODO post')
	u_lfconout(_oWSDL:cSSLCACertFile)
	
	lAuxWs := _oWSDL:ParseURL( ::cPathWS )
	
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
					memowrite("C:\temp\envia.txt",EncodeUTF8(_oWSDL:GetSoapMsg()))
				EndIf
				
				lAuxWs := _oWSDL:SendSoapMsg(cSoap)
				
				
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
