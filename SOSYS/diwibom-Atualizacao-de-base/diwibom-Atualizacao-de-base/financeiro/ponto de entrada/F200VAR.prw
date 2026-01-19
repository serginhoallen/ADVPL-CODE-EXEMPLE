#include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
#include "TOTVS.CH"

user function F200VAR()
	aValores	:= aClone(PARAMIXB[1])
	cCodMovRet	:= aValores[14]
	//20181116
	//Banco Itaú retorna o valor pago subtraindo a despesa.
	If Alltrim(cCodMovRet) == "06" .AND. CBANCO == "341"
		//Tratamento para ajustar o valor no retorno do CNAB quando a ocorrência for 06 (baixa) e o banco Itaú
		aValores[8] := aValores[8] + aValores[5]
		nValRec		:= aValores[8]
	EndIf	
	
Return aValores