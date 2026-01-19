#include "rwmake.ch"


/*/{Protheus.doc} ML_SZC
Ax cadastro da table SZc
@author Stadtbus
@since 28/03/2017
@version 1.0
/*/user function ML_SZC()                    

Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.

Private cString := "SZC"

dbSelectArea("SZC")
dbSetOrder(1)

AxCadastro(cString,"Cadastro de Resultado Mensal Bco de Horas",cVldAlt,cVldExc)

Return