#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} FC050BROWSE inclui campos na tela de posição de títulos a pagar.
@author wanderson.torrezan
@since 26/09/2019
@version P12
@return aTeste2, Retorna o array com as inclusões necessárias.

@see https://tdn.totvs.com/display/public/mp/FC050BROWSE+-+Inclui+campos+--+91126
/*/

User Function FC050BROWSE()
	Local aTeste2 := paramixb
	AADD(aTeste2,{"Arq CNAB","Arq CNAB"})
Return aTeste2