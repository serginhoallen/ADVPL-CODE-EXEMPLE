#include "rwmake.ch"   

User Function IPSBRA37() 

SetPrvt("cValSE1")
//ExecBlocK  Gravar o saldo do titulo no ctas a receber CNAB  -Descontando os impostos 
// como nao tem descontos (outros tipos por Ex. AB-) , entao irei fazer desta forma.
//Data 07/06/07
//ULISSES-MICROSIGA

cValSe1:=SE1->E1_SALDO - SE1->E1_PIS - SE1->E1_COFINS - SE1->E1_CSLL
cValSe1:=StrZero(Int(cValSE1*100),13)                          

Return(cValSe1)   
