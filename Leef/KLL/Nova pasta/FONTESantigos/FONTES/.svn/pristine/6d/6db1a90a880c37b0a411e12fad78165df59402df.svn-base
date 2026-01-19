#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} TMKBARLA
PE usado para criar novas opções customizadas na barra lateral do Tele Vendas
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/12/2020
@return array, Array com as novas opções
/*/
User Function TMKBARLA()
	    
	Local aRet := {}  

    aAdd( aRet, { "S4WB010N" ,{|| U_KLLR010(NIL, .T.) }, "Impressao" } )

Return( aRet )
