#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT410BRW

@type function
@author Rafael Scheibler
@since 02/09/2021
@version P12.1.25

@return null
/*/

User Function MT410BRW()

    IF FindFunction("U_KLLNS03")
        SetKey(VK_F5, {|| U_KLLNS03()})
    ENDIF

Return
