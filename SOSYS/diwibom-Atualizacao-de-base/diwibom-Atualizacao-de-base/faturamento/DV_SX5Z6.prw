#INCLUDE "TOPCONN.CH"
#include "rwmake.ch"       


user function DV_SX5Z6()

Local cVldAlt := ".T." // Validação para permitir a alteração. Pode-se utilizar ExecBlock.
Local cVldExc := ".T." // Validação para permitir a exclusão. Pode-se utilizar ExecBlock.

cString := "SX5"
cTabela := "Z6"

dbSelectArea("SX5")
dbSetOrder(1) 
   
    SET FILTER TO X5_TABELA == cTabela
    DBFILTER() 
   
    AxCadastro(cString,"Sub Grupos Produtos - Z6",cVldExc,cVldAlt)

      
Return .t.