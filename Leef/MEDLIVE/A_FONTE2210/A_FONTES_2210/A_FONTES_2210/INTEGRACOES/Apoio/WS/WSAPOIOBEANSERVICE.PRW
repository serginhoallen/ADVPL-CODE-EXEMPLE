#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#include "TRSINCLUDE.ch"
#include 'totvs.ch'

CLASS WSApoioBeanService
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
	// -- metodo para postar cotacoes.
	METHOD post()
	// -- reset
	METHOD reset()
	// -- clone
	METHOD clone()
ENDCLASS


//-----------------------------------------------------------------
METHOD New() CLASS WSApoioBeanService
	If !FindFunction("XMLCHILDEX")
		UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
	EndIf

	::clogin      := ""
	::cpassword   := ""
	::coperation  := ""
	::cparameters := ""
	::cxml        := ""
	::creturn     := ""
	//::cPathWS     := "https://homologacao.apoiocotacoes.com.br/app/fornecedores/WSFornecedores?wsdl"
	::cPathWS     := "https://ws.apoiocotacoes.com.br/app/fornecedores/WSFornecedores?wsdl"
Return Self


METHOD clone() CLASS WSApoioBeanService
	oClone := WSApoioBeanService():New()

	oClone:clogin       := ::clogin      
	oClone:cpassword    := ::cpassword   
	oClone:coperation   := ::coperation  
	oClone:cparameters  := ::cparameters 
	oClone:cxml         := ::cxml        
	oClone:creturn      := ::creturn     
	oClone:cPathWS      := ::cPathWS     
Return oClone

METHOD reset() CLASS WSApoioBeanService
	::clogin      := ""
	::cpassword   := ""
	::coperation  := ""
	::cparameters := ""
	::cxml        := ""
	::creturn     := ""
	//::cPathWS     := "https://homologacao.apoiocotacoes.com.br/app/fornecedores/WSFornecedores?wsdl"
    ::cPathWS     := "https://ws.apoiocotacoes.com.br/app/fornecedores/WSFornecedores?wsdl"
Return .T.


// -- metodo para requisitar cotacoes
METHOD request() CLASS WSApoioBeanService
	
	Local cError := ""
	Local cWarning := ""
	Local _cResposta := ""
	
	Private _oWSDL := TWsdlManager():New()
	//u_lfconout("metodo request")
	_oWSDL:lSSLInsecure := .T.
    _oWSDL:SetAuthentication(::clogin,::cpassword)
	// -- chama certificado SSL
	//_oWSDL:cSSLCACertFile := "\certs\cert_medlive18112020_totvs_ca.pem" // MACHADO 15/11/21
	
	lAuxWs := _oWSDL:ParseURL( ::cPathWS )
	If !lAuxWs
		//u_lfconout("Erro ao conectar WebService do Apoio: " + _oWSDL:cError )
		//u_lfconout("--->RETURN")
		Return .F.
	Endif

	// -- Busca lista de operações disponíveis
	aOps := _oWSDL:ListOperations()
    //Varinfo('aOps',aOps)
	if len(aOps) <= 0
		//u_lfconout("Lista de operações não encontrada.")
		//u_lfconout("--->RETURN")
		Return .F.
	else
		// -- fazer login
		If _oWSDL:SetOperation( "request" )
			//u_lfconout('entrou no login')
			aSimple := _oWSDL:SimpleInput()

			nPos := aScan( aSimple, {|x| x[2] == "usuario" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::clogin )

			nPos := aScan( aSimple, {|x| x[2] == "senha" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::cpassword )

			nPos := aScan( aSimple, {|x| x[2] == "operacao" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::coperation )

			nPos := aScan( aSimple, {|x| x[2] == "parametros" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::cparameters )

			//_oWSDL:SetWssHeader( 'xmlns:cot="http://cotacao.fornecedores.client.webService.apoio.com.br/"' )
            _oWSDL:SetWssHeader(::cPathWS)
			//u_lfconout(::cPathWS)

			if !lAuxWs
				//u_lfconout("Erro ao setar atributos para conexao" + _oWSDL:cError )
				//u_lfconout("--->RETURN")
				Return .F.
			else
				
				cSoap :='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:cot="http://cotacao.fornecedores.client.webService.apoio.com.br/">'
			   	cSoap +='<soapenv:Header/>'
			   	cSoap +='<soapenv:Body>'
			    cSoap +='  <cot:request>'
			    cSoap +='     <usuario>'+::clogin+'</usuario>'
			    cSoap +='     <senha>'+::cpassword+'</senha>'
			    cSoap +='     <operacao>'+::coperation+'</operacao>'
			    cSoap +='     <parametros>'+::cparameters+'</parametros>'
			    cSoap +='  </cot:request>'
			    cSoap +='</soapenv:Body>'
				cSoap +='</soapenv:Envelope>'
				//u_lfconout("SOAP "+cSoap)

				lAuxWs := _oWSDL:SendSoapMsg(cSoap)

				// -- faz parse no xml recebido
				oXml := XmlParser(_oWSDL:GetSoapResponse(), "_", @cError, @cWarning ) 
				
				if oXml <> nil
					_cResposta := StrTran(oXml:_S_ENVELOPE:_S_BODY:_NS2_REQUESTRESPONSE:_STRING:TEXT, "&", "E")
					IF left(_cResposta,1)<>'1'
   					   //u_lfconout("[_cResposta] "+_cResposta)
	   				   memowrite("c:\temp\"+sz7->z7_cod+".xml",cSoap)
					   if !isBlind()
					      MSgALERT(_cResposta,"Erro no Request")
					      alert("Soap gravado no c:\temp\ com o numero da cotação.")
					   endif   
					endif   
				endif

				::creturn := _cResposta

			endif
		EndIf
	endif
Return .T.

// -- metodo para postar cotacoes
METHOD post() CLASS WSApoioBeanService
	Local cError := ""
	Local cWarning := ""
	local nTent:=0
	
	Private _oWSDL := TWsdlManager():New()
	//u_lfconout("metodo post")
    _oWSDL:lSSLInsecure := .T.
    _oWSDL:SetAuthentication(::clogin,::cpassword)
	// -- chama certificado SSL
	//_oWSDL:cSSLCACertFile := "\certs\cert_medlive18112020_totvs_ca.pem" // MACHADO 15/11/21
	

	for nTent:=1 to 15
	    lAuxWs := _oWSDL:ParseURL( ::cPathWS )
	    if lAuxWs
	      exit 
	    endif	  
	    //u_lfconout("Tentativa Apoio.Post() "+str(nTent,2,0))
		sleep(500)
	next   
	
	If !lAuxWs
		//u_lfconout("Erro ao conectar WebService do Apoio: " + _oWSDL:cError )
		//u_lfconout("--->RETURN")
		Return .F.
	Endif

	// -- Busca lista de operações disponíveis
	aOps := _oWSDL:ListOperations()

	if len(aOps) <= 0
		//u_lfconout("Lista de operações não encontrada.")
		//u_lfconout("--->RETURN")
		Return .F.
	else
		// -- fazer login
		If _oWSDL:SetOperation( "post" )
			
			aSimple := _oWSDL:SimpleInput()
			

			nPos := aScan( aSimple, {|x| x[2] == "usuario" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::clogin )

			nPos := aScan( aSimple, {|x| x[2] == "senha" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::cpassword )

			nPos := aScan( aSimple, {|x| x[2] == "operacao" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::coperation )

			nPos := aScan( aSimple, {|x| x[2] == "parametros" } )
			lAuxWs := _oWSDL:SetValue( aSimple[nPos][1], ::cparameters )
			
			cAuxXml:= ::cxml
			
			::cxml := EncodeUTF8(::cxml)
			
			if empty(::cXml)
				::cxml := cAuxXml 
			endif

			_oWSDL:SetWssHeader( 'xmlns:cot="http://cotacao.fornecedores.client.webService.apoio.com.br/"' )

			if !lAuxWs
				//u_lfconout("Erro ao setar atributos para conexao" + _oWSDL:cError )
				//u_lfconout("--->RETURN")
				Return .F.
			else
				cSoap :='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:cot="http://cotacao.fornecedores.client.webService.apoio.com.br/" xmlns:apo="http://www.apoiocotacoes.com.br">
			   	cSoap +='<soapenv:Header/>'
			   	cSoap +='<soapenv:Body>'
			    cSoap +='  <cot:post>'
			    cSoap +='     <usuario>'+::clogin+'</usuario>'
			    cSoap +='     <senha>'+::cpassword+'</senha>'
			    cSoap +='     <operacao>'+::coperation+'</operacao>'
			    cSoap +='     <parametros>'+::cparameters+'</parametros>'
			    cSoap +='     <xml>'+::cxml+'</xml>'
			    cSoap +='  </cot:post>'
			    cSoap +='</soapenv:Body>'
				cSoap +='</soapenv:Envelope>'
				
				If Type(_oWSDL:GetSoapMsg()) <> "U"	
					//memowrite("C:\temp\envia.txt",EncodeUTF8(_oWSDL:GetSoapMsg()))
				EndIf

				for nTent:=1 to 15
                   lAuxWs := _oWSDL:SendSoapMsg(cSoap)
				   if lAuxWs
	                  exit 
	               endif	  
	               //u_lfconout("Tentativa Apoio.SendSoap() "+str(nTent,2,0))
				   sleep(500)
	            next   

				
				// -- faz parse no xml recebido
				oXml := XmlParser(_oWSDL:GetSoapResponse(), "_", @cError, @cWarning )
				
				_cResposta := ""
				
				if oXml <> nil
					_cResposta := StrTran(oXml:_S_ENVELOPE:_S_BODY:_NS2_POSTRESPONSE:_STRING:TEXT, "&", "E")
					IF left(_cResposta,1)<>'1'
					   //u_lfconout("[_cResposta] "+_cResposta)
                       memowrite("c:\temp\"+sz7->z7_cod+".xml",cSoap)
					   if !isBlind()
   					      MSgALERT(_cResposta,"Erro no Post")
					      alert("Soap gravado no c:\temp\ com o numero da cotação.")
					   endif   
					endif   
				endif

				::creturn := _cResposta

			endif
		EndIf
	endif

Return .T.
