#include "rwmake.ch"      

User Function IPSBRA24()  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NFAT,")

//ExecBlock para gravar fator de vencto no pagfo
//Data 06/06/07
//Tecnico ULISSES-MICROSIGA


nFat:=Space(5)
If !Empty(Se2->e2_CodBar)
   IF LEN(ALLTRIM(SE2->E2_CODBAR)) == 44
      //******
      // Ok - Cod.Barras
      //******
      nFat:="0"+ Substr(Se2->e2_CodBar,6,4)
   ELSE
      //******
      // OPS - Linha Digitavel
      //******
      nFat:="0"+ Substr(Se2->e2_CodBar,34,4)
   ENDIF
Else
   nFat:=Replicate("0",5)
Endif

Return(nFat)    
	
