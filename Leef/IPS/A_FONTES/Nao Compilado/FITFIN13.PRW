//#include "rwmake.ch"        
//User Function Fitfin13()        
//SetPrvt("nNosNum,")
//ExecBlock para gravar sufixo no pagfor
//Data 29/09/00
//Tecnico Paola-SigaPoa


nNosNum:=Space(9)

//If !Empty(Se2->e2_CodBar) .And. Substr(Se2->e2_CodBar,1,3) == "237" 
//    nNosNum:= Substr(Se2->e2_CodBar,28,9)
//Else
		
nNosNum:=Replicate("0",9)

//Endif

return(nNosNum)
		

