#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} A140ALT

Ponto de Entrada que valida alteração da pré-nota.

@author    Joaquim Novaes Jr
@version   12
@since     25/07/2024
/*/
//------------------------------------------------------------------------------------------

User Function A140ALT()

    Local lRet := .T.
    
    //Validação para bloquear alteração de pré-nota se a mesma for proveniente do sistema Thompson
    If lRet .AND. !Empty(SF1->F1_ZZIDTHO)
        Aviso("Atenção!!!","Pré-nota integrada a partir do sistema Thompson não pode ser alterada pelo Protheus. Se necessário, exclua a pré-nota e refaça pelo portal.",{"Ok"})
        lRet := .F.
    EndIf

Return(lRet)
