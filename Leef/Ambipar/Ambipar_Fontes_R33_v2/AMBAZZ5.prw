#INCLUDE "rwmake.ch"

/*
* Funcao			: AMBAZZ5 
* Autor				: DANIEL TORNISIELO - B2FINANCE
* Data				: 25/10/2016
* Descrição			: Cadastro de Sub-Grupo - Controle de Documentos
* Observacoes		: 
*/  
User Function AMBAZZ5()
	Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
	Local cVldExc := ".F." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
	
	ZZ5->(dbSetOrder(1))
	
	AxCadastro("ZZ5","Cadastro de Sub-Grupo",cVldExc,cVldAlt)
Return()
