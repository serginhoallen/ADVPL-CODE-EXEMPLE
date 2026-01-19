#include "rwmake.ch"

User Function VED025

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("_DOC,")

/////  PROGRAMA GRAVAR AS POSICOES DE 374 A 398


DOC  := "                        "

IF SUBSTR(SEA->EA_MODELO,1,2) == "01"
   IF SA2->A2_BANCO == "237"
      DOC  := "                         "
   Else
      DOC  := "C00000001                "
   Endif
Else
   Doc  :=  SUBSTR(SE2->E2_CODBAR,20,25)
EndIf


Return(DOC)