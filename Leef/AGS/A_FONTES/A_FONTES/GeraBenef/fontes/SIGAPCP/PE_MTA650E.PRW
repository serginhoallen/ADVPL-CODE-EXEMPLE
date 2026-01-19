#Include 'Protheus.ch'

/*/{Protheus.doc} MTA650E
Ponto de entrada no momento da exclusão da OP, para verificar se a mesma possui pedido de compras ou de vendas e evitar a exclusão

@type function
@author JP Leef Tecnologia
@since 21/01/2021
/*/

User Function MTA650E()
	local cOP := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
	local lRet:= .T.
	Local xArea:=GETAREA()
//Alert(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN)
//Faz o rastro de PEDIDO DE COMPRAS baseado no numero da OP (C7_OP)
	beginSql alias 'TMPSC7'

				select C7_NUM, C7_OP

				from %table:SC7% SC7

				where C7_FILIAL = %xFilial:SC7%
				and C7_OP = %exp:cOP%
				and SC7.%notdel%

	endSql

	aQuery := getLastQuery()
	cQuery := aQuery[2]

	dbSelectArea('TMPSC7')

	if !TMPSC7->(eof())

		alert("OP " + cOP + " possui pedido de COMPRAS!  " + TMPSC7->C7_NUM)
		lRet := .F.

	endif

	dbSelectArea('TMPSC7')
	dbCloseArea()

//Faz o rastro de PEDIDO DE VENDAS baseado no numero da OP (C6_OPBN)
	beginSql alias 'TMPSC6'

				select C6_NUM, C6_OPBN

				from %table:SC6% SC6

				where C6_FILIAL = %xFilial:SC6%
				and C6_OPBN = %exp:cOP%
				and SC6.%notdel%

	endSql

	aQuery := getLastQuery()
	cQuery := aQuery[2]

	dbSelectArea('TMPSC6')

	if !TMPSC6->(eof())

		alert("OP " + cOP + " possui pedido de VENDAS!  " + TMPSC6->C6_NUM)
		lRet := .F.

	endif

	dbSelectArea('TMPSC6')
	dbCloseArea()
	RESTAREA(xArea)
Return lRet


User Function MDA650E()
	local lRet:= U_MTA650E()
	if lRet
		A650Deleta("SC2",SC2->(RECNO()),5)
	endif
Return
/*
Estrutura do vetor aRotina:
[1]Nome a aparecer no cabeçalho
[2]Nome da Rotina associada
[3]Reservado
[4]Tipo de Transação a ser efetuada, podendo conter:
       1 - Pesquisa e Posiciona em um Banco de Dados 
       2 - Simplesmente Mostra os Campos 
       3 - Inclui registros no Bancos de Dados 
       4 - Altera o registro corrente 
       5 - Remove o registro corrente do Banco de Dados
[5]Nivel de acesso
[6]Habilita Menu Funcional
*/
User Function MTA650MNU ()
	Local nPosDele   := aScan( aRotina, { |x| AllTrim( x[ 2 ] ) == 'A650Deleta' } )
	aRotina[nPosDele,1] := 'Excluir(#Lf)'
	aRotina[nPosDele,2] := 'U_MDA650E'
Return Nil
