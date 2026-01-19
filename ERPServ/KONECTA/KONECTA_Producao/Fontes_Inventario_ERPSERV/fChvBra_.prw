#INCLUDE "rwmake.ch"

User Function fChvBra_()

Local __cArea__ 	:= GetArea()
Local _NumArqu 		:= StrZero(Val(SRA->RA_FILIAL+SRA->RA_MAT+STRTRAN(TIME(),":","")),20)

RestArea(__cArea__)
Return _NumArqu       