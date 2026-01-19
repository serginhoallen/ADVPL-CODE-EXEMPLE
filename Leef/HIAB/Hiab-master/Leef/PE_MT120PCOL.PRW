#INCLUDE "PROTHEUS.CH"

User Function MT120PCOL()

	Local lRet       := .T.
	Local nPosdte    := aScan(aHeader,{|x| x[2] = "C7_DATPRF"})
	Local lPergunta  := .T.
	Local lAtualiza  := .T.
	Local cCont      := aCols[1][nPosdte]
	Local nItem      := 0

	If Len(aCols) > 1

		For nItem := 1 To Len( aCols )

			If !Empty( aCols[ nItem, nPosdte ] )
				If aCols[ nItem, nPosdte ] <> cCont
				   If lPergunta
					  lAtualiza := MsgYesNo( "O campo da Data de Entrega dos itens já estão preenchidos, deseja substituir o conteúdo pelo digitado ?", "Preenchimento Automático" )
					  lPergunta := .F.
				   EndIf
				Endif 
			else
				lAtualiza := .T.
			EndIf

			If lAtualiza
				aCols[ nItem, nPosdte ] := cCont
			Else
				Exit
			EndIf

		Next
	Endif

Return lRet
