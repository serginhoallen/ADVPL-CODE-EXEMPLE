#INCLUDE "TOTVS.CH"
/*/-----------------------------------------------------------------/
{Protheus.doc} MT103TPC
O ponto de entrada MT103TPC possibilita a alteração do conteúdo do
parâmetro MV_TESPCNF, que permite informar os códigos dos TES que
não exigem pedido de compra.
Localização: A103LinOk - Validação da linha do documento de entrada.
Programa Fonte: MATA103.PRW

@type  User Function
@author Jean Rehermann - Solutio IT
@since 28/05/2020
@version P12.25

@return cRetTesPc = Lista de TES que não precisam de pedido de compras
/-----------------------------------------------------------------/*/
User Function MT103TPC()

	Local cMVTESPCNF := AllTrim( PARAMIXB[1] ) // Conteúdo do parâmetro MV_TESPCNF
	Local cESTESNPC1 := AllTrim( SuperGetMV("ES_TESNPC1") )
	Local cESTESNPC2 := AllTrim( SuperGetMV("ES_TESNPC2") )
	Local cESTESNPC3 := AllTrim( SuperGetMV("ES_TESNPC3") )
	Local cRetTesPc  := cMVTESPCNF

	If !Empty( cESTESNPC1 )
		cRetTesPc += ";"+ cESTESNPC1
	EndIf

	If !Empty( cESTESNPC2 )
		cRetTesPc += ";"+ cESTESNPC2
	EndIf

	If !Empty( cESTESNPC3 )
		cRetTesPc += ";"+ cESTESNPC3
	EndIf

Return( cRetTesPc )