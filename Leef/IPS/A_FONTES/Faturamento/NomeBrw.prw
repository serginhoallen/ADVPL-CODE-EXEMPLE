#INCLUDE "PROTHEUS.CH"

User Function NomeBrw()
              
	Local cRet := ""
	                                  
	If SC5->C5_Tipo $ "NCI"
		cRet := POSICIONE("SA1",1,XFILIAL("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,"A1_NOME")                                                              
	Else
		cRet := POSICIONE("SA2",1,XFILIAL("SA2")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,"A2_NOME")                                                          	
	EndIf
	
Return( cRet )	