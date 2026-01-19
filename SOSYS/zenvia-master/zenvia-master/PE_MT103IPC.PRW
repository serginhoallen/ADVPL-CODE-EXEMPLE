#INCLUDE "TOTVS.CH"

User Function MT103IPC

Local _nItem := PARAMIXB[1]
Local _nPosCod := AsCan(aHeader,{|x|Alltrim(x[2])=="D1_COD"})
Local _nPosDes := AsCan(aHeader,{|x|Alltrim(x[2])=="D1_ZENDCPR"})

	If _nPosCod > 0 .And. _nItem > 0
		aCols[_nItem,_nPosDes] := POSICIONE( "SB1", 1, xFilial("SB1") + aCols[_nItem,_nPosCod], "B1_DESC" )
	Endif

Return                             