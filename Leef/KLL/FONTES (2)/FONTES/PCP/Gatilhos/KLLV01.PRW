#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLV01
FUNÇÃO PARA VALIDAR O CAMPO B1_CONTA

@type function
@author Edson Deluca
@since 18/12/2021
@version P12.1.27

@return VALID DE B1_CONTA
/*/

User Function KLLV01()

Local cFalse := space(TamSX3("B1_CONTA")[1]) //space(20)
Local cTrue  := M->B1_CONTA
Local lRet   := .F.
Local I    := 0

aContent := FWGetSX5("Z1")
For I:=1 to Len(aContent)
    If Trim(M->B1_TIPO)==Trim(aContent[I][3])
        If Trim(M->B1_TIPO)=="MO"
            If Substr(M->B1_COD,1,3)=="MOD"
                lRet := .T.
            EndIf
        Else
            lRet := .T.
        EndIf
    EndIf
Next I

If lRet .And. Substr(M->B1_CONTA,1,4)<>"1150"
    MsgStop("Não pode mudar a conta qaundo for um produto de estoque, Verifique!")
    Return cFalse
EndIf

If !lRet .And. Substr(M->B1_CONTA,1,4)=="1150"
    MsgStop("Não pode usar conta de estoque neste tipo de produto, Verifique!")
    Return cFalse
EndIf

Return cTrue

