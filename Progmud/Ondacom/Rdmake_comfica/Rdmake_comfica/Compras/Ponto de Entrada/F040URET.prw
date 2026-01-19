#INCLUDE "PROTHEUS.CH"
 
/*
    Ponto de entrada para regras de legenda
*/
User Function F040URET()
 
Local aRet := {}
 
If FunName() $ "FINA050|FINA750"   
    aAdd(aRet,{"!Empty(E2_XBLQFIS)","BR_CANCEL"})
Endif
 
Return aRet
 
 
/*
    Ponto de entrada para legenda e descrição ao acionar o botão legendas do browse
*/
User Function F040ADLE()
 
Local aRet := {}             
 
aAdd(aRet,{"BR_CANCEL","Bloqueado Fiscal"})
 
Return aRet
