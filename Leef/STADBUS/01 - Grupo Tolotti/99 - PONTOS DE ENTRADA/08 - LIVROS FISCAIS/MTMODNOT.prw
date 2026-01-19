#include 'totvs.ch'

User Function MTMODNOT()
	Local _cCod	:= ""
	Local _cEspecie := Alltrim(PARAMIXB)	

	If _cEspecie == "RMD"		
		_cCod := "13"
	EndIf

	//alert(_cEspecie + ' ' + _cCod)
	
Return _cCod