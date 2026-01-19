#Include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑบPrograma  ณPE_MT241TOK บAutor Leef - Douglas       บ Data ณ  05/03/2023บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณPE para valida็ใo do Movimento Interno                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP 11                                                      บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function MT241TOK()

	Local lRet := .T.
	local i

	nPosCod := aScan(aHeader,{|x| Trim(x[2])=="D3_COD"} )
	nPosLoc := aScan(aHeader,{|x| Trim(x[2])=="D3_LOCAL"} )

	For i := 1 to Len(aCols)
		if cTM$'600/020'
			If aCols[i][4] == '99'
				Alert('Nao ้ permitido fazer movimenta็ใo com TM 600 ou 020 com Armaz้m padrใo 99. Item: '+aCols[i][1])
				lRet:= .f.
				exit
			Endif
		endif
	Next i

Return(lRet)
