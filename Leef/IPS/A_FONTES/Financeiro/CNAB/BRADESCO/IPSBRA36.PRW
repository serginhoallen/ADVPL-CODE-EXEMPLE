#include "rwmake.ch" 

User Function IPSBRA36() 


SetPrvt("NCTA,")

//ExecBlock para gravar numero do titulo e tipo diferente qdo. PA
// Assim efetua a baixa  de PA no retorno cnab a pagar.(BANRISUL)
//06/06/07
//Tecnico ULISSES-MICROSIGA
SetPrvt("Nnumero")


If Se2->e2_Tipo $ "PA " 
	Nnumero:= SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+"PP "+SE2->E2_FORNECE 
Else
	Nnumero:= SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE 
Endif	
	
Return(Nnumero)
   

    
