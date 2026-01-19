#include "rwmake.ch"        

User Function DV_STATCON()    

// Preenche novo campo Status Conservadora(T9_DSTATUS) cfe DMS

lRet:=""
do case
   case M->T9_STSKIBN=="01"
        lRet:="USADA"
   case M->T9_STSKIBN=="02"
        lRet:="ALOC"
   case M->T9_STSKIBN=="03"
        lRet:="NOVA"
   case M->T9_STSKIBN=="04"     
        lRet:="MANUT"  
   case M->T9_STSKIBN=="05"     
        lRet:="PROC"
   case M->T9_STSKIBN=="06"     
        lRet:="DESCA"  
   case M->T9_STSKIBN=="07"     
        lRet:="MANUT"   
   case M->T9_STSKIBN=="08"     
        lRet:="PERD"
   case M->T9_STSKIBN=="09"     
        lRet:="PERD"
endcase

return(lRet)    