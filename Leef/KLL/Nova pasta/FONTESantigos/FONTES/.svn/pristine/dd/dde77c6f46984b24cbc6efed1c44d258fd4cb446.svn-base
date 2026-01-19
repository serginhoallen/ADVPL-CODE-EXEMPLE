#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT260ACS
Função para alterar o MV_CQ - Por problemas de produtos que caem no CQ sem necessidade.

@type function
@author Rafael Scheibler
@since 08/12/2021
@version P12.1.25

@return null
/*/

User Function MT260ACS()

Local lRet      := .t.
Local cOriginal := "98"
    
    IF "000000" $ RetCodUsr()
        Set Key VK_F5 To
        SetKey( VK_F5, { || U_xAltCQ() } )
        PUTMV( "MV_CQ", cOriginal )
    ELSE
        IF ALLTRIM(GETMV("MV_CQ")) <> cOriginal
            Alert("Manutenção temporária - Favor tentar após 3 minutos!")
            lRet := .f.
        END
    ENDIF

Return lRet


//Rotina que alterar 
User Function xAltCQ()

Local cOriginal := "98"
Local cAtual    := GETMV("MV_CQ")

    IF !"000000" $ RetCodUsr()
        RETURN
    ENDIF

    IF cAtual == cOriginal
        PUTMV( "MV_CQ", "XX" )
        Alert("MV_CQ alterado para XX ... Retorne seu valor original")
    ELSE
        PUTMV( "MV_CQ", cOriginal )
        Alert("MV_CQ restaurado!")
        Set Key VK_F5 To
    ENDIF

Return
