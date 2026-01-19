#include "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "RWMAKE.CH"

#Define CRLF Chr(13)+Chr(10)


User function LFSLCTT()
	Local lOk		  := .F.
	Local aSays 	  := {}
	Local aButtons    := {}

	Private cPerg     := "LFSNT20"
	Private cCadastro := "Envio de E-mail em Lote Speed Leef"
	Private cMark     := GetMark()
	Private oTable
	Private aCamp
	Private aCores
	Private oDlgRem
	Private oMark

	ValidPerg()
	Pergunte(cPerg, .F.)

	aadd(aSays, "Esta rotina permite Enviar em Lotes os e-mail de titulos (Boleto,DANFE e XML)")
	
	aadd(aButtons, {5, .T., {|| Pergunte(cPerg, .T.)}})
	aadd(aButtons, {1, .T., {|| lOk := .T., FechaBatch()}} )
	aadd(aButtons, {2, .T., {|| FechaBatch() }} )
	FormBatch(cCadastro, aSays, aButtons,,, 560)
	If lOk
		Processa( {|| (lOk := SPEED121()) }, "Aguarde...", "Buscando Títulos...", .F. )
		If lOk
			TELAREM()
		EndIF
	EndIf
Return

Static Function SPEED121()
	Local cNextTrb   := GetNextAlias()
	Local nreckk := 0
	Local lRet       := .F.
	Local cFiltBS := 'S3 |S5 |S6 |S10'
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cSQLDados()), cNextTrb, .F., .T.)
	(cNextTrb)->(DbGotop())
	count to nreckk
	If nreckk =0
		MsgBox("Não foram encontrados títulos para o envio em Lote.", cCadastro, "ALERT")
		(cNextTrb)->(DBCloseArea())
		Return lRet
	EndIf
	ProcRegua((cNextTrb)->(LASTREC()))
	(cNextTrb)->(DbGotop())
	U_SPEEDTFI(@oTable, "TREM")
	(cNextTrb)->(DbGotop())
	While !(cNextTrb)->(EOF())
		IncProc()
		if (cNextTrb)->E1_ITSSIT$cFiltBS
			lRet := .T.
			DbSelectArea("TREM")
			RecLock("TREM",.T.)
			TREM->OK      := cMark
			TREM->FILIAL  := (cNextTrb)->E1_FILIAL
			TREM->PREF    := (cNextTrb)->E1_PREFIXO
			TREM->TITULO  := (cNextTrb)->E1_NUM
			TREM->PARC    := (cNextTrb)->E1_PARCELA
			TREM->TIPO    := (cNextTrb)->E1_TIPO
			TREM->VALOR   := (cNextTrb)->E1_VALOR
			TREM->EMISSA  := StoD((cNextTrb)->E1_EMISSAO)
			TREM->VENC    := StoD((cNextTrb)->E1_VENCTO)
			TREM->BORDER  := (cNextTrb)->E1_NUMBOR
			TREM->CLIENT  := (cNextTrb)->E1_CLIENTE
			TREM->LOJA    := (cNextTrb)->A1_LOJA
			TREM->NOMEC   := (cNextTrb)->A1_NOME
			MsUnlock()
		EndIf
		(cNextTrb)->(DbSkip())
	EndDo
	If !lRet
		oTable:Delete()
	EndIf
	(cNextTrb)->(DBCloseArea())
Return lRet

Static Function TELAREM()
	Local cAlias    := "TREM"
	Local aBotoes   := {}
	Local aRetorn   := {}
	Local nOpca     := 0
	Local lRet      := .F.

	Private oSize   := NIL
	Private a3NDROW := {}

	CriaArrays()
	CriaSize()

	// Aadd(aBotoes, {, {|| U_SPEEDLEG()}, "Legenda", "Legenda"})

	DbSelectArea(cAlias)
	DbGotop()

	oDlgRem := MSDialog():New(oSize:aWindSize[1],oSize:aWindSize[2],oSize:aWindSize[3],oSize:aWindSize[4],cCadastro,,,.T.,,,,,,.T.,,,.T. )
//	oMark   := MsSelect():New(cAlias,"OK",,aCamp,,@cMark,{a3NDROW[1],a3NDROW[2],a3NDROW[3],a3NDROW[4]},,,,,aCores)
	oMark   := MsSelect():New(cAlias,"OK",,aCamp,,@cMark,{a3NDROW[1],a3NDROW[2],a3NDROW[3],a3NDROW[4]},,,,,)
	oMark:bAval	:= {|| RegsOK(1)}
	oMark:oBrowse:lHasMark    := .T.
	oMark:oBrowse:lCanAllmark := .T.
	oMark:oBrowse:bAllMark    := {|| RegsOK(2)}

	oDlgRem:bInit := {|| EnchoiceBar(oDlgRem, {|| nOpca := 1, oDlgRem:End()}, {|| oDlgRem:End()}, , aBotoes)}
	oDlgRem:Activate(,,,.T.)

	If nOpca == 1
		Processa( {|| lRet := EnvioRem(@aRetorn) }, "Aguarde...", "E-mail XML/DANFE/BLT em Lote ...", .F. )

		If lRet
	       // U_SPEEDRRE(aRetorn)
		EndIf
	EndIf

	(cAlias)->(DbCloseArea())
	oTable:Delete()

Return

Static Function EnvioRem(aRetorn)
	Local cAlias    := "TREM"
	Local aLista    := {}
	Local aErro     := {}

	DbSelectArea(cAlias)

	ProcRegua((cAlias)->(LASTREC()))

	(cAlias)->(DbGotop())

	Do While !(cAlias)->(Eof())
		IncProc()

		If IsMark("OK", cMark)
			cSEDBseek:=(xfilial("SE1")+(cAlias)->PREF+(cAlias)->TITULO+(cAlias)->PARC+(cAlias)->TIPO)
			dbSelectArea("SE1")
			dbSetOrder(1)
			if SE1->(Dbseek(cSEDBseek))
				U_SE1MNU()
				DbSelectArea(cAlias)
				aadd(aLista, {(cAlias)->TITULO, (cAlias)->IDSPEED})
			endif
		EndIf
		(cAlias)->(dbSkip())
	EndDo
Return Iif( (Len(aLista) > 0 .Or. Len(aErro) > 0), .T., .F. )



Static Function cSQLDados()
	Local cQuery := ''
	cQuery := "Select SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_IDSPEED, " + CRLF
	cQuery += "   SE1.E1_VALOR, SE1.E1_EMISSAO, SE1.E1_VENCTO, SE1.E1_NUMBOR, SE1.E1_CLIENTE, SE1.E1_ITSSIT, SA1.A1_LOJA, SA1.A1_NOME " + CRLF
	cQuery += "From " + RetSqlName("SE1") + " SE1 " + CRLF
	cQuery += "   Inner Join " + RetSqlName("SA1") + " SA1 On SA1.A1_COD = SE1.E1_CLIENTE And SA1.A1_LOJA = SE1.E1_LOJA  And LEFT(SA1.A1_FILIAL,2) = LEFT(SE1.E1_FILIAL,2) " + CRLF
	cQuery += " Where "
	cQuery += "   SA1.A1_SLGERA='S' " + CRLF
	cQuery += "   And SE1.E1_SALDO > 0.00 " + CRLF
	cQuery += "   And SE1.E1_FILIAL Between '" + MV_PAR01 + "' And '" + MV_PAR02 + "' " + CRLF
	cQuery += "   And SE1.E1_PREFIXO Between '" + MV_PAR03 + "' And '" + MV_PAR04 + "' " + CRLF
	cQuery += "   And SE1.E1_NUM Between '" + MV_PAR05 + "' And '" + MV_PAR06 + "' " + CRLF
	cQuery += "   And SE1.E1_TIPO Between '" + MV_PAR07 + "' And '" + MV_PAR08 + "' " + CRLF
	cQuery += "   And SE1.E1_EMISSAO Between '" + DTOS(MV_PAR09) + "' And '" + DTOS(MV_PAR10) + "' " + CRLF
	cQuery += "   And SE1.E1_VENCTO Between '" + DTOS(MV_PAR11) + "' And '" + DTOS(MV_PAR12) + "' " + CRLF
	cQuery += "   And SE1.E1_CLIENTE Between '" + MV_PAR13 + "' And '" + MV_PAR14 + "' " + CRLF
	cQuery += "   And SE1.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += "   And SE1.E1_ITSSIT <> '   ' " + CRLF // ## Pendente/Rejeitado/Emitido/Falha/Salvo
	memowrit("C:\temp\queryenvlote.txt",cQuery)
Return cQuery

Static Function ValidPerg()
	Local aPerg := {}
	aadd(aPerg, {'01','Da Filial ?'	    ,''	,'','mv_ch01','C',4,0,,'G','','MV_PAR01','','','','','','','','','','','','','','SM0_01','S','','',''})
	aadd(aPerg, {'02','Ate Filial ?'    ,''	,'','mv_ch02','C',4,0,,'G','','MV_PAR02','','','','','','','','','','','','','','SM0_01','S','','',''})
	aadd(aPerg, {'03','Do Prefixo?'	   ,''	,'','mv_ch03','C',03,0,,'G','','MV_PAR03','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'04','Ate o Prefixo?' ,''	,'','mv_ch04','C',03,0,,'G','','MV_PAR04','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'05','Do Titulo?'	   ,''	,'','mv_ch05','C',09,0,,'G','','MV_PAR05','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'06','Ate o Titulo?'  ,''	,'','mv_ch06','C',09,0,,'G','','MV_PAR06','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'07','Do Tipo?'	   ,''	,'','mv_ch07','C',03,0,,'G','','MV_PAR07','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'08','Ate Tipo?'      ,''	,'','mv_ch18','C',03,0,,'G','','MV_PAR08','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'09','Emissao De?'	   ,''	,'','mv_ch09','D',10,0,,'G','','MV_PAR09','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'10','Emissao Ate?'   ,''	,'','mv_ch10','D',10,0,,'G','','MV_PAR10','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'11','Vencimento De?' ,''	,'','mv_ch11','D',10,0,,'G','','MV_PAR11','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'12','Vencimento Ate?',''	,'','mv_ch12','D',10,0,,'G','','MV_PAR12','','','','','','','','','','','','','','','S','','',''})
	aadd(aPerg, {'13','Do Cliente?'    ,''	,'','mv_ch13','C',06,0,,'G','','MV_PAR13','','','','','','','','','','','','','','SA1','S','','',''})
	aadd(aPerg, {'14','Ate o Cliente?' ,''	,'','mv_ch14','C',06,0,,'G','','MV_PAR14','','','','','','','','','','','','','','SA1','S','','',''})
	SPEEDSX1(aPerg, cPerg)
Return

Static Function CriaArrays()
	aCamp := {}
	aAdd(aCamp, {"OK"    , , ""            ,                         })
	aAdd(aCamp, {"FILIAL", , "Filial"      , X3Picture("E1_FILIAL")  })
	aAdd(aCamp, {"PREF"  , , "Pref"        , X3Picture("E1_PREFIXO") })
	aAdd(aCamp, {"TITULO", , "Título"      , X3Picture("E1_NUM")     })
	aAdd(aCamp, {"PARC"  , , "Parc"        , X3Picture("E1_PARCELA") })
	aAdd(aCamp, {"TIPO"  , , "Tipo"        , X3Picture("E1_TIPO")    })
	aAdd(aCamp, {"VALOR" , , "Valor"       , X3Picture("E1_VALOR")   })
	aAdd(aCamp, {"EMISSA", , "Emissao"     , X3Picture("E1_EMISSAO") })
	aAdd(aCamp, {"VENC"  , , "Vencimento"  , X3Picture("E1_VENCTO")  })
	aAdd(aCamp, {"BORDER", , "Bordero"     , X3Picture("E1_NUMBOR")  })
	aAdd(aCamp, {"CLIENT", , "Cliente"     , X3Picture("E1_CLIENTE") })
	aAdd(aCamp, {"LOJA"  , , "Loja"        , X3Picture("A1_LOJA")    })
	aAdd(aCamp, {"NRDOC" , , "Nº Doc"      , X3Picture("YA1_NRDOC")  })
	aAdd(aCamp, {"NOMEC" , , "Nome Cliente", X3Picture("A1_NOME")    })

	aCores := {}
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S1'" , "BR_AMARELO" })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S3'" , "BR_AZUL"    })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S5'" , "BR_VERDE"   })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S9'" , "BR_BRANCO"  })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S6'" , "BR_PINK"    })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S8'" , "BR_MARROM"  })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == ''  " , "BR_MARROM"  })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S2'" , "BR_VERMELHO"})
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S4'" , "BR_LARANJA" })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S10'", "BR_PRETO"   })
Return

Static Function CriaSize()
	oSize := FwDefSize():New(.T.)

	oSize:lLateral := .F.
	oSize:lProp := .T.
	oSize:AddObject("3NDROW", 100, 50, .T., .T.)
	oSize:Process()

	a3NDROW := {oSize:GetDimension("3NDROW","LININI"),;
		oSize:GetDimension("3NDROW","COLINI"),;
		oSize:GetDimension("3NDROW","LINEND"),;
		oSize:GetDimension("3NDROW","COLEND"),;
		oSize:GetDimension("3NDROW","XSIZE"),;
		oSize:GetDimension("3NDROW","YSIZE")}
Return

Static Function RegsOK(nOpc)
	Local nReg := TREM->(Recno())
	DbSelectArea("TREM")
	If nOpc == 1
		RecLock("TREM",.F.)
		TREM->OK := Iif(!IsMark("OK", cMark), cMark, "")
		MsUnlock()
	ElseIf nOpc == 2
		TREM->(dbGoTop())
		Do While !TREM->(Eof())
			RecLock("TREM", .F.)
			TREM->OK := Iif(!IsMark("OK", cMark), cMark, "")
			MsUnlock()
			TREM->(dbSkip())
		EndDo
	EndIF
	TREM->(DbGoto(nReg))
	oMark:oBrowse:Refresh(.T.)
Return


static Function SPEEDSX1(aPerg, cPerg)
	Local aArea     := GetArea()
	Local nX        := 0
	Local nY        := 0
	Local aCpoPerg  := {}
	aadd( aCpoPerg, 'X1_ORDEM'   ) // 01
	aadd( aCpoPerg, 'X1_PERGUNT' ) // 02
	aadd( aCpoPerg, 'X1_PERSPA'  ) // 03
	aadd( aCpoPerg, 'X1_PERENG'  ) // 04
	aadd( aCpoPerg, 'X1_VARIAVL' ) // 05
	aadd( aCpoPerg, 'X1_TIPO'    ) // 06
	aadd( aCpoPerg, 'X1_TAMANHO' ) // 07
	aadd( aCpoPerg, 'X1_DECIMAL' ) // 08
	aadd( aCpoPerg, 'X1_PRESEL'  ) // 09
	aadd( aCpoPerg, 'X1_GSC'     ) // 10
	aadd( aCpoPerg, 'X1_VALID'   ) // 11
	aadd( aCpoPerg, 'X1_VAR01'   ) // 12
	aadd( aCpoPerg, 'X1_DEF01'   ) // 13
	aadd( aCpoPerg, 'X1_DEFSPA1' ) // 14
	aadd( aCpoPerg, 'X1_DEFENG1' ) // 15
	aadd( aCpoPerg, 'X1_CNT01'   ) // 16
	aadd( aCpoPerg, 'X1_DEF02'   ) // 17
	aadd( aCpoPerg, 'X1_DEFSPA2' ) // 18
	aadd( aCpoPerg, 'X1_DEFENG2' ) // 19
	aadd( aCpoPerg, 'X1_DEF03'   ) // 20
	aadd( aCpoPerg, 'X1_DEFSPA3' ) // 21
	aadd( aCpoPerg, 'X1_DEFENG3' ) // 22
	aadd( aCpoPerg, 'X1_DEF04'   ) // 23
	aadd( aCpoPerg, 'X1_DEFSPA4' ) // 24
	aadd( aCpoPerg, 'X1_DEFENG4' ) // 25
	aadd( aCpoPerg, 'X1_F3'      ) // 26
	aadd( aCpoPerg, 'X1_PYME'    ) // 27
	aadd( aCpoPerg, 'X1_GRPSXG'  ) // 28
	aadd( aCpoPerg, 'X1_HELP'    ) // 29
	aadd( aCpoPerg, 'X1_PICTURE' ) // 30
	dbSelectArea("SX1")
	dbSetOrder(1)
	For nX := 1 To Len(aPerg)
		If !dbSeek(PADR(cPerg, 10) + aPerg[nX][1])
			RecLock("SX1", .T.)
			For nY := 1 To Len(aPerg[nX])
				If aPerg[nX][nY] <> NIL .And. !Empty(aPerg[nX][nY])
					SX1->(&(aCpoPerg[nY])) := aPerg[nX][nY]
				EndIf
			Next nY
			SX1->X1_GRUPO := PADR(cPerg, 10)
			MsUnlock()
		EndIf
	Next nX
	RestArea( aArea )
Return
