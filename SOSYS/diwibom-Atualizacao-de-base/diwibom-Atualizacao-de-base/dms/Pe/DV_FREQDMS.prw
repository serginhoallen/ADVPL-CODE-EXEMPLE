#include "rwmake.ch"        

User Function DV_FREQDMS()    

// Retorna a descricao da frequencia do cliente para DMS

lRet:=""
do case
   case M->A1_FREQUEN=="1"
        lRet:="1 x Semana"
   case M->A1_FREQUEN=="2"
        lRet:="2 x semana"
   case M->A1_FREQUEN=="3"
        lRet:="Quinzenal 2/4"
   case M->A1_FREQUEN=="4"     
        lRet:="Quinzenal 2/4"
   case M->A1_FREQUEN=="5"     
        lRet:="MENSAL"  
   case M->A1_FREQUEN=="6"     
        lRet:="MENSAL"
endcase

return(lRet)    


User Function DV_FRQDMS2()    

// Retorna a descricao da frequencia do cliente para DMS

lRet:=""
do case
   case M->A1_FREQUEN=="1"
        lRet:="S"
   case M->A1_FREQUEN=="2"
        lRet:="P"
   case M->A1_FREQUEN=="3"
        lRet:="B"
   case M->A1_FREQUEN=="4"     
        lRet:="B"
endcase

return(lRet)  