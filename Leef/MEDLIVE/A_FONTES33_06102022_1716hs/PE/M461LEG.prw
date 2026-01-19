#Include 'Protheus.ch'

/*
Legenda para tela de DOcumento de Saída
*/

User Function M461LEG()
Local aLegend := Paramixb

aADD(aLegend,{"BR_AMARELO","Pedido com Ordem de Separação Pendente"}) 
aADD(aLegend,{"BR_LARANJA","Produto sem Ordem de Separação Gerada"}) 

Return aLegend

