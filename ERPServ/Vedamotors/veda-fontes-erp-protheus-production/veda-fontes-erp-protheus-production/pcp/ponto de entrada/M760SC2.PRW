#include "protheus.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M760SC2   ºAutor  ³Fabricio Cargnin    º Data ³  05/12/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE para manipular a quantidade gerada de OP por ponto de    º±±
±±º          ³pedido de produtos Extintos                                 º±±
±±º          ³Por Default o sistema gera a necessidade +1 mas nos casos   º±±
±±º          ³de produtos extintos o sistema não deve gera como necessi-  º±±
±±º          ³dade este excedente.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function M760SC2
	*********************
	Local aArea		:=SaveArea1({"SB1","SB2"})
	Local lGerQtdEx :=SuperGetMV("VD_GEROPEX",.F.,.T.)  //// Parametro que define se habilita a geração de quantidade exata para produtos extintos
	Local lAtivo:=SUPERGETMV("VDMT681ATI",.F.,.F.)
	Local cArmParame:=""

	SB1->(DBSetOrder(1))
	SB2->(DBSetOrder(1))
	SB1->(DBSeek(xFilial("SB1")+SC2->C2_PRODUTO))

	If !SB2->(DBSeek(xFilial("SB2")+SC2->C2_PRODUTO+SC2->C2_LOCAL))
		CriaSB2(SC2->C2_PRODUTO,SC2->C2_LOCAL)
		SB2->(DBSeek(xFilial("SB2")+SC2->C2_PRODUTO+SC2->C2_LOCAL))
	Endif

	If lGerQtdEx

		lLE:=.T.

		If SB1->B1_LE>0 .and. MOD(SC2->C2_QUANT,SB1->B1_LE)==0 /// Quando Pto de pedidos = 0 e o sistema tenha gerado quantidade diferente do lote economico ou múltiplos dele
			lLE:=.F.
		Endif

		If SB1->B1_EMIN==0 .and.SC2->C2_QUANT>1  .and.  lLE
			SC2->C2_QUANT	:=SC2->C2_QUANT-1
			GravaB2Pre("-",1)  					//// Atualiza o saldo  previsto para OP
		Endif

	Endif

	SC2->C2_REVISAO := SB1->B1_REVATU

	If(lAtivo)
		
		cArmParame:=AllTrim(SuperGetMV("VDMT681ALM",.F.,SC2->C2_LOCAL))

		If(cArmParame<>"" .and. !Empty(cArmParame))
			If(SC2->C2_LOCAL<>cArmParame .and. SB1->B1_TIPO=="PA")
				SC2->C2_LOCAL:=cArmParame
			EndIf
		EndIf

	EndIf

	RestArea1(aArea)

Return
