#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} MA103OPC
Ponto de entrda pra inserir itens no outras ações do doc de entrada
@type function
@version 1.0
@author User
@since 11/25/2024
/*/
User Function MA103OPC()

	Local aRet := {}
	AAdd(aRet,{"Copiar Doc. Entrada",'U_CPYDOCENT()',0,3})
Return aRet
