#include "rwmake.ch"        
User Function IPSBRA01()        
//SetPrvt("nAno,")
//ExecBlock para gravar NUMERO DO TITULO NO PAGFOR (POS 252 a 261)
//Data 06/06/07 
//Tecnico ULISSES-MICROSIGA

nPOS252:=REPL("0",10)

If !Empty(Se2->e2_CodBar)
   nPOS252 := Right("0000000000"+ alltrim(Se2->e2_num),10)
Else
   For x := 1 to len(alltrim(SE2->E2_NUM))
       xvar := Substr(SE2->E2_NUM,x,1)
       if xvar $ "0123456789"
          //
          // Leva para o CNAB somente os caracteres que forem numericos
          // dentro de E2_NUM
          //
          nPOS252 := nPOS252 + xvar
       endif
   Next x
   nPOS252 := Right(alltrim(nPOS252),10)
Endif

Return(nPOS252)
		

