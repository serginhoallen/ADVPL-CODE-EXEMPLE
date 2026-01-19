#include 'protheus.ch'

user function NWLGerJsonInt()
	Local bIntOk := .F.
	
	If !Empty(SC7->C7_NUM)
		//RpcSetEnv("01","01")

		bIntOk := Processa( { || U_NWL002("integrar",SC7->C7_NUM) },"Integrando pedido !!")
		
		////U_NWL002("atualizar",cPedido)
	EndIf

	If bIntOk
		Aviso("Atenção","Pedido Enviado!",{"Ok"})
	EndIf
Return