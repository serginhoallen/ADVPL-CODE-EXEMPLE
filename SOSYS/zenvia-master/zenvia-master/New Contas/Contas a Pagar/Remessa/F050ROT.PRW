#INCLUDE "TOTVS.CH"          
#Include 'Protheus.ch'
#Include 'FWMVCDEF.ch'

User Function F050ROT()       

 	Local aArea   := GetArea()
    Local aRotina := Paramixb // Array contendo os botoes padrões da rotina.
 
    // Tratamento no array aRotina para adicionar novos botoes e retorno do novo array.
	
	aAdd( aRotina, { "Gera Borderô - Contas a Pagar", "U_TelaCntP(.F.)", 0, 8, 0,.F.})
	aAdd( aRotina, { "Gera Arquivo - Contas a Pagar", "U_ArqCntPag(.F.)", 0, 9, 0,.F.})

	RestArea(aArea)
 
Return aRotina