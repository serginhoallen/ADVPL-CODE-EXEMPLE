#Include "Protheus.ch"

//Gatilho para atualizar a quantidade da linha atual dos itens do recebimento de materiais
User Function C2ESTG01()

	Local nPosQuant := 0
	Local nPosVunit := 0
	Local nPosTotal := 0

	If Type("aHeader") != "U"
		nPosQuant := aScan(aHeader, {|arr| Alltrim(Upper(arr[2])) == "DB3_QUANT" })
		nPosVunit := aScan(aHeader, {|arr| Alltrim(Upper(arr[2])) == "DB3_VUNIT" })
		nPosTotal := aScan(aHeader, {|arr| Alltrim(Upper(arr[2])) == "DB3_TOTAL" })
	EndIf

	If nPosTotal > 0 .And. nPosVunit > 0 .And. ;
			nPosQuant > 0 .And. N > 0 .And. ;
					Type("aCols") != "U"

		aCols[N][nPosTotal] := aCols[N][nPosVunit] * aCols[N][nPosQuant]

	EndIf

Return