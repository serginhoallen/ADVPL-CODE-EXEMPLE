#include "rwmake.ch"        
User Function IPSBRA13()        
SetPrvt("nNosNum,")
//ExecBlock para gravar sufixo no pagfor
//Data 06/06/07
//Tecnico ULISSES-MICROSIGA


nNosNum:=Space(9)

//If !Empty(Se2->e2_CodBar) .And. Substr(Se2->e2_CodBar,1,3) == "237" 
//    nNosNum:= Substr(Se2->e2_CodBar,28,9)
//Else
		
nNosNum:=Replicate("0",9)

//Endif

return(nNosNum)
		

