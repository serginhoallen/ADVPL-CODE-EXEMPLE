#include "rwmake.ch"

* ----------------------------------------------------------- *
* Programa..: Ev_Cons.prw                                     *
* Autora....: Maira                                           *
* Data......: Julho, 2004                                     *
* Nota......: Filtra o tipo de Modelo do Cadastro de Bens     *
* Uso.......: Divibom                                         *
* ----------------------------------------------------------- *

User Function EV_CONS()

cPerg := Padr("EV_CON",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.T.)

_cFiltro := ST9->T9_MODELO

_cQryUp := "UPDATE " + RetSqlName( "ST9" ) + " SET T9_MODELO = '" + MV_PAR01 + "' " 
_cQryUp := _cQryUp + "WHERE T9_MODELO = '" + _CFILTRO + "'"

TCSQLEXEC(_CQRYUP)

MsgBox("Finalizou OK","Mensagem","Info")

return

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Cria Perguntas no SX1                                        �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸

Static Function ValidPerg()
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
aRegs:={}
// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Modelo ?","","","mv_ch1","C",10,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
    If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
        dbCommit()
	Endif
Next

dbSelectArea(_sAlias)

Return