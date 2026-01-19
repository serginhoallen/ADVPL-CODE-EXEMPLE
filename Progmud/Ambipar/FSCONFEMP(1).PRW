#INCLUDE "TOTVS.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} FSCONFEMP

Função para confirmar empresa e filial.

@author    Joaquim Novaes Jr
@version   12
@since     11/11/2022
/*/
//------------------------------------------------------------------------------------------

User Function FSCONFEMP(cEmpAux,cFilAux)

    Default cEmpAux := "00"
    Default cFilAux := "01010"
    
    If Type('cEmpAnt') == 'U' .OR. Type('cFilAnt') == 'U' .OR. cEmpAnt <> cEmpAux
        RpcClearEnv()
        RpcSetType(3)
        RpcSetEnv(cEmpAux, cFilAux)
    ElseIf cFilAnt <> cFilAux
        cFilAnt := cFilAux
    Else
        RpcClearEnv()
        RpcSetType(3)
        RpcSetEnv("00", "01010")
    EndIf

Return
