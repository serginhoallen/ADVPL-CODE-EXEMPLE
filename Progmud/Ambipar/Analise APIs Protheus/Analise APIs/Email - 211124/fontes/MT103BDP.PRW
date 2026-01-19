#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MT103BDP

Ponto de Entrada que alteração de parcelas.

@author    Joaquim Novaes Jr
@version   12
@since     25/07/2024
/*/
//------------------------------------------------------------------------------------------

User Function MT103BDP()

    Local lRet := .F.
    
    //Bloquear alteração de de gride de parcelas se NF integrada do sistema Thompson
    If !lRet .AND. !Empty(SF1->F1_ZZIDTHO)
        lRet := .T.
    EndIf

Return(lRet)
