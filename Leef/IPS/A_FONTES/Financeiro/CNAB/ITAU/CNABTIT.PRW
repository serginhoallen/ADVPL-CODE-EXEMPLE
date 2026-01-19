#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 01/08/00

User Function CNABTIT()        // incluido pelo assistente de conversao do AP5 IDE em 01/08/00

/*...

     CNABTIT  - Numero do titulona empresa

     ...*/


Local cNum_Tit := ""

cNum_Tit := Se1->E1_Prefixo + Se1->E1_Num + Se1->E1_Parcela + Se1->E1_Tipo + Se1->E1_Cliente + Se1->E1_Loja               

Return(cNum_Tit)






