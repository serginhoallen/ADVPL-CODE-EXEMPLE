#include "rwmake.ch" 

User Function IPSFIN11()

SetPrvt("SSVALOR,")

/*...

    IPSFIN11  - Calculo do valor total do titulo dos titulos no layout dos bcos a receber

     ...*/

If !MV_PAR05 $ "001\356\399"

   ssValor := STRZERO(((Se1->E1_saldo - Se1->e1_Decresc+ Se1->e1_Acresc) *100),13)

Else
   ssValor :=  STRZERO(((Se1->E1_saldo - Se1->e1_Decresc+ Se1->e1_Acresc) *100),15)
Endif

Return(ssVAlor)      






