#include "TOTVS.CH"
user function VLDD3CC()
	Local lRet:= .T.
	local cVarD3CC := ''
	cVarD3CC :=  M->cTM
	if  !(Empty(cVarD3CC))
		lRet:=iif('MATA241'$FUNNAME(),iif(cVarD3CC$alltrim(GETMV("LF_MT241")),.F.,.T.),.T.)
	endif
return(lRet)


// iif(FUNNAME()=='MATA241',iif( M->cTM == '620',ctb105cc() .and. !(Vazio()),.F.),.T.)                                             
// when - U_VLDD3CC()                                                 
iif(FUNNAME()=='MATA241',iif( M->cTM == '620',(ctb105cc() .and. !(Vazio)()),(Vazio() .and. ctb105cc())),.T.)
