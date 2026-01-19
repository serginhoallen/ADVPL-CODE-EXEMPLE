#Include 'Protheus.ch'

/*
Ponto de Entrada
Descrição:
O Ponto de Entrada MT094CPC tem como funcionalidade exibir informações de outros campos do pedido de compra no momento da liberação do documento. Campos do tipo MEMO não são exibidos na grid.

Localização:
A chamada do Ponto de Entrada MT094CPC ocorre ao acionar o botão "Aprovar", na rotina Liberação de Documentos (MATA094).

Programa Fonte: MATA094.prw
Função: MATA094 - Liberação de Documentos
*/

User Function MT094CPC()
	Local cCampos := ""
	if alltrim(SCR->CR_TIPO) == 'PC'
		cCampos := "|C7_CC|C7_OBS|C7_XMOTIVO|C7_XDESCMO|C7_XCOMMOT|C7_XUSER|C7_CONTA|C7_XTPCUS" //  O retorno deve começar com uma barra vertical ( | ) e ir intercalando o nomes do campos com barras verticais.
	endif 
Return (cCampos)
