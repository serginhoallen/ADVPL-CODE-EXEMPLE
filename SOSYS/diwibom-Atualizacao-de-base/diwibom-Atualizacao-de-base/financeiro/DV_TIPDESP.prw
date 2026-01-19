#include "rwmake.ch"        

User Function DV_TIPDESP()    

// Retorna a descricao do tipo de frequencia para lancamento caixinha
lRet:=""
do case
   case M->EU_DTIPDES=="1"
        lRet:="JANTA"
   case M->EU_DTIPDES=="2"
        lRet:="CAFE"
   case M->EU_DTIPDES=="3"
        lRet:="HOTEL"
   case M->EU_DTIPDES=="4"     
        lRet:="ALMOCO"
   case M->EU_DTIPDES=="5"     
        lRet:="ENERGIA"  
   case M->EU_DTIPDES=="6"     
        lRet:="ABASTECIMENTO" 
   case M->EU_DTIPDES=="7"     
        lRet:="PEDAGIO"
   case M->EU_DTIPDES=="8"     
        lRet:="OUTROS"        
endcase

return(lRet)    