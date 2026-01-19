#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} FC050CAMPOS inclui campos na tela de posição de títulos a pagar.
@author wanderson.torrezan
@since 26/09/2019
@version P12
@return aTeste1, Retorna o array com as inclusões necessárias.

@see https://tdn.totvs.com/display/public/mp/FC050CAMPOS+-+Inclui+campos+--+91125
/*/

user function FC050CAMPOS()
	Local aTeste1 := paramixb
	AADD(aTeste1,{"E5_ARQCNAB","C",12,0})
Return aTeste1