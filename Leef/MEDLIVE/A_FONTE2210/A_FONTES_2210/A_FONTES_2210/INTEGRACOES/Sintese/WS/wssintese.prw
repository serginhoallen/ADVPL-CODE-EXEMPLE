#Include "Protheus.ch"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FWMVCDEF.CH"
#Include "TBICONN.CH"
#Include "TOPCONN.CH"
#include "fileio.ch"
#include "tryexception.ch"
#INCLUDE "XMLXFUN.CH"

#DEFINE nX6FIL           1
#DEFINE nX6VAR           2
#DEFINE nX6TIPO          3
#DEFINE nX6DESCRIC       4
#DEFINE nX6CONTEUD       5
#DEFINE nX6PROPRI        6

static oWSDLST   		:= Nil
Static oHashMrc  		:= Nil
Static oHashDPM			:= Nil
Static oHashDPS			:= Nil
Static cArqMaRCS 		:= '\ACOTACAO\sintese_m.csv'
Static cArqDPMRC 		:= '\ACOTACAO\DP_MARCA_M2S.CSV'
Static cTitWebSrv		:= "WS-Síntese"

CLASS WSSinteseSVC

	DATA   cLogin                   AS  string INIT ''
	DATA   cpassword                AS  string INIT ''
	DATA   coperation               AS  string INIT ''
	DATA   cparameters              AS  string INIT ''
	DATA   cxml                     AS  string INIT ''
	DATA   cReturn                  AS  string INIT ''
	DATA   cRetStr                  AS  string INIT ''
	DATA   cPathWS                  AS  string INIT ''
	DATA   cErro                    AS  string INIT ''
	DATA   cAmbiente				AS  string INIT ''
	DATA   lIsConnect               AS  Logical INIT .F.
	DATA   lOperacaoOK              AS  Logical INIT .F.
	DATA   l7Value                  AS  Logical INIT .F.
	DATA   nTentativas              AS  Numeric INIT 0
	DATA   aOps                     AS  Array INIT {}
	DATA   nErro                    AS  Numeric INIT 0
	DATA   cNCota					AS  string INIT ''
	DATA   cNOrCo                   AS  string INIT ''
	DATA   cUrlDPM					AS  String INIT ''
	DATA   cUltVldWS				AS  String INIT ''
	DATA   oHsMSin      			AS  Object INIT Nil
	DATA   oHaMDpM					AS  Object INIT  Nil
	DATA   oHaMDpS					AS  Object INIT Nil

	METHOD New() CONSTRUCTOR 	// -- metodo para iniciar o Objeto
	METHOD conecta()   			// -- metodo para Conectar
	METHOD reset()				// -- metodo para Inicializar as variáveis da classe
	METHOD ObterCotacoes(cCota)			// -- metodo para requisitar postar cotacoes
	METHOD validaws()			// -- Obetem Lista de Clientes do WebService
	METHOD ObtemCli(cCNPJ)
	METHOD EnviarOfr(cMcXML)
	METHOD ObterOrdensDeCompra(cNCota)
	METHOD ObterTodasOrdensDeCompra(cNCota)
	METHOD ObterResumoOrdensCompra(cDtIni,cDtFim)
	METHOD ObterProdutos(cCodSin)
	METHOD ObterOCompraPendentes()

	METHOD InfResgtOC(cNOrCo)// 'INFORMARRESGATEORDEMCOMPRA'
	METHOD TrtObterPrd(cxmlPrd)
	METHOD TrtEnvOfr(cxmlOF)
	METHOD TrtObterOC(cxmlOC)
	METHOD TrtObterCot(cxmlCO)
	METHOD TrtInfRsgt(cxmlIRSGT)
	METHOD LeefGetResponse()
	METHOD LFSInput()
	METHOD UrlPrs(oSay)
	METHOD LFHSFill(lForca)
	METHOD LOADMRC(oHashVar,cArqPath,lInv)
ENDCLASS
//-----------------------------------------------------------------
METHOD New() CLASS WSSinteseSVC
	If !FindFunction("XMLCHILDEX")
		UserException("O Código-Fonte Client atual requer os executÃ¡veis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
	EndIf
	FREEOBJ( oWSDLST )
	oWSDLST	:= Nil
	::reset()
Return Self


METHOD reset() CLASS WSSinteseSVC
	LFXMLPAR()
	::cLogin       	:= ""
	::cpassword    	:= ""
	::coperation   	:= ""
	::cparameters   := ""
	::cxml         	:= ""
	::cReturn      	:= ""
	::cRetStr		:= ''
	::cErro        	:= ""
	::l7Value       := .F.
	::oHsMSin		:= Nil
	::oHaMDpM		:= Nil
	::oHaMDpS		:= Nil

	::cUltVldWS		:= ''
	::nErro			:= -1
	::lIsConnect   	:= .F.
	::lOperacaoOK 	:= .F.
	::nTentativas	:= 	0
	::cNCota		:= ''
	::cNOrCo		:= ''
	::cAmbiente		:= 	''
	::aOps			:= {}
	::cPathWS     	:= 	''
	::cUrlDPM		:= cArqDPMRC
	::cAmbiente		:=	 AllTrim( SuperGetMv("WS_SINAMB",.F.,"1") )
	::cPathWS		:= 	iif(::cAmbiente == "1",;
		AllTrim( SuperGetMv("WS_HSINURL",.F.,'https://sintese-sandbox.bionexo.com/integrationservice.asmx?wsdl')),;
		AllTrim( SuperGetMv("WS_PSINURL",.F.,'https://ws-sintese.bionexo.com/integrationservice.asmx?wsdl')))
	::cLogin       	:= 	AllTrim( SuperGetMv("WS_SINLGN",.F.,'') )
	::cpassword    	:=	Decode64(AllTrim( SuperGetMv("WS_SINCHV",.F.,'d14a4d1426cc1f85e08af69959beec8c')) )
	//if (::cAmbiente == "1")
	//	::cPathWS:='https://sintese-sandbox.bionexo.com/integrationservice.asmx?wsdl'
	//else
	//	::cPathWS:='https://ws-sintese.bionexo.com/integrationservice.asmx?wsdl'
	//endif
Return Self


// -- metodo para requisitar cotacoes
METHOD conecta() CLASS WSSinteseSVC
	::lOperacaoOK 	:= 	.F.
	::coperation := ''
	if  oWSDLST == NIL
		::lIsConnect 	:= .F.
		::cErro 		:= ''
		::nErro			:= 0
		//conout("#############################################")
		//conout("METHOD   Conecta - Objeto TWSDLManager ")
		//conout("oWSDLST  Síntese ")
		//conout("#############################################")
		oWSDLST := TWsdlManager():New()
		oWSDLST:lSSLInsecure := .F.
		oWSDLST:bNoCheckPeerCert := .T.
		oWSDLST:nTimeout := 120
		oWSDLST:lVerbose  := .T.
		oWSDLST:lProcResp := .F.
		oWSDLST:lUseNSPrefix := .T.
		oWSDLST:nSOAPVersion := 1
		//conout("::cpathws "+::cPathWS)
		//conout(varinfo("oooo",oWSDLST,,.f.))
		if !(::lIsConnect := oWSDLST:ParseURL( ::cPathWS ))
			if !(Isblind())
				FWMsgRun( , {|oSay| ::UrlPrs(oSay)  },"Conexão WS Síntese Falhou!","Executando novas tentativas de Conexão"  )
			else
				::UrlPrs()
			endif
		endif
		If !(::lIsConnect)
			::cErro      := "Erro ao conectar WS-Síntese: " + oWSDLST:cError + CRLF
			::nErro      := -1
			oWSDLST:=Nil
			Return self
		Endif
		// Busca lista de operações disponíveis    		conout( oWSDLST:GetWsdlDoc() )
		::aOps := oWSDLST:ListOperations()
		If len(::aOps) == 0
			oWSDLST:=Nil
			::nErro      := -1
			::cErro      +=  "Lista de operações não encontrada, WS-Síntese" + CRLF
			Return self
		endif
		::nErro      := 1
		// ::LFHSFill(.T.)
		::cUltVldWS    := SECONDS()
	else
		::cErro := ''
		::lOperacaoOK 	:= 	.T.
		::coperation := ''
		::lIsConnect 	:= .T.
		::nErro      := 1
		//conout("####################################################")
		//conout("METHOD NEW  Objeto TWSDLManager já Inicializado WSS#")
		//conout("####################################################")
		::LFHSFill(.F.)
	endif
Return Self


METHOD LFHSFill(lForca) CLASS WSSinteseSVC
	if lForca
		oHashMrc  := Nil
		oHashDPM  := Nil
		oHashDPS  := Nil
	endif
	if oHashMrc == Nil .or. lForca
		if File(cArqMaRCS)
			oHashMrc := tHashMap():New()
			::LOADMRC(@oHashMrc,cArqMaRCS)
			::oHsMSin := oHashMrc
		endif
	endif
	if oHashDPM == Nil
		if File(cArqDPMRC)
			oHashDPM := tHashMap():New()
			::LOADMRC(@oHashDPM,cArqDPMRC)
			::oHaMDpM := oHashDPM
		endif
	endif
	if oHashDPS == Nil
		if File(cArqDPMRC)
			oHashDPS := tHashMap():New()
			::LOADMRC(@oHashDPS,cArqDPMRC,.T.)
			::oHaMDpS := oHashDPS
		endif
	endif
return Self

METHOD LOADMRC(oHashVar,cArqPath,lInv) CLASS WSSinteseSVC
	Local oFile := Nil
	default lInv := .F.
	//  DP_MARCA_M2S.CSV   -  ARQ Med->sin SA2->marcas
	If !(file(cArqPath))
		sleep(1000)
	endif
	oFile := FwFileReader():New(cArqPath) // CAMINHO ABAIXO DO ROOTPATH
	If (oFile:Open(FO_READ+FO_SHARED))
		Do While oFile:Hasline()
			cLine := oFile:GetLine()
			aTmpArr:=StrToKarr( cLine , ";" )
			if len(aTmpArr) == 2
				if lInv
					oHashVar:Set(aTmpArr[2],aTmpArr[1])
				else
					oHashVar:Set(aTmpArr[1],aTmpArr[2])
				endif
			endif
		End Do
	else
		FWAlertWarning("Couldn't find/open file: " +cArqPath, "Leef - LOADMRC() ")
	EndIf
	oFile:close()
	FreeObj(oFile)
	oFile := Nil
Return Self


METHOD UrlPrs(oSay) CLASS WSSinteseSVC
	Local nTnTt := 15
	::nTentativas := 0
	::lIsConnect := .F.
	if !(Isblind())
		oSay:SetText("Verificando a Conexão do WS Síntese")
	endif
	Do While !(::lIsConnect)
		if ::nTentativas >= nTnTt
			exit
		endif
		::nTentativas ++
		if !(Isblind())
			oSay:SetText('ParseURL, Tentativa #['+str((::nTentativas),2,0)  + ']' )
		endif
		//conout("LEEF -> Tentativa de ParseURL  Síntese , Numero ["+str((::nTentativas),2,0)+"] ... ")
		if (::lIsConnect := oWSDLST:ParseURL( ::cPathWS ))
			exit
		endif
		sleep(500)
	enddo
return Self


METHOD ObterProdutos(cCodSin) CLASS WSSinteseSVC
	Local _cResposta := ""
	::nErro 	:= 0
	::cErro 	:= ''
	::cReturn 	:= ''
	::cXml 		:= ''
	::coperation:="ObterProdutos"
	If oWSDLST:SetOperation( ::coperation )
		::LFSInput()
		aSimple := oWSDLST:SimpleInput()
		::l7Value := oWSDLST:SetValue( 0, ::cLogin )
		::l7Value :=oWSDLST:SetValue( 1, ::cpassword )
		::l7Value := oWSDLST:SetValue( 2, cCodSin )
		if !::l7Value
			cSoap := '<soap:Envelope xmlns:soap="http://www.w3.org/2003/05/soap-envelope" xmlns:tem="http://tempuri.org/">'
			cSoap += '<soap:Header/>'
			cSoap += '<soap:Body>'
			cSoap += '<tem:ObterProdutos>'
			cSoap += 	'<tem:cnpj>'+::cLogin+'</tem:cnpj>'
			cSoap += 	'<tem:chave>'+::cpassword+'</tem:chave>'
			cSoap += 	'<tem:codigoProdutoSintese>'+cCodSin+'</tem:codigoProdutoSintese>'
			cSoap += '</tem:ObterProdutos>'
			cSoap += '</soap:Body>
			cSoap += '</soap:Envelope>
			lRet := oWSDLST:SendSoapMsg(cSoap)
		else
			lRet := oWSDLST:SendSoapMsg(cSoap)
		endif
		if lRet
			_cResposta :=oWSDLST:GetSoapResponse()
			If !(Empty(  _cResposta ))
				::cXml:= _cResposta
				::TrtObterPrd(_cResposta)
				if ::nErro > 0
					::lOperacaoOK 	:= 	.T.
				else
					::cErro += 'Erro Produto - obter '
				endif
			Endif
		endif
	else
		if !(IsBlind())
			FWAlertError(" Erro ao listar a Operação "+::coperation,cTitWebSrv)
		endif
		::cErro      +=  "Erro ao listar a Operação "+::coperation + CRLF
		::nErro      := -1
	endif
return Self


// -- metodo para requisitar cotacoes
METHOD ObterCotacoes(cCota) CLASS WSSinteseSVC
	Local _cResposta := ""
	Local cDataLan := '' // transform(date(),"@E 99/99/9999")
	// IF LEN(cDataLan) <10
	//     cDataLan:= strzero( DAY( date() ),2) + '/' + strzero( MONTH( DATE() ) ,2) + '/' + strzero(Year(date()),2)
	// endif
	if ValType(cCota) == "U"
		cCota := ''
	endif
	::nErro 	:= 0
	::cErro 	:= ''
	::cReturn 	:= ''
	::cXml 		:= ''
	::coperation:="ObterCotacoes"
	If oWSDLST:SetOperation( ::coperation )
		::LFSInput()
		aSimple := oWSDLST:SimpleInput()
		::l7Value := oWSDLST:SetValue( 0, ::cLogin )
		// ###### ?????  COMO SERÁ ESTA BUSCA DAS COTAÇÕES - VER COM O CLEITON ! 04/04/23
		if !(Empty(cCota))
			::l7Value := oWSDLST:SetValue( 1, cCota )
		else
			// ::l7Value := oWSDLST:SetValue( 2, ufCotacao )
			if cDataLan <> ''
				::l7Value := oWSDLST:SetValue( 3, cDataLan )
			endif
		endif
		if !::l7Value
			conout("Erro ao setar atributos para conexao" + oWSDLST:cError )
			cSoap :='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tem="http://tempuri.org/">'
			cSoap +='   <soapenv:Header/>'
			cSoap +='   <soapenv:Body>'
			cSoap +='      <tem:ObterCotacoes>'
			cSoap +='         <tem:cnpj>'+::cLogin +'</tem:cnpj>'
			if !(Empty(cCota))
				cSoap +='         <tem:codigoCotacao>'+cCota+'</tem:codigoCotacao>'
			endif
			cSoap +='         <tem:ufCotacao>?</tem:ufCotacao>'
			if cDataLan <> ''
				cSoap +='         <tem:dataLancamentoCotacao>'+cDataLan+'</tem:dataLancamentoCotacao>'
			ENDIF
			cSoap +='      </tem:ObterCotacoes>'
			cSoap +='   </soapenv:Body>'
			cSoap +='</soapenv:Envelope>'
			conout("cSoap : "+cSoap)
			lRet := oWSDLST:SendSoapMsg(cSoap)
		else
			lRet := oWSDLST:SendSoapMsg()
		endif
		if lRet
			_cResposta :=oWSDLST:GetSoapResponse()
			::cXml := _cResposta
			oXmlROC := TXMLManager():New()
			cXMLcRCd := ''
			if !isblind()
			   memowrite("c:\temp\cResposta372.xml", _cResposta)
			   _cResposta:=pmnochar(_cResposta)
			endif   
			if !oXmlROC:Parse( _cResposta )
				_cResposta := STRTRAN(_cResposta, '"UTF-8"', '"ISO-8859-1"')
				if !oXmlROC:Parse( _cResposta )
					FWAlertError("TXML - Parse no Método '"+ ::coperation + "' ", cTitWebSrv)
					::nErro := 0
					::cErro  += "Erro no retorno " + oWSDLST:cError + CRLF
					cXMLcRCd  := ""
				else
					cXMLcRCd:= oXmlROC:CTEXT
				endif
			else
				cXMLcRCd:= oXmlROC:CTEXT
			endif
			_cResposta := cXMLcRCd
			if !isblind()
			   memowrite("c:\temp\cResposta387.xml", _cResposta)
			endif   
			FreeObj(oXmlROC)
			If !(Empty(  _cResposta ))
				::TrtObterCot( _cResposta)
				if ::nErro > 0
					::lOperacaoOK 	:= 	.T.
				else
					::cErro += cXMLcRCd
				endif
			Endif
		endif
	else
		if !(IsBlind())
			FWAlertError(" Erro ao listar a Operação "+::coperation,cTitWebSrv)
		endif
		::cErro      +=  "Erro ao listar a Operação "+::coperation + CRLF
		::nErro      := -1
	endif
Return Self

METHOD validaws() CLASS WSSinteseSVC
	Local lRet:=.F.
	::lOperacaoOK 	:= 	.F.
	::coperation:="TesteDeWebServiceAtivo"
	If oWSDLST:SetOperation(::coperation )
		::LFSInput()
		aSimple :=oWSDLST:SimpleInput()
//		aComplex  := oWSDLST:ComplexInput()
//		oWSDLST:SetComplexOccurs( aComplex[1][1],1 )
		if !(::l7Value:=oWSDLST:SendSoapMsg()  )
			if !(IsBlind())
				FWAlertError(" Erro ao enviar mensagem para o servidor." + CRLF + oWSDLST:cError ,cTitWebSrv+":OffLine.")
			endif
			::cErro      += "validaws() - Erro ao enviar mensagem para o servidor." + CRLF + oWSDLST:cError + CRLF
			::nErro      := -1
			::lIsConnect   	:= 	.F.
			Return(lRet)
		endif
		cXml :=oWSDLST:GetSoapResponse()
		if 'Teste de web service da S'$cXml
			if !(IsBlind())
				//	FWAlertSuccess("WebService Online !", "Síntese - Teste server OnLine.") , não precisa avisar se está online - Assis em 170323
			endif
			lRet:=.T.
			::lIsConnect   := .T.
			::lOperacaoOK  := .T.
			::nErro        := 1
			::cUltVldWS    := SECONDS()
		endif
	else
		::cErro      += "WS Síntese Não Responde ! Retorno da Listagem das operações " + CRLF
		if !(IsBlind())
			FWAlertWarning("WS Síntese  OffLine!", "Web Service Síntese - Teste server OffLine.")
		endif
		::lIsConnect   	:= 	.F.
		FREEOBJ(oWSDLST)
		::reset()
	endif
Return(lRet)

METHOD ObtemCli(cCNPJ) CLASS WSSinteseSVC
	Local lRet:=.F.
	::lOperacaoOK 	:= 	.F.
	::coperation:="ObterCliente"
	::nErro 	:= 0
	::cErro 	:= ''
	::cReturn 	:= ''
	::cXml 		:= ''
	If oWSDLST:SetOperation( ::coperation )
		::LFSInput()
		aSimple :=oWSDLST:SimpleInput()
		lRet:=oWSDLST:SetValue( 0, ::cLogin )
		lRet:=oWSDLST:SetValue( 1, ::cpassword )
		lRet:=oWSDLST:SetValue( 2, cCNPJ )
		if !(lRet)
			cSoap :='<soap:Envelope xmlns:soap="http://www.w3.org/2003/05/soap-envelope" xmlns:tem="http://tempuri.org/">'
			cSoap +='   <soap:Header/>'
			cSoap +='   <soap:Body>'
			cSoap +='      <tem:ObterCliente>'
			cSoap +='         <!--Optional:-->'
			cSoap +='         <tem:cnpjFornecedor>'+::cLogin +'</tem:cnpjFornecedor>'
			cSoap +='         <tem:chave>'+::cpassword+'</tem:chave>'
			cSoap +='         <tem:cnpjComprador>'+cCNPJ+'</tem:cnpjComprador>'
			cSoap +='      </tem:ObterCliente>'
			cSoap +='   </soap:Body>'
			cSoap +='</soap:Envelope>'
			lRet := oWSDLST:SendSoapMsg(cSoap)
		else
			lRet := oWSDLST:SendSoapMsg()
		endif
		if lRet
			_cResposta :=oWSDLST:GetSoapResponse()
			::cXml := _cResposta
			If _cResposta == nil .or. empty(_cResposta)
				if !(IsBlind())
					FWAlertError("Retorno do CNPJ :" + cCNPJ + CRLF + oWSDLST:cError,cTitWebSrv )
				endif
				::cErro  += "Erro no retorno do CNPJ :" + cCNPJ + oWSDLST:cError + CRLF
				::nErro := 0
			else
				oXmlROC := TXMLManager():New()
				cXMLcRCd := ''
				if !oXmlROC:Parse( _cResposta )
					_cResposta := STRTRAN(_cResposta, '"UTF-8"', '"ISO-8859-1"')
					cXMLcRCd  := "erro"
					if !oXmlROC:Parse( _cResposta )
					    if !(IsBlind())
							FWAlertError("Erro TXTXML - Parse de memoria Leitura no Método '"+ ::coperation + "' ", cTitWebSrv)
						endif
						::nErro := 0
						::cErro  += "Erro no retorno do CNPJ :" + cCNPJ + oWSDLST:cError + CRLF
					else
						cXMLcRCd  := ""
					endif
				endif
				::cReturn   := iif(empty(cXMLcRCd),oXmlROC:CTEXT,'')
				FreeObj(oXmlROC)
				::lOperacaoOK 	:= 	.T.
				::nErro := 1
			endif
		endif
	else
		::cErro += "WS Síntese Não Responde ! Retorno da Listagem das operações " + CRLF
		::nErro := -1
		if !(IsBlind())
			FWAlertWarning("WS Síntese Não Responde ! Retorno da Listagem das operações ", "Web Service Síntese")
		endif
	EndIf
Return Lret


// Transforma node em uma array, no caso tranforma a estrutura para array
//	XmlNode2Arr( oScript:_PEDIDO, "_PEDIDO" )
//	oScript := XmlParser( GeraXML(), "_", @cError, @cWarning )

METHOD EnviarOfr(cMcXML) CLASS WSSinteseSVC
	Local lRet	:= .F.
	Local cSoap	:= ''
	::lOperacaoOK 	:= 	.F.
	::nErro := -1
	::cErro := ''
	::cReturn := ''
	::coperation:="EnviarOfertas"
	if !(cMcXML == Nil)  .and. !(Empty(cMcXML))
		cMcXML := Strtran(cMcXML,"&","")
		If oWSDLST:SetOperation( ::coperation )
			::LFSInput()
			aSimple  := oWSDLST:SimpleInput()
			conout('EnviarOfertas')
			cXmlRet :=''
			if !(::l7Value := oWSDLST:SetValue( 0,  cMcXML  ))
				/// #### SOLUCAO HARD #######################
				cSoap := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tem="http://tempuri.org/">'
				cSoap += '   <soapenv:Header/>'
				cSoap += '   <soapenv:Body>'
				cSoap += '      <tem:EnviarOfertas>'
				cSoap += '         <!--Optional:-->'
				cSoap += '         <tem:xmlDoc>'+cMcXML
				cSoap += '         </tem:xmlDoc>'
				cSoap += '      </tem:EnviarOfertas>'
				cSoap += '   </soapenv:Body>'
				cSoap += '</soapenv:Envelope>'
				lRet := oWSDLST:SendSoapMsg(cSoap)
				// ;conOut("enviando mensagem para o servidor...")
				////#########################################  :
			else
				lRet := oWSDLST:SendSoapMsg()   // ;conOut("enviando mensagem para o servidor...")
			endif
			If lRet
				cXmlRet :=oWSDLST:GetSoapResponse()
				If ! Empty( cXmlRet )    // Caso o retorno não esteja vazio
					cXMLcRCd  := ''
					oXmlROC := TXMLManager():New()
					if !oXmlROC:Parse( cXmlRet )
						cXmlRet := STRTRAN(cXmlRet, '"UTF-8"', '"ISO-8859-1"')
						cXMLcRCd  := "erro"
						if !oXmlROC:Parse( cXmlRet )
							FWAlertError("Erro TXTXML - Parse de memoria Leitura " + ::cOperation , cTitWebSrv )
						else
							cXMLcRCd  := ""
						endif
					endif
					cXMLcRCd  := iif(empty(cXMLcRCd),oXmlROC:CTEXT,'')
					FreeObj(oXmlROC)
					if !(empty(cXMLcRCd))
						::TrtEnvOfr(cXMLcRCd)
						if ::nErro > 0
							::lOperacaoOK 	:= 	.T.
						endif
					endif
				Else
					Help( "", 1, "WS-Sintese 1 ", , "Nao foi poss?vel tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !", 1, 0 )
					::cErro += "Nao foi possível tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !"
					::cReturn 	:= ''
				Endif
			Else
				Help( "", 1, "WS-Sintese 2", , "588 Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: " + CRLF + oWSDLST:cError, 1, 0 )
				::cErro += "Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: "
				::cReturn 	:= ''
			Endif
		Else
			Help( "", 1, "WS-Sintese 3", , "Há um problema com obter a lista de operações('"+::cOperation+"') " + CRLF + oWSDLST:cError, 1, 0 )
			::cErro += "Há um problema com obter a lista de operações('"+::cOperation+"') "
			::cReturn 	:= ''
		Endif
	else
		::cErro   	+= " Arquivo Xml de Oferta de Cotação está Nulo !  "+ CRLF
		::cReturn 	:= ''
	EndIf
Return Self


METHOD TrtEnvOfr(cxmlOF) CLASS WSSinteseSVC
	Local cResultado := ""
	//Local cCodSIAFI := ""
	//Pega o resultado da requisi??o. Pode ser "FALHA", "SUCESSO" ou "INDEFINIDO"
	local cNAOLOCAL := EncodeUTF8("A cotação informada não foi localizada")
	Local cCOTFINAL := EncodeUTF8("A cotação informada encontra-se finalizada")
	Local cERROICOT := EncodeUTF8("Erro na inclusão de Ofertas")
	Local cERROENVC := EncodeUTF8("Existem ofertas sem ID da marca")
	cNAOLOCAL 	:= DecodeUTF8(cNAOLOCAL)
	cCOTFINAL 	:= DecodeUTF8(cCOTFINAL)
	cERROICOT 	:= DecodeUTF8(cERROICOT)
	cERROENVC   := DecodeUTF8(cERROENVC)
	cResultado 	:= cxmlOF // GetSimples( cXmlRet, "<EnviarOfertasResult>", "</EnviarOfertasResult>" )
	If cERROICOT $ cResultado  .or. cERROENVC$cResultado
		::cErro += cResultado
		::nErro := -1
		::cReturn := cResultado
	ElseIf 'das com sucesso' $ cResultado
		::nErro := 1
		::cErro := ''
		::cReturn := cResultado
	elseIf (cNAOLOCAL $ cResultado)  .or.  (cCOTFINAL $ cResultado)
		::nErro := 0
		::cReturn := cResultado
	Else
		::nErro := 0
		::cErro += cResultado
		::cReturn += cResultado
	Endif
Return Self


METHOD ObterOrdensDeCompra(cNCota) CLASS WSSinteseSVC
	Local lRet	:= .F.
	Local lHardSol := .F.
	Local oXmlROC  := Nil
	Default cNCota := ''
	::coperation:="ObterOrdensDeCompra"
	::nErro 	:= 0
	::cErro 	:= ''
	::cReturn 	:= ''
	::cXml 		:= ''
	if empty(cNCota )
		Help( "", 1, "WS-Sintese - "+::coperation, , "cNCota Vazio", 1, 0 )
		::cErro += "WS-Sintese - "+::coperation+" - cNCota Vazio" + CRLF
		::nErro := 0
		::lOperacaoOK := .F.
	else
		::cNCota := cNCota
	endif
	If oWSDLST:SetOperation(::coperation)
		lHardSol := .F.
		::LFSINPUT()
		aSimple  := oWSDLST:SimpleInput()
		::l7Value := oWSDLST:SetValue( 0,  ::cLogin  )
		if !(::l7Value)
			lHardSol := .T.
		endif
		::l7Value := oWSDLST:SetValue( 1,  ::cNCota  )
		if !(::l7Value)
			lHardSol := .T.
		endif
		if lHardSol
			/// #### SOLUCAO HARD #######################
			cSoap := '<soap:Envelope xmlns:soap="http://www.w3.org/2003/05/soap-envelope" xmlns:tem="http://tempuri.org/">'
			cSoap += '   <soap:Header/>'
			cSoap += '   <soap:Body>'
			cSoap += '      <tem:ObterOrdensDeCompra>'
			cSoap += '         <tem:cnpjFornecedor>'+::cLogin +'</tem:cnpjFornecedor>'
			cSoap += '         <tem:codigoCotacaoSintese>'+cNCota+'</tem:codigoCotacaoSintese>'
			cSoap += '      </tem:ObterOrdensDeCompra>'
			cSoap += '   </soap:Body>'
			cSoap += '</soap:Envelope>'
			lRet := oWSDLST:SendSoapMsg(cSoap)
			// ;conOut("enviando mensagem para o servidor...")
			////#########################################  :
		else
			lRet := oWSDLST:SendSoapMsg()   // ;conOut("enviando mensagem para o servidor...")
		endif
		If lRet
			_cResposta :=oWSDLST:GetSoapResponse()
			cXMLcRCd :=''
			oXmlROC := TXMLManager():New()
			if !oXmlROC:Parse( _cResposta )
				_cResposta := STRTRAN(_cResposta, '"UTF-8"', '"ISO-8859-1"')
				if !oXmlROC:Parse( _cResposta )
					FWAlertError("Erro TXTXML - Parse de memoria Leitura no Método '"+ ::coperation +   "' ", cTitWebSrv)
				else
					cXMLcRCd  := oXmlROC:CTEXT
				endif
			else
				cXMLcRCd := oXmlROC:CTEXT
			endif
			FreeObj(oXmlROC)
			If !(Empty( cXMLcRCd ))
				::TrtObterOC(cXMLcRCd)
				if ::nErro > 0
					::lOperacaoOK 	:= 	.T.
				endif
			Else
				Help( "", 1, "WS-Sintese 1 ", , "Nao foi poss?vel tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !", 1, 0 )
				::cErro += "Nao foi possível tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !"
			Endif
		Else
			Help( "", 1, "WS-Sintese 2", , "708 Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: " + CRLF + oWSDLST:cError, 1, 0 )
			::cErro += "Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: "
		Endif
	Else
		Help( "", 1, "WS-Sintese 3", , "Há um problema com obter a lista de operações('"+::cOperation+"') " + CRLF + oWSDLST:cError, 1, 0 )
		::cErro += "Há um problema com obter a lista de operações('"+::cOperation+"') "
	Endif
Return Self

METHOD ObterTodasOrdensDeCompra(cNCota) CLASS WSSinteseSVC
	Local lRet	:= .F.
	Local lHardSol := .F.
	Local oXmlROC  := Nil
	Default cNCota := ''
	::coperation:="ObterTodasOrdensDeCompra"
	::nErro 	:= 0
	::cErro 	:= ''
	::cReturn 	:= ''
	::cXml 		:= ''
	if empty(cNCota )
		Help( "", 1, "WS-Sintese - "+::coperation, , "cNCota Vazio", 1, 0 )
		::cErro += "WS-Sintese - "+::coperation+" - cNCota Vazio" + CRLF
		::nErro := 0
		::lOperacaoOK := .F.
	else
		::cNCota := cNCota
	endif
	If oWSDLST:SetOperation(::coperation)
		lHardSol := .F.
		::LFSINPUT()
		aSimple  := oWSDLST:SimpleInput()
		::l7Value := oWSDLST:SetValue( 0,  ::cLogin  )
		if !(::l7Value)
			lHardSol := .T.
		endif
		::l7Value := oWSDLST:SetValue( 1,  ::cNCota  )
		if !(::l7Value)
			lHardSol := .T.
		endif
		if lHardSol
			/// #### SOLUCAO HARD #######################
			cSoap := '<soap:Envelope xmlns:soap="http://www.w3.org/2003/05/soap-envelope" xmlns:tem="http://tempuri.org/">'
			cSoap += '   <soap:Header/>'
			cSoap += '   <soap:Body>'
			cSoap += '      <tem:ObterTodasOrdensDeCompra>'
			cSoap += '	   <tem:cnpjFornecedor>'+::cLogin +'</tem:cnpjFornecedor>'
			cSoap += '	   <tem:codigoCotacaoSintese>'+cNCota+'</tem:codigoCotacaoSintese>'
			cSoap += '	</tem:ObterTodasOrdensDeCompra>'
			cSoap += '   </soap:Body>'
			cSoap += '</soap:Envelope>'
			lRet := oWSDLST:SendSoapMsg(cSoap)
			// ;conOut("enviando mensagem para o servidor...")
			////#########################################  :
		else
			lRet := oWSDLST:SendSoapMsg()   // ;conOut("enviando mensagem para o servidor...")
		endif
		If lRet
			_cResposta :=oWSDLST:GetSoapResponse()
			cXMLcRCd :=''
			oXmlROC := TXMLManager():New()
			if !oXmlROC:Parse( _cResposta )
				_cResposta := STRTRAN(_cResposta, '"UTF-8"', '"ISO-8859-1"')
				if !oXmlROC:Parse( _cResposta )
					FWAlertError("Erro TXTXML - Parse de memoria Leitura no Método '"+ ::coperation +   "' ", cTitWebSrv)
				else
					cXMLcRCd  := oXmlROC:CTEXT
				endif
			else
				cXMLcRCd := oXmlROC:CTEXT
			endif
			FreeObj(oXmlROC)
			If !(Empty( cXMLcRCd ))
				::TrtObterOC(cXMLcRCd)
				if ::nErro > 0
					::lOperacaoOK 	:= 	.T.
				endif
			Else
				Help( "", 1, "WS-Sintese 1 ", , "Nao foi poss?vel tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !", 1, 0 )
				::cErro += "Nao foi possível tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !"
			Endif
		Else
			Help( "", 1, "WS-Sintese 2", , "789 Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: " + CRLF + oWSDLST:cError, 1, 0 )
			::cErro += "Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: "
		Endif
	Else
		Help( "", 1, "WS-Sintese 3", , "Há um problema com obter a lista de operações('"+::cOperation+"') " + CRLF + oWSDLST:cError, 1, 0 )
		::cErro += "Há um problema com obter a lista de operações('"+::cOperation+"') "
	Endif
Return Self

METHOD ObterOCompraPendentes() CLASS WSSinteseSVC
	Local lRet	:= .F.
	Local lHardSol := .F.
	Local oXmlROC  := Nil
	::coperation:="ObterOrdensDeCompraPendentes"
	::nErro 	:= 0
	::cErro 	:= ''
	::cReturn 	:= ''
	::cXml 		:= ''
	If oWSDLST:SetOperation(::coperation)
		lHardSol := .F.
		::LFSINPUT()
		aSimple  := oWSDLST:SimpleInput()
		::l7Value := oWSDLST:SetValue( 0,  ::cLogin  )
		if !(::l7Value)
			lHardSol := .T.
		endif
		if lHardSol
			/// #### SOLUCAO HARD #######################
			cSoap := '<soap:Envelope xmlns:soap="http://www.w3.org/2003/05/soap-envelope" xmlns:tem="http://tempuri.org/">'
			cSoap += '   <soap:Header/>'
			cSoap += '   <soap:Body>'
			cSoap += '      <tem:ObterOrdensDeCompraPendentes>'
			cSoap += '         <tem:cnpjFornecedor>'+::cLogin +'</tem:cnpjFornecedor>'
			cSoap += '      </tem:ObterOrdensDeCompraPendentes>'
			cSoap += '   </soap:Body>'
			cSoap += '</soap:Envelope>'
			lRet := oWSDLST:SendSoapMsg(cSoap)
			// ;conOut("enviando mensagem para o servidor...")
			////#########################################  :
		else
			lRet := oWSDLST:SendSoapMsg()   // ;conOut("enviando mensagem para o servidor...")
		endif
		If lRet
			_cResposta :=oWSDLST:GetSoapResponse()
			::cXml := _cResposta
			cXMLcRCd  := ''
			oXmlROC := TXMLManager():New()
			if !oXmlROC:Parse( _cResposta )
				_cResposta := STRTRAN(_cResposta, '"UTF-8"', '"ISO-8859-1"')
				cXMLcRCd  := "erro"
				if !oXmlROC:Parse( _cResposta )
					FWAlertError("Erro TXTXML - Parse de memoria Leitura no Método '"+ ::coperation +   "' ", cTitWebSrv)
				else
					cXMLcRCd  := ""
				endif
			endif
			cXMLcRCd  := iif(empty(cXMLcRCd),oXmlROC:CTEXT,'')
			FreeObj(oXmlROC)
			If !(Empty( cXMLcRCd ))
				::TrtObterOC(cXMLcRCd)
				if ::nErro > 0
					::lOperacaoOK 	:= 	.T.
				endif
			Else
				Help( "", 1, "WS-Sintese", , "Nao foi poss?vel tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !", 1, 0 )
				::cErro += "Nao foi possível tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !"
			Endif
		Else
			Help( "", 1, "WS-Sintese", , "857 Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: " + CRLF + oWSDLST:cError, 1, 0 )
			::cErro += "Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: "
		Endif
	Else
		Help( "", 1, "WS-Sintese", , "Há um problema com obter a lista de operações('"+::cOperation+"') " + CRLF + oWSDLST:cError, 1, 0 )
		::cErro += "Há um problema com obter a lista de operações('"+::cOperation+"') "
	Endif
Return Self


METHOD LeefGetResponse() CLASS WSSinteseSVC
	::cRetStr := ''
	//::cRetStr := oWSDLST:GetSoapResponse()
	::cRetStr :=oWSDLST:GetSoapResponse()
	if "&lt;"$(::cRetStr)
		::cRetStr:=chvnod(::cRetStr)
	endif
Return(::cRetStr)

static function chvnod(cString)
	Local cMaior := "&gt;"
	Local cMenor := "&lt;"
	While (cMaior$ cString)
		cString := StrTran(cString, cMaior,'>')
	End
	While (cMenor$ cString)
		cString := StrTran(cString, cMenor,'<')
	End
return(cString)


METHOD ObterResumoOrdensCompra(DtIni,DtFim)  CLASS WSSinteseSVC
	Local lRet	:= .F.
	Local lHardSol := .F.
	Local cDtIni := ''
	Local cDtFim := ''
	Default DtIni := date()-1
	Default DtFim := date()
	::coperation:="ObterResumoOrdensCompra"
	::lOperacaoOK := .F.
	::nErro 	:= 0
	::cErro 	:= ''
	::cReturn 	:= ''
	::cXml 		:= ''
	if empty(DtIni ) .or. empty(DtFim )
		Help( "", 1, "WS-Sintese - "+::coperation, , " Data Inicial/Final Vazio", 1, 0 )
		::cErro += "WS-Sintese - "+::coperation+" - Inicial/Final  Vazio" + CRLF
		::nErro := 0
		::lOperacaoOK := .F.
	else
		cDtIni := Transform(DtIni,"@E 99/99/9999")
		cDtFim := Transform(DtFim,"@E 99/99/9999")
	endif
	If oWSDLST:SetOperation(::coperation)
		lHardSol := .F.
		::LFSINPUT()
		aSimple  := oWSDLST:SimpleInput()
		::l7Value := oWSDLST:SetValue( 0,  ::cLogin  )
		if !(::l7Value)
			lHardSol := .T.
		endif
		::l7Value := oWSDLST:SetValue( 1,  ::cpassword  )
		if !(::l7Value)
			lHardSol := .T.
		endif
		::l7Value := oWSDLST:SetValue( 2,  cDtIni )
		if !(::l7Value)
			lHardSol := .T.
		endif
		::l7Value := oWSDLST:SetValue( 3,  cDtFim  )
		if !(::l7Value)
			lHardSol := .T.
		endif
		if lHardSol
			/// #### SOLUCAO HARD #######################
			cSoap := '<soap:Envelope xmlns:soap="http://www.w3.org/2003/05/soap-envelope" xmlns:tem="http://tempuri.org/">'
			cSoap += '   <soap:Header/>'
			cSoap += '   <soap:Body>'
			cSoap += '      <tem:ObterResumoOrdensCompra>'
			cSoap += '         <tem:cnpj>'+::cLogin +'</tem:cnpj>'
			cSoap += '         <tem:chave>'+::cpassword+'</tem:chave>'
			cSoap += '         <tem:dataInicial>'+cDtIni +'</tem:dataInicial>'
			cSoap += '         <tem:dataFinal>'+cDtFim +'</tem:dataFinal>'
			cSoap += '      </tem:ObterResumoOrdensCompra>'
			cSoap += '   </soap:Body>'
			cSoap += '</soap:Envelope>'
			lRet := oWSDLST:SendSoapMsg(cSoap)
			// ;conOut("enviando mensagem para o servidor...")
			////#########################################  :
		else
			lRet := oWSDLST:SendSoapMsg()   // ;conOut("enviando mensagem para o servidor...")
		endif
		If lRet
			//Trata a resposta do WebService
			//cXmlRet := DecodeUTF8(oWSDLST:GetSoapResponse())
			_cResposta :=oWSDLST:GetSoapResponse()
			::cXml:= _cResposta
			oXmlROC := TXMLManager():New()
			if !(oXmlROC:Parse( _cResposta ))
				FWAlertError("Erro TXTXML - Parse de memoria Leitura do Obeter Cliente ", cTitWebSrv  )
			endif
			cXMLcRCd  := oXmlROC:CTEXT
			FreeObj(oXmlROC)
			If !(Empty( cXMLcRCd ))
				//		::TrtObReOC(cXMLcRCd)
				::cReturn := cXMLcRCd
				if ::nErro > 0
					::lOperacaoOK 	:= 	.T.
				endif
			Else
				Help( "", 1, "WS-Sintese 1 ", , "Nao foi poss?vel tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !", 1, 0 )
				::cErro += "Nao foi possível tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !"
			Endif
		Else
			Help( "", 1, "WS-Sintese 2", , "971 Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: " + CRLF + oWSDLST:cError, 1, 0 )
			::cErro += "Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: "
		Endif
	Else
		Help( "", 1, "WS-Sintese 3", , "Há um problema com obter a lista de operações('"+::cOperation+"') " + CRLF + oWSDLST:cError, 1, 0 )
		::cErro += "Há um problema com obter a lista de operações('"+::cOperation+"') "
	Endif
RETURN Self

METHOD InfResgtOC(cNOrCo) CLASS WSSinteseSVC
	Local lRet	:= .F.
	Local lHardSol := .F.
	Default cNOrCo := ''
	::nErro := 1
	::coperation:="InformarResgateOrdemCompra"
	::cReturn := ''
	if empty(cNOrCo )
		Help( "", 1, "WS-Sintese - "+::coperation, , "cNOrCo Vazio", 1, 0 )
		::cErro := "WS-Sintese - "+::coperation+" - cNOrCo Vazio" + CRLF
		::nErro := 0
		::cReturn := ''
		::lOperacaoOK := .F.
	else
		::cNOrCo := cNOrCo
	endif
	If oWSDLST:SetOperation(::coperation)
		lHardSol := .F.
		::LFSINPUT()
		aSimple  := oWSDLST:SimpleInput()
		::l7Value := oWSDLST:SetValue( 0,  ::cLogin  )
		if !(::l7Value)
			lHardSol := .T.
		endif
		::l7Value := oWSDLST:SetValue( 1,  ::cNOrCo  )
		if !(::l7Value)
			lHardSol := .T.
		endif
		::l7Value := oWSDLST:SetValue( 2,  ::cLogin  )
		if !(::l7Value)
			lHardSol := .T.
		endif
		if lHardSol
			/// #### SOLUCAO HARD #######################
			cSoap := '<soap:Envelope xmlns:soap="http://www.w3.org/2003/05/soap-envelope" xmlns:tem="http://tempuri.org/">'
			cSoap += '   <soap:Header/>'
			cSoap += '   <soap:Body>'
			cSoap += '      <tem:InformarResgateOrdemCompra>'
			cSoap += '         <tem:cnpjFornecedor>'+::cLogin+'</tem:cnpjFornecedor>'
			cSoap += '         <tem:codigoOCSintese>'+cNOrCo+'</tem:codigoOCSintese>'
			cSoap += '         <tem:codigoUsuarioERP>'+::cLogin+'</tem:codigoUsuarioERP>'
			cSoap += '      </tem:InformarResgateOrdemCompra>'
			cSoap += '   </soap:Body>'
			cSoap += '</soap:Envelope>'
			lRet := oWSDLST:SendSoapMsg(cSoap)
			// ;conOut("enviando mensagem para o servidor...")
			////#########################################  :
		else
			lRet := oWSDLST:SendSoapMsg()   // ;conOut("enviando mensagem para o servidor...")
		endif
		If lRet
			//Trata a resposta do WebService
			//cXmlRet := DecodeUTF8(oWSDLST:GetSoapResponse())
			cXMLcRCd  := ''
			cXmlRet :=oWSDLST:GetSoapResponse()
			oXmlROC := TXMLManager():New()
			if !oXmlROC:Parse( cXmlRet )
				cXMLcRCd  := "erro"
				cXmlRet := STRTRAN(cXmlRet, '"UTF-8"', '"ISO-8859-1"')
				if !oXmlROC:Parse( cXmlRet )
					FWAlertError("TXTXML - Parse de memoria Operação : " + ::cOperation , cTitWebSrv)
				else
					cXMLcRCd  := ""
				endif
			endif
			cXMLcRCd  := iif(empty(cXMLcRCd),oXmlROC:CTEXT,'')
			FreeObj(oXmlROC)
			If !(Empty( cXMLcRCd ))
				::TrtInfRsgt(cXMLcRCd)
				if ::nErro > 0
					::lOperacaoOK 	:= 	.T.
				endif
			Else
				Help( "", 1, "WS-Sintese1 ", , "Nao foi possível tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !", 1, 0 )
				::cErro += "Nao foi possível tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !"
				::nErro = 0
			Endif
		Else
			Help( "", 1, "WS-Sintese", , "1058 Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: " + CRLF + oWSDLST:cError, 1, 0 )
			::cErro += "Ocorreu um problema ao enviar a requisicao para Web Service da Síntese: "+  CRLF + oWSDLST:cError
			::nErro = -1
		Endif
	Else
		Help( "", 1, "WS-Sintese", , "Há um problema com obter a lista de operações('"+::cOperation+"') " + CRLF + oWSDLST:cError, 1, 0 )
		::cErro += "Há um problema com obter a lista de operações('"+::cOperation+"') " + CRLF + oWSDLST:cError
		::nErro = -1
	Endif
Return Self



METHOD TrtInfRsgt(cxmlIRSGT) CLASS WSSinteseSVC
	Local cResultado := ""
	cResultado :=  cxmlIRSGT
	::nErro := 0
	if Empty(cResultado) .and. !(Empty(cxmlIRSGT))
		cResultado := cxmlIRSGT
	endif
	if !Empty(cResultado)
		::cxml 		:= cResultado
		::cReturn 	:= cResultado
		if ("resgatada com sucesso." $ cResultado)
			::nErro 	:= 1
			::cErro 	:= ''
		else
			::cErro := cResultado
		endif
	else
		if Empty(cResultado)
			::cErro :=  "Sem retorno de Mensagem do WebService" + CRLF
		else
			::cErro :=  cResultado + CRLF
		endif
	Endif
Return Self



METHOD TrtObterOC(cxmlOC) CLASS WSSinteseSVC
	::nErro := 0
	::cReturn 	:= cxmlOC
	if (  (!("Nenhuma ordem de compra foi encontrada para os dados informados" $ cxmlOC)) .and. (!("Nenhuma ordem de compra foi identificada ou est" $ cxmlOC))  )
		::nErro 	:= 1
		::cErro 	:= ''
	endif
Return Self


METHOD LFSInput() CLASS WSSinteseSVC
	aComplex  := oWSDLST:ComplexInput()
	While ValType( aComplex ) == "A"
		aComplex := oWSDLST:NextComplex()
	EndDo
return Self

// LIGADA A LFSINPUT
// Assis em 01/04/2023 18:15
// EXEMPLOABAIXO:  iss fica dentro do do while , está testando tag de outra integração
//       If aComplex[2] == "bilhetador" .AND. aComplex[5] == "cabecalhoSIAFI#1"
//       	nOccurs := 1
//       Elseif aComplex[2] == "listaItemPFDTO" .AND. aComplex[5] == cParent
//       	nOccurs := nQtdPFIt
//       Else
//       	nOccurs := 0
//       Endif
//       //Se for zero ocorr?ncias e o m?nimo de ocorr?ncias do tipo for 1, ent?o define como 1 para n?o dar erro na defini??o dos complexos
//       If nOccurs == 0 .AND. aComplex[3] == 1
//       	nOccurs := 1
//       	Help( "", 1, "EnviarOfr1", , "Elemento obrigatório não encontrado: " + aComplex[2], 1, 0 )
//       Endif
//       If ! oWSDLST:SetComplexOccurs( aComplex[1], nOccurs )
//       	Help( "", 1, "EnviarOfr2", , "Erro ao definir elemento " + aComplex[2] + ", ID " + cValToChar( aComplex[1] ) + ", " + "com " + cValToChar( nOccurs ) + " ocorrencias", 1, 0 )
//       Endif


METHOD TrtObterPrd(cxmlCO) CLASS WSSinteseSVC
	Local cResultado := cxmlCO
	cResultado := GetSimples( cxmlCO, "<ObterProdutosResult>", "</ObterProdutosResult>" )
	::cErro	  := ''
	::cReturn := cResultado
	::nErro		:= 1
	::cxml		:= cxmlCO
Return Self




METHOD TrtObterCot(cxmlCO) CLASS WSSinteseSVC
	Local cTxtFault :=''
	Local cNaoEXCOT := EncodeUTF8('Não existem cotações disponíveis não enviadas')
	Local cResultado := cxmlCO
	cNaoEXCOT  := DECODEUTF8(cNaoEXCOT)
	if (cxmlCO == nil) .or. !(Empty(oWSDLST:cError))
		cTxtFault :='cFaultActor -> '+    Alltrim(DECODEUTF8(oWSDLST:cFaultActor)) + CRLF
		cTxtFault +='cFaultCode -> '+     Alltrim(DECODEUTF8(oWSDLST:cFaultCode)) + CRLF
		cTxtFault +='cFaultString -> '+   Alltrim(DECODEUTF8(oWSDLST:cFaultString)) + CRLF
		cTxtFault +='cFaultSubCode -> '+  Alltrim(DECODEUTF8(oWSDLST:cFaultSubCode))
		::cErro	  += cTxtFault + CRLF + oWSDLST:cError + CRLF
		::nErro      := -1
	else
		// cResultado := GetSimples( cxmlCO, "<ObterCotacoesResult>", "</ObterCotacoesResult>" )
		::cErro	  := ''
		::cReturn := cResultado
		if (cNaoEXCOT  $ cResultado)
			::nErro 	:= 0
		else
			::nErro		:= 1
		endif
	endif
Return Self


static Function grvRsoap(cRetSoap)
	Local oFileW := Nil
	Local cNark := 'Xml_CRU_'+::coperation+'_'+FWTIMESTAMP(1)+'.xml'
	oFileW:=FWFileWriter():New(cNark, .T.)
	oFileW:SetCaseSensitive(.T.)
	If oFileW:Exists()
		oFileW:Erase()
	EndIf
	oFileW:Create()
	oFileW:Write(cRetSoap)
	oFileW:Close()
	FREEOBJ( oFileW )
return Nil






User Function getObjXML(cXml)
	Local cErro   := ""
	Local cWarning := ""
	Local cXmlFile := ""
	Local oXml := NIL
	cXmlFile := cXml
	oXml := XmlParser( cXmlFile, "_", @cErro, @cWarning )
	If (oXml == NIL )
		MsgStop("Falha ao gerar Objeto XML : "+cErro+" / "+cWarning)
		Return
	Endif
Return oXml






//   static function ObterCli(cLogin,cChave,cCnpj)
//   	Local cTxtRet	:= ''
//   	default cCnpj 	:= ''
//   	default cChave 	:= ''
//   	cTxtRet	+= '<?xml version="1.0" encoding="ISO-8859-1"?>'
//   	cTxtRet	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tem="http://tempuri.org/">'
//   	cTxtRet	+=    '<soapenv:Header/>'
//   	cTxtRet	+=    '<soapenv:Body>'
//   	cTxtRet	+=       '<tem:ObterCliente>'
//   	cTxtRet	+=          '<tem:cnpjFornecedor>'+cLogin +'</tem:cnpjFornecedor>'
//   	cTxtRet	+=          '<tem:chave>'+ cChave +'</tem:chave>'
//   	cTxtRet	+=          '<tem:cnpjComprador>'+cCnpj+'</tem:cnpjComprador>'
//   	cTxtRet	+=       '</tem:ObterCliente>'
//   	cTxtRet	+=    '</soapenv:Body>'
//   	cTxtRet	+= '</soapenv:Envelope>'
//   return(cTxtRet)
//   
//   

static Function LFXMLPAR()
	Local aL33fP4r 	:= {}
	local nQtk 		:= 0
	AADD(aL33fP4r,{xFilial("SD1"),'WS_PSINURL' ,'C','WSDL URL PRODUCAO SINTESE'                ,'https://ws-sintese.bionexo.com/integrationservice.asmx?WSDL','U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_HSINURL' ,'C','WSDL URL HOMOLOGACAO SINTESE'             ,'https://sintese-sandbox.bionexo.com/integrationservice.asmx?wsdl','U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_SINAMB'  ,'C','AMBIENTE SINTESE 1-HOMOLOGACAO,2-PRODUCAO','1','U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_SINLGN'  ,'C','Login na Sintese/ CNPJ  '                 ,SM0->M0_CGC,'U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_SINCHV'  ,'C','Chave de Login Sintese  '                 ,Encode64('d14a4d1426cc1f85e08af69959beec8c'),'U'})
	If !(SX6->( DbSeek( aL33fP4r[1,nX6FIL] + aL33fP4r[1,nX6VAR])))
		if !(Isblind())
			FWAlertInfo("Criando os parâmetros para a Filial " + xFilial("SD1") + CRLF + " Colocar a chave recebida da Síntese para a Filial " + CRLF + "no parâmetro WS_SINCHV." , "Parâmetros Síntese")
		endif
	endif
	for nQtk:=1 to len(aL33fP4r)
		dbSelectArea("SX6")
		If !SX6->( DbSeek( aL33fP4r[nQtk,nX6FIL] + aL33fP4r[nQtk,nX6VAR] ))
			RecLock("SX6", .T.)
			SX6->X6_FIL     										:= aL33fP4r[nQtk,nX6FIL]
			SX6->X6_VAR     										:= aL33fP4r[nQtk,nX6VAR]
			SX6->X6_TIPO    										:= aL33fP4r[nQtk,nX6TIPO]
			SX6->X6_DESCRIC := SX6->X6_DSCSPA  := SX6->X6_DSCENG  	:= aL33fP4r[nQtk,nX6DESCRIC]
			SX6->X6_CONTEUD := SX6->X6_CONTSPA := SX6->X6_CONTENG 	:= aL33fP4r[nQtk,nX6CONTEUD]
			SX6->X6_PROPRI  										:= aL33fP4r[nQtk,nX6PROPRI]
			SX6->( MsUnlock() )
		EndIf
	Next
return



Static Function GetSimples( cXmlRet, cTagIni, cTagFim )
	Local cRet    := ""
	Local nAtIni  := 0
	Local nAtFim  := 0
	Local nTamTag := 0

	//Localização das tags na string do XML
	nAtIni := At( cTagIni, cXmlRet )
	nAtFim := At( cTagFim, cXmlRet )

	//Pega o valor entre a tag inicial e final
	If nAtIni > 0 .AND. nAtFim > 0
		nTamTag := Len( cTagIni )
		cRet := SubStr( cXmlRet, nAtIni + nTamTag, nAtFim - nAtIni - nTamTag )
	Endif
Return cRet


static function pmnochar(cOldStr) // substitui caracteres especiais por espaco
   // leef - machado - 08/08/2023
   local cNewStr:= ""
   local np     := 0
   local cChar  := ""
   local nAsc   := 0
   for np:=1 to len(cOldStr)
      cChar:=substr(cOldStr,np,1)
	  nAsc:=asc(cChar)
	  if nAsc<32 .or. nAsc>125
	     cChar:=" "
      endif		 
	  cNewStr:=cNewStr+cChar
   next
return cNewStr
