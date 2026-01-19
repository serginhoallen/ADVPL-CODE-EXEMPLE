#INCLUDE "TOTVS.CH"
/*/
{Protheus.doc} M460QRY
Filtro de Modalidades e Pedidos com RA.

@description
Ponto de entrada, filtra modalidades e pedidos com RAs antes de Preparar a NF de Saída.

@author Marcos Vieira
@since 25/02/2023

@country Brasil
@language Português

@type Function 
@table 
	SC9 - Pedidos Liberados
    SC5 - Pedidos de Venda
/*/
User Function M460fil()        // incluido pelo assistente de conversao do AP5 IDE em 23/08/00   

cQuery := " .T."

If mv_par19 == 1
	cQuery := " C9_XMODALI == 'REE' " 
ElseIf mv_par19 == 2
	cQuery := " C9_XMODALI == 'RH' "
Else
	cQuery := cQuery
EndIf

Return( cQuery)
