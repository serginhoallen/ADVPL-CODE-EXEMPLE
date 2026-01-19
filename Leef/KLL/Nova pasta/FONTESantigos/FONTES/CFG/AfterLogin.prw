#include "protheus.ch"

User Function AfterLogin()

IF USIGAADV
    MsgAlert("No próximo acesso use o SIGAMDI, foi liberado novamente!", "ATENÇÃO")
    if Date() >= CTOD("10/08/2021")
        Final('SIGAADV NÃO PERMITIDO!')
    endif
ENDIF
SetKey(K_SH_F7,  { || u_zIsMVC() })     //Shift + F7

Return
