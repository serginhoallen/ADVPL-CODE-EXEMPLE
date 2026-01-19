#include "rwmake.ch"    

User Function IPSBRA18() 
//Declaracao de variaveis
SetPrvt("NINFO,")

//ExecBlock para gravar informacoes complementares no pagfor , posicao 374 a 413
//Data 06/06/07
//Tecnico : ULISSES-MICROSIGA
//SetPrvt("nInfo")
 
nInfo:=Space( 40)

If Empty(Se2->e2_CodBar) .And. Sa2->a2_banco $ "237" //If Empty(Se2->e2_CodBar) .And. Se2->e2_BcoFor $ "237"
   nInfo:=Space(40)
Elseif Empty(Se2->e2_CodBar) .And. !Sa2->a2_Banco $ "237" //Elseif Empty(Se2->e2_CodBar) .And. !Se2->e2_BcoFor $ "237"
   If Substr(Se2->e2_Fornece,1,3)  $ "DOC"  // Caso for contas da Propria DM  - 24/09/02
      nInfo:="D" + Replicate("0",6) + "01"+ space(31)
   Else
      nInfo:="C" + Replicate("0",6) + "07"+ space(31)
   Endif
Elseif !Empty(Se2->e2_CodBar) 
   IF LEN(ALLTRIM(SE2->E2_CODBAR)) == 44
      //******
      // Ok - Cod.Barras
      //******
      nInfo:=Substr(Se2->e2_CodBar,20,25) + Substr(Se2->e2_CodBar,05,1) + Substr(Se2->e2_CodBar,04,1) + Space(13)
   ELSE
      //******
      // OPS - Linha Digitavel
      //******
      IF Se2->e2_BcoFor $ "237"
	 nInfo:= Substr(Se2->e2_CodBar,5,5) + Substr(Se2->e2_CodBar,11,10) + Substr(Se2->e2_CodBar,22,10) + Substr(Se2->e2_CodBar,33,1) + SUBSTR(Se2->e2_CodBar,4,1) + SPACE(13)
      ELSE
	 nInfo:= Substr(Se2->e2_CodBar,6,4) + Substr(Se2->e2_CodBar,11,10) + Substr(Se2->e2_CodBar,22,10) + "0" + Substr(Se2->e2_CodBar,33,1) + SUBSTR(Se2->e2_CodBar,5,1) + SPACE(13)
      ENDIF
   ENDIF
Else
   nInfo:=Space(40)
Endif

Return(nInfo)    
		
		
		
		
		
