#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT381FIL
Ponto de Entrada para filtro = somente chama rotina de limpeza SD4

@type function
@author Rafael Scheibler
@since 01/09/2020
@version P12.1.25

@return
/*/

User function MT381FIL()

Local cRet   := ""           

    If FindFunction( "U_KLLA009" )
        U_KLLA009()
    Endif

Return cRet
