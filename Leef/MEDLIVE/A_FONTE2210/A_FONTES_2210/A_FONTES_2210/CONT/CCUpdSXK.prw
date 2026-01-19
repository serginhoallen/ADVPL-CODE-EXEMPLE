#Include "Protheus.ch"

/*/{Protheus.doc} CCUpdSXK
FunÁ„o para atualizar o SXK.
@type function
@version 1.0
@author comercial@codecrafters.com.br
@since 12/10/2021
/*/
User Function CCUpdSXK()

	Local aAreaSXK	:= {}
	Local aSXK		:= {}

	DBSelectArea("SXK")
	aAreaSXK := SXK->(GetArea())

	// Documento de entrada
    AAdd(aSXK, {"MTA103", "01", "U" + __cUserID, "2"}) // Mostra Lanc Contab
    AAdd(aSXK, {"MTA103", "02", "U" + __cUserID, "2"}) // Aglut Lancamentos
    AAdd(aSXK, {"MTA103", "06", "U" + __cUserID, "2"}) // Contabiliza Online

	// Atualiza SXK.
	UpdSXK(aSXK)

	RestArea(aAreaSXK)

Return

/*/{Protheus.doc} UpdSXK
FunÁ„o para atualizar os par‚metros que dever„o ser fixos.
@type function
@version 1.0
@author comercial@codecrafters.com.br
@since 12/10/2021
/*/
Static Function UpdSXK(aSXK)

	Local lFound := .F.
	Local nCount := 1

	DBSelectArea("SXK")
	SXK->(DBSetOrder(1))

	For nCount := 1 to Len(aSXK)
		lFound := SXK->(DBSeek(PadR(aSXK[nCount][1],10) + aSXK[nCount][2] + aSXK[nCount][3]))

		RecLock("SXK",!lFound)
			SXK->XK_GRUPO := aSXK[nCount][1]
			SXK->XK_SEQ	:= aSXK[nCount][2]
			SXK->XK_IDUSER := aSXK[nCount][3]
			SXK->XK_CONTEUD	:= aSXK[nCount][4]
		SXK->(MsUnLock())
	Next nCount

Return
