#Include "Totvs.ch"


User Function F430VAR()
	Local aAreaAtu := GetArea()
	Local aAreaSE2 := SE2->(GetArea())
	Local aAreaSEB := SEB->(GetArea())
	Local aValores := ParamIxb[1]
	Local nTamIdCNAB := TamSX3("E2_IDCNAB")[1]
	Local cNumTit:=aValores[1]
	Local nRecnoSE2

	If !(Empty(cNumTit))
		If Len(LTrim(cNumTit)) < nTamIdCNAB
			cNumTit := AjstIdCNAB(cNumTit)
		EndIf


		If (nRecnoSE2 := F430FilTit(cNumTit))>0
			SE2->(DbGoTo( nRecnoSE2))
			SE2->(RecLOck("SE2",.F.))
			SE2->E2_XOCORR:=aValores[12]+"-"+Posicione("SEB",1,xFilial("SEB")+mv_par05+aValores[12]+"P","EB_DESCRI")
			SE2->E2_XREJEI:=aValores[15]
			SE2->(MsUnLOck())
		EndIf
	EndIf





	RestArea(aAreaSE2)
	RestArea(aAreaSEB)
	RestArea(aAreaAtu)

Return ''//cFiltro



Static Function F430FilTit(cIdCnab As Character) As Numeric
	Local nRecnoSE2 As Numeric
	Local lRet      As Logical

	//Inicializa variáveis
	nRecnoSE2 := 0
	lRet      := .F.

	Default cIdCnab := ""

	If !Empty(cIdCnab)
		SE2->(dbSetOrder(13))

		If !(lRet := SE2->(DbSeek(Substr(cIdCnab, 1, 10))) .And. !Empty(SE2->E2_FILORIG))
			SE2->(dbSetOrder(11))
			lRet := SE2->(DbSeek(xFilial("SE2") + Substr(cIdCnab, 1, 10))) .And. !Empty(SE2->E2_FILORIG)
		Endif

		If lRet
			If mv_par11 == 2 .And. !Empty(xFilial("SE2"))
				cFilAnt	  := SE2->E2_FILORIG
			EndIf

			nRecnoSE2 := SE2->(Recno())
		EndIf
	EndIf
Return nRecnoSE2


Static Function AjstIdCNAB(cIdCNAB As Character) As Character

	Local cNovIdCNAB	As Character
	Local cSubIdCNAB	As Character
	Local cZero			As Character

	Local nLenIdCNAB	As Numeric
	Local nTamIdCNAB	As Numeric

	Default cIdCNAB		:= ""

	cNovIdCNAB	:= ""
	cZero		:= ""
	nLenIdCNAB	:= Len(cSubIdCNAB := LTrim(cIdCNAB))
	nTamIdCNAB	:= TamSX3("E2_IDCNAB")[1]

	cZero := Replicate("0", nTamIdCNAB - nLenIdCNAB)

	cNovIdCNAB := cZero + cSubIdCNAB

Return cNovIdCNAB
