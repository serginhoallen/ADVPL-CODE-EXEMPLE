#INCLUDE "rwmake.ch"
#include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVERIFNNUM บ Autor ณ                    บ Data ณ  25/06/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica nosso numero faixa atual ้ valida                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function VERIFNNUM(cBcoAgCtb,cSubCta,_CodEmp)
	**************************************************

	If subs(cBcoAgCtb,1,3) == "237" //-- VERIFICA BRADESCO
		cQuery := " SELECT MAX(SUBSTRING(E1_NUMBCO,1,11)) as NUMBCO "
		cQuery += " FROM 	"+RetSQLName("SE1") "
		cQuery += " WHERE 	D_E_L_E_T_ = ' ' "
		cQuery += " AND E1_PORTADO+E1_AGEDEP+E1_CONTA = '"+cBcoAgCtb+"' "
		cQuery += " AND SUBSTRING(E1_NUMBCO,1,1) = '0' "
		cQuery := ChangeQuery(cQuery)
	ElseIf subs(cBcoAgCtb,1,3) == "001"	//-- VERIFICA BB
		_codEmp1:= _CodEmp
		cQuery := " SELECT ISNULL(MAX(E1_NUMBCO),'00000000000000001') as NUMBCO "
		cQuery += " FROM 	"+RetSQLName("SE1") "
		cQuery += " WHERE 	D_E_L_E_T_ = ' ' "
		cQuery += " AND E1_PORTADO+E1_AGEDEP+E1_CONTA = '"+cBcoAgCtb+"' "
		cQuery += " AND SUBSTRING(E1_NUMBCO,1,7) = '"+_CodEmp1+"' "
		cQuery := ChangeQuery(cQuery)
	ElseIf subs(cBcoAgCtb,1,3) == "341"	//-- VERIFICA ITAU
		_codEmp1:= _CodEmp
		cQuery := " SELECT MAX(SUBSTRING(E1_NUMBCO,1,08)) as NUMBCO "
		cQuery += " FROM 	"+RetSQLName("SE1") "
		cQuery += " WHERE 	D_E_L_E_T_ = ' ' "
		cQuery += " AND E1_PORTADO+E1_AGEDEP+E1_CONTA = '"+cBcoAgCtb+"' "
		cQuery := ChangeQuery(cQuery)
	EndIf

	If Select("TMP1") <> 0
		dbSelectArea("TMP1")
		dbCloseArea("TMP1")
	EndIf

	TCQUERY cQuery NEW ALIAS "TMP1"
	_numbco := tmp1->numbco

Return(_numbco)
