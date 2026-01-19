#include "rwmake.ch"      

User Function IPSBRA22()  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NDIG,")

//ExecBlock para verificar se o titulo tem codigo de barras e e bradesco
//Tecnico ULISSES-MICROSIGA

ndig:=Space(1)

if Empty(Se2->e2_CodBar) 
   *--------------------------------
   *
   * Caso o Cod.Barras estiver vazio, o titulo e para deposito na C/C do
   * fornecedor
   *
   *--------------------------------
   ndig:=Sa2->a2_dvagen  //ndig:=Se2->e2_digage
Else
   *--------------------------------
   *
   * Caso o titulo possua codigo de Barras
   *
   *--------------------------------
   IF LEN(ALLTRIM(SE2->E2_CODBAR)) == 44
      //******
      // Ok - Cod.Barras
      //******
      IF substr(SE2->E2_CODBAR,1,3) == "237"
         *-----------------------------
         *
         * Caso o titulo seja do Bradesco
         *
         *-----------------------------
         ndig := MODULO11(SUBSTR(SE2->E2_CODBAR,20,4),2,7)
      ELSE
         *-----------------------------
         *
         * Caso o titulo seja de outro banco
         *
         *-----------------------------
         ndig := SPACE(1)
      ENDIF
   ELSE
      //******
      // OPS - Linha Digitavel
      //******
      IF substr(SE2->E2_CODBAR,1,3) == "237"
         *-----------------------------
         *
         * Caso o titulo seja do Bradesco
         *
         *-----------------------------
         ndig := MODULO11(SUBSTR(SE2->E2_CODBAR,5,4),2,7)
      ELSE
         *-----------------------------
         *
         * Caso o titulo seja de outro banco
         *
         *-----------------------------
         ndig := SPACE(1)
      ENDIF
   ENDIF
Endif


Return(nDig)
   

    
