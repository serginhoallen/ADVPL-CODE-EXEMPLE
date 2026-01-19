#include "totvs.ch"
#include "rwmake.ch"


/*/{Protheus.doc} WsConfBol

Serviço de Confirmação de Recebimento de Boletos por e-mail
    
@author victorhugo
@since 17/09/2015
/*/
user function WsConfBol(aCookies, aPostParams, nProcId, aProcParams, cHttpPage)
	
	local nI 	  		:= 0
	local cHash			:= ""
	local cHashOk		:= ""
	local cCodEmp		:= ""
	local cCodFil		:= ""
	local cIds		 	:= "" 
	local cHtml			:= "" 	
	local aParams		:= aProcParams	
	local oBol			:= nil
	local oEnv			:= LibEnvironmentObj():newLibEnvironmentObj()
	
	if !getParams(aProcParams, @cHash, @cCodEmp, @cCodFil, @cIds)
		return getHtmlParamInvalidos()
	endIf 
	
	oEnv:setCompany(cCodEmp)  
	oEnv:setBranch(cCodFil)  	   
	oEnv:load()  
	
	oBol 	:= BoletosProtheus():new()	
	cHashOk := oBol:getHashConfEmail(cIds)
	
	if (cHash != cHashOk)
		return getHtmlParamInvalidos()
	endIf
	
	confRecebimento(cIds, @cHtml)	
	
	oEnv:close()
	
return cHtml

/**
 * Coleta os Parâmetros informados
 */
static function getParams(aParams, cHash, cCodEmp, cCodFil, cIds)
	
	local nI  := 0
	local lOk := .T.
	
	if (ValType(aParams) != "A") .or. (Len(aParams) == 0)
		return .F.
	endIf
	
	for nI := 1 to Len(aParams)
			
		cParam := AllTrim(Lower(aParams[nI,1]))
		cValor := aParams[nI,2]
		
		if (cParam == "hash")
			cHash := cValor
		elseIf (cParam == "codemp")
			cCodEmp := cValor
		elseIf (cParam == "codfil")
			cCodFil := cValor
		elseIf (cParam == "ids")
			cIds := cValor
		endIf
		
	next nI
	
	if Empty(cHash) .or. Empty(cCodEmp) .or. Empty(cCodFil) .or. Empty(cIds)
		lOk := .F.
	endIf
	
return lOk

/**
 * Retorna o Html de Parametros invalidos
 */
static function getHtmlParamInvalidos()
	
	local cHtml := ""
	
	cHtml := "<html>"
	cHtml += "<h1>Par&acirc;metros inv&aacute;lidos</h1>"
	cHtml += "</html>"
	
return cHtml

/**
 * Processa a Confirmacao do Recebimento
 */
static function confRecebimento(cIds, cHtml)
	
	local nI		:= 0
	local nValor	:= 0
	local cId		:= ""
	local cCliente	:= ""
	local cNomeCli	:= ""
	local cNumBanco	:= ""
	local cHoraConf	:= ""
	local dVencto	:= CtoD("")
	local dDataConf	:= CtoD("") 
	local aIds		:= StrTokArr(cIds, ",") 
	local oUtils	:= LibUtilsObj():newLibUtilsObj()
	local oSql 		:= LibSqlObj():newLibSqlObj()
	local oBol		:= BoletosProtheus():new() 
	local oWfHtml	:= TWfHtml():new("\boletos_protheus\email\confirma_email.html")	
	
	for nI := 1 to Len(aIds) 
		
		cId := aIds[nI]
		
		oBol:confRecebimento(cId, @dDataConf, @cHoraConf)
		
		getDadosTitulo(cId, @cCliente, @cNomeCli, @cNumBanco, @nValor, @dVencto) 
		
		aAdd((oWfHtml:valByName("tb.titulo")), cId)
		aAdd((oWfHtml:valByName("tb.numBanco")), cNumBanco)
		aAdd((oWfHtml:valByName("tb.valor")), oUtils:strAnyType(nValor, PesqPict("SE1", "E1_VALOR")))
		aAdd((oWfHtml:valByName("tb.vencimento")), DtoC(dVencto))
		aAdd((oWfHtml:valByName("tb.confirmacao")), DtoC(dDataConf)+" - "+cHoraConf)
		
	next nI
	
	oWfHtml:valByName("codigo_cliente", cCliente)
	oWfHtml:valByName("nome_cliente", cNomeCli)
	oWfHtml:valByName("nome_empresa", Capital(SM0->M0_NOMECOM))
	
	cHtml := oWfHtml:htmlCode()
		
return

/**
 * Coleta os dados de um Título a partir do ID
 */
static function getDadosTitulo(cId, cCliente, cNomeCli, cNumBanco, nValor, dVencto)
	
	local cQuery := ""
	local lSa1Exc:= !Empty(xFilial("SA1")) 
	local oSql 	 := LibSqlObj():newLibSqlObj()	
	
	cQuery := " SELECT A1_COD, A1_LOJA, A1_NOME, E1_NUMBCO, E1_ZZDVNN, E1_VALOR, E1_VENCTO "
	cQuery += " FROM %ZB6.SQLNAME% "
	cQuery += " 	INNER JOIN %SE1.SQLNAME% ON "
	cQuery += " 		E1_FILIAL = ZB6_FILIAL AND E1_PREFIXO = ZB6_PREFIX AND E1_NUM = ZB6_NUM AND E1_PARCELA = ZB6_PARC AND "
	cQuery += " 		E1_TIPO = ZB6_TIPO AND %ZB6.NOTDEL% "
	cQuery += " 	INNER JOIN %SA1.SQLNAME% ON "
	cQuery += "  		%SA1.XFILIAL% AND A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA AND %SA1.NOTDEL% " 
	cQuery += " WHERE %ZB6.XFILIAL% AND ZB6_IDCONF = '"+cId+"' AND %ZB6.NOTDEL% " 
	
	oSql:newAlias(cQuery)
	
	cCliente  := oSql:getValue("AllTrim(A1_COD)+'-'+AllTrim(A1_LOJA)") 
	cNomeCli  := oSql:getValue("A1_NOME")
	cNumBanco := oSql:getValue("AllTrim(E1_NUMBCO)+'-'+AllTrim(E1_ZZDVNN)")
	nValor    := oSql:getValue("E1_VALOR")
	dVencto   := oSql:getValue("StoD(E1_VENCTO)") 
	
	oSql:close() 
	
return
