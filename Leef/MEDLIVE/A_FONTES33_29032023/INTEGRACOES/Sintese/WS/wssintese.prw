#Include "Protheus.ch"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FWMVCDEF.CH"
#Include "TBICONN.CH"
#Include "TOPCONN.CH"
#include "fileio.ch"
#include "tryexception.ch"

#DEFINE nX6FIL           1
#DEFINE nX6VAR           2
#DEFINE nX6TIPO          3
#DEFINE nX6DESCRIC       4
#DEFINE nX6CONTEUD       5
#DEFINE nX6PROPRI        6

static oWSDLST := Nil

CLASS WSSinteseSVC

	DATA   clogin                    AS string init ''
	DATA   cpassword                 AS string init ''
	DATA   coperation                AS string init ''
	DATA   cparameters               AS string init ''
	DATA   cxml                      AS string init ''
	DATA   creturn                   AS string init ''
	DATA   cPathWS                   AS string init ''
	DATA   cErro                     AS string init ''
	DATA   cAmbiente				 AS string init ''
	DATA   lIsConnect                AS Logical init .F.
	DATA   lIOperacaoOK              AS Logical init .F.
	DATA   nTentativas               AS Numeric init 0
	DATA   aOps                      AS Array init {}
	DATA   oLFxml                    AS object

	METHOD New() CONSTRUCTOR 	// -- metodo para iniciar o Objeto
	METHOD conecta()   			// -- metodo para Conectar
	METHOD reset()				// -- metodo para Inicializar as vari·veis da classe
	METHOD getCotacao()			// -- metodo para requisitar postar cotacoes
	METHOD validaws()			// -- Obetem Lista de Clientes do WebService
	METHOD ObtemCli(cCNPJ)
	METHOD EnviarOfr()
ENDCLASS


//-----------------------------------------------------------------
METHOD New() CLASS WSSinteseSVC
	If !FindFunction("XMLCHILDEX")
		UserException("O CÛdigo-Fonte Client atual requer os execut√°veis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o CÛdigo-Fonte novamente utilizando o Build atual.")
	EndIf

	::reset()
Return Self


METHOD reset() CLASS WSSinteseSVC
	LFXMLPAR()
	::clogin       	:= ""
	::cpassword    	:= ""
	::coperation   	:= ""
	::cparameters   := ""
	::cxml         	:= ""
	::creturn      	:= ""
	::cErro        	:= ""
	::lIsConnect   	:= 	.F.
	::lIOperacaoOK 	:= 	.F.
	::nTentativas	:= 	0
	::cAmbiente		:= 	''
	::aOps			:= {}
	::cPathWS     	:= 	''
	::cAmbiente		:=	 AllTrim( SuperGetMv("WS_SINAMB",.F.,"1") )
	::cPathWS		:= 	iif(::cAmbiente == "1",;
		AllTrim( SuperGetMv("WS_HSINURL",.F.,'https://sintese-sandbox.bionexo.com/integrationservice.asmx?wsdl')),;
		AllTrim( SuperGetMv("WS_PSINURL",.F.,'http://integracao.plataformasintese.com/integrationservice.asmx?wsdl')))
	::clogin       	:= 	AllTrim( SuperGetMv("WS_SINLGN",.F.,'') )
	::cpassword    	:=	AllTrim( SuperGetMv("WS_SINCHV",.F.,encode64('1')) )
	::oLFxml        := Nil
	if (::cAmbiente == "1")
		::cPathWS:='https://sintese-sandbox.bionexo.com/integrationservice.asmx?wsdl'
	else
		::cPathWS:='http://integracao.plataformasintese.com/integrationservice.asmx?wsdl'
	endif
	// EM  03/02/23 (dia do aviso no skype)
	// HOMOLOGACAO    https://sintese-sandbox.bionexo.com/integrationservice.asmx?wsdl
	// PRODUCAO       http://integracao.plataformasintese.com/integrationservice.asmx?wsdl
Return Self


// -- metodo para requisitar cotacoes
METHOD conecta() CLASS WSSinteseSVC
	Local lAuxWs
	Local nTentativa := 50
	::lIOperacaoOK 	:= 	.F.
	if  oWSDLST == NIL
		::lIsConnect 	:= .F.
		::cErro 		:= ''
		conout("#############################################")
		conout("METHOD   Conecta - Objeto TWSDLManager ")
		conout("oWSDLST  SÌntese ")
		conout("#############################################")
		oWSDLST := TWsdlManager():New()
		oWSDLST:lSSLInsecure := .F.
		oWSDLST:bNoCheckPeerCert := .T.
		oWSDLST:nTimeout := 120
		lAuxWs := oWSDLST:ParseURL( ::cPathWS )
		Do While !(lAuxWs)
			if nTentativa <1
				exit
			endif
			conout("LEEF -> Tentativa de ParseURL  SÌntese , Numero ["+str((51-nTentativa),2,0)+"] ... ")
			::nTentativas ++
			lAuxWs := oWSDLST:ParseURL( ::cPathWS )
			if lAuxWS
				exit
			endif
			sleep(1000)
			nTentativa--
		enddo
		If !lAuxWs
			::cErro      += "Erro ao conectar WS-SÌntese: " + oWSDLST:cError + CRLF
			oWSDLST:=Nil
			Return self
		Endif
		// Busca lista de operaÁıes disponÌveis    		conout( oWSDLST:GetWsdlDoc() )
		::aOps := oWSDLST:ListOperations()
		If len(::aOps) == 0
			oWSDLST:=Nil
			::cErro      +=  "Lista de operaÁıes n„o encontrada, WS-SÌntese" + CRLF
		endif
		::ValidaWs()
	else
		::cErro := ''
		::lIOperacaoOK 	:= 	.T.
		conout("####################################################")
		conout("METHOD NEW - Objeto TWSDLManager j· Inicializado   #")
		conout("oWSDLST    J A   E X I S T E                       #")
		conout("####################################################")
	endif
Return Self

// -- metodo para requisitar cotacoes
METHOD getCotacao() CLASS WSSinteseSVC
	Local _cResposta := ""
	local cTxtgetsoapmsg
	Local oXML
	Local cNomOper:="ObterCotacoes"
	if  oWSDLST == NIL
		::conecta()
	endif
	if !(::lIsConnect)
		oWSDLST:=Nil
		::cErro += "WS - SÌntese n„o conectado." + CRLF
	else
		If oWSDLST:SetOperation( cNomOper)
			conout('entrou no Obter')
			aSimple := oWSDLST:SimpleInput()
			If ValType(cTxtgetsoapmsg:= oWSDLST:GetSoapMsg()) <> "U"
				memowrite("C:\temp\xmlenv_obtercotacoes.txt",EncodeUTF8(cTxtgetsoapmsg))
				aSimple := oWSDLST:SimpleInput()
				lAuxWs := oWSDLST:SetValue( 0, ::clogin )
				// lAuxWs := oWSDLST:SetValue( 1, codigoCotacao )
				// lAuxWs := oWSDLST:SetValue( 2, ufCotacao )
				// lAuxWs := oWSDLST:SetValue( 3, dataLancamentoCotacao )
				oWSDLST:SetWssHeader( 'xmlns:web="http://tempuri.org/"' )
				If Type(cTxtgetsoapmsg:= oWSDLST:GetSoapMsg()) <> "U"
					memowrite("C:\temp\xmlenv_obtercotacoes.txt",EncodeUTF8(cTxtgetsoapmsg))
				EndIf
				lAuxWs := oWSDLST:SendSoapMsg()
				if !lAuxWs
					conout("Erro ao setar atributos para conexao" + oWSDLST:cError )
					conout("---->RETURN")
					cSoap :='<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tem="http://tempuri.org/">'
					cSoap +='   <soapenv:Header/>'
					cSoap +='   <soapenv:Body>'
					cSoap +='      <tem:ObterCotacoes>'
					cSoap +='         <tem:cnpj>'+::clogin +'</tem:cnpj>'
					cSoap +='         <tem:codigoCotacao>?</tem:codigoCotacao>'
					cSoap +='         <tem:ufCotacao>?</tem:ufCotacao>'
					cSoap +='         <tem:dataLancamentoCotacao>?</tem:dataLancamentoCotacao>'
					cSoap +='      </tem:ObterCotacoes>'
					cSoap +='   </soapenv:Body>'
					cSoap +='</soapenv:Envelope>'
					conout("cSoap : "+cSoap)
					lAuxWs := oWSDLST:SendSoapMsg(cSoap)
				endif
				_cResposta := DecodeUTF8(oWSDLST:GetSoapResponse())
				if (_cResposta == nil) .or. !(Empty(oWSDLST:cError))
					::cErro	  += 'GetCotaÁ„o, Retorno Nulo: ' + oWSDLST:cError + CRLF
				else
					::creturn := _cResposta
					::cxml	  := _cResposta
					if ('N„o existem cotaÁıes disponÌveis n„o enviadas' $ _cResposta)
						::cErro	  += _cResposta + CRLF
					else
						oXML := TXMLManager():New()
						if !(oXML:Parse( ::cxml ))
							::cErro	  += 'GetCotaÁ„o,Problema no Parse do conteudo' + cvaltochar(oXML:Error())+ CRLF
						else
							if !(oXML:CNAME == 'Envelope')
								::cErro	  += 'GetCotaÁ„o, XML, Problema Estrutura, N„o existe Envelope\Body'  + CRLF
							else
								if !(oXML:DOMHasChildNode())
									::cErro	  += 'GetCotaÁ„o, XML, Problema Estrutura, Sem NodeFilho no Envelope'  + CRLF
								else
									oXML:DOMChildNode()
									if !(oXML:CNAME == 'Body')
										::cErro	  += 'GetCotaÁ„o, XML, Problema Estrutura, N„o existe Body'  + CRLF
									else
										if !(oXML:DOMHasChildNode())
											::cErro	  += 'GetCotaÁ„o, XML, Problema Estrutura, Sem NodeFilho no Envelope\Body'  + CRLF
										else
											oXML:DOMChildNode()
											if !(oXML:CNAME =='ObterCotacoesResponse')
												::cErro	  += 'GetCotaÁ„o, XML, Problema Estrutura, Sem NodeFilho no Envelope\Body'  + CRLF
											else
												oXML:DOMChildNode()
												if oXML:CNAME == 'ObterCotacoesResult'
													::creturn := DecodeUTF8(oXML:CTEXT)
												endif
											endif
										endif
									endif
								endif
							endif
						endif
						Freeobj(oXml)
					endif
				endif
			endif
		else
			if !(IsBlind())
				FWAlertError(" Erro ao listar a OperaÁ„o "+cNomOper, "WS SÌntese - Teste server OffLine.")
			endif
			::cErro      +=  "Erro ao listar a OperaÁ„o "+cNomOper + CRLF
		endif
	endif
Return Self


METHOD validaws() CLASS WSSinteseSVC
	Local lRet:=.F.
	::lIOperacaoOK 	:= 	.F.
	If oWSDLST:SetOperation( "TesteDeWebServiceAtivo" )
		oWSDLST:lProcResp := .F.
		if !(xRet:=oWSDLST:SendSoapMsg()  )
			if !(IsBlind())
				FWAlertError(" Erro ao enviar mensagem para o servidor." + CRLF + oWSDLST:cError, "WS SÌntese - Teste server OffLine.")
			endif
			::cErro      += "validaws() - Erro ao enviar mensagem para o servidor." + CRLF + oWSDLST:cError + CRLF
			Return(lRet)
		endif
		cXml := oWSDLST:GetSoapResponse()
		oXML := TXMLManager():New()
		If !(oXML:Parse( cXML ))
			if !(IsBlind())
				FWAlertError("Erro oXmlParse." + CRLF + oWSDLST:cError, "WS SÌntese - Teste server OffLine.")
			endif
			::cErro      += "validaws() - Erro oXmlParse." + CRLF + oWSDLST:cError + CRLF
			::lIsConnect := .f.
		else
			if 'Teste de web service da S'$oXML:CTEXT
				if !(IsBlind())
					//	FWAlertSuccess("WebService Online !", "SÌntese - Teste server OnLine.") , n„o precisa avisar se est· online - Assis em 170323
				endif
				lRet:=.T.
				::lIsConnect := .T.
				::lIOperacaoOK 	:= 	.T.
			endif
		endif
	else
		::cErro      += "WS SÌntese N„o Responde ! Retorno da Listagem das operaÁıes " + CRLF
		if !(IsBlind())
			FWAlertWarning("WS SÌntese  OffLine!", "Web Service SÌntese - Teste server OffLine.")
		endif
		::lIsConnect := .f.
		::lIOperacaoOK 	:= 	.F.
	endif
Return(lRet)

METHOD ObtemCli(cCNPJ) CLASS WSSinteseSVC
	Local lRet:=.F.
	Local oXML
	::lIOperacaoOK 	:= 	.F.
	If oWSDLST:SetOperation( "ObterCliente" )
		If valType(cTxtgetsoapmsg:= oWSDLST:GetSoapMsg()) <> "U"
			aSimple :=oWSDLST:SimpleInput()
			lAuxWs := oWSDLST:SetValue( 0, ::clogin )
			lAuxWs := oWSDLST:SetValue( 1, Decode64(::cpassword ))
			lAuxWs := oWSDLST:SetValue( 2, cCNPJ )
			xRet:=oWSDLST:SendSoapMsg()
			if xRet == .F.
				if !(IsBlind())
					::cErro      += "Erro ao tentar Obter dados do CNPJ :" + cCNPJ + oWSDLST:cError + CRLF
					FWAlertError("Erro ao tentar Obter dados do CNPJ :" + cCNPJ + CRLF + oWSDLSnt:cErro, "SÌntese - ObterCliente")
				endif
				Return
			endif
			oXML := TXMLManager():New()
			cXml := oWSDLST:GetSoapResponse()
			cXml := DecodeUTF8(cXml)
			If !oXML:Parse( cXML )
				if !(IsBlind())
					::cErro      += "Erro no Parse de retorno do CNPJ :" + cCNPJ + oWSDLST:cError + CRLF
					FWAlertError("Erro no Parse de retorno do CNPJ :" + cCNPJ + CRLF + oWSDLSnt:cErro, "Web Service SÌntese - ObterCliente")
				endif
			else
				::creturn := cXml
				lRet:=.T.
				::lIOperacaoOK 	:= 	.T.
			endif
			Freeobj(oXML)
		endif
	EndIf
Return Lret



METHOD EnviarOfr() CLASS WSSinteseSVC
	Local lRet	:= .F.
	Local xRet 	:= .F.
	//local cTxtgetsoapmsg := ''
//	local cRetXml:=''
	// Local cSoap	:= ''
	::lIOperacaoOK 	:= 	.F.
	if (::cxml == Nil)  .or. Empty(::cxml)
		::cErro      += " Arquivo Xml de Oferta de CotaÁ„o est· Nulo !  "+ CRLF
		return(lret)
	endif
	if  oWSDLST == NIL
		::conecta()
	endif
	if !(::lIsConnect)
		oWSDLST:=Nil
		::cErro += "WS - SÌntese n„o conectado." + CRLF
	else
		If oWSDLST:SetOperation( "EnviarOfertas" )
			aComplexi := oWSDLST:ComplexInput()
			aComplex  := oWSDLST:NextComplex()
			While ValType( aComplex ) == "A"
				If aComplex[2] == "bilhetador" .AND. aComplex[5] == "cabecalhoSIAFI#1"
					nOccurs := 1
				Elseif aComplex[2] == "listaItemPFDTO" .AND. aComplex[5] == cParent
					nOccurs := nQtdPFIt
				Else
					nOccurs := 0
				Endif
				//Se for zero ocorr?ncias e o m?nimo de ocorr?ncias do tipo for 1, ent?o define como 1 para n?o dar erro na defini??o dos complexos
				If nOccurs == 0 .AND. aComplex[3] == 1
					nOccurs := 1
					Help( "", 1, "EnviarOfr1", , "Elemento obrigatÛrio n„o encontrado: " + aComplex[2], 1, 0 )
				Endif
				If ! oWSDLST:SetComplexOccurs( aComplex[1], nOccurs )
					Help( "", 1, "EnviarOfr2", , "Erro ao definir elemento " + aComplex[2] + ", ID " + cValToChar( aComplex[1] ) + ", " + "com " + cValToChar( nOccurs ) + " ocorrencias", 1, 0 )
				Endif
				aComplex := oWSDLST:NextComplex()
			EndDo
			aSimple := oWSDLST:SimpleInput()
			conout('EnviarOfertas')
			// oWSDLST:lVerbose := .T. //#DEL
			cXmlRet :=''
//			cTxt := + '<![CDATA['+alltrim(::cxml)+ ']]>'
			oWSDLST:lProcResp := .F. //N?o processa o retorno automaticamente no objeto (ser? tratado atrav?s do m?todo GetSoapResponse)
			if !(lAuxWs := oWSDLST:SetValue( 0,  ::cxml  ))
				cSoap := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tem="http://tempuri.org/">'
				cSoap += '<soapenv:Header/>'
				cSoap += '<soapenv:Body>'
				cSoap += '<tem:EnviarOfertas>
				cSoap += '<tem:xmlDoc><![CDATA['+ ::cxml + ']]></tem:xmlDoc>'
				cSoap += '</tem:EnviarOfertas>'
				cSoap += '</soapenv:Body>'
				cSoap += '</soapenv:Envelope>'
				lRet := oWSDLST:SendSoapMsg(cSoap)   // ;conOut("enviando mensagem para o servidor...")
			else
				cMsgSOAP := oWSDLST:GetSoapMsg()
//				cMsgSOAP:=StrTran(cMsgSOAP,"<?xml version='1.0' encoding='UTF-8' standalone='no' ?>",'')
				lRet := oWSDLST:SendSoapMsg()   // ;conOut("enviando mensagem para o servidor...")
			endif
			If lRet
				//Trata a resposta do WebService
				cXmlRet := oWSDLST:GetSoapResponse()
				If ! Empty( cXmlRet )
					// TrataRetPF( cXmlRet, cUser )
					xRet:= lRet := .T.
					::creturn := cXmlRet
					::lIOperacaoOK 	:= 	.T.
				Else
					Help( "", 1, "WSSinteseSVC 1 ", , "Nao foi poss?vel tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !", 1, 0 )
					::cErro += "Nao foi possÌvel tratar a resposta do WebService. A requisicao pode ou nao ter tido sucesso. Verifique !"
				Endif
			Else
				Help( "", 1, "WSSinteseSVC 2", , "Ocorreu um problema ao enviar a requisicao para Web Service da SÌntese: " + CRLF + oWSDLST:cError, 1, 0 )
				::cErro += "Ocorreu um problema ao enviar a requisicao para Web Service da SÌntese: "
			Endif
		Else
			Help( "", 1, "WSSinteseSVC 3", , "H· um problema com obter a lista de operaÁıes('EnviarOfertas') " + CRLF + oWSDLST:cError, 1, 0 )
			::cErro += "H· um problema com obter a lista de operaÁıes('EnviarOfertas') "
		Endif
		// 	if !(xRet)
		// 		if !(IsBlind())
		// 			::cErro += "WS - SÌntese - Enviar Oferta !" + CRLF + DecodeUTF8(oWSDLST:cError)
		// 			MsgAlert("Erro SendSoapMsg: " + DecodeUTF8(oWSDLST:cError))
		// 		endif
		// 		Return(lRet)
		// 	endif
		oXML:=Nil
	EndIf
Return(lRet)

User Function getObjXML(cXml)
	Local cError   := ""
	Local cWarning := ""
	Local cXmlFile := ""
	Local oXml := NIL
	cXmlFile := cXml
	oXml := XmlParser( cXmlFile, "_", @cError, @cWarning )
	If (oXml == NIL )
		MsgStop("Falha ao gerar Objeto XML : "+cError+" / "+cWarning)
		Return
	Endif
Return oXml

Static Function TrataRetPF( cXmlRet, cUser )
    Local cResultado := ""
    Local cErro := ""
    Local cIdCV8 := ""
    Local cCodSIAFI := ""
    //Trata a string de retorno e acerta as acentua??es
    cXmlRet := DecodeUTF8( cXmlRet )
    //Pega o resultado da requisi??o. Pode ser "FALHA", "SUCESSO" ou "INDEFINIDO"
    cResultado := GetSimples( cXmlRet, "<resultado>", "</resultado>" )
    //Se for FALHA, pega as mensagens de erro
    If cResultado == "FALHA"        
        //Verifica se deu erro no WS (erro de SOAP) 
        cErro := GetSimples( cXmlRet, "<faultstring>", "</faultstring>" )       
        If ! Empty( cErro )
            cErro := CRLF + cErro
        Else
            cErro := GetMGS( cXmlRet )
        Endif
        //Inclu? a mensagem de erro no log de Transa??es 
        ProcLogIni( {}, "PF" + FX0->FX0_CODIGO, "PF" + FX0->FX0_CODIGO, @cIdCV8 )
        ProcLogAtu( "ERRO", STR0017, cResultado + CRLF + STR0008 + cUser + CRLF + cErro, , .T. ) //"Erro no envio da Programa??o Financeira: ", "Usu?rio SIAFI: "       
        Help( "", 1, "XMLRET1", , STR0018, 1, 0 ) //"N?o foi poss?vel incluir a Programa??o Financeira no SIAFI. Verifique o LOG de Transa??es para mais detalhes."
    ElseIf cResultado == "SUCESSO"              
        cCodSIAFI += GetSimples( cXmlRet, "<ano>", "</ano>" )
        cCodSIAFI += PADL( GetSimples( cXmlRet, "<numeroDocumento>", "</numeroDocumento>" ), TamSX3("FX0_CODIGO")[1], "0" )
        ProcLogIni( {}, "PF" + FX0->FX0_CODIGO, "PF" + FX0->FX0_CODIGO, @cIdCV8 )
        ProcLogAtu( "MENSAGEM", STR0019, cResultado + CRLF + STR0008 + cUser + CRLF + STR0022 + cCodSIAFI, , .T. ) //"Envio da programa??o Financeira: ", "Usu?rio SIAFI: ",  "C?digo PF: "
        RecLock( "FX0" )
        FX0->FX0_STATUS := "2"
        FX0->FX0_DTINCL := dDataBase
        FX0->FX0_CODSIA := cCodSIAFI
        FX0->( MsUnlock() )
        MsgInfo( STR0020 ) //"Programa??o Financeira inclu?da com sucesso no SIAFI."
    ElseIf cResultado == "INDEFINIDO"       
        ProcLogIni( {}, "PF" + FX0->FX0_CODIGO, "PF" + FX0->FX0_CODIGO, @cIdCV8 )
        ProcLogAtu( "MENSAGEM", STR0019, cResultado + CRLF + STR0008 + cUser, , .T. ) //"Envio da Programa??o Financeira: ", "Usu?rio SIAFI: "
        Help( "", 1, "XMLRET2", , STR0021, 1, 0 ) //"O retorno da inclus?o da Programa??o Financeira no SIAFI foi INDEFINIDO. A requisi??o pode ou n?o ter tido sucesso. Verifique no sistema SIAFI."
    Endif
Return Nil

static function ObterCli(cLogin,cChave,cCnpj)
	Local cTxtRet	:= ''
	default cCnpj 	:= ''
	default cChave 	:= ''
	cTxtRet	+= '<?xml version="1.0" encoding="ISO-8859-1"?>'
	cTxtRet	+= '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:tem="http://tempuri.org/">'
	cTxtRet	+=    '<soapenv:Header/>'
	cTxtRet	+=    '<soapenv:Body>'
	cTxtRet	+=       '<tem:ObterCliente>'
	cTxtRet	+=          '<tem:cnpjFornecedor>'+cLogin +'</tem:cnpjFornecedor>'
	cTxtRet	+=          '<tem:chave>'+ cChave +'</tem:chave>'
	cTxtRet	+=          '<tem:cnpjComprador>'+cCnpj+'</tem:cnpjComprador>'
	cTxtRet	+=       '</tem:ObterCliente>'
	cTxtRet	+=    '</soapenv:Body>'
	cTxtRet	+= '</soapenv:Envelope>'
return(cTxtRet)




Static function OBTCOT()
	Local cVarCot:=''
	cVarCot := '<?xml version="1.0" encoding="ISO-8859-1"?>'
	cVarCot += '<Cotacao>'
	cVarCot += '<Cd_Cotacao>100218142735665</Cd_Cotacao>'
	cVarCot += '<Cd_Comprador>01425358000145</Cd_Comprador>'
	cVarCot += '<Cd_Condicao_Pagamento>123</Cd_Condicao_Pagamento>'
	cVarCot += '<Dt_ Inicio_Cotacao>18/02/2010 14:30:00</Dt_Inicio_Cotacao>'
	cVarCot += '<Dt_ Fim_Cotacao>19/02/2010 18:00:00</Dt_Fim_Cotacao>'
	cVarCot += '<Dt_Validade_Preco>06/03/2010</Dt_Validade_Preco>'
	cVarCot += '<Dt_Entrega>25/03/2010, 25/04/2010</Dt_Entrega>'
	cVarCot += '<Ds_Filiais>000.000.000/0000-00, 111.111.111/1111-11, 222.222.222/2222-22</ Ds_Filiais>'
	cVarCot += '<Ds_Cotacao>‚ÄùMedicamentos Quinzenal ‚Äì Curva A‚Äù</Ds_Cotacao>'
	cVarCot += '<Nm_Usuario>‚Äúnome do usu√°rio da cota√ß√£o‚Äù</Nm_Usuario>'
	cVarCot += '<Ds_Observacao>‚Äútexto de observa√ß√£o da cota√ß√£o‚Äù</Ds_Observacao>'
	cVarCot += '<Produtos_Cotacao>'

	cVarCot += '<Produto_Cotacao>'
	cVarCot += '<Id_Produto_Sintese>045878</ Id_Produto_Sintese >'
	cVarCot += '<Cd_Produto_Comprador>130</Cd_Produto_Comprador>'
	cVarCot += '<Ds_Produto_Comprador>ATADURA GESSADA 13 FIOS 10CM X 3,0M</Ds_Produto_Comprador>'
	cVarCot += '<Ds_Unidade_Compra>Unidade</Ds_Unidade_Compra>'
	cVarCot += '<Ds_Complementar>Com selo de seguran√ßa</Ds_Complementar>'
	cVarCot += '<Qt_Produto_Total>1000</Qt_Produto_Total>'
	cVarCot += '<Catalogos>'
	cVarCot += '<Catalogo>'
	cVarCot += '<Cd_ProdutoERP>2222</Cd_ProdutoERP>'
	cVarCot += '<Qt_Embalagem>10</Qt_Embalagem>'
	cVarCot += '<Ds_Marca>Cremer</Ds_Marca>'
	cVarCot += '< Vl_Preco_Anterior >10,5999</ Vl_Preco_Anterior >'
	cVarCot += '</Catalogo>'
	cVarCot += '<Catalogo>'
	cVarCot += '<Cd_ProdutoERP>3333</Cd_ProdutoERP>'
	cVarCot += '<Qt_Embalagem>20</Qt_Embalagem>'
	cVarCot += '<Ds_Marca>Neve</Ds_Marca>'
	cVarCot += '< Vl_Preco_Anterior >11,4999</ Vl_Preco_Anterior >'
	cVarCot += '</Catalogo>'
	cVarCot += '</Catalogos>'
	cVarCot += '</Produto_Cotacao>'

	cVarCot += '<Produto_Cotacao>'
	cVarCot += '<Id_Produto_Sintese>045687</ Id_Produto_Sintese >'
	cVarCot += '<Cd_Produto_Comprador>131</Cd_Produto_Comprador>'
	cVarCot += '<Ds_Produto_Comprador>ATADURA GESSADA 13 FIOS 15CM X 3,0M</Ds_Produto_Comprador>'
	cVarCot += '<Ds_Unidade_Compra>Unidade</Ds_Unidade_Compra>'
	cVarCot += '<Ds_Complementar>Com selo de seguran√ßa</Ds_Complementar>'
	cVarCot += '<Qt_Produto_Total>1000</Qt_Produto_Total>'
	cVarCot += '<Catalogos>'
	cVarCot += '<Catalogo>'
	cVarCot += '<Cd_ProdutoERP>4444</Cd_ProdutoERP>'
	cVarCot += '<Qt_Embalagem>10</Qt_Embalagem>'
	cVarCot += '<Ds_Marca>Cremer</Ds_Marca>'
	cVarCot += '< Vl_Preco_Anterior >10,5999</ Vl_Preco_Anterior >'
	cVarCot += '</Catalogo>'
	cVarCot += '</Catalogos>'
	cVarCot += '</Produto_Cotacao>'
	cVarCot += '</Produtos_Cotacao>'
	cVarCot += '</Cotacao>'
return(cVarCoT)

static Function LFXMLPAR()
	Local aL33fP4r 	:= {}
	local nQtk 		:= 0
	AADD(aL33fP4r,{xFilial("SD1"),'WS_PSINURL' ,'C','WSDL URL PRODUCAO SINTESE'                ,'https://integracao.plataformasintese.com/integrationservice.asmx?WSDL','U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_HSINURL' ,'C','WSDL URL HOMOLOGACAO SINTESE'             ,'https://sintese-sandbox.bionexo.com/integrationservice.asmx?wsdl','U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_SINAMB'  ,'C','AMBIENTE SINTESE 1-HOMOLOGACAO,2-PRODUCAO','1','U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_SINLGN'  ,'C','Login na Sintese/ CNPJ  '                 ,SM0->M0_CGC,'U'})
	AADD(aL33fP4r,{xFilial("SD1"),'WS_SINCHV'  ,'C','Chave de Login Sintese  '                 ,Encode64('1'),'U'})
	If !(SX6->( DbSeek( aL33fP4r[1,nX6FIL] + aL33fP4r[1,nX6VAR])))
		if !(Isblind())
			FWAlertInfo("Criando os par‚metros para a Filial " + xFilial("SD1") + CRLF + " Colocar a chave recebida da SÌntese para a Filial " + CRLF + "no par‚metro WS_SINCHV." , "Par‚metros SÌntese")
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
