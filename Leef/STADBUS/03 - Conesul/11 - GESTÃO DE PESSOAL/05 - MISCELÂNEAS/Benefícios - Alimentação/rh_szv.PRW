#include "rwmake.ch"

user function RH_SZV_A()                    

Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.

Private cString := "SZV"

//If cEmpAnt <> "02"
//   msgalert("Opcao liberada somente para a Empresa Conesul, consulte o responsavel")
//   Return
//Endif   

dbSelectArea("SZU")
dbSetOrder(1)

AxCadastro(cString,"Tabela Demonstrativo Valores Ticket",cVldAlt,cVldExc)

If Select("SZU")	> 0
	dbSelectArea("SZU")
	dbCloseArea()
EndIf
If Select("SZV")	> 0
	dbSelectArea("SZV")
	dbCloseArea()
EndIf

Return