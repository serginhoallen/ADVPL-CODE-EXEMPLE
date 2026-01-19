#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} ValidCC
Ponto de Entrada na LinOk da GetDados do MATA103

@type		function
@author		Eurai Rapelli
@since 		2020.02.03

@obs		Atualização 2020.02.03. Eurai Rapelli -  #51282 - PRE NOTAS NAO RECONHECENDO RATEIO DE CENTRO DE CUSTO
/*/
User Function MT100LOK()
	Local aArea			:= GetArea()
	Local lRet 			:= ParamIxb[1]
	Local lDel			:= aCols[n][Len(aHeader)+1]

	Private fD1ITEM    	:= GdFieldPos('D1_ITEM')
	Private fD1CC       := GdFieldPos('D1_CC')
	Private fD1CONTA    := GdFieldPos('D1_CONTA')
	Private fD1ITEMCTA  := GdFieldPos('D1_ITEMCTA')
	Private fD1CLVL     := GdFieldPos('D1_CLVL')
	Private fD1RATEIO   := GdFieldPos('D1_RATEIO')

	Begin Sequence

		If lDel
			Break
		Endif
		If !lRet
			Break
		Endif

		If funname() == "MATA310" //ADICIONADO ACT TOTVS SÉRGIO
			aCols[n,fD1CC]     := Alltrim(CTT->CTT_CUSTO)
			aCols[n,fD1ITEMCTA]:= Alltrim(CTD->CTD_ITEM)
			aCols[n,fD1CLVL]   := Alltrim(CTH->CTH_CLVL)
		EndIf

		If funname() <> "TMSA500"
			If !( lRet := ValidCC() )
				Break
			Endif
		EndIf

	End Sequence

	RestArea(aArea)
Return(lRet)

/*/{Protheus.doc} ValidCC
Validacao de tipo de produto NF Entrada

@type		function
@author		Eurai Rapelli
@since 		2020.02.03

@obs		Atualização 2020.02.03. Eurai Rapelli -  #51282 - PRE NOTAS NAO RECONHECENDO RATEIO DE CENTRO DE CUSTO
/*/
Static Function ValidCC()
	Local lRet      := .T.
// Local nX        := 00
// Local nY        := 00
	Local fDEITEM   := 00
// Local fDEPERC   := 02
	Local nDEPERC   := 00

	Begin Sequence

		If fD1CC == 0 .OR. fD1ITEM == 0
			Break
		Endif

		If aCols[n,fD1RATEIO] == '2'

			If Empty(aCols[n,fD1CC])
				Help(NIL, NIL, 'MT100LOK/ValidCC', NIL, "Favor incluir centro de custo para esse item " + aCols[n,fD1ITEM] + ","+CRLF+"ou se é uma nota com rateio, faça o rateio!", 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
				lRet := .F.;Break
			ElseIf Empty(aCols[n,fD1ITEMCTA])
				Help(NIL, NIL, 'MT100LOK/ValidCC', NIL, "Favor incluir item de conta para esse item " + aCols[n,fD1ITEM] + ","+CRLF+"ou se é uma nota com rateio, faça o rateio!", 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
				lRet := .F.;Break
			ElseIf Empty(aCols[n,fD1CLVL])
				Help(NIL, NIL, 'MT100LOK/ValidCC', NIL, "Favor incluir classe de valor para esse item " + aCols[n,fD1ITEM] + ","+CRLF+"ou se é uma nota com rateio, faça o rateio!", 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
				lRet := .F.;Break
			ElseIf Empty(aCols[n,fD1CONTA])
				Help(NIL, NIL, 'MT100LOK/ValidCC', NIL, "Favor incluir conta contabil para esse item " + aCols[n,fD1ITEM] + ","+CRLF+"ou se é uma nota com rateio, faça o rateio!", 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
				lRet := .F.;Break
			EndIf

		Else

			nDEPERC     := 00
			fDEITEM     := aScan(aBackColsSDE, {|UA| Upper(AllTrim(UA[01])) == Upper(AllTrim(aCols[n,fD1ITEM]))} )
			If fDEITEM > 0

				If Empty(aCols[n,fD1RATEIO])
					aCols[n,fD1RATEIO] := '1'
				Endif

				// For nY := 1 To Len(aBackColsSDE[fDEITEM,02])
				// 	If aBackColsSDE[fDEITEM,02,nY,Len(aBackColsSDE[fDEITEM,02,nY])]
				// 		Loop
				// 	EndIf

				// 	nDEPERC += aBackColsSDE[fDEITEM,02,nY,fDEPERC]

				// Next nY

				// If nDEPERC != 100
				// 	Help(NIL, NIL, 'MT100LOK/ValidCC', NIL, 'Corrigija a porcentagem de rateio do item: ' + cValtoChar(fDEITEM), 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
				// 	lRet := .F.; Break
				// Endif

			Else

				Help(NIL, NIL, 'MT100LOK/ValidCC', NIL, "Informe se o item " + aCols[n,fD1ITEM] + " possui rateio SIM/NAO e preencha o rateio do mesmo", 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
				lRet := .F.;Break

			EndIf

		Endif

		If AllTrim(FunName()) = 'MATA103' // Documento de Entrada
			If Empty(cESPECIE)
				Msginfo("MT100LOK - O campo espécie é obrigatório, favor informar. " )
				lRet := .F.
			EndIf
		EndIf

	End Sequence

Return( lRet )
