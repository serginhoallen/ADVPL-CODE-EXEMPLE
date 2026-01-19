#Include 'Protheus.ch'

User Function MT120LEG()

Local aLegUsr := ParamIXB[1]		//Array com as legendas

aAdd( aLegUsr, { "BR_MARRON", "Pedido Rejeitado" } )

Return (aLegUsr)
