#include "protheus.ch"

User Function AfterLogin()

IF USIGAADV
    MsgAlert("No próximo acesso use o SIGAMDI, foi liberado novamente!", "ATENÇÃO")
    if Date() >= CTOD("10/08/2021")
        Final('SIGAADV NÃO PERMITIDO!')
    endif
ENDIF

if cEmpAnt = "02" .and. ddatabase >= ctod("30/10/23") .and. ddatabase < ctod("01/11/23")
    ddatabase := ctod("01/11/23")
endif
SetKey(K_SH_F7,  { || u_zIsMVC() })     //Shift + F7

Return
