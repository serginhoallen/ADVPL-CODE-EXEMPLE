#Include "Protheus.ch"

//Gatilho utilizado no apontamento de produção
User Function VED10G01()

	Local aArea := GetArea()
	Local aAreaSX3 := SX3->(GetArea())
	Local lRetorno := .T.
	Local lModelo1 := Type("aCols") != "A"
	Local nQuant := 0
	Local nQuant2:= 0
	Local nQtdeRep := 0
	
	If(FUNNAME()!='MATA185')
		If lModelo1
		
			M->H6_QUANT2 := M->H6_QTDPROD - M->H6_QTDEREP
			
			//Não pode ser negativo
			If M->H6_QUANT2 < 0
				M->H6_QUANT2 *= -1
			EndIf
			
		Else
			
			nQuant := aScan(aHeader, {|arr| AllTrim(UPPER(arr[2])) == "H6_QTDPROD" })
			nQuant2 := aScan(aHeader, {|arr| AllTrim(UPPER(arr[2])) == "H6_QUANT2" })
			nQtdeRep := aScan(aHeader, {|arr| AllTrim(UPPER(arr[2])) == "H6_QTDEREP" })
			
			//Caso encontre as posições
			If nQuant2 > 0 .And. nQuant > 0 .And. nQtdeRep > 0
			
				aCols[N][nQuant2] := IIF(Type("M->H6_QTDPROD") == "U",aCols[N][nQuant], M->H6_QTDPROD)
				aCols[N][nQuant2] -= IIF(Type("M->H6_QTDEREP") == "U",aCols[N][nQtdeRep], M->H6_QTDEREP)
			
			EndIf
		
		EndIf
	EndIf

	RestArea(aAreaSX3)
	RestArea(aArea)

Return lRetorno
