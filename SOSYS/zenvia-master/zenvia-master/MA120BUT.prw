#INCLUDE "TOTVS.CH"

// Luciano Souza - 18/01/2017 - 15:00
User Function MA120BUT() 
Local aButtons := {} 

	aadd( aButtons, { 'BUDGETY', {|| U_ZENA040() }, "RE-Envio do WF", "RE-Envio WF" }) 
	
    // Alert( " E-mail enviado!! " )	

Return (aButtons )

