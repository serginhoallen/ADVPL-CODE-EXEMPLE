#INCLUDE "TOTVS.ch"

/*/{Protheus.doc} MT110LEG
PE utilizado para montar a Legenda na rotina de "Solicitação de Compras."
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/11/2021
@return array, Legenda
/*/
User Function MT110LEG()

    Local aRet := PARAMIXB[1]

    AADD( aRet, { 'BR_AZUL_CLARO', 'Solicitação CAPEX' } )

Return( aRet )
