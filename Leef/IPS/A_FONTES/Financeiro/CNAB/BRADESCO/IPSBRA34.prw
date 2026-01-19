#include "rwmake.ch"   

User Function IPSBRA34() 

SetPrvt("cModelo")
//ExecBlocK  para identificar o modelo do bordero para o contas a pagar
//Data 06/06/07
//ULISSES-MICROSIGA

cModelo:= .T.
cAlias := Alias()               
cOrder := IndexOrd()          
cReg   := RecNo()              

DbSelectArea("SEA")
DbSetorder(1)
DbSeek(xfilial("SEA") + MV_PAR01)

IF Sea->ea_modelo $ "30/31"
   cModelo:=.T.
Else
   cModelo:=.F.
Endif

DbSelectArea(cAlias)
DbSetorder(cOrder)
dbgoto(creg)



Return(cModelo)   
