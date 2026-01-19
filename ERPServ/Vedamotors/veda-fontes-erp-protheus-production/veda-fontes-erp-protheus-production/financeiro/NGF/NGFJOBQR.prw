#INCLUDE "totvs.ch"
#INCLUDE "protheus.ch"

/*/{Protheus.doc} NGFJOBQR
    (Ponto de entrada NGFJOBQR, adiciona um filtro SQL na query que será considerada para atualizar os
    títulos / pedidos via JOB (Pagar, receber, compras e vendas) na tabela de saldos (F75) e/ ou de pedidos (F76)
    que é utilizada no Fluxo de caixa do Novo Gestor Financeiro.)
    @type  User Function
    @author Willian Wamser
    @since 12/12/2023
    @version 1.0.0
    @param PARAMIXB[1],Caractere,Alias que esta sendo considerado na query (SE1, SE2, SC5 ou SC7)
    @return cWhere, Caractere, Query que irá filtrar os registros.
    @see (https://tdn.totvs.com/pages/releaseview.action?pageId=718423712)
/*/

User Function NGFJOBQR()
	Local cAliasName As Character
	Local cWhere As Character

	Local dData:=SuperGetMV("NGFJOBQRDT",.F.,STOD("20230701"))

	cAliasName := PARAMIXB[1] //SE1, SE2, SC5 ou SC7
	cWhere := ""

	Do Case
	Case cAliasName == "SC5"
		cWhere := " C5_EMISSAO >= '"+DTOS(dData)+"' "
	End Case

return cWhere
