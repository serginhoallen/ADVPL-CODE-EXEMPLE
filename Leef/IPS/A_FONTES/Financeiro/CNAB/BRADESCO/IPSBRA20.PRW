#include "rwmake.ch"        

User Function IPSBRA20()    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NBCO,BCO,")

//ExecBlock para verificar se o titulo tem codigo de barras e e bradesco
//06/06/07
//Tecnico ULISSES-MICROSIGA

//SetPrvt("nBco")

//Local nBco:=Space(3)

Bco := Space(3)
IF !Empty(Se2->e2_CodBar) 
   IF LEN(ALLTRIM(SE2->E2_CODBAR)) == 44
      //******
      // Ok - Cod.Barras
      //******
      nBco := Substr(Se2->e2_CodBar,1,3)
   ELSE
      //******
      // OPS - Linha Digitavel
      //******
      nBco := Substr(Se2->e2_CodBar,1,3)
   ENDIF
Else 
   nBco := Sa2->a2_Banco //nBco := Se2->e2_BcoFor
Endif


Return(nBco) 
	

	 
