#include "totvs.ch"
#include "Protheus.ch"
#INCLUDE "APWEBSRV.CH"

Class eBankXML
	Data cToken
	Data cResponse
	Data cHeaderRet
	Data jHeaderRet
	Data aHeaderEnv
	Data cTipo         // Receberá GET,POST,PUT,PATCH
	Data cHttp
	Data cUrl
	Data lSemAcento
	Data lUpperCase
	Data cBody
	Data cTKT_URL 	
	Data cCBR_URL 	
	Method New()
	Method SLhttp()
	Method Reset()
End Class

Method New() Class eBankXML
	::cTKT_URL 	:= "https://ymbdlb.santander.com.br/dl-ticket-services/TicketEndpointService"  // ENDPOINT DO TICKET 
	::cCBR_URL 	:= "https://ymbcash.santander.com.br/ymbsrv/CobrancaV2EndpointService" //COBRANCA_ENDPOINT
	::cHttp 	:= ::cTKT_URL
	::aHeaderEnv    := {}
	::cUrl			:= ""
	::cTipo			:= ""
	::cBody			:= ""
	::lSemAcento	:= .F.
	::lUpperCase	:= .F.
Return Self

Method Reset() Class eBankXML
	::cUrl			:= ""
	::cBody			:= ""
	::cTipo			:= ""
	::cResponse		:= ""
	::cHeaderRet		:= ""
	::jHeaderRet		:= '{}'
	::aHeaderEnv		:= {}
	::lSemAcento		:= .F.
	::lUpperCase		:= .F.
	::cHttp 			:= ::cTKT_URL
Return Self

Method SLhttp() Class eBankXML
	local aRet := {}
	Local cUrl 			:= alltrim(Self:cHttp+Self:cUrl)
	Local cRespRet      :=''
	Local nTimeOut 	    := 120
	Local cJsonTxt      :='{}'
	Local cCampo,cConteudo	:=''
	Local nX :=0
	::cHeaderRet 	:= ""
	AAdd(aRet, "Content-type: text/xml; charset=UTF-8")
	AAdd(aRet, "Accept: text/xml")
	AAdd(aRet, "Content-length: " + str(len(::cBody)))
	::aHeadStr	:=aRet
	::cResponse :=""
	cRespRet := HTTPSPost( cUrl, cCert, cKey, cPass, "", ::cBody, nTimeOut, ::aHeadStr,@::cHeaderRet)
	// cRespRet := HTTPQuote( cUrl, ::cTipo,,::cBody,nTimeOut,::aHeadStr,@::cHeaderRet)
	::cResponse:= cRespRet
	if len(alltrim(::cHeaderRet))>0
		cJsonTxt:='{'
		nLines := MLCount( ::cHeaderRet )
		For nX := 2 To nLines
			cRetHead := alltrim(MemoLine( ::cHeaderRet, , nX ))
			if !("Link"$cRetHead)
				if !("<htt"$cRetHead)
					cRetHead := STRTRAN(cRetHead,'"','')
					nPos2Dot:= AT( ':', cRetHead )
					if nPos2Dot>0
						cCampo:= alltrim(left(cRetHead,(nPos2Dot-1) ))
						cConteudo := alltrim(Substr(cRetHead,(nPos2Dot+1),(len(cRetHead)-(nPos2Dot))))
						cJsonTxt+='"'+cCampo+'":"'+cConteudo + '"' + iif(nX<nLines,',','')
					endif
				endif
			endif
		Next nX
		cJsonTxt+='}'
	endif
	::jHeaderRet:=cJsonTxt
	::cHeaderRet:=cHeaderRet
Return


User function TSTXML33
	oWsdl := TwsdlManager():New()
	oWsdl:cSSLCertFile     := cCert
	oWsdl:cSSLKeyFile      := cKey
	oWsdl:cSSLKeyPwd       := cPass   
	oWsdl:bNoCheckPeerCert := .T. 
	//Realiza o Parse da URL com o EndPoint
	If oWsdl:ParseURL( cURL ) 
		aOps := oWsdl:ListOperations() 
		If len(aOps) > 0  
			cOper := aOps[1][1]
			//Seta a Operacao		 
			If oWsdl:SetOperation(cOper)
				//Envia o SOAP			
				oWsdl:SendSoapMsg(EncodeUTF8(cXml))
				cSoap := (oWsdl:GetSoapResponse() )
		    EndIf
		Else
			lRet   := .F.
			cError := STR0012 //"N? foi poss?el realizar a comunicacao: Nao foi possivel encontrar a lista de Operacoes do WebService"
		Endif		    
	EndIf  
	If Empty(cSoap)
		cError := STR0013 //"N? foi poss?el realizar a comunicacao: Operadora Fora do Ar"
	Else
		PtLogPTWeb(aParam[6],cSoap,"Resposta do EndPoint","Soap Recebido:")
	EndIf

	//Processa a resposta de erro
	If !lRet .And. !Empty(oWsdl:cError)
		If (nAt := At('FAULT STRING:',Upper(oWsdl:cError)) ) > 0 
			cError := STR0014 + Substr(oWsdl:cError,nAt+len('FAULT STRING:'),len(oWsdl:cError)) //"N? foi poss?el realizar a comunicacao: "
		Else
			cError := STR0014 + oWsdl:cError // "N? foi poss?el realizar a comunicacao: "
		EndIf	
		lRet := .F.
	EndIf 
EndIf
freeObj(oWsdl)               
oWsdl := nil

return



/*
User Function DoPArser(oJSON,cJSON,aResult)
	Local cMsg
	If Empty(cJSON)
		Return("String Json vazia")
	Endif
	// Limpa o resultado 
	aSize(aResult,0)
	cMsg := oJSON:fromJson(cJSON)
	If !empty(cMsg)
		If len(cMsg)>512
			cMsg := left(cMsg,512)
		Endif
		//MsgStop(cMsg,"JSON Parse Error")
	Else
		BuildResult(oJSON,@aResult,"",left(cJson,1)=="[")
		aSort(aResult)
	Endif
Return(cMsg)
*/
// ----------------------------------------------------------------------------                                 
// Faz o parser de um arquivo JSON

// ----------------------------------------------------------------------------                                 
// Monta um Array de resultados com os dados obtidos do Objeto 
// Gera e varre o Objeto JSON recursivamente, gerando os caminhos de acesso 
// aos dados e estrutura de objetos do JSON    
STATIC Function BuildResult(oJSON,aResult,cPath,lBeginArray)
	Local cRow
	Local aNames , nI
	Local lIsJson := .F.
	Local lIsArray := .F.
	Local xValue

	DEFAULT aResult := {}
	DEFAULT cPath := ''
	DEFAULT lBeginArray := .F.

	If !empty(cPath)
		cPath += "]["
	Endif
	IF valtype(oJson) == 'A' .or. ( valtype(oJson) == 'J' .and. lBeginArray )
		// O Objeto é um array, varre todos os elementos
		For nI := 1 to len(oJson)
			xValue := oJson[nI]
			lIsJson := ( valtype(xValue) = 'J' )
			lIsArray := ( valtype(xValue) = 'A' )
//			cRow := 'oJson['+cPath+cValToChar(nI)+'] // Tipo ['+valtype(xValue)+']'
			cRow := "["+cPath+cValToChar(nI)+"]"
			If lIsJson .or. lIsArray
				If lIsArray
					// cRow += ' Elementos ['+cValToChar(len(xValue))+']'
				Endif
				BuildResult(xValue,aResult,cPath+str(nI,4),.F.)
			ElseIf valtype(xValue) != 'U'
			//	cRow += ' Conteudo ['+cValToChar(xValue)+']'
				aadd(aResult,cRow)
			Endif
		Next
	ElseIf valtype(oJson) == 'J'
		// Identifica a lista de propriedades do objeto JSON
		// Varre a lista avaliando todas as propriedades
		aNames := oJson:GetNames()
		For nI := 1 to len(aNames)
			xValue := oJson[aNames[nI]]
			lIsJson := ( valtype(xValue) = 'J' )
			lIsArray := ( valtype(xValue) = 'A' )
//			cRow := 'oJson['+cPath+'"'+aNames[nI]+'"] // Tipo ['+valtype(xValue)+']'
			cRow := "["+cPath+"'"+aNames[nI]+"']"
			If lIsJson .or. lIsArray
				If lIsArray
				//	cRow += ' Elementos ['+cValToChar(len(xValue))+']'
				Endif
				aadd(aResult,cRow)
				BuildResult(xValue,aResult,cPath+"'"+aNames[nI]+"'",.F.)
			ElseIf valtype(xValue) != 'U'
				//cRow += ' Conteudo ['+cValToChar(xValue)+']'
				aadd(aResult,cRow)
			Endif
		Next
	Endif
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLTWsdlMan
Gera os arquivos .pem para conectar com o WebService

@author  Renan Sakai
@version P12
@since   24/11/2016   

Parametros: 
   [1] - Caminho do PFX
   [2] - Caminho do Certificado
   [3] - Caminho da Key
   [4] - Senha do Certificado   
   [5] - Url do EndPoint
   [6] - Codigo da transacao para log
/*/
//-------------------------------------------------------------------   
Function PLTWsdlMng(cXml,aParam) 
Local oWsdl       
Local cPFX   := aParam[1]
Local cCert  := aParam[2]
Local cKey   := aParam[3] 
Local cPass  := aParam[4]
Local cError := ""    
Local cSoap  := ""           
Local cUrl   := aParam[5]   
Local lRet   := .T.
Local nAt    := 0

//Extrai o Cert do arquivo PFX
If !File(cCert)
	If !PFXCert2PEM( cPFX, cCert, @cError, cPass )
		cError += STR0009 + Chr(10) //"N? foi poss?el gerar o arquivo Cert."
		lRet := .F.
	EndIf
EndIf

//Extrai a Key do arquivo PFX
If !File(cKey)
	If !PFXKey2PEM( cPFX, cKey, @cError, cPass )
		cError += STR0010 + Chr(10) //"N? foi poss?el gerar o arquivo Key."      
		lRet := .F.
	EndIf        
EndIf

If !File(cPFX)
	cError += STR0011 + Chr(10) //"Certificado n? encontrado" 
	lRet := .F.
EndIf
If lRet

	oWsdl := TwsdlManager():New()
	oWsdl:cSSLCACertFile 	:= cCa"
  	oWsdl:cSSLCertFile     	:= cCert
	oWsdl:cSSLKeyFile      	:= cKey
	oWsdl:cSSLKeyPwd       	:= cPass   
	oWsdl:bNoCheckPeerCert 	:= .T. 
	//Realiza o Parse da URL com o EndPoint
	If oWsdl:ParseURL( cURL ) 
		aOps := oWsdl:ListOperations() 
		If len(aOps) > 0  
			cOper := aOps[1][1]
			//Seta a Operacao		 
			If oWsdl:SetOperation(cOper)
				//Envia o SOAP			
				oWsdl:SendSoapMsg(EncodeUTF8(cXml))
				cSoap := (oWsdl:GetSoapResponse() )
		    EndIf
		Else
			lRet   := .F.
			cError := STR0012 //"N? foi poss?el realizar a comunicacao: Nao foi possivel encontrar a lista de Operacoes do WebService"
		Endif		    
	EndIf  
	If Empty(cSoap)
		cError := STR0013 //"N? foi poss?el realizar a comunicacao: Operadora Fora do Ar"
	Else
		PtLogPTWeb(aParam[6],cSoap,"Resposta do EndPoint","Soap Recebido:")
	EndIf

	//Processa a resposta de erro
	If !lRet .And. !Empty(oWsdl:cError)
		If (nAt := At('FAULT STRING:',Upper(oWsdl:cError)) ) > 0 
			cError := STR0014 + Substr(oWsdl:cError,nAt+len('FAULT STRING:'),len(oWsdl:cError)) //"N? foi poss?el realizar a comunicacao: "
		Else
			cError := STR0014 + oWsdl:cError // "N? foi poss?el realizar a comunicacao: "
		EndIf	
		lRet := .F.
	EndIf 
EndIf
freeObj(oWsdl)               
oWsdl := nil
Return({lRet,cSoap,cError})      

user function tstwsdl()
  Local cURL := "https://myurl"
  Local oWsdl
   
  oWsdl := TwsdlManager():New()
   
  oWsdl:cSSLCACertFile := "\CA.pem"
  oWsdl:cSSLCertFile   := "\certif_cert.pem"
  oWsdl:cSSLKeyFile    := "\certif_key.pem"
  oWsdl:cSSLKeyPwd     := "password" //se necessário
   
  if oWsdl:ParseURL( cURL ) == .F.
    conout( "Erro: " + oWsdl:cError )
  else
    conout( "Sucesso" )
  endif
return




Static Function TktErr(nCodErr)
Local aErros:={}
aadd(aErros,{0,"Ticket validado ok"})
aadd(aErros,{1,"Erro, dados de entrada inválidos"})
aadd(aErros,{2,"Erro interno de criptografia"})
aadd(aErros,{3,"Erro, Ticket já utilizado anteriormente"})
aadd(aErros,{4,"Erro, Ticket gerado para outro sistema"})
aadd(aErros,{5,"Erro, Ticket expirado"})
aadd(aErros,{6,"Erro interno (dados)"})
aadd(aErros,{7,"Erro interno (timestamp)"})
return(aErros[nCodErr+1,2])

static Function BnkErrs(cCodErr)
Local aErros:={}
aadd(aErros,{"@ERYKE0001","Título existente"})
aadd(aErros,{"00000","Título registrado em cobrança"})
aadd(aErros,{"00001","Nosso número inválido / incompatível"})
aadd(aErros,{"00007","Espécie do documento inválida"})
aadd(aErros,{"00016","Data de vencimento inválida"})
aadd(aErros,{"00026","Data de vencimento maior que 10 anos"})
aadd(aErros,{"00057","CEP do sacado incorreto"})
aadd(aErros,{"00058","CPF / CNPJ incorreto"})
aadd(aErros,{"00059","Abatimento + Segundo Desconto deve ser menor que o valor do título"})
aadd(aErros,{"00060","Abatimento + Terceiro Desconto deve ser menor que o valor do título"})
aadd(aErros,{"00075","Segundo Desconto maior ou igual ao valor do título"})
aadd(aErros,{"00076","Terceiro Desconto maior ou igual ao valor do título"})
aadd(aErros,{"00086","Data do segundo Desconto inválido"})
aadd(aErros,{"00087","Data do terceiro Desconto inválido"})
aadd(aErros,{"00093","Valor do título não informado"})
aadd(aErros,{"00098","Data emissão inválida"})
aadd(aErros,{"00100","Data emissão maior que a data vencimento"})
aadd(aErros,{"00102","Endereço do sacado não informado"})
aadd(aErros,{"00103","Município do sacado não informado"})
aadd(aErros,{"00107","Unidade da federação incorreta"})
aadd(aErros,{"00113","Valor desconto inválido"})
aadd(aErros,{"00124","CEP do sacado não encontrado"})
aadd(aErros,{"00128","Código protesto inválido"})
aadd(aErros,{"00145","Tipo de documento inválido"})
aadd(aErros,{"00147","Quantidade de dias para protesto inválido"})
aadd(aErros,{"00160","Bairro do sacado não informado"})
aadd(aErros,{"00176","Registro não encontrado"})
aadd(aErros,{"00199","Tipo de documento do sacador/avalista inválido"})
aadd(aErros,{"00200","CPF/CNPJ do sacador/avalista não numérico"})
aadd(aErros,{"00201","CPF/CNPJ do sacador/avalista inválido"})
aadd(aErros,{"00202","Nome do sacador/avalista inválido"})
aadd(aErros,{"00391","Valor do segundo desconto não numérico"})
aadd(aErros,{"00393","Valor do terceiro desconto não numérico"})
aadd(aErros,{"00398","Segundo desconto não permitido"})
aadd(aErros,{"00399","Terceiro desconto não permitido"})
aadd(aErros,{"00408","Valor da primeira partilha inválida"})
aadd(aErros,{"00409","Código emitente da primeira partilha inválido"})
aadd(aErros,{"00410","Valor da segunda partilha inválida"})
aadd(aErros,{"00411","Código emitente da segunda partilha inválido"})
aadd(aErros,{"00412","Valor da terceira partilha inválida"})
aadd(aErros,{"00413","Código emitente da terceira partilha inválido"})
aadd(aErros,{"00414","Valor da quarta partilha inválida"})
aadd(aErros,{"00415","Código emitente da quarta partilha inválido"})
aadd(aErros,{"00416","Valor total da partilha diferente do valor do título"})
aadd(aErros,{"00422","Certificado inconsistente"})
aadd(aErros,{"00423","Estação não é do convênio"})
aadd(aErros,{"00424","Convênio não marcado para troca de mensagem para entrada online"})
aadd(aErros,{"00425","Ambiente marcado como teste e NSU não é de teste"})
aadd(aErros,{"00426","Ambiente marcado como produção com NSU de teste"})
aadd(aErros,{"00427","Valor nominal inválido para o tipo de pagamento"})
aadd(aErros,{"00428","Convenio não está ativo"})
aadd(aErros,{"00429","Tipo desconto inválido"})
aadd(aErros,{"00430","Isento com valor de desconto"})
aadd(aErros,{"00431","Campo nosso número não numérico"})
aadd(aErros,{"00432","Tipo de pagamento inválido"})
aadd(aErros,{"00433","Data limite desconto inválida"})
aadd(aErros,{"00434","Quantidade de pagamentos parciais inválido"})
aadd(aErros,{"00444","Tipo de valor inválido"})
aadd(aErros,{"00464","Percentual mínimo inválido, menor que mínimo permitido"})
aadd(aErros,{"00465","Percentual mínimo inválido, menor que máximo permitido"})
aadd(aErros,{"00468","Percentual máximo inválido, menor que mínimo permitido"})
aadd(aErros,{"00469","Percentual máximo inválido, maior que o máximo permitido"})
aadd(aErros,{"00470","Percentual máximo inválido, menor que o mínimo informado"})
aadd(aErros,{"00473","Valor mínimo inválido para o valor nominal zerado"})
aadd(aErros,{"00474","Valor mínimo inválido, maior que o valor do título"})
aadd(aErros,{"00475","Valor mínimo inválido, maior que o permitido"})
aadd(aErros,{"00479","Valor máximo inválido, menor que o valor do título"})
aadd(aErros,{"00480","Valor máximo inválido, menor que o valor mínimo informado"})
aadd(aErros,{"00482","Valor mínimo deve ser maior que zeros"})
nPos := aScan(aErros,{|x| x[1] == cCodErr })
RETURN(aErros[nPos,2])



/*/{Protheus.doc} eBankcob
Função que envia ( XML Cobrança Online ) para o Bancoo Santander do registro da SE1 e, que esta posicionada (tem que ser validada antes.)
@type function
@version 1.0
@author Daniel Assis
@since 5/30/2022
@param nOper, numeric, Numero da operação 1=Requisitar o Ticket, 2=Confirmar a inclusão di titulo com o ticket recebido.
@param cXmlEnv, character, Arquivo XML com os dados do Titulo Enviado.
@return array, Array contendo na primera posição o retorno(body) da requisição e a segunda posição contem o header de retorno.
/*/
User Function eBankcob(nOper,cXmlEnv)
	Local cPostar:=''
	Local jHeadRet:=''
	Local oApi
	local aRet:={}
	default c_wMetodo := "GET"
	oApi:=eBankXML():New()
	oApi:cUrl   := XcUrl
	oApi:cTipo  := c_wMetodo
	oApi:cBody  := cXmlEnv
	oApi:cHttp  := iif(nOper==1,oApi:cEP_TK_URL ,oApi:cEP_CB_URL)
	oApi:SLhttp()
	cPostar:=oApi:cResponse
	jHeadRet:=oApi:jHeaderRet
	AADD(aRet,{cPostar,jHeadRet})
	FreeObj(oApi)
Return(aRet)

