#include "totvs.ch"
#include "Protheus.ch"
#INCLUDE "APWEBSRV.CH"
#DEFINE  JiraEP "https://jira.e-core.com/rest/"
Class ApiJiraEcore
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

	Method New()
	Method SLhttp()
	Method Reset()
End Class

/*
Em 29/12/21 - em Call com Fernando e Inácio.
Bearer Token usado para autenticação está em posse do usuário protheus.worklogs criado no AD.
Onde consultar o token:
https://jira.e-core.com/secure/ViewProfile.jspa > Personal Access Tokens

O usuário precisa ser membro dos seguintes grupos no AD:
jira-users
plugin-Tempo-Admins
Tempo-Users
*/


Method New() Class ApiJiraEcore
	local aRet := {}
	Self:cHttp 			:= JiraEP
	AAdd(aRet, "Content-Type: application/json; charset=UTF-8")
	AAdd(aRet, "Accept: application/json")
	AAdd(aRet, "Authorization: Bearer ODkxMzE4NjQyMzk3OhT5IQt6EnXcxzga8+CjcOe8KtnC")
	Self:aHeaderEnv     := aRet
	Self:cUrl			:= ""
	Self:cTipo			:= ""
	Self:cBody			:= ""
	Self:lSemAcento	:= .F.
	Self:lUpperCase	:= .F.
Return Self

Method Reset() Class ApiJiraEcore
	Self:cUrl			:= ""
	Self:cBody			:= ""
	Self:cTipo			:= ""
	Self:cResponse		:= ""
	Self:cHeaderRet		:= ""
	Self:jHeaderRet		:= '{}'
	Self:aHeaderEnv		:= {}
	Self:lSemAcento		:= .F.
	Self:lUpperCase		:= .F.
	Self:cHttp 			:= JiraEP
Return Self


Method SLhttp() Class ApiJiraEcore
	Local cUrl 			:= alltrim(Self:cHttp+Self:cUrl)
	Local aHeadStr 	    := Self:aHeaderEnv
	Local cBody  		:= Self:cBody
	Local cTipo         := Self:cTipo
	Local cRespRet      :=''
	Local nTimeOut 	    := 120
	Local cHeaderRet 	:= ""
	Local cJsonTxt      :='{}'
	Local nX :=0
	Default cTipo := "GET"
	Self:cResponse :=""
	//memowrit("C:\TEMP\URLENVIBS_" + FWTimeStamp() + '.TXT', cUrl + CRLF + cTipo +  CRLF + cBody + CRLF +VARINFO("aHeadStr",aHeadStr) )
	cRespRet := HTTPQuote( cUrl, cTipo,,cBody,nTimeOut,aHeadStr,@cHeaderRet)
	Self:cResponse:= cRespRet
	if len(alltrim(cHeaderRet))>0
		cJsonTxt:='{'
		nLines := MLCount( cHeaderRet )
		For nX := 2 To nLines
			cRetHead := alltrim(MemoLine( cHeaderRet, , nX ))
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
	Self:jHeaderRet:=cJsonTxt
	Self:cHeaderRet:=cHeaderRet
Return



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
		aNames := oJson:GetNames()'
		For nI := 1 to len(aNames)'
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


User Function e_Rest(XcUrl,c_wBody,c_wMetodo)
	Local cPostar:=''
	Local jHeadRet:=''
	Local oApi
	local aRet:={}
	default c_wBody := ''
	default c_wMetodo := "GET"
	oApi:=ApiJiraEcore():New()
	oApi:cUrl   := XcUrl
	oApi:cTipo  := c_wMetodo
	oApi:cBody  := c_wBody
	oApi:SLhttp()
	cPostar:=oApi:cResponse
	jHeadRet:=oApi:jHeaderRet
	AADD(aRet,{cPostar,jHeadRet})
	FreeObj(oApi)
Return(aRet)
