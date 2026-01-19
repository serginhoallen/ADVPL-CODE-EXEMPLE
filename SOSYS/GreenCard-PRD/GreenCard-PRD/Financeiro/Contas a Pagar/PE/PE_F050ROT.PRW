#Include 'Protheus.ch'

User Function F050ROT()       

    Local aRotina := Paramixb // Array contendo os botoes padrões da rotina.
 	
	aAdd( aRotina, { "Gerar Pagamentos REE - Contas a Pagar", "U_TelaCntP()", 0, 8, 0,.F.}) 
	aAdd( aRotina, { "Gerar apenas CNAB - Contas a Pagar", "U_CNABCP()", 0, 8, 0,.F.}) 
Return aRotina
