#include "rwmake.ch"

user function AFATG001(_nPreco,_nComis,_cVend)
Local _cAlias:= Alias()
Local _cCpoProd := "C6_PRODUTO"
Local _nPosProd := aScan(aHeader, {|x| AllTrim(upper(x[2])) == _cCpoProd})
Local _cProd := aCols[n, _nPosProd]
Local _nMoeda := M->C5_MOEDA
Local _nTaxa2 := SM2->M2_MOEDA2

dbSelectArea("SZ7")
dbSetOrder(2)
dbSeek(xFilial("SZ7")+&("M->C5_VEND"+_cVend)+_cProd)


If !Eof()
	If _nMoeda == 2 .And. SZ7->Z7_MOEDA == 1
		_nPreco := _nPreco * _nTaxa2
	ElseIf _nMoeda == 1 .And. SZ7->Z7_MOEDA == 2
		_nPreco := _nPreco / _nTaxa2
	EndIf
	If _nPreco <= SZ7->Z7_FAIXATE
		_nComis := SZ7->Z7_COMIS1	
	ElseIf _nPreco > SZ7->Z7_FAIXATE .And. _nPreco <= SZ7->Z7_FXATE2
		_nComis := SZ7->Z7_COMIS2
	ElseIf _nPreco > SZ7->Z7_FXATE2 .And. _nPreco <= SZ7->Z7_FXATE3
		_nComis := SZ7->Z7_COMIS3
	Else
		_nComis := _nComis
	EndIf
EndIf

dbSelectArea(_cAlias)

Return(_nComis)
