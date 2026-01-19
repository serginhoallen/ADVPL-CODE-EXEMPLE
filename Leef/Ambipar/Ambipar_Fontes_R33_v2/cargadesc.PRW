#include "protheus.ch"



user function cargadesc()

dbSelectArea("ZT1")
dbgotop()
while !eof()

	RecLock("ZT1",.F.)
	ZT1_NOMECL := POSICIONE("SA1",1,ZT1->ZT1_FILIAL+ZT1->ZT1_CLIENT+ZT1->ZT1_LOJA,"A1_NREDUZ")                                                 
//	ZT1_RDESDE := POSICIONE("DUY",1,ZT1->ZT1_FILIAL+ZT1->ZT1_CDRDES,"DUY_DESCRI")
	ZT1_DESDES := POSICIONE("DUY",1,ZT1->ZT1_FILIAL+ZT1->ZT1_CDRDES,"DUY_DESCRI")
//	ZT1_RORIDE := POSICIONE("DUY",1,ZT1->ZT1_FILIAL+ZT1->ZT1_CDRORI,"DUY_DESCRI")
	ZT1_ORIDES := POSICIONE("DUY",1,ZT1->ZT1_FILIAL+ZT1->ZT1_CDRORI,"DUY_DESCRI")
	ZT1_VEIDES := POSICIONE("DUT",1,xFilial("DUT")+ZT1->ZT1_TIPVEI,"DUT_DESCRI")
	MsUnlock()
	
	dbSkip()
	
enddo

Return

