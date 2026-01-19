#INCLUDE "PROTHEUS.CH" 
#Include "Rwmake.ch" 


USER FUNCTION CCOMA02()

DbSelectArea("ZA1") 
dbSetOrder(1) 

AxCadastro("ZA1","CADASTRO DE CLASSE COMFICA",".T.",".T.") 
     
RETURN 
