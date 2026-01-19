#Include "TopConn.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

//--Leef - Douglas - CH62400 -> 05/09/2022----------------------
//Valida se há mais de uma NF de Origem vinculado ao Doc.-------

User Function MT410TOK()

	local aArea	    := GetArea()
	local lRet      := .t.
	local nNfOri    := aScan( aHeader, {|x| allTrim( x[2] ) == "C6_NFORI" } )
	local cNfOri    := ''
	local nX

	if M->C5_TIPO == 'D'
		for nX := 1 to len(aCols)
			if	!aCols[nX, len(aHeader) + 1 ] //-- Ignora Deletados
				If !Empty(aCols[nX,nNfOri])
					If empty(cNfOri)
						cNfOri:= aCols[nX,nNfOri]
					ENDIF
					if cNfOri <> aCols[nX,nNfOri]
						Alert("Não é possível vincular mais de uma NF de Origem.")
						lRet:=.F.
						Exit
					ENDIF
				endif
			endIf
		next
	endIf

	restArea(aArea)

return(lRet)
