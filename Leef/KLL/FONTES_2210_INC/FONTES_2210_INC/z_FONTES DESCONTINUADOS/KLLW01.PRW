#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLV01
FUNÇÃO PARA FAZER O WHEN DO CAMPO B1_CONTA

@type function
@author Edson Deluca
@since 18/12/2021
@version P12.1.27

@return WHEN DE B1_CONTA
/*/

User Function KLLW01()

Local lRet := .T.
Local I    := 0

If INCLUI
    aContent := FWGetSX5("Z1")
    For I:=1 to Len(aContent)
        If Trim(M->B1_TIPO)==Trim(aContent[I][3])
            If Trim(M->B1_TIPO)=="MO"
                If Substr(M->B1_COD,1,3)=="MOD"
                    lRet := .F.
                Else
                    lRet := .T.
                EndIf
            Else
                lRet := .F.
            EndIf
        EndIf
    Next I
EndIf
Return lRet
