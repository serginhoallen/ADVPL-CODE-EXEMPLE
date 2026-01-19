#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MT242TOK บ Autor ณ Roberto Fiuza      บ Data ณ  26/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada para a Valida็ใo de Inclusใo de Movimento บฑฑ
ฑฑบ          ณ Desmontagem                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function MT242TOK()
/*
Local _lRet		:= .T.
Local _nTotPer	:= 0
Local _nPosQtd	:= aScan(aHeader,{|x| upper(alltrim(x[2]))=="D3_QUANT"})
Local _nPosQt2	:= aScan(aHeader,{|x| upper(alltrim(x[2]))=="D3_QTSEGUM"})
Local _nPosRat	:= aScan(aHeader,{|x| upper(alltrim(x[2]))=="D3_RATEIO"})


For _nI := 1 to Len(aCols)
	If !aCols[_nI,Len(aCols[_nI])] .And. !Empty(aCols[_nI,_nPosRat])
		_nTotPer	+= aCols[_nI,_nPosRat] 
	EndIf
Next

If _nTotPer < 99.50  .OR. _nTotPer > 100.50
	MsgStop("Soma do percentual " + Alltrim(str(_nTotPer,10,2)) + "% diferente de 100%") 
	_lRet	:= .F.
EndIf
*/
Return(_lRet)