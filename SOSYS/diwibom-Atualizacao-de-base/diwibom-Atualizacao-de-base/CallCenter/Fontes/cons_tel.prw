#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

User Function cons_tel()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CONS_TEL ³ Autor ³  Eleandro Casagrande  ³ Data ³ Dez/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consulta de telefones para telefonista                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

_cVar := space(40)

@ 200,001 TO 360,330 DIALOG oDlg1 TITLE "Pesquisa telefone"

@ 010,005 TO 055,160
@ 020,010 Say "Pesquisa "

@ 030,010 Say "Conteudo "
@ 030,055 Get _cVar Picture "@!"  SIZE 95,10 

@ 060,095 BMPBUTTON TYPE 01 ACTION executa (_cVar)       
@ 060,125 BMPBUTTON TYPE 02 ACTION Close(oDlg1)

ACTIVATE DIALOG oDlg1 CENTERED

return .t.






//---------------------
// executa a funcao
//---------------------
static Function Executa

lCont  := .t.
cSt    := AllTrim(_cVar)      

aCampos := {}
Aadd(aCampos,{"CODIGO"   ,"C",06,0})
Aadd(aCampos,{"NOME"     ,"C",40,0})
Aadd(aCampos,{"TEL"      ,"C", 15,0})
Aadd(aCampos,{"TEL1"     ,"C", 15,0})
Aadd(aCampos,{"TEL2"     ,"C", 15,0})
Aadd(aCampos,{"CELULAR"  ,"C", 15,0})

aFields := {}
Aadd(aFields,{"CODIGO"  ,"CODIGO"})
Aadd(aFields,{"NOME"    ,"NOME"  })
Aadd(aFields,{"TEL"     ,"TEL" })
Aadd(aFields,{"TEL1"    ,"TEL1" })
Aadd(aFields,{"TEL2"    ,"TEL2" })
Aadd(aFields,{"CELULAR" ,"CELULAR" })

_cNomeArq := CriaTrab(aCampos,.T.)

dbUseArea(.T.,,_cNomeArq,"TRB",.F.,.F.)

dbselectarea("SA1")
dbgotop()
	
cQuery := "SELECT A1.A1_COD, A1.A1_NOME, A1.A1_NREDUZ, A1.A1_TEL, A1.A1_TEL1, A1.A1_TEL2, A1.A1_CELULAR"
cQuery := cQuery + " FROM " + RetSqlName ("SA1") + " A1 (nolock)"
cQuery := cQuery + " WHERE A1.D_E_L_E_T_ <> '*' " 
cQuery := cQuery + " AND A1.A1_FILIAL = '"+xFilial("SA1")+"' "
cQuery := cQuery + " AND A1.A1_TEL LIKE '%"+cSt+"%'"
cQuery := cQuery + " OR  A1.A1_TEL1 LIKE '%"+cSt+"%'"
cQuery := cQuery + " OR  A1.A1_TEL2 LIKE '%"+cSt+"%'"
cQuery := cQuery + " OR  A1.A1_CELULAR LIKE '%"+cSt+"%'"
cQuery := cQuery + " ORDER BY A1.A1_NOME"
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "TMP"
TcSetField("TMP","A1_DTCANC","D")

dbSelectArea("TMP")
dbGoTop()

While !eof()
	dbSelectArea("TRB")
	Reclock("TRB",.T.)
	TRB->CODIGO   := TMP->A1_COD
	TRB->NOME     := TMP->A1_NOME
	TRB->TEL      := TMP->A1_TEL
	TRB->TEL1     := TMP->A1_TEL1
	TRB->TEL2     := TMP->A1_TEL2
	TRB->CELULAR  := TMP->A1_CELULAR
	MsUnlock()
	dbSelectArea("TMP")
	dbskip()
End

dbSelectArea("TRB")
dbgoTop()

@ 150,001 TO 540,640 DIALOG oDlg2 TITLE "Clientes com o conteudo "+cSt+" 
@ 006,001 TO 183,400 BROWSE "TRB" FIELDS aFields                 
@ 183,210 BMPBUTTON TYPE 1 ACTION Close(oDlg2)
ACTIVATE DIALOG oDlg2 CENTERED

dbSelectArea("TMP")
dbCloseArea()

dbSelectArea("TRB")
dbCloseArea()
Ferase(_cNomeArq+".DBF")

dbSelectArea("SA1")

SysRefresh()

Return(.t.)