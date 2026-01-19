#Include "Protheus.ch"

//Gatilho utilizado no apontamento de produção
User Function VED10G02()

	Local aArea := GetArea()
	Local lRetorno := .T.
	Local lModelo1 := Type("aCols") != "A"
	Local nPosQuant := 0
	Local nPosQant2 := 0
	Local nPosQtRep := 0
	
	If lModelo1
	
		M->D3_QUANT2 := M->D3_QUANT - M->D3_QTDEREP
		
		//Não pode ser negativo
		If M->D3_QUANT2 < 0
			M->D3_QUANT2 *= -1
		EndIf
	Else
	
		nPosQuant := aScan(aHeader, {|arr| AllTrim(UPPER(arr[2])) == "D3_QUANT" })
		nPosQant2 := aScan(aHeader, {|arr| AllTrim(UPPER(arr[2])) == "D3_QUANT2" })
		nPosQtRep := aScan(aHeader, {|arr| AllTrim(UPPER(arr[2])) == "D3_QTDEREP" })
		
		//Caso encontre as posições
		If nPosQant2 > 0 .And. nPosQuant > 0 .And. nPosQtRep > 0
		
			aCols[N][nPosQant2] := IIF(Type("M->D3_QUANT") == "U",aCols[N][nPosQuant], M->D3_QUANT)
			aCols[N][nPosQant2] -= IIF(Type("M->D3_QTDEREP") == "U",aCols[N][nPosQtRep], M->D3_QTDEREP)
		
		EndIf
		
	EndIf

	RestArea(aArea)

Return lRetorno