#include "rwmake.ch"

* ---------------------------------------------------------------------------- *
* Programa..: Ev_CST9.prw                                                      *
* Autora....: Maira                                                            *
* Data......: Abril, 2005                                                      *
* Nota......: Apuracao dos custos para o Projeto DMIS da Kibon                 *
* Uso.......: Divibom                                                          *
* ---------------------------------------------------------------------------- *

User Function EV_CST9()

_CodFami := GetMv("EV_CODFAMI")

cPerg   :=Padr("EV_CBC",Len(SX1->X1_GRUPO))
Processa( { || ValidPerg() } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro     ³
//³ mv_par01              Mes/Ano           ³
//³ mv_par02              Tipo Custo        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.f.)

@ 100, 000 TO 350, 500 DIALOG oDlg1 TITLE "Apuracao Custos Manut p/ DMIS"
@ 015, 002 To 080, 248
@ 025, 023 Say "       Este programa tem como objetivo apurar os custos de manuten-"
@ 040, 023 Say "       cao das conservadoras para o Projeto DMIS da Kibon.         "
@ 100, 139 BMPBUTTON TYPE 5 ACTION Pergunte(cPerg)
@ 100, 168 BMPBUTTON TYPE 1 ACTION Continua()
@ 100, 196 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
ACTIVATE DIALOG oDlg1 Centered

return

************************
Static Function Continua
************************

_dDataIni := CTOD("01/"+mv_par01)
_dDataFim := LastDay(CTOD('01/'+mv_par01))

DbSelectArea("ST9")
DbSetOrder(4)
DbSeek(xFilial("ST9")+_CodFami)
Do While !Eof() .and. xFilial("ST9")+_CodFami == ST9->T9_FILIAL+ST9->T9_CODFAMI
	
	_nCVisita := _nCEntreg := _nCManut := _nCMerch := 0
	DbSelectArea("STJ")
	DbSetOrder(12)
	DbSeek(xFilial("STJ")+ST9->T9_CODBEM+"S"+DTOS(_dDataIni))
	Do While !Eof() .and. xFilial("STJ")+ST9->T9_CODBEM+"S" == STJ->TJ_FILIAL+STJ->TJ_CODBEM+STJ->TJ_TERMINO
		If STJ->TJ_DTMRFIM > _dDataFim
			DbSelectArea("STJ")
			DbSkip()
			Loop
		EndIf
		
		DbSelectArea("STL")
		DbSetOrder(1)
		DbSeek(xFilial("STL")+STJ->TJ_ORDEM)
		Do While !Eof() .and. xFilial("STL")+STJ->TJ_ORDEM == STL->TL_FILIAL+STL->TL_ORDEM
			If STL->TL_TIPOREG=="P"
				DbSelectArea("SB1")
				DbSetOrder(1)
				DbSeek(xFilial("SB1")+STL->TL_CODIGO)
				If Found()
					DO CASE
						CASE SB1->B1_TCUSTO=="1"
							_nCVisita += STL->TL_CUSTO
						CASE SB1->B1_TCUSTO=="2"
							_nCEntreg += STL->TL_CUSTO
						CASE SB1->B1_TCUSTO=="3"
							_nCMerch  += STL->TL_CUSTO
						OTHERWISE
							_nCManut  += STL->TL_CUSTO
					ENDCASE
				EndIf
			EndIf
			DbSelectArea("STL")
			DbSkip()
		EndDo
		DbSelectArea("STJ")
		DbSkip()
	EndDo
	
	dbselectarea("ST9")
	reclock("ST9",.F.)
	T9_CVISITA := _nCVisita
	T9_CENTREG := _nCEntreg
	T9_CMANUT  := _nCManut
	T9_CMERCH  := _nCMerch
	T9_DTCUSTO := mv_par01
	MsUnLock()
	
	DbSelectArea("ST9")
	DbSkip()
	
EndDo

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
***************************
static Function ValidPerg
***************************
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Mes/Ano    ?","","","mv_ch1","C",07,0,0,"G","","mv_par01",""      ,"","","","",""       ,"","","","",""          ,"","","","",""             ,"","","","",""     ,"","","","",""})
AADD(aRegs,{cPerg,"02","Tipo Custo ?","","","mv_ch2","N",01,0,0,"C","","mv_par02","Visita","","","","","Entrega","","","","","Manutencao","","","","","Merchandising","","","","","Todos","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
DbSelectArea(cAlias)

Return
