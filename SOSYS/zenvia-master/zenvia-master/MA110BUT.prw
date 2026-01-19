#INCLUDE "TOTVS.CH"

User Function MA110BUT()
Local nOpc := PARAMIXB[1]
Local aBut := PARAMIXB[2]
                             
	aadd( aBut, { 'BUDGETY', {|| U_ZENA030() }, "RE-Envio do WF", "RE-Envio WF" }) 
	
	// Alert( " E-mail enviado!! " )
    
Return aBut                              

