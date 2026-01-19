#Include 'Protheus.ch'

/*
Legenda para tela de DOcumento de Saída
*/

User Function M461COR()
Local aCores:= Paramixb
Local aAux	:= {}

aADD(aAux,{'!Empty(SC9->C9_ORDSEP) .AND. CB7->(DbSeek(xFilial("CB7")+SC9->C9_ORDSEP)) .AND. CB7->CB7_STATUS!="9"','BR_AMARELO'})
aADD(aAux,{'Empty(SC9->C9_ORDSEP) .and. Empty(SC9->C9_BLEST) .AND. SC6->(MsSeek(xFilial("SC6") + SC9->C9_PEDIDO + SC9->C9_ITEM )) .and. SF4->(MsSeek(xFilial("SF4") + SC6->C6_TES)) .and. SB1->(MsSeek(xFilial("SB1") + SC6->C6_PRODUTO )) .and. SF4->F4_ESTOQUE == "S" ','BR_LARANJA'})

For _xi := 1 to Len(aCores)
	aADD(aAux, aClone(aCores[_xi]) )
Next

Return aAux

