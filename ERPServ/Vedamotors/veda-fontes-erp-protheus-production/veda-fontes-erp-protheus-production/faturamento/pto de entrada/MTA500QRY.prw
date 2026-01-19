#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMTA500FTR บAutor  ณFabricio Cargnin    บ Data ณ  29/05/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function MTA500QRY()
*************************
Local cFilSQL:=""
Local cPerg:="ZVEDQ500"
Local cGrupoFil	:=SuperGetMV("VD_GRPRESQ",.F.,"'09-PED','03-KRM','03-RGE','04-DNA','04-FAO','04-FOA','06-CXD','10-CIL','10-CNA','10-DIS','10-DIO1','10-GET','10-PIN','10-PIS','10-VAL','10-VIR'")


Pergunte(cPerg,.T.)
	If mv_par01==1
		If mv_par02==1
			cFilSQL+=" (SELECT A1_CTAREC FROM "+RetSqlTab("SA1")
			cFilSQL+="     WHERE A1_FILIAL='"+xFilial("SA1")+"' AND "
			cFilSQL+="      	A1_COD=C6_CLI AND "
			cFilSQL+="      	A1_LOJA=C6_LOJA AND "
			cFilSQL+=RetSqlDel("SA1")+" ) ='"+mv_par03+"'"
		Endif
		If mv_par04==1
			If !Empty(cFilSQL)
				cFilSQL+=" AND "
			Endif
			cFilSQL+=" (SELECT B1_GRVENDA FROM "+RetSqlTab("SB1")         
			cFilSQL+="     WHERE B1_FILIAL='"+xFilial("SB1")+"' AND "
			cFilSQL+="      	B1_COD=C6_PRODUTO AND "
			cFilSQL+=RetSqlDel("SB1")+") NOT IN ("+cGrupoFil+")"
		Endif
	
		If mv_par05==1
			If !Empty(cFilSQL)
				cFilSQL+=" AND "
			Endif
			cFilSQL+=" (SELECT A1_RESIDUO FROM "+RetSqlTab("SA1")
			cFilSQL+="     WHERE A1_FILIAL='"+xFilial("SA1")+"' AND "
			cFilSQL+="      	A1_COD=C6_CLI AND "
			cFilSQL+="      	A1_LOJA=C6_LOJA AND "
			cFilSQL+=RetSqlDel("SA1")+" ) <>'2' "
		Endif
	
	Else
		cFilSQL:=" 1=1 "
	Endif

Pergunte("MTA500",.F.) /// Restaura pergunta original do programa

Return cFilSQL

