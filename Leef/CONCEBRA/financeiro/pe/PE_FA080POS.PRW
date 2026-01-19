#include "rwmake.ch"
User Function FA080POS
	Local nPos := 0
	Local aDescMotBx := {} 
	Local aMotBx := ReadMotBx()
	Local nI
	For nI := 1 to len( aMotBx )
		If substr(aMotBx[nI],34,01) == "A" .or. substr(aMotBx[nI],34,01) =="P"
			If !(substr(aMotBx[nI],01,03) $ "FAT|LOJ|LIQ|CEC|CMP")
				AADD( aDescMotbx,substr(aMotBx[nI],07,10))
			EndIf
		EndIf
	Next nI
	nPos := AScan( aDescMotBx, "DEBITO CC" )
	If nPos > 0
		cMotBx := aDescMotBx[ nPos ]
	EndIf
Return(cMotBx)
