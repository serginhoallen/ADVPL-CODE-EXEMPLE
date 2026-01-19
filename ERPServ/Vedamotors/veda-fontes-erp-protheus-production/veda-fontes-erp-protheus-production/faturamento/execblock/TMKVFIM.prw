/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
Programa:		TMKVFIM
Autor:          Carlos Eduardo
Data:           02/04/2008
Descricao:     	Ponto de entrada após a geração do pedido no faturamento - Atualiza Prospect/Cliente - Levar informação de Ficha de Máquina do pedido / orçamento do call center para o pedido do faturamento
Responsavel:	Adriana
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#INCLUDE "rwmake.ch"

User Function TMKVFIM ( cNrAtend, cNrPedido )

// Atualiza campo de instalacao
dbSelectArea("SC5")
dbSetOrder(1)
If dbSeek(xFilial("SC5")+cNrPedido)

	Reclock("SC5",.F.)  
	SC5->C5_ORIGEM := "TMK"
	SC5->C5_CLIENT := SUA->UA_CLIENTE
	SC5->C5_LOJAENT := SUA->UA_LOJA
	SC5->C5_COMIS1 := SUA->UA_COMIS
	SC5->C5_ENTREG := SUA->UA_ENTREG
	SC5->C5_REDESP := SUA->UA_REDESP
	SC5->C5_MENPAD := SUA->UA_MENPAD
	SC5->C5_MENPED := SUA->UA_MENNOTA
	SC5->C5_DESC1 := SUA->UA_DESC1
	SC5->C5_DESC2 := SUA->UA_DESC2
	SC5->C5_DESC3 := SUA->UA_DESC3
	SC5->C5_DESC4 := SUA->UA_DESC4
	SC5->C5_DESCAV := SUA->UA_DESCAV
	SC5->C5_TIPLIB := '2'
	MsUnlock()   
	
	//Grava ICM Ret
	U_FSUBT(SC5->C5_NUM)
EndIf	

// Posiciona ordenação de Item do pedido
dbSelectArea("SC6")
dbSetOrder(1)

// Posiciona item do atendimento call center
dbSelectArea("SUB")
dbSetOrder(1)
dbGoTop()
dbSeek(xFilial("SUB")+cNrAtend)
While !SUB->(EOF()) .and. SUB->UB_FILIAL == xFilial("SUB") .and. SUB->UB_NUM == cNrAtend  
    
	cNumPV := SUB->UB_NUMPV
	cItemPV := SUB->UB_ITEMPV
	
	SC6->(dbGoTop())
	If SC6->(dbSeek(xFilial("SC6")+cNumPV+cItemPV))
		RecLock("SC6")
		SC6->C6_DESCONT := SUB->UB_DESC
		SC6->C6_VALDESC := SUB->UB_VALDESC			
		MsUnlock("SC6")
	EndIf

	SUB->(dbSkip())
	
End	

Return
