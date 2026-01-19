#Include "Protheus.ch"
User Function MA261LIN
   //----------------------------------------
   // Leef - Machado - CH 62939 - 17/04/2023
   //----------------------------------------
   local n   := PARAMIXB[1]
   local lRet:= .t.
   nPosQuant := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "D3_QUANT"})
   nPosCod   := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "D3_COD"})
   nD3Quant  := aCols[n][nPosQuant]
   nB1QE     := POSICIONE("SB1", 1, xFilial("SB1")+ aCols[n][nPosCod] , "B1_QE")
   if nB1QE>0
      if nD3Quant % nB1QE>0
         msgalert("Use Multiplos de "+str(nB1QE,4,0), 'Multiplo incorreto')
	     lRet:= .f.
      endif
   endif   
Return lRet
//**************************************   
