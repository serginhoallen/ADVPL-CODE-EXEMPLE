#include "totvs.ch"
#include "rwmake.ch"

#define EMAIL_NAO_ENVIADO		"1"
#define EMAIL_NAO_CONFIRMADO	"2"
 
 
/*/{Protheus.doc} RelBoletos

Relatórios de Boletos Bancários
    
@author victorhugo
@since 28/09/2015
/*/
user function RelBoletos()
	
	local bParams		:= {|| oParamBox:show() }
	local bProcRel		:= {|| procRel() }
	
	private lInfParams	:= .F.
		
	private cNome  		:= "RelBoletos"
 	private cTitulo 	:= "Boletos Bancários"
 	private cDescricao	:= "Relatório de "+cTitulo
 	
 	private oReport		:= nil
 	private oSection	:= nil	
 	private oEnv 		:= LibEnvironmentObj():newLibEnvironmentObj()
	private oParamBox 	:= LibParamBoxObj():newLibParamBoxObj(cNome) 
	
	private dDataDe  	:= CtoD("")
	private dDataAte 	:= CtoD("")
	private cPrefixoDe	:= ""
	private cPrefixoAte	:= ""
	private cClienteDe	:= ""
	private cClienteAte	:= ""
	private dVenctoDe  	:= CtoD("")
	private dVenctoAte 	:= CtoD("")
	private cBorderoDe	:= ""
	private cBorderoAte	:= ""	
	private cFiltroEmail:= "" 
	private aEmpresas	:= {} 	
	
	criaParams()
	
	oReport := TReport():new(cNome, cTitulo, bParams, bProcRel, cDescricao)
	oReport:setLandscape()
	oReport:printDialog()
	
return

/**
 * Criação dos parâmetros
 */
static function criaParams()
	
	local lOk 		:= .F.
	local oParam 	:= nil 
	
	oParamBox:setTitle(cTitulo)		
	
	oParam := LibParamObj():newLibParamObj("emissaoDe", "get", "Emissão De", "D", 60, 8) 
	oParamBox:addParam(oParam)
	
	oParam := LibParamObj():newLibParamObj("emissaoAte", "get", "Emissão Até", "D", 60, 8) 
	oParamBox:addParam(oParam)
	
	oParam := LibParamObj():newLibParamObj("prefixoDe", "get", "Prefixo De", "C", 12, Len(SE1->E1_PREFIXO)) 
	oParamBox:addParam(oParam)
	
	oParam := LibParamObj():newLibParamObj("prefixoAte", "get", "Prefixo Até", "C", 12, Len(SE1->E1_PREFIXO)) 
	oParamBox:addParam(oParam)
	
	oParam := LibParamObj():newLibParamObj("clienteDe", "get", "Cliente De", "C", 20, Len(SA1->A1_COD))
	oParam:setF3("SA1")  
	oParamBox:addParam(oParam)

	oParam := LibParamObj():newLibParamObj("clienteAte", "get", "Cliente Até", "C", 20, Len(SA1->A1_COD))
	oParam:setF3("SA1")  
	oParamBox:addParam(oParam)
	
	oParam := LibParamObj():newLibParamObj("vencimentoDe", "get", "Vencimento De", "D", 60, 8) 
	oParamBox:addParam(oParam)
	
	oParam := LibParamObj():newLibParamObj("vencimentoAte", "get", "Vencimento Até", "D", 60, 8) 
	oParamBox:addParam(oParam)
	
	oParam := LibParamObj():newLibParamObj("borderoDe", "get", "Bordero De", "C", 20, Len(SE1->E1_NUMBOR)) 
	oParamBox:addParam(oParam)
	
	oParam := LibParamObj():newLibParamObj("borderoAte", "get", "Bordero Até", "C", 20, Len(SE1->E1_NUMBOR)) 
	oParamBox:addParam(oParam)		
	
	oParam := LibParamObj():newLibParamObj("filtroEmail", "combo", "Envio de E-mail", "C", 60)
	oParam:setValues({"1=Não Enviados","2=Não Confirmados","3=Ambos"})    
	oParamBox:addParam(oParam)
	
return

/**
 * Processamento do Relatório
 */
static function procRel()			
	
	dDataDe  		:= oParamBox:getValue("emissaoDe")
	dDataAte 		:= oParamBox:getValue("emissaoAte")
	cPrefixoDe		:= oParamBox:getValue("prefixoDe")
	cPrefixoAte		:= oParamBox:getValue("prefixoAte")
	cClienteDe		:= oParamBox:getValue("clienteDe")
	cClienteAte		:= oParamBox:getValue("clienteAte")
	dVenctoDe  		:= oParamBox:getValue("vencimentoDe")
	dVenctoAte 		:= oParamBox:getValue("vencimentoAte")
	cBorderoDe		:= oParamBox:getValue("borderoDe")
	cBorderoAte		:= oParamBox:getValue("borderoAte")
	cFiltroEmail	:= oParamBox:getValue("filtroEmail")
	aEmpresas		:= oEnv:getCompanies("Selecione as Empresas/Filiais") 
	 
	if (Len(aEmpresas) == 0)
		return
	endIf 
	 
	criaSecoes()
	procImpressao()
	
	oEnv:restore() 
	
return

/**
 * Cria as Seções do Relatório
 */
static function criaSecoes()
	
	local lEndSection := .F.
	local lEndReport  := .F.
	
	oSection := TRSection():new(oReport)
	TRCell():new(oSection, "codEmp", nil, "Empresa", nil, 8)
	TRCell():new(oSection, "codFil", nil, "Filial", nil, 8)
	TRCell():new(oSection, "nomeEmpresa", nil, "Nome Empresa/Filial", nil, 8)
	TRCell():new(oSection, "dataGeracao", nil, "Dt Geracao", nil, 12)
	TRCell():new(oSection, "prefixo", nil, "Prefixo", nil, 5)
	TRCell():new(oSection, "numero", nil, "Numero", nil, 10)
	TRCell():new(oSection, "parcela", nil, "Parcela", nil, 5)
	TRCell():new(oSection, "tipo", nil, "Tipo", nil, 5)
	TRCell():new(oSection, "cliente", nil, "Cliente", nil, 10)
	TRCell():new(oSection, "loja", nil, "Loja", nil, 5)
	TRCell():new(oSection, "nomeCliente", nil, "Razão Social", nil, 30)
	TRCell():new(oSection, "vencimento", nil, "Vencto", nil, 12)
	TRCell():new(oSection, "dataBaixa", nil, "Dt Baixa", nil, 12)
	TRCell():new(oSection, "valor", nil, "Valor", PesqPict("SE1", "E1_VALOR"), 20)
	TRCell():new(oSection, "saldo", nil, "Saldo", PesqPict("SE1", "E1_SALDO"), 20)	
	TRCell():new(oSection, "banco", nil, "Banco", nil, 5)
	TRCell():new(oSection, "agencia", nil, "Agencia", nil, 8)
	TRCell():new(oSection, "conta", nil, "Conta", nil, 10)
	TRCell():new(oSection, "numeroBanco", nil, "Num.Banco", nil, 15)
	TRCell():new(oSection, "bordero", nil, "Bordero", nil, 10)
	TRCell():new(oSection, "dataEnvio", nil, "Dt Envio", nil, 12)
	TRCell():new(oSection, "dataConf", nil, "Dt Conf.", nil, 12)
	TRCell():new(oSection, "obs", nil, "Observações", nil, 40)	
	
return

/**
 * Processamento da Impressão
 */
static function procImpressao()
	
	local nI 		:= 0
	local nQtdBol	:= 0
	local aBoletos	:= {}
	
	MsAguarde({|| aBoletos := getBoletos(), nQtdBol := Len(aBoletos) }, "Aguarde", "Lendo boletos ...")
	
	oReport:setMeter(nQtdBol)
	oReport:startPage()
	oSection:init()
	
	for nI := 1 to nQtdBol
		oReport:incMeter()
		impBoleto(aBoletos[nI]) 	
	next nI	
	
	oSection:finish()	
	oReport:endPage()	
	
return

/**
 * Coleta os Boletos das Empresas/Filiais selecionadas
 */
static function getBoletos()
	
	local nI	   := 0
	local aBoletos := {}
	
	for nI := 1 to Len(aEmpresas)
		getBolEmpresa(aEmpresas[nI], @aBoletos)
 	next nI
	
return aBoletos

/**
 * Coleta os Boletos de uma Empresa/Filial
 */
static function getBolEmpresa(aEmpresa, aBoletos)
	
	local nI		:= 0
	local oSql		:= nil
	local oBoleto	:= nil	
	local aStruct	:= {}
	local cCampo	:= "" 
	local cCodEmp 	:= aEmpresa[1]
	local cCodFil 	:= aEmpresa[2] 
	
	oEnv:setCompany(cCodEmp)
	oEnv:setBranch(cCodFil)
	oEnv:load()		
	
	oSql 	:= getSqlBolEmpresa()	
	aStruct := oSql:getStruct()  
	
	oSql:goTop()
	while oSql:notIsEof()
	
		if !(oSql:getValue("CLIENTE") >= cClienteDe .and. oSql:getValue("CLIENTE") <= cClienteAte)
			oSql:skip()
			loop
		endIf
		
		if !Empty(oSql:getValue("VENCIMENTO")) .and. !(oSql:getValue("VENCIMENTO") >= dVenctoDe .and. oSql:getValue("VENCIMENTO") <= dVenctoAte)
			oSql:skip()
			loop
		endIf
		
		if existeBoleto(aBoletos, cCodEmp, cCodFil, oSql)
			oSql:skip()
			loop
		endIf
		
		oBoleto := LibKeyValuesObj():newLibKeyValuesObj()
		
		for nI := 1 to Len(aStruct)
			cCampo := AllTrim(aStruct[nI,1])
			oBoleto:put(cCampo, oSql:getValue(cCampo)) 
		next nI
		
		oBoleto:put("codEmp", cCodEmp)
		
		setNomeEmpresa(@oBoleto)
		setObs(@oBoleto)
		
		aAdd(aBoletos, oBoleto)
 		
		oSql:skip()
	endDo
	
	oSql:close() 
	
return

/**
 * Verifica se o boleto já foi adiciona no array de boletos
 */
static function existeBoleto(aBoletos, cCodEmp, cCodFil, oSql)
	
	local nI  	  := 0
	local oBoleto := nil
	local cIdExist:= "" 
	local cIdNovo := cCodEmp+oSql:getValue("AllTrim(Str(ID))")  
	
	for nI := 1 to Len(aBoletos)
		
		oBoleto	 := aBoletos[nI]
		cIdExist := oBoleto:get("codEmp")+AllTrim(Str(oBoleto:get("id"))) 		 
		
		if (cIdNovo == cIdExist)
			return .T.
		endIf 
		
	next nI
	
return .F.

/**
 * Define o Nome da Empresa/Filial do Boleto
 */
static function setNomeEmpresa(oBoleto)
	
	local oEnv := LibEnvironmentObj():newLibEnvironmentObj()
	
	oEnv:setCompany(oBoleto:get("codEmp"))
	oEnv:setBranch(oBoleto:get("codFil"))
	
	oBoleto:put("nomeEmpresa", AllTrim(Capital(oEnv:getNameCompany()))+" / "+AllTrim(Capital(oEnv:getNameBranch())))
	
return

/**
 * Define as Observações do Boleto
 */
static function setObs(oBoleto)
	
	local cObs := "Boleto Ok"
	
	if Empty(oBoleto:get("E1_NUM"))
		cObs := "Boleto sem relacionamento com o Título"
	elseIf (oBoleto:get("E1_NUMBCO") != oBoleto:get("NUMEROBANCO"))
		cObs := "Número no Banco divergente entre o Boleto (ZB6) e o Título (SE1)" 
	elseIf (oBoleto:get("E1_NUMBOR") != oBoleto:get("BORDERO"))
		cObs := "Bordero divergente entre o Boleto (ZB6) e o Título (SE1)"	 		 	
	endIf
	
	oBoleto:put("obs", cObs) 
	
return

/**
 * Retorna o objeto SQL dos boletos da empresa posicionada
 */
static function getSqlBolEmpresa()
	
	local oSql 	 		:= LibSqlObj():newLibSqlObj()
	local cQuery 		:= "" 
	local cExpCliente	:= oSql:isNullExp("E1_CLIENTE", "CLIENTE")
	local cExpLoja		:= oSql:isNullExp("E1_LOJA", "LOJA")
	local cExpNomeCli	:= oSql:isNullExp("A1_NOME", "NOMECLIENTE")
	local cExpVencto	:= oSql:isNullExp("E1_VENCTO", "VENCIMENTO")
	local cExpDtBaixa	:= oSql:isNullExp("E1_BAIXA", "DATABAIXA")
	local cExpValor		:= oSql:isNullExp("E1_VALOR", "VALOR", "0")
	local cExpSaldo		:= oSql:isNullExp("E1_VALOR", "SALDO", "0")
	local cExpNumBco	:= oSql:isNullExp("E1_NUMBCO")
	local cExpNumBor	:= oSql:isNullExp("E1_NUMBOR")
	local cExpNumero	:= oSql:isNullExp("E1_NUM") 
	
	cQuery := " SELECT ZB6_FILORI CODFIL, ZB6_DATA DATAGERACAO, ZB6_PREFIX PREFIXO, ZB6_NUM NUMERO, ZB6_PARC PARCELA, ZB6_TIPO TIPO, "	
	cQuery += " 	   ZB6_BANCO BANCO, ZB6_AGEN AGENCIA, ZB6_CONTA CONTA, ZB6_NUMBCO NUMEROBANCO, "
	cQuery += "		   ZB6_NUMBOR BORDERO, ZB6_DTENV DATAENVIO, ZB6_DTCONF DATACONF, ZB6.R_E_C_N_O_ ID, "
	cQuery += "		   "+cExpCliente+", "+cExpLoja+", "+cExpNomeCli+", "+cExpVencto+", "+cExpDtBaixa+", "+cExpValor+", "
	cQuery += 		   cExpSaldo+", "+cExpNumBco+", "+cExpNumBor+", "+cExpNumero	
	cQuery += " FROM %ZB6.SQLNAME% "
	cQuery += " 	LEFT JOIN %SE1.SQLNAME% ON "
	cQuery += "			E1_FILIAL = ZB6_FILIAL AND E1_PREFIXO = ZB6_PREFIX AND E1_NUM = ZB6_NUM AND E1_PARCELA = ZB6_PARC AND "
	cQuery += "			E1_TIPO = ZB6_TIPO AND %SE1.NOTDEL% "
	cQuery += " 	LEFT JOIN %SA1.SQLNAME% ON "
	cQuery += "			%SA1.XFILIAL% AND A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA AND %SA1.NOTDEL% "
	cQuery += " WHERE %ZB6.XFILIAL% AND ZB6_DATA BETWEEN '"+DtoS(dDataDe)+"' AND '"+DtoS(dDataAte)+"' AND "
	cQuery += "		  ZB6_PREFIX BETWEEN '"+cPrefixoDe+"' AND '"+cPrefixoAte+"' AND "
	cQuery += "		  ZB6_NUMBOR BETWEEN '"+cBorderoDe+"' AND '"+cBorderoAte+"' AND %ZB6.NOTDEL% "
	if (cFiltroEmail == EMAIL_NAO_ENVIADO)
		cQuery += " AND ZB6_DTENV = ' ' "
	elseIf (cFiltroEmail == EMAIL_NAO_CONFIRMADO)
		cQuery += " AND ZB6_DTCONF = ' ' "
	endIf
	cQuery += " ORDER BY 1,2,3,4,5 " 					
	
	oSql:newAlias(cQuery)
	
	oSql:setField("DATAGERACAO", "D")
	oSql:setField("VENCIMENTO", "D")
	oSql:setField("DATABAIXA", "D")
	oSql:setField("DATAENVIO", "D")
	oSql:setField("DATACONF", "D")
	
return oSql

/**
 * Impressão dos dados de um Boleto
 */
static function impBoleto(oBoleto, aStruct)
	
	local nI	  := 0
	local oCell	  := nil
	local aCampos := oBoleto:getAllKeys()
	
	for nI := 1 to Len(aCampos)
		oCell := oSection:cell(aCampos[nI])
		if (ValType(oCell) != "U")  
			oCell:setValue(oBoleto:get(aCampos[nI]))
		endIf			
	next nI	
	
	oSection:printLine()
	
return