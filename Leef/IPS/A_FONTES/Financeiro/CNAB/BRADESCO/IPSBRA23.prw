#include "rwmake.ch"      

User Function IPSBRA23()  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NDG2,")

//ExecBlock para verificar se o titulo tem codigo de barras e e bradesco
//Tecnico ULISSES-MICROSIGA

ndg2:=Space(2)

if Empty(Se2->e2_CodBar) 
   *--------------------------------
   *
   * Caso o Cod.Barras estiver vazio, o titulo e para deposito na C/C do
   * fornecedor
   *
   *--------------------------------
   ndg2:=Sa2->a2_dvcon  //ndg2:=SE2->E2_DIGCTA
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
      IF SUBSTR(SE2->E2_CODBAR,1,3) == "237"
         *-----------------------------
         *
         * Caso o titulo seja do Bradesco
         *
         *-----------------------------
         ndg2 := MODULO11(SUBSTR(SE2->E2_CODBAR,37,7),2,7)
      ELSE
         *-----------------------------
         *
         * Caso o titulo seja de outro banco
         *
         *-----------------------------
         ndg2 := SPACE(2)
      ENDIF
   ELSE
      //******
      // OPS - Linha Digitavel
      //******
      IF SUBSTR(SE2->E2_CODBAR,1,3) == "237"
         *-----------------------------
         *
         * Caso o titulo seja do Bradesco
         *
         *-----------------------------
         ndg2 := MODULO11(SUBSTR(SE2->E2_CODBAR,24,7),2,7)
      ELSE
         *-----------------------------
         *
         * Caso o titulo seja de outro banco
         *
         *-----------------------------
         ndg2 := SPACE(2)
      ENDIF
   ENDIF
Endif


Return(nDg2)   
   

    
