#Include 'rwmake.ch'
#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³PE_MT241TOK ºAutor Leef - Douglas       º Data ³  05/03/2023º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE para validação do Movimento Interno                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11                                                      º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT241TOK()

	Local lRet := .T.
	Local i
	Local cApropF5  := ''
	Local cApropB1  := ''
    Local aArea    := GetArea()

	cApropF5 := Posicione('SF5',1,xFilial('SF5')+cTM,SF5->F5_APROPR)
	nPosCod := aScan(aHeader,{|x| Trim(x[2])=="D3_COD"} )
	nPosLoc := aScan(aHeader,{|x| Trim(x[2])=="D3_LOCAL"} )

	For i := 1 to Len(aCols)
		if cTM$'600/020'
			If aCols[i][4] == '99'
				Alert('Nao é permitido fazer movimentação com TM 600 ou 020 com Armazém padrão 99. Item: '+aCols[i][1])
				lRet:= .f.
				exit
			Endif
		endif
		If cApropF5 == 'N'
			cApropB1 := Posicione('SB1',1,xFilial('SB1')+aCols[i][1],SB1->B1_APROPRI)
			If cApropB1 == 'D'
			    Alert('Você está utilizando um tipo de movimentação "indireta", não será possível incluir um produto que tenha apropriação "direta" Verifique. Produto - '+aCols[i][1])
				lRet := .F.
			Endif 
	    Endif
	Next i
    RestArea(aArea)
Return(lRet)
