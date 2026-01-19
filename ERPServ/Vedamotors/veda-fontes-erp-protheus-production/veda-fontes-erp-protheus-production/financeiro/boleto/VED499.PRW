/*
 ****************************************************************************************
 Fonte       : VED499
 Tipo        : Função
 Criado Por  : William Campana
 Criado Em   : 24/02/2025
 Descrição   : Job para geração de borderô contas a receber
 Obs         : Agendamento no Schedule a cada XX minutos diariamente

 Alterado Por: William Campana
 Alterado Em : 06/03/2025
 Descrição   : Inclusão de novas regras para geração do borderô:
                  Pegar somente títulos de clientes que não possuem RA ou NCC em aberto
                  Filtrar somente documentos que a forma de pagamento for BOL
 ****************************************************************************************
*/

#include "totvs.ch"
#include "topConn.ch"
#include "tbiConn.ch"

#define _INSERT 3


/*/{Protheus.doc} VED499
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 24/02/2025
/*/
User Function VED499(cEmpresaGp,cFilialEmp)
	local   aArea          as array

	private _cAlias        as character
	private _cESJobEsp     as character
	private _cESJobPre     as character
	private _cESJobTip     as character
	private _nESJobDia     as numeric
	private _aLog          as array
	private lMsErroAuto    as logical  // variavel de controle do execauto
	private lMsHelpAuto    as logical  // variavel de controle do execauto
	private lAutoErrNoFile as logical  // variavel de controle do execauto

	Conout("VED499 - Entrada - Data: "+DTOS(Date())+" | Hora: "+Time())
	Conout("")

	Conout("cEmpresaGp: "+cValToChar(cEmpresaGp))
	Conout("cFilialEmp: "+cValToChar(cFilialEmp))
	Conout("")

	if (select("SX2") == 0)
		prepare environment empresa "02" filial "01"
		/*RpcSetType(3)
	    RpcSetEnv(cEmpresaGp,cFilialEmp,,,,GetEnvServer(),{ })*/
	endIf

	aArea := fwGetArea()

	init()
	doProccess()

	closeAlias(@_cAlias)

	fwRestArea(aArea)

	/*
	if (select("SX2") == 0)
		RpcClearEnv()
	endIf
	*/

	Conout("VED499 - Saida - Data: "+DTOS(Date())+" | Hora: "+Time())
	Conout("")

return


/*/{Protheus.doc} init
Inicializacao variáveis privates
@type function
@version  1.0
@author william.campana
@since 24/02/2025
/*/
static function init()

	_cAlias        := getNextAlias()
	_cESJobEsp     := getMV("VD499JBESP", .f., "") 
	_cESJobPre     := formatIn(allTrim(getMV("VD499JBPRF", .f., "")), "|") 
	_cESJobTip     := formatIn(getMV("VD499JBTIP", .f., ""), "|") 
	_nESJobDia     := getMV("VD499JBDIA", .f., 0) 
	_aLog          := {}

	lMsErroAuto    := .f.
	lMsHelpAuto    := .t.
	lAutoErrNoFile := .t.

return


/*/{Protheus.doc} doProcess
Processamento 
@type function
@version  1.0
@author william.campana
@since 24/02/2025
/*/
static function doProccess()
	local aSEE as array
	local nX   as numeric

	aSEE := {}
	nX   := 0

	closeAlias(@_cAlias)

	aSEE := getDataSEE()

	if (!empty(aSEE))
		if (selectSE1())
			execute(aSEE)
		endIf
	else
		aadd(_aLog, {dToC(dDataBase), time(), "Registro na Tabela SEE NÃO Encontrado."})
	endIf

	sendMail()

return


/*/{Protheus.doc} getDataSEE
Recuperar conta que será gerado o bordero
@type function
@version  1.0
@author william.campana
@since 28/02/2025
@param aSEE, array, array de retorno com os dados do banco
/*/
static function getDataSEE()
	local aReturn as array
	local aTemp   as array
	local cAlias  as character

	aReturn := {}
	aTemp   := {}
	cAlias  := getNextAlias()

	beginSQL alias cAlias
      SELECT EE_CODIGO,
             EE_AGENCIA,
             EE_CONTA,
             EE_SUBCTA
      FROM   %table:SEE%
      WHERE  1          = 1
      AND    EE_XBORAUT = 'S'
      AND    %notDel%
	endSQL

	dbSelectArea(cAlias)
	(cAlias)->(dbGoTop())

	while (!(cAlias)->(eof()))
		aTemp := {}

		aadd(aTemp, (cAlias)->(EE_CODIGO))
		aadd(aTemp, (cAlias)->(EE_AGENCIA))
		aadd(aTemp, (cAlias)->(EE_CONTA))
		aadd(aTemp, (cAlias)->(EE_SUBCTA))

		aadd(aReturn, aTemp)

		(cAlias)->(dbSkip())
	endDo

	closeAlias(@cAlias)

return (aReturn)


/*/{Protheus.doc} selectSE1
Selecao de dados da SE1
@type function
@version  1.0
@author william.campana
@since 24/02/2025
@return logical, .t., .f.

@history 06/03/2025, william.campana, juncao com SF2 e SE4 para pegar somente o que é forma de pagamento BOL
/*/
static function selectSE1()
	local lReturn as logical
	local nCount  as numeric
	local cWhere  as character

	lReturn := .f.
	nCount  := 0
	cWhere  := "%" + getWhere() + "%"

	beginSQL alias _cAlias
      SELECT SE1.E1_FILIAL,
             SE1.E1_PREFIXO,
             SE1.E1_NUM,
             SE1.E1_PARCELA,
             SE1.E1_TIPO,
             SE1.E1_CLIENTE,
             SE1.E1_LOJA,
             SA1.A1_BCO1
      FROM       %table:SE1% SE1 (NOLOCK)
      INNER JOIN %table:SA1% SA1 (NOLOCK) ON  SA1.A1_FILIAL  = %xFilial:SA1%
                                          AND SA1.A1_COD     = SE1.E1_CLIENTE
                                          AND SA1.A1_LOJA    = SE1.E1_LOJA
      INNER JOIN %table:SF2% SF2 (NOLOCK) ON  SF2.F2_FILIAL  = SE1.E1_FILIAL
                                          AND SF2.F2_DOC     = SE1.E1_NUM
                                          AND SF2.F2_SERIE   = SE1.E1_SERIE
                                          AND SF2.F2_CLIENTE = SE1.E1_CLIENTE
                                          AND SF2.F2_LOJA    = SE1.E1_LOJA
                                          AND SF2.%notDel%
      INNER JOIN %table:SE4% SE4 (NOLOCK) ON  SE4.E4_FILIAL  = %xFilial:SE4%
                                          AND SE4.E4_CODIGO  = SF2.F2_COND
                                          AND SE4.%notDel%
      %exp:cWhere%
      AND SE1.%notDel%
      AND SA1.%notDel%  
      ORDER BY SA1.A1_BCO1    
	endSQL

	(_cAlias)->(dbGoTop())
	count to nCount

	(_cAlias)->(dbGoTop())

	lReturn := nCount > 0

return (lReturn)


/*/{Protheus.doc} getWhere
Recuperar a clausula where da seleção dos contas a receber
@type function
@version  1.0
@author william.campana
@since 28/02/2025
@return character, clausula where formatada

@history 06/03/2025, william.campana, filtro da forma BOL
/*/
static function getWhere()
	local cReturn as character

	cReturn := ""
	cReturn += "WHERE 1            = 1     "
	cReturn += "AND SE4.E4_FORMA   = 'BOL' "
	cReturn += "AND SE1.E1_SITUACA = '0'   "
	cReturn += "AND SE1.E1_SALDO   > 0     "
	cReturn += "AND SE1.E1_EMISSAO >=     '" + dToS(dDataBase - _nESJobDia) + "' "

	cReturn += iif(!empty(_cESJobPre), "AND SE1.E1_PREFIXO IN " + _cESJobPre + " ", "")
	cReturn += iif(!empty(_cESJobTip), "AND SE1.E1_TIPO IN "    + _cESJobTip + " ", "")

	cReturn := allTrim(cReturn) + " "

return (cReturn)



/*/{Protheus.doc} execute
Executar a criação do bordero
@type function
@version  1.0
@author william.campana
@since 28/02/2025
@param aSEE, array, array contendo dados da SEE
/*/
static function execute(aSEE as array)
	local aTemp   as array
	local aSE1    as array
	local aSEA    as array
	local cError  as character
	local cFilter as character
	local nX      as numeric

	for nX := 1 to len(aSEE)
		aTemp   := {}
		aSE1    := {}
		aSEA    := {}
		cError  := ""
		cFilter := "A1_BCO1 == " + putAspas(aSEE[nX][1])

		aadd(aSEA, {"AUTBANCO" ,   padR(aSEE[nX][01], fwTamSX3("A6_COD")[1])})
		aadd(aSEA, {"AUTAGENCIA",  padR(aSEE[nX][02], fwTamSX3("A6_AGENCIA")[1])})
		aadd(aSEA, {"AUTCONTA",    padR(aSEE[nX][03], fwTamSX3("A6_NUMCON")[1])})
		aadd(aSEA, {"AUTSITUACA",  padR("1",          fwTamSX3("E1_SITUACA")[1])})
		aadd(aSEA, {"AUTNUMBOR",   padR("",           fwTamSX3("E1_NUMBOR")[1])})
		aadd(aSEA, {"AUTSUBCONTA", padR(aSEE[nX][04], fwTamSX3("EA_SUBCTA")[1])})
		aadd(aSEA, {"AUTESPECIE",  padR(_cESJobEsp,   fwTamSX3("EA_ESPECIE")[1])})
		aadd(aSEA, {"AUTBOLAPI",   .t.})

		(_cAlias)->(dbClearFilter())
		(_cAlias)->(dbSetFilter({|| &(cFilter)}, cFilter))
		(_cAlias)->(dbGoTop())

		while (!(_cAlias)->(eof()))
			if (existNCCRA())
				(_cAlias)->(dbSkip())
				loop
			endIf

			aTemp := {}

			aadd(aTemp, {"E1_FILIAL",  (_cAlias)->(E1_FILIAL)})
			aadd(aTemp, {"E1_PREFIXO", (_cAlias)->(E1_PREFIXO)})
			aadd(aTemp, {"E1_NUM",     (_cAlias)->(E1_NUM)})
			aadd(aTemp, {"E1_PARCELA", (_cAlias)->(E1_PARCELA)})
			aadd(aTemp, {"E1_TIPO",    (_cAlias)->(E1_TIPO)})

			aadd(aSE1, aTemp)

			(_cAlias)->(dbSkip())
		endDo

		if (!empty(aSE1))
			msExecAuto({|x, y| fina060(x, y)}, _INSERT, {aSEA, aSE1})

			if (lMsErroAuto)
				aEval(getAutoGRLog(), {|x| cError += x + CRLF})
				aadd(_aLog, {dToC(dDataBase), time(), cError})
			endIf
		endIf
	next nX

	(_cAlias)->(dbClearFilter())

return

/*/{Protheus.doc} existNCCRA
Validar a existência de RA e NCC em aberto
@type function
@version  1.0
@author william.campana
@since 06/03/2025
@return logical, .t., .f.
/*/
static function existNCCRA()
	local lReturn    as logical
	local cAlias     as character
	local cE1Filial  as character
	local cE1Cliente as character
	local cE1Loja    as character

	lReturn    := .f.
	cAlias     := getNextAlias()
	cE1Filial  := (_cAlias)->(E1_FILIAL)
	cE1Cliente := (_cAlias)->(E1_Cliente)
	cE1Loja    := (_cAlias)->(E1_Loja)

	beginSQL alias cAlias
      SELECT COUNT(*) AS QT_REG
      FROM %table:SE1% SE1 (NOLOCK)
      WHERE SE1.%notDel%
      AND   SE1.E1_FILIAL  = %exp:cE1Filial%
      AND   SE1.E1_CLIENTE = %exp:cE1Cliente%
      AND   SE1.E1_LOJA    = %exp:cE1Loja%
      AND   SE1.E1_TIPO   IN ('RA', 'NCC')
      AND   SE1.E1_SALDO   > 0
	endSQL

	dbSelectArea(cAlias)
	(cAlias)->(dbGoTop())

	if (!(cAlias)->(eof()))
		lReturn := (cAlias)->(QT_REG) > 0
	endIf

	closeAlias(@cAlias)

return (lReturn)


/*/{Protheus.doc} closeAlias
Fechar alias aberto
@type function
@version  1.0
@author william.campana
@since 24/02/2025
@param cAlias, character, alias a ser fechado
/*/
static function closeAlias(cAlias as character)

	if (select(cAlias) # 0)
		dbSelectArea(cAlias)
		(cAlias)->(dbCloseArea())
	endIf

return


/*/{Protheus.doc} sendMail
Enviar e-mail para os responsável do(s) erro(s) ocorrido(s) no execAuto
@type function
@version  1.0
@author william.campana
@since 28/02/2025
/*/
static function sendMail()
	local cBody    as character
	local cHTML    as character
	local cTo      as character
	local cSubject as character
	local lBodyOK  as logical
	local oEMail   as object

	lBodyOK  := .f.
	cBody    := getBody(@lBodyOK)
	cTo      := getMV("VD499EMATI", .f., "") 
	cSubject := "Erros de Geração Borderô"
	oEMail   := nil

	if ((lBodyOK) .and. (!empty(cTo)))
		cHTML  := U_EGER0001()
		cHTML  := strTran(cHTML, "#CONTEUDO_SUBSTITUIR#", cBody)
		cHTML  := strTran(cHTML, "#MODULO_SUBSTITUIR#",   "FINANCEIRO")
		cHTML  := strTran(cHTML, "#TITULO_SUBSTITUIR#",   "Geração Borderô")

		oEMail := tcEMail():new()
		oEMail:setTo(allTrim(cTo))
		oEMail:setSubject(allTrim(cSubject))
		oEMail:setBody(allTrim(cHTML))

		oEMail:send()
		oEMail:destroy(oEMail)
	endIf

return


/*/{Protheus.doc} getBody
Recuperar corpo do e-mail contendo os erros
@type function
@version  1.0
@author william.campana
@since 28/02/2025
@param lBodyOK, logical, identifica se o body retornará com dados
/*/
static function getBody(lBodyOK as logical)
	local cReturn  as character
	local cText    as character
	local cDate    as character
	local cTime    as character
	local nX       as numeric

	default lBodyOK := .f.

	cReturn  := ''
	cReturn  += CRLF + '<table align="center">'
	cReturn  += CRLF + '   <thead>'
	cReturn  += CRLF + '      <tr>'
	cReturn  += CRLF + '         <th class="alinhaCentro">Data e Hora</th>'
	cReturn  += CRLF + '         <th class="alinhaCentro">Descrição do Erro</th>'
	cReturn  += CRLF + '      </tr>'
	cReturn  += CRLF + '   </thead>'
	cReturn  += CRLF + '   <tbody>'

	for nX := 1 to len(_aLog)
		lBodyOK := .t.
		cDate   := _aLog[nX][1]
		cTime   := _aLog[nX][2]
		cText   := strTran(_aLog[nX][3], CRLF, "<br/>")

		cReturn += CRLF + '   <tr>'
		cReturn += CRLF + '      <td class="alinhaDireita">'  + allTrim(cDate)    + '</td>'
		cReturn += CRLF + '      <td class="alinhaDireita">'  + cValToChar(cTime) + '</td>'
		cReturn += CRLF + '      <td class="alinhaEsquerda">' + allTrim(cText)    + '</td>'
		cReturn += CRLF + '   </tr>'
	next nX

	cReturn  += CRLF + '   </tbody>'
	cReturn  += CRLF + '</table>'

return (cReturn)


