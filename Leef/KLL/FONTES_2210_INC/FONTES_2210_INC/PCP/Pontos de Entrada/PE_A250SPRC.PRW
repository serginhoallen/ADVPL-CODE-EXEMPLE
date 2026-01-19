#INCLUDE "PROTHEUS.CH"
/*/-----------------------------------------------------------------/
{Protheus.doc} A250SPRC
Ponto de entrada que Substitui a validação padrão no encerramento da OP
quanto as requisições realizadas após o último apontamento
Criado para não considerar as requisições de MOD que são gerados no
último dia do mês na KLL para substituir os tempos lançados pelos
apontamentos pelos tempos padrões dos roteiros

@type  User Function - Ponto de entrada
@author Jean Rehermann - Solutio IT
@since 06/03/2020
@version P12.25FV

@return lRet - Lógico - .T. Pula a validação padrão e não mostra HELP
                        .F. Entra na validação padrão e mostra o HELP
/-----------------------------------------------------------------/*/
User Function A250SPRC()

	// Validação baseada na função A250VerReq() que verifica a existencia de requisicoes
	// para uma OP a partir de determinada data

	Local lRet := .T.
	Local cQuery := ""
	Local cAlias := ""
	Local cOP   := PARAMIXB[1]
	Local dData := PARAMIXB[2]
	Local aArea := GetArea()

	If !Empty( dData )

		cAlias := GetNextAlias()

		cQuery := "SELECT COALESCE( MAX(D3_EMISSAO), ' ' ) D3_EMISSAO"
		cQuery += " FROM "+ RetSQLName("SD3")
		cQuery += " WHERE D3_OP = '"+ cOP +"'"
		cQuery += "   AND SUBSTRING(D3_CF,1,2) = 'RE'"
		cQuery += "   AND SUBSTRING(D3_COD,1,3) <> 'MOD'" // <===< Essa linha é o que diferencia da validação padrão
		cQuery += "   AND D3_ESTORNO <> 'S'"
		cQuery += "   AND D3_FILIAL = '"+ xFilial("SD3") +"'"
		cQuery += "   AND D3_EMISSAO > '"+ DtoS( dData ) +"'"
		cQuery += "   AND D_E_L_E_T_ = ' '"

		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAlias,.F.,.T.)

		dbSelectArea(cAlias)
		dbGoTop()
		If !Empty( (cAlias)->D3_EMISSAO )
			lRet := .T.
		EndIf
		(cAlias)->( dbCloseArea() )

	EndIf

	RestArea(aArea)

Return( lRet )
