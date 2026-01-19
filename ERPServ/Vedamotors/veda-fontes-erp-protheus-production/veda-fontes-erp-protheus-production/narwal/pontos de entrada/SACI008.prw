#Include 'Protheus.ch'
#include 'totvs.ch'

//O ponto de entrada SACI008 é utilizado logo após a gravação da baixa a receber 
//e tem como objetivo o tratamento complementar da baixa a receber.
User Function SACI008()
	Local cNum   := SE1->E1_NUM
	Local cNumOP := SE1->E1_ZCODOP

	If !Empty(SE1->E1_ZCODOP)
		RecLock("SE5",.F.)
		SE5->E5_ZCODOP := cNumOP
		SE5->(MsUnLock())
	EndIf
	
Return
