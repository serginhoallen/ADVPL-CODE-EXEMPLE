#include "TOTVS.CH"
user function VLDD3CC()
Local lRet:= .T.
lRet:=iif('MATA241'$FUNNAME(),iif(M->cTM$GETMV("LF_MT241"),.F.,.T.),.T.)
return(lRet)
