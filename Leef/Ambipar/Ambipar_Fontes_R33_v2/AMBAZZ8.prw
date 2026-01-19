#INCLUDE "rwmake.ch"

/*
* Funcao			: AMBAZZ8 
* Autor				: DANIEL TORNISIELO - B2FINANCE
* Data				: 31/10/2016
* Descrição			: Amarração entre Porduto vs Grupo - Classificação de Produto
* Observacoes		: 
*/  
User Function AMBAZZ8()
	Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
	Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
	
	ZZ8->(dbSetOrder(1))
	
	AxCadastro("ZZ8","Cadastro de Grupo",cVldExc,cVldAlt)
Return()
