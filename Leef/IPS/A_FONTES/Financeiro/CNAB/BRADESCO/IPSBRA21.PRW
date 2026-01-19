#include "rwmake.ch"    

User Function IPSBRA21()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("NCTA,")

//ExecBlock para verificar se o titulo tem codigo de barras e e bradesco
//06/06/07
//Tecnico ULISSES-MICROSIGA
//SetPrvt("NCta")

nCta := Repli("0",14)

if Empty(Se2->e2_CodBar) 
   nCta:= Right("00000000000000"+ Alltrim(Sa2->a2_numcon)+ Alltrim(Sa2->a2_dvcon),13)  //nCta:= Right("00000000000000"+ Alltrim(Se2->e2_CtaFor),13) 
Else
   IF LEN(ALLTRIM(SE2->E2_CODBAR)) == 44
      //******
      // Ok - Cod.Barras
      //******
      IF SUBSTR(SE2->E2_CODBAR,1,3) == "237"
         nCta := REPL("0",6)+SUBSTR(SE2->E2_CODBAR,37,7)
      ELSE
         nCta:=Repli("0",13)
      ENDIF
   ELSE
      //******
      // OPS - Linha Digitavel
      //******
      IF SUBSTR(SE2->E2_CODBAR,1,3) == "237"
         nCta := REPL("0",6)+SUBSTR(SE2->E2_CODBAR,24,7)
      ELSE
         nCta:=Repli("0",13)
      ENDIF
   ENDIF
Endif


Return(nCta)     
   

    
