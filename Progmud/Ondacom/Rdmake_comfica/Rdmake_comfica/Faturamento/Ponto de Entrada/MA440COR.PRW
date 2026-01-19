#INCLUDE "FWMVCDEF.CH"
#Include "PRTOPDEF.CH"
#INCLUDE "TOPCONN.CH"

/*/MA440COR
Ponto de Entrada que altera a legenda
Author : Cleiton Costa
Since  : 28/02/2025
Link   : https://tdn.totvs.com/pages/releaseview.action?pageId=6784501
/*/
User Function MA440COR()

	Local aCores   := PARAMIXB
	Local nI       := 0

	aCores := {}

	aAdd(aCores,{'C5_XROTINA == "1".And.Empty(C5_LIBEROK).And.Empty(C5_NOTA).And.Empty(C5_BLQ)','BR_PINK'})

	For nI := 1 To Len(PARAMIXB)
		aAdd(aCores,{PARAMIXB[nI,1],PARAMIXB[nI,2]})
	Next nI 

return( aCores )

