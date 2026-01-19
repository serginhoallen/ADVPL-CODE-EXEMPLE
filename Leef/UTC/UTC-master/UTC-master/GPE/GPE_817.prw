#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01
#include "topconn.ch"

User Function _RH_817()

_nItem:= " "

If alltrim(SRZ->RZ_CC) == "1110505"
	_nItem:="817"
Else
	If SRZ->RZ_TPC=="1"
		_nItem:="796"
	Else
		_nItem:="932"
	Endif
Endif

Return _nItem
                  
                                                                                                                                                                       
