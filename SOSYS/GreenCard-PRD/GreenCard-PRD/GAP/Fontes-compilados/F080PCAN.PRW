#Include "Protheus.ch"

User Function F080PCAN()
	Local aAreaAtu:=GetArea()

	If AllTrim(SE2->E2_PREFIXO)=="REE" .And. SE2->E2_SALDO>=0
		Processa({|| BloqueiaPV() })
	EndIf

	RestArea(aAreaAtu)

Return


Static Function BloqueiaPV()
    Local aAreaAtu:=GetArea()
    Local aAreaSC5:=SC5->(GetArea())
    Local cAliasQry:=GetNextAlias()

    BeginSql Alias cAliasQry
        Select SC5.R_E_C_N_O_ RECSC5
        From %Table:SC5% SC5
        Where SC5.C5_FILIAL=%xFilial:SC5%
        And SC5.C5_NUM Between ' ' And 'zzzz'
        And (SC5.C5_XGUIA=%Exp:SE2->E2_NUM% Or SC5.C5_XGUIA1=%Exp:SE2->E2_NUM%)
        And SC5.C5_NOTA = ''
        And SC5.%NotDel%
    EndSql

    If (cAliasQry)->RECSC5>0
        SC5->(DbGoTo((cAliasQry)->RECSC5 ))
        U_BloqRegra(.T.,SE2->E2_NUM)
    EndIf


    (cAliasQry)->(DbCloseArea())
    RestArea(aAreaSC5)
    RestArea(aAreaAtu)
Return
