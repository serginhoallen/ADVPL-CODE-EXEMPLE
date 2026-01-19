#Include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณPE_A710SQLบAutor  ณMicrosiga           บ Data ณ  06/17/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function A710SQL

Local cAlias  := PARAMIXB[1]
Local cFiltro := UPPER(PARAMIXB[2])
Local cRet    := UPPER(PARAMIXB[2])

If cAlias == 'SC6'
	cRet := SubStr(cFiltro,1,At('WHERE',cFiltro)-1)
	cRet += " WHERE C6_OP <> '  ' AND " + SubStr(cFiltro,At('WHERE',cFiltro)+5) //Somente vai pegar aqueles pedido s de venda que tiveram libera็ใo comercial
Endif

//ConOut(PARAMIXB[2])
//ConOut(cRet)
//MEMOWRITE("A710SQL_" + cret + ".TXT", PARAMIXB[2])

Return(cRet)