#include "rwmake.ch"        

User Function DV_FREQUEN()    

// Retorna a descricao da frequencia do cliente

lRet:=""
do case
   case M->A1_FREQUEN=="1"
        lRet:="Semanal"
   case M->A1_FREQUEN=="2"
        lRet:="Bisemanal"
   case M->A1_FREQUEN=="3"
        lRet:="Quinzenal 0"
   case M->A1_FREQUEN=="4"     
        lRet:="Quinzenal 1"
   case M->A1_FREQUEN=="5"     
        lRet:="Outros"
   case M->A1_FREQUEN=="6"     
        lRet:="Funcionario"
   case M->A1_FREQUEN=="7" //20180510     
        lRet:="Mensal"        
endcase

return(lRet)        
        