#include 'totvs.ch'

User Function MT103NAT()

	Local lValid := .T.
			
	// Grava a Natureza digitada apenas na classificação
	//	Alterado em 19/01/2018	por: Dario Jr	Motivo: Falta tratamento para Nota de Conhecimento de Frete
	/*
	If l103Class
		If RecLock("SF1",.F.) 
			SF1->F1_SNATURE := Paramixb
			MsUnlock()
		EndIf	
	EndIf
	*/
Return lValid
