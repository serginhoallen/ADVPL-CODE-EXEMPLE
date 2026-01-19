#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

User Function KFAT018()        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT018  ³ Autor ³ Silvio Cazela         ³ Data ³ 24.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ ExecBlock Gatilho para Indenizacao - Atualiza Valor        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

xReturn := 0
xPreco  := 0
xChv1   := acols[n][1]
xChv2   := M->cCliente+M->cLoja
xPerc   := (Posicione("SZ4",1,xFilial("SZ4")+cMot,"Z4_PERC"))/100

nPosQtd := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "Z1_QTDTOT"})

dbselectarea("SA1")
If !dbseek(xFilial("SA1")+xChv2)
	MsgBox("Cliente Nao Localizado")
	Return(0)
Endif

dbselectarea("SB1")
dbsetorder(1)
If !dbseek(xFilial("SB1")+xChv1)
	MsgBox("Produto Nao Localizado")
	Return(0)
Endif

dbselectarea("SZ1")

xQe    := SB1->B1_QE
xTab   := SA1->A1_TABELA
xPreco :=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela versao 7.10          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbselectarea("DA1")
dbsetorder(1)
if dbseek(xFilial("DA1")+xTab+xChv1)
   xPreco := DA1->DA1_PRCVEN
else
   Help(" ",1, "PRCNAOCAD",,"Preco da Tabela "+trim(xTab)+" Nao Cadastrado",3,1)
endif                              

If ( xPreco > 0 )
   xReturn := ((xPreco*xPerc)/xQe)// * aCols[n][nPosQtd] //M->Z1_QtdTot
Else
	Help(" ", 1, "PRCNCAD",, "Preco da Tabela "+trim(xTab)+" Nao Cadastrado",3,1)
EndIf

If Upper(Alltrim(GetMv("MV_INDICM")))=="S"

   _ForaEst:= aliqicms("N","S","S")/100 
   xCons   := (SB1->B1_PRCCONS/xQe) //* aCols[n][nPosQtd]
   xIcmRet := (xCons*(GETMV("MV_ICMPAD")/100))-(xReturn*_ForaEst)
   xReturn := xReturn + xIcmRet

Endif

Return(xReturn)