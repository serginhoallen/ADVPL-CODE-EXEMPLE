#INCLUDE "Acdv023.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'APVT100.CH'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CB023Sld   ³ Autor ³ Anderson Rodrigues  ³ Data ³ 28/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o saldo para validacao da qtd do apontamento       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function CB023Sld(cOP,cProduto,cOperacao)
Local cOper1SH6,cOper2SH6
Local nQtd1SH6   := 0
Local nQtd2SH6   := 0
Local nRecSH6
Local nSaldo     := 0
Local nRecSH6Atu := SH6->(Recno())
Local nSldOperAnt := 0
Local cSeek		:= xFilial("SH6")+cOP+cProduto

SH6->(DbSetOrder(1))

If ! SH6->(DbSeek(cSeek+cOperacao))
	If Empty(cApontAnt) .or. ! SH6->(DbSeek(cSeek+cApontAnt))
		nSaldo:= (nQtdOP - nSaldo) // Saldo disponivel considerando a quantidade ja apontada
		SH6->(DbGoTo(nRecSH6Atu))
		Return(nSaldo)
	EndIf
	While ! SH6->(EOF()) .and. SH6->(H6_FILIAL+H6_OP+H6_PRODUTO+H6_OPERAC) == cSeek+cApontAnt
		nSaldo+= SH6->H6_QTDPROD
		SH6->(DbSkip())
	Enddo
	SH6->(DbGoTo(nRecSH6Atu))
	Return(nSaldo)
EndIf
//calcula saldo da operacao anterior
SH6->(DbSeek(cSeek+cApontAnt))
While ! SH6->(EOF()) .and. SH6->(H6_FILIAL+H6_OP+H6_PRODUTO+H6_OPERAC) == cSeek+cApontAnt
	nSldOperAnt+= SH6->H6_QTDPROD+SH6->H6_QTDPERD
	SH6->(DbSkip())
Enddo
SH6->(DbSeek(cSeek+cOperacao))
While ! SH6->(EOF()) .and. SH6->(H6_FILIAL+H6_OP+H6_PRODUTO+H6_OPERAC) == cSeek+cOperacao
	nQtd1SH6 += (SH6->H6_QTDPROD+SH6->H6_QTDPERD) // Total de Producao da operacao atual inclusive perda
	cOper1SH6:= SH6->H6_OPERAC
	nRecSH6  := SH6->(Recno())
	SH6->(DbSkip())
Enddo
If nQtd1SH6 >= If(Empty(cApontAnt) .Or. cOperacao == cPriOper ,nQtdOP,nSldOperAnt)
	nSaldo := 0
	SH6->(DbGoTo(nRecSH6Atu))
	Return(nSaldo)
EndIf
SH6->(DbGoTo(nRecSH6))
While ! SH6->(BOF()) .and. SH6->(H6_FILIAL+H6_OP+H6_PRODUTO+H6_OPERAC) == cSeek+cOper1SH6
	SH6->(DbSkip(-1))
Enddo

cOper2SH6:= SH6->H6_OPERAC
While ! SH6->(BOF()) .and. SH6->(H6_FILIAL+H6_OP+H6_PRODUTO+H6_OPERAC) == cSeek+cOper2SH6
	nQtd2SH6+= SH6->H6_QTDPROD // Aqui deve considerar a somente a producao sem perda.
	SH6->(DbSkip(-1))
Enddo
If Empty(nQtd2SH6)
	nSaldo:= (nQtdOP-nQtd1SH6) // Neste caso o Saldo disponivel e o total da OP
Else
	nSaldo:= (nQtd2SH6-nQtd1SH6)
Endif
If nSaldo < 0
	nSaldo:= 0
Endif
SH6->(DbGoTo(nRecSH6Atu))

Return(nSaldo)
