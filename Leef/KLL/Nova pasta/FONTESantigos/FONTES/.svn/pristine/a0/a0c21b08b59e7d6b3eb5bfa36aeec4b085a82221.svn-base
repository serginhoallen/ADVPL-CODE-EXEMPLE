#INCLUDE "TOTVS.ch"

/*/{Protheus.doc} MT110COR
PE utilizado para montar as regras da legenda na rotina de "Solicitação de Compras."
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/11/2021
@return array, Legenda
/*/
User Function MT110COR()

    Local aRet := aClone( PARAMIXB[1] )

    AADD( aRet, { 'C1_APROV $ " ,L,B,R" .And. C1_QUJE >= 0 .And. C1_UNIDREQ <> Space(Len(C1_UNIDREQ))', 'BR_AZUL_CLARO' } )
    ASORT( aRet,,, { |x, y| x > y } ) 

Return( aRet )
