#Include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³PE_MT241TOK ºAutor ³Microsiga           º Data ³  05/03/2014º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE para validação do Movimento Interno                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11                                                      º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT241TOK()

Local lRet := .T.

nPosOP  := aScan(aHeader,{|x| Trim(x[2])=="D3_OP"} )
nPosCod := aScan(aHeader,{|x| Trim(x[2])=="D3_COD"} )

For i := 1 to Len(aCols)
	
	If !aCols[i][Len(aCols[i])]
		
		dbSelectArea('SB1')
		dbSetOrder(1)
		dbSeek(xFilial('SB1')+aCols[i][nPosCod],.f.)
		
		dbSelectArea('SF5')
		dbSetOrder(1)
		dbSeek(xFilial('SF5')+cTM,.f.)
		
		//tratamento para validarmos nao permitir fazer movimentacao sem CC ou OP, exceto casos de apropriação indireta.
		If SB1->B1_APROPRI == 'I' .And. SF5->F5_APROPR != "S" //Assim é apropriacao indireta
			
			If !Empty(aCols[i][nPosOP]) .or. !Empty(cCC)
				Alert('Nao é permitido fazer movimentação INDIRETA com OP ou CC!')
				lRet:= .f.
			EndIf
			
		Else
			
			If Empty(aCols[i][nPosOP]) .and. Empty(cCC)
				Alert('Nao é permitido fazer movimentação DIRETA sem OP ou CC!')
				lRet:= .f.
			EndIf
		EndIf
	EndIf
Next i

Return(lRet)
