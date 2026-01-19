#include 'totvs.ch'

/*/{Protheus.doc} FB502COM
Funcao que valida o preechimento do produto, para não permitir selecionar um produto Pai.
Poderá ser utilizado no campo C7_PRODUTO e D1_COD, por exemplo.
@type function
@author Bruno Silva
@since 06/04/2017
@version 1.0
@param cCodProd, character, Codigo do Produto.
@return Logico, Logico
@example
IIF(ExistBlock("FB502COM"), U_FB502COM(cCodProd), .T.)
/*/User Function FB502COM(cCodProd)	
	
	If Posicione("SB1",1,XFILIAL("SB1") + cCodProd,"B1_GRUPO") == "0000"
		MsgAlert("Utilização de Produto 'Pai' não permitida. Selecione algum produto 'Filho'.","Atenção")
		Return .F.
	EndIf
	
Return .T.