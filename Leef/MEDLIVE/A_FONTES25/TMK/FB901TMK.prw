#Include 'Protheus.ch'

User Function FB901TMK()

	Local nSegUM	:= &(ReadVar())
	Local nPProduto := aScan(aHeader,{|x| AllTrim(x[2])=="UB_PRODUTO"})
	Local nPItem	:= aScan(aHeader,{|x| AllTrim(x[2])=="UB_ITEM"})
	Local nPQtdVen  := aScan(aHeader,{|x| AllTrim(x[2])=="UB_QUANT"})
	Local nQtdConv  := 0
	Local lGrade    := MaGrade()
	Local cProduto  := ""
	Local cItem	    := ""
	Local lRet	 	:= .T.

	If ( nSegUm != cCampo )
		cProduto := aCols[n][nPProduto]
		cItem		:= aCols[n][nPItem]
		If ( lGrade )
			MatGrdPrrf(@cProduto)
		EndIf

		dbSelectArea("SUB")
		dbSetOrder(1)
		MsSeek(xFilial("SUB")+M->UA_NUM+cItem+cProduto)
	
		nQtdConv  := Round( ConvUm(cProduto,aCols[n,nPQtdVen],nSegUm,1), TamSX3( "UB_QUANT" )[2] )

		aCols[n,nPQtdVen] := nQtdConv
	

	Else
		lRet := .T.
	EndIf
	
Return(lRet)

User Function FB901Seg(lRecalc)
Local nPrimUm	:= 0
Local nPProduto:= aScan(aHeader,{|x| AllTrim(x[2])=="UB_PRODUTO"})
Local nPQtdVen	:= aScan(aHeader,{|x| AllTrim(x[2])=="UB_QUANT"})
Local nPQtdVen2:= aScan(aHeader,{|x| AllTrim(x[2])=="UB_UNSVEN"})


lRecalc := IIF(lRecalc==NIL,.F.,lRecalc)
If ( Altera .Or. Inclui )
	If ( lRecalc )
		nPrimUm := aCols[n][nPQtdVen]
	Else
		nPrimUm := &(ReadVar())
	EndIf
	If ( nPQtdVen2 > 0 )
		aCols[n,nPQtdVen2] := ConvUm(aCols[n,nPProduto],nPrimUm,aCols[n,nPQtdVen2],2)
	EndIf
EndIf
Return .T.