#include "rwmake.ch"  

User Function IPSBRA15()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NVLDOC,")

//ExecBlocK  para garvar valor do doc no pagfor
//Data 06/06/07
//Tecnico : ULISSES-MICROSIGA

nVldoc:= Repl("0",10)

If !Empty(Se2->e2_CodBar)
   IF LEN(ALLTRIM(SE2->E2_CODBAR)) == 44
      //******
      // Ok - Cod.Barras
      //******
      nVlDoc := Substr(Se2->e2_CodBar,10,10)

   ELSE
      //******
      // OPS - Linha Digitavel
      //******
      nVlDoc := Substr(Se2->e2_CodBar,38,10)
   ENDIF
Else      
   nVlDoc := StrZero(Round(Se2->e2_Saldo * 100 ,2),10)
Endif


Return(nVlDoc)  
