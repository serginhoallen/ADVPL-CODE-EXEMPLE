#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLG02
Função para abastecer o campo Conta conforme o tipo
Preenche apenas o B1_CONTA

@type function
@author Edson Deluca
@since 07/12/2021
@version P12.1.27

@return B1_CONTA
/*/

User Function KLLG02()

Local cRet := space(TamSX3("B1_CONTA")[1]) //space(20)
Local I    := 0

aContent := FWGetSX5("Z1")
For I:=1 to Len(aContent)
    If Trim(M->B1_TIPO)==Trim(aContent[I][3])
        If Trim(M->B1_TIPO)=="MO"
            If Substr(M->B1_COD,1,3)=="MOD"
                cRet := aContent[I][4]
            EndIf
        Else
            cRet := aContent[I][4]
        EndIf
    EndIf
Next I

Return cRet
