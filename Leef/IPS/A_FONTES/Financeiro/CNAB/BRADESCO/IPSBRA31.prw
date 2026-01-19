#include "rwmake.ch"        

User Function IPSBRA31()    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NVLACR,")

//ExecBlocK  para garvar valor do desconto no pagfor
//Data 06/06/07
//Tecnico : ULISSES-MICROSIGA

nVlacr:= Repl("0",10)

If !Empty(Se2->e2_CodBar)
   IF LEN(ALLTRIM(SE2->E2_CODBAR)) == 44
      //******
      // Ok - Cod.Barras
      //******
      nVlacr := StrZero(Round(Se2->e2_Acresc * 100 ,2),10)
   ELSE
      //******
      // OPS - Linha Digitavel
      //******
      nVlacr := StrZero(Round(Se2->e2_Acresc * 100 ,2),10)
   ENDIF
Else      
   nVlacr := StrZero(Round(Se2->e2_Acresc * 100 ,2),10)
Endif


Return(nVlacr)  
