#INCLUDE "rwmake.ch"

/*
* Funcao			: AMBAZZ6 
* Autor				: DANIEL TORNISIELO - B2FINANCE
* Data				: 25/10/2016
* Descrição			: Tipo de Documentos - Controle de Documentos
* Observacoes		: 
*/  
User Function AMBAZZ6()
	Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
	Local cVldExc := ".F." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
	
	ZZ6->(dbSetOrder(1))
	
	AxCadastro("ZZ6","Tipo de Documentos",cVldExc,cVldAlt)
Return()