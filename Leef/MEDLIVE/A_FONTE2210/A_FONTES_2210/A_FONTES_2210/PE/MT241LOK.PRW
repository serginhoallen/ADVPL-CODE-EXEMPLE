#Include "Protheus.ch"
User Function MT241LOK
    //----------------------------------------
	// Leef - Machado - CH 62939 - 17/04/2023
	//----------------------------------------
    Local lRet       := .T.
    Local nPosQuant  := 0
    Local nD3Quant   := 0
    nPosQuant := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "D3_QUANT"})
    nPosCod   := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == "D3_COD"})
    nD3Quant  := aCols[n][nPosQuant]
    nB1QE     := POSICIONE("SB1", 1, xFilial("SB1")+ aCols[n][nPosCod] , "B1_QE")
    if nB1QE>0
       if nD3Quant % nB1QE>0
          msgalert("Use Multiplos de "+str(nB1QE,4,0), 'Multiplo incorreto')
	   	  return .f.
       endif
    endif   
Return lRet
//*****************************************************
