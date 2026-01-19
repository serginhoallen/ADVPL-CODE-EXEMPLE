#include "Protheus.ch"
#include "totvs.ch"
#INCLUDE "APWEBSRV.CH"
/*/{Protheus.doc} ApiJiraEcore
Classe responsavel pela conexão com a API do JIRA.
@type class
@version 1.0
@author Daniel Assis
@since 12/18/2024
/*/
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

//  /*
//  Em 29/12/21 - em Call com Fernando e Inácio.
//  Bearer Token usado para autenticação está em posse do usuário protheus.worklogs criado no AD.
//  Onde consultar o token:
//  https://jira.e-core.com/secure/ViewProfile.jspa > Personal Access Tokens
//  
//  O usuário precisa ser membro dos seguintes grupos no AD:
//  jira-users
//  plugin-Tempo-Admins
//  Tempo-Users
//  */

/*/{Protheus.doc} ApiJiraEcore::Reset
Metodo que inicializa as propriedades da Classe;
@type method
@version 1.0
@author Daniel Assis
@since 12/18/2024
/*/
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
	Self:cHttp 			:= U_GETUENDP(.F.)  // Função U_GETUENDP econtra-se no fonte LEEFJTKN.PRW  (Leef Token Jira Software)
    
Return Self
/*/{Protheus.doc} ApiJiraEcore::New
Metodo que inicializa as propriedades com o endpoint e o token
@type method
@version 1.0
@author Daniel Assis
@since 12/18/2024
@return variant, return_description
/*/
Method New() Class ApiJiraEcore
	local aRet := {}
	AAdd(aRet, "Content-Type: application/json; charset=UTF-8")
	AAdd(aRet, "Accept: application/json")
	AAdd(aRet, "Authorization: Bearer " +alltrim(U_GETOKEN(.F.) ))    // Função U_GETOKEN econtra-se no fonte LEEFJTKN.PRW  (Leef Token Jira Software)
	Self:cHttp 			:= U_GETUENDP(.F.) // Função U_GETUENDP econtra-se no fonte LEEFJTKN.PRW  (Leef Token Jira Software)
	Self:aHeaderEnv     := aRet
	Self:cUrl			:= ""
	Self:cTipo			:= ""
	Self:cBody			:= ""
	Self:lSemAcento	:= .F.
	Self:lUpperCase	:= .F.
Return Self

/*/{Protheus.doc} ApiJiraEcore::SLhttp
Metodo que executa a conexão/consumo da Api
@type method
@version 1.0
@author Daniel Assis
@since 12/18/2024
/*/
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
/*/{Protheus.doc} JiraRest
Funcção que usa a Classe para compilar de forma mais compacta as transações com a API.
@type function
@version 1.0
@author Daniel Assis
@since 12/18/2024
@param XcUrl, variant, Recurso que será utilizado pela API 
@param c_wBody, character, Parametros passados para o Body da Requisição.
@param c_wMetodo, character, Metodo da Requisição (GET,POST)
@return Array,Contendo 2 itens, 1- REsponse da Requisição executada. 2- Header retornado em Json
/*/
User Function JiraRest(XcUrl,c_wBody,c_wMetodo)
	Local cPostar:=''
	Local jHeadRet:=''
	Local oApi
	local aRet:={}
	default c_wBody := ''
	default c_wMetodo := "GET"
	oApi		:= ApiJiraEcore():New()
	oApi:cUrl   := XcUrl
	oApi:cTipo  := c_wMetodo
	oApi:cBody  := c_wBody
	oApi:SLhttp()
	cPostar:=oApi:cResponse
	jHeadRet:=oApi:jHeaderRet
	AADD(aRet,{cPostar,jHeadRet})
	FreeObj(oApi)
Return(aRet)



