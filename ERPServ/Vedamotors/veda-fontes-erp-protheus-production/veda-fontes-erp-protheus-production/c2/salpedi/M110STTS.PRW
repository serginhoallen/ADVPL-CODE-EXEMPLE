#Include "Protheus.ch"

user function M110STTS()

	Local _aCols2 	:= aClone(aCols)
	Local nDel 		:= Len(aCols[1])
	Local lInclui 	:= inclui
	Local lAltera 	:= altera
	Local aDeleta	:= {}
	Local nQuant 	:= 0
	Local nX 		:= 0
	Local nItem 	:= 0
	Local nItemDel 	:= 0
	Local nPos 		:= 0
	Local nDif 		:= 0
	Local cProduto 	:= ""
	local cCont        := 0
    Local I
 //msgalert("M110STTS")   
	//Remove os deletados do acols
	AEval(_aCols2, {|x| nItem++, IIF(x[nDel],( AADD(aDeleta, {nItem,_aCols2[NITEM][2],_aCols2[NITEM][4]}), nItemDel++ ),) })
	
	If len(aDeleta) > 0  // luiz
		FOR I := 1 TO LEN(aDeleta)	
			nQuant := aDeleta[I,3]
			U_C2COMA01(aDeleta[I,2],,lInclui,nQuant)
		NEXT I 
	endif
    
	For nX := 1 To Len(aDeleta)
		ADEL(_aCols2, aDeleta[nX][1])
	Next nX
	
	//Tira do array os deletados
	ASIZE(_aCols2, Len(_aCols2)-nItemDel)
	
	//Garante ordenacao pelo RecNo
	_aCols2 := ASORT(_aCols2,,, {|x,y| x[nDel-1] > y[nDel-1] })

	If altera .And. Type("_aC2SC1Alt") == "A"
	
		nDif := Len(_aCols2) - Len(_aC2SC1Alt)
	
		For nX := 1 To Len(_aC2SC1Alt)
		
			nPos := aScan(_aCols2, {|arr| arr[nDel-1] == _aC2SC1Alt[nX][4] })
			
			If nPos > 0
				nQuant := _aC2SC1Alt[nX][3] - GDFieldGet("C1_QUANT",nPos,,,_aCols2)
				cProduto := _aC2SC1Alt[nX][2]
				lInclui := nQuant < 0 //Se for menor que zero a diferença, então está inserindo B2_SALPEDI
				if nQuant > 0 // luiz
					nQuant := (- nQuant) * (-1) //Sempre positivo
				else
					nQuant := (nQuant) * (-1) //Sempre positivo
				endif
				
			Else
				nQuant := 0
			EndIf
			
			If nQuant > 0
				U_C2COMA01(cProduto,,lInclui,nQuant)
			EndIf
		
		Next nX
		
		If nDif > 0
		
			For nX := (Len(_aC2SC1Alt)+nDif) To Len(_aCols2)
				U_C2COMA01(GDFieldGet("C1_PRODUTO",nX,,,_aCols2),,.T.,GDFieldGet("C1_QUANT",nX,,,_aCols2))
			Next nX
		
		EndIf
	
	Else

		For nX :=  1 to Len(_aCols2)
			If lInclui .Or. (!lInclui .And. !lAltera)
				U_C2COMA01(GDFieldGet("C1_PRODUTO",nX,,,_aCols2),,inclui,GDFieldGet("C1_QUANT",nX,,,_aCols2))
			EndIf
		Next nX
		
	EndIf

Return


//Criação - LUIZ CARLOS JASKIW JUNIOR - 31/03/2014
