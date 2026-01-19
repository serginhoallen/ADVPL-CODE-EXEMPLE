#include 'protheus.ch'

/*/{Protheus.doc} FA740BRW
//Ponto de entrada: adicionar botoes na 
enchoice do funcoes contas a receber 
@author celso.junior
@since 06/06/2019
@version 1.0
@type function
/*/
User Function FA740BRW()

	Local aRotina := {} //ParamIxb

	aAdd( aRotina , { "# Impr. Bol. API", "U_BOLSOL()", 0, 6 })
	aAdd( aRotina , { "# Logs PMI - ITAU", "U_xCadZE9()", 0, 6 , 0 })
	aAdd( aRotina , { "# Banco - Boleto - DANFE", "U_XBOLBANCO()", 0, 6 })
	aAdd( aRotina , { "# Limpa Borderô - Tit. API Itaú", "U_XLimpBor()", 0, 6 })
	
Return( aRotina )
	