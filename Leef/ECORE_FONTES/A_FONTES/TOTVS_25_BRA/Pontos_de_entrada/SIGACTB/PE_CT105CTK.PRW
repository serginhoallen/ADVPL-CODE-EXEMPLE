#include "protheus.ch"

User Function CT105CTK

if !CTK->CTK_LOTE $ SuperGETMV("LF_LOTLIB",.F.,"")  .AND. (FWISINCALLSTACK("CTBA102").OR. FWISINCALLSTACK("CTBA500"))
    CTK->CTK_TPSALD := "9"
elseif Empty(CTK->CTK_TPSALD) 
    CTK->CTK_TPSALD := "1"
endif

Return
