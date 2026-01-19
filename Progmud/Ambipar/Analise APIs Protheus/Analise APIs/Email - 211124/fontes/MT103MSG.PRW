#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MT103MSG

Ponto de Entrada que valida se mensagem de informações alteradas na classificação
serão exibidas.

@author    Joaquim Novaes Jr
@version   12
@since     25/07/2024
/*/
//------------------------------------------------------------------------------------------

User Function MT103MSG()

    Local lRet := .T.
    
    //Bloquear de mensagem de gravação se NF integrada do sistema Thompson
    If lRet .AND. !Empty(SF1->F1_ZZIDTHO)
        lRet := .F.
    EndIf

Return(lRet)
