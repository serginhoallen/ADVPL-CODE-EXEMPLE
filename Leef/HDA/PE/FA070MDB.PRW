#include 'totvs.ch'
#include 'Protheus.ch'

user function FA070MDB
   // CHAMADO 50070 - MACHADO - LEEF
   if alltrim(se1->e1_portado)=="DEP" .and. alltrim(cMotBx)=="NORMAL"
      cBanco  :=PADR('237' ,TAMSX3("A6_COD")[1])       // 3
      cAgencia:=PADR('3471',TAMSX3("A6_AGENCIA")[1])   // 5
      cConta  :=PADR('428' ,TAMSX3("A6_NUMCON")[1])    // 10
   endif   
return .t.
