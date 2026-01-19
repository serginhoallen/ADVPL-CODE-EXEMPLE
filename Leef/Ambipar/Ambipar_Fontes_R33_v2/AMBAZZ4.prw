#INCLUDE "rwmake.ch"

/*
* Funcao			: AMBAZZ4 
* Autor				: DANIEL TORNISIELO - B2FINANCE
* Data				: 25/10/2016
* Descrição			: Cadastro de Grupo - Controle de Documentos
* Observacoes		: 
*/  
User Function AMBAZZ4()
	Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
	Local cVldExc := ".F." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
	
	ZZ4->(dbSetOrder(1))
	
	AxCadastro("ZZ4","Cadastro de Grupo",cVldExc,cVldAlt)
Return()
