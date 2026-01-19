#include "protheus.ch"

User Function M468MOED()
Local lPedidos := PARAMIXB[1] // Pedido = T, Remito = F
Local nMoedSel := PARAMIXB[2] // Moeda Selecionada
Local nTipoGer := PARAMIXB[3] // Tipo 1-Moeda do Pedido , 2 -Moeda Selecionada
Local nMoedaFin := PARAMIXB[4] // Moeda para geração do financeiro
 
//	If nTipoGer == 1
		nMoedaFin := Iif(SC5->C5_MOEDA > 1,Iif(lPedidos,SC5->C5_MOEDA,GetSF2('F2_MOEDA')),nMoedaFin)
//	ElseIf nTipoGer == 2
//		nMoedaFin := nMoedSel
//	EndIf
Return(nMoedaFin)
