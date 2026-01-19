#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

User Function KFAT001C()        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT001c ³ Autor ³ Silvio Cazela         ³ Data ³ 03.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro Geral de Indenizacoes - ExecBlock Valida Linha    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Out/2003  ³ Eleandro      ³Conversao para ap7                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
nLinGetD:=n
Lvolta:=.t.
xChv := FunName()

If ( xChv == "#KFAT001" )
	If ( acols[n][nPosQtd] <= 0 ) .and. acols[n][Len(aHeader)+1] <> .t.
		Help(" ",1,"QTDEINVAL",,"Quantidade Invalida !",3,1)
		Lvolta:=.f.
	Endif
	
	nValor := 0
	nTot   := 0
	For xSm:=1 to len(acols)
		If ( acols[xSm][Len(aHeader)+1] == .f. )
			nValor := nValor + acols[xSm][nPosVal]
			nTot   := nTot   + acols[xSm][nPosQtd]
		EndIf
	Next
	
Elseif ( xChv == "#KFAT005" )
	
	nValor := 0
	nTot   := 0
	For xSm:=1 to len(acols)
		If ( acols[xSm][Len(aHeader)+1] == .f. )
			nValor := nValor + acols[xSm][nPosVal]
			nTot   := nTot   + acols[xSm][nPosQtd]
		EndIf
	Next

	_nQtd  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_QTDTOT"})
	_nLib  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_QTDLIB"})
	_nInd  := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_QTDIND"})
	
	If	( acols[n][_nLib] + acols[n][_nInd] ) > acols[n][_nQtd]
		HElp(" ", 1,"QTDELIB",,"Qtde Liberada + Qtde Indenizada, superior a Quantidade Total",3,1)
		Lvolta:=.f.
	Endif
Endif

If ( acols[n][nPosVal] < 0 )
	Lvolta := .f.
Endif

RETURN(Lvolta)
