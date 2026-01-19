#include 'protheus.ch'
#include 'parmtype.ch'

user function DWPFAT03()
	Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
	Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
	
	Private cString := "ZZZ"
	
	dbSelectArea("ZZZ")
	dbSetOrder(1)
	
	AxCadastro(cString,"Log Canhoto de Notas",cVldAlt,cVldExc)
	
return