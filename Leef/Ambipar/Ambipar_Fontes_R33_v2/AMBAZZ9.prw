#INCLUDE "rwmake.ch"

User Function AMBAZZ9()
	Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
	Local cVldExc := ".F." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
	
	ZZ9->(dbSetOrder(1))
	
	AxCadastro("ZZ9","Cadastro Tipos de Documentos p/ Homologacao",cVldExc,cVldAlt)
Return()