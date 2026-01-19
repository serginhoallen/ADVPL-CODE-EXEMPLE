//{HT} ================================================================================
//{HT} 000009 = User Function SeqCNAB2()
//{HT} ================================================================================
#include "rwmake.ch"
///*....
//Contador de linhas - No Cnab modelo 2
//FERNANDO
//...*/
User Function SeqCNAB2()
   //=====================================================//
   //NOMEAR: SEQCNAB2.PRW
   //NOMEFU: SEQCNAB2()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   NTOTCNAB2 := NTOTCNAB2 + 1
Return(NTOTCNAB2)
