//Bibliotecas
#INCLUDE "Protheus.ch"
#INCLUDE "TopConn.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"

//Constantes
#DEFINE ENTER	  Chr(13)+Chr(10)
#DEFINE IMP_SPOOL 2
#DEFINE VBOX      080
#DEFINE VSPACE    008
#DEFINE HSPACE    010
#DEFINE SAYVSPACE 008
#DEFINE SAYHSPACE 008
#DEFINE HMARGEM   030
#DEFINE VMARGEM   030

/*/{Protheus.doc} xRelat
Relatório - Relatorio                     
@author zReport
@since 09/08/2018
@version 1.0
@example
u_xRelat()
@obs Função gerada pelo zReport()
/*/

User Function DWRFAT05()
	Local aArea   	:= GetArea()
	Local lAdjustToLegacy := .F. // Inibe legado de resolução com a TMSPrinter
	Local oCanhoto	:= FWMSPrinter():New("Canhotos", IMP_PDF, lAdjustToLegacy, /*cPathInServer*/, .T.)
	Local nHRes  	:= 0
	Local nVRes  	:= 0
	Local nDevice
	Local oSetup	
	Private cPerg	:= PADR("DWRFAT05",LEN(SX1->X1_GRUPO))
	Private oFont09	:= TFont():New("Times New Roman",07,07,,.F.,,,,.T.,.F.)
	Private oFont09N:= TFont():New("Times New Roman",07,07,,.T.,,,,.T.,.F.)
	Private oFont10	:= TFont():New("Times New Roman",08,08,,.F.,,,,.T.,.F.)
	Private oFont10N:= TFont():New("Times New Roman",08,08,,.T.,,,,.T.,.F.)
	Private oFont09	:= TFont():New("Times New Roman",09,09,,.F.,,,,.T.,.F.)
	Private oFont09N:= TFont():New("Times New Roman",09,09,,.T.,,,,.T.,.F.)	
	Private oFont10	:= TFont():New("Times New Roman",10,10,,.F.,,,,.T.,.F.)
	Private oFont10N:= TFont():New("Times New Roman",10,10,,.T.,,,,.T.,.F.)
	Private oFont12	:= TFont():New("Times New Roman",12,12,,.F.,,,,.T.,.F.)
	Private oFont12N:= TFont():New("Times New Roman",12,12,,.T.,,,,.T.,.F.)	

	ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	EndIf


	// ----------------------------------------------
	// Cria e exibe tela de Setup Customizavel
	// OBS: Utilizar include "FWPrintSetup.ch"
	// ----------------------------------------------
	nFlags := PD_ISTOTVSPRINTER+ PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	oSetup := FWPrintSetup():New(nFlags, "Canhotos")

	// ----------------------------------------------
	// Define saida
	// ----------------------------------------------
	oSetup:SetPropert(PD_PRINTTYPE, 2) // 1=Spool / 2=PDF
	oSetup:SetPropert(PD_MARGIN, {70,70,70,70})
	oSetup:SetPropert(PD_PAPERSIZE, DMPAPER_A4)

	// ----------------------------------------------
	// Pressionado botão OK na tela de Setup
	// ----------------------------------------------
	If oCanhoto:lInJob .Or. oSetup:Activate() == PD_OK // PD_OK =1
		// ----------------------------------------------
		// Ordem obrigatória de definição de parametros
		// ----------------------------------------------
		oCanhoto:SetResolution(78) // Tamanho estipulado para a Danfe - 78
		oCanhoto:SetPortrait()
		oCanhoto:SetPaperSize(DMPAPER_A4)
		oCanhoto:SetMargin(60,60,60,60)
		// ----------------------------------------------
		// Define saida de impressão
		// ----------------------------------------------
		If oSetup:GetProperty(PD_PRINTTYPE) == 1
			oCanhoto:nDevice := IMP_SPOOL
			// ----------------------------------------------
			// Salva impressora selecionada
			// ----------------------------------------------
			WriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
		ElseIf oSetup:GetProperty(PD_PRINTTYPE) == 2
			oCanhoto:nDevice := IMP_PDF
			// ----------------------------------------------
			// Define para salvar o PDF
			// ----------------------------------------------
			oCanhoto:cPathPDF := oSetup:aOptions[PD_VALUETYPE]
		EndIf
	Else
		Alert("Impressão cancelada.")
		Return
	Endif

	Private PixelX := oCanhoto:nLogPixelX()
	Private PixelY := oCanhoto:nLogPixelY()

	// Execução via thread de smartclient
	RptStatus({|lEnd| Imprime(@oCanhoto,@lEnd)},"Imprimindo Canhotos...")

	oCanhoto:Preview() //Visualiza antes de imprimir

	FreeObj(oCanhoto)
	oCanhoto := Nil
	RestArea(aArea)

Return

Static Function Imprime(oCanhoto, lEnd)

	Local cQry 		:= ""
	Local cQryCount := ""
	Local cAliasTMP := GetNextAlias()
	Local nLin		:= 000
	Local nBoxV		:= 000
	Local nBoxH 	:= 000
	Local nBoxB		:= 000
	Local nBoxR		:= 000
	Local nPage		:= 0
	Local nPageTot	:= 0
	Local aPagina	:= {}
	Local nPosPage	:= 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializacao do objeto grafico                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oCanhoto == Nil
		lPreview	:= .T.
		oCanhoto	:= FWMSPrinter():New("CANHOTO", IMP_SPOOL)
		oCanhoto:SetPortrait()
		oCanhoto:Setup()
	EndIf

	cQry := " "
	cQry += " SELECT F2_DOC, F2_SERIE, F2_VEND1, F2_CLIENTE, F2_EMISSAO, F2_VOLUME1, F2_NOMECLI, A1_TEL, DAK_ROTEIR, DA4_NOME, DA3_DESC, DA3_PLACA, DAU_NOME, E4_DESCRI " + ENTER
	cQry += " FROM " + RetSQLTab("SF2") + " LEFT JOIN " + RetSQLTab("DAI") + " ON DAI_FILIAL = F2_FILIAL " + ENTER
	cQry += "																  AND DAI_NFISCA = F2_DOC " + ENTER
	cQry += "																  AND DAI_SERIE = F2_SERIE " + ENTER
	cQry += "																  AND DAI_ROTEIR = F2_VEND1 " + ENTER
	cQry += "								LEFT JOIN " + RetSQLTab("DAK") + " ON DAK_FILIAL = DAI_FILIAL " + ENTER
	cQry += "																  AND DAK_COD = DAI_COD " + ENTER
	cQry += "																  AND DAK_SEQCAR = DAI_SEQCAR " + ENTER
	cQry += "								LEFT JOIN " + RetSQLTab("DA4") + " ON DA4_FILIAL = DAK_FILIAL " + ENTER
	cQry += "																  AND DA4_COD = DAK_MOTORI " + ENTER	
	cQry += "								LEFT JOIN " + RetSQLTab("DA3") + " ON DA3_FILIAL = DAK_FILIAL " + ENTER
	cQry += "																  AND DA3_COD = DAK_CAMINH " + ENTER
	cQry += "								LEFT JOIN " + RetSQLTab("SA1") + " ON A1_COD = F2_CLIENTE " + ENTER
	cQry += "																  AND A1_LOJA = F2_LOJA " + ENTER
	cQry += "								LEFT JOIN " + RetSQLTab("DAU") + " ON DAU_FILIAL = DAK_FILIAL " + ENTER
	cQry += "																  AND DAU_COD = DAK_AJUDA1 " + ENTER
	cQry += "																  AND DAU.D_E_L_E_T_ = '' " + ENTER		
	cQry += "								LEFT JOIN " + RetSQLTab("SE4") + " ON F2_COND = E4_CODIGO " + ENTER			
	cQry += " WHERE SF2.D_E_L_E_T_ = '' AND DAI.D_E_L_E_T_ = '' " + ENTER 
	cQry += "   AND DAK.D_E_L_E_T_ = '' AND DA4.D_E_L_E_T_ = '' " + ENTER
	cQry += "   AND DA3.D_E_L_E_T_ = '' AND SA1.D_E_L_E_T_ = '' " + ENTER
	cQry += "   AND SE4.D_E_L_E_T_ = '' " + ENTER	
	If !Empty(mv_par01) .OR. !Empty(mv_par02)
		cQry += "   AND DAK_MOTORI BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' " + ENTER
	EndIf
	If !Empty(mv_par03) .OR. !Empty(mv_par04)
		cQry += "   AND F2_EMISSAO BETWEEN '" + DToS(mv_par03) + "' AND '" + DToS(mv_par04) + "' " + ENTER
	EndIf	
	If !Empty(mv_par05) .OR. !Empty(mv_par06)
		cQry += "   AND F2_DOC BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' " + ENTER
	EndIf
	If !Empty(mv_par07) .OR. !Empty(mv_par08)
		cQry += "   AND F2_SERIE BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' " + ENTER
	EndIf
	If !Empty(mv_par09)
		cQry += "   AND F2_VEND1 IN " + FORMATIN(mv_par09, ";") + " " + ENTER
	EndIf
	
	//20181004 - Para obter o número de páginas
	cQryCount := " SELECT DA3_DESC, DA3_PLACA, COUNT(F2_DOC) QTD FROM ( "	
	cQryCount += cQry
	cQryCount += " ) A "
	cQryCount += " GROUP BY DA3_DESC, DA3_PLACA "
	aPagina	:= U_Qry2Array (cQryCount)
	
	cQry += " ORDER BY F2_DOC, F2_SERIE "
	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAliasTMP, .F., .T. )
	(cAliasTMP)->(DbGoTop())	

	cQry := StrTran(cQry, " ORDER BY F2_DOC, F2_SERIE ", " ")
		
	While !(cAliasTMP)->(EOF())
		
		oCanhoto:StartPage()
		nLin 	:= 000
		nBoxV	:= 030
		nBoxH 	:= 000
		nBoxB	:= 040
		nBoxR	:= 600	
		nPage	:= 1
		
		nPosPage  := aScan(aPagina, {|x| x[2] == (cAliasTMP)->DA3_PLACA})
		nPageTot  := Ceiling((aPagina[nPosPage][3] / 13))
		If nPageTot == 0
			nPageTot := 1
		EndIf
		
		cCaminhao	:= (cAliasTMP)->DA3_DESC
		cPlaca		:= (cAliasTMP)->DA3_PLACA
		
		cQryRota:= " SELECT DISTINCT F2_VEND1 FROM (
		cQryRota+= cQry
		cQryRota+= " ) A "
		cQryRota+= " WHERE DA3_PLACA = '" + (cAliasTMP)->DA3_PLACA + "' "
		aRotas	:= {}
		aRotas	:= U_Qry2Array (cQryRota)
		cRotas	:= ""
		For i := 1 to Len(aRotas)
			cRotas += AllTrim(aRotas[i][1])
			If i < len(aRotas)
				cRotas += ", "
			EndIf		
		Next i		
		
		oCanhoto:Say(nLin, 002, "MOTORISTA: " + (cAliasTMP)->DA4_NOME, oFont12N)
		oCanhoto:Say(nLin, 275, "CAMINHÃO: " + (cAliasTMP)->DA3_DESC, oFont12N)
		oCanhoto:Say(nLin, 510, "DATA: " + DToC(SToD((cAliasTMP)->F2_EMISSAO)), oFont12N)
		nLin += 10
		oCanhoto:Say(nLin, 002, "AJUDANTE: " + (cAliasTMP)->DAU_NOME, oFont12N)
		oCanhoto:Say(nLin, 275, "PLACA: " + (cAliasTMP)->DA3_PLACA, oFont12N)
		oCanhoto:Say(nLin, 510, "PÁGINA: " + CValToChar(nPage) + " / " + CValToChar(nPageTot), oFont12N)
		nLin += 10
		oCanhoto:Say(nLin, 002, "ROTAS: " + cRotas, oFont12N)
		nLin += 10
		
		While !(cAliasTMP)->(Eof()) .AND. cCaminhao == (cAliasTMP)->DA3_DESC .AND. cPlaca == (cAliasTMP)->DA3_PLACA	

			If nLin > 850
				oCanhoto:StartPage()
				nPage++
				nLin  := 000
				nLin  += 10
				oCanhoto:Say(nLin, 002, "ROTAS: " + cRotas, oFont12N)
				oCanhoto:Say(nLin, 510, "PÁGINA: " + CValToChar(nPage) + " / " + CValToChar(nPageTot), oFont12N)
				nLin  += 20
				nBoxV := 030
				nBoxH := 000
				nBoxB := 040
				nBoxR := 600				
			EndIf

			oCanhoto:Box(nBoxV,nBoxH,nBoxB,nBoxR)
			nBoxV += 9
			nBoxB += 40
			oCanhoto:Box(nBoxV,nBoxH,nBoxB,nBoxR)
			nBoxR := 100
			oCanhoto:Box(nBoxV,nBoxH,nBoxB,nBoxR)
			nBoxR := 600 
			nBoxH += 500	
			oCanhoto:Box(nBoxV,nBoxH,nBoxB,nBoxR)

			nBoxV += 58
			nBoxH := 000
			nBoxB += 27
			
			nLin += 7
			oCanhoto:Say(nLin, 002, "RECEBEMOS DE DIWIBOM DISTRIBUIDORA DE PRODUTOS ALIMENTICIOS LTDA OS PRODUTOS CONSTANTES DA NOTA FISCAL INDICADA AO LADO", oFont09)
			oCanhoto:Say(nLin, 542, "NF-e", oFont10N)
			nLin += 10
			oCanhoto:Say(nLin, 002, "DATA DE RECEBIMENTO", oFont09N)
			oCanhoto:Say(nLin, 510, "N. " + (cAliasTMP)->F2_DOC, oFont10)
			//oCanhoto:Say(nLin, 505, "N. " + (cAliasTMP)->F2_DOC + " - SÉRIE " + (cAliasTMP)->F2_SERIE, oFont10) //20181004
			oCanhoto:Say(nLin, 102, "IDENTIFICAÇÃO E ASSINATURA DO RECEBEDOR", oFont09N)
			oCanhoto:Say(nLin, 300, "(" + (cAliasTMP)->F2_CLIENTE + ") " + SubStr((cAliasTMP)->F2_NOMECLI,1,33), oFont10) //20181004
			nLin += 10
			oCanhoto:Say(nLin, 510, "SÉRIE "+(cAliasTMP)->F2_SERIE, oFont10)
			oCanhoto:Say(nLin, 412, "PGTO: " + (cAliasTMP)->E4_DESCRI, oFont09) //20181004	
			nLin += 40

			(cAliasTMP)->(DbSkip())
		End
	End
	(cAliasTMP)->(DbCloseArea())

Return(.T.)

Static Function ValidPerg()
	local _aArea  := GetArea ()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0

	_aRegs = {}
	//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG   HELP   PICTURE
	AADD(_aRegs,{cPerg, "01", "Motorista de:			", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA4",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "02", "Motorista até:			", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",           "mv_par02", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "DA4",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "03", "Data de:					", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",           "mv_par03", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   ""   ,   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "04", "Data até:				", "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",           "mv_par04", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   ""   ,   "S",   "",	   "",    ""            })	
	AADD(_aRegs,{cPerg, "05", "Nota Fiscal de:			", "",    "",    "mv_ch5", "C", 09, 0,  0,     "G", "",           "mv_par05", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SF2",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "06", "Nota Fiscal até:	        ", "",    "",    "mv_ch6", "C", 09, 0,  0,     "G", "",           "mv_par06", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SF2",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "07", "Série de:                ", "",    "",    "mv_ch7", "C", 02, 0,  0,     "G", "",           "mv_par07", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "08", "Série até:               ", "",    "",    "mv_ch8", "C", 02, 0,  0,     "G", "",           "mv_par08", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "09", "Rotas:					", "",    "",    "mv_ch9", "C", 50, 0,  0,     "G", "",           "mv_par09", "",                "",                 "",                 "",   "",   "",                "",                	"",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",      "S",   "",	   "",    ""            })

	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelps = {}
	//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	//AADD (_aHelps, {"01", {"                                        ", "                                        ", "                                        "}})

	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg + _aRegs [_i, 2])
			RecLock("SX1", .T.)
		Else
			RecLock("SX1", .F.)
		Endif
		For _j := 1 to FCount ()
			// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
				FieldPut(_j, _aRegs [_i, _j])
			Endif
		Next
		MsUnlock()
	Next

	// Deleta do SX1 as perguntas que nao constam em _aRegs
	DbSeek (cPerg, .T.)
	do while ! eof () .and. x1_grupo == cPerg
		if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			reclock("SX1", .F.)
			dbdelete()
			msunlock()
		endif
		dbskip()
	enddo

	// Gera helps das perguntas
	For _i := 1 to Len (_aHelps)
		PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
	Next

	Restarea(_aArea)

Return