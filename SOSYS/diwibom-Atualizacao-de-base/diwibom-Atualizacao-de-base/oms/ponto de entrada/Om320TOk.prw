

User Function Om320TOk()


Local lRet := .T.
Local aPosCan := Ascan(aHeader,{|xCpo| Alltrim(xCpo[2]) == "F2_CANHOTO"})


// -- Validacao especifica
For nx := 1 to len(aCols)
    
	If Empty(aCols[nx][aPosCan])
		MsgAlert("Obrigatória informação do canhoto!")
		Return .F.
	Endif

Next

Return lRet

