#include "rwmake.ch"       

User Function IPSBRA19()   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NAGE,")

//ExecBlock para verificar se o titulo tem codigo de barras e e bradesco
//06/06/07
//Tecnico ULISSES-MICROSIGA
//SetPrvt("nAge")

nAge:=Space(5)

if Empty(Se2->e2_CodBar) 
   *--------------------------------
   *
   * Caso o Cod.Barras estiver vazio, o titulo e para deposito na C/C do
   * fornecedor
   *
   *--------------------------------
   nAge:=Right("00000"+AllTrim(Sa2->a2_Agencia)+AllTrim(Sa2->a2_dvAgen),5)  //nAge:=Right("00000"+AllTrim(Se2->e2_AgeFor),5)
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
         nAge := "0"+SUBSTR(SE2->E2_CODBAR,20,4)
      ELSE
         *-----------------------------
         *
         * Caso o titulo seja de outro banco
         *
         *-----------------------------
         nAge:=Repli("0",5)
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
         nAge := "0"+SUBSTR(SE2->E2_CODBAR,5,4)
      ELSE
         *-----------------------------
         *
         * Caso o titulo seja de outro banco
         *
         *-----------------------------
         nAge:=Repli("0",5)
      ENDIF
      
   ENDIF
Endif


Return(nAge)    
   

    
