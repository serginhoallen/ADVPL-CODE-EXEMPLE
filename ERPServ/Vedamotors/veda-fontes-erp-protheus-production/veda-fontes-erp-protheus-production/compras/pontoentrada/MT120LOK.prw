#include "protheus.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT120LOK  ºAutor  ³Fabricio Cargnin    º Data ³  03/22/19   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE na validação da linha do pedido de compras               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT120LOK()
************************
Local lRet:=.T.
Local cProduto:=GdFieldGet("C7_PRODUTO")
Local aAreaSB1:=SB1->(GetArea())
Local aAreaQE6:=QE6->(GetArea())
Local aAreaSA5:=SA5->(GetArea())

SB1->(DBSetOrder(1))
QE6->(DBSetOrder(1))
SA5->(DBSetOrder(2))   /// Produto + Fornecedor + Loja
SB1->(DBSeek(xFilial("SB1")+cProduto))

If SB1->B1_TIPOCQ=="Q"
	
	If !QE6->(DBSeek(xFilial("QE6")+SB1->B1_COD))
		Aviso("Inspeção Não Cadastrada","O produto "+Alltrim(cProduto)+" não possui os cadastros de qualidade completos. Favor verificar com equipe de qualidade dos cadastros para continuar com o processo de compra.",{"Volta"})
	Endif

	If !SA5->(DBSeek(xFilial("QE6")+SB1->B1_COD+CA120FORN+CA120LOJ))
		Aviso("Amarração não informada","O produto "+Alltrim(cProduto)+" não possui amarração com o fornecedor informado. Favor cadastrar para continuar com o processo de compra.",{"Volta"})
	Endif

Endif    

RestArea(aAreaQE6)
RestArea(aAreaSA5)
RestArea(aAreaSB1)

Return lRet
