#INCLUDE "PROTHEUS.CH"

User Function MT100LOK()
   // leef - machado/lauren - 29/12/20 - ch 50942
   Local lExecuta := .t.
   local nPosNfOri:= aScan(aHeader, {|x| AllTrim(x[2])=="D1_NFORI"})
   local nPosTes  := aScan(aHeader, {|x| AllTrim(x[2])=="D1_TES"})
   if acols[n][npostes]$'180/183'
      if empty(acols[n][nposnfori])
         alert('Preencha a nota de origem !')
         lExecuta:=.f.
      endif
   Endif
Return (lExecuta)
