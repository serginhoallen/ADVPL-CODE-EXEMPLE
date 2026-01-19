#include "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "RWMAKE.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Define CRLF Chr(13)+Chr(10)

User function LSSE1RA(cRepRA,cCdCli)
	Local lOk		  := .F.
	Local aSays 	  := {}
	Local aButtons    := {}
	Private cPerg     := "LFSE1A"
	Private cCadastro := "Transferência Parcial de RA entre Clientes  # Leef "
	Private cMark     := GetMark()
	Private oTable
	Private aCamp
	Private aCores
	Private oDlgRem
	Private oMark

	ValidPerg()
	Pergunte(cPerg, .F.)

	aadd(aSays, "Esta rotina permite Escolher as RA´s de um Cliente e rateaer valores ")
	aadd(aSays, "para outro Cliente, com isso podendo utilizar uma RA no Pedido de Vendas de 3º")

	aadd(aButtons, {5, .T., {|| Pergunte(cPerg, .T.)}})
	aadd(aButtons, {1, .T., {|| lOk := .T., FechaBatch()}} )
	aadd(aButtons, {2, .T., {|| FechaBatch() }} )
	FormBatch(cCadastro, aSays, aButtons,,, 560)
	If lOk
		Processa( {|| (lOk := LSSE1RA1()) }, "Aguarde...", "Buscando Títulos...", .F. )
		If lOk
			TELAREM()
		EndIF
	EndIf
Return

Static Function LSSE1RA1()
	Local cNextTrb   := GetNextAlias()
	Local nreckk := 0
	Local lRet       := .F.
	Local cFiltBS := 'RA |'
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
	SPEEDTFI(@oTable, "TREM")
	(cNextTrb)->(DbGotop())
	While !(cNextTrb)->(EOF())
		IncProc()
		if (cNextTrb)->E1_TIPO$cFiltBS
			lRet := .T.
			DbSelectArea("TREM")
			RecLock("TREM",.T.)
			TREM->OK      := '' // cMark
			TREM->FILIAL  := (cNextTrb)->E1_FILIAL
			TREM->PREF    := (cNextTrb)->E1_PREFIXO
			TREM->TITULO  := (cNextTrb)->E1_NUM
			TREM->PARC    := (cNextTrb)->E1_PARCELA
			TREM->TIPO    := (cNextTrb)->E1_TIPO
			TREM->VALOR   := (cNextTrb)->E1_VALOR
			TREM->SALDO   := (cNextTrb)->E1_SALDO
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
	oMark   := MsSelect():New(cAlias,"OK",,aCamp,,@cMark,{a3NDROW[1],a3NDROW[2],a3NDROW[3],a3NDROW[4]},,,,,)
	oMark:bAval	:= {|| RegsOK(1)}
	oMark:oBrowse:lHasMark    := .T.
	oMark:oBrowse:lCanAllmark := .T.
	oMark:oBrowse:bAllMark    := {|| RegsOK(2)}
	oDlgRem:bInit := {|| EnchoiceBar(oDlgRem, {|| nOpca := 1, oDlgRem:End()}, {|| oDlgRem:End()}, , aBotoes)}
	oDlgRem:Activate(,,,.T.)
	If nOpca == 1
		Processa( {|| lRet := EnvioRem(@aRetorn) }, "Aguarde...", "Executando Baixa da RA,Gerando 2 novas RA´s do Saldo...", .F. )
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
	cSEDBseek:=GetLFRA()
	dbSelectArea("SE1")
	dbSetOrder(1)
	if SE1->(Dbseek(cSEDBseek))
		DbSelectArea(cAlias)
		aadd(aLista, {(cAlias)->TITULO})
	endif
	DbSelectArea(cAlias)
	U_TLTRNS(cSEDBseek)
	DbSelectArea(cAlias)
Return .T.


Static Function GetLFRA  // Função retorna String para Seek na SE1 order 1 com a RA Selecionada.
	Local cAlias    := "TREM"
	Local cRetSeek  := ''
	DbSelectArea(cAlias)
	(cAlias)->(DbGotop())
	Do While !(cAlias)->(Eof())
		If IsMark("OK", cMark)
			cRetSeek:=(xfilial("SE1")+(cAlias)->PREF+(cAlias)->TITULO+(cAlias)->PARC+(cAlias)->TIPO)
		EndIf
		(cAlias)->(dbSkip())
	EndDo
Return(cRetSeek)

Static Function cSQLDados()
	Local cQuery := ''
	cQuery := "Select SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_SALDO,  " + CRLF
	cQuery += "   SE1.E1_VALOR, SE1.E1_EMISSAO, SE1.E1_VENCTO, SE1.E1_NUMBOR, SE1.E1_CLIENTE, SE1.E1_TIPO, SA1.A1_LOJA, SA1.A1_NOME " + CRLF
	cQuery += "From " + RetSqlName("SE1") + " SE1 " + CRLF
	cQuery += "   Inner Join " + RetSqlName("SA1") + " SA1 On SA1.A1_COD = SE1.E1_CLIENTE And SA1.A1_LOJA = SE1.E1_LOJA  And LEFT(SA1.A1_FILIAL,2) = LEFT(SE1.E1_FILIAL,2) " + CRLF
	cQuery += " Where "
	cQuery += "   SE1.E1_TIPO ='RA ' " + CRLF
	cQuery += "   And SE1.E1_SALDO  >  0 " + CRLF    // RA INTEGRAL !    = SE1.E1_VALOR
	cQuery += "   And SE1.E1_FILIAL Between '" + MV_PAR01 + "' And '" + MV_PAR02 + "' " + CRLF
	cQuery += "   And SE1.E1_PREFIXO Between '" + MV_PAR03 + "' And '" + MV_PAR04 + "' " + CRLF
	cQuery += "   And SE1.E1_NUM Between '" + MV_PAR05 + "' And '" + MV_PAR06 + "' " + CRLF
	cQuery += "   And SE1.E1_TIPO Between '" + MV_PAR07 + "' And '" + MV_PAR08 + "' " + CRLF
	cQuery += "   And SE1.E1_EMISSAO Between '" + DTOS(MV_PAR09) + "' And '" + DTOS(MV_PAR10) + "' " + CRLF
	cQuery += "   And SE1.E1_VENCTO Between '" + DTOS(MV_PAR11) + "' And '" + DTOS(MV_PAR12) + "' " + CRLF
	cQuery += "   And SE1.E1_CLIENTE Between '" + MV_PAR13 + "' And '" + MV_PAR14 + "' " + CRLF
	cQuery += "   And SE1.D_E_L_E_T_ <> '*' " + CRLF
	cQuery += "   And SE1.E1_TIPO <> '   ' " + CRLF
	memowrit("C:\temp\queryenvlote.txt",cQuery)
Return cQuery

Static Function ValidPerg()
	Local aPerg := {}
	aadd(aPerg, {'01','Da Filial ?'	    ,''	,'','mv_ch01','C',TamSX3("E1_FILIAL")[1],0,,'G','','MV_PAR01','','','','','','','','','','','','','','SM0_01','S','','',''})
	aadd(aPerg, {'02','Ate Filial ?'    ,''	,'','mv_ch02','C',TamSX3("E1_FILIAL")[1],0,,'G','','MV_PAR02','','','','','','','','','','','','','','SM0_01','S','','',''})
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
	aadd(aPerg, {'13','Do Cliente?'    ,''	,'','mv_ch13','C',TamSX3("E1_CLIENTE")[1],0,,'G','','MV_PAR13','','','','','','','','','','','','','','SA1','S','','',''})
	aadd(aPerg, {'14','Ate o Cliente?' ,''	,'','mv_ch14','C',TamSX3("E1_CLIENTE")[1],0,,'G','','MV_PAR14','','','','','','','','','','','','','','SA1','S','','',''})
	U_SPEEDSX1(aPerg, cPerg)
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
	aAdd(aCamp, {"SALDO" , , "Saldo"       , X3Picture("E1_SALDO")   })
	aAdd(aCamp, {"EMISSA", , "Emissao"     , X3Picture("E1_EMISSAO") })
	aAdd(aCamp, {"VENC"  , , "Vencimento"  , X3Picture("E1_VENCTO")  })
	aAdd(aCamp, {"BORDER", , "Bordero"     , X3Picture("E1_NUMBOR")  })
	aAdd(aCamp, {"CLIENT", , "Cliente"     , X3Picture("E1_CLIENTE") })
	aAdd(aCamp, {"LOJA"  , , "Loja"        , X3Picture("A1_LOJA")    })
	aAdd(aCamp, {"NOMEC" , , "Nome Cliente", X3Picture("A1_NOME")    })

	aCores := {}
	aAdd(aCores, {"AllTrim(TREM->TIPO) == 'RA '" , "BR_VERDE" })
    /*
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S3'" , "BR_AZUL"    })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S5'" , "BR_VERDE"   })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S9'" , "BR_BRANCO"  })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S6'" , "BR_PINK"    })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S8'" , "BR_MARROM"  })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == ''  " , "BR_MARROM"  })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S2'" , "BR_VERMELHO"})
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S4'" , "BR_LARANJA" })
	aAdd(aCores, {"AllTrim(TREM->ITSSIT) == 'S10'", "BR_PRETO"   })
    */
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
	local nRecnoJA := TREM->(Recno())
	Local lJaMark:= .F.
	DbSelectArea("TREM")
	If nOpc == 1
		TREM->(dbGoTop())
		Do While !TREM->(Eof())
			if !(Empty(TREM->OK))
				lJaMark:= .T.
				nRecnoJA:=TREM->(Recno())
			endif
			TREM->(dbSkip())
		EndDo
		TREM->(DbGoto(nReg))
		if !lJaMark
			RecLock("TREM",.F.)
			TREM->OK := Iif(!IsMark("OK", cMark), cMark, "")
			MsUnlock()
		else
			if nReg <> nRecnoJA
				Alert("Somente é possivel escolher um RA por Vez para executar a transferência entre Clientes")
			else
				RecLock("TREM",.F.)
				TREM->OK := Iif(!IsMark("OK", cMark), cMark, "")
				MsUnlock()
			endif
		endif
	ElseIf nOpc == 2
	    /*
		TREM->(dbGoTop())
		Do While !TREM->(Eof())
			RecLock("TREM", .F.)
			TREM->OK := Iif(!IsMark("OK", cMark), cMark, "")
			MsUnlock()
			TREM->(dbSkip())
		EndDo
		*/
	EndIF
	TREM->(DbGoto(nReg))
	oMark:oBrowse:Refresh(.T.)
Return

Static Function SPEEDTFI(oTabela, cAlias)
	Local aFields := {}
	oTabela := FWTemporaryTable():New(cAlias, /*aFields*/)
	aAdd(aFields, {"OK"    , "C", 02                      , 0})
	aAdd(aFields, {"FILIAL", "C", TamSX3("E1_FILIAL")[1]  , 0})
	aAdd(aFields, {"PREF"  , "C", TamSX3("E1_PREFIXO")[1] , 0})
	aAdd(aFields, {"TITULO", "C", TamSX3("E1_NUM")[1]     , 0})
	aAdd(aFields, {"PARC"  , "C", TamSX3("E1_PARCELA")[1] , 0})
	aAdd(aFields, {"TIPO"  , "C", TamSX3("E1_TIPO")[1]    , 0})
	aAdd(aFields, {"VALOR" , "N", 17                      , 2})
	aAdd(aFields, {"SALDO" , "N", 17                      , 2})
	aAdd(aFields, {"EMISSA", "D", TamSX3("E1_EMISSAO")[1] , 0})
	aAdd(aFields, {"VENC"  , "D", TamSX3("E1_VENCTO")[1]  , 0})
	aAdd(aFields, {"BORDER", "C", TamSX3("E1_NUMBOR")[1]  , 0})
	aAdd(aFields, {"CLIENT", "C", TamSX3("E1_CLIENTE")[1] , 0})
	aAdd(aFields, {"LOJA"  , "C", TamSX3("A1_LOJA")[1]    , 0})
	aAdd(aFields, {"NOMEC" , "C", TamSX3("A1_NOME")[1]    , 0})
    /*
	aAdd(aFields, {"ITSSIT", "C", TamSX3("E1_ITSSIT")[1]  , 0})
	aAdd(aFields, {"NRDOC",  "C", TamSX3("YA1_NRDOC")[1]  , 0})
	aAdd(aFields, {"IDSPEED","C", TamSX3("E1_IDSPEED")[1] , 0})
	aAdd(aFields, {"PORTAD", "C", TamSX3("YA1_PORTAD")[1] , 0})
	aAdd(aFields, {"AGEDEP", "C", TamSX3("YA1_AGEDEP")[1] , 0})
	aAdd(aFields, {"CONTA",  "C", TamSX3("YA1_CONTA")[1]  , 0})
    */
	oTabela:SetFields(aFields)
	oTabela:AddIndex("01", {"FILIAL", "PREF", "TITULO", "PARC", "TIPO"} )
	oTabela:Create()
Return

User Function SPEEDSX1(aPerg, cPerg)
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


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³         ³ Autor ³                       ³ Data ³           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function TLTRNS(cBseek)
Local nVlrOrig:=0
Local lRet:=.T.
Private cCliDest   := space(TamSX3("A1_COD")[1])
Private cLjDest    := space(TamSX3("A1_LOJA")[1])
Private cNCli      := ''
Private nVlrDest   := 0
Private coSParc    := space(TamSX3("E1_PARCELA")[1])
Private cSCliori   := space(TamSX3("A1_COD")[1])
Private cSPre      := space(TamSX3("E1_PREFIXO")[1])
Private cSTipo     := space(TamSX3("E1_TIPO")[1])
Private cSTit      := space(TamSX3("E1_NUM")[1])
Private cSVlr      := 0

SetPrvt("oDlg1","oGrp1","oSVlr","oSCliori","oSParc","oSTipo","oSPre","oSTit","oGrp2","oSay7","oSay8")
SetPrvt("oSay10","oCliDest","oVlrDest","oLjDest","oBtn1","oBtn2")
dbSelectArea("SE1")
dbSetOrder(1)
	if (SE1->(Dbseek(cBseek)))
    nVlrOrig:=SE1->E1_SALDO // SE1->E1_VALOR
	else
   Alert("Não Encontrado na SE1 ->" + cBseek )
	lRet:=.F.
	endif
/*
oNCli:SetText( allttrim(SA1->A1_NOME))  // destino 
oSCliori:SetText(allttrim(SA1->A1_NOME))  // origem 
oSPre:SetText(E1->E1_PREFIXO)
oSTipo:SetText(E1->E1_TIPO)
oSTit:SetText(E1->E1_NUM)
oSVlr:SetText(E1->E1_VALOR)
*/

/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±± Definicao do Dialog e todos os seus componentes.                        ±±
Ù±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
	if lRet
	oDlg1      := MSDialog():New( 092,232,278,902,"Transferência de RA Entre Clientes # Leef ",,,.F.,,,,,,.T.,,,.T. )
	oGrp1      := TGroup():New( 000,004,064,152,"   Origem - RA ",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oSVlr      := TSay():New( 016,064,{||"Valor"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,084,008)
	oSCliori   := TSay():New( 036,008,{||"Cliente Origem"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,140,024)
	oSParc     := TSay():New( 007,063,{||"Parcela"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,085,008)
	oSTipo     := TSay():New( 027,008,{||"Tipo"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oSPre      := TSay():New( 017,008,{||"Prefixo"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
	oSTit      := TSay():New( 008,008,{||"Titulo"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
	oGrp2      := TGroup():New( 000,156,064,324," Destino RA ",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oSay7      := TSay():New( 008,160,{||"Cliente Destino"},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
	oSay8      := TSay():New( 036,160,{||"Valor"},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oNCli      := TSay():New( 020,160,{||"Nenhum cliente selecionado"},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,160,012)
	oSay10     := TSay():New( 008,280,{||"Lj:"},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,012,008)
	oCliDest   := TGet():New( 006,200,{|u| If(PCount()>0,cCliDest:=u,cCliDest)},oGrp2,050,008,X3Picture("A1_COD"),{||TrzCli(cCliDest,cLjDest)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA1","cCliDest",,)
	oLjDest    := TGet():New( 006,296,{|u| If(PCount()>0,cLjDest:=u,cLjDest)},oGrp2,024,008,X3Picture("A1_LOJA"),,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cLjDest",,)
	oVlrDest   := TGet():New( 036,200,{|u| If(PCount()>0,nVlrDest:=u,nVlrDest)},oGrp2,060,008,X3Picture("E1_VALOR"),{||tVlrRA(nVlrOrig)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nVlrDest",,)
	oBtn1      := TButton():New( 068,248,"Transferir",oDlg1,{|| Processa( {|| U_TRANSFRA(cBseek,nVlrDest,nVlrOrig,cCliDest,cLjDest)}, "Aguarde...", "Executando Transferencia de Valores de RA ...",.F.), oDlg1:End() },037,012,,,,.T.,,"",,,,.F. )
//	 Processa( {|| U_TRANSFRA(cBseek,nVlrDest,nVlrOrig,cCliDest,cLjDest) }, "Aguarde...", "Carregando definição dos campos...",.F.)
//	{|| U_TRANSFRA(cBseek,nVlrDest,nVlrOrig,cCliDest,cLjDest)},037,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 068,288,"Sair",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )

	oDlg1:Activate(,,,.T.,{|| .T.},,{||RAload(cBseek)} )
	endif
Return(lRet)


Static function TrzCli(_cCliDest,_cLjDest)
oNCli:SetText(alltrim(POSICIONE("SA1",1,xfilial("SA1")+_cCliDest+_cLjDest,"A1_NOME")))  // origem 
Return(.T.)

Static function tVlrRA(_nVlrOrig)
Local lRetv:=.T.
	if nVlrDest>_nVlrOrig
    	Alert("Valor Maior que a RA origem.")
		lRetv:=.F.
	endif
Return(lRetv)

Static Function RAload(cBseek)
default cBseek := ''
dbSelectArea("SE1")
dbSetOrder(1)
SE1->(Dbseek(cBseek))
oSCliori:SetText("Cliente Origem "+CRLF+alltrim(POSICIONE("SA1",1,xfilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA,"A1_NOME")))  // origem 
oSPre:SetText("Prefixo:" + SE1->E1_PREFIXO)
oSTipo:SetText("Tipo   :" + SE1->E1_TIPO)
oSTit:SetText("Titulo :" + SE1->E1_NUM)
oSVlr:SetText("Valor  :" + Transform( SE1->E1_SALDO,X3Picture("E1_SALDO")))
oSParc:SetText("Parcela:"+ SE1->E1_PARCELA)
return(.t.)

User Function TRANSFRA(cBseek,nVlrDestl,nVlrOrig,cCliDest,cLjDest)
Local lPassouOk:=.T.
local aXarea:=GetArea()
Private a1ArraySE1:={}
Private a2ArraySE1:={}
Private nValorRA
Private nVlrDestRA
SA1->(dbSetOrder(1))
if !(SA1->(Dbseek(xfilial("SA1")+cCliDest+cLjDest)))
    Alert("Cliente Destino Cod: "+cCliDest+" Loja "+cLjDest+", Não encontrado, Escolha outro cliente.")
	restarea(aXarea)
	return
endif
dbSelectArea("SE1")
dbSetOrder(1)
SE1->(Dbseek(cBseek))
nValorRA:=(nVlrOrig-nVlrDestl)
nVlrDestRA:=nVlrDestl
dbSelectArea("SE5")
dbSetOrder(7)
SE5->(Dbseek(cBseek+SE1->E1_CLIENTE+SE1->E1_LOJA))
ProcRegua(3)
lPassouOk:=lfFN070(cBseek,@a1ArraySE1,@a2ArraySE1,nVlrDestl,nValorRA,cCliDest,cLjDest)   // BAIXA DA RA PRINCIPAL.
	if lPassouOk
 		// Verifica se valor a destinar é igual ao valor inteiro da RA Origem (gera 1 RA só), caso naõ seja vai gerar 2 RA´s.
		lPassouOk:=LFfn040(a1ArraySE1,a2ArraySE1)
		if lPassouOk
		   	// TRasnsferencia e Efeitivação da Transferência
		endif
	EndIF
restarea(aXarea)
Return

Static Function LFfn070(cBseek,a1ArraySE1,a2ArraySE1,nVlrDestl,nValorRA,cCliDest,cLjDest)
	Local aBaixa := {}
	Local lRet070 := .T. 
	Private lMsErroAuto:= .F.
	conout("----- Baixa de Titulo --- LFfn070")
	aBaixa := {;
	    {"E1_PREFIXO"   ,SE1->E1_PREFIXO ,Nil },;
		{"E1_NUM"       ,SE1->E1_NUM      ,Nil },;
		{"E1_TIPO"      ,SE1->E1_TIPO     ,Nil },;
		{"E1_CLIENTE"   ,SE1->E1_CLIENTE  ,Nil },;
		{"E1_LOJA"      ,SE1->E1_LOJA     ,Nil },;
		{"E1_NATUREZ"   ,SE1->E1_NATUREZ  ,Nil },;
		{"E1_PARCELA"   ,SE1->E1_PARCELA  ,Nil },;
		{"AUTMOTBX"     ,"NORMAL",Nil },;
		{"CBANCO"       ,SE5->E5_BANCO ,Nil },;
		{"CAGENCIA"     ,SE5->E5_AGENCIA ,Nil },;
		{"CCONTA"       ,SE5->E5_CONTA ,Nil },;
		{"AUTDTBAIXA"   ,dDataBase ,Nil },;
		{"AUTDTCREDITO" ,dDataBase ,Nil },;
		{"AUTHIST"      ,"VlrRec.TR-> "+cCliDest+"/"+cLjDest+", "+alltrim(transform(nVlrDestl,'@E 999,999,999.99')),Nil},;
		{"AUTJUROS"     ,0 ,Nil,.T.}}
	if SE1->E1_SALDO <> nVlrDestl
	    lexit:=.t.
		nParc_RA1:=SOMA1(SE1->E1_PARCELA)
		nParc_RA2:=SOMA1(nParc_RA1)
		nRecnoSe1:=SE1->(RECNO())
		xAlia:=getarea()
		whil lexit
			dbSelectArea("SE1")
			dbSetOrder(1)
			if !(SE1->(Dbseek(xfilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+nParc_RA1+SE1->E1_TIPO)))
				dbSelectArea("SE1")
				dbSetOrder(1)
				if !(SE1->(Dbseek(xfilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+nParc_RA2+SE1->E1_TIPO)))
					lexit:=.f.
				else	
					nParc_RA2:=SOMA1(nParc_RA2)
				endif
			else
				nParc_RA1:=SOMA1(nParc_RA1)
				nParc_RA2:=SOMA1(nParc_RA1)
		    endif
			SE1->(DbGoto(nRecnoSe1))
		enddo
		restarea(xAlia)
		a1ArraySE1 := {; 
		{ "E1_PREFIXO"  , SE1->E1_PREFIXO   , NIL },;
  		{ "E1_NUM"      , SE1->E1_NUM       , NIL },;
  		{ "E1_PARCELA"  , nParc_RA1 , NIL },;
		{ "E1_TIPO"     , SE1->E1_TIPO      , NIL },;
		{ "E1_NATUREZ"  , SE1->E1_NATUREZ   , NIL },;
		{ "E1_CLIENTE"  , SE1->E1_CLIENTE   , NIL },;
		{ "E1_LOJA"     , SE1->E1_LOJA      , NIL },;
		{ "E1_EMISSAO"  , dDataBase		, NIL },;
		{ "E1_VENCTO"   , dDataBase		, NIL },;
		{ "E1_VENCREA"  , dDataBase		, NIL },;
		{ "CBCOAUTO"    , SE5->E5_BANCO     , NIL },;
		{ "CAGEAUTO"    , SE5->E5_AGENCIA   , NIL },;
		{ "CCTAAUTO"    , SE5->E5_CONTA     , NIL },;
		{ "E1_VALOR"    , nValorRA          , NIL }}    
		a2ArraySE1 := {; 
		{ "E1_PREFIXO"  , SE1->E1_PREFIXO   , NIL },;
  		{ "E1_NUM"      , SE1->E1_NUM       , NIL },;
  		{ "E1_PARCELA"  , nParc_RA2 , NIL },;
		{ "E1_TIPO"     , SE1->E1_TIPO      , NIL },;
		{ "E1_NATUREZ"  , SE1->E1_NATUREZ   , NIL },;
		{ "E1_CLIENTE"  , cCliDest   , NIL },;
		{ "E1_LOJA"     , cLjDest      , NIL },;
		{ "E1_EMISSAO"  , dDataBase		, NIL },;
		{ "E1_VENCTO"   , dDataBase		, NIL },;
		{ "E1_VENCREA"  , dDataBase		, NIL },;
		{ "E1_HIST"     , "Transf.RA Recebida.", NIL },;
		{ "CBCOAUTO"    , SE5->E5_BANCO     , NIL },;
		{ "CAGEAUTO"    , SE5->E5_AGENCIA   , NIL },;
		{ "CCTAAUTO"    , SE5->E5_CONTA     , NIL },;
		{ "E1_VALOR"    , nVlrDestl         , NIL }}    
else
	    lexit:=.t.
		nParc_RA1:=SOMA1(SE1->E1_PARCELA)
		nRecnoSe1:=SE1->(RECNO())
		xAlia:=getarea()
		whil lexit
			dbSelectArea("SE1")
			dbSetOrder(1)
			if !(SE1->(Dbseek(xfilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+nParc_RA1+SE1->E1_TIPO)))
				lexit:=.f.
			else
				nParc_RA1:=SOMA1(nParc_RA1)
		    endif
			SE1->(DbGoto(nRecnoSe1))
		enddo
		restarea(xAlia)

		a1ArraySE1 := { ;
		{ "E1_PREFIXO"  , SE1->E1_PREFIXO   , NIL },;
  		{ "E1_NUM"      , SE1->E1_NUM       , NIL },;
  		{ "E1_PARCELA"  , nParc_RA1 , NIL },;
		{ "E1_TIPO"     , SE1->E1_TIPO      , NIL },;
		{ "E1_NATUREZ"  , SE1->E1_NATUREZ   , NIL },;
		{ "E1_CLIENTE"  , cCliDest   , NIL },;
		{ "E1_LOJA"     , cLjDest      , NIL },;
		{ "E1_EMISSAO"  , dDataBase		, NIL },;
		{ "E1_VENCTO"   , dDataBase		, NIL },;
		{ "E1_VENCREA"  , dDataBase		, NIL },;
		{ "CBCOAUTO"    , SE5->E5_BANCO     , NIL },;
		{ "CAGEAUTO"    , SE5->E5_AGENCIA   , NIL },;
		{ "CCTAAUTO"    , SE5->E5_CONTA     , NIL },;
		{ "E1_VALOR"    , SE1->E1_SALDO     , NIL }}    
endif
	IncProc("Executando Baixa da RA "+ SE1->E1_NUM + " / " + SE1->E1_PREFIXO  ) 
Begin Transaction
	MSExecAuto({|x,y,b,a| Fina070(x,y,b,a)},aBaixa,3,.F.,5) //3 - Baixa de Título, 5 - Cancelamento de baixa, 6 - Exclusão de Baixa.
	If lMsErroAuto
		MostraErro()
		lRet070 :=.F.
        DisarmTransaction()
	Else
	    conout("BAIXADO COM SUCESSO!" + E1_NUM)
	Endif
End Transaction
Return(lRet070)

static Function LFfn040(a1SE1INC,a2SE1INC)
	Local   lRet040 :=.T.
	PRIVATE lMsErroAuto := .F.
	Conout("----Inicio da Rotina Automatica!------ LFfn040() - FINA040")
	/*
	aArray := { { "E1_PREFIXO"  , "AUT"             , NIL },;
  		{ "E1_NUM"      , "000004"          , NIL },;
		{ "E1_TIPO"     , "RA"              , NIL },;
		{ "E1_NATUREZ"  ,           , NIL },;
		{ "E1_CLIENTE"  , "000001"          , NIL },;
		{ "E1_LOJA"     , "01"              , NIL },;
		{ "E1_EMISSAO"  , CtoD("06/07/2018"), NIL },;
		{ "E1_VENCTO"   , CtoD("06/07/2018"), NIL },;
		{ "E1_VENCREA"  , CtoD("06/07/2018"), NIL },;
		{ "CBCOAUTO"    , aABanco[1,1]             , NIL },;
		{ "CAGEAUTO"    , aABanco[1,2]            , NIL },;
		{ "CCTAAUTO"    , aABanco[1,3]           , NIL },;
		{ "E1_VALOR"    , 600               , NIL }}
	*/	
	IncProc("Executando Inclusao da RA - 1  - R$ "+ transform(nValorRA,"@E 9,999,999.99"))
	MsExecAuto( { |x,y| FINA040(x,y)} , a1SE1INC, 3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
	If lMsErroAuto
		MostraErro()
		lRet040 :=.F.
	Else
		Conout("Título incluído com sucesso!")
	Endif
	if len(a2SE1INC)>0
		IncProc("Executando Inclusao da RA - 2  - R$ "+ transform(nVlrDestRA,"@E 9,999,999.99"))
		MsExecAuto( { |x,y| FINA040(x,y)} , a2SE1INC, 3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
		If lMsErroAuto
			MostraErro()
			lRet040 :=.F.
		Else
			Conout("Título incluído com sucesso!")
			cBSeek:=(xfilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)
			dbSelectArea("SE1")
			dbSetOrder(1)
			If SE1->( dbSeek(cBseek ))
//				U_F620AUTO(SE1->(recno()))
//				if LFfn620(cBseek,cCliDest,cLjDest)
//					cNumSol:=SE6->E6_NUMSOL
//					LFfn630(cNumSol)
//				endif

			endif

		Endif
	endif
Return(lRet040)

/*
User Function F620AUTO(nSE1Recno)
	LOCAL nRecSe1   := nSE1Recno   //Recno do titulo Principal
	LOCAL cfilDest  := xFilial("SE1") //Filial de Destino
	LOCAL cHist     := "Teste Transferência"    //Histórico da transferência
	LOCAL lAprov    := .T.  //Executa aprovação da transferência automaticamente
	LOCAL lMsgErro  := .T.  //Apresenta mensagem de erro "Mostraerro( )".
	PRIVATE lMsErroAuto := .F.
	Fa620Auto(nRecSe1,cfilDest,cHist, lAprov, lMsgErro)
	If lMsErroAuto
		MostraErro( )
	Else
		Alert("Título transferido com sucesso!")
	Endif
Return

Static function LFfn620(_cBseek,_cCliDest,_cLjDest)
	Local aCab := {}
	Local lRetTR := .T.
	Private lMsErroAuto := .F.
	dbSelectArea("SE1")
	dbSetOrder(1)
	If SE1->( dbSeek(cBseek ))
		aadd(aCab, {"E6_FILDEB",xFilial("SE1")})
		aadd(aCab, {"E6_CLIENTE",_cCliDest})
		aadd(aCab, {"E6_LOJA",_cLjDest})
		aadd(aCab, {"AUTHISTDEB","Transferência Via LeefTransfer-RA"})
		//Inclusao de Solicitação de transferencia
		MSExecAuto({|a, b| FINA620(a,b)}, aCab,3)
		If lMsErroAuto
			mostraerro()
			lRetTR := .F.
		Else
			Conout("Processo realizado com sucesso.")
		EndIf
	Else
		Conout("Titulo não encontrado.")
	EndIf
Return(lRetTR)



Static Function LFfn630(cNumSol)
	Local aSolict := {}
	Local cChave  := xFilial("SE1")+cNumSol
	Local lMsErroAuto := .F.
	Local lRet := .F.
	DbSelectArea("SE6")
	DbSetOrder(3)
	DbGoTop()
	If  SE6->(DbSeek(cChave,.T.))
		aSolict :=  {{"E6_NUMSOL" ,cNumSol ,Nil}}
		MSExecAuto({|x,y| Fina630(x,y)},aSolict,3)
		If  lMsErroAuto
			MostraErro()
		Else
			Conout("OK - Efitiva a Transferencia")
			lRet:=.T.
		Endif
	Else
		Conout("Registro não encontrado")
	EndIf
Return(lRet)
*/



