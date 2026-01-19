#include "TOTVS.CH"
user function VLDD3CC()
Local lRet:= .T.
lRet:=iif('MATA241'$FUNNAME(),iif(M->cTM$GETMV("LF_MT241"),.F.,.T.),.T.)
return(lRet)


// iif(FUNNAME()=='MATA241',iif( M->cTM == '620',ctb105cc() .and. !(Vazio()),.F.),.T.)                                             
// when - U_VLDD3CC()                                                 
