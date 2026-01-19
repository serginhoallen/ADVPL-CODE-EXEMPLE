#INCLUDE "TOPCONN.CH"
#include "totvs.ch"
#include "protheus.ch"
/*
User Function FA050B01
	
	local  aArea := getArea()
	local cBkpFil := cFilAnt //BACK UP DA FILIAL CORRENTE
	local aPedidos := {}
	local cPedido := ""
	local lRet := ""

	if(alltrim(SE2->E2_TIPO) == "PA") .AND. (!Empty(SE2->E2_XPCFIL)) .AND. (!Empty(SE2->E2_XPEDIDO))
		cFilAnt := SE2->E2_XPCFIL //!!!! TROCO A FILIAL CORRENTE !!!!
	
		cPedido := alltrim(SE2->E2_XPEDIDO)
		aPedidos := {{SE2->E2_XPEDIDO,SE2->(RECNO()),SE2->E2_SALDO}}
		
		//cCarteira = identificador da certeira, P=Pagar, R=Receber     
		//nOpc = operacao (1=inclusao;2=cancelamento;3=ajuste valor;4=Ajuste Saldo) 
		//cPedido = Codigo do pedido para gravacao do relacionamento   
		//aPedidos = Array com os pedidos, recno e valor do adiantamento

		//FPedAdtGrv( cCarteira, nOpc, cPedido, aPedidos, lCmp, cDoc, cSerie,aAdtPC,nAutoAdt)
		
		lRet := FPedAdtGrv( "P", 2, cPedido, aPedidos) 

		if!(lRet)
			MsgStop("Erro ao vincular o PA com Pedido de Compras","FA050FIN")
		endif
		cFilAnt := cBkpFil //Devolver a filial corrente
	endif
	
	restArea(aArea)
	
	

return
*/