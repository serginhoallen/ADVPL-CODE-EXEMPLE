#include "rwmake.ch"

user function RH_SZU_A()                    

Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.

Private cString := "SZU"

If cFILAnt <> "020100"
   msgalert("Opcao liberada somente para a Conesul, consulte o responsavel")
   Return
Endif   

dbSelectArea("SZU")
dbSetOrder(1)

AxCadastro(cString,"Cadastro de Pagamento Refeisul",cVldAlt,cVldExc)

If Select("SZU")	> 0
	dbSelectArea("SZU")
	dbCloseArea()
EndIf
If Select("SZV")	> 0
	dbSelectArea("SZV")
	dbCloseArea()
EndIf

Return