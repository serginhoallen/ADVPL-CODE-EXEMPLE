#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

//#########################################################################################
//-------------------------------------------------------------------------------------- ##
//Fonte: ModelTarefa.PRW                                                                 ##
//Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                   ##
//-------------------------------------------------------------------------------------- ##
//Autor.....: Sérgio Simões - TOTVS                                                      ##
//Data......: 29/09/2025                                                                 ##
//Objetivo..: API Busca de inforamções da Tarefa                                         ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CTAREFA DESCRIPTION 'Tarefas'
	WSDATA TAREFA AS STRINGS
	WSMETHOD GET DESCRIPTION "Consulta Tarefas de apontamento" WSSYNTAX ""
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODVENDEDOR WSSERVICE CTAREFA
	Local jGetJson  := JsonObject():new() // Inicia o objeto json
	Local cQuery    := ""
	Local aObj      := {}
	Local cTarefa := self:TAREFA
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static cRotina := "CTAREFA"
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta Tarefas de apontamento"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteudo de retorno Json

	if ValType(cTarefa) == 'U'
		SetRestFault(400, 'O campo da tarefa é nulo')
		Return .F.
	endif

	If !Empty(cTarefa)

		cQuery := " SELECT * "
		cQuery += " FROM " + RetSqlName('SZA') + " SZA"
		cQuery += " WHERE ZA_CODIGO = '"+cTarefa+"'"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())  // transformado o array em um objeto

			aObj[Len(aObj)]['filial']      := alltrim((cAliasnew)->ZA_FILIAL)
			aObj[Len(aObj)]['codigo']      := alltrim((cAliasnew)->ZA_CODIGO)
			aObj[Len(aObj)]['descricao']   := alltrim((cAliasnew)->ZA_DESCRIC)
			aObj[Len(aObj)]['codRecurso']  := alltrim((cAliasnew)->ZA_CODREC)
			aObj[Len(aObj)]['nomeRecurso'] := alltrim((cAliasnew)->ZA_NOMEREC)
			aObj[Len(aObj)]['bloqueado']   := alltrim((cAliasnew)->ZA_MSBLQL)
			aObj[Len(aObj)]['contRecurso'] := alltrim((cAliasnew)->ZA_RECCTR)
			aObj[Len(aObj)]['planCtrRec']  := alltrim((cAliasnew)->ZA_RECPLAN)
			aObj[Len(aObj)]['itPlCtrRec']  := alltrim((cAliasnew)->ZA_RECITEM)
			aObj[Len(aObj)]['contCliente'] := alltrim((cAliasnew)->ZA_CLICTR)
			aObj[Len(aObj)]['planCtrCli']  := alltrim((cAliasnew)->ZA_CLIPLAN)
			aObj[Len(aObj)]['codFornec']   := alltrim((cAliasnew)->ZA_FORNEC)
			aObj[Len(aObj)]['lojaFornec']  := alltrim((cAliasnew)->ZA_FORNELJ)
			aObj[Len(aObj)]['nomeFornec']  := alltrim((cAliasnew)->ZA_FORNNOM)
			aObj[Len(aObj)]['cdPdHrCp']    := alltrim((cAliasnew)->ZA_CPRODCP)
			aObj[Len(aObj)]['nmPdHrCp']    := alltrim((cAliasnew)->ZA_NPRODCP)
			aObj[Len(aObj)]['itPlCtrCl']   := alltrim((cAliasnew)->ZA_CLIITEM)
			aObj[Len(aObj)]['codCliente']  := alltrim((cAliasnew)->ZA_CLIENTE)
			aObj[Len(aObj)]['lojaCliente'] := alltrim((cAliasnew)->ZA_CLIENLJ)
			aObj[Len(aObj)]['nomeCliente'] := alltrim((cAliasnew)->ZA_CLINOM)
			aObj[Len(aObj)]['cdPdHrVd']    := alltrim((cAliasnew)->ZA_CPRODVD)
			aObj[Len(aObj)]['nmPdHrVd']    := alltrim((cAliasnew)->ZA_NPRODVD)
			aObj[Len(aObj)]['inicioTaref'] := alltrim((cAliasnew)->ZA_INICIO)
			aObj[Len(aObj)]['finalTarefa'] := alltrim((cAliasnew)->ZA_FINAL)
			aObj[Len(aObj)]['interno']    := alltrim((cAliasnew)->ZA_INTERNA)
			aObj[Len(aObj)]['aprovador']   := alltrim((cAliasnew)->ZA_NOMAPR)
			aObj[Len(aObj)]['emailAprov.'] := alltrim((cAliasnew)->ZA_EMAILAP)
			aObj[Len(aObj)]['vlrHora']     := alltrim((cAliasnew)->ZA_VLHR)
			aObj[Len(aObj)]['vlrHrExtr']   := alltrim((cAliasnew)->ZA_VLHRRE)
			aObj[Len(aObj)]['vlrHrVenda']  := alltrim((cAliasnew)->ZA_VLHRHV)
			aObj[Len(aObj)]['projeto']     := alltrim((cAliasnew)->ZA_PROJETO)
			aObj[Len(aObj)]['mem.calculo'] := alltrim((cAliasnew)->ZA_MEMCALC)
			aObj[Len(aObj)]['responsável'] := alltrim((cAliasnew)->ZA_RESPONS)
			aObj[Len(aObj)]['tipoDespesa'] := alltrim((cAliasnew)->ZA_TIPDESPE)
			aObj[Len(aObj)]['uniNegocio']  := alltrim((cAliasnew)->ZA_UNINEG)
			aObj[Len(aObj)]['gerenteProj'] := alltrim((cAliasnew)->ZA_GERPROJ)
			aObj[Len(aObj)]['gerencia']    := alltrim((cAliasnew)->ZA_GERENCI)
			aObj[Len(aObj)]['geren.Geral'] := alltrim((cAliasnew)->ZA_GERGERAL)
			aObj[Len(aObj)]['inicioVigen'] := alltrim((cAliasnew)->ZA_VIGINI)
			aObj[Len(aObj)]['fimVigencia'] := alltrim((cAliasnew)->ZA_VIGFIM)
			aObj[Len(aObj)]['empresaPgto'] := alltrim((cAliasnew)->ZA_EMPPGAT)
			aObj[Len(aObj)]['centroCusto'] := alltrim((cAliasnew)->ZA_CCUSTO)
			aObj[Len(aObj)]['permiteHE']  := alltrim((cAliasnew)->ZA_HORAEXT)
			aObj[Len(aObj)]['projetoRel']  := alltrim((cAliasnew)->ZA_PROJREF)
			aObj[Len(aObj)]['codProjeto']  := alltrim((cAliasnew)->ZA_CODPROJ)
			aObj[Len(aObj)]['minHrsVend']  := alltrim((cAliasnew)->ZA_MINHRVE)
			aObj[Len(aObj)]['minHrCompr']  := alltrim((cAliasnew)->ZA_MINHRCO)
			aObj[Len(aObj)]['desconto']    := alltrim((cAliasnew)->ZA_DESCONT)

			(cAliasNew)->(dbskip())

		enddo
		(cAliasNew)->(DbCloseArea())
	else
		cQuery := " SELECT * "
		cQuery += " FROM " + RetSqlName('SZA') + " SZA"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())  // transformado o array em um objeto

			aObj[Len(aObj)]['filial']      := alltrim((cAliasnew)->ZA_FILIAL)
			aObj[Len(aObj)]['codigo']      := alltrim((cAliasnew)->ZA_CODIGO)
			aObj[Len(aObj)]['descricao']   := alltrim((cAliasnew)->ZA_DESCRIC)
			aObj[Len(aObj)]['codRecurso']  := alltrim((cAliasnew)->ZA_CODREC)
			aObj[Len(aObj)]['nomeRecurso'] := alltrim((cAliasnew)->ZA_NOMEREC)
			aObj[Len(aObj)]['bloqueado']   := alltrim((cAliasnew)->ZA_MSBLQL)
			aObj[Len(aObj)]['contRecurso'] := alltrim((cAliasnew)->ZA_RECCTR)
			aObj[Len(aObj)]['planCtrRec']  := alltrim((cAliasnew)->ZA_RECPLAN)
			aObj[Len(aObj)]['itPlCtrRec']  := alltrim((cAliasnew)->ZA_RECITEM)
			aObj[Len(aObj)]['contCliente'] := alltrim((cAliasnew)->ZA_CLICTR)
			aObj[Len(aObj)]['planCtrCli']  := alltrim((cAliasnew)->ZA_CLIPLAN)
			aObj[Len(aObj)]['codFornec']   := alltrim((cAliasnew)->ZA_FORNEC)
			aObj[Len(aObj)]['lojaFornec']  := alltrim((cAliasnew)->ZA_FORNELJ)
			aObj[Len(aObj)]['nomeFornec']  := alltrim((cAliasnew)->ZA_FORNNOM)
			aObj[Len(aObj)]['cdPdHrCp']    := alltrim((cAliasnew)->ZA_CPRODCP)
			aObj[Len(aObj)]['nmPdHrCp']    := alltrim((cAliasnew)->ZA_NPRODCP)
			aObj[Len(aObj)]['itPlCtrCl']   := alltrim((cAliasnew)->ZA_CLIITEM)
			aObj[Len(aObj)]['codCliente']  := alltrim((cAliasnew)->ZA_CLIENTE)
			aObj[Len(aObj)]['lojaCliente'] := alltrim((cAliasnew)->ZA_CLIENLJ)
			aObj[Len(aObj)]['nomeCliente'] := alltrim((cAliasnew)->ZA_CLINOM)
			aObj[Len(aObj)]['cdPdHrVd']    := alltrim((cAliasnew)->ZA_CPRODVD)
			aObj[Len(aObj)]['nmPdHrVd']    := alltrim((cAliasnew)->ZA_NPRODVD)
			aObj[Len(aObj)]['inicioTaref'] := alltrim((cAliasnew)->ZA_INICIO)
			aObj[Len(aObj)]['finalTarefa'] := alltrim((cAliasnew)->ZA_FINAL)
			aObj[Len(aObj)]['interno']    := alltrim((cAliasnew)->ZA_INTERNA)
			aObj[Len(aObj)]['aprovador']   := alltrim((cAliasnew)->ZA_NOMAPR)
			aObj[Len(aObj)]['emailAprov.'] := alltrim((cAliasnew)->ZA_EMAILAP)
			aObj[Len(aObj)]['vlrHora']     := alltrim((cAliasnew)->ZA_VLHR)
			aObj[Len(aObj)]['vlrHrExtr']   := alltrim((cAliasnew)->ZA_VLHRRE)
			aObj[Len(aObj)]['vlrHrVenda']  := alltrim((cAliasnew)->ZA_VLHRHV)
			aObj[Len(aObj)]['projeto']     := alltrim((cAliasnew)->ZA_PROJETO)
			aObj[Len(aObj)]['mem.calculo'] := alltrim((cAliasnew)->ZA_MEMCALC)
			aObj[Len(aObj)]['responsável'] := alltrim((cAliasnew)->ZA_RESPONS)
			aObj[Len(aObj)]['tipoDespesa'] := alltrim((cAliasnew)->ZA_TIPDESPE)
			aObj[Len(aObj)]['uniNegocio']  := alltrim((cAliasnew)->ZA_UNINEG)
			aObj[Len(aObj)]['gerenteProj'] := alltrim((cAliasnew)->ZA_GERPROJ)
			aObj[Len(aObj)]['gerencia']    := alltrim((cAliasnew)->ZA_GERENCI)
			aObj[Len(aObj)]['geren.Geral'] := alltrim((cAliasnew)->ZA_GERGERAL)
			aObj[Len(aObj)]['inicioVigen'] := alltrim((cAliasnew)->ZA_VIGINI)
			aObj[Len(aObj)]['fimVigencia'] := alltrim((cAliasnew)->ZA_VIGFIM)
			aObj[Len(aObj)]['empresaPgto'] := alltrim((cAliasnew)->ZA_EMPPGAT)
			aObj[Len(aObj)]['centroCusto'] := alltrim((cAliasnew)->ZA_CCUSTO)
			aObj[Len(aObj)]['permiteHE']  := alltrim((cAliasnew)->ZA_HORAEXT)
			aObj[Len(aObj)]['projetoRel']  := alltrim((cAliasnew)->ZA_PROJREF)
			aObj[Len(aObj)]['codProjeto']  := alltrim((cAliasnew)->ZA_CODPROJ)
			aObj[Len(aObj)]['minHrsVend']  := alltrim((cAliasnew)->ZA_MINHRVE)
			aObj[Len(aObj)]['minHrCompr']  := alltrim((cAliasnew)->ZA_MINHRCO)
			aObj[Len(aObj)]['desconto']    := alltrim((cAliasnew)->ZA_DESCONT)

			(cAliasNew)->(dbskip())

		enddo

		(cAliasNew)->(DbCloseArea())

	Endif

	jGetJson:set(aObj)

	jGetJson:toJson()

	self:SetResponse(jGetJson)

Return .T.
