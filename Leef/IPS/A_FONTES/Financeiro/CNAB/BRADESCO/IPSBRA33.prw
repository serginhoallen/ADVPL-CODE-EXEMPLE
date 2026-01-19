#include "rwmake.ch"   

User Function IPSBRA33() 

SetPrvt("cModelo")
//ExecBlocK  para identificar o modelo do bordero para o contas a pagar
//Data 06/06/07
//TECNICO:ULISSES-MICROSIGA

cModelo:= .T.
cAlias := Alias()               
cOrder := IndexOrd()          
cReg   := RecNo()              

DbSelectArea("SEA")
DbSetorder(1)
DbSeek(xfilial("SEA") + MV_PAR01)





IF Sea->ea_modelo $ "01/02/03"
   cModelo:=.T.
Else
   cModelo:=.F.
Endif




DbSelectArea(cAlias)
DbSetorder(cOrder)
dbgoto(creg)

Return(cModelo)   
