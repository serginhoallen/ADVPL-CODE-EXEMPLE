#INCLUDE "TOTVS.CH"

// Cria o botão de reenvio do e-mail de pedido de compra - GreenCard (Laise Oliveira - 11/04/24)
User Function MA120BUT() 
Local aButtons := {} 

	aadd( aButtons, { 'BUDGETY', {|| U_GREEN020() }, "RE-Envio do WF", "RE-Envio WF" }) 
	
     //FWAlertWarning( " E-mail enviado!! " )	

Return (aButtons )
