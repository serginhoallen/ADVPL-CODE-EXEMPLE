#include "rwmake.ch"     
#include "topconn.ch"

User Function fBsSegVda()
 
Local cvrbB_	:= "859"
Local nVlB__	:= 0
Local cSeg2__	:= GetMv("MV_XGSTSEG") 
Local cSeg3__	:= GetMv("MV_XDIRSEG") 

If Alltrim(SRA->RA_FILIAL) == "08" 
	nVlB__	:= GetMv("MV_XBSV08") 
EndIf

If Alltrim(SRA->RA_FILIAL) == "10"
	nVlB__	:= GetMv("MV_XBSV10") 
EndIf

iF SRA->RA_MAT $ cSeg2__
	nVlB__	:= GetMv("MV_XBSEG2") 
Else
	nVlB__	:= GetMv("MV_XBSSEG") 
EndIf

iF Alltrim(SRA->RA_MAT) == AllTrim(cSeg3__)
	nVlB__	:= GetMv("MV_XBSEG3") 
EndIf

iF nVlB__ > 0 
	FGeraVerba(cvrbB_,Round(nVlB__,2),,,,,,,,,.T.)
EndIf  

Return
