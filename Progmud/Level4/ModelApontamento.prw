#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

//#########################################################################################
//-------------------------------------------------------------------------------------- ##
//Fonte: ModelApontamento.PRW                                                            ##
//Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                   ##
//-------------------------------------------------------------------------------------- ##
//Autor.....: Sérgio Simões   - TOTVS                                                    ##
//Data......: 12/09/2025                                                                 ##
//Objetivo..: API Busca de inforamções do Apontamento                                    ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CAPONT DESCRIPTION 'Apontamento'
	WSDATA CODTAF AS STRINGS
	WSDATA CODREC AS STRINGS
	WSMETHOD GET DESCRIPTION "Consulta Grupo de Produto" WSSYNTAX ""

END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE CODTAF,CODREC WSSERVICE CAPONT
	Local jGetJson  := JsonObject():new() // Inicia o objeto json
	Local cQuery    := ""
	Local aObj      := {}
	Local cCodTaf   := self:CODTAF
	Local cCodRec   := self:CODREC
	Local cAliasNew := GetNextAlias()

	::SetContentType("application/json") // Seta o conteÃºdo de retorno Json

	if ValType(cRecurso) == 'U'
		SetRestFault(400, 'O campo da tarefa é nulo')
		Return .F.
	endif

	If !Empty(cCodTaf) .and. !Empty(cCodRec)

		cQuery := " SELECT ZC_RECURS, ZC_NOMEREC,ZC_TAREFA, ZC_DESCTAR, ZC_PROJETO, ZC_COMPETE,ZC_STATUS"
		cQuery += " FROM " + RetSqlName('SZC') + " SZC"
		cQuery += " WHERE ZC_RECURS = '"+cCodRec+"'"
		cQuery += " AND ZC_TAREFA = '"+cCodTaf+"'"
		cQuery += " AND SZC.D_E_L_E_T_ = '' "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())  // transformado o array em um objeto
			aObj[Len(aObj)]['codRecurso']  := alltrim((cAliasnew)->ZC_RECURS)
			aObj[Len(aObj)]['nomeRecurso'] := alltrim((cAliasnew)->ZC_NOMEREC)
			aObj[Len(aObj)]['tarefa']      := alltrim((cAliasnew)->ZC_TAREFA)
			aObj[Len(aObj)]['descrTarefa'] := alltrim((cAliasnew)->ZC_DESCTAR)
			aObj[Len(aObj)]['competencia'] := alltrim((cAliasnew)->ZC_COMPETE)
			aObj[Len(aObj)]['status']      := alltrim((cAliasnew)->ZC_STATUS)
			aObj[Len(aObj)]['projeto']     := alltrim((cAliasnew)->ZC_PROJETO)

			(cAliasNew)->(dbskip())

		enddo

		(cAliasNew)->(DbCloseArea())
	else
		cQuery := " SELECT ZC_RECURS, ZC_NOMEREC,ZC_TAREFA, ZC_DESCTAR, ZC_PROJETO, ZC_COMPETE,ZC_STATUS"
		cQuery += " FROM " + RetSqlName('SZC') + " SZC"
		cQuery += " AND SZC.D_E_L_E_T_ = '' "
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())  // transformado o array em um objeto
			aObj[Len(aObj)]['codRecurso']  := alltrim((cAliasnew)->ZC_RECURS)
			aObj[Len(aObj)]['nomeRecurso'] := alltrim((cAliasnew)->ZC_NOMEREC)
			aObj[Len(aObj)]['tarefa']      := alltrim((cAliasnew)->ZC_TAREFA)
			aObj[Len(aObj)]['descrTarefa'] := alltrim((cAliasnew)->ZC_DESCTAR)
			aObj[Len(aObj)]['competencia'] := alltrim((cAliasnew)->ZC_COMPETE)
			aObj[Len(aObj)]['status']      := alltrim((cAliasnew)->ZC_STATUS)
			aObj[Len(aObj)]['projeto']     := alltrim((cAliasnew)->ZC_PROJETO)

			(cAliasNew)->(dbskip())

		enddo

		(cAliasNew)->(DbCloseArea())
	Endif

	jGetJson:set(aObj)

	jGetJson:toJson()

	self:SetResponse(jGetJson)



Return .T.
