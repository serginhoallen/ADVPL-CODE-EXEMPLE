#include 'protheus.ch'

/*/{Protheus.doc} FI040ROT
//Ponto de entrada: adicionar botoes na 
enchoice do contas a receber 
@author celso.junior
@since 06/06/2019
@version 1.0
@type function
/*/
User Function FI040ROT()

	Local aRotina := ParamIxb

	aAdd( aRotina , { "# Impr. Bol. API", "U_BOLSOL()", 0, 6 })
	//aAdd( _aRotina , { "# Logs PMI - ITAU", "U_xCadZE1()", 0, 6 , 0 })

Return( aRotina )	
