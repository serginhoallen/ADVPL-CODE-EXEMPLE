#Include "Totvs.ch"


/*
Rotina de Retorno de Pagamento CNAB (atraves dos arquivos de banco)
Verifica se o titulo é de REE REEMBOLSO
E atraves do Numero do Titulo (numero da GUIA no SIAG), busca o Pedido de Vendas atraves do campo C5_XGUIA para Liberação da Regra de Bloqueio
e Liberação do Pedido (SC9)
*/
User Function F430BXA()
	Local aAreaAtu := GetArea()
	Local aAreaSE2 := SE2->(GetArea())
	Local aAreaSEB := SEB->(GetArea())

	If AllTrim(SE2->E2_PREFIXO)=="REE" .And. SE2->E2_SALDO==0
		Processa({|| LiberaPV() })
	EndIf

	RestArea(aAreaSE2)
	RestArea(aAreaSEB)
	RestArea(aAreaAtu)

Return

Static Function LiberaPV()
    Local aAreaAtu:=GetArea()
    Local aAreaSC5:=SC5->(GetArea())
    Local cAliasQry:=GetNextAlias()

    BeginSql Alias cAliasQry
        Select SC5.R_E_C_N_O_ RECSC5
        From %Table:SC5% SC5
        Where SC5.C5_FILIAL=%xFilial:SC5%
        And SC5.C5_NUM Between ' ' And 'zzzz'
        And SC5.C5_XGUIA=%Exp:SE2->E2_NUM%
        And SC5.C5_NOTA = ''
        And SC5.%NotDel%
    EndSql

    If (cAliasQry)->RECSC5>0
        SC5->(DbGoTo((cAliasQry)->RECSC5 ))
        U_BloqRegra(.F.)
    EndIf


    (cAliasQry)->(DbCloseArea())
    RestArea(aAreaSC5)
    RestArea(aAreaAtu)
Return
