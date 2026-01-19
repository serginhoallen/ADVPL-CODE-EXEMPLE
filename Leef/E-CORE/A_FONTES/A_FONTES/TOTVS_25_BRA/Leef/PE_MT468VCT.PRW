// --Leef - Douglas - CH62770 - 19/01/2023---

User Function MT468VCT()    
   Local aVenc   := {}
   Local aParc   := {}
   Local nValTot := NBASEDUP
   Local cCond   := SF2->F2_COND
   Local dData   := Date()

   aParc := Condicao(nValTot,cCond,,dData)

   aadd( aVenc, {aParc[1,1],aParc[1,2] })
   

Return aVenc


