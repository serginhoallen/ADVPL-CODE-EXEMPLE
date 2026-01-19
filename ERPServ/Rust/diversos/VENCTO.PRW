#include "rwmake.ch"

USER FUNCTION VENCTO()

_cDia := SUBST(DTOS(SE2->E2_VENCREA),7,2)
_cMes := SUBST(DTOS(SE2->E2_VENCREA),5,2)
_cAno := SUBST(DTOS(SE2->E2_VENCREA),1,4)
aVENC := _cDia + _cMes + _cAno

RETURN(aVENC)