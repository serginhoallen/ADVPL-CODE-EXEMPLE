#INCLUDE "TOPCONN.CH"
#include "totvs.ch"
#include "protheus.ch"



User Function FA050FIN()
	local  aArea := getArea()
	local lRet := .F.
	

	if(alltrim(SE2->E2_TIPO) == "PA") .AND. (!Empty(SE2->E2_XPCFIL)) .AND. (!Empty(SE2->E2_XPEDIDO))
		
		lRet := U_fGrvFIE(SE2->(RECNO()),1) 
		if!(lRet)
			MsgStop("Erro ao vincular o PA com Pedido de Compras","FA050FIN")
		endif

	endif
	
	restArea(aArea)
return