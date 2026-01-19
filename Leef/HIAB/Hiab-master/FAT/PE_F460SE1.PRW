#Include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณF460SE1   บAutor  ณMarcelo Tarasconi   บ Data ณ  14/08/2014 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณPE para tratar % comissao liquidacao                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP 11                                                      บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function F460SE1()

Local aRet := {}

For i:=1 to 5

	aAdd(aRet, { "E1_VEND"+Alltrim(Str(i)), &("E1_VEND"+Alltrim(Str(i))) })
	aAdd(aRet, { "E1_COMIS"+Alltrim(Str(i)), &("E1_COMIS"+Alltrim(Str(i))) })
	//aAdd(aRet, { "E1_BASCOM"+Alltrim(Str(i)), &("E1_BASCOM"+Alltrim(Str(i))) })
	aAdd(aRet, { "E1_VALCOM"+Alltrim(Str(i)), &("E1_VALCOM"+Alltrim(Str(i))) })

Next

Return(aRet)