#include 'protheus.ch'
#include 'parmtype.ch'

//FUNÇÃO CRIADA PARA VALIDAÇÃO DO CAMPO A1_END
//TRATAMENTO PARA QUE NÃO HAJA DUAS VÍRGULAS NO ENDEREÇO, PARA NÃO DAR PROBLEMA NO MOBILEIT

user function DWPFAT04(_cCodCli)
	Local _lRet := .F.

	If At(";",M->A1_END)==0 
		_lRet := .T.
	Else
		Alert("Remova caracter especial")
		Return .F.
	EndIf
	
	If Len(StrTokArr(_cCodCli, ',')) < 3 
		_lRet := .T.
	Else
		Alert("Somente uma vírgula")
		Return .F.
	EndIf
	
return _lRet