#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MNTA4008
Ponto de Entrada para criar item de menu

@type function
@author Rafael Scheibler
@since 13/05/2021
@version P12.1.25

@return null
/*/
User Function MNTA400I()

Local aRot :=  aClone(ParamIXB[1])

    aAdd(aRot,{"Corrige OS x OP","U_MNTAX400()" ,0,4,,.F.})
    
Return aRot
