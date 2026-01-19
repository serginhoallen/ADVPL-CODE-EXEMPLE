#include 'protheus.ch'

#DEFINE _sEnter  CHR(13)+CHR(10)

User Function ASPInit()
conout("ASPINIT - Iniciando Thread Advpl ASP ["+cValToChar(ThreadID())+"]")
SET DATE BRITISH
SET CENTURY ON
Return .T.

USER Function ASPConn()
	Local cReturn := ''
	Local cAspPage    
	Local nTimer
	Local _aOkAuth := .F.
	
	cAspPage := HTTPHEADIN->MAIN 
	If !empty(cAspPage)
	  nTimer := seconds()
	  cAspPage := LOWER(cAspPage)
	  conout("ASPCONN - Thread Advpl ASP ["+cValToChar(ThreadID())+"] "+;
	         "Processando ["+cAspPage+"]")
	         
	_aOkAuth := H_WsAuth() //Autenticação da requisitante
	
	If _aOkAuth[1]
	 	do case
		 	case cAspPage == 'customerservices'
		 		cReturn := H_WsCustomer()
		 	case cAspPage == 'orderservices'  
		 		cReturn := H_WsOrder()
		 	case cAspPage == 'paymentservices'  
		 		cReturn := H_WsPayment()
		 	otherwise
		 		cReturn := "<html><body><center><b>Método não encontrado.</b></body></html>"
		Endcase
	Else
		cReturn := _aOkAuth[2]
	EndIf
	
	  nTimer := seconds() - nTimer
	  conout("ASPCONN - Thread Advpl ASP ["+cValToChar(ThreadID())+"] "+;
	  		"Processamento realizado em "+ alltrim(str(nTimer,8,3))+ "s.")
Endif
Return cReturn

