#Include "Protheus.ch"
#Include "Topconn.ch"
#Include "Tbiconn.ch"        
#Include "TOTVS.ch"

User Function Mt410Ace()

Local lContinua := .T.
Local nOpc := PARAMIXB [1]


IF nOpc == 3 //COPIAR PEDIDO DE VENDAS
	lContinua := .F.
	MsgInfo('Copia de Pedido Desabilitada!')
Endif

Return(lContinua) 