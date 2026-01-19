#include 'totvs.ch'

User Function MTA160MNU()
	Local _aArea   := GetArea()
	
	aadd(aRotina,{'Reenvia E-mail Cotação','U_COTIniciar({SC8->C8_NUM})' , 0 , 1 ,0,NIL })
	
	RestArea(_aArea)
Return (aRotina)

/////////////////////////////////////////////////////////////////////////////////////
// Inserido por Dario Jr em 16/01/2020 - Adaptação para Protheus 12.1.25 (MATA161)
User Function MTA161BUT()
	Local _aArea   := GetArea()
	Local aRotina :=  PARAMIXB[1] 

	aadd( aRotina,{'Reenvia E-mail Cotação','U_COTIniciar({SC8->C8_NUM})' , 0 , 1 ,0,NIL })

	RestArea(_aArea)

Return ( aRotina )
// Fim de: Inserido por Dario Jr em 27/04/2018 - Adaptação para Protheus 12 (MATA161)
/////////////////////////////////////////////////////////////////////////////////////
