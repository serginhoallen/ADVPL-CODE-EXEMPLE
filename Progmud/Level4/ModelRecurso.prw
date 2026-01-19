#include "protheus.ch"
#include "restful.ch"
#INCLUDE 'TBICONN.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE "TOTVS.CH"

//#########################################################################################
//-------------------------------------------------------------------------------------- ##
//Fonte: ModelRecurso.PRW                                                                ##
//Tipo......: ( ) Classe  ( ) Gatilho  ( ) Ponto de Entrada (x) Função                   ##
//-------------------------------------------------------------------------------------- ##
//Autor.....: Sérgio Simões   - TOTVS                                                    ##
//Data......: 30/09/2025                                                                 ##
//Objetivo..: API Busca de inforamções da Recurso                                        ##
//                                                                                       ##
//---------------------------------------------------------------------------------------##
//Referencias..: https://tdn.totvs.com/pages/releaseview.action?pageId=75269436          ##
//               https://jsonformatter.curiousconcept.com/#                              ##
//     https://terminaldeinformacao.com/2017/12/12/qual-e-diferenca-entre-type-valtype/  ##
//                                                                                       ##
//#########################################################################################

//=========================================================================================================================================================================================
WSRESTFUL CRECURSO DESCRIPTION 'Recurso'
	WSDATA RECURSO AS STRINGS
	WSMETHOD GET DESCRIPTION "Consulta Recurso de apontamento" WSSYNTAX ""
END WSRESTFUL
//=========================================================================================================================================================================================
WSMETHOD GET WSRECEIVE RECURSO WSSERVICE CRECURSO
	Local jGetJson  := JsonObject():new() // Inicia o objeto json
	Local cQuery    := ""
	Local aObj      := {}
	Local cRecurso := self:RECURSO
	Local cAliasNew := GetNextAlias()
	Local lRet     := .F.
	Static cId     := ""
	Static dData :=  date()
	Static cHora :=  Time()
	Static cDesc :=  "Consulta Recurso de apontamento"
	Static cObs  :=  ""
	Static cTipo :=  "GET"
	Static cStatus :=  "2"
	Static cJson :=  ""

	::SetContentType("application/json") // Seta o conteÃºdo de retorno Json


	if ValType(cRecurso) == 'U'
		SetRestFault(400, 'O campo da tarefa é nulo')
		Return .F.
	endif

	If !Empty(cRecurso)

		cQuery := " SELECT * "
		cQuery += " FROM " + RetSqlName('SZZ') + " SZZ"
		cQuery += " WHERE ZZ_CODIGO = '"+cRecurso+"'"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())  // transformado o array em um objeto
			aObj[Len(aObj)]['filial']       := alltrim((cAliasnew)->ZZ_FILIAL)
			aObj[Len(aObj)]['codigo']       := alltrim((cAliasnew)->ZZ_CODIGO)
			aObj[Len(aObj)]['nomerecurso']  := alltrim((cAliasnew)->ZZ_NOME)
			aObj[Len(aObj)]['bloqueado']    := alltrim((cAliasnew)->ZZ_MSBLQL)
			aObj[Len(aObj)]['codigoform']   := alltrim((cAliasnew)->ZZ_CODFOR)
			aObj[Len(aObj)]['loja']         := alltrim((cAliasnew)->ZZ_LOJA)
			aObj[Len(aObj)]['fornecedor']   := alltrim((cAliasnew)->ZZ_NOMFOR)
			aObj[Len(aObj)]['formacontra']  := alltrim((cAliasnew)->ZZ_TPCONT)
			aObj[Len(aObj)]['codcobr']      := alltrim((cAliasnew)->ZZ_CDCOB)
			aObj[Len(aObj)]['datainicio']   := alltrim((cAliasnew)->ZZ_DTINI)
			aObj[Len(aObj)]['datafim']      := alltrim((cAliasnew)->ZZ_DTFIM)
			aObj[Len(aObj)]['status']       := alltrim((cAliasnew)->ZZ_STATUS)
			aObj[Len(aObj)]['cargofuncao']  := alltrim((cAliasnew)->ZZ_CARGO)
			aObj[Len(aObj)]['salario']      := alltrim((cAliasnew)->ZZ_SALARIO)
			aObj[Len(aObj)]['diapagto']     := alltrim((cAliasnew)->ZZ_DIAPGTO)
			aObj[Len(aObj)]['dtreajuste']   := alltrim((cAliasnew)->ZZ_DTAJUST)
			aObj[Len(aObj)]['obs']          := alltrim((cAliasnew)->ZZ_COMENT)
			aObj[Len(aObj)]['endcom']       := alltrim((cAliasnew)->ZZ_ENDCOM)
			aObj[Len(aObj)]['complcom']     := alltrim((cAliasnew)->ZZ_COMPCOM)
			aObj[Len(aObj)]['bairrcom']     := alltrim((cAliasnew)->ZZ_BAICOM)
			aObj[Len(aObj)]['cidcom']       := alltrim((cAliasnew)->ZZ_CIDCOM)
			aObj[Len(aObj)]['cepcom']       := alltrim((cAliasnew)->ZZ_CEPCOM)
			aObj[Len(aObj)]['estadocom']    := alltrim((cAliasnew)->ZZ_UFCOM)
			aObj[Len(aObj)]['telcom']       := alltrim((cAliasnew)->ZZ_TELCOM)
			aObj[Len(aObj)]['celcom']       := alltrim((cAliasnew)->ZZ_CELCOM)
			aObj[Len(aObj)]['emailcom']     := alltrim((cAliasnew)->ZZ_EMCOM)
			aObj[Len(aObj)]['datanasc']     := alltrim((cAliasnew)->ZZ_DTNASC)
			aObj[Len(aObj)]['nacionalidad'] := alltrim((cAliasnew)->ZZ_NACIO)
			aObj[Len(aObj)]['cpf']          := alltrim((cAliasnew)->ZZ_CPF)
			aObj[Len(aObj)]['rg']           := alltrim((cAliasnew)->ZZ_RG)
			aObj[Len(aObj)]['endres']       := alltrim((cAliasnew)->ZZ_ENDRES)
			aObj[Len(aObj)]['complres']     := alltrim((cAliasnew)->ZZ_COMPRES)
			aObj[Len(aObj)]['bairrres']     := alltrim((cAliasnew)->ZZ_BAIRES)
			aObj[Len(aObj)]['cidres']       := alltrim((cAliasnew)->ZZ_CIDRES)
			aObj[Len(aObj)]['cepres']       := alltrim((cAliasnew)->ZZ_CEPRES)
			aObj[Len(aObj)]['estadores']    := alltrim((cAliasnew)->ZZ_UFRES)
			aObj[Len(aObj)]['telres']       := alltrim((cAliasnew)->ZZ_TELRES)
			aObj[Len(aObj)]['celpessoal']   := alltrim((cAliasnew)->ZZ_CELPES)
			aObj[Len(aObj)]['emailpes']     := alltrim((cAliasnew)->ZZ_EMPES)
			aObj[Len(aObj)]['cnpj']         := alltrim((cAliasnew)->ZZ_CNPJFOR)

			(cAliasNew)->(dbskip())

		enddo

		(cAliasNew)->(DbCloseArea())

	else

		cQuery := " SELECT * "
		cQuery += " FROM " + RetSqlName('SZZ') + " SZZ"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

		Do While (cAliasnew)->(!EOF())

			aadd(aObj,JsonObject():new())  // transformado o array em um objeto

			aObj[Len(aObj)]['filial']       := alltrim((cAliasnew)->ZZ_FILIAL)
			aObj[Len(aObj)]['codigo']       := alltrim((cAliasnew)->ZZ_CODIGO)
			aObj[Len(aObj)]['nomerecurso']  := alltrim((cAliasnew)->ZZ_NOME)
			aObj[Len(aObj)]['bloqueado']    := alltrim((cAliasnew)->ZZ_MSBLQL)
			aObj[Len(aObj)]['codigoForm']   := alltrim((cAliasnew)->ZZ_CODFOR)
			aObj[Len(aObj)]['loja']         := alltrim((cAliasnew)->ZZ_LOJA)
			aObj[Len(aObj)]['fornecedor']   := alltrim((cAliasnew)->ZZ_NOMFOR)
			aObj[Len(aObj)]['formaContra']  := alltrim((cAliasnew)->ZZ_TPCONT)
			aObj[Len(aObj)]['codCobr']      := alltrim((cAliasnew)->ZZ_CDCOB)
			aObj[Len(aObj)]['dataInicio']   := alltrim((cAliasnew)->ZZ_DTINI)
			aObj[Len(aObj)]['dataFim']      := alltrim((cAliasnew)->ZZ_DTFIM)
			aObj[Len(aObj)]['status']       := alltrim((cAliasnew)->ZZ_STATUS)
			aObj[Len(aObj)]['cargoFuncao']  := alltrim((cAliasnew)->ZZ_CARGO)
			aObj[Len(aObj)]['salario']      := alltrim((cAliasnew)->ZZ_SALARIO)
			aObj[Len(aObj)]['diaPagto']     := alltrim((cAliasnew)->ZZ_DIAPGTO)
			aObj[Len(aObj)]['dtReajuste']   := alltrim((cAliasnew)->ZZ_DTAJUST)
			aObj[Len(aObj)]['obs']          := alltrim((cAliasnew)->ZZ_COMENT)
			aObj[Len(aObj)]['endCom']       := alltrim((cAliasnew)->ZZ_ENDCOM)
			aObj[Len(aObj)]['complCom']     := alltrim((cAliasnew)->ZZ_COMPCOM)
			aObj[Len(aObj)]['bairrCom']     := alltrim((cAliasnew)->ZZ_BAICOM)
			aObj[Len(aObj)]['cidCom']       := alltrim((cAliasnew)->ZZ_CIDCOM)
			aObj[Len(aObj)]['cepCom']       := alltrim((cAliasnew)->ZZ_CEPCOM)
			aObj[Len(aObj)]['estadoCom']    := alltrim((cAliasnew)->ZZ_UFCOM)
			aObj[Len(aObj)]['telCom']       := alltrim((cAliasnew)->ZZ_TELCOM)
			aObj[Len(aObj)]['celCom']       := alltrim((cAliasnew)->ZZ_CELCOM)
			aObj[Len(aObj)]['emailCom']     := alltrim((cAliasnew)->ZZ_EMCOM)
			aObj[Len(aObj)]['dataNasc']     := alltrim((cAliasnew)->ZZ_DTNASC)
			aObj[Len(aObj)]['nacionalidad'] := alltrim((cAliasnew)->ZZ_NACIO)
			aObj[Len(aObj)]['cpf']          := alltrim((cAliasnew)->ZZ_CPF)
			aObj[Len(aObj)]['rg']           := alltrim((cAliasnew)->ZZ_RG)
			aObj[Len(aObj)]['endRes']       := alltrim((cAliasnew)->ZZ_ENDRES)
			aObj[Len(aObj)]['complres']     := alltrim((cAliasnew)->ZZ_COMPRES)
			aObj[Len(aObj)]['bairroRes']     := alltrim((cAliasnew)->ZZ_BAIRES)
			aObj[Len(aObj)]['cidadeRes']       := alltrim((cAliasnew)->ZZ_CIDRES)
			aObj[Len(aObj)]['cepRes']       := alltrim((cAliasnew)->ZZ_CEPRES)
			aObj[Len(aObj)]['estadoRes']    := alltrim((cAliasnew)->ZZ_UFRES)
			aObj[Len(aObj)]['telRes']       := alltrim((cAliasnew)->ZZ_TELRES)
			aObj[Len(aObj)]['celPessoal']   := alltrim((cAliasnew)->ZZ_CELPES)
			aObj[Len(aObj)]['emailPes']     := alltrim((cAliasnew)->ZZ_EMPES)
			aObj[Len(aObj)]['cnpj']         := alltrim((cAliasnew)->ZZ_CNPJFOR)

			(cAliasNew)->(dbskip())

		enddo
		(cAliasNew)->(DbCloseArea())
	Endif

	jGetJson:set(aObj)
	jGetJson:toJson()
	self:SetResponse(jGetJson)

Return .T.
