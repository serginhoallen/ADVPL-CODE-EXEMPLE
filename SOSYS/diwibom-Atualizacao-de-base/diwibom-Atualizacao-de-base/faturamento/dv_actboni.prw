#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DV_ACTBONI ³ Autor ³Eleandro Casagrande  ³ Data ³ Nov/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Aviso ref saldo quando selecionar o contrato de bonificacao³±±
±±³          ³ Validacao do usuario no campo C5_CTRBONI                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function DV_ACTBONI()

Local _aArea := getarea()

Local _lRet   := .T.
Local _lBonif := .T.
Local nX      := 0
Local nPosTes := aScan(aHeader, {|x| AllTrim(x[2])=="C6_TES"})

//PERCORRE O aCols DO PEDIDO PARA VERIFICAR SE HA ALGUM PRODUTO
//BONIFICADO OU DEIXA O USUARIO CONTINUAR
For nX := 1 to Len(aCols)
   //Trata Somente Itens Nao Deletados
	If !aCols[nX][Len(aHeader)+1]
	   If aCols[nX][nPosTes] == "508"
	      _lBonif := .T.
	   EndIf
	EndIf
Next nX

//Caso algum produto seja bonificado executa a validacao
If _lBonif
	DbSelectArea("SZR")
	DbSetOrder(2)
	If !DbSeek(xFilial("SZR")+m->c5_cliente+m->c5_lojacli+m->c5_ctrboni )
	   msginfo ("Numero de contrato nao existe p/ este cliente !", "Aviso" )
	   _lRet := .F.
	EndIf
EndIf

restarea(_aArea)

return(_lRet)