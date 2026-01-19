#INCLUDE "FWMVCDEF.CH"
#Include "PRTOPDEF.CH"
#INCLUDE "TOPCONN.CH"

/*/MA410COR
Ponto de Entrada que altera a legenda
Author : Cleiton Costa
Since  : 28/02/2025
Link   : https://tdn.totvs.com/display/public/PROT/DT_MA410COR_Alterar_cores_do_cadastro_do_status_do_pedido
/*/
User Function MA410COR()

	Local aCores   := PARAMIXB
	Local nI       := 0

	aCores := {}
	aAdd(aCores,{'C5_XROTINA == "1".And.Empty(C5_LIBEROK).And.Empty(C5_NOTA).And.Empty(C5_BLQ)','BR_PINK'  ,'Pré-Pedido de Venda'})

	For nI := 1 To Len(PARAMIXB)
		aAdd(aCores,{PARAMIXB[nI,1],PARAMIXB[nI,2],PARAMIXB[nI,3]})
	Next nI 

return( aCores )
	

/*/{Protheus.doc} MA410LEG
Ponto de entrada que adiciona a legenda
Author : Cleiton Costa
Since  : 28/02/2025
Link   : https://tdn.totvs.com/display/public/PROT/MA410LEG+-+Alterar+textos+da+legenda+de+status+do+pedido
	/*/
User Function MA410LEG()
	
	Local aLegNew := ParamIXB
	
	AADD( aLegNew, {"BR_PINK","Pré-Pedido de Venda"} ) 

Return( aLegNew )
