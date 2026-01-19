#include "rwmake.ch"


/*/{Protheus.doc} ML_SZD
Ax cadastro da table SZD
@author Stadtbus
@since 28/03/2017
@version 1.0
/*/user function ML_SZD()                    

Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.

Private cString := "SZD"

dbSelectArea("SZD")
dbSetOrder(1)

AxCadastro(cString,"Cadastro de Saldo Anterior Banco de Horas",cVldAlt,cVldExc)

Return