#include "rwmake.ch"
#include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED031    º Autor ³ Marcos Rogerio     º Data ³  08/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para validar a digitacao da quantidade do pedido    º±±
±±º          ³ de venda devendo ser multiplos da quantidade por embalagem º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Vedamotors Com. de Juntas Ltda.                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function VED031()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local nPosPrd := GdFieldPos("C6_PRODUTO")
	Local lRet    := .F.

	Private nQuant := 0

	nMsg :=                  "Quantidade informada neste item nao esta correta......."
	nMsg := nMsg + chr(13)
	nMsg := nMsg + chr(13) + "Deve ser informado o multiplo da quantidade por embalagem."
	nMsg := nMsg + chr(13) + "Quantidade por embalagem neste produto = " + str(SB1->B1_QE)

	_cProd := aCols[n][nPosPrd]                              //Incluido por Alexandre em 23/11/01

	If empty(_cProd)
		_cProd := m->c6_produto
	EndIf

	SB1->(DbSetorder(1))                                               //Incluido por Alexandre em 23/11/01
	SB1->(DbSeek(xFilial("SB1")+_cProd,.F.))

	nQuant := MOD(M->C6_QTDVEN,SB1->B1_QE)

	lRet := iif(M->C6_QTDVEN < SB1->B1_LM, .F., .T.)

	If nQuant = 0 .and. lRet
		Return(M->C6_QTDVEN)
	elseif  nQuant <> 0 .and.  lRet
		MsgBox (nMsg,"Erro!!!","STOP")
		Return(0)
	elseif  nQuant = 0 .and. !lRet
		nMsg :=                  "Quantidade menor que o lote mínimo......."
		nMsg := nMsg + chr(13)
		nMsg := nMsg + chr(13) + "Lote mínimo deste produto = " + Str(SB1->B1_LM) 
		nMsg := nMsg + chr(13) + "Quantidade informada = " + str(M->C6_QTDVEN)

		MsgBox (nMsg,"Erro!!!","STOP")
		Return(0)
	EndIf





