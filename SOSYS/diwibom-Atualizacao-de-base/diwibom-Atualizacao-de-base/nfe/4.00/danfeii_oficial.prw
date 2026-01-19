#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"

#DEFINE IMP_SPOOL 2

#DEFINE VBOX       080
#DEFINE VSPACE     008
#DEFINE HSPACE     010
#DEFINE SAYVSPACE  008
#DEFINE SAYHSPACE  008
#DEFINE HMARGEM    030
#DEFINE VMARGEM    030
#DEFINE MAXITEM    024//022                                                // Máximo de produtos para a primeira página
#DEFINE MAXITEMP2  050//040//estava 49                                     // Máximo de produtos para a pagina 2 em diante
#DEFINE MAXITEMP3  025                                                // Máximo de produtos para a pagina 2 em diante (caso utilize a opção de impressao em verso) - Tratamento implementado para atender a legislacao que determina que a segunda pagina de ocupar 50%.
#DEFINE MAXITEMC   028		                                          // Máxima de caracteres por linha de produtos/serviços
#DEFINE MAXMENLIN  100 																//- 120 20220222 Davidson | 80-20191205 - solicitado pelo Diogo
#DEFINE MAXMSG     013                                                // Máximo de dados adicionais por página
#DEFINE MAXVALORC  009                                                // Máximo de caracteres por linha de valores numéricos

//#DEFINE MAXCODPRD  050 Não implementado										  // Máximo de caracteres do codigo de produtos/servicos conforme o tamanho do quadro "Cod. prod"
#DEFINE MAXITEMP2F 069//estava 69                                     // Máximo de produtos para a página 2 em diante quando a página não possui informações complementares

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PrtNfeSef ³ Autor ³ Eduardo Riera         ³ Data ³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rdmake de exemplo para impressão da DANFE no formato Retrato³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function PrtNfeSef(cIdEnt, cVal1		, cVal2		, oDanfe,;
		oSetup, cFilePrint	, lIsLoja	, nTipo	)

	Local aArea      := GetArea()
	Local lExistNfe  := .F.
	Local lPergunte  := .T.
	Local lRet       := .T.
	local lVerPerg   := .T.

	Default lIsLoja  := .F. //indica se foi chamado de alguma rotina do SIGALOJA
	Default nTipo    := 0

	Private nConsNeg := 0.4 // Constante para concertar o cálculo retornado pelo GetTextWidth para fontes em negrito.
	Private nConsTex := 0.5 // Constante para concertar o cálculo retornado pelo GetTextWidth.
	private oRetNF

	If nTipo <> 1
		oDanfe:SetResolution(78) //Tamanho estipulado para a Danfe
		oDanfe:SetPortrait()
		oDanfe:SetPaperSize(0,330,216) //20220218 -Davidson DWT
		oDanfe:setMargin(80,80,80,120) // nLeft nTop nRight  nBottom
		oDanfe:lServer := oSetup:GetProperty(PD_DESTINATION)==AMB_SERVER

		// ----------------------------------------------
		// Define saida de impressão
		// ----------------------------------------------
		If oSetup:GetProperty(PD_PRINTTYPE) == IMP_SPOOL
			oDanfe:nDevice := IMP_SPOOL
			// ----------------------------------------------
			// Salva impressora selecionada
			// ----------------------------------------------
			fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
			oDanfe:cPrinter := oSetup:aOptions[PD_VALUETYPE]
		ElseIf oSetup:GetProperty(PD_PRINTTYPE) == IMP_PDF
			oDanfe:nDevice := IMP_PDF
			// ----------------------------------------------
			// Define para salvar o PDF
			// ----------------------------------------------
			oDanfe:cPathPDF := oSetup:aOptions[PD_VALUETYPE]
		Endif

		Private PixelX := odanfe:nLogPixelX()
		Private PixelY := odanfe:nLogPixelY()

		If lIsLoja
			MV_PAR01 := SF2->F2_DOC
			MV_PAR02 := SF2->F2_DOC
			MV_PAR03 := SF2->F2_SERIE
			MV_PAR04 := 2	//[Operacao] NF de Saida
			MV_PAR05 := 1	//[Frente e Verso] Sim
			MV_PAR06 := 2	//[DANFE simplificado] Nao
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//³                        Agroindustria                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FindFunction("OGXUtlOrig") //Encontra a função
				If OGXUtlOrig() // Retorna se tem integração com Agro/originação modulo 67
					If FindFunction("AGRXPERG")
						lVerPerg := AGRXPERG()
					EndIf
				EndIf
			Endif

			If lVerPerg
				lPergunte := Pergunte("NFSIGW",.T.)

				// Alguns usuário está vindo a série no parametro sem os espaços, tamanho do campo é 3
				MV_PAR03 := LEFT(MV_PAR03+"   ",3)

			EndIf
		EndIf

		If lPergunte
			RPTStatus( {|lEnd| DANFEProc(@oDanfe, @lEnd, cIDEnt, Nil, Nil, @lExistNFe, lIsLoja)}, "Imprimindo DANFE..." )
		EndIf

		If lExistNFe
			oDanfe:Preview()//Visualiza antes de imprimir
		Else
			If !lIsLoja
				Aviso("DANFE","Nenhuma NF-e a ser impressa nos parametros utilizados.",{"OK"},3)
			EndIf
		EndIf

	ElseIf nTipo == 1
		MV_PAR01 := SF2->F2_DOC
		MV_PAR02 := SF2->F2_DOC
		MV_PAR03 := SF2->F2_SERIE
		MV_PAR04 := 2	//[Operacao] NF de Saida
		MV_PAR05 := 1	//[Frente e Verso] Sim
		MV_PAR06 := 1	//[DANFE simplificado] Sim

		If lPergunte
			RPTStatus( {|lEnd| DANFEProc(@oDanfe, @lEnd, cIDEnt, Nil, Nil, @lExistNFe, lIsLoja, nTipo)}, "Imprimindo DANFE..." )
		EndIf
	EndIf

	//-----------------------------------------------------------------------------------------------------
	//Se SIGALOJA, o objeto oDANFE é destruido onde foi instanciado e retorna se houve impressao do DANFE
	//-----------------------------------------------------------------------------------------------------
	If lIsLoja
		lRet := lExistNFe
	Else
		FreeObj(oDANFE)
		oDANFE := Nil
	EndIf

	RestArea(aArea)

Return lRet


/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³Programa  ³DANFEProc ³ Autor ³ Eduardo Riera         ³ Data ³16.11.2006³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Rdmake de exemplo para impressão da DANFE no formato Retrato³±±
	±±³          ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³Nenhum                                                      ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Parametros³ExpO1: Objeto grafico de impressao                    (OPC) ³±±
	±±³          ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function DANFEProc(	oDanfe	, lEnd		, cIdEnt	, cVal1,;
		cVal2	, lExistNfe	, lIsLoja	, nTipo)

	Local aArea       := GetArea()
	Local aAreaSF3    := {}
	Local aNotas      := {}
	Local aXML        := {}
	Local aAutoriza   := {}
	Local cNaoAut     := ""

	Local cAliasSF3   := "SF3"
	Local cWhere      := ""
	Local cAviso      := ""
	Local cCodRetNFE  := ""
	Local cCodRetSF3  := ""
	Local cMsgSF3     := ""
	Local cErro       := ""
	Local cAutoriza   := ""
	Local cModalidade := ""
	Local cChaveSFT   := ""
	Local cAliasSFT   := "SFT"
	Local cCondicao   := ""
	Local cIndex      := ""
	Local cChave      := ""

	Local lQuery      := .F.

	Local nX          := 0
	Local nI          := 0

	Local oNfe
	Local nLenNotas
	Local lImpDir   := GetNewPar("MV_IMPDIR",.F.)
	Local nLenarray := 0
	Local nCursor   := 0
	Local lBreak    := .F.
	Local aGrvSF3   := {}
	Local lImpSimp  := .F.
	Local lUsaColab := UsaColaboracao("1")
	Local lMVGfe    := GetNewPar( "MV_INTGFE", .F. ) // Se tem integração com o GFE
	Local lSdoc     := TamSx3("F3_SERIE")[1] == 14
	Local cSerie    := ""
	Local cSerId    := ""
	Local cFrom     := ""
	Local cxFilial  := ""
	Local cCampos   := ""
	Local lFirst    := .T.
	local lChave    := .F.
	Local cChavSF3  := ""

	Default lIsLoja := .F.
	Default nTipo   := 0

	// DWT Luciano - 20221101 - Variaveis utilizadas no envio de boleto em PDF por e-mail
	Local lEnviaBolPDFEmail := .F. // SuperGetMV ("AC_ENVBOLPDF", .F., .F. )
	Local nMvPar            := 0
	Local cProcesso         := FunName()
	Local cIdCV8            := ""

	MV_PAR01 := AllTrim(MV_PAR01)
	lImpSimp := ( !Empty( MV_PAR06 ) .and. MV_PAR06 == 1 )

	If !lImpDir
		dbSelectArea("SF3")
		dbSetOrder(5)
		#IFDEF TOP

			If MV_PAR04==1

				If lSdoc
					cCampos += ", SF3.F3_SDOC"
					cSerie := Padr(MV_PAR03,TamSx3("F3_SDOC")[1])
					cWhere := "%SubString(SF3.F3_CFO,1,1) < '5' AND SF3.F3_FORMUL='S' AND SF3.F3_SDOC = '"+ cSerie + "' AND SF3.F3_ESPECIE = 'SPED'"
				Else
					cSerie := Padr(MV_PAR03,TamSx3("F3_SERIE")[1])
					cWhere := "%SubString(SF3.F3_CFO,1,1) < '5' AND SF3.F3_FORMUL='S' AND SF3.F3_SERIE = '"+ cSerie + "' AND SF3.F3_ESPECIE = 'SPED'"
				Endif

			ElseIf MV_PAR04==2

				If lSdoc
					cCampos += ", SF3.F3_SDOC"
					cSerie := Padr(MV_PAR03,TamSx3("F3_SDOC")[1])
					cWhere := "%SubString(SF3.F3_CFO,1,1) >= '5' AND SF3.F3_SDOC = '"+ cSerie + "' AND SF3.F3_ESPECIE = 'SPED'"
				Else
					cSerie := Padr(MV_PAR03,TamSx3("F3_SERIE")[1])
					cWhere := "%SubString(SF3.F3_CFO,1,1) >= '5' AND SF3.F3_SERIE = '"+ cSerie + "' AND SF3.F3_ESPECIE = 'SPED'"
				Endif
			Else

				If lSdoc
					cCampos += ", SF3.F3_SDOC"
					cSerie := Padr(MV_PAR03,TamSx3("F3_SDOC")[1])
					cWhere := "%SF3.F3_SDOC = '"+ cSerie + "' AND SF3.F3_ESPECIE = 'SPED'"
				Else
					cSerie := Padr(MV_PAR03,TamSx3("F3_SERIE")[1])
					cWhere := "%SF3.F3_SERIE = '"+ cSerie + "' AND SF3.F3_ESPECIE = 'SPED'"
				Endif

			EndIf
			If lSdoc
				If !Empty(MV_PAR07) .Or. !Empty(MV_PAR08)
					cWhere += " AND (SF3.F3_EMISSAO >= '"+ SubStr(DTOS(MV_PAR07),1,4) + SubStr(DTOS(MV_PAR07),5,2) + SubStr(DTOS(MV_PAR07),7,2) + "' AND SF3.F3_EMISSAO <= '"+ SubStr(DTOS(MV_PAR08),1,4) + SubStr(DTOS(MV_PAR08),5,2) + SubStr(DTOS(MV_PAR08),7,2) + "')"
				EndIF
			EndIF

			cWhere += "%"

			cAliasSF3 := GetNextAlias()
			lQuery    := .T.

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Campos que serao adicionados a query somente se existirem na base³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(cCampos)
				cCampos := "%%"
			Else
				cCampos := "% " + cCampos + " %"
			Endif

			BeginSql Alias cAliasSF3

			COLUMN F3_ENTRADA AS DATE
			COLUMN F3_DTCANC AS DATE

			SELECT	F3_FILIAL,F3_ENTRADA,F3_NFELETR,F3_CFO,F3_FORMUL,F3_NFISCAL,F3_SERIE,F3_CLIEFOR,F3_LOJA,F3_ESPECIE,F3_DTCANC
			%Exp:cCampos%
			FROM %Table:SF3% SF3
			WHERE
			SF3.F3_FILIAL = %xFilial:SF3% AND
				SF3.F3_SERIE = %Exp:MV_PAR03% AND
			SF3.F3_NFISCAL >= %Exp:MV_PAR01% AND
			SF3.F3_NFISCAL <= %Exp:MV_PAR02% AND
			%Exp:cWhere% AND
			SF3.F3_DTCANC = %Exp:Space(8)% AND
			SF3.%notdel%
			ORDER BY F3_NFISCAL
			EndSql

		#ELSE
			cIndex    		:= CriaTrab(NIL, .F.)
			cChave			:= IndexKey(6)
			cCondicao 		:= 'F3_FILIAL == "' + xFilial("SF3") + '" .And. '
			cCondicao 		+= 'SF3->F3_SERIE =="'+ MV_PAR03+'" .And. '
			cCondicao 		+= 'SF3->F3_NFISCAL >="'+ MV_PAR01+'" .And. '
			cCondicao		+= 'SF3->F3_NFISCAL <="'+ MV_PAR02+'" .And. '
			cCondicao		+= 'SF3->F3_ESPECIE = "SPED" .And. '
			cCondicao		+= 'Empty(SF3->F3_DTCANC)'
			IndRegua(cAliasSF3, cIndex, cChave, , cCondicao)
			nIndex := RetIndex(cAliasSF3)
			DBSetIndex(cIndex + OrdBagExt())
			DBSetOrder(nIndex + 1)
			DBGoTop()
		#ENDIF
		If MV_PAR04==1
			cWhere := "SubStr(F3_CFO,1,1) < '5' .AND. F3_FORMUL=='S'"
		Elseif MV_PAR04==2
			cWhere := "SubStr(F3_CFO,1,1) >= '5'"
		Else
			cWhere := ".T."
		EndIf

		If lSdoc
			cSerId := (cAliasSF3)->F3_SDOC
		Else
			cSerId := (cAliasSF3)->F3_SERIE
		EndIf

		While !Eof() .And. xFilial("SF3") == (cAliasSF3)->F3_FILIAL .And.;
				cSerId == MV_PAR03 .And.;
				(cAliasSF3)->F3_NFISCAL >= MV_PAR01 .And.;
				(cAliasSF3)->F3_NFISCAL <= MV_PAR02

			dbSelectArea(cAliasSF3)
			If  Empty((cAliasSF3)->F3_DTCANC) .And. &cWhere //.And. AModNot((cAliasSF3)->F3_ESPECIE)=="55"

				If (SubStr((cAliasSF3)->F3_CFO,1,1)>="5" .Or. (cAliasSF3)->F3_FORMUL=="S") .And. aScan(aNotas,{|x| x[4]+x[5]+x[6]+x[7]==(cAliasSF3)->F3_SERIE+(cAliasSF3)->F3_NFISCAL+(cAliasSF3)->F3_CLIEFOR+(cAliasSF3)->F3_LOJA})==0

					aadd(aNotas,{})
					aadd(Atail(aNotas),.F.)
					aadd(Atail(aNotas),IIF((cAliasSF3)->F3_CFO<"5","E","S"))
					aadd(Atail(aNotas),(cAliasSF3)->F3_ENTRADA)
					aadd(Atail(aNotas),(cAliasSF3)->F3_SERIE)
					aadd(Atail(aNotas),(cAliasSF3)->F3_NFISCAL)
					aadd(Atail(aNotas),(cAliasSF3)->F3_CLIEFOR)
					aadd(Atail(aNotas),(cAliasSF3)->F3_LOJA)

				EndIf
			EndIf

			dbSelectArea(cAliasSF3)
			dbSkip()

			If lSdoc
				cSerId := (cAliasSF3)->F3_SDOC
			Else
				cSerId := (cAliasSF3)->F3_SERIE
			EndIf

			If lEnd
				Exit
			EndIf
			If (cAliasSF3)->(Eof())
				aAreaSF3 := (cAliasSF3)->(GetArea())
				if lUsaColab
					//Tratamento do TOTVS Colaboração
					aXml := GetXMLColab(aNotas,@cModalidade,lUsaColab)
				else
					aXml := GetXML(cIdEnt,aNotas,@cModalidade)
				endif

				nLenNotas := Len(aNotas)

				For nX := 1 To nLenNotas
					If !Empty(aXML[nX][2])
						If !Empty(aXml[nX])
							cAutoriza   := aXML[nX][1]
							cCodAutDPEC := aXML[nX][5]
							cCodRetNFE	:= aXML[nX][9]
							cCodRetSF3		:= iif ( Empty (cCodAutDPEC),cCodRetNFE,cCodAutDPEC )
							cMsgSF3		:= iif ( aXML[nX][10]<> Nil ,aXML[nX][10],"")
						Else
							cAutoriza   := ""
							cCodAutDPEC := ""
							cCodRetNFE	:= ""
							cCodRetSF3		:= ""
							cMsgSF3		:= ""
						EndIf
						If (!Empty(cAutoriza) .Or. !Empty(cCodAutDPEC) .Or. Alltrim(aXML[nX][8]) $ "2,5") .And. !cCodRetNFE $ RetCodDene()
							
							//2019// INÍCIO teste incluído específico para DIWIBOM
							//----------------------------------------------------------
							_cTipoNFe := aNotas[nX][02]
							//----------------------------------------------------------
							// FINAL  teste incluído específico para DIWIBOM

							If aNotas[nX][02]=="E"
								DBClearFilter()
								dbSelectArea("SF1")
								dbSetOrder(1)
								If MsSeek(xFilial("SF1")+aNotas[nX][05]+aNotas[nX][04]+aNotas[nX][06]+aNotas[nX][07]) .And. SF1->(FieldPos("F1_FIMP")) <> 0 .And. Alltrim(aXML[nX][8])$"1,3,4,6,7" .or. ( Alltrim(aXML[nX][8]) $ "2,5"  .And. !Empty(cAutoriza) )
									RecLock("SF1")
									If !SF1->F1_FIMP$"D"
										SF1->F1_FIMP := "S"
									EndIf
									If SF1->(FieldPos("F1_CHVNFE")) > 0
										SF1->F1_CHVNFE := SubStr(NfeIdSPED(aXML[nX][2],"Id"),4)
									EndIf
									If SF1->(FieldPos("F1_HAUTNFE")) > 0 .and. SF1->(FieldPos("F1_DAUTNFE")) > 0 //grava a data e hora de autorização da NFe
										SF1->F1_HAUTNFE := IIF(!Empty(aXML[nX][6]),SUBSTR(aXML[nX][6],1,5),"")
										SF1->F1_DAUTNFE	:= IIF(!Empty(aXML[nX][7]),aXML[nX][7],SToD("  /  /    "))
									EndIf
									MsUnlock()
								EndIf
								// Atualização dos campos da Tabela GFE
								if FindFunction("GFECHVNFE") .and. lMVGfe  // Integração com o GFE

									dbSelectArea("SA2")
									dbSetOrder(1)
									If SA2->(MsSeek(xFilial("SA2")+ SF1->F1_FORNECE + SF1->F1_LOJA,.T.))

										GFECHVNFE(xFilial("SF1"),SF1->F1_SERIE,SF1->F1_DOC,SF1->F1_TIPO,SA2->A2_CGC,SA2->A2_COD,SA2->A2_LOJA,SF1->F1_CHVNFE,SF1->F1_FIMP)

									endif
								endif
							Else
								dbSelectArea("SF2")
								dbSetOrder(1)
								If MsSeek(xFilial("SF2")+aNotas[nX][05]+aNotas[nX][04]+aNotas[nX][06]+aNotas[nX][07]) .And. Alltrim(aXML[nX][8])$"1,3,4,6,7" .Or. ( Alltrim(aXML[nX][8]) $ "2,5"  .And. !Empty(cAutoriza) )
									RecLock("SF2")
									If !SF2->F2_FIMP$"D"
										SF2->F2_FIMP := "S"
									EndIf
									If SF2->(FieldPos("F2_CHVNFE")) > 0
										SF2->F2_CHVNFE := SubStr(NfeIdSPED(aXML[nX][2],"Id"),4)
									EndIf
									If SF2->(FieldPos("F2_HAUTNFE")) > 0 .and. SF2->(FieldPos("F2_DAUTNFE")) > 0 //grava a data e hota de autorização da NFe
										SF2->F2_HAUTNFE := IIF(!Empty(aXML[nX][6]),SUBSTR(aXML[nX][6],1,5),"")
										SF2->F2_DAUTNFE	:= IIF(!Empty(aXML[nX][7]),aXML[nX][7],SToD("  /  /    "))
									EndIf
									MsUnlock()
									// Grava quando a nota for Transferencia entre filiais
									IF SF2->(FieldPos("F2_FILDEST"))> 0 .And. SF2->(FieldPos("F2_FORDES"))> 0 .And.SF2->(FieldPos("F2_LOJADES"))> 0 .And.SF2->(FieldPos("F2_FORMDES"))> 0 .And. !EMPTY (SF2->F2_FORDES)
										SF1->(dbSetOrder(1))
										If SF1->(MsSeek(SF2->F2_FILDEST+SF2->F2_DOC+SF2->f2_SERIE+SF2->F2_FORDES+SF2->F2_LOJADES+SF2->F2_FORMDES))
											If EMPTY(SF1->F1_CHVNFE)
												RecLock("SF1",.F.)
												SF1->F1_CHVNFE := SubStr(NfeIdSPED(aXML[nX][2],"Id"),4)
												MsUnlock()
											EndIf
										Endif
									EndiF
								ElseIf MsSeek(xFilial("SF2")+aNotas[nX][05]+aNotas[nX][04]+aNotas[nX][06]+aNotas[nX][07]) .And. Alltrim(aXML[nX][8])$"1,3,4,6" .Or. ( Alltrim(aXML[nX][8]) $ "2,5"  .And. cModalidade == "7" ) // Contingencia FSDA
									RecLock("SF2")
									SF2->F2_CHVNFE := SubStr(NfeIdSPED(aXML[nX][2],"Id"),4)
									MsUnlock()
								EndIf
								// Atualização dos campos da Tabela GFE
								if FindFunction("GFECHVNFE") .and. lMVGfe  // Integração com o GFE

									dbSelectArea("SA1")
									dbSetOrder(1)
									If SA1->(MsSeek(xFilial("SA1")+ SF2->F2_CLIENTE + SF2->F2_LOJA,.T.))

										GFECHVNFE(xFilial("SF2"),SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_TIPO,SA1->A1_CGC,SA1->A1_COD,SA1->A1_LOJA,SF2->F2_CHVNFE,SF2->F2_FIMP)

									endif
								endif

								If ExistFunc("STFMMd5NS") //Função do Controle de Lojas - Legislação PAF-ECF
									STFMMd5NS()
								EndIf
							EndIf
							dbSelectArea("SFT")
							dbSetOrder(1)
							If SFT->(FieldPos("FT_CHVNFE"))>0
								cChaveSFT	:=	(xFilial("SFT")+aNotas[nX][02]+aNotas[nX][04]+aNotas[nX][05]+aNotas[nX][06]+aNotas[nX][07])
								If MsSeek(cChaveSFT)
									Do While !(cAliasSFT)->(Eof ()) .And.;
											cChaveSFT==(cAliasSFT)->FT_FILIAL+(cAliasSFT)->FT_TIPOMOV+(cAliasSFT)->FT_SERIE+(cAliasSFT)->FT_NFISCAL+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA
										If (cAliasSFT)->FT_TIPOMOV $"S" .Or. ((cAliasSFT)->FT_TIPOMOV $"E" .And. (cAliasSFT)->FT_FORMUL=='S')
											RecLock("SFT")
											SFT->FT_CHVNFE := SubStr(NfeIdSPED(aXML[nX][2],"Id"),4)
											MsUnLock()
											//Array criado para gravar o SF3 no final, pois a tabela SF3 pode estah em processamento quando se trata de DBF ou AS/400.
											If aScan(aGrvSF3,{|aX|aX[1]+aX[2]+aX[3]+aX[4]+aX[5]==(cAliasSFT)->(FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA+FT_IDENTF3)})==0
												aAdd(aGrvSF3, {(cAliasSFT)->FT_SERIE,(cAliasSFT)->FT_NFISCAL,(cAliasSFT)->FT_CLIEFOR,(cAliasSFT)->FT_LOJA,(cAliasSFT)->FT_IDENTF3,(cAliasSFT)->FT_CHVNFE,cAutoriza,cCodRetSF3,cMsgSF3})
											EndIf
										EndIf
										DbSkip()
									EndDo
								EndIf
							EndIf
							// Grava quando a nota for Transferencia entre filiais
							IF SF1->(!EOF()) .And. SF2->(FieldPos("F2_FILDEST"))> 0 .And. SF2->(FieldPos("F2_FORDES"))> 0 .And.SF2->(FieldPos("F2_LOJADES"))> 0 .And.SF2->(FieldPos("F2_FORMDES"))> 0 .And. !EMPTY (SF2->F2_FORDES)
								SFT->(dbSetOrder(1))
								cChaveSFT := SF1->F1_FILIAL+"E"+SF1->F1_SERIE+SF1->F1_DOC+SF1->F1_FORNECE+SF1->F1_LOJA
								If SFT->(MsSeek(cChaveSFT))
									Do While cChaveSFT == SFT->FT_FILIAL+"E"+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR+SFT->FT_LOJA .And. !SFT->(Eof())
										RecLock("SFT")
										SFT->FT_CHVNFE := SubStr(NfeIdSPED(aXML[nX][2],"Id"),4)
										MsUnLock()
										//Array criado para gravar o SF3 no final, pois a tabela SF3 pode estah em processamento quando se trata de DBF ou AS/400.
										If aScan(aGrvSF3,{|aX|aX[1]+aX[2]+aX[3]+aX[4]+aX[5]==(cAliasSFT)->(FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA+FT_IDENTF3)})==0
											aAdd(aGrvSF3, {(cAliasSFT)->FT_SERIE,(cAliasSFT)->FT_NFISCAL,(cAliasSFT)->FT_CLIEFOR,(cAliasSFT)->FT_LOJA,(cAliasSFT)->FT_IDENTF3,(cAliasSFT)->FT_CHVNFE,cAutoriza,cCodRetSF3,cMsgSF3})
										EndIf
										SFT->(dbSkip())
									EndDo
								EndIf
							EndIf

							cAviso := ""
							cErro  := ""
							//-----------------------------------------------------------------------
							// Validacao para quando for TOTVS Colaboracao, pois o retorno do
							// xml sera o que vem da Neogrid, e nao o que enviamos.
							// Para que nao fosse alterado totalmente a estrutura do Objeto,
							// atribui a variavel oRetNF o retorno, e abaixo identifico se possui
							// o objeto NFEPROC, caso tenha, deixarei na mesma estrutura do legado.
							// @autor: Douglas Parreja	@since 30/10/2017
							//-----------------------------------------------------------------------
							oRetNF := XmlParser(aXML[nX][2],"_",@cAviso,@cErro)
							if type("oRetNF:_NFEPROC") <> "U"
								oNfe := WSAdvValue( oRetNF,"_NFEPROC","string",NIL,NIL,NIL,NIL,NIL)
							else
								oNfe := oRetNF
							endif
							oNfeDPEC := XmlParser(aXML[nX][4],"_",@cAviso,@cErro)
							If Empty(cAviso) .And. Empty(cErro)

								ImpDet(@oDanfe,oNFe,cAutoriza,cModalidade,oNfeDPEC,cCodAutDPEC,aXml[nX][6],aXml[nX][7],aNotas[nX],lImpSimp,nTipo)
								lExistNfe := .T.

								// DWT Luciano Souza - 20221014
								If lEnviaBolPDFEmail  .and.  FindFunction( "U_DWPFIN101" )

									oDanfeAnt := NIL
									oDanfeAnt := oDanfe

									ProcLogIni( {}, cProcesso, , @cIdCV8 )
									ProcLogAtu( "INICIO", "Iniciando geracao de boleto em PDF e envio por e-mail",,, .T. ) 

									// Requisitos para enviar o boleto por e-mail
									If TituloTemSaldo()  .and.  ClienteEnviaEMail()  
									
										// Guardar os parametros MV_PAR??  pra  restaur depois pois na função de impressão de boleto se altera os MV_PAR??
										aMvPar := {}
										For nMvPar := 1 To 40

											aAdd( aMvPar, &( "MV_PAR" + StrZero( nMvPar, 2, 0 ) ) )
										Next nX


										ProcLogAtu( "MENSAGEM", "Gerando o PDF do boleto: " + SF2->F2_DOC + " pela rotina DWPFIN101",,, .T. )
										cArqPDF := ""
										FWMsgRun(, {|| cArqPDF := ExecBlock( "DWPFIN101", .F., .F., { .T., .F. } ) }, "Processando", "Gerando o PDF do boleto: " + SF2->F2_DOC )

										// Se a rotina de geração de boleto em PDF  criou o arquivo seguindo os requisitos da rotina
										If File( cArqPDF )

											// Se enviou e-mail com sucesso
											If !EnviaBoletoEmail( cArqPDF )

												ProcLogAtu( "MENSAGEM", "Envio do boleto por e-mail não foi possivel ser enviado.",,, .T. )
												FwAlertError( "", "Envio do boleto por e-mail não foi possivel ser enviado." + CRLF + CRLF + "Favor verificar com o time da TI" )
											Else
											
												ProcLogAtu( "MENSAGEM", "Gerado e enviado por e-mail  com sucesso o PDF do boleto: " + SF2->F2_DOC + " pela rotina DWPFIN101",,, .T. )
											EndIf
										Else

											ProcLogAtu( "MENSAGEM", "Não fh´p[hp´khp´khh´k] - Nome arquivo PDF: " + cArqPDF + " NF: " + SF2->F2_DOC,,, .T. )
											//FwAlertError( "", "Não foi possivel gerar o boleto em PDF" + CRLF + CRLF + "Favor verificar com o time da TI" )							
										EndIf

										// Restaura os MV_PAR??  originais da impressão da DANFE
										For nMvPar := 1 To Len( aMvPar )

											&( "MV_PAR" + StrZero( nMvPar, 2, 0 ) ) := aMvPar[ nMvPar ]
										Next nX
									Else

										ProcLogAtu( "MENSAGEM", "Não atendeu aos requisitos para geração de boleto",,, .T. )
									EndIf

									ProcLogAtu( "FIM", "Finalizado geracao de boleto em PDF e envio por e-mail",,, .T. ) 

									oDanfe := oDanfeAnt
								EndIf
							EndIf
							oNfe     := nil
							oNfeDPEC := nil

						ElseIf lIsLoja
						/* Se o Codigo de Retorno da SEFAZ esta preenchido e for maior que 200, entao houve rejeicao por parte da SEFAZ	*/
							If !Empty(aXML[nX][9]) .AND. Val(aXML[nX][9]) > 200

								RecLock("SF2",.F.)
								Replace SF2->F2_FIMP with "N"
								SF2->( MsUnlock() )

								cNaoAut := "A impressão do DANFE referente ao Doc/Série " + SF2->F2_DOC + "/" + SF2->F2_SERIE + " NÃO FOI REALIZADA pelo motivo abaixo:"
								cNaoAut += CRLF + "[" + aXML[nX][9] + ' - ' + aXML[nX][10] + "]"
								cNaoAut += CRLF + "Se possível, faça o ajuste e retransmita a NF-e."

								Aviso( "SPED", cNaoAut, {"Continuar"}, 3 )
							EndIf

						Else
							cNaoAut += SubStr(aNotas[nX][04],1,3)+aNotas[nX][05]+CRLF
						EndIf
					EndIf
				Next nX
				aNotas := {}

				RestArea(aAreaSF3)
				DelClassIntF()
			EndIf
		EndDo

		If !lQuery
			DBClearFilter()
			Ferase(cIndex+OrdBagExt())
		EndIf

		If !lIsLoja .AND. !Empty(cNaoAut)
			Aviso("SPED","As seguintes notas não foram autorizadas: "+CRLF+CRLF+cNaoAut,{"Ok"},3)
		EndIf

	ElseIf  lImpDir
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento para quando o parametro MV_IMPDIR esteja        ³
		//³Habilitado, neste caso não será feita a impressão conforme ³
		//³Registros no SF3, e sim buscando XML diretamente do        ³
		//³webService, e caso exista será impresso.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLenarray := Val(Alltrim(MV_PAR02)) - Val(Alltrim(MV_PAR01))
		nCursor   := Val(MV_PAR01)

		While  !lBreak  .And. nLenarray >= 0

			If lFirst
				If MV_PAR04==1

					cxFilial := xFilial("SF1")
					cFrom	:=	"%"+RetSqlName("SF1")+" SF1 %"

					If lSdoc
						cCampos += "%SF1.F1_FILIAL FILIAL, SF1.F1_DOC DOC, SF1.F1_SERIE SERIE, SF1.F1_SDOC SDOC%"
						cSerie := Padr(MV_PAR03,TamSx3("F1_SDOC")[1])
						cWhere := "%SF1.D_E_L_E_T_= '' AND SF1.F1_FILIAL ='"+xFilial("SF1")+"' AND SF1.F1_DOC <='"+MV_PAR02+ "' AND SF1.F1_DOC >='" + MV_PAR01 + "' AND SF1.F1_SDOC ='"+ cSerie + "' AND SF1.F1_ESPECIE = 'SPED' AND SF1.F1_FORMUL = 'S' ORDER BY SF1.F1_DOC%"
					Else
						cCampos += "%SF1.F1_FILIAL FILIAL, SF1.F1_DOC DOC, SF1.F1_SERIE SERIE%"
						cSerie := Padr(MV_PAR03,TamSx3("F2_SERIE")[1])
						cWhere := "%SF1.D_E_L_E_T_= '' AND SF1.F1_FILIAL ='"+xFilial("SF1")+"' AND SF1.F1_DOC <='"+MV_PAR02+ "' AND SF1.F1_DOC >='" + MV_PAR01 + "' AND SF1.F1_SERIE ='"+ cSerie + "' AND SF1.F1_ESPECIE = 'SPED' AND SF1.F1_FORMUL = 'S' ORDER BY SF1.F1_DOC%"
					Endif

				ElseIf MV_PAR04==2

					cxFilial := xFilial("SF2")
					cFrom	:=	"%"+RetSqlName("SF2")+" SF2 %"

					If lSdoc
						cCampos += "%SF2.F2_FILIAL FILIAL, SF2.F2_DOC DOC, SF2.F2_SERIE SERIE, SF2.F2_SDOC SDOC%"
						cSerie := Padr(MV_PAR03,TamSx3("F2_SDOC")[1])
						cWhere := "%SF2.D_E_L_E_T_= '' AND SF2.F2_FILIAL ='"+xFilial("SF2")+"' AND SF2.F2_DOC <='"+MV_PAR02+ "' AND SF2.F2_DOC >='" + MV_PAR01 + "' AND SF2.F2_SDOC ='"+ cSerie + "' AND SF2.F2_ESPECIE = 'SPED' ORDER BY SF2.F2_DOC%"
					Else
						cCampos += "%SF2.F2_FILIAL FILIAL, SF2.F2_DOC DOC, SF2.F2_SERIE SERIE%"
						cSerie := Padr(MV_PAR03,TamSx3("F2_SERIE")[1])
						cWhere := "%SF2.D_E_L_E_T_= '' AND SF2.F2_FILIAL ='"+xFilial("SF2")+"' AND SF2.F2_DOC <='"+MV_PAR02+ "' AND SF2.F2_DOC >='" + MV_PAR01 + "' AND SF2.F2_SERIE ='"+ cSerie + "' AND SF2.F2_ESPECIE = 'SPED' ORDER BY SF2.F2_DOC%"
					Endif

				EndIf
			EndIf
			cAliasSFX := GetNextAlias()
			lQuery    := .T.
			lFirst    := .F.

			BeginSql Alias cAliasSFX
			SELECT
			%Exp:cCampos%
			FROM
			%Exp:cFrom%
			WHERE
			%Exp:cWhere%
			EndSql

			If lSdoc
				cSerId := (cAliasSFX)->SDOC
			Else
				cSerId := (cAliasSFX)->SERIE
			EndIf

			If Empty(cSerId) .Or. lEnd
				lBreak :=.T.
			EndIf

			While !Eof() .And. !lBreak .And. ;
					cxFilial == (cAliasSFX)->FILIAL .And.;
					cSerId == MV_PAR03 .And.;
					(cAliasSFX)->DOC >= MV_PAR01 .And.;
					(cAliasSFX)->DOC <= MV_PAR02

				aNotas := {}
				For nx:=1 To 20
					aadd(aNotas,{})
					aAdd(Atail(aNotas),.F.)
					aadd(Atail(aNotas),IIF(MV_PAR04==1,"E","S"))
					aAdd(Atail(aNotas),"")
					aadd(Atail(aNotas),(cAliasSFX)->SERIE)
					aAdd(Atail(aNotas),(cAliasSFX)->DOC)
					aadd(Atail(aNotas),"")
					aadd(Atail(aNotas),"")
					If nCursor==Val(MV_PAR02) .or. (cAliasSFX)->(Eof ())
						lBreak :=.T.
						nx:=20
					EndIF
					nCursor++
					( cAliasSFX )->( DbSkip() )
				Next nX

				dbSelectArea(cAliasSFX)

				If lSdoc
					cSerId := (cAliasSFX)->SDOC
				Else
					cSerId := (cAliasSFX)->SERIE
				EndIf
				aXml:={}
				if lUsaColab
					//Tratamento do TOTVS Colaboração
					aXml := GetXMLColab(aNotas,@cModalidade,lUsaColab)
				else
					aXml := GetXML(cIdEnt,aNotas,@cModalidade)
				endif

				nLenNotas := Len(aNotas)
				For nx :=1 To nLenNotas
					dbSelectArea("SFT")
					dbSetOrder(1)
					cChaveSFT	:=	(xFilial("SFT")+aNotas[nX][02]+aNotas[nX][04]+aNotas[nX][05])
					MsSeek(cChaveSFT)
					If ( !Empty(aXML[nX][2]) .AND. (AllTrim((cAliasSFT)->FT_ESPECIE)== 'SPED') .Or. (lImpDir .And. !Empty(aXML[nX][2])) ) .And. Empty((cAliasSFT)->FT_DTCANC)
						If !Empty(aXml[nX])
							cAutoriza   := aXML[nX][1]
							cCodAutDPEC := aXML[nX][5]
							cCodRetNFE	:= aXML[nX][9]
							cCodRetSF3		:= iif ( Empty (cCodAutDPEC),cCodRetNFE,cCodAutDPEC )
							cMsgSF3		:= iif ( aXML[nX][10]<> Nil ,aXML[nX][10],"")
						Else
							cAutoriza   := ""
							cCodAutDPEC := ""
							cCodRetNFE	:= ""
							cCodRetSF3		:= ""
							cMsgSF3		:= ""
						EndIf
						cAviso := ""
						cErro  := ""
						//-----------------------------------------------------------------------
						// Validacao para quando for TOTVS Colaboracao, pois o retorno do
						// xml sera o que vem da Neogrid, e nao o que enviamos.
						// Para que nao fosse alterado totalmente a estrutura do Objeto,
						// atribui a variavel oRetNF o retorno, e abaixo identifico se possui
						// o objeto NFEPROC, caso tenha, deixarei na mesma estrutura do legado.
						// @autor: Douglas Parreja	@since 30/10/2017
						//-----------------------------------------------------------------------
						oRetNF := XmlParser(aXML[nX][2],"_",@cAviso,@cErro)
						if type("oRetNF:_NFEPROC") <> "U"
							oNfe := WSAdvValue( oRetNF,"_NFEPROC","string",NIL,NIL,NIL,NIL,NIL)
						else
							oNfe := oRetNF
						endif

						oNfeDPEC := XmlParser(aXML[nX][4],"_",@cAviso,@cErro)
						//(se possui protocolo ou protocolo dpec ou a modalidade de transmissao for 2 ou 5) E codigo retorno nao esta na lista
						If ( !Empty(cAutoriza) .Or. !Empty(cCodAutDPEC) .Or. Alltrim(aXML[nX][8]) $ "2,5" ) .And. !cCodRetNFE $ RetCodDene()
							If aNotas[nX][02]=="E" .And. MV_PAR04==1 .And. (oNfe:_NFE:_INFNFE:_IDE:_TPNF:TEXT=="0")
								dbSelectArea("SF1")
								dbSetOrder(1)
								If MsSeek(xFilial("SF1")+aNotas[nX][05]+aNotas[nX][04]) .And. SF1->(FieldPos("F1_FIMP"))<>0 .And. Alltrim(aXML[nX][8])$"1,3,4,6" .or. ( Alltrim(aXML[nX][8]) $ "2,5"  .And. !Empty(cAutoriza) )
									Do While !Eof() .And. SF1->F1_DOC==aNotas[nX][05] .And. SF1->F1_SERIE==aNotas[nX][04]
										If SF1->F1_FORMUL=='S'
											RecLock("SF1")
											If !SF1->F1_FIMP$"D"
												SF1->F1_FIMP := "S"
											EndIf
											If SF1->(FieldPos("F1_CHVNFE"))>0
												SF1->F1_CHVNFE := SubStr(NfeIdSPED(aXML[nX][2],"Id"),4)
											EndIf
											If SF1->(FieldPos("F1_HAUTNFE")) > 0 .and. SF1->(FieldPos("F1_DAUTNFE")) > 0 //grava a data e hora de autorização da NFe
												SF1->F1_HAUTNFE := IIF(!Empty(aXML[nX][6]),SUBSTR(aXML[nX][6],1,5),"")
												SF1->F1_DAUTNFE	:= IIF(!Empty(aXML[nX][7]),aXML[nX][7],SToD("  /  /    "))
											EndIf
											MsUnlock()
										EndIf
										DbSkip()
									EndDo
								EndIf
								// Atualização dos campos da Tabela GFE
								if FindFunction("GFECHVNFE") .and. lMVGfe  // Integração com o GFE

									dbSelectArea("SA2")
									dbSetOrder(1)
									If SA2->(MsSeek(xFilial("SA2")+ SF1->F1_FORNECE + SF1->F1_LOJA,.T.))

										GFECHVNFE(xFilial("SF1"),SF1->F1_SERIE,SF1->F1_DOC,SF1->F1_TIPO,SA2->A2_CGC,SA2->A2_COD,SA2->A2_LOJA,SF1->F1_CHVNFE,SF1->F1_FIMP)

									endif
								endif
							ElseIf aNotas[nX][02]=="S" .And. MV_PAR04==2 .And. (oNfe:_NFE:_INFNFE:_IDE:_TPNF:TEXT=="1")
								dbSelectArea("SF2")
								dbSetOrder(1)
								If MsSeek(xFilial("SF2")+PADR(aNotas[nX][05],TAMSX3("F2_DOC")[1])+aNotas[nX][04]) .And. Alltrim(aXML[nX][8])$"1,3,4,6,7" .Or. ( Alltrim(aXML[nX][8]) $ "2,5"  .And. !Empty(cAutoriza) )
									RecLock("SF2")
									If !SF2->F2_FIMP$"D"
										SF2->F2_FIMP := "S"
									EndIf
									If SF2->(FieldPos("F2_CHVNFE"))>0
										SF2->F2_CHVNFE := SubStr(NfeIdSPED(aXML[nX][2],"Id"),4)
									EndIf
									If SF2->(FieldPos("F2_HAUTNFE")) > 0 .and. SF2->(FieldPos("F2_DAUTNFE")) > 0 //grava a data e hota de autorização da NFe
										SF2->F2_HAUTNFE := IIF(!Empty(aXML[nX][6]),SUBSTR(aXML[nX][6],1,5),"")
										SF2->F2_DAUTNFE	:= IIF(!Empty(aXML[nX][7]),aXML[nX][7],SToD("  /  /    "))
									EndIf
									MsUnlock()
									// Grava quando a nota for Transferencia entre filiais
									IF SF2->(FieldPos("F2_FILDEST"))> 0 .And. SF2->(FieldPos("F2_FORDES"))> 0 .And.SF2->(FieldPos("F2_LOJADES"))> 0 .And.SF2->(FieldPos("F2_FORMDES"))> 0 .And. !EMPTY (SF2->F2_FORDES)
										SF1->(dbSetOrder(1))
										If SF1->(MsSeek(SF2->F2_FILDEST+SF2->F2_DOC+SF2->f2_SERIE+SF2->F2_FORDES+SF2->F2_LOJADES+SF2->F2_FORMDES))
											If EMPTY(SF1->F1_CHVNFE)
												RecLock("SF1",.F.)
												SF1->F1_CHVNFE := SubStr(NfeIdSPED(aXML[nX][2],"Id"),4)
												MsUnlock()
											EndIf
										Endif
									EndiF
								EndIf

								// Atualização dos campos da Tabela GFE
								if FindFunction("GFECHVNFE") .and. lMVGfe  // Integração com o GFE

									dbSelectArea("SA1")
									dbSetOrder(1)
									If SA1->(MsSeek(xFilial("SA1")+ SF2->F2_CLIENTE + SF2->F2_LOJA,.T.))

										GFECHVNFE(xFilial("SF2"),SF2->F2_SERIE,SF2->F2_DOC,SF2->F2_TIPO,SA1->A1_CGC,SA1->A1_COD,SA1->A1_LOJA,SF2->F2_CHVNFE,SF2->F2_FIMP)

									endif
								endif

								If ExistFunc("STFMMd5NS") //Função do Controle de Lojas - Legislação PAF-ECF
									STFMMd5NS()
								EndIf
							EndIf
							dbSelectArea("SFT")
							dbSetOrder(1)
							If SFT->(FieldPos("FT_CHVNFE"))>0
								cChaveSFT	:=	(xFilial("SFT")+aNotas[nX][02]+aNotas[nX][04]+padr(aNotas[nX][05],TamSx3("FT_NFISCAL")[1],""))
								If MsSeek(cChaveSFT)
									Do While !(cAliasSFT)->(Eof ()) .And.;
											cChaveSFT==(cAliasSFT)->FT_FILIAL+(cAliasSFT)->FT_TIPOMOV+(cAliasSFT)->FT_SERIE+(cAliasSFT)->FT_NFISCAL
										If (cAliasSFT)->FT_TIPOMOV $"S" .Or. ((cAliasSFT)->FT_TIPOMOV $"E" .And. (cAliasSFT)->FT_FORMUL=='S')
											RecLock("SFT")
											SFT->FT_CHVNFE := SubStr(NfeIdSPED(aXML[nX][2],"Id"),4)
											MsUnLock()
											//Array criado para gravar o SF3 no final, pois a tabela SF3 pode estah em processamento quando se trata de DBF ou AS/400.
											If aScan(aGrvSF3,{|aX|aX[1]+aX[2]+aX[3]+aX[4]+aX[5]==(cAliasSFT)->(FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA+FT_IDENTF3)})==0
												aAdd(aGrvSF3, {(cAliasSFT)->FT_SERIE,(cAliasSFT)->FT_NFISCAL,(cAliasSFT)->FT_CLIEFOR,(cAliasSFT)->FT_LOJA,(cAliasSFT)->FT_IDENTF3,(cAliasSFT)->FT_CHVNFE,cAutoriza,cCodRetSF3,cMsgSF3})
											EndIf
										EndIf
										DbSkip()
									EndDo
								Endif
							EndIf
							// Grava quando a nota for Transferencia entre filiais
							IF SF1->(!EOF()) .And. SF2->(FieldPos("F2_FILDEST"))> 0 .And. SF2->(FieldPos("F2_FORDES"))> 0 .And.SF2->(FieldPos("F2_LOJADES"))> 0 .And.SF2->(FieldPos("F2_FORMDES"))> 0 .And. !EMPTY (SF2->F2_FORDES)
								SFT->(dbSetOrder(1))
								cChaveSFT := SF1->F1_FILIAL+"E"+SF1->F1_SERIE+SF1->F1_DOC+SF1->F1_FORNECE+SF1->F1_LOJA
								If SFT->(MsSeek(cChaveSFT))
									Do While cChaveSFT == SFT->FT_FILIAL+"E"+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR+SFT->FT_LOJA .And. !SFT->(Eof())
										RecLock("SFT")
										SFT->FT_CHVNFE := SubStr(NfeIdSPED(aXML[nX][2],"Id"),4)
										MsUnLock()
										//Array criado para gravar o SF3 no final, pois a tabela SF3 pode estah em processamento quando se trata de DBF ou AS/400.
										If aScan(aGrvSF3,{|aX|aX[1]+aX[2]+aX[3]+aX[4]+aX[5]==(cAliasSFT)->(FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA+FT_IDENTF3)})==0
											aAdd(aGrvSF3, {(cAliasSFT)->FT_SERIE,(cAliasSFT)->FT_NFISCAL,(cAliasSFT)->FT_CLIEFOR,(cAliasSFT)->FT_LOJA,(cAliasSFT)->FT_IDENTF3,(cAliasSFT)->FT_CHVNFE,cAutoriza,cCodRetSF3,cMsgSF3})
										EndIf
										SFT->(dbSkip())
									EndDo
								EndIf
							EndIf
							//-------------------------------
							If Empty(cAviso) .And. Empty(cErro) .And. MV_PAR04==1 .And. (oNfe:_NFE:_INFNFE:_IDE:_TPNF:TEXT=="0")
								ImpDet(@oDanfe,oNFe,cAutoriza,cModalidade,oNfeDPEC,cCodAutDPEC,aXml[nX][6],aXml[nX][7],aNotas[nX],lImpSimp)
								lExistNfe := .T.
							ElseIf Empty(cAviso) .And. Empty(cErro) .And. MV_PAR04==2 .And. (oNfe:_NFE:_INFNFE:_IDE:_TPNF:TEXT=="1")
								ImpDet(@oDanfe,oNFe,cAutoriza,cModalidade,oNfeDPEC,cCodAutDPEC,aXml[nX][6],aXml[nX][7],aNotas[nX],lImpSimp)
								lExistNfe := .T.
							EndIf

						ElseIf lIsLoja
						/* Se o Codigo de Retorno da SEFAZ esta preenchido e for maior que 200, entao houve rejeicao por parte da SEFAZ	*/
							If !Empty(aXML[nX][9]) .AND. Val(aXML[nX][9]) > 200

								RecLock("SF2",.F.)
								Replace SF2->F2_FIMP with "N"
								SF2->( MsUnlock() )

								cNaoAut := "A impressão do DANFE referente ao Doc/Série " + SF2->F2_DOC + "/" + SF2->F2_SERIE + " NÃO FOI REALIZADA pelo motivo abaixo:"
								cNaoAut += CRLF + "[" + aXML[nX][9] + ' - ' + aXML[nX][10] + "]"
								cNaoAut += CRLF + "Se possível, faça o ajuste e retransmita a NF-e."

								Aviso( "SPED", cNaoAut, {"Continuar"}, 3 )
							EndIf

						Else
							cNaoAut += aNotas[nX][04]+aNotas[nX][05]+CRLF
						EndIf
					EndIf
					oNfe     := nil
					oNfeDPEC := nil
					delClassIntF()
				Next nx
			EndDo
		EndDo

		If !lIsLoja .AND. !Empty(cNaoAut)
			Aviso("SPED","As seguintes notas não foram autorizadas: "+CRLF+CRLF+cNaoAut,{"Ok"},3)
		EndIf

	EndIf

	If Len(aGrvSF3)>0 .And. SF3->(FieldPos("F3_CHVNFE"))>0
		SF3->( dbSetOrder( 5 ) )
		For nI := 1 To Len(aGrvSF3)
			cChavSF3 :=  xFilial("SF3")+aGrvSF3[nI,1]+aGrvSF3[nI,2]+aGrvSF3[nI,3]+aGrvSF3[nI,4]+aGrvSF3[nI,5]
			If SF3->(MsSeek(xFilial("SF3")+aGrvSF3[nI,1]+aGrvSF3[nI,2]+aGrvSF3[nI,3]+aGrvSF3[nI,4]+aGrvSF3[nI,5]))
				Do While cChavSF3 == xFilial("SF3")+SF3->F3_SERIE+SF3->F3_NFISCAL+SF3->F3_CLIEFOR+SF3->F3_LOJA+SF3->F3_IDENTFT .And. !SF3->(Eof())
					lChave := iif( lUsacolab, .T., Empty(SF3->F3_CHVNFE) )
					If (Val(SF3->F3_CFO) >= 5000 .Or. SF3->F3_FORMUL=='S') .And. lChave
						RecLock("SF3",.F.)
						SF3->F3_CHVNFE := aGrvSF3[nI,6] // Chave da nota
						SF3->F3_PROTOC := aGrvSF3[nI,7] // Protocolo
						SF3->F3_CODRSEF:= aGrvSF3[nI,8] // Codigo de retorno Sefaz
						SF3->F3_DESCRET:= aGrvSF3[nI,9] // Mensagem de retorno Sefaz
						SF3->F3_CODRET := iif (SF3->(FieldPos("F3_CODRET"))>0,"M",)
						MsUnLock()
					EndIf
					SF3->(dbSkip())
				EndDo
			EndIf
		Next nI
	EndIf
	RestArea(aArea)
Return .T.

/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³Program   ³ ImpDet   ³ Autor ³ Eduardo Riera         ³ Data ³16.11.2006³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Retorno   ³Nenhum                                                      ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Parametros³ExpO1: Objeto grafico de impressao                    (OPC) ³±±
	±±³          ³ExpC2: String com o XML da NFe                              ³±±
	±±³          ³ExpC3: Codigo de Autorizacao do fiscal                (OPC) ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³          ³               ³                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpDet(	oDanfe		, oNfe			, cCodAutSef	, cModalidade	,;
		oNfeDPEC	, cCodAutDPEC	, cDtHrRecCab	, dDtReceb		,;
		aNota		, lImpSimp		, nTipo			)

	DEFAULT lImpSimp := .F.
	Default nTipo    := 0

	If ntipo <> 1
		PRIVATE oFont10N   := TFontEx():New(oDanfe,"Times New Roman",08,08,.T.,.T.,.F.)// 1
		PRIVATE oFont07N   := TFontEx():New(oDanfe,"Times New Roman",06,06,.T.,.T.,.F.)// 2
		PRIVATE oFont07    := TFontEx():New(oDanfe,"Times New Roman",06,06,.F.,.T.,.F.)// 3
		PRIVATE oFont08    := TFontEx():New(oDanfe,"Times New Roman",07,07,.F.,.T.,.F.)// 4
		PRIVATE oFont08N   := TFontEx():New(oDanfe,"Times New Roman",06,06,.T.,.T.,.F.)// 5
		PRIVATE oFont09N   := TFontEx():New(oDanfe,"Times New Roman",08,08,.T.,.T.,.F.)// 6
		PRIVATE oFont09    := TFontEx():New(oDanfe,"Times New Roman",08,08,.F.,.T.,.F.)// 7
		PRIVATE oFont10    := TFontEx():New(oDanfe,"Times New Roman",09,09,.F.,.T.,.F.)// 8
		PRIVATE oFont11    := TFontEx():New(oDanfe,"Times New Roman",10,10,.F.,.T.,.F.)// 9
		PRIVATE oFont12    := TFontEx():New(oDanfe,"Times New Roman",11,11,.F.,.T.,.F.)// 10
		PRIVATE oFont11N   := TFontEx():New(oDanfe,"Times New Roman",10,10,.T.,.T.,.F.)// 11
		PRIVATE oFont18N   := TFontEx():New(oDanfe,"Times New Roman",17,17,.T.,.T.,.F.)// 12
		PRIVATE OFONT12N   := TFontEx():New(oDanfe,"Times New Roman",11,11,.T.,.T.,.F.)// 12
		PRIVATE lUsaColab  :=  UsaColaboracao("1")

		if lImpSimp
			SimpDanfe(@oDanfe,oNfe,cCodAutSef,cModalidade,oNfeDPEC,cCodAutDPEC,cDtHrRecCab,dDtReceb,aNota)
		else
			PrtDanfe(@oDanfe,oNfe,cCodAutSef,cModalidade,oNfeDPEC,cCodAutDPEC,cDtHrRecCab,dDtReceb,aNota)
		endif

	ElseIf nTipo == 1
		U_IMPDNFLJ(oNFE, cCodAutSef, dDtReceb, cDtHrRecCab)
	EndIf

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PrtDanfe  ³ Autor ³Eduardo Riera          ³ Data ³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do formulario DANFE grafico conforme laytout no   ³±±
±±³          ³formato retrato                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrtDanfe()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto grafico de impressao                          ³±±
±±³          ³ExpO2: Objeto da NFe                                        ³±±
±±³          ³ExpC3: Codigo de Autorizacao do fiscal                (OPC) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrtDanfe(oDanfe,oNFE,cCodAutSef,cModalidade,oNfeDPEC,cCodAutDPEC,cDtHrRecCab,dDtReceb,aNota)

	Local aAuxCabec := {} // Array que conterá as strings de cabeçalho das colunas de produtos/serviços.
	Local aTamanho  := {}
	Local aTamCol   := {} // Array que conterá o tamanho das colunas dos produtos/serviços.
	Local aSitTrib  := {}
	Local aSitSN    := {}
	Local aTransp   := {}
	Local aDest     := {}
	Local aHrEnt    := {}
	Local aFaturas  := {}
	Local aItens    := {}
	Local aISSQN    := {}
	Local aSimpNac  := {}
	Local aTotais   := {}
	Local aAux      := {}
	Local aUF       := {}
	Local aMensagem := {}
	Local aEspVol   := {}
	Local aResFisco := {}
	Local aEspecie  := {}
	Local aIndImp   := {}
	Local aIndAux   := {}
	Local aLote     := {}

	Local nHPage     := 0
	Local nVPage     := 0
	Local nPosV      := 0
	Local nPosVOld   := 0
	Local nPosH      := 0
	Local nPosHOld   := 0
	Local nAuxH      := 0
	Local nAuxH2     := 0
	Local nAuxV      := 0
	Local nSnBaseIcm := 0
	Local nSnValIcm  := 0
	Local nDetImp    := 0
	Local nS         := 0
	Local nX        := 0
	Local nY        := 0
	Local nL        := 0
	Local nJ        := 0
	Local nW        := 0
	Local nTamanho  := 0
	Local nFolha    := 1
	Local nFolhas   := 0
	Local nItem     := 0
	Local nMensagem := 0
	Local nBaseICM  := 0
	Local nValICM   := 0
	Local nValIPI   := 0
	Local nPICM     := 0
	Local nPIPI     := 0
	Local nFaturas  := 0
	Local nVTotal   := 0
	Local nVTotCF   := 0
	Local nQtd      := 0
	Local nVUnit    := 0
	Local nVolume   := 0
	Local nLenFatura
	Local nLenVol
	Local nLenDet
	Local nLenSit
	Local nLenItens     := 0
	Local nLenMensagens := 0
	Local nLen          := 0
	Local nColuna       := 0
	Local nLinSum       := 0
	Local nRecSF3       := 0
	Local nE            := 0
	Local nPag
	Local nItensRes
	Local nSoma
	Local nZ         := 0
	Local nMaxCod    := 10
	Local nMaxDes    := MAXITEMC
	Local nLinhavers := 0
	Local nMaxItemP2 := MAXITEM // Variável utilizada para tratamento de quantos itens devem ser impressos na página corrente

	Local cAux       := ""
	Local cSitTrib   := ""
	Local cUF        := ""
	Local cMVCODREG  := Alltrim( SuperGetMV("MV_CODREG", ," ") )
	Local cChaveCont := ""
	Local cLogo      := FisxLogo("1")
	Local cGuarda    := ""
	Local cEsp       := ""
	Local cLogoD     := ""
	local cEndDest   := ""
	local cLogoTotvs := "" //"Powered_by_TOTVS.bmp"
	local cStartPath := GetSrvProfString("Startpath","")

	Local lPreview   := .F.
	Local lFlag      := .T.
	Local lConverte  := GetNewPar("MV_CONVERT",.F.)
	Local lImpAnfav  := GetNewPar("MV_IMPANF",.F.)
	Local lImpInfAd  := GetNewPar("MV_IMPADIC",.F.)
	Local lImpSimpN  := GetNewPar("MV_IMPSIMP",.F.)
	Local lPagPar
	Local lMv_Logod  := If(GetNewPar("MV_LOGOD", "N" ) == "S", .T., .F. )
	Local lMv_ItDesc := Iif( GetNewPar("MV_ITDESC","N")=="S", .T., .F. )
	Local lNFori2    := .T.
	Local lFimpar    := .T.
	Local lCompleECF := .F.
	Local lEntIpiDev := GetNewPar("MV_EIPIDEV",.F.) /*Apenas para nota de entrada de Devolução de ipi. .T.-Séra destacado no cabeçalho + inf.compl/.F.-Será destacado apenas em inf.compl*/
	Local cDhCont    := ""
	Local cXJust     := ""

	Local cDescLogo   := ""
	Local cGrpCompany := ""
	Local cCodEmpGrp  := ""
	Local cUnitGrp    := ""
	Local cFilGrp     := ""

	Local lPontilhado := .F.
	Local aAuxCom     := {}
	Local cUnCom      := ""
	Local nQtdCom     := 0
	Local nVUnitCom   := 0

	Local lUf_MG        := ( SuperGetMv("MV_ESTADO") $ "MG" ) // Criado esta variavel para atender o RICMS de MG para totalizar por CFOP
	Local nSequencia    := 0
	Local nSubTotal     := 0
	Local cCfop         := ""
	Local cCfopAnt      := ""
	Local aItensAux     := {}
	Local aArray        := {}
	Local cTmp          := ''
	Default cDtHrRecCab := ""
	Default dDtReceb    := CToD("")
	Private aInfNf      := {}

	Private oDPEC     := oNfeDPEC
	Private oNF       := oNFe:_NFe
	Private oEmitente := oNF:_InfNfe:_Emit
	Private oIdent    := oNF:_InfNfe:_IDE
	Private oDestino  := oNF:_InfNfe:_Dest
	Private oTotal    := oNF:_InfNfe:_Total
	Private oTransp   := oNF:_InfNfe:_Transp
	Private oDet      := oNF:_InfNfe:_Det
	Private oFatura   := IIf(Type("oNF:_InfNfe:_Cobr")=="U",Nil,oNF:_InfNfe:_Cobr)
	Private oImposto

	Private nPrivate  := 0
	Private nPrivate2 := 0
	Private nXAux     := 0

	Private lArt488MG := .F.
	Private lArt274SP := .F.

//Private MAXMSG  := SuperGetMv("ES_DANFEMG",,13) // [MELHORIA ADD INFO PAGTO]
	Private nLinBol := SuperGetMv("ES_DANFBOL",,5) // [MELHORIA ADD INFO PAGTO]
	Private nColFis := SuperGetMv("ES_DANFIS",,500) // [MELHORIA ADD INFO PAGTO]

	nFaturas := IIf(oFatura<>Nil,IIf(ValType(oNF:_InfNfe:_Cobr:_Dup)=="A",Len(oNF:_InfNfe:_Cobr:_Dup),1),0)
	oDet := IIf(ValType(oDet)=="O",{oDet},oDet)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega as variaveis de impressao                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aSitTrib,"00")
	aadd(aSitTrib,"10")
	aadd(aSitTrib,"20")
	aadd(aSitTrib,"30")
	aadd(aSitTrib,"40")
	aadd(aSitTrib,"41")
	aadd(aSitTrib,"50")
	aadd(aSitTrib,"51")
	aadd(aSitTrib,"60")
	aadd(aSitTrib,"70")
	aadd(aSitTrib,"90")
	aadd(aSitTrib,"PART")

	aadd(aSitSN,"101")
	aadd(aSitSN,"102")
	aadd(aSitSN,"201")
	aadd(aSitSN,"202")
	aadd(aSitSN,"500")
	aadd(aSitSN,"900")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro Destinatario                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//20190301
	_cTelefone := ""
	If _cTipoNFE == "S"
		If !SF2->F2_TIPO $ "DB"
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbGoTop()
			If DbSeek(xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA)
				//_cTelefone := "(" + AllTrim(SA1->A1_DDD) + ") " + AllTrim(SA1->A1_TEL) + IIF(!Empty(SA1->A1_FAX), " / " + AllTrim(SA1->A1_FAX), "")
				_cTelefone :=  AllTrim(SA1->A1_TEL) + IIF(!Empty(SA1->A1_FAX), " / " + AllTrim(SA1->A1_FAX), "")
			Endif
		Else
			DbSelectArea("SA2")
			DbSetOrder(1)
			DbGoTop()
			If DbSeek(xFilial("SA2") + SF2->F2_CLIENTE + SF2->F2_LOJA)
				_cTelefone := AllTrim(SA2->A2_TEL) + IIF(!Empty(SA2->A2_FAX), " / " + AllTrim(SA2->A2_FAX), "")
			Endif
		Endif
	Else
		If !SF1->F1_TIPO $ "DB"
			DbSelectArea("SA2")
			DbSetOrder(1)
			DbGoTop()
			If DbSeek(xFilial("SA2") + SF1->F1_FORNECE + SF1->F1_LOJA)
				_cTelefone := "(" + AllTrim(SA2->A2_DDD) + ") " + AllTrim(SA2->A2_TEL) + IIF(!Empty(SA2->A2_FAX), " / " + AllTrim(SA2->A2_FAX), "")
			Endif
		Else
			DbSelectArea("SA1")
			DbSetOrder(1)
			DbGoTop()
			If DbSeek(xFilial("SA1") + SF1->F1_FORNECE + SF1->F1_LOJA)
				_cTelefone :=  AllTrim(SA1->A1_TEL) + IIF(!Empty(SA1->A1_FAX), " / " + AllTrim(SA1->A1_FAX), "")
			Endif
		Endif
	Endif
//20190301
	cEndDest := NoChar(oDestino:_EnderDest:_Xlgr:Text,lConverte)
	If  " SN" $ (UPPER (oDestino:_EnderDest:_Xlgr:Text)) .Or. ",SN" $ (UPPER (oDestino:_EnderDest:_Xlgr:Text)) .Or. ;
			"S/N" $ (UPPER (oDestino:_EnderDest:_Xlgr:Text))

		cEndDest += IIf(Type("oDestino:_EnderDest:_xcpl")=="U","",", " + NoChar(oDestino:_EnderDest:_xcpl:Text,lConverte))
	Else
		cEndDest += +","+NoChar(oDestino:_EnderDest:_NRO:Text,lConverte) + IIf(Type("oDestino:_EnderDest:_xcpl")=="U","",", "+ NoChar(oDestino:_EnderDest:_xcpl:Text,lConverte))
	Endif

	aDest := {cEndDest,;
		NoChar(oDestino:_EnderDest:_XBairro:Text,lConverte),;
		IIF(Type("oDestino:_EnderDest:_Cep")=="U","",Transform(oDestino:_EnderDest:_Cep:Text,"@r 99999-999")),;
		IIF(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",IIF(Type("oIdent:_DHSaiEnt")=="U","",oIdent:_DHSaiEnt:Text),IIF(Type("oIdent:_DSaiEnt")=="U","",oIdent:_DSaiEnt:Text)),;
		oDestino:_EnderDest:_XMun:Text,;
		IIF(!empty(_cTelefone),_cTelefone,""),;		//20190301 IIF(Type("oDestino:_EnderDest:_fone")=="U","",oDestino:_EnderDest:_fone:Text),;
		oDestino:_EnderDest:_UF:Text,;
		IIF(Type("oDestino:_IE")=="U","",oDestino:_IE:Text),;
		""}

	If oNF:_INFNFE:_VERSAO:TEXT >= "3.10"
		aadd(aHrEnt,IIF(Type("oIdent:_dhSaiEnt")=="U","",SubStr(oIdent:_dhSaiEnt:TEXT,12,8)))
	Else
		If Type("oIdent:_DSaiEnt")<>"U" .And. Type("oIdent:_HSaiEnt:Text")<>"U"
			aAdd(aHrEnt,oIdent:_HSaiEnt:Text)
		Else
			aAdd(aHrEnt,"")
		EndIf
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo do Imposto                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTotais := {"","","","","","","","","","",""}
	aTotais[01] := Transform(Val(oTotal:_ICMSTOT:_vBC:TEXT),"@e 9,999,999,999,999.99")
	aTotais[02] := Transform(Val(oTotal:_ICMSTOT:_vICMS:TEXT),"@e 9,999,999,999,999.99")
	aTotais[03] := Transform(Val(oTotal:_ICMSTOT:_vBCST:TEXT),"@e 9,999,999,999,999.99")
	aTotais[04] := Transform(Val(oTotal:_ICMSTOT:_vST:TEXT),"@e 9,999,999,999,999.99")
	aTotais[05] := Transform(Val(oTotal:_ICMSTOT:_vProd:TEXT),"@e 9,999,999,999,999.99")
	aTotais[06] := Transform(Val(oTotal:_ICMSTOT:_vFrete:TEXT),"@e 9,999,999,999,999.99")
	aTotais[07] := Transform(Val(oTotal:_ICMSTOT:_vSeg:TEXT),"@e 9,999,999,999,999.99")
	aTotais[08] := Transform(Val(oTotal:_ICMSTOT:_vDesc:TEXT),"@e 9,999,999,999,999.99")
	aTotais[09] := Transform(Val(oTotal:_ICMSTOT:_vOutro:TEXT),"@e 9,999,999,999,999.99")

	If ( MV_PAR04 == 1 )
		dbSelectArea("SF1")
		dbSetOrder(1)
		If MsSeek(xFilial("SF1")+aNota[5]+aNota[4]+aNota[6]+aNota[7]) .And. SF1->(FieldPos("F1_FIMP"))<>0
			If SF1->F1_TIPO <> "D"
				aTotais[10] := 	Transform(Val(oTotal:_ICMSTOT:_vIPI:TEXT),"@e 9,999,999,999,999.99")
			ElseIf SF1->F1_TIPO == "D" .and. lEntIpiDev
				aTotais[10] := 	Transform(Val(oTotal:_ICMSTOT:_vIPI:TEXT),"@e 9,999,999,999,999.99")
			Else
				aTotais[10] := ""
			EndIf
			MsUnlock()
			DbSkip()
		EndIf
	Else
		aTotais[10] := 	Transform(Val(oTotal:_ICMSTOT:_vIPI:TEXT),"@e 9,999,999,999,999.99")
	EndIf

	aTotais[11] := 	Transform(Val(oTotal:_ICMSTOT:_vNF:TEXT),"@e 9,999,999,999,999.99")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Impressão da Base de Calculo e ICMS nos campo Proprios do ICMS quando optante pelo Simples Nacional    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lImpSimpN

		nDetImp := Len(oDet)
		nS := nDetImp
		aSimpNac := {"",""}

		if Type("oDet["+Alltrim(Str(nS))+"]:_IMPOSTO:_ICMS:_ICMSSN101:_VCREDICMSSN:TEXT") <> "U"
			SF3->(dbSetOrder(5))

			if SF3->(MsSeek(xFilial("SF3")+aNota[4]+aNota[5]))
				while SF3->(!eof()) .and. ( SF3->F3_SERIE + SF3->F3_NFISCAL  == aNota[4] + aNota[5] )
					nSnBaseIcm += (SF3->F3_BASEICM)
					nSnValIcm  += (SF3->F3_VALICM)
					SF3->(dbSkip())
				end
			endif

		elseif Type("oDet["+Alltrim(Str(nS))+"]:_IMPOSTO:_ICMS:_ICMSSN900:_VCREDICMSSN:TEXT") <> "U"
			nS:= 0
			For nS := 1 To nDetImp
				If Type("oDet["+Alltrim(Str(nS))+"]:_IMPOSTO:_ICMS:_ICMSSN900:_VBC:TEXT") <> "U"
					nSnBaseIcm += Val(oDet[nS]:_IMPOSTO:_ICMS:_ICMSSN900:_VBC:TEXT)
				EndIf
				If Type("oDet["+Alltrim(Str(nS))+"]:_IMPOSTO:_ICMS:_ICMSSN900:_VCREDICMSSN:TEXT") <> "U"
					nSnValIcm  += Val(oDet[nS]:_IMPOSTO:_ICMS:_ICMSSN900:_VCREDICMSSN:TEXT)
				EndIf
			Next nS

		endif

		aSimpNac[01] := Transform((nSnBaseIcm),"@e 9,999,999,999,999.99")
		aSimpNac[02] := Transform((nSnValIcm),"@e 9,999,999,999,999.99")

	EndIf
	aBoletos := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro Faturas                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nFaturas > 0
		For nX := 1 To 3
			aAux := {}
			For nY := 1 To Min(9, nFaturas)
				Do Case
				Case nX == 1
					If nFaturas > 1
						AAdd(aAux, AllTrim(oFatura:_Dup[nY]:_nDup:TEXT))
					Else
						AAdd(aAux, AllTrim(oFatura:_Dup:_nDup:TEXT))
					EndIf
				Case nX == 2
					If nFaturas > 1
						AAdd(aAux, AllTrim(ConvDate(oFatura:_Dup[nY]:_dVenc:TEXT)))
					Else
						AAdd(aAux, AllTrim(ConvDate(oFatura:_Dup:_dVenc:TEXT)))
					EndIf
				Case nX == 3
					If nFaturas > 1
						AAdd(aAux, AllTrim(TransForm(Val(oFatura:_Dup[nY]:_vDup:TEXT), "@E 9,999,999,999,999.99")))
					Else
						AAdd(aAux, AllTrim(TransForm(Val(oFatura:_Dup:_vDup:TEXT), "@E 9,999,999,999,999.99")))
					EndIf
				EndCase
			Next nY
			If nY <= 9
				For nY := 1 To 9
					AAdd(aAux, Space(20))
				Next nY
			EndIf
			AAdd(aFaturas, aAux)
		Next nX
	/* 
		[MELHORIA ADD INFO PAGTO]
		Consulta Boletos pra relacionar
		aBoletos := {{ CodigoDeBarras, Valor, Vencimento, Banco, Agencia, Conta }}
		//aNota[4] = F2_SERIE
		//aNota[5] = F2_DOC
		//aNota[6] = F2_FORNECE
		//aNota[7] = F2_LOJA
	*/	

		If MV_PAR04 == 2 .And. Len(aNota) > 0	// Nota de Saída
			dbSelectArea("SE1")
			aAreaSE1 := SE1->(GetArea())
			dbSetOrder(2)	// E1_FILIAL + E1_CLIENTE + E1_LOJA + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO
			If( dbSeek(xFilial("SE1")+aNota[6]+aNota[7]+aNota[4]+aNota[5] ) )
				nBol := 1
				While ( SE1->(!EOF()) .And. SE1->(E1_CLIENTE == aNota[6] .And. E1_LOJA == aNota[7] .And. E1_PREFIXO == aNota[4] .And. E1_NUM == aNota[5] ) ) .And. nBol <= 2
					If(Len(Trim(SE1->E1_CODDIG)) > 0)
						nBol++
						AADD(aBoletos, { SE1->E1_CODBAR, SE1->E1_VALOR, SE1->E1_VENCTO, SE1->E1_CODDIG + PadL(Replace(Replace(Str(E1_VALOR,10,2),'.',''), ' ', ''),10,'0')})
					EndIf
					SE1->(dbSkip())
				EndDo
			EndIf
			RestArea(aAreaSE1)

			/*If Len(aBoletos) > 0
				MAXMSG := 11
			EndIf*/

		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Quadro transportadora                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTransp := {"","0","","","","","","","","","","","","","",""}

	If Type("oTransp:_ModFrete")<>"U"
		aTransp[02] := IIF(Type("oTransp:_ModFrete:TEXT")<>"U",oTransp:_ModFrete:TEXT,"0")
	EndIf
	If Type("oTransp:_Transporta")<>"U"
		aTransp[01] := IIf(Type("oTransp:_Transporta:_xNome:TEXT")<>"U",NoChar(oTransp:_Transporta:_xNome:TEXT,lConverte),"")
		//	aTransp[02] := IIF(Type("oTransp:_ModFrete:TEXT")<>"U",oTransp:_ModFrete:TEXT,"0")
		aTransp[03] := IIf(Type("oTransp:_VeicTransp:_RNTC")=="U","",oTransp:_VeicTransp:_RNTC:TEXT)
		aTransp[04] := IIf(Type("oTransp:_VeicTransp:_Placa:TEXT")<>"U",oTransp:_VeicTransp:_Placa:TEXT,"")
		aTransp[05] := IIf(Type("oTransp:_VeicTransp:_UF:TEXT")<>"U",oTransp:_VeicTransp:_UF:TEXT,"")
		If Type("oTransp:_Transporta:_CNPJ:TEXT")<>"U"
			aTransp[06] := Transform(oTransp:_Transporta:_CNPJ:TEXT,"@r 99.999.999/9999-99")
		ElseIf Type("oTransp:_Transporta:_CPF:TEXT")<>"U"
			aTransp[06] := Transform(oTransp:_Transporta:_CPF:TEXT,"@r 999.999.999-99")
		EndIf
		aTransp[07] := IIf(Type("oTransp:_Transporta:_xEnder:TEXT")<>"U",NoChar(oTransp:_Transporta:_xEnder:TEXT,lConverte),"")
		aTransp[08] := IIf(Type("oTransp:_Transporta:_xMun:TEXT")<>"U",oTransp:_Transporta:_xMun:TEXT,"")
		aTransp[09] := IIf(Type("oTransp:_Transporta:_UF:TEXT")<>"U",oTransp:_Transporta:_UF:TEXT,"")
		aTransp[10] := IIf(Type("oTransp:_Transporta:_IE:TEXT")<>"U",oTransp:_Transporta:_IE:TEXT,"")
	ElseIf Type("oTransp:_VEICTRANSP")<>"U"
		aTransp[03] := IIf(Type("oTransp:_VeicTransp:_RNTC")=="U","",oTransp:_VeicTransp:_RNTC:TEXT)
		aTransp[04] := IIf(Type("oTransp:_VeicTransp:_Placa:TEXT")<>"U",oTransp:_VeicTransp:_Placa:TEXT,"")
		aTransp[05] := IIf(Type("oTransp:_VeicTransp:_UF:TEXT")<>"U",oTransp:_VeicTransp:_UF:TEXT,"")
	EndIf
	If Type("oTransp:_Vol")<>"U"
		If ValType(oTransp:_Vol) == "A"
			nX := nPrivate
			nLenVol := Len(oTransp:_Vol)
			For nX := 1 to nLenVol
				nXAux := nX
				nVolume += IIF(!Type("oTransp:_Vol[nXAux]:_QVOL:TEXT")=="U",Val(oTransp:_Vol[nXAux]:_QVOL:TEXT),0)
			Next nX
			aTransp[11]	:= AllTrim(str(nVolume))
			aTransp[12]	:= IIf(Type("oTransp:_Vol:_Esp")=="U","Diversos","")
			aTransp[13] := IIf(Type("oTransp:_Vol:_Marca")=="U","",NoChar(oTransp:_Vol:_Marca:TEXT,lConverte))
			aTransp[14] := IIf(Type("oTransp:_Vol:_nVol:TEXT")<>"U",oTransp:_Vol:_nVol:TEXT,"")
			If  Type("oTransp:_Vol[1]:_PesoB") <>"U"
				nPesoB := Val(oTransp:_Vol[1]:_PesoB:TEXT)
				aTransp[15] := AllTrim(str(nPesoB))
			EndIf
			If Type("oTransp:_Vol[1]:_PesoL") <>"U"
				nPesoL := Val(oTransp:_Vol[1]:_PesoL:TEXT)
				aTransp[16] := AllTrim(str(nPesoL))
			EndIf
		Else
			aTransp[11] := IIf(Type("oTransp:_Vol:_qVol:TEXT")<>"U",oTransp:_Vol:_qVol:TEXT,"")
			aTransp[12] := IIf(Type("oTransp:_Vol:_Esp")=="U","",oTransp:_Vol:_Esp:TEXT)
			aTransp[13] := IIf(Type("oTransp:_Vol:_Marca")=="U","",NoChar(oTransp:_Vol:_Marca:TEXT,lConverte))
			aTransp[14] := IIf(Type("oTransp:_Vol:_nVol:TEXT")<>"U",oTransp:_Vol:_nVol:TEXT,"")
			aTransp[15] := IIf(Type("oTransp:_Vol:_PesoB:TEXT")<>"U",oTransp:_Vol:_PesoB:TEXT,"")
			aTransp[16] := IIf(Type("oTransp:_Vol:_PesoL:TEXT")<>"U",oTransp:_Vol:_PesoL:TEXT,"")
		EndIf
		aTransp[15] := strTRan(aTransp[15],".",",")
		aTransp[16] := strTRan(aTransp[16],".",",")
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Volumes / Especie Nota de Saida                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If(MV_PAR04==2) .And. Empty(aTransp[12])

		If (SF2->(FieldPos("F2_ESPECI1")) <>0 .And. !Empty( SF2->(FieldGet(FieldPos( "F2_ESPECI1" )))  )) .Or.;
				(SF2->(FieldPos("F2_ESPECI2")) <>0 .And. !Empty( SF2->(FieldGet(FieldPos( "F2_ESPECI2" )))  )) .Or.;
				(SF2->(FieldPos("F2_ESPECI3")) <>0 .And. !Empty( SF2->(FieldGet(FieldPos( "F2_ESPECI3" )))  )) .Or.;
				(SF2->(FieldPos("F2_ESPECI4")) <>0 .And. !Empty( SF2->(FieldGet(FieldPos( "F2_ESPECI4" )))  ))

			aEspecie := {}
			aadd(aEspecie,SF2->F2_ESPECI1)
			aadd(aEspecie,SF2->F2_ESPECI2)
			aadd(aEspecie,SF2->F2_ESPECI3)
			aadd(aEspecie,SF2->F2_ESPECI4)

			cEsp := ""
			nx 	 := 0
			For nE := 1 To Len(aEspecie)
				If !Empty(aEspecie[nE])
					nx ++
					cEsp := aEspecie[nE]
				EndIf
			Next

			cGuarda := ""
			If nx > 1
				cGuarda := "Diversos"
			Else
				cGuarda := cEsp
			EndIf

			If !Empty(cGuarda)
				aadd(aEspVol,{cGuarda,Iif(SF2->F2_PLIQUI>0,str(SF2->F2_PLIQUI),""),Iif(SF2->F2_PBRUTO>0, str(SF2->F2_PBRUTO),"")})
			Else
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ1
			//³Aqui seguindo a mesma regra da criação da TAG de Volumes no xml  ³
			//³ caso não esteja preenchida nenhuma das especies de Volume não se³
			//³ envia as informações de volume.                   				³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ1
			*/
				aadd(aEspVol,{cGuarda,"",""})
			Endif
		Else
			aadd(aEspVol,{cGuarda,"",""})
		EndIf
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Especie Nota de Entrada                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If(MV_PAR04==1) .And. Empty(aTransp[12])
		dbSelectArea("SF1")
		dbSetOrder(1)
		If MsSeek(xFilial("SF1")+aNota[5]+aNota[4]+aNota[6]+aNota[7])

			If (SF1->(FieldPos("F1_ESPECI1")) <>0 .And. !Empty( SF1->(FieldGet(FieldPos( "F1_ESPECI1" )))  )) .Or.;
					(SF1->(FieldPos("F1_ESPECI2")) <>0 .And. !Empty( SF1->(FieldGet(FieldPos( "F1_ESPECI2" )))  )) .Or.;
					(SF1->(FieldPos("F1_ESPECI3")) <>0 .And. !Empty( SF1->(FieldGet(FieldPos( "F1_ESPECI3" )))  )) .Or.;
					(SF1->(FieldPos("F1_ESPECI4")) <>0 .And. !Empty( SF1->(FieldGet(FieldPos( "F1_ESPECI4" )))  ))

				aEspecie := {}
				aadd(aEspecie,SF1->F1_ESPECI1)
				aadd(aEspecie,SF1->F1_ESPECI2)
				aadd(aEspecie,SF1->F1_ESPECI3)
				aadd(aEspecie,SF1->F1_ESPECI4)

				cEsp := ""
				nx 	 := 0
				For nE := 1 To Len(aEspecie)
					If !Empty(aEspecie[nE])
						nx ++
						cEsp := aEspecie[nE]
					EndIf
				Next

				cGuarda := ""
				If nx > 1
					cGuarda := "Diversos"
				Else
					cGuarda := cEsp
				EndIf

				If  !Empty(cGuarda)
					aadd(aEspVol,{cGuarda,Iif(SF1->F1_PLIQUI>0,str(SF1->F1_PLIQUI),""),Iif(SF1->F1_PBRUTO>0, str(SF1->F1_PBRUTO),"")})
				Else
				/*
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ1
				//³Aqui seguindo a mesma regra da criação da TAG de Volumes no xml  ³
				//³ caso não esteja preenchida nenhuma das especies de Volume não se³
				//³ envia as informações de volume.                   				³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ1
				*/
					aadd(aEspVol,{cGuarda,"",""})
				Endif
			Else
				aadd(aEspVol,{cGuarda,"",""})
			EndIf

			MsUnlock()
			DbSkip()
		EndIf
	EndIf

//ÚÄ-----ÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipo do frete    ³
//ÀÄÄÄÄÄÄ-----ÄÄÄÄÄÄÙ
	dbSelectArea("SD2")
	dbSetOrder(3)
	MsSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
	dbSelectArea("SC5")
	dbSetOrder(1)
	MsSeek(xFilial("SC5")+SD2->D2_PEDIDO)
	dbSelectArea("SF4")
	dbSetOrder(1)
	MsSeek(xFilial("SF4")+SD2->D2_TES)
	dbSelectArea("SF3")
	dbSetOrder(4)
	MsSeek(xFilial("SF3")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_DOC+SF2->F2_SERIE)

	lArt488MG := Iif(SF4->(FIELDPOS("F4_CRLEIT"))>0,Iif(SF4->F4_CRLEIT == "1",.T.,.F.),.F.)
	lArt274SP := Iif(SF4->(FIELDPOS("F4_ART274"))>0,Iif(SF4->F4_ART274 $ "1S",.T.,.F.),.F.)

	If Type("oTransp:_ModFrete") <> "U"
		cModFrete := oTransp:_ModFrete:TEXT
	Else
		cModFrete := "1"
	EndIf

//--------------------------------------------- 2019
// INÍCIO TRATAMENTO ESPECIFICO PARA DIWIBOM
// TOTALIZACAO E AGRUPAMENTO DAS CFOPS
//---------------------------------------------
	private xTES := {}
	xPED		    := {}
	xPesoPed     := {}
	xMensPed     := {}
	xProd		    := {}
	_cCod        := ""
	_cNfan       := ""
	_cNFDev	    := ""
	_cPed		    := ""
	_lMsgPIS     := .F.
	_cNumInde    := ""
	_cMsgCli     := ""
	_nTotIndi    := 0.00
	_nTotPrm     := 0.00
	If _cTipoNfe == "E"
		DbSelectArea("SD1")
		DBOrderNickName('_FBD1CF')
		MSSeek(xFilial("SD1") + aNota[5]+aNota[4]+aNota[6]+aNota[7]) //SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA) //aNota[5]+aNota[4]+aNota[6]+aNota[7])//
		//MSGALERT(SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA + " / " +aNota[5]+aNota[4]+aNota[6]+aNota[7])
		Do While !Eof() .And. SD1->D1_FILIAL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA == xFilial("SD1") +aNota[5]+aNota[4]+aNota[6]+aNota[7] //20190121SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA

			AADD(xProd, {SD1->D1_COD, SD1->D1_QUANT})
			//msgalert(str(xprod[len(xprod),2]) + " " + str(SD1->D1_QUANT))
			If !Empty(SD1->D1_NFORI)
				If !(SD1->D1_NFORI $ _cNFDev)
					_cNFDev += SD1->D1_NFORI+" / "
				EndIf
			EndIf

			//BUSCA AS INFORMACOES DO FORNECEDOR OU CLIENTE CONFORME O TIPO DA NOTA
			If ALLTRIM(SD1->D1_TIPO) $ "D/B"
				DbSelectArea("SA1")
				DbSetOrder(1)
				If MsSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
					_cCod  := SA1->A1_COD
					_cNfan := ALLTRIM(SA1->A1_NREDUZ)
					If !Empty(SA1->A1_MSGNOTA) .and. Empty(_cMsgCli)
						_cMsgCli := "MENSAGEM DO CLIENTE: "+ALLTRIM(SA1->A1_MSGNOTA)
					EndIf
				EndIf
			Else
				DbSelectArea("SA2")
				DbSetOrder(1)
				If MsSeek(xFilial("SA2")+SD1->D1_FORNECE+SD1->D1_LOJA)
					_cCod := SA2->A2_COD
					_cNfan := ALLTRIM(SA2->A2_NREDUZ)
				EndIf
			EndIf

			If AScan(xTes, SD1->D1_TES) == 0
				AADD(xTES, SD1->D1_TES)
			EndIf

			If fBuscaCpo("SB1", 1, xFilial("SB1")+SD1->D1_COD, "B1_RETOPER") == "1"
				_lMsgPIS:= .T.
			EndIf

			DbSelectArea("SD1")
			DbSkip()
		Enddo
	Else
		DbSelectArea("SD2")
		DBOrderNickName('_FBD2CF')
		DbSeek(xFilial("SD2") + SF2->F2_DOC + SF2->F2_SERIE)
		Do While !Eof() .And. SD2->D2_FILIAL + SD2->D2_DOC + SD2->D2_SERIE == xFilial("SD2") + SF2->F2_DOC + SF2->F2_SERIE

			AADD(xProd, {SD2->D2_COD, SD2->D2_QUANT})

			AADD(xPesoPed, {fBuscaCpo("SC5", 1, xFilial("SC5")+SD2->D2_PEDIDO, "C5_PESOL"), fBuscaCpo("SC5", 1, xFilial("SC5")+SD2->D2_PEDIDO, "C5_PBRUTO")})

			If AScan(xTes, SD2->D2_TES) == 0
				AADD(xTES, SD2->D2_TES)
			EndIf

			If !(SD2->D2_TIPO $ "DB")
				//BUSCA AS INFORMACOES DOS CLIENTES
				DbSelectArea("SA1")
				DbSetOrder(1)
				If MsSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA)
					_cCod  := SA1->A1_COD
					_cNfan := ALLTRIM(SA1->A1_NREDUZ)
					If !Empty(SA1->A1_MSGNOTA) .and. Empty(_cMsgCli)
						_cMsgCli := "MENSAGEM DO CLIENTE: "+ALLTRIM(SA1->A1_MSGNOTA)
					EndIf
				EndIf
			Else
				//BUSCA AS INFORMACOES DOS FORNECEDORES
				DbSelectArea("SA2")
				DbSetOrder(1)
				If MsSeek(xFilial("SA2")+SD2->D2_CLIENTE+SD2->D2_LOJA)
					_cCod := SA2->A2_COD
					_cNfan := ALLTRIM(SA2->A2_NREDUZ)
				EndIf
			EndIf

			//TESTA SE O DESCONTO É DE INDENIZACAO
			_cNumInde := ALLTRIM(fBuscaCpo("SC5",1,xFilial("SC5")+SD2->D2_PEDIDO, "C5_NUMINDE"))
			IF SD2->D2_DESIND > 0
				//ACUMULA PARA IMPRIMIR NA MENSAGEM DA NF
				_nTotIndi += SD2->D2_DESIND
			EndIf

			//TESTA SE O DESCONTO É DE PRECO PROMOCIONAL
			If SD2->D2_DESPRM > 0
				//_nTotPrm += SD2->D2_DESCON
				_nTotPrm += SD2->D2_DESPRM
			EndIf

			
			If fBuscaCpo("SC5", 1, xFilial("SC5")+SD2->D2_PEDIDO, "C5_TIPO") != "B"
				_cPed := fBuscaCpo("SC6", 1, xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV, "C6_PEDCLI")
				If empty(_cPed)
					AADD(xPED, IIF(!Empty(SD2->D2_NFORI), " NF: "+AllTrim(SD2->D2_NFORI), ""))
				Else
					AADD(xPED, " OC: "+AllTrim(_cPed))
				EndIf
			Else
				AADD(xPED, "")
			EndIf

			If fBuscaCpo("SB1", 1, xFilial("SB1")+SD2->D2_COD, "B1_RETOPER") == "1"
				_lMsgPIS:= .T.
			EndIf

			DbSelectArea("SD2")
			DbSkip()

		Enddo
	Endif


// Tela para informar a qtde e o tipo de volumes
	_nVol := 0
	_cEsp := ""
	_nPB	:= 0
	_nPL	:= 0
	_nPBP	:= 0
	_nPLP	:= 0

	//calcula o peso liquido e bruto pela nota
	For _i:= 1 To Len(xPesoPed)
		_nPLP+= xPesoPed[_i, 1]
		_nPBP+= xPesoPed[_i, 2]
	Next _i

	For _i:= 1 To Len(xProd)
		_nPL+= xProd[_i, 2]*fBuscaCpo("SB1", 1, xFilial("SB1")+xProd[_i, 1], "B1_PESO")
		_nPB+= xProd[_i, 2]*fBuscaCpo("SB1", 1, xFilial("SB1")+xProd[_i, 1], "B1_PESBRU")
		_nVol+= xProd[_i, 2] //calcula a quantidade de volumes da nota
		//msgalert(str(xProd[_i, 2])+"/"+str(_nvol))
	Next _i

//20140327
	If aTransp[11] == "0" .or. Empty(aTransp[11]) // foi informado no pedido
		aTransp[11]:= cValToChar(_nVol)  //QUANTIDADE DE VOLUMES
	Endif
	If Empty(aTransp[12])
		aTransp[12]:= "DESCRITOS ABAIXO" //ESPECIE
	Endif
	If FwCodEmp() == '01' //20201120 - Marchi somente para empresa 01 - Diwibom
		aTransp[13]:= "KIBON"            //MARCA
	Else
		aTransp[13]:= ""            //MARCA
	EndIf
//20190214
	If Len(aEspVol) < 1
		aadd(aEspVol,{cGuarda,"",""})
	EndIf

//20190121
	If _cTipoNfe == "E"
		aEspVol[1][3]:= cValToChar(_nPB) //PESO BRUTO
		aEspVol[1][2]:= cValToChar(_nPL) //PESO LIQUIDO
	Else
		aEspVol[1][3]:= cValToChar(_nPBP) //PESO BRUTO
		aEspVol[1][2]:= cValToChar(_nPLP) //PESO LIQUIDO
	endif


	_aDescPro:= {}
	_aCfo:= {}
	For nX := 1 To Len(oDet)
		If aScan(_aCfo, oDet[nX]:_Prod:_CFOP:TEXT) == 0
			AADD(_aCfo, oDet[nX]:_Prod:_CFOP:TEXT)
		EndIf
	Next nX

	_cCfo:= ""
	_nTotCfo:= 0

//xFilial("SX5")+"13"+_aCfo[1], "X5_DESCRI")
//"Natureza: "+Transform(_aCfo[1], "@R 9.999")+" - "+fBuscaCpo("SF4", 3, _aCfo[1], "F4_TEXTO"),;
	If .F. //Marcelo Retirado mensagem temporariamente, ver como Diogo - Len(_aCfo) > 1
		_cCfo:= _aCfo[1]
		aadd(aItens,{"",;
			"Natureza: "+Transform(_aCfo[1], "@R 9.999")+" - "+Capital(fBuscaCpo("SX5", 1,xFilial("SX5")+"13"+_aCfo[1], "X5_DESCRI")),;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			""})
	EndIf
//----------------------------------------------------------
// FIM teste incluído específico para DIWIBOM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro Dados do Produto / Serviço                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLenDet := Len(oDet)
	If lMv_ItDesc
		For nX := 1 To nLenDet
			Aadd(aIndAux, {nX, SubStr(NoChar(oDet[nX]:_Prod:_xProd:TEXT,lConverte),1,MAXITEMC)})
		Next

		aIndAux := aSort(aIndAux,,, { |x, y| x[2] < y[2] })

		For nX := 1 To nLenDet
			Aadd(aIndImp, aIndAux[nX][1] )
		Next
	EndIf

	For nZ := 1 To nLenDet
		If lMv_ItDesc
			nX := aIndImp[nZ]
		Else
			nX := nZ
		EndIf
		nPrivate := nX

		If lArt488MG .And. lUf_MG
			nVTotal  := 0
			nVUnit   := 0
			//20140220
			nVTotCF  := 0
		Else
			nVTotal  := Val(oDet[nX]:_Prod:_vProd:TEXT)//-Val(IIF(Type("oDet[nPrivate]:_Prod:_vDesc")=="U","",oDet[nX]:_Prod:_vDesc:TEXT))
			nVUnit   := Val(oDet[nX]:_Prod:_vUnTrib:TEXT)
			//20140222
			nVTotCF  := Val(oDet[nX]:_Prod:_vProd:TEXT) + IIF(Type("oDet[nPrivate]:_Prod:_vOutro") == "U",0,VAL(oDet[nX]:_Prod:_vOutro:TEXT))
		EndIf

		nQtd     	:= Val(oDet[nX]:_Prod:_qTrib:TEXT)

		// Diogo pediu para mudar unidade da nota.
		cUn		 := oDet[nX]:_Prod:_uCom:TEXT
		nQtd	 := Val(oDet[nX]:_Prod:_qCom:TEXT)
		nVUnit   := Val(oDet[nX]:_Prod:_vUnCom:TEXT)

		//20190207
		nValDesc := IIF(Type("oDet[nPrivate]:_Prod:_vDESC")=="U",0,VAL(oDet[nX]:_Prod:_vDESC:TEXT))
		nBaseICM 	:= 0
		nValICM  	:= 0
		nValIPI  	:= 0
		nPICM    	:= 0
		nPIPI    	:= 0
		oImposto 	:= oDet[nX]
		cSitTrib 	:= ""

		lPontilhado	:= .F.
		If Type("oImposto:_Imposto")<>"U"
			If Type("oImposto:_Imposto:_ICMS")<>"U"
				nLenSit := Len(aSitTrib)
				For nY := 1 To nLenSit
					nPrivate2 := nY
					If Type("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nPrivate2])<>"U" .Or. Type("oImposto:_Imposto:_ICMS:_ICMSST")<>"U"
						If Type("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nPrivate2]+":_VBC:TEXT")<>"U"
							nBaseICM := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_VBC:TEXT"))
							nValICM  := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_vICMS:TEXT"))
							nPICM    := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_PICMS:TEXT"))
						ElseIf Type("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nPrivate2]+":_MOTDESICMS") <> "U" .And. Type("oImposto:_PROD:_VDESC:TEXT") <> "U"   //SINIEF 25/12, efeitos a partir de 20.12.12
							If oNF:_INFNFE:_VERSAO:TEXT >= "3.10" .and. &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_CST:TEXT") <> "40"
								If AllTrim(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_motDesICMS:TEXT")) == "7" .And. &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_CST:TEXT") == "30"
									nValICM  := 0
								Else
									nValICM  := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_vICMSDESON:TEXT"))
								EndIf
							Elseif &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_CST:TEXT") <> "40"
								If AllTrim(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_motDesICMS:TEXT")) == "7" .And. &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_CST:TEXT") == "30"
									nValICM  := 0
								Else
									nValICM  := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_vICMS:TEXT"))
								EndIf
							EndIf
						EndIf
						If Type("oImposto:_Imposto:_ICMS:_ICMSST")<>"U" // Tratamento para 4.0
							cSitTrib := &("oImposto:_Imposto:_ICMS:_ICMSST:_ORIG:TEXT")
							cSitTrib += &("oImposto:_Imposto:_ICMS:_ICMSST:_CST:TEXT")
						Else
							cSitTrib := &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_ORIG:TEXT")
							cSitTrib += &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_CST:TEXT")
						EndIf
					EndIf
				Next nY

				//Tratamento para o ICMS para optantes pelo Simples Nacional
				If Type("oEmitente:_CRT") <> "U" .And. oEmitente:_CRT:TEXT == "1"
					nLenSit := Len(aSitSN)
					For nY := 1 To nLenSit
						nPrivate2 := nY
						If Type("oImposto:_Imposto:_ICMS:_ICMSSN"+aSitSN[nPrivate2])<>"U"
							If Type("oImposto:_Imposto:_ICMS:_ICMSSN"+aSitSN[nPrivate2]+":_VBC:TEXT")<>"U"
								nBaseICM := Val(&("oImposto:_Imposto:_ICMS:_ICMSSN"+aSitSN[nY]+":_VBC:TEXT"))
								nValICM  := Val(&("oImposto:_Imposto:_ICMS:_ICMSSN"+aSitSN[nY]+":_vICMS:TEXT"))
								nPICM    := Val(&("oImposto:_Imposto:_ICMS:_ICMSSN"+aSitSN[nY]+":_PICMS:TEXT"))
							EndIf
							cSitTrib := &("oImposto:_Imposto:_ICMS:_ICMSSN"+aSitSN[nY]+":_ORIG:TEXT")
							cSitTrib += &("oImposto:_Imposto:_ICMS:_ICMSSN"+aSitSN[nY]+":_CSOSN:TEXT")
						EndIf
					Next nY
				EndIf

			EndIf
			If Type("oImposto:_Imposto:_IPI")<>"U"
				If Type("oImposto:_Imposto:_IPI:_IPITrib:_vIPI:TEXT")<>"U"
					nValIPI := Val(oImposto:_Imposto:_IPI:_IPITrib:_vIPI:TEXT)
				EndIf
				If Type("oImposto:_Imposto:_IPI:_IPITrib:_pIPI:TEXT")<>"U"
					nPIPI   := Val(oImposto:_Imposto:_IPI:_IPITrib:_pIPI:TEXT)
				EndIf
			EndIf
		EndIf

		//nMaxCod := MaxCod(oDet[nX]:_Prod:_cProd:TEXT, 50)

		nMaxCod := MaxCod(oDet[nX]:_Prod:_cProd:TEXT, 40) //20210215 - Marchi - Alterado para quebrar a linha do cód. produto quando atingir 8 caracteres.

		// Tratamento para quebrar os digitos dos valores
	/*
	aAux := {}
	AADD(aAux, AllTrim(TransForm(nQtd,TM(nQtd,TamSX3("D2_QUANT")[1],TamSX3("D2_QUANT")[2]))))
	AADD(aAux, AllTrim(TransForm(nVUnit,TM(nVUnit,TamSX3("D2_PRCVEN")[1],TamSX3("D2_PRCVEN")[2]))))
	AADD(aAux, AllTrim(TransForm(nVTotal,TM(nVTotal,TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2]))))
	AADD(aAux, AllTrim(TransForm(nBaseICM,TM(nBaseICM,TamSX3("D2_BASEICM")[1],TamSX3("D2_BASEICM")[2]))))
	AADD(aAux, AllTrim(TransForm(nValICM,TM(nValICM,TamSX3("D2_VALICM")[1],TamSX3("D2_VALICM")[2]))))
	AADD(aAux, AllTrim(TransForm(nValIPI,TM(nValIPI,TamSX3("D2_VALIPI")[1],TamSX3("D2_BASEIPI")[2]))))

	aadd(aItens,{;
		SubStr(oDet[nX]:_Prod:_cProd:TEXT,1,nMaxCod),;
		SubStr(NoChar(oDet[nX]:_Prod:_xProd:TEXT,lConverte),1,nMaxDes),;
		IIF(Type("oDet[nPrivate]:_Prod:_NCM")=="U","",oDet[nX]:_Prod:_NCM:TEXT),;
		cSitTrib,;
		oDet[nX]:_Prod:_CFOP:TEXT,;
		oDet[nX]:_Prod:_utrib:TEXT,;
		SubStr(aAux[1], 1, PosQuebrVal(aAux[1])),;
		SubStr(aAux[2], 1, PosQuebrVal(aAux[2])),;
		SubStr(aAux[3], 1, PosQuebrVal(aAux[3])),;
		SubStr(aAux[4], 1, PosQuebrVal(aAux[4])),;
		SubStr(aAux[5], 1, PosQuebrVal(aAux[5])),;
		SubStr(aAux[6], 1, PosQuebrVal(aAux[6])),;
		AllTrim(TransForm(nPICM,"@r 99.99%")),;
		AllTrim(TransForm(nPIPI,"@r 99.99%"));
	})*/
	
	//INICIO PARA CODIGO ESPECIFICO DIWIBOM //2013
	If .F. //Marcelo Retirado mensagem temporariamente, ver como Diogo - Len(_aCfo) > 1
		_nTotCfo += nVTotCF
		If _cCfo != oDet[nX]:_Prod:_CFOP:TEXT
			_nTotCfo-= nVTotCF
			aadd(aItens,{"",;
			"** Total CFOP   "+Transform(_cCfo, "@R 9.999")+" = R$ "+Transform(_nTotCfo, TM(nVTotal,TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2])),;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			""})
			_cCfo := oDet[nX]:_Prod:_CFOP:TEXT
			_nTotCfo := nVTotCF
			aadd(aItens,{"",;
			"Natureza: "+Transform(_cCfo, "@R 9.999")+" - "+Capital(fBuscaCpo("SX5", 1,xFilial("SX5")+"13"+_cCfo, "X5_DESCRI")),;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			""})
		EndIf
	EndIf

	If nX > 1
		
		cProduto := oDet[nX]:_Prod:_cProd:TEXT
		cProdAnt := oDet[nX-1]:_Prod:_cProd:TEXT

		cPrdOrdemAnt := GetAdvFVal( "SB1", "B1_ORDBAU", FwXFilial("SB1") + cProdAnt , 1, "  " )            
		cPrdOrdem := GetAdvFVal( "SB1", "B1_ORDBAU", FwXFilial("SB1") + cProduto , 1, "  " )            

		//Pontilhado na troca de grupo
		If cPrdOrdemAnt <> cPrdOrdem .AND. !EMPTY(cPrdOrdem)
			aadd(aItens,{Replicate("- ",6),;
						Replicate("- ",MAXITEMC),;
						Replicate("- ",12),;
						Replicate("- ",07),;
						Replicate("- ",03),;
						Replicate("- ",04),;
						Replicate("- ",03),;
						Replicate("- ",10),;
						Replicate("- ",10),;
						Replicate("- ",10),;
						Replicate("- ",08),;
						Replicate("- ",11),;
						Replicate("- ",08),;
						Replicate("- ",06),;
						Replicate("- ",07),;
						Replicate("- ",06)})	
		EndIf
	ENDIF

	//20190207
	aadd(aItens,{SubStr(oDet[nX]:_Prod:_cProd:TEXT,1,nMaxCod),;
		SubStr(NoChar(oDet[nX]:_Prod:_xProd:TEXT,lConverte),1,nMaxDes),;
		IIF(Type("oDet[nPrivate]:_Prod:_cEAN")=="U","",oDet[nX]:_Prod:_cEAN:TEXT),;                 //COLUNA 03 - CODIGO DE BARRAS -> TRATAMENTO ESPECIFICO PARA DIWIBOM   //2013
		IIF(Type("oDet[nPrivate]:_Prod:_NCM")=="U","",oDet[nX]:_Prod:_NCM:TEXT),;
		cSitTrib,;
		oDet[nX]:_Prod:_CFOP:TEXT,;
		cUn,;//oDet[nX]:_Prod:_utrib:TEXT,;
		AllTrim(TransForm(nQtd,TM(nQtd,TamSX3("D2_QUANT")[1],TamSX3("D2_QUANT")[2]))),;
		AllTrim(TransForm(nVUnit,TM(nVUnit,TamSX3("D2_PRCVEN")[1],4))),;
		AllTrim(TransForm(nVTotal,TM(nVTotal,TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2]))),;
		AllTrim(TransForm(nValDesc,TM(nValDesc,TamSX3("D2_DESCON")[1],TamSX3("D2_DESCON")[2]))),;   //COLUNA 11 - DESCONTO -> TRATAMENTO ESPECIFICO PARA DIWIBOM  2013
		AllTrim(TransForm(nBaseICM,TM(nBaseICM,TamSX3("D2_BASEICM")[1],TamSX3("D2_BASEICM")[2]))),;
		AllTrim(TransForm(nValICM,TM(nValICM,TamSX3("D2_VALICM")[1],TamSX3("D2_VALICM")[2]))),;
		AllTrim(TransForm(nValIPI,TM(nValIPI,TamSX3("D2_VALIPI")[1],TamSX3("D2_BASEIPI")[2]))),;
		AllTrim(TransForm(nPICM,"@r 99.99%")),;
		AllTrim(TransForm(nPIPI,"@r 99.99%"));
	})

	
	// Tratamento somente para o estado de MG, para totalizar por CFOP conforme RICMS-MG
	If lUf_MG
		aadd(aItensAux,{;
			SubStr(oDet[nX]:_Prod:_cProd:TEXT,1,nMaxCod),;
			SubStr(NoChar(oDet[nX]:_Prod:_xProd:TEXT,lConverte),1,nMaxDes),;
			IIF(Type("oDet[nPrivate]:_Prod:_NCM")=="U","",oDet[nX]:_Prod:_NCM:TEXT),;
			cSitTrib,;
			oDet[nX]:_Prod:_CFOP:TEXT,;
			oDet[nX]:_Prod:_utrib:TEXT,;
			SubStr(aAux[1], 1, PosQuebrVal(aAux[1])),;
			SubStr(aAux[2], 1, PosQuebrVal(aAux[2])),;
			SubStr(aAux[3], 1, PosQuebrVal(aAux[3])),;
			SubStr(aAux[4], 1, PosQuebrVal(aAux[4])),;
			SubStr(aAux[5], 1, PosQuebrVal(aAux[5])),;
			SubStr(aAux[6], 1, PosQuebrVal(aAux[6])),;
			AllTrim(TransForm(nPICM,"@r 99.99%")),;
			AllTrim(TransForm(nPIPI,"@r 99.99%")),;
			StrZero( ++nSequencia, 4 ),;
			nVTotal;
		})
	Endif
	// Tramento quando houver diferença entre as unidades uCom e uTrib ( SEFAZ MT )
	// Marcelo - Customização Diogo Pediu para desativar essa linha
	If .F. //( oDet[nX]:_Prod:_uTrib:TEXT <> oDet[nX]:_Prod:_uCom:TEXT )

	    lPontilhado := IIf( nLenDet > 1, .T., lPontilhado )

		cUnCom		:= oDet[nX]:_Prod:_uCom:TEXT
		nQtdCom		:= Val(oDet[nX]:_Prod:_qCom:TEXT)
	    nVUnitCom	:= Val(oDet[nX]:_Prod:_vUnCom:TEXT)

		aAuxCom := {}
		AADD(aAuxCom, AllTrim(TransForm(nQtdCom,TM(nQtdCom,TamSX3("D2_QUANT")[1],TamSX3("D2_QUANT")[2]))))
		AADD(aAuxCom, AllTrim(TransForm(nVUnitCom,TM(nVUnitCom,TamSX3("D2_PRCVEN")[1],TamSX3("D2_PRCVEN")[2]))))

		If lUf_MG
			aadd(aItensAux,{;
				"",;
				"",;
				"",;
				"",;
				oDet[nX]:_Prod:_CFOP:TEXT,;
				cUnCom,;
				SubStr(aAuxCom[1], 1, PosQuebrVal(aAuxCom[1])),;
				SubStr(aAuxCom[2], 1, PosQuebrVal(aAuxCom[2])),;
				"",;
				"",;
				"",;
				"",;
				"",;
				"",;
				StrZero( ++nSequencia, 4 ),;
				0;
			})
		else
			aadd(aItens,{;
				"",;
				"",;
				"",;
				"",;
				"",;
				"",; //Marcelo - Erro
				cUnCom,;
				SubStr(aAuxCom[1], 1, PosQuebrVal(aAuxCom[1])),;
				"",; //Marcelo - Erro
				SubStr(aAuxCom[2], 1, PosQuebrVal(aAuxCom[2])),;
				"",;
				"",;
				"",;
				"",;
				"",;
				"";
			})
		endif

	Endif

	cAuxItem := AllTrim(SubStr(oDet[nX]:_Prod:_cProd:TEXT,nMaxCod+1))
	cAux     := AllTrim(SubStr(NoChar(oDet[nX]:_Prod:_xProd:TEXT,lConverte),(nMaxDes+1)))
	/*
	aAux[1]  := SubStr(aAux[1], PosQuebrVal(aAux[1]) + 1)
	aAux[2]  := SubStr(aAux[2], PosQuebrVal(aAux[2]) + 1)
	aAux[3]  := SubStr(aAux[3], PosQuebrVal(aAux[3]) + 1)
	aAux[4]  := SubStr(aAux[4], PosQuebrVal(aAux[4]) + 1)
	aAux[5]  := SubStr(aAux[5], PosQuebrVal(aAux[5]) + 1)
	aAux[6]  := SubStr(aAux[6], PosQuebrVal(aAux[6]) + 1)*/

	While !Empty(cAux) .Or. !Empty(cAuxItem)// .Or. !Empty(aAux[1]) .Or. !Empty(aAux[2]) .Or. !Empty(aAux[3]) .Or. !Empty(aAux[4]) .Or. !Empty(aAux[5]) .Or. !Empty(aAux[6])
		nMaxCod := MaxCod(cAuxItem, 50)
		
		/*
		aadd(aItens,{;
			SubStr(cAuxItem,1,nMaxCod),;
			SubStr(cAux,1,nMaxDes),;
			"",;
			"",;
			"",;
			"",;
			SubStr(aAux[1], 1, PosQuebrVal(aAux[1])),;
			SubStr(aAux[2], 1, PosQuebrVal(aAux[2])),;
			SubStr(aAux[3], 1, PosQuebrVal(aAux[3])),;
			SubStr(aAux[4], 1, PosQuebrVal(aAux[4])),;
			SubStr(aAux[5], 1, PosQuebrVal(aAux[5])),;
			SubStr(aAux[6], 1, PosQuebrVal(aAux[6])),;
			"",;
			"",;
			"",;
		})*/
		//20190207
		aadd(aItens,{SubStr(cAuxItem,1,nMaxCod),;
			SubStr(cAux,1,nMaxDes),;
			"",;                                                  
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			""})

		If lUf_MG
			aadd(aItensAux,{;
				SubStr(cAuxItem,1,nMaxCod),;
				SubStr(cAux,1,nMaxDes),;
				"",;
				"",;
				oDet[nX]:_Prod:_CFOP:TEXT,;
				"",;
				SubStr(aAux[1], 1, PosQuebrVal(aAux[1])),;
				SubStr(aAux[2], 1, PosQuebrVal(aAux[2])),;
				SubStr(aAux[3], 1, PosQuebrVal(aAux[3])),;
				SubStr(aAux[4], 1, PosQuebrVal(aAux[4])),;
				SubStr(aAux[5], 1, PosQuebrVal(aAux[5])),;
				SubStr(aAux[6], 1, PosQuebrVal(aAux[6])),;
				"",;
				"",;
				StrZero( ++nSequencia, 4 ),;
				0;
			})
		Endif

		// Popula as informações para as próximas linhas adicionais
		cAux        := SubStr(cAux,(nMaxDes+1))
		cAuxItem    := SubStr(cAuxItem,nMaxCod+1)
		/*
		aAux[1]     := SubStr(aAux[1], PosQuebrVal(aAux[1]) + 1)
		aAux[2]     := SubStr(aAux[2], PosQuebrVal(aAux[2]) + 1)
		aAux[3]     := SubStr(aAux[3], PosQuebrVal(aAux[3]) + 1)
		aAux[4]     := SubStr(aAux[4], PosQuebrVal(aAux[4]) + 1)
		aAux[5]     := SubStr(aAux[5], PosQuebrVal(aAux[5]) + 1)
		aAux[6]     := SubStr(aAux[6], PosQuebrVal(aAux[6]) + 1)*/
		lPontilhado := .T.
	EndDo

	If (Type("oNf:_infnfe:_det[nPrivate]:_Infadprod:TEXT") <> "U" .Or. Type("oNf:_infnfe:_det:_Infadprod:TEXT") <> "U") .And. ( lImpAnfav .Or. lImpInfAd )
		If at("<", AllTrim(SubStr(oDet[nX]:_Infadprod:TEXT,1))) <> 0
			cAux := stripTags(AllTrim(SubStr(oDet[nX]:_Infadprod:TEXT,1)), .T.) + " "
			cAux += stripTags(AllTrim(SubStr(oDet[nX]:_Infadprod:TEXT,1)), .F.)
		else
			cAux := stripTags(AllTrim(SubStr(oDet[nX]:_Infadprod:TEXT,1)), .T.)
		endIf

		While !Empty(cAux)
			aadd(aItens,{;
				"",;
				SubStr(cAux,1,nMaxDes),;
				"",;
				"",;
				"",;
				"",;
				"",;
				"",;
				"",;
				"",;
				"",;
				"",;
				"",;
				"",; //Marcelo - Erro
				"",; //Marcelo - Erro
				"";
			})
			If lUf_MG
				aadd(aItensAux,{;
					"",;
					SubStr(cAux,1,nMaxDes),;
					"",;
					"",;
					oDet[nX]:_Prod:_CFOP:TEXT,;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					StrZero( ++nSequencia, 4 ),;
					0;
				})
			Endif
			cAux := SubStr(cAux,(nMaxDes + 1))
	    	lPontilhado := .T.
		EndDo
	EndIf
	If .F. //lPontilhado //Marcelo erro
		aadd(aItens,{Replicate("- ",12),;
					Replicate("- ",MAXITEMC),;
					Replicate("- ",12),;
					Replicate("- ",05),;
					Replicate("- ",07),;
					Replicate("- ",05),;
					Replicate("- ",08),;
					Replicate("- ",10),;
					Replicate("- ",10),;
					Replicate("- ",10),;
					Replicate("- ",08),;
					Replicate("- ",11),;
					Replicate("- ",08),;
					Replicate("- ",06),;
					Replicate("- ",07),;
					Replicate("- ",06)})

		If lUf_MG
			aadd(aItensAux,{;
				"-",;
				"-",;
				"-",;
				"-",;
				oDet[nX]:_Prod:_CFOP:TEXT,;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				StrZero( ++nSequencia, 4 ),;
				0;
			})
		Endif
	EndIf

Next nZ

//----------------------------------------------------------------------------------
// Tratamento somente para o estado de MG, para totalizar por CFOP conforme RICMS-MG
//----------------------------------------------------------------------------------
If lUf_MG

	If 	Len( aItensAux ) > 0

		aItensAux	:= aSort( aItensAux,,, { |x,y| x[5]+x[15] < y[5]+y[15] } )

		nSubTotal	:= 0

		aItens		:= {}

		cCfop		:= aItensAux[1,5]
		cCfopAnt	:= aItensAux[1,5]

		For nX := 1 To Len( aItensAux )

			aArray		:= ARRAY(14)

			aArray[01]	:= aItensAux[nX,01]
			aArray[02]	:= aItensAux[nX,02]
			aArray[03]	:= aItensAux[nX,03]
			aArray[04]	:= aItensAux[nX,04]

			If Empty( aItensAux[nX,03] ) .Or. aItensAux[nX,03] == "-"
				aArray[05] := ""
			Else
				aArray[05] := aItensAux[nX,05]
			Endif

			aArray[06]	:= aItensAux[nX,06]
			aArray[07]	:= aItensAux[nX,07]
			aArray[08]	:= aItensAux[nX,08]
			aArray[09]	:= aItensAux[nX,09]
			aArray[10]	:= aItensAux[nX,10]
			aArray[11]	:= aItensAux[nX,11]
			aArray[12]	:= aItensAux[nX,12]
			aArray[13]	:= aItensAux[nX,13]
			aArray[14]	:= aItensAux[nX,14]

			If aItensAux[nX,5] == cCfop

				aadd( aItens, {;
					aArray[01],;
					aArray[02],;
					aArray[03],;
					aArray[04],;
					aArray[05],;
					aArray[06],;
					aArray[07],;
					aArray[08],;
					aArray[09],;
					aArray[10],;
					aArray[11],;
					aArray[12],;
					aArray[13],;
					aArray[14];
				} )

				nSubTotal += aItensAux[nX,16]

			Else

				aadd(aItens,{;
					"-",;
					"-",;
					"-",;
					"-",;
					"-",;
					"-",;
					"-",;
					"-",;
					"-",;
					"-",;
					"-",;
					"-",;
					"-",;
					"-",; //Marcelo - Erro
					"-",; //Marcelo - Erro
					"-";
				})

				aadd(aItens,{;
					"",;
					"SUB-TOTAL",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					AllTrim(TransForm(nSubTotal,TM(nSubTotal,TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2]))),;
					"",;
					"",;
					"",;
					"",;
					"",; //Marcelo - Erro
					"",; //Marcelo - Erro
					"";
				})

				aadd(aItens,{;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",; //Marcelo - Erro
					"",; //Marcelo - Erro
					"";
				})

				cCfop 		:= aItensAux[nX,05]
				nSubTotal 	:= aItensAux[nX,16]

				aadd( aItens, {;
					aArray[01],;
					aArray[02],;
					aArray[03],;
					aArray[04],;
					aArray[05],;
					aArray[06],;
					aArray[07],;
					aArray[08],;
					aArray[09],;
					aArray[10],;
					aArray[11],;
					aArray[12],;
					aArray[13],;
					aArray[14];
				} )

			Endif

		Next nX

		If cCfopAnt <> cCfop .And. nSubTotal > 0

			aadd(aItens,{;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",;
				"-",; //Marcelo - Erro
				"-",; //Marcelo - Erro
				"-";
			})

			aadd(aItens,{;
				"",;
				"SUB-TOTAL",;
				"",;
				"",;
				"",;
				"",;
				"",;
				"",;
				AllTrim(TransForm(nSubTotal,TM(nSubTotal,TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2]))),;
				"",;
				"",;
				"",;
				"",;
				"",; //Marcelo - Erro
				"",; //Marcelo - Erro
				"";
			})

		Endif

	Endif

Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro ISSQN                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aISSQN := {"","","",""}
If Type("oEmitente:_IM:TEXT")<>"U"
	aISSQN[1] := oEmitente:_IM:TEXT
EndIf
If Type("oTotal:_ISSQNtot")<>"U"
	aISSQN[2] := Transform(Val(oTotal:_ISSQNtot:_vServ:TEXT),"@e 999,999,999.99")
	aISSQN[3] := Transform(Val(oTotal:_ISSQNtot:_vBC:TEXT),"@e 999,999,999.99")
	If Type("oTotal:_ISSQNtot:_vISS:TEXT") <> "U"
		aISSQN[4] := Transform(Val(oTotal:_ISSQNtot:_vISS:TEXT),"@e 999,999,999.99")
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro de informacoes complementares                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Type("oIdent:_DHCONT:TEXT")<>"U"
	cDhCont:= oIdent:_DHCONT:TEXT
EndIf
If Type("oIdent:_XJUST:TEXT")<>"U"
	cXJust:=oIdent:_XJUST:TEXT
EndIf

aMensagem := {}
If Type("oIdent:_tpAmb:TEXT")<>"U" .And. oIdent:_tpAmb:TEXT=="2"
	cAux := "DANFE emitida no ambiente de homologação - SEM VALOR FISCAL"
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
		cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
	EndDo
EndIf

If Type("oNF:_InfNfe:_infAdic:_infAdFisco:TEXT")<>"U"
	cAux := oNF:_InfNfe:_infAdic:_infAdFisco:TEXT
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
		cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
	EndDo
EndIf

If !Empty(cCodAutSef) .AND. oIdent:_tpEmis:TEXT<>"4"
	cAux := "Protocolo: "+cCodAutSef
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
		cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
	EndDo
ElseIf !Empty(cCodAutSef) .AND. oIdent:_tpEmis:TEXT=="4" .AND. cModalidade $ "1"
	cAux := "Protocolo: "+cCodAutSef
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
		cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
	EndDo
	cAux := "DANFE emitida anteriormente em contingência DPEC"
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
		cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
	EndDo
EndIf

If !Empty(cCodAutDPEC) .And. oIdent:_tpEmis:TEXT=="4"
	cAux := "Número de Registro DPEC: "+cCodAutDPEC
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
		cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
	EndDo
EndIf

If (Type("oIdent:_tpEmis:TEXT")<>"U" .And. !oIdent:_tpEmis:TEXT$"1,4")
	cAux := "DANFE emitida em contingência"
	If !Empty(cXJust) .and. !Empty(cDhCont) .and. oIdent:_tpEmis:TEXT$"6,7"// SVC-AN e SVC-RS Deve ser impresso o xjust e dhcont
		cAux += " Motivo da adoção da contingência: "+cXJust+ " Data e hora de início de utilização: "+cDhCont
	EndIf
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
		cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
	EndDo
ElseIf (!Empty(cModalidade) .And. !cModalidade $ "1,4,5") .And. Empty(cCodAutSef)
	cAux := "DANFE emitida em contingência devido a problemas técnicos - será necessária a substituição."
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
		cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
	EndDo
ElseIf (!Empty(cModalidade) .And. cModalidade $ "5" .And. oIdent:_tpEmis:TEXT=="4")
	cAux := "DANFE impresso em contingência"
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
		cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
	EndDo
	cAux := "DPEC regularmento recebido pela Receita Federal do Brasil."
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
		cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
	EndDo
ElseIf (Type("oIdent:_tpEmis:TEXT")<>"U" .And. oIdent:_tpEmis:TEXT$"5")
	cAux := "DANFE emitida em contingência FS-DA"
	While !Empty(cAux)
		aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
		cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
	EndDo
EndIf

If Type("oNF:_InfNfe:_infAdic:_infCpl:TEXT")<>"U"
	If at("<", oNF:_InfNfe:_infAdic:_InfCpl:TEXT) <> 0
		cAux := stripTags(oNF:_InfNfe:_infAdic:_InfCpl:TEXT, .T.) + " "
		cAux += stripTags(oNF:_InfNfe:_infAdic:_InfCpl:TEXT, .F.)
	else
		cAux := stripTags(oNF:_InfNfe:_infAdic:_InfCpl:TEXT, .T.)
	endIf
	While !Empty(cAux) // Tratamento para mensagem ser usada em negrito depois - Sosys Customização
		cTmp := cAux
		if 'COMPRA B2B PAGAMENTO JA REALIZADO (LM)' $ cAux
			cAux := SubStr(cAux,0, At('COMPRA B2B PAGAMENTO JA REALIZADO (LM)', cAux))
			aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
			cAux := 'COMPRA B2B PAGAMENTO JA REALIZADO (LM)'
			aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
			cAux := SubStr(cTmp, At('COMPRA B2B PAGAMENTO JA REALIZADO (LM)', cTmp) + 39, 9999)
		elseif 'COMPRA B2B PAGAMENTO JA REALIZADO' $ cAux
			cAux := SubStr(cAux,0, At('COMPRA B2B PAGAMENTO JA REALIZADO', cAux))
			aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
			cAux := 'COMPRA B2B PAGAMENTO JA REALIZADO'
			aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
			cAux := SubStr(cTmp, At('COMPRA B2B PAGAMENTO JA REALIZADO', cTmp) + 34, 9999)
		endif 
		
		if !Empty(cAux)
			aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
			cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
		endif
	EndDo
EndIf
/*
dbSelectArea("SF1")
dbSetOrder(1)
If MsSeek(xFilial("SF1")+aNota[5]+aNota[4]+aNota[6]+aNota[7]) .And. SF1->(FieldPos("F1_FIMP"))<>0
	If SF1->F1_TIPO == "D"
		If Type("oNF:_InfNfe:_Total:_icmsTot:_VIPI:TEXT")<>"U"
			cAux := "Valor do Ipi : " + oNF:_InfNfe:_Total:_icmsTot:_VIPI:TEXT
			While !Empty(cAux)
				aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
				cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
			EndDo
		EndIf
	EndIf
	MsUnlock()
	DbSkip()
EndIf
*/

		If MV_PAR04 == 2
			//impressao do valor do desconto calculdo conforme decreto 43.080/02 RICMS-MG
			nRecSF3 := SF3->(Recno())
			SF3->(dbSetOrder(4))
			SF3->(MsSeek(xFilial("SF3")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_DOC+SF2->F2_SERIE))
			While !SF3->(Eof()) .And. SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_DOC+SF2->F2_SERIE == SF3->F3_CLIEFOR+SF3->F3_LOJA+SF3->F3_NFISCAL+SF3->F3_SERIE
				If SF3->(FieldPos("F3_DS43080"))<>0 .And. SF3->F3_DS43080 > 0
					cAux := "Base de calc.reduzida conf.Art.43, Anexo IV, Parte 1, Item 3 do RICMS-MG. Valor da deducao ICMS R$ "
					cAux += Alltrim(Transform(SF3->F3_DS43080,"@e 9,999,999,999,999.99")) + " ref.reducao de base de calculo"
					While !Empty(cAux)
						aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
						cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
					EndDo
				EndIf
				SF3->(dbSkip())
			EndDo
			SF3->(dbGoTo(nRecSF3))
		ElseIf MV_PAR04 == 1
			//impressao do valor do desconto calculdo conforme decreto 43.080/02 RICMS-MG
			dbSelectArea("SF1")
			dbSetOrder(1)
			IF MsSeek(xFilial("SF1")+aNota[5]+aNota[4]+aNota[6]+aNota[7])
				dbSelectArea("SF3")
				dbSetOrder(4)
				If MsSeek(xFilial("SF3")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_DOC+SF1->F1_SERIE)
					If SF3->(FieldPos("F3_DS43080"))<>0 .And. SF3->F3_DS43080 > 0
						cAux := "Base de calc.reduzida conf.Art.43, Anexo IV, Parte 1, Item 3 do RICMS-MG. Valor da deducao ICMS R$ "
						cAux += Alltrim(Transform(SF3->F3_DS43080,"@ze 9,999,999,999,999.99")) + " ref.reducao de base de calculo"
						While !Empty(cAux)
							aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
							cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
						EndDo
					EndIf
				EndIf
			EndIf
		EndIF



		For Nx := 1 to Len(aMensagem)
			NoChar(aMensagem[Nx],lConverte)
		Next

		If Type("oNF:_INFNFE:_IDE:_NFREF")<>"U"
			If Type("oNF:_INFNFE:_IDE:_NFREF") == "A"
				aInfNf := oNF:_INFNFE:_IDE:_NFREF
			Else
				aInfNf := {oNF:_INFNFE:_IDE:_NFREF}
			EndIf

			For nX := 1 to Len(aMensagem)
				If "ORIGINAL"$ Upper(aMensagem[nX])
					lNFori2 := .F.
				EndIf
			Next Nx

			cAux1 := ""
			cAux2 := ""
			For Nx := 1 to Len(aInfNf)
				If Type("aInfNf["+Str(nX)+"]:_REFNFE:TEXT")<>"U" .And. !AllTrim(aInfNf[nx]:_REFNFE:TEXT)$cAux1
					If !"CHAVE"$Upper(cAux1)
						If "65" $ substr (aInfNf[nx]:_REFNFE:TEXT,21,2)
							cAux1 += "Chave de acesso da NFC-E referenciada: "
						Else
							cAux1 += "Chave de acesso da NF-E referenciada: "
						Endif
					EndIf
					cAux1 += aInfNf[nx]:_REFNFE:TEXT+","
				ElseIf Type("aInfNf["+Str(nX)+"]:_REFNF:_NNF:TEXT")<>"U" .And. !AllTrim(aInfNf[nx]:_REFNF:_NNF:TEXT)$cAux2 .And. lNFori2
					If !"ORIGINAL"$Upper(cAux2)
						cAux2 += " Numero da nota original: "
					EndIf
					cAux2 += aInfNf[nx]:_REFNF:_NNF:TEXT+","
				EndIf
			Next

			cAux	:=	""
			If !Empty(cAux1)
				cAux1	:=	Left(cAux1,Len(cAux1)-1)
				cAux 	+= cAux1
			EndIf
			If !Empty(cAux2)
				cAux2	:=	Left(cAux2,Len(cAux2)-1)
				cAux 	+= 	Iif(!Empty(cAux),CRLF,"")+cAux2
			EndIf

			While !Empty(cAux)
				aadd(aMensagem,SubStr(cAux,1,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN) - 1, MAXMENLIN)))
				cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, EspacoAt(cAux, MAXMENLIN), MAXMENLIN) + 1)
			EndDo

			For Nx := 1 to Len(aMensagem)
				NoChar(aMensagem[Nx],lConverte)
			Next

		EndIf

		If !Empty(_cMsgCli)
			AADD(aMensagem, _cMsgCli)
		EndIf


//³Quadro "RESERVADO AO FISCO"                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		aResFisco := {}
		nBaseIcm  := 0

		If GetNewPar("MV_BCREFIS",.F.) .And. SuperGetMv("MV_ESTADO")$"PR"
			If Val(&("oTotal:_ICMSTOT:_VBCST:TEXT")) <> 0
				cAux := "Substituição Tributária: Art. 471, II e §1º do RICMS/PR: "
				nLenDet := Len(oDet)
				For nX := 1 To nLenDet
					oImposto := oDet[nX]
					If Type("oImposto:_Imposto")<>"U"
						If Type("oImposto:_Imposto:_ICMS")<>"U"
							nLenSit := Len(aSitTrib)
							For nY := 1 To nLenSit
								nPrivate2 := nY
								If Type("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nPrivate2])<>"U"
									If Type("oImposto:_IMPOSTO:_ICMS:_ICMS"+aSitTrib[nPrivate2]+":_VBCST:TEXT")<>"U"
										nBaseIcm := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_VBCST:TEXT"))
										cAux += oDet[nX]:_PROD:_CPROD:TEXT + ": BCICMS-ST R$" + AllTrim(TransForm(nBaseICM,TM(nBaseICM,TamSX3("D2_BASEICM")[1],TamSX3("D2_BASEICM")[2]))) + " / "
									Endif
								Endif
							Next nY
						Endif
					Endif
				Next nX
			Endif
			While !Empty(cAux)
				aadd(aResFisco,SubStr(cAux,1,60))
				cAux := SubStr(cAux,IIf(EspacoAt(cAux, MAXMENLIN) > 1, 59, MAXMENLIN) +2)
			EndDo
		Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calculo do numero de folhas                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nFolhas	  := 1
		nLenItens := Len(aItens) - MAXITEM // Todos os produtos/serviços excluindo a primeira página
		nMsgCompl := Len(aMensagem) - MAXMSG // Todas as mensagens complementares excluindo a primeira página
		lFlag     := .T.
		While lFlag
			// Caso existam produtos/serviços e mensagens complementares a serem escritas
			If nLenItens > 0 .And. nMsgCompl > 0
				nFolhas++
				// Se estiver habilitado frente e verso e for uma página impar
				If MV_PAR05 == 1 .And. (nFolhas % 2) == 0
					nLenItens -= MAXITEMP3
				Else
					nLenItens -= MAXITEMP2
					nMsgCompl -= MAXMSG
				EndIf
				// Caso existam apenas mensagens complementares a serem escritas
			ElseIf nLenItens <= 0 .And. nMsgCompl > 0
				nFolhas++
				nMsgCompl := 0
				// Caso existam apenas produtos/serviços a serem escritos
			ElseIf nLenItens > 0 .And. nMsgCompl <= 0
				nFolhas++
				// Se estiver habilitado frente e verso e for uma página impar
				If MV_PAR05 == 1 .And. (nFolhas % 2) == 0
					nLenItens -= MAXITEMP3
				Else
					nLenItens -= MAXITEMP2F
				EndIf
				// Se não tiver mais nada a ser escrito fecha a contagem
			Else
				lFlag := .F.
			EndIf
		EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao do objeto grafico                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oDanfe == Nil
			lPreview := .T.
			oDanfe 	:= FWMSPrinter():New("DANFE", IMP_PDF)
			oDanfe:SetPortrait()
			oDanfe:Setup()
		EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao da pagina do objeto grafico                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oDanfe:StartPage()
		nHPage := oDanfe:nHorzRes()
		nHPage *= (300/PixelX) //Oficial 300
		nHPage -= HMARGEM
		nVPage := oDanfe:nVertRes()
		nVPage *= (300/PixelY)
		nVPage -= VBOX

	//oDanfe:Say(55,00, Replicate("-",315), oFont07:oFont)		// Cria a linha pontilhada para destaque do cabeçalho  2750  2751 2752

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Box - Recibo de entrega                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		oDanfe:Box(000,000,010,501)
		oDanfe:Say(006, 002, "RECEBEMOS DE "+NoChar(oEmitente:_xNome:Text,lConverte)+" OS PRODUTOS CONSTANTES DA NOTA FISCAL INDICADA AO LADO", oFont07:oFont)
		oDanfe:Box(009,000,037,101)
		oDanfe:Say(017, 002, "DATA DE RECEBIMENTO", oFont07N:oFont)
		oDanfe:Box(009,100,037,500)
		oDanfe:Say(017, 102, "IDENTIFICAÇÃO E ASSINATURA DO RECEBEDOR", oFont07N:oFont)
		oDanfe:Box(000,500,037,603)
		oDanfe:Say(007, 542, "NF-e", oFont08N:oFont)
		oDanfe:Say(017, 510, "N. "+StrZero(Val(oIdent:_NNf:Text),9), oFont08:oFont)
		oDanfe:Say(027, 510, "SÉRIE "+SubStr(oIdent:_Serie:Text,1,3), oFont08:oFont)
		oDanfe:Say(035, 510, "CANHOTO "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2), oFont08:oFont) //TRATAMENTO ESPECIFICO PARA DIWIBOM  2019

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 1 IDENTIFICACAO DO EMITENTE                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSomaLin := 025
		oDanfe:Box(042+nSomaLin,000,137+nSomaLin,250)
		oDanfe:Say(052+nSomaLin,098, "Identificação do emitente",oFont12N:oFont)
		nLinCalc	:=	065+nSomaLin
		cStrAux		:=	AllTrim(NoChar(oEmitente:_xNome:Text,lConverte))
		nForTo		:=	Len(cStrAux)/25
		nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
		For nX := 1 To nForTo
			oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*25)+1),25), oFont12N:oFont )
			nLinCalc+=10
		Next nX

		cStrAux		:=	AllTrim(NoChar(oEmitente:_EnderEmit:_xLgr:Text,lConverte))+", "+AllTrim(oEmitente:_EnderEmit:_Nro:Text)
		nForTo		:=	Len(cStrAux)/40
		nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
		For nX := 1 To nForTo
			oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont)
			nLinCalc+=10
		Next nX

		If Type("oEmitente:_EnderEmit:_xCpl") <> "U"
			cStrAux		:=	"Complemento: "+AllTrim(NoChar(oEmitente:_EnderEmit:_xCpl:TEXT,lConverte))
			nForTo		:=	Len(cStrAux)/40
			nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
			For nX := 1 To nForTo
				oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont)
				nLinCalc+=10
			Next nX

			cStrAux		:=	AllTrim(oEmitente:_EnderEmit:_xBairro:Text)
			If Type("oEmitente:_EnderEmit:_Cep")<>"U"
				cStrAux		+=	" Cep:"+TransForm(oEmitente:_EnderEmit:_Cep:Text,"@r 99999-999")
			EndIf
			nForTo		:=	Len(cStrAux)/40
			nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
			For nX := 1 To nForTo
				oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont)
				nLinCalc+=10
			Next nX
			oDanfe:Say(nLinCalc,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont)
			nLinCalc+=10
			oDanfe:Say(nLinCalc,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont)
			nLinCalc+=10

			oDanfe:Say(nLinCalc,098, IIF(FwCodEmp() == '01',"WWW.DIWIBOM.COM.BR",""),oFont08N:oFont)		         //2019   //20201120 - Marchi E-mail da DIWIBOM deve aparecer apenas na empresa 01
		Else
			oDanfe:Say(nLinCalc,098, NoChar(oEmitente:_EnderEmit:_xBairro:Text,lConverte)+" Cep:"+TransForm(IIF(Type("oEmitente:_EnderEmit:_Cep")=="U","",oEmitente:_EnderEmit:_Cep:Text),"@r 99999-999"),oFont08N:oFont)
			nLinCalc+=10
			oDanfe:Say(nLinCalc,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont)
			nLinCalc+=10
			oDanfe:Say(nLinCalc,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont)
			nLinCalc+=10
			oDanfe:Say(nLinCalc,098,IIF(FwCodEmp() == '01',"WWW.DIWIBOM.COM.BR",""),oFont08N:oFont)		         //2019  //20201120 - Marchi E-mail da DIWIBOM deve aparecer apenas na empresa 01
		EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 2                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		oDanfe:Box(042+nSomaLin,248,137+nSomaLin,351)
		oDanfe:Say(055+nSomaLin,275, "DANFE",oFont18N:oFont)
		oDanfe:Say(065+nSomaLin,258, "DOCUMENTO AUXILIAR DA",oFont07:oFont)
		oDanfe:Say(075+nSomaLin,258, "NOTA FISCAL ELETRÔNICA",oFont07:oFont)
		oDanfe:Say(085+nSomaLin,266, "0-ENTRADA",oFont08:oFont)
		oDanfe:Say(095+nSomaLin,266, "1-SAÍDA"  ,oFont08:oFont)
		oDanfe:Box(078+nSomaLin,315,095+nSomaLin,325)
		oDanfe:Say(089+nSomaLin,318, oIdent:_TpNf:Text,oFont08N:oFont)
		oDanfe:Say(110+nSomaLin,255,"N. "+StrZero(Val(oIdent:_NNf:Text),9),oFont10N:oFont)
		oDanfe:Say(120+nSomaLin,255,"SÉRIE "+SubStr(oIdent:_Serie:Text,1,3),oFont10N:oFont)
		oDanfe:Say(130+nSomaLin,255,"FOLHA "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2),oFont10N:oFont)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenchimento do Array de UF                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aadd(aUF,{"RO","11"})
		aadd(aUF,{"AC","12"})
		aadd(aUF,{"AM","13"})
		aadd(aUF,{"RR","14"})
		aadd(aUF,{"PA","15"})
		aadd(aUF,{"AP","16"})
		aadd(aUF,{"TO","17"})
		aadd(aUF,{"MA","21"})
		aadd(aUF,{"PI","22"})
		aadd(aUF,{"CE","23"})
		aadd(aUF,{"RN","24"})
		aadd(aUF,{"PB","25"})
		aadd(aUF,{"PE","26"})
		aadd(aUF,{"AL","27"})
		aadd(aUF,{"MG","31"})
		aadd(aUF,{"ES","32"})
		aadd(aUF,{"RJ","33"})
		aadd(aUF,{"SP","35"})
		aadd(aUF,{"PR","41"})
		aadd(aUF,{"SC","42"})
		aadd(aUF,{"RS","43"})
		aadd(aUF,{"MS","50"})
		aadd(aUF,{"MT","51"})
		aadd(aUF,{"GO","52"})
		aadd(aUF,{"DF","53"})
		aadd(aUF,{"SE","28"})
		aadd(aUF,{"BA","29"})
		aadd(aUF,{"EX","99"})

		nHPage := oDanfe:nHorzRes()
		nHPage *= (300/PixelX)
		nHPage -= HMARGEM
		nVPage := oDanfe:nVertRes()
		nVPage *= (300/PixelY)
		nVPage -= VBOX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Logotipo                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lMv_Logod
			cGrpCompany	:= AllTrim(FWGrpCompany())
			cCodEmpGrp	:= AllTrim(FWCodEmp())
			cUnitGrp	:= AllTrim(FWUnitBusiness())
			cFilGrp		:= AllTrim(FWFilial())

			If !Empty(cUnitGrp)
				cDescLogo	:= cGrpCompany + cCodEmpGrp + cUnitGrp + cFilGrp
			Else
				cDescLogo	:= cEmpAnt + cFilAnt
			EndIf

			cLogoD := GetSrvProfString("Startpath","") + "DANFE" + cDescLogo + ".BMP"
			If !File(cLogoD)
				cLogoD	:= GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + ".BMP"
				If !File(cLogoD)
					lMv_Logod := .F.
				EndIf
			EndIf
		EndIf

		If nfolha==1
			If lMv_Logod
				//20190121
				//oDanfe:SayBitmap(045,001,cLogoD,080,090)
				 //oDanfe:SayBitmap(045+nSomaLin,001,cLogoD,080,090) //20220301 
				 oDanfe:SayBitmap(045+nSomaLin,001,"",080,090) //20220301 
			Else
				//20190121
				//oDanfe:SayBitmap(045,001,cLogo,080,090)
				//oDanfe:SayBitmap(045+nSomaLin,001,cLogo,080,090) //20220301  
				oDanfe:SayBitmap(045+nSomaLin,001,"",080,090) //20220301  
			EndIF
		Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Codigo de barra                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		oDanfe:Box(042+nSomaLin,350,088+nSomaLin,603)  ///*20220301
		oDanfe:Box(075+nSomaLin,350,110+nSomaLin,603)
		oDanfe:Say(095+nSomaLin,355,TransForm(SubStr(oNF:_InfNfe:_ID:Text,4),"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999"),oFont12N:oFont)
		oDanfe:Box(105+nSomaLin,350,137+nSomaLin,603)
																		//20220301*/
		If nFolha == 1
			 oDanfe:Say(085+nSomaLin,355,"CHAVE DE ACESSO DA NF-E",oFont12N:oFont) //20220301
			nFontSize := 28
			 oDanfe:Code128C(072+nSomaLin,370,SubStr(oNF:_InfNfe:_ID:Text,4), nFontSize ) // 20220301
		EndIf

		If !Empty(cCodAutDPEC) .And. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"4" .And. !lUsaColab
			cDataEmi := Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",Substr(oNFe:_NFE:_INFNFE:_IDE:_DHEMI:Text,9,2),Substr(oNFe:_NFE:_INFNFE:_IDE:_DEMI:Text,9,2))
			cTPEmis  := "4"

			If Type("oDPEC:_ENVDPEC:_INFDPEC:_RESNFE") <> "U"
				cUF      := aUF[aScan(aUF,{|x| x[1] == oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_UF:Text})][02]
				cValIcm := StrZero(Val(StrTran(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VNF:TEXT,".","")),14)
				cICMSp := iif(Val(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VICMS:TEXT)>0,"1","2")
				cICMSs := iif(Val(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VST:TEXT)>0,"1","2")
			ElseIf type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST") <> "U" //EPEC NFE
				If Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_UF:TEXT") <> "U"
					cUF := aUF[aScan(aUF,{|x| x[1] == oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_UF:TEXT})][02]
				EndIf
				If Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VNF:TEXT") <> "U"
					cValIcm := StrZero(Val(StrTran(oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VNF:TEXT,".","")),14)
				EndIf
				If 	Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VICMS:TEXT") <> "U"
					cICMSp:= IIf(Val(oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VICMS:TEXT) > 0,"1","2")
				EndIf
				If 	Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VST:TEXT") <> "U"
					cICMSs := IIf(Val(oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VST:TEXT )> 0,"1","2")
				EndIf
			EndIf

		ElseIF (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25" .Or. ( (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"4" .And. lUsaColab .And. !Empty(cCodAutDPEC) )
			cUF      := aUF[aScan(aUF,{|x| x[1] == oNFe:_NFE:_INFNFE:_DEST:_ENDERDEST:_UF:Text})][02]
			cDataEmi := Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",Substr(oNFe:_NFE:_INFNFE:_IDE:_DHEMI:Text,9,2),Substr(oNFe:_NFE:_INFNFE:_IDE:_DEMI:Text,9,2))
			cTPEmis  := oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT
			cValIcm  := StrZero(Val(StrTran(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VNF:TEXT,".","")),14)
			cICMSp   := iif(Val(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VICMS:TEXT)>0,"1","2")
			cICMSs   :=iif(Val(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VST:TEXT)>0,"1","2")
		EndIf
		If !Empty(cUF) .And. !Empty(cDataEmi) .And. !Empty(cTPEmis) .And. !Empty(cValIcm) .And. !Empty(cICMSp) .And. !Empty(cICMSs)
			If Type("oNF:_InfNfe:_DEST:_CNPJ:Text")<>"U"
				cCNPJCPF := oNF:_InfNfe:_DEST:_CNPJ:Text
				If cUf == "99"
					cCNPJCPF := STRZERO(val(cCNPJCPF),14)
				EndIf
			ElseIf Type("oNF:_INFNFE:_DEST:_CPF:Text")<>"U"
				cCNPJCPF := oNF:_INFNFE:_DEST:_CPF:Text
				cCNPJCPF := STRZERO(val(cCNPJCPF),14)
			Else
				cCNPJCPF := ""
			EndIf
			cChaveCont += cUF+cTPEmis+cCNPJCPF+cValIcm+cICMSp+cICMSs+cDataEmi
			cChaveCont := cChaveCont+Modulo11(cChaveCont)
		EndIf

		If Empty(cCodAutDPEC)
			If Empty(cChaveCont) 
				 oDanfe:Say(117+nSomaLin,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont) //20220301
				 oDanfe:Say(127+nSomaLin,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont) //20220301
			Endif
		Endif

		If  !Empty(cCodAutDPEC)
			oDanfe:Say(117+nSomaLin,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont) //20220301 
			oDanfe:Say(127+nSomaLin,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont) //20220301 
		Endif

// inicio do segundo codigo de barras ref. a transmissao CONTIGENCIA OFF LINE
		If !Empty(cChaveCont) .And. Empty(cCodAutDPEC) .And. !(Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900)
			If nFolha == 1
				If !Empty(cChaveCont)
					nFontSize := 28
					oDanfe:Code128C(135+nSomaLin,370,cChaveCont, nFontSize ) // 20220301
				EndIf
			Else
				If !Empty(cChaveCont)
					nFontSize := 28
					oDanfe:Code128C(112+nSomaLin,370,cChaveCont, nFontSize ) //20220301
				EndIf
			EndIf
		EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 4                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Inicio teste incluido DIWIBOM   //2019
//----------------------------------------------------------
		xCFO:= {}
		/*For _i:= 1 To Len(xTEs)
			If AScan(xCFO, fBuscaCpo("SF4", 1, xFilial("SF4")+xTES[_i], "F4_CF")) == 0
				AADD(xCFO, {fBuscaCpo("SF4", 1, xFilial("SF4")+xTES[_i], "F4_CF"), fBuscaCpo("SF4", 1, xFilial("SF4")+xTES[_i], "F4_TEXTO")})
			EndIf
		Next _i         
		*/
		For nX := 1 To Len(oDet)
			If aScan(xCFO, oDet[nX]:_Prod:_CFOP:TEXT) == 0
				AADD(xCFO, oDet[nX]:_Prod:_CFOP:TEXT)
			EndIf
		Next nX
//////////////////////////////////////////////////////////////

																				//20220301
		oDanfe:Box(139+nSomaLin,000,162+nSomaLin,603)
		oDanfe:Box(139+nSomaLin,000,162+nSomaLin,350)
		oDanfe:Say(148+nSomaLin,002,"NATUREZA DA OPERAÇÃO",oFont08N:oFont)
		oDanfe:Say(158+nSomaLin,002,oIdent:_NATOP:TEXT,oFont08:oFont)
																					//20220301

		If !Empty(cCodAutDPEC)
			oDanfe:Say(148+nSomaLin,352,"NÚMERO DE REGISTRO DPEC",oFont08N:oFont) //20220301 
		Endif

		If Empty(cCodAutDPEC) .And. (((Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1|6|7")
			oDanfe:Say(148+nSomaLin,352,"PROTOCOLO DE AUTORIZAÇÃO DE USO",oFont08N:oFont) // 20220301 
		Endif
		If((oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25")
			oDanfe:Say(148+nSomaLin,352,"DADOS DA NF-E",oFont08N:oFont) // 20220301 
		Endif
			oDanfe:Say(158+nSomaLin,354,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1|6|7",cCodAutSef+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont) // 20220301 

		nFolha++


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 5                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oDanfe:Box(164+nSomaLin,000,187+nSomaLin,603) //*20220301
		oDanfe:Box(164+nSomaLin,000,187+nSomaLin,200)
		oDanfe:Box(164+nSomaLin,200,187+nSomaLin,400)
		oDanfe:Box(164+nSomaLin,400,187+nSomaLin,603)
		oDanfe:Say(172+nSomaLin,002,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
		oDanfe:Say(180+nSomaLin,002,IIf(Type("oEmitente:_IE:TEXT")<>"U",oEmitente:_IE:TEXT,""),oFont08:oFont)
		oDanfe:Say(172+nSomaLin,205,"INSC.ESTADUAL DO SUBST.TRIB.",oFont08N:oFont)
		oDanfe:Say(180+nSomaLin,205,IIf(Type("oEmitente:_IEST:TEXT")<>"U",oEmitente:_IEST:TEXT,""),oFont08:oFont)
		oDanfe:Say(172+nSomaLin,405,"CNPJ",oFont08N:oFont)
		oDanfe:Say(180+nSomaLin,405,TransForm(oEmitente:_CNPJ:TEXT,IIf(Len(oEmitente:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99")),oFont08:oFont)
																	//20220301*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro destinatário/remetente                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
		Case Type("oDestino:_CNPJ")=="O"
			cAux := TransForm(oDestino:_CNPJ:TEXT,"@r 99.999.999/9999-99")
		Case Type("oDestino:_CPF")=="O"
			cAux := TransForm(oDestino:_CPF:TEXT,"@r 999.999.999-99")
		OtherWise
			cAux := Space(14)
		EndCase


		oDanfe:Say(195+nSomaLin,002,"DESTINATARIO/REMETENTE",oFont08N:oFont) //20220301 
		oDanfe:Box(197+nSomaLin,000,217+nSomaLin,450) ////20220301
		oDanfe:Say(205+nSomaLin,002, "NOME/RAZÃO SOCIAL",oFont08N:oFont) //20220301 
//20190121
//oDanfe:Say(215,002,NoChar(oDestino:_XNome:TEXT,lConverte),oFont08:oFont)
		
		oDanfe:Say(215+nSomaLin,002,NoChar(ALLTRIM(oDestino:_XNome:TEXT)+SPACE(3)+" / "+ALLTRIM(_cNfan)+SPACE(3)+" / "+ALLTRIM(_cCod),lConverte),oFont08:oFont) /*AJUSTE ESPECIFICO DIWIBOM*/ ////20220301
		oDanfe:Box(197+nSomaLin,280,217+nSomaLin,500) ///*20220301
		oDanfe:Say(205+nSomaLin,283,"CNPJ/CPF",oFont08N:oFont)
		oDanfe:Say(215+nSomaLin,283,cAux,oFont08:oFont)
		oDanfe:Say(215+nSomaLin,283,cAux,oFont08:oFont)

		oDanfe:Box(217+nSomaLin,000,237+nSomaLin,500)
		oDanfe:Box(217+nSomaLin,000,237+nSomaLin,260)
		oDanfe:Say(224+nSomaLin,002,"ENDEREÇO",oFont08N:oFont)
		oDanfe:Say(234+nSomaLin,002,aDest[01],oFont08:oFont)
		oDanfe:Box(217+nSomaLin,230,237+nSomaLin,380)
		oDanfe:Say(224+nSomaLin,232,"BAIRRO/DISTRITO",oFont08N:oFont)
		oDanfe:Say(234+nSomaLin,232,aDest[02],oFont08:oFont)
		oDanfe:Box(217+nSomaLin,380,237+nSomaLin,500)
		oDanfe:Say(224+nSomaLin,382,"CEP",oFont08N:oFont)
		oDanfe:Say(234+nSomaLin,382,aDest[03],oFont08:oFont)

		oDanfe:Box(236+nSomaLin,000,257+nSomaLin,500)
		oDanfe:Box(236+nSomaLin,000,257+nSomaLin,180)
		oDanfe:Say(245+nSomaLin,002,"MUNICIPIO",oFont08N:oFont)
		oDanfe:Say(255+nSomaLin,002,aDest[05],oFont08:oFont)
		oDanfe:Box(236+nSomaLin,150,257+nSomaLin,256)
		oDanfe:Say(245+nSomaLin,152,"FONE/FAX",oFont08N:oFont)
		oDanfe:Say(255+nSomaLin,152,aDest[06],oFont08:oFont)
		oDanfe:Box(236+nSomaLin,255,257+nSomaLin,341)
		oDanfe:Say(245+nSomaLin,257,"UF",oFont08N:oFont)
		oDanfe:Say(255+nSomaLin,257,aDest[07],oFont08:oFont)
		oDanfe:Box(236+nSomaLin,340,257+nSomaLin,500)
		oDanfe:Say(245+nSomaLin,342,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
		oDanfe:Say(255+nSomaLin,342,aDest[08],oFont08:oFont)


		oDanfe:Box(197+nSomaLin,502,217+nSomaLin,603)
		oDanfe:Say(205+nSomaLin,504,"DATA DE EMISSÃO",oFont08N:oFont)
		oDanfe:Say(215+nSomaLin,504,Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oIdent:_DHEmi:TEXT),ConvDate(oIdent:_DEmi:TEXT)),oFont08:oFont)
		oDanfe:Box(217+nSomaLin,502,237+nSomaLin,603)
		oDanfe:Say(224+nSomaLin,504,"DATA ENTRADA/SAÍDA",oFont08N:oFont)
		oDanfe:Say(233+nSomaLin,504,Iif( Empty(aDest[4]),"",ConvDate(aDest[4]) ),oFont08:oFont)
		oDanfe:Box(236+nSomaLin,502,257+nSomaLin,603)
		oDanfe:Say(243+nSomaLin,503,"HORA ENTRADA/SAÍDA",oFont08N:oFont)
		oDanfe:Say(252+nSomaLin,503,aHrEnt[01],oFont08:oFont)
		//20220301*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro fatura                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAux := {{{},{},{},{},{},{},{},{},{}}}
		nY := 0
		For nX := 1 To Len(aFaturas)
			nY++
			aadd(Atail(aAux)[nY],aFaturas[nX][1])
			nY++
			aadd(Atail(aAux)[nY],aFaturas[nX][2])
			nY++
			aadd(Atail(aAux)[nY],aFaturas[nX][3])
			nY++
			aadd(Atail(aAux)[nY],aFaturas[nX][4])
			nY++
			aadd(Atail(aAux)[nY],aFaturas[nX][5])
			nY++
			aadd(Atail(aAux)[nY],aFaturas[nX][6])
			nY++
			aadd(Atail(aAux)[nY],aFaturas[nX][7])
			nY++
			aadd(Atail(aAux)[nY],aFaturas[nX][8])
			nY++
			aadd(Atail(aAux)[nY],aFaturas[nX][9])
			If nY >= 9
				nY := 0
			EndIf
		Next nX
							///*20220301
		oDanfe:Say(263+nSomaLin,002,"FATURA",oFont08N:oFont)
		oDanfe:Box(265+nSomaLin,000,296+nSomaLin,068)
		oDanfe:Box(265+nSomaLin,067,296+nSomaLin,134)
		oDanfe:Box(265+nSomaLin,134,296+nSomaLin,202)
		oDanfe:Box(265+nSomaLin,201,296+nSomaLin,268)
		oDanfe:Box(265+nSomaLin,268,296+nSomaLin,335)
		oDanfe:Box(265+nSomaLin,335,296+nSomaLin,403)
		oDanfe:Box(265+nSomaLin,402,296+nSomaLin,469)
		oDanfe:Box(265+nSomaLin,469,296+nSomaLin,537)
		oDanfe:Box(265+nSomaLin,536,296+nSomaLin,603)
								//20220301*/
		nColuna := 002
		If Len(aFaturas) >0
			For nY := 1 To 9
				oDanfe:Say(273+nSomaLin,nColuna,aAux[1][nY][1],oFont08:oFont) //20220301 
				oDanfe:Say(281+nSomaLin,nColuna,aAux[1][nY][2],oFont08:oFont) //20220301 
				oDanfe:Say(289+nSomaLin,nColuna,aAux[1][nY][3],oFont08:oFont) //20220301 
				nColuna:= nColuna+67
			Next nY
		Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo do imposto                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oDanfe:Say(305+nSomaLin,002,"CALCULO DO IMPOSTO",oFont08N:oFont) // 20220301 
		oDanfe:Box(307+nSomaLin,000,330+nSomaLin,121) // 20220301 
		oDanfe:Say(316+nSomaLin,002,"BASE DE CALCULO DO ICMS",oFont08N:oFont) //20220301 
		If cMVCODREG $ "2|3"
			oDanfe:Say(326+nSomaLin,002,aTotais[01],oFont08:oFont) //20220301 
		ElseIf lImpSimpN
			oDanfe:Say(326+nSomaLin,002,aSimpNac[01],oFont08:oFont) //20220301
		Endif
			oDanfe:Box(307+nSomaLin,120,330+nSomaLin,200) //20220301 
			oDanfe:Say(316+nSomaLin,125,"VALOR DO ICMS",oFont08N:oFont) //20220301 
		If cMVCODREG $ "2|3"
			oDanfe:Say(326+nSomaLin,125,aTotais[02],oFont08:oFont) //20220301 
		ElseIf lImpSimpN
			 oDanfe:Say(326+nSomaLin,125,aSimpNac[02],oFont08:oFont) //20220301
		Endif
///*20220301
		oDanfe:Box(307+nSomaLin,199,330+nSomaLin,360)
		oDanfe:Say(316+nSomaLin,200,"BASE DE CALCULO DO ICMS SUBSTITUIÇÃO",oFont08N:oFont)
		oDanfe:Say(326+nSomaLin,202,aTotais[03],oFont08:oFont)
		oDanfe:Box(307+nSomaLin,360,330+nSomaLin,490)
		oDanfe:Say(316+nSomaLin,363,"VALOR DO ICMS SUBSTITUIÇÃO",oFont08N:oFont)
		oDanfe:Say(326+nSomaLin,363,aTotais[04],oFont08:oFont)
		oDanfe:Box(307+nSomaLin,490,330+nSomaLin,603)
		oDanfe:Say(316+nSomaLin,491,"VALOR TOTAL DOS PRODUTOS",oFont08N:oFont)
		oDanfe:Say(327+nSomaLin,491,aTotais[05],oFont08:oFont)


		oDanfe:Box(330+nSomaLin,000,353+nSomaLin,110)
		oDanfe:Say(339+nSomaLin,002,"VALOR DO FRETE",oFont08N:oFont)
		oDanfe:Say(349+nSomaLin,002,aTotais[06],oFont08:oFont)
		oDanfe:Box(330+nSomaLin,100,353+nSomaLin,190)
		oDanfe:Say(339+nSomaLin,102,"VALOR DO SEGURO",oFont08N:oFont)
		oDanfe:Say(349+nSomaLin,102,aTotais[07],oFont08:oFont)
		oDanfe:Box(330+nSomaLin,190,353+nSomaLin,290)
		oDanfe:Say(339+nSomaLin,194,"DESCONTO",oFont08N:oFont)
		oDanfe:Say(349+nSomaLin,194,aTotais[08],oFont08:oFont)
		oDanfe:Box(330+nSomaLin,290,353+nSomaLin,415)
		oDanfe:Say(339+nSomaLin,295,"OUTRAS DESPESAS ACESSÓRIAS",oFont08N:oFont)
		oDanfe:Say(349+nSomaLin,295,aTotais[09],oFont08:oFont)
		oDanfe:Box(330+nSomaLin,414,353+nSomaLin,500)
		oDanfe:Say(339+nSomaLin,420,"VALOR DO IPI",oFont08N:oFont)
		oDanfe:Say(349+nSomaLin,420,aTotais[10],oFont08:oFont)
		oDanfe:Box(330+nSomaLin,500,353+nSomaLin,603)
		oDanfe:Say(339+nSomaLin,506,"VALOR TOTAL DA NOTA",oFont08N:oFont)
		oDanfe:Say(349+nSomaLin,506,aTotais[11],oFont08:oFont)
		//20220301*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transportador/Volumes transportados                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//*20220301
		oDanfe:Say(361+nSomaLin,002,"TRANSPORTADOR/VOLUMES TRANSPORTADOS",oFont08N:oFont)
		oDanfe:Box(363+nSomaLin,000,386+nSomaLin,603)
		oDanfe:Say(372+nSomaLin,002,"RAZÃO SOCIAL",oFont08N:oFont)
		oDanfe:Say(382+nSomaLin,002,aTransp[01],oFont08:oFont)
		oDanfe:Box(363+nSomaLin,245,386+nSomaLin,315)
		oDanfe:Say(372+nSomaLin,247,"FRETE POR CONTA",oFont08N:oFont)
		//20220301*/
		If cModFrete =="0"
				 oDanfe:Say(382+nSomaLin,247,"0-EMITENTE",oFont08:oFont) //20220301
		ElseIf cModFrete =="1"
			 	oDanfe:Say(382+nSomaLin,247,"1-DEST/REM",oFont08:oFont) // 20220301 
		ElseIf cModFrete =="2"
			 	oDanfe:Say(382+nSomaLin,247,"2-TERCEIROS",oFont08:oFont) // 20220301
		ElseIf cModFrete =="3"
				oDanfe:Say(382+nSomaLin,247,"3-REMETENTE",oFont08:oFont) //20220301 
		ElseIf cModFrete =="4"
				oDanfe:Say(382+nSomaLin,247,"4-DESTINATARIO",oFont08:oFont) //20220301
		ElseIf cModFrete =="9"
			 	oDanfe:Say(382+nSomaLin,247,"9-SEM FRETE",oFont08:oFont) //20220301
		Else
			 	oDanfe:Say(382+nSomaLin,247,"",oFont08:oFont) //20220301
		Endif
		
		//oDanfe:Say(382,102,"0-EMITENTE/1-DESTINATARIO       [" + aTransp[02] + "]",oFont08:oFont)
	///*20220301
		oDanfe:Box(363+nSomaLin,315,386+nSomaLin,370)
		oDanfe:Say(372+nSomaLin,317,"CÓDIGO ANTT",oFont08N:oFont)
		oDanfe:Say(382+nSomaLin,319,aTransp[03],oFont08:oFont)
		oDanfe:Box(363+nSomaLin,370,386+nSomaLin,490)
		oDanfe:Say(372+nSomaLin,375,"PLACA DO VEÍCULO",oFont08N:oFont)
		oDanfe:Say(382+nSomaLin,375,aTransp[04],oFont08:oFont)
		oDanfe:Box(363+nSomaLin,450,386+nSomaLin,510)
		oDanfe:Say(372+nSomaLin,452,"UF",oFont08N:oFont)
		oDanfe:Say(382+nSomaLin,452,aTransp[05],oFont08:oFont)
		oDanfe:Box(363+nSomaLin,510,386+nSomaLin,603)
		oDanfe:Say(372+nSomaLin,512,"CNPJ/CPF",oFont08N:oFont)
		oDanfe:Say(382+nSomaLin,512,aTransp[06],oFont08:oFont)

		oDanfe:Box(385+nSomaLin,000,409+nSomaLin,603)
		oDanfe:Box(385+nSomaLin,000,409+nSomaLin,241)
		oDanfe:Say(393+nSomaLin,002,"ENDEREÇO",oFont08N:oFont)
		oDanfe:Say(404+nSomaLin,002,aTransp[07],oFont08:oFont)
		oDanfe:Box(385+nSomaLin,240,409+nSomaLin,341)
		oDanfe:Say(393+nSomaLin,242,"MUNICIPIO",oFont08N:oFont)
		oDanfe:Say(404+nSomaLin,242,aTransp[08],oFont08:oFont)
		oDanfe:Box(385+nSomaLin,340,409+nSomaLin,440)
		oDanfe:Say(393+nSomaLin,342,"UF",oFont08N:oFont)
		oDanfe:Say(404+nSomaLin,342,aTransp[09],oFont08:oFont)
		oDanfe:Box(385+nSomaLin,440,409+nSomaLin,603)
		oDanfe:Say(393+nSomaLin,442,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
		oDanfe:Say(404+nSomaLin,442,aTransp[10],oFont08:oFont)


		oDanfe:Box(408+nSomaLin,000,432+nSomaLin,603)
		oDanfe:Box(408+nSomaLin,000,432+nSomaLin,101)
		oDanfe:Say(418+nSomaLin,002,"QUANTIDADE",oFont08N:oFont)
		oDanfe:Say(428+nSomaLin,002,aTransp[11],oFont08:oFont)
		oDanfe:Box(408+nSomaLin,100,432+nSomaLin,200)
		oDanfe:Say(418+nSomaLin,102,"ESPECIE",oFont08N:oFont)
		oDanfe:Say(428+nSomaLin,102,Iif(!Empty(aTransp[12]),aTransp[12],Iif(Len(aEspVol)>0,aEspVol[1][1],"")),oFont08:oFont)
//20220301*/
//oDanfe:Say(428,102,aEspVol[1][1],oFont08:oFont)
	   ///*20220301
		oDanfe:Box(408+nSomaLin,200,432+nSomaLin,301)
		oDanfe:Say(418+nSomaLin,202,"MARCA",oFont08N:oFont)
		oDanfe:Say(428+nSomaLin,202,aTransp[13],oFont08:oFont)
		oDanfe:Box(408+nSomaLin,300,432+nSomaLin,400)
		oDanfe:Say(418+nSomaLin,302,"NUMERAÇÃO",oFont08N:oFont)
		oDanfe:Say(428+nSomaLin,302,aTransp[14],oFont08:oFont)
		oDanfe:Box(408+nSomaLin,400,432+nSomaLin,501)
		oDanfe:Say(418+nSomaLin,402,"PESO BRUTO",oFont08N:oFont)
		oDanfe:Say(428+nSomaLin,402,Iif(!Empty(aTransp[15]),aTransp[15],Iif(Len(aEspVol)>0 .And. Val(aEspVol[1][3])>0,Transform(Val(aEspVol[1][3]),"@E 999999.9999"),"")),oFont08:oFont)
		//20220301*/
//oDanfe:Say(428,402,Iif (!Empty(aEspVol[1][3]),Transform(val(aEspVol[1][3]),"@E 999999.9999"),""),oFont08:oFont)
		oDanfe:Box(408+nSomaLin,500,432+nSomaLin,603) //20220301 
		 oDanfe:Say(418+nSomaLin,502,"PESO LIQUIDO",oFont08N:oFont) //20220301
		 oDanfe:Say(428+nSomaLin,502,Iif(!Empty(aTransp[16]),aTransp[16],Iif(Len(aEspVol)>0 .And. Val(aEspVol[1][2])>0,Transform(Val(aEspVol[1][2]),"@E 999999.9999"),"")),oFont08:oFont) //20220301
//oDanfe:Say(428,502,Iif (!Empty(aEspVol[1][2]),Transform(val(aEspVol[1][2]),"@E 999999.9999"),""),oFont08:oFont)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo do ISSQN                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
///*20220301
		
		nSomaLin += 17

		oDanfe:Say(686+nSomaLin,000,"CALCULO DO ISSQN",oFont08N:oFont)
		oDanfe:Box(688+nSomaLin,000,711+nSomaLin,151)
		oDanfe:Say(696+nSomaLin,002,"INSCRIÇÃO MUNICIPAL",oFont08N:oFont)
		oDanfe:Say(706+nSomaLin,002,aISSQN[1],oFont08:oFont)
		oDanfe:Box(688+nSomaLin,150,711+nSomaLin,301)
		oDanfe:Say(696+nSomaLin,152,"VALOR TOTAL DOS SERVIÇOS",oFont08N:oFont)
		oDanfe:Say(706+nSomaLin,152,aISSQN[2],oFont08:oFont)
		oDanfe:Box(688+nSomaLin,300,711+nSomaLin,451)
		oDanfe:Say(696+nSomaLin,302,"BASE DE CÁLCULO DO ISSQN",oFont08N:oFont)
		oDanfe:Say(706+nSomaLin,302,aISSQN[3],oFont08:oFont)
		oDanfe:Box(688+nSomaLin,450,711+nSomaLin,603)
		oDanfe:Say(696+nSomaLin,452,"VALOR DO ISSQN",oFont08N:oFont)
		oDanfe:Say(706+nSomaLin,452,aISSQN[4],oFont08:oFont)
//20220301*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados Adicionais                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oDanfe:Say(719+nSomaLin,000,"DADOS ADICIONAIS",oFont08N:oFont) //20220301 
		oDanfe:Box(721+nSomaLin,000,865+nSomaLin,351) //20220301 
// Teste para ajuste do campo - [MELHORIA ADD INFO PAGTO]

		If Len(aBoletos) > 0
			//oDanfe:Box(721,000,819, 401)
		Else
			//oDanfe:Box(721,000,865, 401) //Padrão - Box(721,000.865,351)
		EndIf

		oDanfe:Say(729+nSomaLin,002,"INFORMAÇÕES COMPLEMENTARES",oFont08N:oFont) //20220301 

		nLenMensagens:= Len(aMensagem)
		nLin:= 741
		nMensagem := 0
		For nX := 1 To Min(nLenMensagens, MAXMSG)
			if 'COMPRA B2B PAGAMENTO JA REALIZADO' $ aMensagem[nX] // Negrito adicionado a mensagem de pagamento já realizado - Sosys Customização
				oDanfe:Say(nLin+nSomaLin,002,aMensagem[nX],oFont08N:oFont) // 20220301 
			else 
				oDanfe:Say(nLin+nSomaLin,002,aMensagem[nX],oFont08:oFont) // 20220301 
			endif 
			nLin:= nLin+10
		Next nX
		nMensagem := nX
		//Teste para ajuste do campo - [MELHORIA ADD INFO PAGTO]
		//MAXMSG := 13
		If Len(aBoletos) > 0
			//oDanfe:Box(721,360,865,603)
		Else
			//oDanfe:Box(721,360,865,603) // Padrão
		EndIf
			oDanfe:Box(721+nSomaLin,350,865+nSomaLin,603) //20220301 
			oDanfe:Say(729+nSomaLin,352,"RESERVADO AO FISCO",oFont08N:oFont) //20220301 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Logotipo Rodape
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If file(cLogoTotvs) .or. Resource2File ( cLogoTotvs, cStartPath+cLogoTotvs )
			oDanfe:SayBitmap(866+nSomaLin,484,"",120,20) //cLogoTotvs,120,20) // 20220301 
		EndIf

		nLenMensagens:= Len(aResFisco)
		nLin:= 741
		For nX := 1 To Min(nLenMensagens, MAXMSG)
			oDanfe:Say(nLin+nSomaLin,351,aResFisco[nX],oFont08:oFont) //20220301 
			nLin:= nLin+10
		Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do produto ou servico                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAux := {{{},{},{},{},{},{},{},{},{},{},{},{},{},{},{},{}}}
		nY := 0
		nLenItens := Len(aItens)

		For nX :=1 To nLenItens
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][01])
			nY++
			aadd(Atail(aAux)[nY],NoChar(aItens[nX][02],lConverte))
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][03])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][04])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][05])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][06])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][07])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][08])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][09])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][10])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][11])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][12])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][13])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][14])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][15])
			nY++
			aadd(Atail(aAux)[nY],aItens[nX][16])
			If nY >= 16
				nY := 0
			EndIf
		Next nX
		For nX := 1 To nLenItens
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			nY++
			aadd(Atail(aAux)[nY],"")
			If nY >= 16
				nY := 0
			EndIf

		Next nX

		// Popula o array de cabeçalho das colunas de produtos/serviços.
		aAuxCabec := {;
			"COD. PROD",;
			"DESCRIÇÃO DO PROD./SERV.",;
			"NCM/SH",;
			IIf( cMVCODREG == "1", "CSOSN","CST" ),;
			"CFOP",;
			"UN",;
			"QUANT.",;
			"V.UNITARIO",;
			"V.TOTAL",;
			"BC.ICMS",;
			"V.ICMS",;
			"V.IPI",;
			"A.ICMS",;
			"A.IPI";
			}

// Retorna o tamanho das colunas baseado em seu conteudo
/*aTamCol := RetTamCol(aAuxCabec, aAux, oDanfe, oFont08:oFont, oFont08N:oFont)

oDanfe:Say(440,002,"DADOS DO PRODUTO / SERVIÇO",oFont08N:oFont)
oDanfe:Box(442,000,678,603)
nAuxH := 0
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[1])
oDanfe:Say(450, nAuxH + 2, "COD. PROD",oFont08N:oFont)
nAuxH += aTamCol[1]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[2])
oDanfe:Say(450, nAuxH + 2, "DESCRIÇÃO DO PROD./SERV.", oFont08N:oFont)
nAuxH += aTamCol[2]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[3])
oDanfe:Say(450, nAuxH + 2, "NCM/SH", oFont08N:oFont)
nAuxH += aTamCol[3]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[4])

If cMVCODREG == "1"
	oDanfe:Say(450, nAuxH + 2, "CSOSN", oFont08N:oFont)
Else
	oDanfe:Say(450, nAuxH + 2, "CST", oFont08N:oFont)
Endif
nAuxH += aTamCol[4]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[5])
oDanfe:Say(450, nAuxH + 2, "CFOP", oFont08N:oFont)
nAuxH += aTamCol[5]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[6])
oDanfe:Say(450, nAuxH + 2, "UN", oFont08N:oFont)
nAuxH += aTamCol[6]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[7])
oDanfe:Say(450, nAuxH + 2, "QUANT.", oFont08N:oFont)
nAuxH += aTamCol[7]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[8])
oDanfe:Say(450, nAuxH + 2, "V.UNITARIO", oFont08N:oFont)
nAuxH += aTamCol[8]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[9])
oDanfe:Say(450, nAuxH + 2, "V.TOTAL", oFont08N:oFont)
nAuxH += aTamCol[9]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[10])
oDanfe:Say(450, nAuxH + 2, "BC.ICMS", oFont08N:oFont)
nAuxH += aTamCol[10]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[11])
oDanfe:Say(450, nAuxH + 2, "V.ICMS", oFont08N:oFont)
nAuxH += aTamCol[11]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[12])
oDanfe:Say(450, nAuxH + 2, "V.IPI", oFont08N:oFont)
nAuxH += aTamCol[12]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[13])
oDanfe:Say(450, nAuxH + 2, "A.ICMS", oFont08N:oFont)
nAuxH += aTamCol[13]
oDanfe:Box(442, nAuxH, 678, nAuxH + aTamCol[14])
oDanfe:Say(450, nAuxH + 2, "A.IPI", oFont08N:oFont)*/


//20190207
///*20220301  +nSomaLin
nSomaLin -= 17

nAumentaBox := 17
oDanfe:Say(440+nSomaLin,002,"DADOS DO PRODUTO / SERVIÇO",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,000,678+nSomaLin+nAumentaBox,603)
oDanfe:Box(442+nSomaLin,000,678+nSomaLin+nAumentaBox,030)
oDanfe:Say(450+nSomaLin,002,"CODIGO",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,030,678+nSomaLin+nAumentaBox,152)
oDanfe:Say(450+nSomaLin,032,"DESCRIÇÃO DO PROD./SER.",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,152,678+nSomaLin+nAumentaBox,211)
oDanfe:Say(450+nSomaLin,154,"COD.BAR.",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,210,678+nSomaLin+nAumentaBox,246)
oDanfe:Say(450+nSomaLin,212,"NCM/SH",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,246,678+nSomaLin+nAumentaBox,265)
oDanfe:Say(450+nSomaLin,248,"CST",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,265,678+nSomaLin+nAumentaBox,288)
oDanfe:Say(450+nSomaLin,267,"CFOP",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,288,678+nSomaLin+nAumentaBox,310)
oDanfe:Say(450+nSomaLin,290,"UN",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,310,678+nSomaLin+nAumentaBox,350)
oDanfe:Say(450+nSomaLin,312,"QUANT.",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,350,678+nSomaLin+nAumentaBox,395)
oDanfe:Say(450+nSomaLin,352,"V.UNIT",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,395,678+nSomaLin+nAumentaBox,438)
oDanfe:Say(450+nSomaLin,397,"V.TOTAL",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,438,678+nSomaLin+nAumentaBox,470)
oDanfe:Say(450+nSomaLin,440,"DESC.",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,470,678+nSomaLin+nAumentaBox,505)
oDanfe:Say(450+nSomaLin,472,"B.ICMS",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,505,678+nSomaLin+nAumentaBox,540)
oDanfe:Say(450+nSomaLin,507,"V.ICMS",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,535,678+nSomaLin+nAumentaBox,570)
oDanfe:Say(450+nSomaLin,537,"B.IPI",oFont08N:oFont)
oDanfe:Box(442+nSomaLin,570,678+nSomaLin+nAumentaBox,603)
oDanfe:Say(450+nSomaLin,572,"A.ICMS",oFont08N:oFont)
//20220301*/
//oDanfe:Say(450,572,"A.IPI",oFont08N:oFont)


If MV_PAR05=1 .And. nFolhas>1
If Len(aBoletos) > 0
		oDanfe:Say(875 + nLinBol+nSomaLin,497,"CONTINUA NO VERSO") //20220301 
	Else
		oDanfe:Say(875+nSomaLin,497,"CONTINUA NO VERSO") //20220301 
	EndIf	
		oDanfe:Say(875+nSomaLin,497,"CONTINUA NO VERSO") //20220301 
Endif

/* [MELHORIA ADD INFO PAGTO] */
//Dados Boletos - Inicio
//If Len(aBoletos) == 0 .And. AtIsRotina("U_XML2DANF")
//	aBoletos := {}	
//	xCodBar := "34190184239878442204400130920002152710000053475"	
//	AADD( aBoletos, {xCodBar, 267.22, CToD("10/12/2021"), "341", "1012", "60532-2" } )

//oDanfe:Say(970,00, Replicate("-",310), oFont07:oFont)			// Cria a linha pontilhada para destaque do rodapé  3578
//oDanfe:Line( 925, 00, 925, 603,0, "-2" )  // linha do corte
//oDanfe:Line( 1000, 00, 1000, 603,0, "-2" ) //limite final da pagina

//alert('20220302')

If Len(aBoletos) > 0

	aLinCol :={819 + nLinBol, 030}
	aAdic   :={0            , 300}
	nB      := 0
	
	nSomaLin += 30
	
	//-----------------------------------------------------------------------------------
	// Box do codigo de barras do rodapé
	//-----------------------------------------------------------------------------------
	oDanfe:Box(925,00,1000,603)

	//-----------------------------------------------------------------------------------
	// Linha vertical do box do codigo de barras do rodapé 
	//-----------------------------------------------------------------------------------
	oDanfe:Line( 925, 300, 1000, 300,0, "-2" ) 

	For nB := 1 To Len(aBoletos)	

	If nB = 1 
		
		oDanfe:Say(881+nSomaLin, 30, "RECEBEMOS DE "+NoChar(oEmitente:_xNome:Text,lConverte)+".", oFont07:oFont)
		oDanfe:Say(890+nSomaLin, 30,"OS PRODUTOS CONSTANTES DA NOTA FISCAL N. "+StrZero(Val(oIdent:_NNf:Text),9) ;
				+Space(05)+"SÉRIE: " + oIdent:_Serie:Text +Space(05)+"Parc.: A", oFont07:oFont)
				
		aLinCol[1] += 10
		aLinCol[2] += aAdic[nB]
		
		//oDanfe:Int25(894+nSomaLin, aLinCol[2] , aBoletos[nB][1] , 0.5, 32, .F., .F., oFont08:oFont )
		oDanfe:Int25(894+nSomaLin, aLinCol[2]-20, aBoletos[nB][1] , 0.7, 32, .F., .F., oFont08:oFont )
		oDanfe:Say(933+nSomaLin, aLinCol[2], AllTrim(aBoletos[nB][4]), oFont10:oFont)
		oDanfe:Say(943+nSomaLin, 030, "Vencimento: "  + DToC(aBoletos[nB][3]), oFont10:oFont)
		oDanfe:Say(943+nSomaLin, 165, "Valor: R$ " + AllTrim(TransForm(aBoletos[nB][2], PesqPict("SE1", "E1_VALOR"))), oFont10:oFont)

		If Len(aBoletos) == 2
	
			//oDanfe:Line(869+nSomaLin,340,933,340)
			nB := 2

			oDanfe:Say(881+nSomaLin, 330, "RECEBEMOS DE "+NoChar(oEmitente:_xNome:Text,lConverte)+".", oFont07:oFont)
			oDanfe:Say(890+nSomaLin, 330,"OS PRODUTOS CONSTANTES DA NOTA FISCAL N. "+StrZero(Val(oIdent:_NNf:Text),9) ;
				+Space(05)+"SÉRIE: " + oIdent:_Serie:Text +Space(05)+"Parc.: B", oFont07:oFont)
			
			aLinCol[1] += 10
			aLinCol[2] += aAdic[nB]		

			//oDanfe:Int25(894+nSomaLin, 360 , aBoletos[nB][1] , 0.5, 32, .F., .F., oFont08:oFont )
			oDanfe:Int25(894+nSomaLin, 315 , aBoletos[nB][1] , 0.7, 32, .F., .F., oFont08:oFont )
			oDanfe:Say(933+nSomaLin, 330, AllTrim(aBoletos[nB][4]), oFont10:oFont)
			oDanfe:Say(943+nSomaLin, 330, "Vencimento: "  + DToC(aBoletos[nB][3]), oFont10:oFont)
			oDanfe:Say(943+nSomaLin, 465, "Valor: R$ " + AllTrim(TransForm(aBoletos[nB][2], PesqPict("SE1", "E1_VALOR"))), oFont10:oFont)
		EndIf
	EndIf

		aLinCol[1] += 50
		//oDanfe:Say(935+nSomaLin, aLinCol[2], "Vencimento: "  + DToC(aBoletos[nB][3]), oFont10:oFont)

		aLinCol[2] += 120 											//+ AllTrim(TransForm(aBoletos[nB][2], PesqPict("SE1", "E1_VALOR"))), oFont10:oFont)
		//oDanfe:Say(935+nSomaLin, aLinCol[2], "Valor: R$ " + AllTrim(TransForm(aBoletos[nB][2], PesqPict("SE1", "E1_VALOR"))), oFont10:oFont)
		
		aLinCol[1] += 10
		aLinCol[2] := 30 + aAdic[nB]
		//oDanfe:Say(aLinCol[1], aLinCol[2], "Banco: " + AllTrim(aBoletos[nB][4]), oFont10:oFont)
		
		aLinCol[2] += 70 
		//oDanfe:Say(aLinCol[1]+nSomaLin, aLinCol[2], "Agencia: " + AllTrim(aBoletos[nB][5]), oFont10:oFont)
		
		aLinCol[2] += 100
		//oDanfe:Say(aLinCol[1]+nSomaLin, aLinCol[2], "Conta: " + AllTrim(aBoletos[nB][6]), oFont10:oFont)
		
		aLinCol := {818,030}

	Next nB

EndIf
//Dados Boletos - Fim// INICIANDO INFORMAÇÕES PARA O CABEÇALHO DA PAGINA 2

// INICIANDO INFORMAÇÕES PARA O CABEÇALHO DA PAGINA 2
nLinha	:= 460
nL	:= 0
lFlag	:= .T.

For nY := 1 To nLenItens
	nL++

	nLin:= 741
	nCont := 0

	If lflag
		If nL > nMaxItemP2
			oDanfe:EndPage()
			oDanfe:StartPage()
			If MV_PAR05 == 1
				nLinhavers := 42
			Else
				nLinhavers := 0
			EndIf
			nLinha    	:=	IIF(nFolha >=3 ,0, 215)  // 215	//20190123    181 + IIF(nFolha >=3 ,0, nLinhavers)
			nSomaLin		:= 25
		
		//oDanfe:Say(55,00, Replicate("-",315), oFont07:oFont)		// Cria a linha pontilhada para destaque do cabeçalho

		//canhoto 20190123
		//--------------------
		//INICIO DE TRATAMENTO ESPECIFICO PARA DIWIBOM			
		oDanfe:Box(000,000,010,501)
		oDanfe:Say(006, 002, "RECEBEMOS DE "+NoChar(oEmitente:_xNome:Text,lConverte)+" OS PRODUTOS CONSTANTES DA NOTA FISCAL INDICADA AO LADO", oFont07:oFont) //20220301 
		oDanfe:Box(009,000,037,101)
		oDanfe:Say(017, 002, "DATA DE RECEBIMENTO", oFont07N:oFont) //20220301 
		oDanfe:Box(009,100,037,500)
		oDanfe:Say(017, 102, "IDENTIFICAÇÃO E ASSINATURA DO RECEBEDOR", oFont07N:oFont) //20220301 
		oDanfe:Box(000,500,037,603)
		oDanfe:Say(007, 510, "NF-e", oFont08N:oFont) //20220301 
		oDanfe:Say(017, 510, "N. "+StrZero(Val(oIdent:_NNf:Text),9), oFont08:oFont) //20220301 
		oDanfe:Say(027, 510, "SÉRIE "+oIdent:_Serie:Text, oFont08:oFont) //20220301 
		oDanfe:Say(035, 510, "CANHOTO "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2), oFont08:oFont) //TRATAMENTO ESPECIFICO PARA DIWIBOM //20220301 
		
			
			//20190123
			/*
			
			oDanfe:Box(000+nLinhavers,000,095+nLinhavers,250)
			oDanfe:Say(010+nLinhavers,098, "Identificação do emitente",oFont12N:oFont)
			nLinCalc	:=	023 + nLinhavers
			*/

			oDanfe:Box(042+nSomaLin,000,137+nSomaLin,250) //20220301
			oDanfe:Say(052+nSomaLin,098, "Identificação do emitente",oFont12N:oFont) //20220301 
		nLinCalc	:=	065


		cStrAux		:=	AllTrim(NoChar(oEmitente:_xNome:Text,lConverte))
		nForTo		:=	Len(cStrAux)/25
		nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
		For nX := 1 To nForTo
			oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*25)+1),25), oFont12N:oFont ) //20220301 
			nLinCalc+=10
		Next nX

		cStrAux		:=	AllTrim(NoChar(oEmitente:_EnderEmit:_xLgr:Text,lConverte))+", "+AllTrim(oEmitente:_EnderEmit:_Nro:Text)
		nForTo		:=	Len(cStrAux)/40
		nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
		For nX := 1 To nForTo
			oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont) //20220301 
			nLinCalc+=10
		Next nX

		If Type("oEmitente:_EnderEmit:_xCpl") <> "U"
			cStrAux		:=	"Complemento: "+AllTrim(NoChar(oEmitente:_EnderEmit:_xCpl:TEXT,lConverte))
			nForTo		:=	Len(cStrAux)/40
			nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
			For nX := 1 To nForTo
				oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont) //20220301 
				nLinCalc+=10
			Next nX

			cStrAux		:=	AllTrim(NoChar(oEmitente:_EnderEmit:_xBairro:Text,lConverte))
			If Type("oEmitente:_EnderEmit:_Cep")<>"U"
				cStrAux		+=	" Cep:"+TransForm(oEmitente:_EnderEmit:_Cep:Text,"@r 99999-999")
			EndIf
			nForTo		:=	Len(cStrAux)/40
			nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
			For nX := 1 To nForTo
				oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont) //20220301 
				nLinCalc+=10
			Next nX
			oDanfe:Say(nLinCalc+nSomaLin,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont) //20220301	
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont) //20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, IIF(FwCodEmp() == '01',"WWW.DIWIBOM.COM.BR",""),oFont08N:oFont) //2019  //20201120 - Marchi E-mail da DIWIBOM deve aparecer apenas na empresa 01 //20220301 
		Else
			oDanfe:Say(nLinCalc+nSomaLin,098, NoChar(oEmitente:_EnderEmit:_xBairro:Text,lConverte)+" Cep:"+TransForm(IIF(Type("oEmitente:_EnderEmit:_Cep")=="U","",oEmitente:_EnderEmit:_Cep:Text),"@r 99999-999"),oFont08N:oFont) //20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont)//20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont) //20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, IIF(FwCodEmp() == '01',"WWW.DIWIBOM.COM.BR",""),oFont08N:oFont) //2019  //20201120 - Marchi E-mail da DIWIBOM deve aparecer apenas na empresa 01 //20220301 
		EndIf
/*
			oDanfe:Box(000+nLinhavers,248,095+nLinhavers,351)
			oDanfe:Say(013+nLinhavers,255, "DANFE",oFont18N:oFont)
			oDanfe:Say(023+nLinhavers,255, "DOCUMENTO AUXILIAR DA",oFont07:oFont)
			oDanfe:Say(033+nLinhavers,255, "NOTA FISCAL ELETRÔNICA",oFont07:oFont)
			oDanfe:Say(043+nLinhavers,255, "0-ENTRADA",oFont08:oFont)
			oDanfe:Say(053+nLinhavers,255, "1-SAÍDA"  ,oFont08:oFont)
			oDanfe:Box(037+nLinhavers,305,047+nLinhavers,315)
			oDanfe:Say(045+nLinhavers,307, oIdent:_TpNf:Text,oFont08N:oFont)
			oDanfe:Say(062+nLinhavers,255,"N. "+StrZero(Val(oIdent:_NNf:Text),9),oFont10N:oFont)
			oDanfe:Say(072+nLinhavers,255,"SÉRIE "+SubStr(oIdent:_Serie:Text,1,3),oFont10N:oFont)
			oDanfe:Say(082+nLinhavers,255,"FOLHA "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2),oFont10N:oFont)

			oDanfe:Box(000+nLinhavers,350,095+nLinhavers,603)
			oDanfe:Box(000+nLinhavers,350,040+nLinhavers,603)
			oDanfe:Box(040+nLinhavers,350,062+nLinhavers,603)
			oDanfe:Box(063+nLinhavers,350,095+nLinhavers,603)
			oDanfe:Say(058+nLinhavers,355,TransForm(SubStr(oNF:_InfNfe:_ID:Text,4),"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999"),oFont12N:oFont)

			oDanfe:Say(048+nLinhavers,355,"CHAVE DE ACESSO DA NF-E",oFont12N:oFont)
			nFontSize := 28
			oDanfe:Code128C(036+nLinhavers,370,SubStr(oNF:_InfNfe:_ID:Text,4), nFontSize )
			*/
			If lMv_Logod
				//20190121
				//oDanfe:SayBitmap(002+nLinhavers,003,cLogoD,085,085)
				//oDanfe:SayBitmap(045+nSomaLin,003,cLogoD,085,085)
				oDanfe:SayBitmap(045+nSomaLin,003,"",085,085)
			Else
				//20190121
				//oDanfe:SayBitmap(002+nLinhavers,003,cLogo,085,085)
				//oDanfe:SayBitmap(045+nSomaLin,003,cLogo,085,085)
				oDanfe:SayBitmap(045+nSomaLin,003,"",085,085)
			EndIf
			/*
			If Empty(cChaveCont)
				oDanfe:Say(075+nLinhavers,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont)
				oDanfe:Say(085+nLinhavers,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont)
			Endif

			If  !Empty(cCodAutDPEC)
				oDanfe:Say(075+nLinhavers,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont)
				oDanfe:Say(085+nLinhavers,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont)
			Endif


			If nFolha == 1
				If !Empty(cCodAutDPEC)
					nFontSize := 28
					oDanfe:Code128C(093+nLinhavers,370,cCodAutDPEC, nFontSize )
				Endif
			Endif

			// inicio do segundo codigo de barras ref. a transmissao CONTIGENCIA OFF LINE
			If !Empty(cChaveCont) .And. Empty(cCodAutDPEC) .And. !(Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900)
				If nFolha == 1
					If !Empty(cChaveCont)
						nFontSize := 28
						oDanfe:Code128C(093+nLinhavers,370,cChaveCont, nFontSize )
					EndIf
				Else
					If !Empty(cChaveCont)
						nFontSize := 28
						oDanfe:Code128C(093+nLinhavers,370,cChaveCont, nFontSize )
					EndIf
				EndIf
			EndIf
///////////////////////////

			oDanfe:Box(100+nLinhavers,000,123+nLinhavers,603)
			oDanfe:Box(100+nLinhavers,000,123+nLinhavers,300)
			oDanfe:Say(109+nLinhavers,002,"NATUREZA DA OPERAÇÃO",oFont08N:oFont)
			oDanfe:Say(119+nLinhavers,002,oIdent:_NATOP:TEXT,oFont08:oFont)
			If(!Empty(cCodAutDPEC))
				oDanfe:Say(109+nLinhavers,300,"NÚMERO DE REGISTRO DPEC",oFont08N:oFont)
			Endif
			If(((Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"2") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1")
				oDanfe:Say(109+nLinhavers,302,"PROTOCOLO DE AUTORIZAÇÃO DE USO",oFont08N:oFont)
			Endif
			If((oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25")
				oDanfe:Say(109+nLinhavers,300,"DADOS DA NF-E",oFont08N:oFont)
			Endif
			oDanfe:Say(119+nLinhavers,302,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text)),AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text)))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text)),AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text)))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont)

			nFolha++

			oDanfe:Box(126+nLinhavers,000,153+nLinhavers,603)
			oDanfe:Box(126+nLinhavers,000,153+nLinhavers,200)
			oDanfe:Box(126+nLinhavers,200,153+nLinhavers,400)
			oDanfe:Box(126+nLinhavers,400,153+nLinhavers,603)
			oDanfe:Say(135+nLinhavers,002,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
			oDanfe:Say(143+nLinhavers,002,IIf(Type("oEmitente:_IE:TEXT")<>"U",oEmitente:_IE:TEXT,""),oFont08:oFont)
			oDanfe:Say(135+nLinhavers,205,"INSC.ESTADUAL DO SUBST.TRIB.",oFont08N:oFont)
			oDanfe:Say(143+nLinhavers,205,IIf(Type("oEmitente:_IEST:TEXT")<>"U",oEmitente:_IEST:TEXT,""),oFont08:oFont)
			oDanfe:Say(135+nLinhavers,405,"CNPJ",oFont08N:oFont)
			oDanfe:Say(143+nLinhavers,405,TransForm(oEmitente:_CNPJ:TEXT,IIf(Len(oEmitente:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99")),oFont08:oFont)
*/

//--------------------------
		//INICIO DE TRATAMENTO ESPECIFICO PARA DIWIBOM  2010
///*20220301
		oDanfe:Box(042+nSomaLin,248,137+nSomaLin,351)
		oDanfe:Say(055+nSomaLin,255, "DANFE",oFont18N:oFont)
		oDanfe:Say(065+nSomaLin,255, "DOCUMENTO AUXILIAR DA",oFont07:oFont)
		oDanfe:Say(075+nSomaLin,255, "NOTA FISCAL ELETRÔNICA",oFont07:oFont)
		oDanfe:Say(085+nSomaLin,255, "0-ENTRADA",oFont08:oFont)
		oDanfe:Say(095+nSomaLin,255, "1-SAÍDA"  ,oFont08:oFont)
		oDanfe:Box(078+nSomaLin,305,088+nSomaLin,315)
		oDanfe:Say(085+nSomaLin,307, oIdent:_TpNf:Text,oFont08N:oFont)
		oDanfe:Say(110+nSomaLin,255,"N. "+StrZero(Val(oIdent:_NNf:Text),9),oFont10N:oFont)
		oDanfe:Say(120+nSomaLin,255,"SÉRIE "+oIdent:_Serie:Text,oFont10N:oFont)
		oDanfe:Say(130+nSomaLin,255,"FOLHA "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2),oFont10N:oFont)

		oDanfe:Box(042+nSomaLin,350,088+nSomaLin,603)
		oDanfe:Box(075+nSomaLin,350,110+nSomaLin,603)
		oDanfe:Say(095+nSomaLin,355,TransForm(SubStr(oNF:_InfNfe:_ID:Text,4),"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999"),oFont12N:oFont)
		oDanfe:Box(105+nSomaLin,350,137+nSomaLin,603)

		oDanfe:Say(085+nSomaLin,355,"CHAVE DE ACESSO DA NF-E",oFont12N:oFont)
		nFontSize := 28
		oDanfe:Code128C(072+nSomaLin,370,SubStr(oNF:_InfNfe:_ID:Text,4), nFontSize )

		If lMv_Logod
			oDanfe:SayBitmap(000+nSomaLin,000,"",095,096)
		Else
			oDanfe:SayBitmap(000+nSomaLin,000,"",095,096)
		EndIf

		If Empty(cCodAutDPEC)
			If Empty(cChaveCont)
				oDanfe:Say(117+nSomaLin,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont)
				oDanfe:Say(127+nSomaLin,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont)
			Endif
		Endif

		If  !Empty(cCodAutDPEC)
			oDanfe:Say(117+nSomaLin,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont)
			oDanfe:Say(127+nSomaLin,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont)
		Endif

		If nFolha == 1
			If !Empty(cCodAutDPEC)
				nFontSize := 28
				oDanfe:Code128C(135+nSomaLin,370,cCodAutDPEC, nFontSize )
			Endif
		Endif

		// inicio do segundo codigo de barras ref. a transmissao CONTIGENCIA OFF LINE
		If !Empty(cChaveCont) .And. Empty(cCodAutDPEC) .And. !(Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900)
			If nFolha == 1
				If !Empty(cChaveCont)
					nFontSize := 28
					oDanfe:Code128C(135+nSomaLin,370,cChaveCont, nFontSize )
				EndIf
			Else
				If !Empty(cChaveCont)
					nFontSize := 28
					oDanfe:Code128C(112+nSomaLin,370,cChaveCont, nFontSize )
				EndIf
			EndIf
		EndIf
//20220301*/
		oDanfe:Box(139+nSomaLin,000,162+nSomaLin,603) //20220301 
		oDanfe:Box(139+nSomaLin,000,162+nSomaLin,300) //20220301 
		oDanfe:Say(148+nSomaLin,002,"NATUREZA DA OPERAÇÃO",oFont08N:oFont) //20220301 
		IF Len(xCFO) > 1
			oDanfe:Say(158+nSomaLin,002,"CONFORME ABAIXO",oFont08:oFont) //20220301 
		Else
			oDanfe:Say(158+nSomaLin,002,ALLTRIM(xCFO[1])+" - "+alltrim(oIdent:_NATOP:TEXT),oFont08:oFont)	//20220301 	   //oDanfe:Say(119,002,oIdent:_NATOP:TEXT,oFont08:oFont)
		EndIf

		If !Empty(cCodAutDPEC)
			oDanfe:Say(148+nSomaLin,300,"NÚMERO DE REGISTRO DPEC",oFont08N:oFont) //20220301 
		Endif

		If Empty(cCodAutDPEC) .And. (((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1")
			oDanfe:Say(148+nSomaLin,302,"PROTOCOLO DE AUTORIZAÇÃO DE USO",oFont08N:oFont) //20220301 
		Endif
		If((oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25")
			oDanfe:Say(148+nSomaLin,300,"DADOS DA NF-E",oFont08N:oFont) //20220301 
		Endif

		if dDtReceb == Nil
			//MsgAlert(oNF:_INFNFE:_IDE:_SERIE:TEXT+" "+oNF:_INFNFE:_IDE:_NNF:TEXT)
			dDtReceb := ddatabase
			oDanfe:Say(158+nSomaLin,302,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont)//20220301 
		Else
			//oDanfe:Say(158,302,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont)
			oDanfe:Say(158+nSomaLin,302,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont) //20220301 
		Endif
		nFolha++
///*20220301
		oDanfe:Box(164+nSomaLin,000,187+nSomaLin,603)
		oDanfe:Box(164+nSomaLin,000,187+nSomaLin,200)
		oDanfe:Box(164+nSomaLin,200,187+nSomaLin,400)
		oDanfe:Box(164+nSomaLin,400,187+nSomaLin,603)
		oDanfe:Say(172+nSomaLin,002,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
		oDanfe:Say(180+nSomaLin,002,IIf(Type("oEmitente:_IE:TEXT")<>"U",oEmitente:_IE:TEXT,""),oFont08:oFont)
		oDanfe:Say(172+nSomaLin,205,"INSC.ESTADUAL DO SUBST.TRIB.",oFont08N:oFont)
		oDanfe:Say(180+nSomaLin,205,IIf(Type("oEmitente:_IEST:TEXT")<>"U",oEmitente:_IEST:TEXT,""),oFont08:oFont)
		oDanfe:Say(172+nSomaLin,405,"CNPJ",oFont08N:oFont)
		oDanfe:Say(180+nSomaLin,405,TransForm(oEmitente:_CNPJ:TEXT,IIf(Len(oEmitente:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99")),oFont08:oFont)
//20220301*/
		
		nColLim		:=	Iif(MV_PAR05==1,435,865)

		//FINAL DE TRATAMENTO ESPECIFICO PARA DIWIBOM
		//-----------------------------

		nLenMensagens:= Len(aMensagem)

		//20190121
//			nColLim		:=	Iif(MV_PAR05==1,435,Iif(nMensagem <= nLenMensagens,680,865)) + nLinhavers
	/*20190123
	_nlinvers := nLinhavers
	nLinhavers := 34
	
			oDanfe:Say(161+nLinhavers,002,"DADOS DO PRODUTO / SERVIÇO",oFont08N:oFont)
			oDanfe:Box(163+nLinhavers,000,nColLim,603)

			nAuxH := 0
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[1])
			//20190121 oDanfe:Say(171+nLinhavers, nAuxH + 2, "COD. PROD",oFont08N:oFont)
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "CODIGO",oFont08N:oFont)
			nAuxH += aTamCol[1]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[2])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "DESCRIÇÃO DO PROD./SERV.", oFont08N:oFont)
			nAuxH += aTamCol[2]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[3])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "NCM/SH", oFont08N:oFont)
			nAuxH += aTamCol[3]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[4])
			If cMVCODREG == "1"
				oDanfe:Say(171+nLinhavers, nAuxH + 2, "CSOSN", oFont08N:oFont)
			Else
				oDanfe:Say(171+nLinhavers, nAuxH + 2, "CST", oFont08N:oFont)
			Endif
			nAuxH += aTamCol[4]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[5])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "CFOP", oFont08N:oFont)
			nAuxH += aTamCol[5]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[6])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "UN", oFont08N:oFont)
			nAuxH += aTamCol[6]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[7])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "QUANT.", oFont08N:oFont)
			nAuxH += aTamCol[7]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[8])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "V.UNITARIO", oFont08N:oFont)
			nAuxH += aTamCol[8]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[9])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "V.TOTAL", oFont08N:oFont)
			nAuxH += aTamCol[9]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[10])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "BC.ICMS", oFont08N:oFont)
			nAuxH += aTamCol[10]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[11])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "V.ICMS", oFont08N:oFont)
			nAuxH += aTamCol[11]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[12])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "V.IPI", oFont08N:oFont)
			nAuxH += aTamCol[12]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[13])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "A.ICMS", oFont08N:oFont)
			nAuxH += aTamCol[13]
			oDanfe:Box(163+nLinhavers, nAuxH, nColLim, nAuxH + aTamCol[14])
			oDanfe:Say(171+nLinhavers, nAuxH + 2, "A.IPI", oFont08N:oFont)
	
	nLinhavers := _nlinvers*/

			//20190207 

			nColLim -= 40 //VER 

			oDanfe:Say(195+nSomaLin,002,"DADOS DO PRODUTO / SERVIÇO",oFont08N:oFont) //20220301 
			oDanfe:Box(197+nSomaLin,000,nColLim,603) //20220301 
			
			oDanfe:Box(197+nSomaLin,000,nColLim,030) //20220301 
			oDanfe:Say(205+nSomaLin,002,"CODIGO",oFont08N:oFont) //COD. PROD //20220301 
			///*20220301
			oDanfe:Box(197+nSomaLin,030,nColLim,152)
			oDanfe:Say(205+nSomaLin,032,"DESCRIÇÃO DO PROD./SER.",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,152,nColLim,211)
			oDanfe:Say(205+nSomaLin,154,"COD.BAR.",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,210,nColLim,246)
			oDanfe:Say(205+nSomaLin,212,"NCM/SH",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,246,nColLim,265)
			oDanfe:Say(205+nSomaLin,248,"CST",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,265,nColLim,288)
			oDanfe:Say(205+nSomaLin,267,"CFOP",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,288,nColLim,310)
			oDanfe:Say(205+nSomaLin,290,"UN",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,310,nColLim,350)
			oDanfe:Say(205+nSomaLin,312,"QUANT.",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,350,nColLim,395)
			oDanfe:Say(205+nSomaLin,352,"V.UNIT",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,395,nColLim,438)
			oDanfe:Say(205+nSomaLin,397,"V.TOTAL",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,438,nColLim,470)
			oDanfe:Say(205+nSomaLin,440,"DESC.",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,470,nColLim,505)
			oDanfe:Say(205+nSomaLin,472,"B.ICMS",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,505,nColLim,540)
			oDanfe:Say(205+nSomaLin,507,"V.ICMS",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,535,nColLim,570)
			oDanfe:Say(205+nSomaLin,537,"B.IPI",oFont08N:oFont)
			
			oDanfe:Box(197+nSomaLin,570,nColLim,603)
			oDanfe:Say(205+nSomaLin,572,"A.ICMS",oFont08N:oFont)
		//20220301*/
			//oDanfe:Say(171,572,"A.IPI",oFont08N:oFont)
	

			// FINALIZANDO INFORMAÇÕES PARA O CABEÇALHO DA PAGINA 2
			nL	:= 1
			lFlag	:= .F.

			nSomaLin += 50 //VER 
			nAumentabox := 40

			//Verifico se ainda existem Dados Adicionais a serem impressos
			IF MV_PAR05 <> 1 .And. nMensagem <= nLenMensagens
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Dados Adicionais                                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//oDanfe:Say(719+nLinhavers+nSomaLin,000,"DADOS ADICIONAIS",oFont08N:oFont) //20220301 
				oDanfe:Box(721+nLinhavers+nSomaLin,000,865+nLinhavers+nAumentabox,351) //20220301 
				oDanfe:Say(729+nLinhavers+nSomaLin,002,"INFORMAÇÕES COMPLEMENTARES",oFont08N:oFont) //20220301 

				nLin:= 741
				nLenMensagens:= Len(aMensagem)
				--nMensagem
				For nX := 1 To Min(nLenMensagens - nMensagem, MAXMSG)
					// Altera mensagem específica dentro da C5_MENNOTA para negrito - Sosys
					oDanfe:Say(nLin+nSomaLin,002,aMensagem[nMensagem+nX],oFont08:oFont) //20220301 
					nLin:= nLin+10
				Next nX
				nMensagem := nMensagem+nX

				oDanfe:Box(721+nLinhavers+nSomaLin,350,865+nLinhavers+nAumentabox,603) //20220301 
				oDanfe:Say(729+nLinhavers+nSomaLin,352,"RESERVADO AO FISCO",oFont08N:oFont) //20220301 


				//oDanfe:Line( 925, 00, 925, 603,0, "-2" )  // linha do corte
				//oDanfe:Line( 1000, 00, 1000, 603,0, "-2" ) //limite final da pagina
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Logotipo Rodape
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				/*if file(cLogoTotvs) .or. Resource2File ( cLogoTotvs, cStartPath+cLogoTotvs )
					oDanfe:SayBitmap(45+nSomaLin,484,cLogoTotvs,120,20) //20220301 
				endif
				*/
				// Seta o máximo de itens para o MAXITEMP2
				nMaxItemP2 := MAXITEMP2
			Else
				// Seta o máximo de itens para o MAXITEMP2F
				nMaxItemP2 := MAXITEMP2F
			EndIF
		Endif
	Endif

	// INICIANDO INFORMAÇÕES PARA O CABEÇALHO DA PAGINA 3 E DIANTE
	If	nL > Iif( (nfolha-1)%2==0 .And. MV_PAR05==1,MAXITEMP3,nMaxItemP2)
		oDanfe:EndPage()
		oDanfe:StartPage()
		nLenMensagens:= Len(aMensagem)
		nColLim		:=	Iif(!(nfolha-1)%2==0 .And. MV_PAR05==1,435,Iif(nMensagem <= nLenMensagens,680,865))
		lFimpar		:=  ((nfolha-1)%2==0)

		// -- DWT Luciano 20230112
		nLinha    	:=	265 // 215 //20190123   181
		
		If nfolha >= 3
			nLinhavers := 0
		EndIf
		
		//--------------------
		//INICIO DE TRATAMENTO ESPECIFICO PARA DIWIBOM 2019
		///*20220301 +nSomaLin
		oDanfe:Box(000+nSomaLin,000,010+nSomaLin,501)
		oDanfe:Say(006+nSomaLin, 002, "RECEBEMOS DE "+NoChar(oEmitente:_xNome:Text,lConverte)+" OS PRODUTOS CONSTANTES DA NOTA FISCAL INDICADA AO LADO", oFont07:oFont)
		oDanfe:Box(009+nSomaLin,000,037+nSomaLin,101)
		oDanfe:Say(017+nSomaLin, 002, "DATA DE RECEBIMENTO", oFont07N:oFont)
		oDanfe:Box(009+nSomaLin,100,037+nSomaLin,500)
		oDanfe:Say(017+nSomaLin, 102, "IDENTIFICAÇÃO E ASSINATURA DO RECEBEDOR", oFont07N:oFont)
		oDanfe:Box(000+nSomaLin,500,037+nSomaLin,603)
		oDanfe:Say(007+nSomaLin, 510, "NF-e", oFont08N:oFont)
		oDanfe:Say(017+nSomaLin, 510, "N. "+StrZero(Val(oIdent:_NNf:Text),9), oFont08:oFont)
		oDanfe:Say(027+nSomaLin, 510, "SÉRIE "+oIdent:_Serie:Text, oFont08:oFont)
		//20220301*/
		oDanfe:Say(035+nSomaLin, 510, "CANHOTO "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2), oFont08:oFont) //TRATAMENTO ESPECIFICO PARA DIWIBOM  2019 //20220301 
		
		/*  20190123
		oDanfe:Box(000,000,095,250)
		oDanfe:Say(010,098, "Identificação do emitente",oFont12N:oFont)
		nLinCalc	:=	023
		*/

		oDanfe:Box(042+nSomaLin,000,137+nSomaLin,250) //20220301 
		oDanfe:Say(052+nSomaLin,098, "Identificação do emitente",oFont12N:oFont) //20220301 
		nLinCalc	:=	065


	/*20190123 - terceira pagina	
		
		cStrAux		:=	AllTrim(NoChar(oEmitente:_xNome:Text,lConverte))
		nForTo		:=	Len(cStrAux)/25
		nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
		For nX := 1 To nForTo
			oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*25)+1),25), oFont12N:oFont )
			nLinCalc+=10
		Next nX

		cStrAux		:=	AllTrim(NoChar(oEmitente:_EnderEmit:_xLgr:Text,lConverte))+", "+AllTrim(oEmitente:_EnderEmit:_Nro:Text)
		nForTo		:=	Len(cStrAux)/40
		nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
		For nX := 1 To nForTo
			oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont)
			nLinCalc+=10
		Next nX

		If Type("oEmitente:_EnderEmit:_xCpl") <> "U"
			cStrAux		:=	"Complemento: "+AllTrim(NoChar(oEmitente:_EnderEmit:_xCpl:TEXT,lConverte))
			nForTo		:=	Len(cStrAux)/40
			nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
			For nX := 1 To nForTo
				oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont)
				nLinCalc+=10
			Next nX

			cStrAux		:=	AllTrim(NoChar(oEmitente:_EnderEmit:_xBairro:Text,lConverte))
			If Type("oEmitente:_EnderEmit:_Cep")<>"U"
				cStrAux		+=	" Cep:"+TransForm(oEmitente:_EnderEmit:_Cep:Text,"@r 99999-999")
			EndIf
			nForTo		:=	Len(cStrAux)/40
			nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
			For nX := 1 To nForTo
				oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont)
				nLinCalc+=10
			Next nX
			oDanfe:Say(nLinCalc,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont)
			nLinCalc+=10
			oDanfe:Say(nLinCalc,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont)
			nLinCalc+=10
			oDanfe:Say(nLinCalc,098, "WWW.DIWIBOM.COM.BR",oFont08N:oFont)		//2019
		Else
			oDanfe:Say(nLinCalc,098, NoChar(oEmitente:_EnderEmit:_xBairro:Text,lConverte)+" Cep:"+TransForm(IIF(Type("oEmitente:_EnderEmit:_Cep")=="U","",oEmitente:_EnderEmit:_Cep:Text),"@r 99999-999"),oFont08N:oFont)
			nLinCalc+=10
			oDanfe:Say(nLinCalc,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont)
			nLinCalc+=10
			oDanfe:Say(nLinCalc,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont)
			nLinCalc+=10
			oDanfe:Say(nLinCalc,098, "WWW.DIWIBOM.COM.BR",oFont08N:oFont)		//2019
		EndIf

		oDanfe:Box(000,248,095,351)
		oDanfe:Say(013,255, "DANFE",oFont18N:oFont)
		oDanfe:Say(023,255, "DOCUMENTO AUXILIAR DA",oFont07:oFont)
		oDanfe:Say(033,255, "NOTA FISCAL ELETRÔNICA",oFont07:oFont)
		oDanfe:Say(043,255, "0-ENTRADA",oFont08:oFont)
		oDanfe:Say(053,255, "1-SAÍDA"  ,oFont08:oFont)
		oDanfe:Box(037,305,047,315)
		oDanfe:Say(045,307, oIdent:_TpNf:Text,oFont08N:oFont)
		oDanfe:Say(062,255,"N. "+StrZero(Val(oIdent:_NNf:Text),9),oFont10N:oFont)
		oDanfe:Say(072,255,"SÉRIE "+SubStr(oIdent:_Serie:Text,1,3),oFont10N:oFont)
		oDanfe:Say(082,255,"FOLHA "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2),oFont10N:oFont)

		oDanfe:Box(000,350,095,603)
		oDanfe:Box(000,350,040,603)
		oDanfe:Box(040,350,062,603)
		oDanfe:Box(063,350,095,603)
		oDanfe:Say(058,355,TransForm(SubStr(oNF:_InfNfe:_ID:Text,4),"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999"),oFont12N:oFont)

		oDanfe:Say(048,355,"CHAVE DE ACESSO DA NF-E",oFont12N:oFont)
		nFontSize := 28
		oDanfe:Code128C(036,370,SubStr(oNF:_InfNfe:_ID:Text,4), nFontSize )

		If lMv_Logod
			//20190121
			//oDanfe:SayBitmap(000,000,cLogoD,095,096)
			oDanfe:SayBitmap(000,000,"",095,096)
		Else
			//20190121
			//oDanfe:SayBitmap(000,000,cLogo,095,096)
			oDanfe:SayBitmap(000,000,"",095,096)
		EndIf

		If Empty(cChaveCont)
			oDanfe:Say(075,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont)
			oDanfe:Say(085,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont)
		Endif

		If  !Empty(cCodAutDPEC)
			oDanfe:Say(075,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont)
			oDanfe:Say(085,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont)
		Endif


		If nFolha == 1
			If !Empty(cCodAutDPEC)
				nFontSize := 28
				oDanfe:Code128C(093,370,cCodAutDPEC, nFontSize )
			Endif
		Endif

		// inicio do segundo codigo de barras ref. a transmissao CONTIGENCIA OFF LINE
		If !Empty(cChaveCont) .And. Empty(cCodAutDPEC) .And. !(Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900)
			If nFolha == 1
				If !Empty(cChaveCont)
					nFontSize := 28
					oDanfe:Code128C(093,370,cChaveCont, nFontSize )
				EndIf
			Else
				If !Empty(cChaveCont)
					nFontSize := 28
					oDanfe:Code128C(093,370,cChaveCont, nFontSize )
				EndIf
			EndIf
		EndIf

		oDanfe:Box(100,000,123,603)
		oDanfe:Box(100,000,123,300)
		oDanfe:Say(109,002,"NATUREZA DA OPERAÇÃO",oFont08N:oFont)
		oDanfe:Say(119,002,oIdent:_NATOP:TEXT,oFont08:oFont)
		If(!Empty(cCodAutDPEC))
			oDanfe:Say(109,300,"NÚMERO DE REGISTRO DPEC",oFont08N:oFont)
		Endif
		If(((Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"2") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1")
			oDanfe:Say(109,302,"PROTOCOLO DE AUTORIZAÇÃO DE USO",oFont08N:oFont)
		Endif
		If((oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25")
			oDanfe:Say(109,300,"DADOS DA NF-E",oFont08N:oFont)
		Endif
		oDanfe:Say(119,302,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text)),AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text)))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text)),AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text)))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont)
		nFolha++

		oDanfe:Box(126,000,153,603)
		oDanfe:Box(126,000,153,200)
		oDanfe:Box(126,200,153,400)
		oDanfe:Box(126,400,153,603)
		oDanfe:Say(135,002,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
		oDanfe:Say(143,002,IIf(Type("oEmitente:_IE:TEXT")<>"U",oEmitente:_IE:TEXT,""),oFont08:oFont)
		oDanfe:Say(135,205,"INSC.ESTADUAL DO SUBST.TRIB.",oFont08N:oFont)
		oDanfe:Say(143,205,IIf(Type("oEmitente:_IEST:TEXT")<>"U",oEmitente:_IEST:TEXT,""),oFont08:oFont)
		oDanfe:Say(135,405,"CNPJ",oFont08N:oFont)
		oDanfe:Say(143,405,TransForm(oEmitente:_CNPJ:TEXT,IIf(Len(oEmitente:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99")),oFont08:oFont)

		oDanfe:Say(161,002,"DADOS DO PRODUTO / SERVIÇO",oFont08N:oFont)
		oDanfe:Box(163,000,nColLim,603)

		nAuxH := 0
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[1])
		oDanfe:Say(171, nAuxH + 2, "COD. PROD",oFont08N:oFont)
		nAuxH += aTamCol[1]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[2])
		oDanfe:Say(171, nAuxH + 2, "DESCRIÇÃO DO PROD./SERV.", oFont08N:oFont)
		nAuxH += aTamCol[2]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[3])
		oDanfe:Say(171, nAuxH + 2, "NCM/SH", oFont08N:oFont)
		nAuxH += aTamCol[3]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[4])
		If cMVCODREG == "1"
			oDanfe:Say(171, nAuxH + 2, "CSOSN", oFont08N:oFont)
		Else
			oDanfe:Say(171, nAuxH + 2, "CST", oFont08N:oFont)
		Endif
		nAuxH += aTamCol[4]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[5])
		oDanfe:Say(171, nAuxH + 2, "CFOP", oFont08N:oFont)
		nAuxH += aTamCol[5]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[6])
		oDanfe:Say(171, nAuxH + 2, "UN", oFont08N:oFont)
		nAuxH += aTamCol[6]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[7])
		oDanfe:Say(171, nAuxH + 2, "QUANT.", oFont08N:oFont)
		nAuxH += aTamCol[7]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[8])
		oDanfe:Say(171, nAuxH + 2, "V.UNITARIO", oFont08N:oFont)
		nAuxH += aTamCol[8]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[9])
		oDanfe:Say(171, nAuxH + 2, "V.TOTAL", oFont08N:oFont)
		nAuxH += aTamCol[9]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[10])
		oDanfe:Say(171, nAuxH + 2, "BC.ICMS", oFont08N:oFont)
		nAuxH += aTamCol[10]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[11])
		oDanfe:Say(171, nAuxH + 2, "V.ICMS", oFont08N:oFont)
		nAuxH += aTamCol[11]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[12])
		oDanfe:Say(171, nAuxH + 2, "V.IPI", oFont08N:oFont)
		nAuxH += aTamCol[12]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[13])
		oDanfe:Say(171, nAuxH + 2, "A.ICMS", oFont08N:oFont)
		nAuxH += aTamCol[13]
		oDanfe:Box(163, nAuxH, nColLim, nAuxH + aTamCol[14])
		oDanfe:Say(171, nAuxH + 2, "A.IPI", oFont08N:oFont)

*/

		oDanfe:Box(042+nSomaLin,000,137+nSomaLin,250) //20220301 	
		oDanfe:Say(052+nSomaLin,098, "Identificação do emitente",oFont12N:oFont) //20220301 
		nLinCalc	:=	065
		cStrAux		:=	AllTrim(NoChar(oEmitente:_xNome:Text,lConverte))
		nForTo		:=	Len(cStrAux)/22
		nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
		For nX := 1 To nForTo
			oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*22)+1),22), oFont12N:oFont ) //20220301 
			nLinCalc+=10
		Next nX

		cStrAux		:=	AllTrim(NoChar(oEmitente:_EnderEmit:_xLgr:Text,lConverte))+", "+AllTrim(oEmitente:_EnderEmit:_Nro:Text)
		nForTo		:=	Len(cStrAux)/32
		nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
		For nX := 1 To nForTo
			oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*32)+1),32),oFont08N:oFont) //20220301 
			nLinCalc+=10
		Next nX

		If Type("oEmitente:_EnderEmit:_xCpl") <> "U"
			cStrAux		:=	"Complemento: "+AllTrim(NoChar(oEmitente:_EnderEmit:_xCpl:TEXT,lConverte))
			nForTo		:=	Len(cStrAux)/32
			nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
			For nX := 1 To nForTo
				oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*32)+1),32),oFont08N:oFont) //20220301 
				nLinCalc+=10
			Next nX

			cStrAux		:=	AllTrim(NoChar(oEmitente:_EnderEmit:_xBairro:Text,lConverte))
			If Type("oEmitente:_EnderEmit:_Cep")<>"U"
				cStrAux		+=	" Cep:"+TransForm(oEmitente:_EnderEmit:_Cep:Text,"@r 99999-999")
			EndIf
			nForTo		:=	Len(cStrAux)/32
			nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
			For nX := 1 To nForTo
				oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*32)+1),32),oFont08N:oFont) //20220301 
				nLinCalc+=10
			Next nX
			oDanfe:Say(nLinCalc+nSomaLin,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont) //20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont) //20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, IIF(FwCodEmp() == '01',"WWW.DIWIBOM.COM.BR",""),oFont08N:oFont)	//20201120 - Marchi E-mail da DIWIBOM deve aparecer apenas na empresa 01 //20220301 
		Else
			oDanfe:Say(nLinCalc+nSomaLin,098, NoChar(oEmitente:_EnderEmit:_xBairro:Text,lConverte)+" Cep:"+TransForm(IIF(Type("oEmitente:_EnderEmit:_Cep")=="U","",oEmitente:_EnderEmit:_Cep:Text),"@r 99999-999"),oFont08N:oFont) //20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont) //20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont) //20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, IIF(FwCodEmp() == '01',"WWW.DIWIBOM.COM.BR",""),oFont08N:oFont) //20201120 - Marchi E-mail da DIWIBOM deve aparecer apenas na empresa 01 //20220301
		EndIf

			/*
			oDanfe:Box(000,248,095,351)
			oDanfe:Say(013,255, "DANFE",oFont18N:oFont)
			oDanfe:Say(023,255, "DOCUMENTO AUXILIAR DA",oFont07:oFont)
			oDanfe:Say(033,255, "NOTA FISCAL ELETRÔNICA",oFont07:oFont)
			oDanfe:Say(043,255, "0-ENTRADA",oFont08:oFont)
			oDanfe:Say(053,255, "1-SAÍDA"  ,oFont08:oFont)
			oDanfe:Box(037,305,047,315)
			oDanfe:Say(045,307, oIdent:_TpNf:Text,oFont08N:oFont)
			oDanfe:Say(062,255,"N. "+StrZero(Val(oIdent:_NNf:Text),9),oFont10N:oFont)
			oDanfe:Say(072,255,"SÉRIE "+oIdent:_Serie:Text,oFont10N:oFont)
			oDanfe:Say(082,255,"FOLHA "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2),oFont10N:oFont)
			
			oDanfe:Box(000,350,095,603)
			oDanfe:Box(000,350,040,603)
			oDanfe:Box(040,350,062,603)
			oDanfe:Box(063,350,095,603)
			oDanfe:Say(058,355,TransForm(SubStr(oNF:_InfNfe:_ID:Text,4),"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999"),oFont12N:oFont)
			
			oDanfe:Say(048,355,"CHAVE DE ACESSO DA NF-E",oFont12N:oFont)
			nFontSize := 28
			oDanfe:Code128C(072,370,SubStr(oNF:_InfNfe:_ID:Text,4), nFontSize )
			
			If Empty(cChaveCont)
				oDanfe:Say(075,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont)
				oDanfe:Say(085,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont)
			Endif
			
			If  !Empty(cCodAutDPEC)
				oDanfe:Say(075,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont)
				oDanfe:Say(085,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont)
			Endif
			
			
			If nFolha == 1
				If !Empty(cCodAutDPEC)
					nFontSize := 28
					oDanfe:Code128C(093,370,cCodAutDPEC, nFontSize )
				Endif
			Endif
			
			// inicio do segundo codigo de barras ref. a transmissao CONTIGENCIA OFF LINE
			If !Empty(cChaveCont) .And. Empty(cCodAutDPEC) .And. !(Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900)
				If nFolha == 1
					If !Empty(cChaveCont)
						nFontSize := 28
						oDanfe:Code128C(093,370,cChaveCont, nFontSize )
					EndIf
				Else
					If !Empty(cChaveCont)
						nFontSize := 28
						oDanfe:Code128C(093,370,cChaveCont, nFontSize )
					EndIf
				EndIf
			EndIf
			
			oDanfe:Box(100,000,123,603)
			oDanfe:Box(100,000,123,300)
			oDanfe:Say(109,002,"NATUREZA DA OPERAÇÃO",oFont08N:oFont)
			IF Len(xCfo) > 1
			oDanfe:Say(119,002,"CONFORME ABAIXO",oFont08:oFont)
			Else
			oDanfe:Say(119,002,ALLTRIM(xCFO[1])+" - "+oIdent:_NATOP:TEXT,oFont08:oFont)		   //oDanfe:Say(119,002,oIdent:_NATOP:TEXT,oFont08:oFont)
			EndIf
			If(!Empty(cCodAutDPEC))
				oDanfe:Say(109,300,"NÚMERO DE REGISTRO DPEC",oFont08N:oFont)
			Endif
			If(((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"2") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1")
				oDanfe:Say(109,302,"PROTOCOLO DE AUTORIZAÇÃO DE USO",oFont08N:oFont)
			Endif
			If((oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25")
				oDanfe:Say(109,300,"DADOS DA NF-E",oFont08N:oFont)
			Endif
			oDanfe:Say(119,302,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont)
			nFolha++
			
			oDanfe:Box(126,000,153,603)
			oDanfe:Box(126,000,153,200)
			oDanfe:Box(126,200,153,400)
			oDanfe:Box(126,400,153,603)
			oDanfe:Say(135,002,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
			oDanfe:Say(143,002,IIf(Type("oEmitente:_IE:TEXT")<>"U",oEmitente:_IE:TEXT,""),oFont08:oFont)
			oDanfe:Say(135,205,"INSC.ESTADUAL DO SUBST.TRIB.",oFont08N:oFont)
			oDanfe:Say(143,205,IIf(Type("oEmitente:_IEST:TEXT")<>"U",oEmitente:_IEST:TEXT,""),oFont08:oFont)
			oDanfe:Say(135,405,"CNPJ",oFont08N:oFont)
			oDanfe:Say(143,405,TransForm(oEmitente:_CNPJ:TEXT,IIf(Len(oEmitente:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99")),oFont08:oFont)
			
			*/

		//--------------------------
		//INICIO DE TRATAMENTO ESPECIFICO PARA DIWIBOM  2013
 ///*20220301
		oDanfe:Box(042+nSomaLin,248,137+nSomaLin,351)
		oDanfe:Say(055+nSomaLin,255, "DANFE",oFont18N:oFont)
		oDanfe:Say(065+nSomaLin,255, "DOCUMENTO AUXILIAR DA",oFont07:oFont)
		oDanfe:Say(075+nSomaLin,255, "NOTA FISCAL ELETRÔNICA",oFont07:oFont)
		oDanfe:Say(085+nSomaLin,255, "0-ENTRADA",oFont08:oFont)
		oDanfe:Say(095+nSomaLin,255, "1-SAÍDA"  ,oFont08:oFont)
		oDanfe:Box(078+nSomaLin,305,088+nSomaLin,315)
		oDanfe:Say(085+nSomaLin,307, oIdent:_TpNf:Text,oFont08N:oFont)
		oDanfe:Say(110+nSomaLin,255,"N. "+StrZero(Val(oIdent:_NNf:Text),9),oFont10N:oFont)
		oDanfe:Say(120+nSomaLin,255,"SÉRIE "+oIdent:_Serie:Text,oFont10N:oFont)
		oDanfe:Say(130+nSomaLin,255,"FOLHA "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2),oFont10N:oFont)

		oDanfe:Box(042+nSomaLin,350,088+nSomaLin,603)
		oDanfe:Box(075+nSomaLin,350,110+nSomaLin,603)
		oDanfe:Say(095+nSomaLin,355,TransForm(SubStr(oNF:_InfNfe:_ID:Text,4),"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999"),oFont12N:oFont)
		oDanfe:Box(105+nSomaLin,350,137+nSomaLin,603)

		oDanfe:Say(085+nSomaLin,355,"CHAVE DE ACESSO DA NF-E",oFont12N:oFont)
		nFontSize := 28
		oDanfe:Code128C(072+nSomaLin,370,SubStr(oNF:_InfNfe:_ID:Text,4), nFontSize )
//20220301*/
		If lMv_Logod
			//oDanfe:SayBitmap(000+nSomaLin,000,cLogoD,095,096) //20220301 
			oDanfe:SayBitmap(000+nSomaLin,000,"",095,096) //20220301 
		Else
			//oDanfe:SayBitmap(000+nSomaLin,000,cLogo,095,096) //20220301
			oDanfe:SayBitmap(000+nSomaLin,000,"",095,096) //20220301
		EndIf

		If Empty(cCodAutDPEC)
			If Empty(cChaveCont)
				 oDanfe:Say(117+nSomaLin,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont) //20220301
			  	 oDanfe:Say(127+nSomaLin,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont) //20220301 
			Endif
		Endif

		If  !Empty(cCodAutDPEC)
			 oDanfe:Say(117+nSomaLin,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont) //20220301
			 oDanfe:Say(127+nSomaLin,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont) //20220301
		Endif

		If nFolha == 1
			If !Empty(cCodAutDPEC)
				nFontSize := 28
				 oDanfe:Code128C(135+nSomaLin,370,cCodAutDPEC, nFontSize ) //20220301
			Endif
		Endif

		// inicio do segundo codigo de barras ref. a transmissao CONTIGENCIA OFF LINE
		If !Empty(cChaveCont) .And. Empty(cCodAutDPEC) .And. !(Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900)
			If nFolha == 1
				If !Empty(cChaveCont)
					nFontSize := 28
					 oDanfe:Code128C(135+nSomaLin,370,cChaveCont, nFontSize ) //20220301
				EndIf
			Else
				If !Empty(cChaveCont)
					nFontSize := 28
					 oDanfe:Code128C(112+nSomaLin,370,cChaveCont, nFontSize ) //20220301
				EndIf
			EndIf
		EndIf

		oDanfe:Box(139+nSomaLin,000,162+nSomaLin,603) //20220301
		oDanfe:Box(139+nSomaLin,000,162+nSomaLin,300) //20220301 
		oDanfe:Say(148+nSomaLin,002,"NATUREZA DA OPERAÇÃO",oFont08N:oFont) //20220301
		IF Len(xCFO) > 1
			 oDanfe:Say(158+nSomaLin,002,"CONFORME ABAIXO",oFont08:oFont) //20220301
		Else
			 oDanfe:Say(158+nSomaLin,002,ALLTRIM(xCFO[1])+" - "+alltrim(oIdent:_NATOP:TEXT),oFont08:oFont)		   //oDanfe:Say(119,002,oIdent:_NATOP:TEXT,oFont08:oFont)//20220301
		EndIf

		If !Empty(cCodAutDPEC)
			 oDanfe:Say(148+nSomaLin,300,"NÚMERO DE REGISTRO DPEC",oFont08N:oFont) //20220301
		Endif

		If Empty(cCodAutDPEC) .And. (((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1")
			 oDanfe:Say(148+nSomaLin,302,"PROTOCOLO DE AUTORIZAÇÃO DE USO",oFont08N:oFont) //20220301
		Endif
		If((oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25")
			oDanfe:Say(148+nSomaLin,300,"DADOS DA NF-E",oFont08N:oFont) //20220301 
		Endif

		if dDtReceb == Nil
			//MsgAlert(oNF:_INFNFE:_IDE:_SERIE:TEXT+" "+oNF:_INFNFE:_IDE:_NNF:TEXT)
			dDtReceb := ddatabase
			 oDanfe:Say(158+nSomaLin,302,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont)//20220301
		Else
			//oDanfe:Say(158,302,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont)
			 oDanfe:Say(158+nSomaLin,302,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont)//20220301
		Endif
		nFolha++
	///*20220301
		oDanfe:Box(164+nSomaLin,000,187+nSomaLin,603)
		oDanfe:Box(164+nSomaLin,000,187+nSomaLin,200)
		oDanfe:Box(164+nSomaLin,200,187+nSomaLin,400)
		oDanfe:Box(164+nSomaLin,400,187+nSomaLin,603)
		oDanfe:Say(172+nSomaLin,002,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
		oDanfe:Say(180+nSomaLin,002,IIf(Type("oEmitente:_IE:TEXT")<>"U",oEmitente:_IE:TEXT,""),oFont08:oFont)
		oDanfe:Say(172+nSomaLin,205,"INSC.ESTADUAL DO SUBST.TRIB.",oFont08N:oFont)
		oDanfe:Say(180+nSomaLin,205,IIf(Type("oEmitente:_IEST:TEXT")<>"U",oEmitente:_IEST:TEXT,""),oFont08:oFont)
		oDanfe:Say(172+nSomaLin,405,"CNPJ",oFont08N:oFont)
		oDanfe:Say(180+nSomaLin,405,TransForm(oEmitente:_CNPJ:TEXT,IIf(Len(oEmitente:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99")),oFont08:oFont)
//202203//01*/
		nColLim		:=	Iif(MV_PAR05==1,435,865)

		//FINAL DE TRATAMENTO ESPECIFICO PARA DIWIBOM
		//-----------------------------

		oDanfe:Say(195+nSomaLin,002,"DADOS DO PRODUTO / SERVIÇO",oFont08N:oFont) //20220301 
		oDanfe:Box(197+nSomaLin,000,nColLim+nSomaLin,603) //20220301 

		oDanfe:Box(197+nSomaLin,000,nColLim+nSomaLin,030)//20220301
		oDanfe:Say(205+nSomaLin,002,"CODIGO",oFont08N:oFont) //COD. PROD //20220301 
	///*20220301
		oDanfe:Box(197+nSomaLin,030,nColLim+nSomaLin,152)
		oDanfe:Say(205+nSomaLin,032,"DESCRIÇÃO DO PROD./SER.",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,152,nColLim+nSomaLin,211)
		oDanfe:Say(205+nSomaLin,154,"COD.BAR.",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,210,nColLim+nSomaLin,246)
		oDanfe:Say(205+nSomaLin,212,"NCM/SH",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,246,nColLim+nSomaLin,265)
		oDanfe:Say(205+nSomaLin,248,"CST",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,265,nColLim+nSomaLin,288)
		oDanfe:Say(205+nSomaLin,267,"CFOP",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,288,nColLim+nSomaLin,310)
		oDanfe:Say(205+nSomaLin,290,"UN",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,310,nColLim+nSomaLin,350)
		oDanfe:Say(205+nSomaLin,312,"QUANT.",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,350,nColLim+nSomaLin,395)
		oDanfe:Say(205+nSomaLin,352,"V.UNIT",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,395,nColLim+nSomaLin,438)
		oDanfe:Say(205+nSomaLin,397,"V.TOTAL",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,438,nColLim+nSomaLin,470)
		oDanfe:Say(205+nSomaLin,440,"DESC.",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,470,nColLim+nSomaLin,505)
		oDanfe:Say(205+nSomaLin,472,"B.ICMS",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,505,nColLim+nSomaLin,540)
		oDanfe:Say(205+nSomaLin,507,"V.ICMS",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,535,nColLim+nSomaLin,570)
		oDanfe:Say(205+nSomaLin,537,"B.IPI",oFont08N:oFont)

		oDanfe:Box(197+nSomaLin,570,nColLim+nSomaLin,603)
		oDanfe:Say(205+nSomaLin,572,"A.ICMS",oFont08N:oFont)
		//20220301*/
		//oDanfe:Say(171,572,"A.IPI",oFont08N:oFont)


		//Verifico se ainda existem Dados Adicionais a serem impressos
		nLenMensagens:= Len(aMensagem)
		IF (MV_PAR05 <> 1 .Or. (MV_PAR05 == 1 .And. lFimpar )).And. nMensagem <= nLenMensagens
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Dados Adicionais                                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oDanfe:Say(719+nSomaLin,000,"DADOS ADICIONAIS",oFont08N:oFont) //20220301 
			oDanfe:Box(721+nSomaLin,000,865+nSomaLin,351) //20220301 
			oDanfe:Say(729+nSomaLin,002,"INFORMAÇÕES COMPLEMENTARES",oFont08N:oFont) //20220301

			nLin:= 741
			nLenMensagens:= Len(aMensagem)
			--nMensagem
			For nX := 1 To Min(nLenMensagens - nMensagem, MAXMSG)
				 oDanfe:Say(nLin+nSomaLin,002,aMensagem[nMensagem+nX],oFont08:oFont) //20220301
				nLin:= nLin+10
			Next nX
			nMensagem := nMensagem+nX

			oDanfe:Box(721+nLinhavers+nSomaLin,350,865+nLinhavers,603) //20220301 
			oDanfe:Say(729+nLinhavers+nSomaLin,352,"RESERVADO AO FISCO",oFont08N:oFont) //20220301 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Logotipo Rodape
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if file(cLogoTotvs) .or. Resource2File ( cLogoTotvs, cStartPath+cLogoTotvs )
				oDanfe:SayBitmap(866+nSomaLin,484,"",120,20) //cLogoTotvs,120,20) //20220301 
			endif

			// Seta o máximo de itens para o MAXITEMP2
			nMaxItemP2 := MAXITEMP2
		Else
			// Seta o máximo de itens para o MAXITEMP2F
			nMaxItemP2 := MAXITEMP2F
		EndIF
		If (!(nfolha-1)%2==0) .And. MV_PAR05==1
			If nY+69<nLenItens
				oDanfe:Say(875+nLinhavers+nSomaLin,497,"CONTINUA NO VERSO") //20220301 
			Endif
		End

		nL := 1
	EndIf

	nAuxH := 0
	/*
	If aAux[1][1][nY] == "-"
		oDanfe:Say(nLinha, nAuxH, Replicate("- ", 150), oFont08:oFont)
	Else
		oDanfe:Say(nLinha, nAuxH + 2, aAux[1][1][nY], oFont08:oFont )
		nAuxH += aTamCol[1]
		oDanfe:Say(nLinha, nAuxH + 2, aAux[1][2][nY], oFont08:oFont) // DESCRICAO DO PRODUTO
		nAuxH += aTamCol[2]
		oDanfe:Say(nLinha, nAuxH + 2, aAux[1][3][nY], oFont08:oFont) // NCM
		nAuxH += aTamCol[3]
		oDanfe:Say(nLinha, nAuxH + 2, aAux[1][4][nY], oFont08:oFont) // CST
		nAuxH += aTamCol[4]
		oDanfe:Say(nLinha, nAuxH + 2, aAux[1][5][nY], oFont08:oFont) // CFOP
		nAuxH += aTamCol[5]
		oDanfe:Say(nLinha, nAuxH + 2, aAux[1][6][nY], oFont08:oFont) // UN
		nAuxH += aTamCol[6]
		// Workaround para falha no FWMSPrinter:GetTextWidth()

		nAuxH2 := len(aAux[1][7][nY]) + (nAuxH + (aTamCol[7]) - RetTamTex(aAux[1][7][nY], oFont08:oFont, oDanfe))
		oDanfe:Say(nLinha, nAuxH2, aAux[1][7][nY], oFont08:oFont) // QUANT
		nAuxH += aTamCol[7]

		nAuxH2 := len(aAux[1][8][nY]) + (nAuxH + (aTamCol[8]) - RetTamTex(aAux[1][8][nY], oFont08:oFont, oDanfe))
		oDanfe:Say(nLinha, nAuxH2, aAux[1][8][nY], oFont08:oFont) // V UNITARIO
		nAuxH += aTamCol[8]

		nAuxH2 := len(aAux[1][9][nY]) + (nAuxH + (aTamCol[9]) - RetTamTex(aAux[1][9][nY], oFont08:oFont, oDanfe))
		oDanfe:Say(nLinha, nAuxH2, aAux[1][9][nY], oFont08:oFont) // V. TOTAL
		nAuxH += aTamCol[9]

		nAuxH2 := len(aAux[1][10][nY]) + (nAuxH + (aTamCol[10]) - RetTamTex(aAux[1][10][nY], oFont08:oFont, oDanfe))
		oDanfe:Say(nLinha, nAuxH2, aAux[1][10][nY], oFont08:oFont) // BC. ICMS
		nAuxH += aTamCol[10]

		nAuxH2 := len(aAux[1][11][nY]) + (nAuxH + (aTamCol[11]) - RetTamTex(aAux[1][11][nY], oFont08:oFont, oDanfe))
		oDanfe:Say(nLinha, nAuxH2, aAux[1][11][nY], oFont08:oFont) // V. ICMS
		nAuxH += aTamCol[11]

		nAuxH2 := len(aAux[1][12][nY]) + (nAuxH + (aTamCol[12]) - RetTamTex(aAux[1][12][nY], oFont08:oFont, oDanfe))
		oDanfe:Say(nLinha, nAuxH2, aAux[1][12][nY], oFont08:oFont) // V.IPI
		nAuxH += aTamCol[12]

		nAuxH2 := len(aAux[1][13][nY]) + (nAuxH + (aTamCol[13]) - RetTamTex(aAux[1][13][nY], oFont08:oFont, oDanfe))
		oDanfe:Say(nLinha, nAuxH2, aAux[1][13][nY], oFont08:oFont) // A.ICMS
		nAuxH += aTamCol[13]

		nAuxH2 := len(aAux[1][14][nY]) + (nAuxH + (aTamCol[14]) - RetTamTex(aAux[1][14][nY], oFont08:oFont, oDanfe))
		oDanfe:Say(nLinha, nAuxH2, aAux[1][14][nY], oFont08:oFont) // A.IPI
	EndIf
	*/
	//20190207
	oDanfe:Say(nLinha+25,002,aAux[1][1][nY], oFont08:oFont ) //20220301 o
	oDanfe:Say(nLinha+25,032,aAux[1][2][nY],oFont08:oFont)// DESCRICAO  DO PRODUTO //20220301 
	oDanfe:Say(nLinha+25,156,aAux[1][3][nY],oFont08:oFont)//COD.BAR. //20220301
	oDanfe:Say(nLinha+25,212,aAux[1][4][nY],oFont08:oFont)//NCM //20220301 
	oDanfe:Say(nLinha+25,248,aAux[1][5][nY],oFont08:oFont)//CST //20220301 
	oDanfe:Say(nLinha+25,267,aAux[1][6][nY],oFont08:oFont)//CFOP //20220301 
	oDanfe:SayAlign(nLinha-5+25,258,aAux[1][7][nY],oFont08:oFont,45, 10, , 1,  )//UN //20220301
	oDanfe:SayAlign(nLinha-5+25,297,aAux[1][8][nY],oFont08:oFont,50, 10, , 1,  )//QUANT //20220301
	oDanfe:SayAlign(nLinha-5+25,342,aAux[1][9][nY],oFont08:oFont,50, 10, , 1,  )//V UNITARIO //20220301 
	oDanfe:SayAlign(nLinha-5+25,389,aAux[1][10][nY],oFont08:oFont,45, 10, , 1,  )//V. TOTAL //20220301 
	oDanfe:SayAlign(nLinha-5+25,420,aAux[1][11][nY],oFont08:oFont,45, 10, , 1,  )//DESC //20220301 
	oDanfe:SayAlign(nLinha-5+25,452,aAux[1][12][nY],oFont08:oFont,45, 10, , 1,  )//V.ICMS //20220301 
	oDanfe:SayAlign(nLinha-5+25,498,aAux[1][13][nY],oFont08:oFont,30, 10, , 1,  )//V.IPI //20220301 
	oDanfe:SayAlign(nLinha-5+25,530,aAux[1][14][nY],oFont08:oFont,36, 10, , 1,  )//A.ICMS //20220301 
	oDanfe:SayAlign(nLinha-5+25,562,aAux[1][15][nY],oFont08:oFont,36, 10, , 1,  )//A.IPI //20220301 

	nLinha :=nLinha + 10
Next nY

nLenMensagens := Len(aMensagem)
While nMensagem <= nLenMensagens
	DanfeCpl(oDanfe,aItens,aMensagem,@nItem,@nMensagem,oNFe,oIdent,oEmitente,@nFolha,nFolhas,cCodAutSef,oNfeDPEC,cCodAutDPEC,cDtHrRecCab,cLogoD,aUF) //20220301  
EndDo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finaliza a Impressão                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPreview
	//	oDanfe:Preview()
EndIf

oDanfe:EndPage()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para nao imprimir DANFEs diferentes na mesma folha, uma na FRENTE e outra no VERSO.  |
//|   Isso quando a impressora estiver configurada para frente e verso                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR05==1 .And. MV_PAR01 <> MV_PAR02 .And. (--nFolha)%2<>0
	oDanfe:StartPage()
	oDanfe:EndPage()
EndIf

Return(.T.)

/*
Private oNF         := oNFe:_NFe
Private oDPEC       := oNfeDPEC
Default cCodAutSef  := ""
Default cCodAutDPEC := ""
Default cDtHrRecCab := ""
Default dDtReceb    := CToD("")
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do Complemento da NFe                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function DanfeCpl(oDanfe,aItens,aMensagem,nItem,nMensagem,oNFe,oIdent,oEmitente,nFolha,nFolhas,cCodAutSef,oNfeDPEC,cCodAutDPEC,cDtHrRecCab,cLogoD,aUF)
	Local nX            := 0
	Local nLinha        := 0
	Local nLenMensagens := Len(aMensagem)
	Local nItemOld	    := nItem
	Local nMensagemOld  := nMensagem
	Local nForMensagens := 0
	Local lMensagens    := .F.
	Local cLogo      	:= FisxLogo("1")
	Local cChaveCont 	:= ""
	Local lConverte     := GetNewPar("MV_CONVERT",.F.)
	Local lMv_Logod := If(GetNewPar("MV_LOGOD", "N" ) == "S", .T., .F.   )

	Local 	cCNPJCPF :=  ""
	Local 	cUF      :=  ""
	Local 	cDataEmi :=  ""
	Local 	cTPEmis  :=  ""
	Local 	cValIcm  :=  ""
	Local 	cICMSp   :=  ""
	Local 	cICMSs   :=  ""
	local cLogoTotvs := ""	//"Powered_by_TOTVS.bmp"
	local cStartPath := GetSrvProfString("Startpath","")

	If (nLenMensagens - (nMensagemOld - 1)) > 0
		lMensagens := .T.

	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ------------------------ÄÄÄÄ¿
	//³Dados Adicionais segunda parte em diante³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄ------------------------ÄÄÄÄÙ
	If lMensagens
		nLenMensagens := Len(aMensagem)
		nForMensagens := Min(nLenMensagens, MAXITEMP2 + (nMensagemOld - 1) - (nItem - nItemOld))
		oDanfe:EndPage()
		oDanfe:StartPage()
		nLinha    :=180
		oDanfe:Say(160+nSomaLin,000,"DADOS ADICIONAIS",oFont08N:oFont) //20220301
		oDanfe:Box(172+nSomaLin,000,865+nSomaLin,351) //20220301 
		oDanfe:Say(170+nSomaLin,002,"INFORMAÇÕES COMPLEMENTARES",oFont08N:oFont) //20220301
		oDanfe:Box(172+nSomaLin,350,865,603) //20220301 
		oDanfe:Say(170+nSomaLin,352,"RESERVADO AO FISCO",oFont08N:oFont) //20220301 


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Logotipo Rodape
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if file(cLogoTotvs) .or. Resource2File ( cLogoTotvs, cStartPath+cLogoTotvs )
			oDanfe:SayBitmap(866+nSomaLin,484,cLogoTotvs,120,20) //20220301 
		endif

		oDanfe:Box(000+nSomaLin,000,095+nSomaLin,250) //20220301 
		oDanfe:Say(010+nSomaLin,098, "Identificação do emitente",oFont12N:oFont) //20220301 
		nLinCalc	:=	023
		cStrAux		:=	AllTrim(NoChar(oEmitente:_xNome:Text,lConverte))
		nForTo		:=	Len(cStrAux)/25
		nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
		For nX := 1 To nForTo
			oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*25)+1),25), oFont12N:oFont ) //20220301 
			nLinCalc+=10
		Next nX

		cStrAux		:=	AllTrim(NoChar(oEmitente:_EnderEmit:_xLgr:Text,lConverte))+", "+AllTrim(oEmitente:_EnderEmit:_Nro:Text)
		nForTo		:=	Len(cStrAux)/40
		nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
		For nX := 1 To nForTo
			oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont) //20220301 
			nLinCalc+=10
		Next nX

		If Type("oEmitente:_EnderEmit:_xCpl") <> "U"
			cStrAux		:=	"Complemento: "+AllTrim(NoChar(oEmitente:_EnderEmit:_xCpl:TEXT,lConverte))
			nForTo		:=	Len(cStrAux)/40
			nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
			For nX := 1 To nForTo
				oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont) //20220301 
				nLinCalc+=10
			Next nX

			cStrAux		:=	AllTrim(NoChar(oEmitente:_EnderEmit:_xBairro:Text,lConverte))
			If Type("oEmitente:_EnderEmit:_Cep")<>"U"
				cStrAux		+=	" Cep:"+TransForm(oEmitente:_EnderEmit:_Cep:Text,"@r 99999-999")
			EndIf
			nForTo		:=	Len(cStrAux)/40
			nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
			For nX := 1 To nForTo
				oDanfe:Say(nLinCalc+nSomaLin,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont) //20220301 
				nLinCalc+=10
			Next nX
			oDanfe:Say(nLinCalc+nSomaLin,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont) //20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont) //20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, IIF(FwCodEmp() == '01',"WWW.DIWIBOM.COM.BR",""),oFont08N:oFont)		//2019  //20201120 - Marchi E-mail da DIWIBOM deve aparecer apenas na empresa 01 //20220301 
		Else
			oDanfe:Say(nLinCalc+nSomaLin,098, oEmitente:_EnderEmit:_xBairro:Text+" Cep:"+TransForm(IIF(Type("oEmitente:_EnderEmit:_Cep")=="U","",oEmitente:_EnderEmit:_Cep:Text),"@r 99999-999"),oFont08N:oFont)//20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont) //20220301 
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont) //20220301
			nLinCalc+=10
			oDanfe:Say(nLinCalc+nSomaLin,098, IIF(FwCodEmp() == '01',"WWW.DIWIBOM.COM.BR",""),oFont08N:oFont)		//2019 //20201120 - Marchi E-mail da DIWIBOM deve aparecer apenas na empresa 01 //20220301 
		EndIf
		///*20220301
		oDanfe:Box(000+nSomaLin,248,095+nSomaLin,351)
		oDanfe:Say(013+nSomaLin,255, "DANFE",oFont18N:oFont)
		oDanfe:Say(023+nSomaLin,255, "DOCUMENTO AUXILIAR DA",oFont07:oFont)
		oDanfe:Say(033+nSomaLin,255, "NOTA FISCAL ELETRÔNICA",oFont07:oFont)
		oDanfe:Say(043+nSomaLin,255, "0-ENTRADA",oFont08:oFont)
		oDanfe:Say(053+nSomaLin,255, "1-SAÍDA"  ,oFont08:oFont)
		oDanfe:Box(037+nSomaLin,305,047+nSomaLin,315)
		oDanfe:Say(045+nSomaLin,307, oIdent:_TpNf:Text,oFont08N:oFont)
		oDanfe:Say(062+nSomaLin,255,"N. "+StrZero(Val(oIdent:_NNf:Text),9),oFont10N:oFont)
		oDanfe:Say(072+nSomaLin,255,"SÉRIE "+SubStr(oIdent:_Serie:Text,1,3),oFont10N:oFont)
		oDanfe:Say(082+nSomaLin,255,"FOLHA "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2),oFont10N:oFont)

		oDanfe:Box(000+nSomaLin,350,095+nSomaLin,603)
		oDanfe:Box(000+nSomaLin,350,040+nSomaLin,603)
		oDanfe:Box(040+nSomaLin,350,062+nSomaLin,603)
		oDanfe:Box(063+nSomaLin,350,095+nSomaLin,603)
		oDanfe:Say(058+nSomaLin,355,TransForm(SubStr(oNF:_InfNfe:_ID:Text,4),"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999"),oFont12N:oFont)

		oDanfe:Say(048+nSomaLin,355,"CHAVE DE ACESSO DA NF-E",oFont12N:oFont)
		nFontSize := 28
		oDanfe:Code128C(036+nSomaLin,370,SubStr(oNF:_InfNfe:_ID:Text,4), nFontSize )
		//20220301*/
		If lMv_Logod
			//20190121
			//oDanfe:SayBitmap(000,000,cLogoD,095,096)
			oDanfe:SayBitmap(000+nSomaLin,000,"",095,096) //20220301 
		Else
			//20190121
			//oDanfe:SayBitmap(000,000,cLogo,095,096)
			oDanfe:SayBitmap(000+nSomaLin,000,"",095,096) //20220301 
		EndIf

		If Empty(cChaveCont)
			oDanfe:Say(075+nSomaLin,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont) // 20220301 
			oDanfe:Say(085+nSomaLin,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont) //20220301 
		Endif

		If  !Empty(cCodAutDPEC)
			oDanfe:Say(075+nSomaLin,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont) //20220301 
			oDanfe:Say(085+nSomaLin,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont) //20220301 
		Endif


		If nFolha == 1
			If !Empty(cCodAutDPEC)
				nFontSize := 28
				oDanfe:Code128C(093+nSomaLin,370,cCodAutDPEC, nFontSize ) //20220301 
			Endif
		Endif

		// inicio do segundo codigo de barras ref. a transmissao CONTIGENCIA OFF LINE
		If !Empty(cChaveCont) .And. Empty(cCodAutDPEC) .And. !(Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900)
			If nFolha == 1
				If !Empty(cChaveCont)
					nFontSize := 28
					oDanfe:Code128C(093+nSomaLin,370,cChaveCont, nFontSize ) //20220301 
				EndIf
			Else
				If !Empty(cChaveCont)
					nFontSize := 28
					oDanfe:Code128C(093+nSomaLin,370,cChaveCont, nFontSize ) //20220301 
				EndIf
			EndIf
		EndIf

		oDanfe:Box(100+nSomaLin,000,123+nSomaLin,603) //20220301 
		oDanfe:Box(100+nSomaLin,000,123+nSomaLin,300) //20220301 
		oDanfe:Say(109+nSomaLin,002,"NATUREZA DA OPERAÇÃO",oFont08N:oFont) //20220301 
		oDanfe:Say(119+nSomaLin,002,oIdent:_NATOP:TEXT,oFont08:oFont) //20220301 
		If(!Empty(cCodAutDPEC))
			oDanfe:Say(109+nSomaLin,300,"NÚMERO DE REGISTRO DPEC",oFont08N:oFont) //20220301 
		Endif
		If(((Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"2") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1")
			oDanfe:Say(109+nSomaLin,302,"PROTOCOLO DE AUTORIZAÇÃO DE USO",oFont08N:oFont) //20220301 o
		Endif
		If((oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25")
			oDanfe:Say(109+nSomaLin,300,"DADOS DA NF-E",oFont08N:oFont) //20220301 
		Endif

		If !Empty(cCodAutDPEC) .And. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"4"
			cDataEmi := Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",Substr(oNFe:_NFE:_INFNFE:_IDE:_DHEMI:Text,9,2),Substr(oNFe:_NFE:_INFNFE:_IDE:_DEMI:Text,9,2))
			cTPEmis  := "4"

			If Type("oDPEC:_ENVDPEC:_INFDPEC:_RESNFE") <> "U"
				cUF      := aUF[aScan(aUF,{|x| x[1] == oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_UF:Text})][02]
				cValIcm := StrZero(Val(StrTran(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VNF:TEXT,".","")),14)
				cICMSp := iif(Val(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VICMS:TEXT)>0,"1","2")
				cICMSs := iif(Val(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VST:TEXT)>0,"1","2")
			ElseIf type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST") <> "U" //EPEC NFE
				If Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_UF:TEXT") <> "U"
					cUF := aUF[aScan(aUF,{|x| x[1] == oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_UF:TEXT})][02]
				EndIf
				If Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VNF:TEXT") <> "U"
					cValIcm := StrZero(Val(StrTran(oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VNF:TEXT,".","")),14)
				EndIf
				If 	Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VICMS:TEXT") <> "U"
					cICMSp:= IIf(Val(oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VICMS:TEXT) > 0,"1","2")
				EndIf
				If 	Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VST:TEXT") <> "U"
					cICMSs := IIf(Val(oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VST:TEXT )> 0,"1","2")
				EndIf
			EndIf

		ElseIF (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25"
			cUF      := aUF[aScan(aUF,{|x| x[1] == oNFe:_NFE:_INFNFE:_DEST:_ENDERDEST:_UF:Text})][02]
			cDataEmi := Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",Substr(oNFe:_NFE:_INFNFE:_IDE:_DHEMI:Text,9,2),Substr(oNFe:_NFE:_INFNFE:_IDE:_DEMI:Text,9,2))
			cTPEmis  := oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT
			cValIcm  := StrZero(Val(StrTran(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VNF:TEXT,".","")),14)
			cICMSp   := iif(Val(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VICMS:TEXT)>0,"1","2")
			cICMSs   :=iif(Val(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VST:TEXT)>0,"1","2")
		EndIf
		If !Empty(cUF) .And. !Empty(cDataEmi) .And. !Empty(cTPEmis) .And. !Empty(cValIcm) .And. !Empty(cICMSp) .And. !Empty(cICMSs)
			If Type("oNF:_InfNfe:_DEST:_CNPJ:Text")<>"U"
				cCNPJCPF := oNF:_InfNfe:_DEST:_CNPJ:Text
				If cUf == "99"
					cCNPJCPF := STRZERO(val(cCNPJCPF),14)
				EndIf
			ElseIf Type("oNF:_INFNFE:_DEST:_CPF:Text")<>"U"
				cCNPJCPF := oNF:_INFNFE:_DEST:_CPF:Text
				cCNPJCPF := STRZERO(val(cCNPJCPF),14)
			Else
				cCNPJCPF := ""
			EndIf
			cChaveCont += cUF+cTPEmis+cCNPJCPF+cValIcm+cICMSp+cICMSs+cDataEmi
			cChaveCont := cChaveCont+Modulo11(cChaveCont)
		EndIf

		oDanfe:Say(119+nSomaLin,302,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text)),AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text)))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text)),AllTrim(ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text)))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont)//20220301  
		nFolha++
///*20220301 
		oDanfe:Box(126+nSomaLin,000,153+nSomaLin,603)
		oDanfe:Box(126+nSomaLin,000,153+nSomaLin,200)
		oDanfe:Box(126+nSomaLin,200,153+nSomaLin,400)
		oDanfe:Box(126+nSomaLin,400,153+nSomaLin,603)
		oDanfe:Say(135+nSomaLin,002,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
		oDanfe:Say(143+nSomaLin,002,IIf(Type("oEmitente:_IE:TEXT")<>"U",oEmitente:_IE:TEXT,""),oFont08:oFont)
		oDanfe:Say(135+nSomaLin,205,"INSC.ESTADUAL DO SUBST.TRIB.",oFont08N:oFont)
		oDanfe:Say(143+nSomaLin,205,IIf(Type("oEmitente:_IEST:TEXT")<>"U",oEmitente:_IEST:TEXT,""),oFont08:oFont)
		oDanfe:Say(135+nSomaLin,405,"CNPJ",oFont08N:oFont)
		oDanfe:Say(143+nSomaLin,405,TransForm(oEmitente:_CNPJ:TEXT,IIf(Len(oEmitente:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99")),oFont08:oFont)
//20220301 */
		For nX := nMensagem To nForMensagens
			oDanfe:Say(nlinha+nSomaLin,002,aMensagem[nX],oFont08:oFont) //20220301 
			nMensagem++
			nLinha:= nLinha+ 10
		Next nX
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finalizacao da pagina do objeto grafico                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oDanfe:EndPage()

Return(.T.)

Static Function GetXML(cIdEnt,aIdNFe,cModalidade)

	Local aRetorno		:= {}
	Local aDados		:= {}

	Local cURL			:= PadR(GetNewPar("MV_SPEDURL","http://localhost:8080/sped"),250)
	Local cModel		:= "55"


	Local nZ			:= 0
	Local nCount		:= 0

	Local oWS

	If Empty(cModalidade)

		oWS := WsSpedCfgNFe():New()
		oWS:cUSERTOKEN := "TOTVS"
		oWS:cID_ENT    := cIdEnt
		oWS:nModalidade:= 0
		oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		oWS:cModelo    := cModel
		If oWS:CFGModalidade()
			cModalidade    := SubStr(oWS:cCfgModalidadeResult,1,1)
		Else
			cModalidade    := ""
		EndIf

	EndIf

	oWs := nil

	For nZ := 1 To len(aIdNfe)

		nCount++

		aDados := executeRetorna( aIdNfe[nZ], cIdEnt )

		if ( nCount == 10 )
			delClassIntF()
			nCount := 0
		endif

		aAdd(aRetorno,aDados)

	Next nZ

Return(aRetorno)

Static Function ConvDate(cData)

	Local dData
	cData  := StrTran(cData,"-","")
	dData  := Stod(cData)
Return PadR(StrZero(Day(dData),2)+ "/" + StrZero(Month(dData),2)+ "/" + StrZero(Year(dData),4),15)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DANFE     ºAutor  ³Marcos Taranta      º Data ³  10/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pega uma posição (nTam) na string cString, e retorna o      º±±
±±º          ³caractere de espaço anterior.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EspacoAt(cString, nTam)

	Local nRetorno := 0
	Local nX       := 0

/**
* Caso a posição (nTam) for maior que o tamanho da string, ou for um valor
* inválido, retorna 0.
*/
	If nTam > Len(cString) .Or. nTam < 1
		nRetorno := 0
		Return nRetorno
	EndIf

/**
* Procura pelo caractere de espaço anterior a posição e retorna a posição
* dele.
*/
	nX := nTam
	While nX > 1
		If Substr(cString, nX, 1) == " "
			nRetorno := nX
			Return nRetorno
		EndIf

		nX--
	EndDo

/**
* Caso não encontre nenhum caractere de espaço, é retornado 0.
*/
	nRetorno := 0

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DANFE_V   ³ Autor ³ Luana Ferrari        ³ Data ³ 20/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para verificar a ultima versao do fonte   ³±±
±±³			 ³ DANFEII..PRW aplicado no rpo do cliente, assim verificando ³±±
±±³			 ³ a necessidade de uma atualizacao neste fonte.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FAT/FIS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function DANFE_V
//Local nRet := 20100720 // 20 de Julho de 2010 # Luana Ferrari
//Local nRet := 20100929 // 29 de Setembro de 2010 # Roberto Souza
	Local nRet := 20130417 // 17 de Abril de 2013 # Rafael Iaquinto
Return nRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DANFE     ºAutor  ³Fabio Santana	     º Data ³  04/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte caracteres espceiais						          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
STATIC FUNCTION NoChar(cString,lConverte)

	Default lConverte := .F.

	If lConverte
		cString := (StrTran(cString,"&lt;","<"))
		cString := (StrTran(cString,"&gt;",">"))
		cString := (StrTran(cString,"&amp;","&"))
		cString := (StrTran(cString,"&quot;",'"'))
		cString := (StrTran(cString,"&#39;","'"))
	EndIf

Return(cString)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DANFEIII  ºAutor  ³Microsiga           º Data ³  12/17/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamento para o código do item                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION MaxCod(cString,nTamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para saber quantos caracteres irão caber na linha ³
//³ visto que letras ocupam mais espaço do que os números.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Local nMax	:= 0
	Local nY   	:= 0
	Default nTamanho := 45

	For nMax := 1 to Len(cString)
		If IsAlpha(SubStr(cString,nMax,1)) .And. SubStr(cString,nMax,1) $ "MOQW"  // Caracteres que ocupam mais espaço em pixels
			nY += 7
		Else
			nY += 5
		EndIf

		If nY > nTamanho   // é o máximo de espaço para uma coluna
			nMax--
			Exit
		EndIf
	Next

Return nMax

//-----------------------------------------------------------------------
/*/{Protheus.doc} RetTamCol
Retorna um array do mesmo tamanho do array de entrada, contendo as
medidas dos maiores textos para cálculo de colunas.

@author Marcos Taranta
@since 24/05/2011
@version 1.0

@param  aCabec     Array contendo as strings de cabeçalho das colunas
        aValores   Array contendo os valores que serão populados nas
                   colunas.
        oPrinter   Objeto de impressão instanciado para utilizar o método
                   nativo de cálculo de tamanho de texto.
        oFontCabec Objeto da fonte que será utilizada no cabeçalho.
        oFont      Objeto da fonte que será utilizada na impressão.

@return aTamCol  Array contendo os tamanhos das colunas baseados nos
                 valores.
/*/
//-----------------------------------------------------------------------
Static Function RetTamCol(aCabec, aValores, oPrinter, oFontCabec, oFont)

	Local aTamCol    := {}
	Local nAux       := 0

	Local nX         := 0
	Local nY         := 0

	Local oFontSize	 := FWFontSize():new()

	For nX := 1 To Len(aCabec)

		AADD(aTamCol, {})
		//aTamCol[nX] := Round(oPrinter:GetTextWidth(aCabec[nX], oFontCabec) * nConsNeg + 4, 0)
		aTamCol[nX] := oFontSize:getTextWidth( alltrim(aCabec[nX]), oFontCabec:Name, oFontCabec:nWidth, oFontCabec:Bold, oFontCabec:Italic )

	Next nX

	For nX := 1 To Len(aValores[1])

		nAux := 0

		For nY := 1 To Len(aValores[1][nX])

			If (oPrinter:GetTextWidth(aValores[1][nX][nY], oFont) * nConsTex) > nAux
				//nAux := Round(oPrinter:GetTextWidth(aValores[1][nX][nY], oFont) * nConsTex + 4, 0)
				nAux := oFontSize:getTextWidth( Alltrim(aValores[1][nX][nY]), oFontCabec:Name, oFontCabec:nWidth, oFontCabec:Bold, oFontCabec:Italic )
			EndIf

		Next nY

		If aTamCol[nX] < nAux
			aTamCol[nX] := nAux
		EndIf

	Next nX

	// Checa se os campos completam a página, senão joga o resto na coluna da
	//   descrição de produtos/serviços
	nAux := 0
	For nX := 1 To Len(aTamCol)

		nAux += aTamCol[nX]

	Next nX
	If nAux < 603
		aTamCol[2] += 603 - nAux
	EndIf
	If nAux > 603
		aTamCol[2] -= nAux - 603
	EndIf

Return aTamCol

//-----------------------------------------------------------------------
/*/{Protheus.doc} RetTamTex
Retorna o tamanho em pixels de uma string. (Workaround para o GetTextWidth)

@author Marcos Taranta
@since 24/05/2011
@version 1.0

@param  cTexto   Texto a ser medido.
        oFont    Objeto instanciado da fonte a ser utilizada.
        oPrinter Objeto de impressão instanciado.

@return nTamanho Tamanho em pixels da string.
/*/
//-----------------------------------------------------------------------
Static Function RetTamTex(cTexto, oFont, oPrinter)

	Local nTamanho := 0
	//Local oFontSize:= FWFontSize():new()
	Local cAux := ""

	Local cValor := "0123456789"
	Local cVirgPonto := ",."
	Local cPerc := "%"
	Local nX := 0

	//nTamanho := oPrinter:GetTextWidth(cTexto, oFont)
	//nTamanho := oFontSize:getTextWidth( cTexto, oFont:Name, oFont:nWidth, oFont:Bold, oFont:Italic )
	/*O calculo abaixo é o mesmo realizado pela oFontSize:getTextWidth
	Retorna 5 para numeros (0123456789), 2 para virgula e ponto (, .) e 7 para percentual (%)
	O ajuste foi realizado para diminuir o tempo na impressão de um danfe com muitos itens*/
	For nX:= 1 to len(cTexto)
		cAux:= Substr(cTexto,nX,1)
		If cAux $ cValor
			nTamanho += 5
		ElseIf cAux $ cVirgPonto
			nTamanho += 2
		ElseIf cAux $ cPerc
			nTamanho += 7
		EndIf
	Next nX

  	nTamanho := Round(nTamanho, 0)

Return nTamanho

//-----------------------------------------------------------------------
/*/{Protheus.doc} PosQuebrVal
Retorna a posição onde um valor deve ser quebrado

@author Marcos Taranta
@since 27/05/2011
@version 1.0

@param  cTexto Texto a ser medido.

@return nPos   Posição aonde o valor deve ser quebrado.
/*/
//-----------------------------------------------------------------------
Static Function PosQuebrVal(cTexto)

	Local nPos := 0

	If Empty(cTexto)
		Return 0
	EndIf

	If Len(cTexto) <= MAXVALORC
		Return Len(cTexto)
	EndIf

	If SubStr(cTexto, MAXVALORC, 1) $ ",."
		nPos := MAXVALORC - 2
	Else
		nPos := MAXVALORC
	EndIf

Return nPos

//-----------------------------------------------------------------------
/*/{Protheus.doc} executeRetorna
Executa o retorna de notas

@author Henrique Brugugnoli
@since 17/01/2013
@version 1.0

@param  cID ID da nota que sera retornado

@return aRetorno   Array com os dados da nota
/*/
//-----------------------------------------------------------------------
static function executeRetorna( aNfe, cIdEnt, lUsacolab )

Local aExecute		:= {}
Local aFalta		:= {}
Local aResposta		:= {}
Local aRetorno		:= {}
Local aDados		:= {}
Local aIdNfe		:= {}

Local cAviso		:= ""
Local cDHRecbto		:= ""
Local cDtHrRec		:= ""
Local cDtHrRec1		:= ""
Local cErro			:= ""
Local cModTrans		:= ""
Local cProtDPEC		:= ""
Local cProtocolo	:= ""
Local cMsgNFE			:= ""
Local cRetDPEC		:= ""
Local cRetorno		:= ""
Local cCodRetNFE	:= ""
Local cURL			:= PadR(GetNewPar("MV_SPEDURL","http://localhost:8080/sped"),250)
Local cModel		:= "55"

Local dDtRecib		:= CToD("")

Local lFlag			:= .T.

Local nDtHrRec1		:= 0
Local nL			:= 0
Local nX			:= 0
Local nY			:= 0
Local nZ			:= 1
Local nCount		:= 0
Local nLenNFe
Local nLenWS

Local oWS

Private oDHRecbto
Private oNFeRet
Private oDoc

default lUsacolab	:= .F.

aAdd(aIdNfe,aNfe)

if !lUsacolab

	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN        := "TOTVS"
	oWS:cID_ENT           := cIdEnt
	oWS:nDIASPARAEXCLUSAO := 0
	oWS:_URL 			  := AllTrim(cURL)+"/NFeSBRA.apw"
	oWS:oWSNFEID          := NFESBRA_NFES2():New()
	oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()

	aadd(aRetorno,{"","",aIdNfe[nZ][4]+aIdNfe[nZ][5],"","","",CToD(""),"","",""})

	aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
	Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := aIdNfe[nZ][4]+aIdNfe[nZ][5]

	If oWS:RETORNANOTASNX()
		If Len(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5) > 0
			For nX := 1 To Len(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5)
				cRetorno        := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CXML
				cProtocolo      := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CPROTOCOLO
				cDHRecbto  		:= oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CXMLPROT
				oNFeRet			:= XmlParser(cRetorno,"_",@cAviso,@cErro)
				cModTrans		  := IIf(Type("oNFeRet:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT") <> "U",IIf (!Empty("oNFeRet:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT"),oNFeRet:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT,1),1)
				If ValType(oWs:OWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:OWSDPEC)=="O"
					cRetDPEC        := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSDPEC:CXML
					cProtDPEC       := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSDPEC:CPROTOCOLO
				EndIf


				//Tratamento para gravar a hora da transmissao da NFe
				If !Empty(cProtocolo)
					oDHRecbto		:= XmlParser(cDHRecbto,"","","")
					cDtHrRec		:= IIf(Type("oDHRecbto:_ProtNFE:_INFPROT:_DHRECBTO:TEXT")<>"U",oDHRecbto:_ProtNFE:_INFPROT:_DHRECBTO:TEXT,"")
					nDtHrRec1		:= RAT("T",cDtHrRec)

					If nDtHrRec1 <> 0
						cDtHrRec1   :=	SubStr(cDtHrRec,nDtHrRec1+1)
						dDtRecib	:=	SToD(StrTran(SubStr(cDtHrRec,1,AT("T",cDtHrRec)-1),"-",""))
					EndIf

					AtuSF2Hora(cDtHrRec1,aIdNFe[nZ][5]+aIdNFe[nZ][4]+aIdNFe[nZ][6]+aIdNFe[nZ][7])

				EndIf

				nY := aScan(aIdNfe,{|x| x[4]+x[5] == SubStr(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:CID,1,Len(x[4]+x[5]))})

				oWS:cIdInicial    := aIdNfe[nZ][4]+aIdNfe[nZ][5]
				oWS:cIdFinal      := aIdNfe[nZ][4]+aIdNfe[nZ][5]
				If oWS:MONITORFAIXA()
					cCodRetNFE := oWS:oWsMonitorFaixaResult:OWSMONITORNFE[1]:OWSERRO:OWSLOTENFE[len(oWS:oWsMonitorFaixaResult:OWSMONITORNFE[1]:OWSERRO:OWSLOTENFE)]:CCODRETNFE
					cMsgNFE	:= oWS:oWsMonitorFaixaResult:OWSMONITORNFE[1]:OWSERRO:OWSLOTENFE[len(oWS:oWsMonitorFaixaResult:OWSMONITORNFE[1]:OWSERRO:OWSLOTENFE)]:CMSGRETNFE
				EndIf

				If nY > 0
					aRetorno[nY][1] := cProtocolo
					aRetorno[nY][2] := cRetorno
					aRetorno[nY][4] := cRetDPEC
					aRetorno[nY][5] := cProtDPEC
					aRetorno[nY][6] := cDtHrRec1
					aRetorno[nY][7] := dDtRecib
					aRetorno[nY][8] := cModTrans
					aRetorno[nY][9] := cCodRetNFE
					aRetorno[nY][10]:= cMsgNFE

					//aadd(aResposta,aIdNfe[nY])
				EndIf
				cRetDPEC := ""
				cProtDPEC:= ""
			Next nX
			/*For nX := 1 To Len(aIdNfe)
				If aScan(aResposta,{|x| x[4] == aIdNfe[nX,04] .And. x[5] == aIdNfe[nX,05] })==0

					conout("Falta")
					conout(aIdNfe[nX][4]+" - "+aIdNfe[nX][5])
					aadd(aFalta,aIdNfe[nX])
				EndIf
			Next nX
			If Len(aFalta)>0
				aExecute := GetXML(cIdEnt,aFalta,@cModalidade)
			Else
				aExecute := {}
			EndIf*/
			/*For nX := 1 To Len(aExecute)
				nY := aScan(aRetorno,{|x| x[3] == aExecute[nX][03]})
				If nY == 0
					aadd(aRetorno,{aExecute[nX][01],aExecute[nX][02],aExecute[nX][03]})
				Else
					aRetorno[nY][01] := aExecute[nX][01]
					aRetorno[nY][02] := aExecute[nX][02]
				EndIf
			Next nX*/
		EndIf
	Else
		Aviso("DANFE",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
	EndIf
else
	oDoc 			:= ColaboracaoDocumentos():new()
	oDoc:cModelo	:= "NFE"
	oDoc:cTipoMov	:= "1"
	oDoc:cIDERP	:= aIdNfe[nZ][4]+aIdNfe[nZ][5]+FwGrpCompany()+FwCodFil()

	aadd(aRetorno,{"","",aIdNfe[nZ][4]+aIdNfe[nZ][5],"","","",CToD(""),"","",""})

	if odoc:consultar()
		aDados := ColDadosNf(1)

		if !Empty(oDoc:cXMLRet)
			cRetorno	:= oDoc:cXMLRet
		else
			cRetorno	:= oDoc:cXml
		endif

		aDadosXml := ColDadosXMl(cRetorno, aDados, @cErro, @cAviso)

		if '<obsCont xCampo="nRegDPEC">' $ cRetorno
			aDadosXml[9] := SubStr(cRetorno,At('<obsCont xCampo="nRegDPEC"><xTexto>',cRetorno)+35,15)
		endif

		cProtocolo		:= aDadosXml[3]
		cModTrans		:= IIF(Empty(aDadosXml[5]),aDadosXml[7],aDadosXml[5])
		cCodRetNFE := aDadosXml[1]
		cMsgNFE := iif (aDadosXml[2]<> nil ,aDadosXml[2],"")
		//Dados do DEPEC
		If !Empty( aDadosXml[9] )
			cRetDPEC        := cRetorno
			cProtDPEC       := aDadosXml[9]
		EndIf

		//Tratamento para gravar a hora da transmissao da NFe
		If !Empty(cProtocolo)
			cDtHrRec		:= aDadosXml[4]
			nDtHrRec1		:= RAT("T",cDtHrRec)

			If nDtHrRec1 <> 0
				cDtHrRec1   :=	SubStr(cDtHrRec,nDtHrRec1+1)
				dDtRecib	:=	SToD(StrTran(SubStr(cDtHrRec,1,AT("T",cDtHrRec)-1),"-",""))
			EndIf

			AtuSF2Hora(cDtHrRec1,aIdNFe[nZ][5]+aIdNFe[nZ][4]+aIdNFe[nZ][6]+aIdNFe[nZ][7])

		EndIf

		aRetorno[1][1] := cProtocolo
		aRetorno[1][2] := cRetorno
		aRetorno[1][4] := cRetDPEC
		aRetorno[1][5] := cProtDPEC
		aRetorno[1][6] := cDtHrRec1
		aRetorno[1][7] := dDtRecib
		aRetorno[1][8] := cModTrans
		aRetorno[1][9] := cCodRetNFE
		aRetorno[1][10]:= cMsgNFE

		cRetDPEC := ""
		cProtDPEC:= ""

	endif
endif

oWS       := Nil
oDHRecbto := Nil
oNFeRet   := Nil

return aRetorno[len(aRetorno)]


//-----------------------------------------------------------------------
/*/{Protheus.doc} SimpDanfe
Impressao do formulario DANFE grafico conforme laytout no formato
simplificado.

@author Rafael Iaquinto
@since 17.04.2013
@version 10

@param		oDanfe		Objeto FWMSPrinter, para desenho do documento.
@param		oNfe		Objeto do XML da NF-e
@param		cCodAutSef	Código de autorização da NF-e
@param		cModalidade	Modalidade de transmissão da NF-e
@param		oNfeDPEC	Objeto do XML do DPEC.
@param		cCodAutDPEC	Codigo de autorização do DPEC
@param		cDtHrRecCab	Hora de Recebimento da NF-e
@param		dDtReceb	Data de recebimento da NF-e
@param		aNota		Array com informações do documento a ser impresso.

@return		.T.
/*/
//-----------------------------------------------------------------------
Static Function SimpDanfe(oDanfe,oNfe,cCodAutSef,cModalidade,oNfeDPEC,cCodAutDPEC,cDtHrRecCab,dDtReceb,aNota)

Local cLogo      	:= FisxLogo("1")
Local cUF      	:= ""
Local cDataEmi 	:= ""
Local cTPEmis  	:= ""
Local cValIcm  	:= ""
Local cICMSp   	:= ""
Local cICMSs   	:= ""

Local nX			:= 0
Local nY			:= 0
Local nZ			:= 0
Local nFolha      := 1
Local nFolhas		:= 0
Local nMaxDes	    := 54
Local nMaxI		:= 066 //MAXIMO DE ITENS PRIMEIRA PAGINA
Local nMaxI2		:= 080 //MAXIMO DE ITENS SEGUNDA PAG. SE FOR O VERSO PAGINA
Local nMaxIAll		:= 085 //MAXIMO DE ITENS DA TERCEIRA PAGINA EM DIANTE
Local nFimL		:= 855 //NUMERO DA LINHA FINAL QUANDO HOUVER MAIS PAGINAS
Local nFimLUlt		:= 825 //NUMERO DA LINHA FINAL SE FOR ULTIMA PAGINA

Local aIndImp	    := {}
Local aIndAux	    := {}
Local aItens		:= {}
Local aMensagem   := {}
Local aSitTrib		:= {}
Local aSitSN		:= {}
Local aHrEnt		:= {}
Local aUF			:= {}
Local aTamCol 		:= {271,27,76,91,138} //Tamanho das colunas são fixas para os Itens

Local lConverte   := .F.//GetNewPar("MV_CONVERT",.F.)
Local lMv_ItDesc  := .F.//Iif( GetNewPar("MV_ITDESC","N")=="S", .T., .F. )
Local lImpAnfav   := .F.//GetNewPar("MV_IMPANF",.F.)
Local lImpInfAd   := .F.//GetNewPar("MV_IMPADIC",.F.)
Local lMv_Logod   := .F.//If(GetNewPar("MV_LOGOD", "N" ) == "S", .T., .F.   )
Local cChaveCont	:= ""

Private oDPEC     := oNfeDPEC
Private oNF       := oNFe:_NFe
Private oEmitente := oNF:_InfNfe:_Emit
Private oIdent    := oNF:_InfNfe:_IDE
Private oDestino  := oNF:_InfNfe:_Dest
Private oTotal    := oNF:_InfNfe:_Total
Private oDet      := oNF:_InfNfe:_Det


aadd(aSitTrib,"00")
aadd(aSitTrib,"10")
aadd(aSitTrib,"20")
aadd(aSitTrib,"30")
aadd(aSitTrib,"40")
aadd(aSitTrib,"41")
aadd(aSitTrib,"50")
aadd(aSitTrib,"51")
aadd(aSitTrib,"60")
aadd(aSitTrib,"70")
aadd(aSitTrib,"90")

aadd(aSitSN,"101")
aadd(aSitSN,"102")
aadd(aSitSN,"201")
aadd(aSitSN,"202")
aadd(aSitSN,"500")
aadd(aSitSN,"900")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenchimento do Array de UF                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aUF,{"RO","11"})
aadd(aUF,{"AC","12"})
aadd(aUF,{"AM","13"})
aadd(aUF,{"RR","14"})
aadd(aUF,{"PA","15"})
aadd(aUF,{"AP","16"})
aadd(aUF,{"TO","17"})
aadd(aUF,{"MA","21"})
aadd(aUF,{"PI","22"})
aadd(aUF,{"CE","23"})
aadd(aUF,{"RN","24"})
aadd(aUF,{"PB","25"})
aadd(aUF,{"PE","26"})
aadd(aUF,{"AL","27"})
aadd(aUF,{"MG","31"})
aadd(aUF,{"ES","32"})
aadd(aUF,{"RJ","33"})
aadd(aUF,{"SP","35"})
aadd(aUF,{"PR","41"})
aadd(aUF,{"SC","42"})
aadd(aUF,{"RS","43"})
aadd(aUF,{"MS","50"})
aadd(aUF,{"MT","51"})
aadd(aUF,{"GO","52"})
aadd(aUF,{"DF","53"})
aadd(aUF,{"SE","28"})
aadd(aUF,{"BA","29"})
aadd(aUF,{"EX","99"})

cEndDest := NoChar(oDestino:_EnderDest:_Xlgr:Text,lConverte)
If  " SN" $ (UPPER (oDestino:_EnderDest:_Xlgr:Text)) .Or. ",SN" $ (UPPER (oDestino:_EnderDest:_Xlgr:Text)) .Or. ;
    "S/N" $ (UPPER (oDestino:_EnderDest:_Xlgr:Text))

            cEndDest += IIf(Type("oDestino:_EnderDest:_xcpl")=="U","",", " + NoChar(oDestino:_EnderDest:_xcpl:Text,lConverte))
Else
            cEndDest += +","+NoChar(oDestino:_EnderDest:_NRO:Text,lConverte) + IIf(Type("oDestino:_EnderDest:_xcpl")=="U","",", "+ NoChar(oDestino:_EnderDest:_xcpl:Text,lConverte))
Endif

aDest := {cEndDest,;
NoChar(oDestino:_EnderDest:_XBairro:Text,lConverte),;
IIF(Type("oDestino:_EnderDest:_Cep")=="U","",Transform(oDestino:_EnderDest:_Cep:Text,"@r 99999-999")),;
IIF(Type("oIdent:_DSaiEnt")=="U","",oIdent:_DSaiEnt:Text),;//                              oIdent:_DSaiEnt:Text,;
oDestino:_EnderDest:_XMun:Text,;
IIF(Type("oDestino:_EnderDest:_fone")=="U","",oDestino:_EnderDest:_fone:Text),;
oDestino:_EnderDest:_UF:Text,;
IIF(Type("oDestino:_IE:Text")=="U","",oDestino:_IE:Text),;
""}

If Type("oIdent:_DSaiEnt")<>"U" .And. Type("oIdent:_HSaiEnt:Text")<>"U"
	aAdd(aHrEnt,oIdent:_HSaiEnt:Text)
Else
	aAdd(aHrEnt,"")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao da pagina do objeto grafico                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDanfe:StartPage()
nHPage := oDanfe:nHorzRes()
nHPage *= (300/PixelX)
nHPage -= HMARGEM
nVPage := oDanfe:nVertRes()
nVPage *= (300/PixelY)
nVPage -= VBOX


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Box - Recibo de entrega                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDanfe:Box(000,000,010,501)
oDanfe:Say(006, 002, "RECEBEMOS DE "+NoChar(oEmitente:_xNome:Text,lConverte)+" OS PRODUTOS CONSTANTES DA NOTA FISCAL INDICADA AO LADO", oFont07:oFont)
oDanfe:Box(009,000,037,101)
oDanfe:Say(017, 002, "DATA DE RECEBIMENTO", oFont07N:oFont)
oDanfe:Box(009,100,037,500)
oDanfe:Say(017, 102, "IDENTIFICAÇÃO E ASSINATURA DO RECEBEDOR", oFont07N:oFont)
oDanfe:Box(000,500,037,603)
oDanfe:Say(007, 542, "NF-e", oFont08N:oFont)
oDanfe:Say(017, 510, "N. "+StrZero(Val(oIdent:_NNf:Text),9), oFont08:oFont)
oDanfe:Say(027, 510, "SÉRIE "+SubStr(oIdent:_Serie:Text,1,3), oFont08:oFont)
oDanfe:Say(035, 510, "CANHOTO "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2), oFont08:oFont) //TRATAMENTO ESPECIFICO PARA DIWIBOM  2019

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 1 IDENTIFICACAO DO EMITENTE                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDanfe:Box(042,000,147,250)
oDanfe:Say(052,098, "Identificação do emitente",oFont12N:oFont)
nLinCalc	:=	065
cStrAux		:=	AllTrim(NoChar(oEmitente:_xNome:Text,lConverte))
nForTo		:=	Len(cStrAux)/25
nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
For nX := 1 To nForTo
	oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*25)+1),25), oFont12N:oFont )
	nLinCalc+=10
Next nX

cStrAux		:=	AllTrim(NoChar(oEmitente:_EnderEmit:_xLgr:Text,lConverte))+", "+AllTrim(oEmitente:_EnderEmit:_Nro:Text)
nForTo		:=	Len(cStrAux)/40
nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
For nX := 1 To nForTo
	oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont)
	nLinCalc+=10
Next nX

If Type("oEmitente:_EnderEmit:_xCpl") <> "U"
	cStrAux		:=	"Complemento: "+AllTrim(NoChar(oEmitente:_EnderEmit:_xCpl:TEXT,lConverte))
	nForTo		:=	Len(cStrAux)/40
	nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
	For nX := 1 To nForTo
		oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont)
		nLinCalc+=10
	Next nX

	cStrAux		:=	AllTrim(oEmitente:_EnderEmit:_xBairro:Text)
	If Type("oEmitente:_EnderEmit:_Cep")<>"U"
		cStrAux		+=	" Cep:"+TransForm(oEmitente:_EnderEmit:_Cep:Text,"@r 99999-999")
	EndIf
	nForTo		:=	Len(cStrAux)/40
	nForTo		+=	Iif(nForTo>Round(nForTo,0),Round(nForTo,0)+1-nForTo,nForTo)
	For nX := 1 To nForTo
		oDanfe:Say(nLinCalc,098,SubStr(cStrAux,Iif(nX==1,1,((nX-1)*40)+1),40),oFont08N:oFont)
		nLinCalc+=10
	Next nX
	oDanfe:Say(nLinCalc,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont)
	nLinCalc+=10
	oDanfe:Say(nLinCalc,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont)
Else
	oDanfe:Say(nLinCalc,098, NoChar(oEmitente:_EnderEmit:_xBairro:Text,lConverte)+" Cep:"+TransForm(IIF(Type("oEmitente:_EnderEmit:_Cep")=="U","",oEmitente:_EnderEmit:_Cep:Text),"@r 99999-999"),oFont08N:oFont)
	nLinCalc+=10
	oDanfe:Say(nLinCalc,098, oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont08N:oFont)
	nLinCalc+=10
	oDanfe:Say(nLinCalc,098, "Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",oEmitente:_EnderEmit:_Fone:Text),oFont08N:oFont)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Logotipo                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMv_Logod
	cLogoD := GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + cFilAnt + ".BMP"
	If !File(cLogoD)
		cLogoD	:= GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + ".BMP"
		If !File(cLogoD)
			lMv_Logod := .F.
		EndIf
	EndIf
EndIf

If nfolha==1
	If lMv_Logod
		//20220301  oDanfe:SayBitmap(043,001,cLogoD,095,096)
	Else
		//20220301  oDanfe:SayBitmap(043,001,cLogo,095,096)
	EndIF
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Codigo de barra                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oDanfe:Box(042,350,093,603)
oDanfe:Box(085,350,115,603)
oDanfe:Say(107,355,TransForm(SubStr(oNF:_InfNfe:_ID:Text,4),"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999 9999"),oFont12N:oFont)
oDanfe:Box(115,350,147,603)



If !Empty(cCodAutDPEC) .And. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"4"
	cDataEmi := Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",Substr(oNFe:_NFE:_INFNFE:_IDE:_DHEMI:Text,9,2),Substr(oNFe:_NFE:_INFNFE:_IDE:_DEMI:Text,9,2))
	cTPEmis  := "4"

	If Type("oDPEC:_ENVDPEC:_INFDPEC:_RESNFE") <> "U"
		cUF      := aUF[aScan(aUF,{|x| x[1] == oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_UF:Text})][02]
		cValIcm := StrZero(Val(StrTran(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VNF:TEXT,".","")),14)
		cICMSp := iif(Val(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VICMS:TEXT)>0,"1","2")
		cICMSs := iif(Val(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VST:TEXT)>0,"1","2")
	ElseIf type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST") <> "U" //EPEC NFE
		If Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_UF:TEXT") <> "U"
			cUF := aUF[aScan(aUF,{|x| x[1] == oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_UF:TEXT})][02]
		EndIf
		If Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VNF:TEXT") <> "U"
			cValIcm := StrZero(Val(StrTran(oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VNF:TEXT,".","")),14)
		EndIf
		If 	Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VICMS:TEXT") <> "U"
			cICMSp:= IIf(Val(oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VICMS:TEXT) > 0,"1","2")
		EndIf
		If 	Type ("oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VST:TEXT") <> "U"
			cICMSs := IIf(Val(oDPEC:_EVENTO:_INFEVENTO:_DETEVENTO:_DEST:_VST:TEXT )> 0,"1","2")
		EndIf
	EndIf

ElseIF (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25"
	cUF      := aUF[aScan(aUF,{|x| x[1] == oNFe:_NFE:_INFNFE:_DEST:_ENDERDEST:_UF:Text})][02]
	cDataEmi := Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",Substr(oNFe:_NFE:_INFNFE:_IDE:_DHEMI:Text,9,2),Substr(oNFe:_NFE:_INFNFE:_IDE:_DEMI:Text,9,2))
	cTPEmis  := oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT
	cValIcm  := StrZero(Val(StrTran(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VNF:TEXT,".","")),14)
	cICMSp   := iif(Val(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VICMS:TEXT)>0,"1","2")
	cICMSs   :=iif(Val(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VST:TEXT)>0,"1","2")
EndIf
If !Empty(cUF) .And. !Empty(cDataEmi) .And. !Empty(cTPEmis) .And. !Empty(cValIcm) .And. !Empty(cICMSp) .And. !Empty(cICMSs)
	If Type("oNF:_InfNfe:_DEST:_CNPJ:Text")<>"U"
		cCNPJCPF := oNF:_InfNfe:_DEST:_CNPJ:Text
		If cUf == "99"
			cCNPJCPF := STRZERO(val(cCNPJCPF),14)
		EndIf
	ElseIf Type("oNF:_INFNFE:_DEST:_CPF:Text")<>"U"
		cCNPJCPF := oNF:_INFNFE:_DEST:_CPF:Text
		cCNPJCPF := STRZERO(val(cCNPJCPF),14)
	Else
		cCNPJCPF := ""
	EndIf
	cChaveCont += cUF+cTPEmis+cCNPJCPF+cValIcm+cICMSp+cICMSs+cDataEmi
	cChaveCont := cChaveCont+Modulo11(cChaveCont)
EndIf

oDanfe:Say(127,355,"Consulta de autenticidade no portal nacional da NF-e",oFont12:oFont)
oDanfe:Say(137,355,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont12:oFont)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 2                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oDanfe:Box(042,248,147,351)
oDanfe:Say(055,275, "DANFE",OFONT12N:oFont)
oDanfe:Say(065,258, "SIMPLIFICADO",OFONT12N:oFont)
oDanfe:Say(075,258, "DOCUMENTO AUXILIAR DA",oFont07:oFont)
oDanfe:Say(085,258, "NOTA FISCAL ELETRÔNICA",oFont07:oFont)
oDanfe:Say(095,266, "0-ENTRADA",oFont08:oFont)
oDanfe:Say(105,266, "1-SAÍDA"  ,oFont08:oFont)
oDanfe:Box(088,315,105,325)
oDanfe:Say(099,318, oIdent:_TpNf:Text,oFont08N:oFont)
oDanfe:Say(120,258,"N. "+StrZero(Val(oIdent:_NNf:Text),9),oFont10N:oFont)
oDanfe:Say(130,258,"SÉRIE "+SubStr(oIdent:_Serie:Text,1,3),oFont10N:oFont)
oDanfe:Say(140,258,"FOLHA "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2),oFont10N:oFont)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 4                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDanfe:Box(149,000,172,603)
oDanfe:Box(149,351,172,603)
oDanfe:Say(158,002,"NATUREZA DA OPERAÇÃO",oFont08N:oFont)
oDanfe:Say(168,002,oIdent:_NATOP:TEXT,oFont08:oFont)

oDanfe:Say(158,353,"PROTOCOLO DE AUTORIZAÇÃO DE USO",oFont08N:oFont)


If nFolha == 1
	If ((oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25")
		oDanfe:Say(097,355,"DADOS DA NF-E",oFont12N:oFont)
	Else
		oDanfe:Say(097,355,"CHAVE DE ACESSO DA NF-E",oFont12N:oFont)
	EndIf
	nFontSize := 28
	oDanfe:Code128C(077,370,SubStr(oNF:_InfNfe:_ID:Text,4), nFontSize )
EndIf
oDanfe:Say(168,354,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(SubStr(oNF:_INFNFE:_IDE:_SERIE:TEXT,1,3)) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+AllTrim(IIF(!Empty(dDtReceb),ConvDate(DTOS(dDtReceb)),Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oNF:_InfNfe:_IDE:_DHEMI:Text),ConvDate(oNF:_InfNfe:_IDE:_DEMI:Text))))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08:oFont)
nFolha++


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 5                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDanfe:Box(174,000,197,603)
oDanfe:Box(174,000,197,200)
oDanfe:Box(174,200,197,400)
oDanfe:Box(174,400,197,603)
oDanfe:Say(182,002,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
oDanfe:Say(190,002,IIf(Type("oEmitente:_IE:TEXT")<>"U",oEmitente:_IE:TEXT,""),oFont08:oFont)
oDanfe:Say(182,205,"INSC.ESTADUAL DO SUBST.TRIB.",oFont08N:oFont)
oDanfe:Say(190,205,IIf(Type("oEmitente:_IEST:TEXT")<>"U",oEmitente:_IEST:TEXT,""),oFont08:oFont)
oDanfe:Say(182,405,"CNPJ",oFont08N:oFont)
oDanfe:Say(190,405,TransForm(oEmitente:_CNPJ:TEXT,IIf(Len(oEmitente:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99")),oFont08:oFont)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro destinatário/remetente                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case Type("oDestino:_CNPJ")=="O"
		cAux := TransForm(oDestino:_CNPJ:TEXT,"@r 99.999.999/9999-99")
	Case Type("oDestino:_CPF")=="O"
		cAux := TransForm(oDestino:_CPF:TEXT,"@r 999.999.999-99")
	OtherWise
		cAux := Space(14)
EndCase


oDanfe:Say(205,002,"DESTINATARIO/REMETENTE",oFont08N:oFont)
oDanfe:Box(207,000,227,450)
oDanfe:Say(215,002, "NOME/RAZÃO SOCIAL",oFont08N:oFont)
oDanfe:Say(225,002,NoChar(oDestino:_XNome:TEXT,lConverte),oFont08:oFont) //20200319 - Alterado cfe Diogo (ver com tiago)
//oDanfe:Say(225,002,NoChar(ALLTRIM(oDestino:_XNome:TEXT)+SPACE(3)+" / "+ALLTRIM(_cNfan)+SPACE(3)+" / "+ALLTRIM(_cCod),lConverte),oFont08:oFont) /*AJUSTE ESPECIFICO DIWIBOM*/
oDanfe:Box(207,280,227,500)
oDanfe:Say(215,283,"CNPJ/CPF",oFont08N:oFont)
oDanfe:Say(225,283,cAux,oFont08:oFont)

oDanfe:Box(227,000,247,500)
oDanfe:Box(227,000,247,260)
oDanfe:Say(234,002,"ENDEREÇO",oFont08N:oFont)
oDanfe:Say(244,002,aDest[01],oFont08:oFont)
oDanfe:Box(227,230,247,380)
oDanfe:Say(234,232,"BAIRRO/DISTRITO",oFont08N:oFont)
oDanfe:Say(254,232,aDest[02],oFont08:oFont)
oDanfe:Box(227,380,247,500)
oDanfe:Say(234,382,"CEP",oFont08N:oFont)
oDanfe:Say(244,382,aDest[03],oFont08:oFont)

oDanfe:Box(246,000,267,500)
oDanfe:Box(246,000,267,180)
oDanfe:Say(255,002,"MUNICIPIO",oFont08N:oFont)
oDanfe:Say(265,002,aDest[05],oFont08:oFont)
oDanfe:Box(246,150,267,256)
oDanfe:Say(255,152,"FONE/FAX",oFont08N:oFont)
oDanfe:Say(265,152,aDest[06],oFont08:oFont)
oDanfe:Box(246,255,267,341)
oDanfe:Say(255,257,"UF",oFont08N:oFont)
oDanfe:Say(265,257,aDest[07],oFont08:oFont)
oDanfe:Box(246,340,267,500)
oDanfe:Say(255,342,"INSCRIÇÃO ESTADUAL",oFont08N:oFont)
oDanfe:Say(265,342,aDest[08],oFont08:oFont)


oDanfe:Box(207,502,227,603)
oDanfe:Say(215,504,"DATA DE EMISSÃO",oFont08N:oFont)
oDanfe:Say(225,504,Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",ConvDate(oIdent:_DHEmi:TEXT),ConvDate(oIdent:_DEmi:TEXT)),oFont08:oFont)
oDanfe:Box(227,502,247,603)
oDanfe:Say(234,504,"DATA ENTRADA/SAÍDA",oFont08N:oFont)
oDanfe:Say(243,504,Iif( Empty(aDest[4]),"",ConvDate(aDest[4]) ),oFont08:oFont)
oDanfe:Box(246,502,267,603)
oDanfe:Say(255,503,"HORA ENTRADA/SAÍDA",oFont08N:oFont)
oDanfe:Say(262,503,aHrEnt[01],oFont08:oFont)

oDet := IIf(ValType(oDet)=="O",{oDet},oDet)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro Dados do Produto / Serviço                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLenDet := Len(oDet)
If lMv_ItDesc
	For nX := 1 To nLenDet
		Aadd(aIndAux, {nX, SubStr(NoChar(oDet[nX]:_Prod:_xProd:TEXT,lConverte),1,MAXITEMC)})
	Next

	aIndAux := aSort(aIndAux,,, { |x, y| x[2] < y[2] })

	For nX := 1 To nLenDet
		Aadd(aIndImp, aIndAux[nX][1] )
	Next
EndIf

For nZ := 1 To nLenDet
	If lMv_ItDesc
		nX := aIndImp[nZ]
	Else
		nX := nZ
	EndIf
	nPrivate := nX
    nVTotal  := Val(oDet[nX]:_Prod:_vProd:TEXT)//-Val(IIF(Type("oDet[nPrivate]:_Prod:_vDesc")=="U","",oDet[nX]:_Prod:_vDesc:TEXT))
    nVUnit   := Val(oDet[nX]:_Prod:_vUnCom:TEXT)
	nQtd     := Val(oDet[nX]:_Prod:_qTrib:TEXT)

	// Diogo pediu para mudar unidade da nota.
	cUn		 := oDet[nX]:_Prod:_uCom:TEXT
	nQtd	 := Val(oDet[nX]:_Prod:_qCom:TEXT)


	// Tratamento para quebrar os digitos dos valores
	aAux := {}
	AADD(aAux, AllTrim(TransForm(nQtd,TM(nQtd,TamSX3("D2_QUANT")[1],TamSX3("D2_QUANT")[2]))))
	AADD(aAux, AllTrim(TransForm(nVUnit,TM(nVUnit,TamSX3("D2_PRCVEN")[1],TamSX3("D2_PRCVEN")[2]))))
	AADD(aAux, AllTrim(TransForm(nVTotal,TM(nVTotal,TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2]))))


	aadd(aItens,{;
		SubStr(NoChar(oDet[nX]:_Prod:_xProd:TEXT,lConverte),1,nMaxDes),;
		oDet[nX]:_Prod:_utrib:TEXT,;
		SubStr(aAux[1], 1, Len(aAux[1])),;
		SubStr(aAux[2], 1, Len(aAux[2])),;
		SubStr(aAux[3], 1, Len(aAux[3])),;
	})

	cAux     := AllTrim(SubStr(NoChar(oDet[nX]:_Prod:_xProd:TEXT,lConverte),(nMaxDes+1)))
	aAux[1]  := SubStr(aAux[1], Len(aAux[1]) + 1)
	aAux[2]  := SubStr(aAux[2], Len(aAux[2]) + 1)
	aAux[3]  := SubStr(aAux[3], Len(aAux[3]) + 1)

    lPontilhado := .F.
	While !Empty(cAux) .Or. !Empty(aAux[1]) .Or. !Empty(aAux[2]) .Or. !Empty(aAux[3])

		aadd(aItens,{;
			SubStr(cAux,1,nMaxDes),;
			"",;
			SubStr(aAux[1], 1, Len(aAux[1])),;
			SubStr(aAux[2], 1, Len(aAux[2])),;
			SubStr(aAux[3], 1, Len(aAux[3])),;
		})

		// Popula as informações para as próximas linhas adicionais
		cAux        := SubStr(cAux,(nMaxDes+1))
		aAux[1]     := SubStr(aAux[1], Len(aAux[1]) + 1)
		aAux[2]     := SubStr(aAux[2], Len(aAux[2]) + 1)
		aAux[3]     := SubStr(aAux[3], Len(aAux[3]) + 1)
		lPontilhado := .T.
	EndDo

	If .F. // lPontilhado Marcelo erro
		aadd(aItens,{;
			"-",;
			"-",;
			"-",;
			"-",;
			"-",;
			"-",;
			"-",;
			"-",;
			"-",;
			"-",;
			"-",;
			"-",;
			"-",;
			"-",; //Marcelo - Erro
			"-",; //Marcelo - Erro
			"-";
		})
	EndIf

Next nZ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo do numero de folhas                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nFolhas	  := 1
nLenItens := Len(aItens) - nMaxI // Todos os produtos/serviços excluindo a primeira página
lFlag     := .T.
While lFlag
	If nLenItens > 0
		nFolhas++
		// Se estiver habilitado frente e verso e for a segunda folha
		If MV_PAR05 == 1 .And. nFolhas == 2
			nLenItens -= nMaxI2
		Else
			nLenItens -= nMaxIAll
		EndIf
		if ( nLenItens > -10 .And. nLenItens < 0 ) .And. nFolhas > 1//Coloca mais uma folha para impressao do rodape
			nFolhas++
		endif
	Else
		if ( nLenItens > -10 .And. nLenItens < 0 ) .And. nFolhas == 1//Coloca mais uma folha para impressao do rodape
			nFolhas++
		endif
		lFlag := .F.
	EndIf
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do produto ou servico                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAux := {{{},{},{},{},{},{},{},{},{},{},{},{},{},{},{},{}}}
nY := 0
nLenItens := Len(aItens)

For nX :=1 To nLenItens
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][01])
	nY++
	aadd(Atail(aAux)[nY],NoChar(aItens[nX][02],lConverte))
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][03])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][04])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][05])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][06])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][07])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][08])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][09])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][10])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][11])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][12])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][13])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][14])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][15])
	nY++
	aadd(Atail(aAux)[nY],aItens[nX][16])
	If nY >= 16
		nY := 0
	EndIf
Next nX
For nX := 1 To nLenItens
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	nY++
	aadd(Atail(aAux)[nY],"")
	If nY >= 16
		nY := 0
	EndIf
	
Next nX

nFolha := 1
nLinha := 294 //Linha inicial da primeira pagina
RiscaItem( @oDanfe, nFolha, nFolhas, aTamCol )

For nX := 1 to Len(aAux)

	For nZ := 1 to Len(aAux[nX][1])

		ImpItem( @oDanfe, aAux[nX], nFolha, nFolhas, nZ, nLinha, aTamCol )

		nLinha := nLinha + 10

		if ( nFolha < nFolhas .And. nLinha >= nFimL )
			nFolha++
			oDanfe:EndPage()
			oDanfe:StartPage()
			nHPage := oDanfe:nHorzRes()
			nHPage *= (300/PixelX)
			nHPage -= HMARGEM
			nVPage := oDanfe:nVertRes()
			nVPage *= (300/PixelY)
			nVPage -= VBOX
			RiscaItem( @oDanfe, nFolha, nFolhas, aTamCol )
			if MV_PAR05 == 1 .And. nFolha == 2
				nLinha := 052
			else
				nLinha := 006
			endif
		endif

	Next Nz
Next nX

//Monta quadro dos Totais
oDanfe:Box(845, 000, 865, 374)
oDanfe:Say(859,002 , "VALOR TOTAL DA NOTA", oFont18N:oFont)
oDanfe:Box( 845, 374, 865, 603 )
oDanfe:Say(859, 376, Alltrim(Transform(Val(oTotal:_ICMSTOT:_vNF:TEXT),"@e 9,999,999,999,999.99")) ,oFont18N:oFont)

oDanfe:EndPage()

return(.T.)


static Function ImpItem(oDanfe, aItens, nFolha, nFolhas ,nItem ,nLinha, aTamCol)

local nAuxH 		:= 0


if aAux[1][1][nItem] == "-"
	oDanfe:Say(nLinha, nAuxH, Replicate("- ", 150), oFont08:oFont)
else
	oDanfe:Say(nLinha, nAuxH + 2, aAux[1][1][nItem], oFont08:oFont) // DESCRICAO DO PRODUTO
	nAuxH += aTamCol[1]

	oDanfe:Say(nLinha, nAuxH + 2, aAux[1][2][nItem], oFont08:oFont) // UN
	nAuxH += aTamCol[2]

	oDanfe:Say(nLinha, nAuxH + 2, aAux[1][3][nItem], oFont08:oFont) // QUANT
	nAuxH += aTamCol[3]

	oDanfe:Say(nLinha, nAuxH + 2, aAux[1][4][nItem], oFont08:oFont) // V UNITARIO
	nAuxH += aTamCol[4]

	oDanfe:Say(nLinha, nAuxH + 2, aAux[1][5][nItem], oFont08:oFont) // V. TOTAL
endif


return(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finalizacao da pagina do objeto grafico                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

static Function RiscaItem( oDanfe, nFolha, nFolhas, aTamCol )

local lUltFolha		:= .F.
local lFrentVers	:= .F.
local lFirsFolha	:= nFolha == 1
local nAuxH			:= 0

//Declara onde inicia as linhas dos quadros dos itens e dos Says de cada quadro,
//os valores padrões são para a primeira pagina com Danfe de apenas 1 pagina.
local nRow1			:= 277 //Linha dos Box's
local nRow2			:= 284 //Linha dos Say's

//Declara a altura dos quadros dos itens, o valor padrão é para a primeira
//página com DANFE de apenas 1 pagina
local nAlt1			:= 843


if MV_PAR05 == 1
	lFrentVers := .T.
endif
if nFolhas == nFolha
	lUltFolha	:= .T.
endif

if nFolha ==1
	oDanfe:Say(275,002,"DADOS DO PRODUTO / SERVIÇO",oFont08N:oFont)
	oDanfe:Box(277,000,678,603)
	if !lUltFolha
		nAlt1 := 865 
	endif
elseif nFolhas > 1  .And. nFolha <> 1
	if lFrentVers .And. nFolha == 2
		nRow1	:= 042
		nRow2	:= 052
		if !lUltFolha
			nAlt1	:= 865 
		endif
		//oDanfe:Box(042,000,147,250)
	else
		nRow1	:= 000
		nRow2	:= 010
		if !lUltFolha
			nAlt1	:= 865
		endif
		//oDanfe:Box(042,000,147,250)
	endif
else

endif
nAuxH := 0
oDanfe:Box(nRow1, nAuxH, nAlt1, nAuxH + aTamCol[1])
if lFirsFolha
	oDanfe:Say(nRow2, nAuxH + 2, "DESCRIÇÃO DO PROD./SERV.", oFont08N:oFont)
endif
nAuxH += aTamCol[1]
oDanfe:Box(nRow1, nAuxH, nAlt1, nAuxH + aTamCol[2])
if lFirsFolha
	oDanfe:Say(nRow2, nAuxH + 2, "UN", oFont08N:oFont)
endif
nAuxH += aTamCol[2]
oDanfe:Box(nRow1, nAuxH, nAlt1, nAuxH + aTamCol[3])
if lFirsFolha
	oDanfe:Say(nRow2, nAuxH + 2, "QUANT.", oFont08N:oFont)
endif
nAuxH += aTamCol[3]
oDanfe:Box(nRow1, nAuxH, nAlt1, nAuxH + aTamCol[4])
if lFirsFolha
	oDanfe:Say(nRow2, nAuxH + 2, "V.UNITARIO", oFont08N:oFont)
endif
nAuxH += aTamCol[4]
oDanfe:Box(nRow1, nAuxH, nAlt1, nAuxH + aTamCol[5])
if lFirsFolha
	oDanfe:Say(nRow2, nAuxH + 2, "V.TOTAL", oFont08N:oFont)
endif

return(.T.)


static function getXMLColab(aIdNFe,cModalidade,lUsaColab)

local nZ			:= 0
local nCount		:= 0

local cIdEnt 		:= "000000"

local aDados		:= {}
local aRetorno	:= {}



If Empty(cModalidade)
	cModalidade := ColGetPar( "MV_MODALID", "1" )
EndIf


For nZ := 1 To len(aIdNfe)

	nCount++

	aDados := executeRetorna( aIdNfe[nZ], cIdEnt, lUsaColab )

	if ( nCount == 10 )
		delClassIntF()
		nCount := 0
	endif

	aAdd(aRetorno,aDados)

Next nZ

Return(aRetorno)

static function atuSf2Hora( cDtHrRec,cSeek )

local aArea := GetArea()

dbSelectArea("SF2")
dbSetOrder(1)
If MsSeek(xFilial("SF2")+cSeek)
	If SF2->(FieldPos("F2_HORA"))<>0 .And. Empty(SF2->F2_HORA)
		RecLock("SF2")
		SF2->F2_HORA := cDtHrRec
		MsUnlock()
	EndIf
EndIf
dbSelectArea("SF1")
dbSetOrder(1)
If MsSeek(xFilial("SF1")+cSeek)
	If SF1->(FieldPos("F1_HORA"))<>0 .And. Empty(SF1->F1_HORA)
		RecLock("SF1")
		SF1->F1_HORA := cDtHrRec
		MsUnlock()
	EndIf
EndIf

RestArea(aArea)

return nil

//-----------------------------------------------------------------------
/*/{Protheus.doc} ColDadosNf
Devolve os dados com a informação desejada conforme parâmetro nInf.

@author 	Rafel Iaquinto
@since 		30/07/2014
@version 	11.9

@param	nInf, inteiro, Codigo da informação desejada:<br>1 - Normal<br>2 - Cancelametno<br>3 - Inutilização

@return aRetorno Array com as posições do XML desejado, sempre deve retornar a mesma quantidade de posições.
/*/
//-----------------------------------------------------------------------
static function ColDadosNf(nInf)

local aDados	:= {}

	do case
		case nInf == 1
			//Informaçoes da NF-e
			aadd(aDados,"NFEPROC|PROTNFE|INFPROT|CSTAT") //1 - Codigo Status documento
			aadd(aDados,"NFEPROC|PROTNFE|INFPROT|XMOTIVO") //2 - Motivo do status
			aadd(aDados,"NFEPROC|PROTNFE|INFPROT|NPROT")	//3 - Protocolo Autporizacao
			aadd(aDados,"NFEPROC|PROTNFE|INFPROT|DHRECBTO")	//4 - Data e hora de recebimento
			aadd(aDados,"NFEPROC|NFE|INFNFE|IDE|TPEMIS") //5 - Tipo de Emissao
			aadd(aDados,"NFEPROC|NFE|INFNFE|IDE|TPAMB") //6 - Ambiente de transmissão
			aadd(aDados,"NFE|INFNFE|IDE|TPEMIS") //7 - Tipo de Emissao - Caso nao tenha retorno
			aadd(aDados,"NFE|INFNFE|IDE|TPAMB") //8 - Ambiente de transmissão -  Caso nao tenha retorno
			aadd(aDados,"NFEPROC|RETDEPEC|INFDPECREG|NREGDPEC") //9 - Numero de autorização DPEC
			aadd(aDados,"NFEPROC|PROTNFE|INFPROT|CHNFE") //10 - Chave da autorizacao

		case nInf == 2
			//Informacoes do cancelamento - evento
			aadd(aDados,"PROCEVENTONFE|RETEVENTO|INFEVENTO|CSTAT") //1 - Codigo Status documento
			aadd(aDados,"PROCEVENTONFE|RETEVENTO|INFEVENTO|XMOTIVO") //2 - Motivo do status
			aadd(aDados,"PROCEVENTONFE|RETEVENTO|INFEVENTO|NPROT")	//3 - Protocolo Autporizacao
			aadd(aDados,"PROCEVENTONFE|RETEVENTO|INFEVENTO|DHREGEVENTO")	//4 - Data e hora de recebimento
			aadd(aDados,"") //5 - Tipo de Emissao
			aadd(aDados,"PROCEVENTONFE|RETEVENTO|INFEVENTO|TPAMB") //6 - Ambiente de transmissão
			aadd(aDados,"") //7 - Tipo de Emissao - Caso nao tenha retorno
			aadd(aDados,"ENVEVENTO|EVENTO|INFEVENTO|TPAMB") //8 - Ambiente de transmissão -  Caso nao tenha retorno
			aadd(aDados,"") //9 - Numero de autorização DPEC
			aadd(aDados,"") //10 - Chave da autorizacao

		case nInf == 3
			//Informações da Inutilização
			aadd(aDados,"PROCINUTNFE|RETINUTNFE|INFINUT|CSTAT") //1 - Codigo Status documento
			aadd(aDados,"PROCINUTNFE|RETINUTNFE|INFINUT|XMOTIVO") //2 - Motivo do status
			aadd(aDados,"PROCINUTNFE|RETINUTNFE|INFINUT|NPROT")	//3 - Protocolo Autporizacao
			aadd(aDados,"PROCINUTNFE|RETINUTNFE|INFINUT|DHRECBTO")	//4 - Data e hora de recebimento
			aadd(aDados,"") //5 - Tipo de Emissao
			aadd(aDados,"PROCINUTNFE|RETINUTNFE|INFINUT|TPAMB") //6 - Ambiente de transmissão
			aadd(aDados,"") //7 - Tipo de Emissao - Caso nao tenha retorno
			aadd(aDados,"INUTNFE|INFINUT|TPAMB	") //8 - Ambiente de transmissão -  Caso nao tenha retorno
			aadd(aDados,"") //9 - Numero de autorização DPEC
			aadd(aDados,"") //10 - Chave da autorizacao
	end

return(aDados)
static function UsaColaboracao(cModelo)
Local lUsa := .F.

If FindFunction("ColUsaColab")
	lUsa := ColUsaColab(cModelo)
endif
return (lUsa)

//-----------------------------------------------------------------------
/*/{Protheus.doc} IMPDNFLJ
Chama a função do Loja para impressão da Danfe Simplificado na Impressora Não-Fiscal

@author 	eduardo.sales
@since 		09/01/2018
@version 	12
@return 	Nil

/*/
//-----------------------------------------------------------------------
User Function IMPDNFLJ(oNFE, cCodAutSef, dDtReceb, cDtHrRecCab)

U_LJDNFNFE(oNFE, cCodAutSef, dDtReceb, cDtHrRecCab)

Return Nil

// - DWT Luciano 20221014 - TEMPORARIO
Static Function EnviaBoletoEmail( cArqPDF ) AS BOOLEAN
Local lRetorno  AS BOOLEAN 
Local oProcess  AS BOOLEAN
Local cMensagem AS CHAR
Local cComCopia AS CHAR 
Local cSubject  AS CHAR
Local cToEmail  AS CHAR
Local cDetalhes AS CHAR
Local lBaseTST  AS BOOLEAN

DEFAULT cArqPDF := ""

	lRetorno  := .T.
	lBaseTST  := Upper(Alltrim(FWGetTopInfo()[5]))  == "DBP12_TST"	
	cComCopia := SuperGetMV( "DW_BOLPDFCC", .F., "financeiro01@diwibom.com.br;ti@diwibom.com.br;janete@diwibom.com.br;luciano.souza@dwtti.com.br" )
	cSubject  := SuperGetMV( "DW_BOLSUBJE", .F., "[DIWIBOM] - Envio de Boleto" )
	cToEmail  := SA1->A1_EMAIL

	cMensagem := GeraBodyHTML( SA1->A1_COD, SA1->A1_NOME, SF2->F2_SERIE, SF2->F2_DOC )

	// -- Para testes quando do uso do ambiente DESENV
	If AllTrim( GetEnvServer() ) == "DESENV" .or.  lBaseTST  

		cToEmail := "luciano.souza@dwtti.com.br"
		cSubject := cSubject + " - Email enviado como  TESTE - Desconsiderar"
	EndIf

	// TSendMail(_cDest, _cCC, _cAssunto,_cMens,_nPorta, _cAnexo) 
	lRetorno := U_TSendMail( cToEmail, ;
	                         cComCopia, ;
							 cSubject,  ;
	                         cMensagem, ;
							 NIL,       ;
							 cArqPDF )

	cDetalhes := "TO: " + cToEmail + " Com Copia: " + cComCopia + " Assunto: " + cSubject + ;
	             " Cliente: " + SA1->A1_COD + " - " + SA1->A1_NOME + " Titulo: " + SF2->F2_SERIE + " - " + SF2->F2_DOC + " Nome arquivo PDF enviado: " + cArqPDF
	ProcLogAtu( "MENSAGEM", "Dados de envio de e-mail", cDetalhes,, .T. )							 

	/*
		oProcess            := TWFProcess():New("BOLPDFEMAIL", "Envio de Boleto por Email")

		oProcess:cSubject   := "[DIWIBOM] - TESTE - Envio de E-mail"
		//oProcess:cFromName  := "Luciano Souza"
		//oProcess:cFromAddr  := "luciano.souza@dwtti.com.br"
		oProcess:cTo        := "luciano.souza@dwtti.com.br"
		//oProcess:cCC        := "tiago@dwtti.com.br;fiscal@diwibom.com.br;ti@diwibom.com.br"
		oProcess:cBCC       := "luciano.de.souza@gmail.com"
		oProcess:cBody      := "Enviando o boleto"

		
		oProcess:NewTask("BOLPDFEMAIL", "\workflow\fontes\BoletoPDFEMail.html") 
		oProcess:oHTML:ValByName( "p.codcli" , "XXX" )


		oProcess:AttachFile("\temp\cfatura.pdf")


		oProcess:Start()
		//oProcess:Free()
		oProcess:Finish()
	*/

Return lRetorno

/*/{Protheus.doc} GeraBodyHTML
description
@type function
@version  
@author LSSOUZA
@since 27/10/2022
@return variant, return_description
/*/
Static Function GeraBodyHTML( cCodigoCliente, cNomeCliente, cSerieNF, cNumeroNF ) AS CHARACTER
Local lReturn        AS BOOLEAN
Local cBodyHTML      AS CHARACTER
Local cCodigoCliente AS CHARACTER 
Local cNomeCliente   AS CHARACTER 
Local cSerieNF       AS CHARACTER 
Local cNumeroNF      AS CHARACTER 

DEFAULT cCodigoCliente := ""
DEFAULT cNomeCliente   := ""
DEFAULT cSerieNF       := ""
DEFAULT cNumeroNF      := ""

	lReturn := .T.
	cBodyHTML := ""
	

	cBodyHTML := '<html xmlns:v="urn:schemas-microsoft-com:vml" xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:w="urn:schemas-microsoft-com:office:word" xmlns:m="http://schemas.microsoft.com/office/2004/12/omml" xmlns="http://www.w3.org/TR/REC-html40"><head>'
	cBodyHTML += '<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">'
	cBodyHTML += '<meta name="Generator" content="Microsoft Word 15 (filtered medium)">'
	cBodyHTML += '<!--[if !mso]><style>v\:* {behavior:url(#default#VML);}'
	cBodyHTML += 'o\:* {behavior:url(#default#VML);}'
	cBodyHTML += 'w\:* {behavior:url(#default#VML);}'
	cBodyHTML += '.shape {behavior:url(#default#VML);}'
	cBodyHTML += '</style><![endif]--><style><!--'
	cBodyHTML += '/* Font Definitions */'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:Wingdings;'
	cBodyHTML += '	panose-1:5 0 0 0 0 0 0 0 0 0;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:"Cambria Math";'
	cBodyHTML += '	panose-1:2 4 5 3 5 4 6 3 2 4;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:Calibri;'
	cBodyHTML += '	panose-1:2 15 5 2 2 2 4 3 2 4;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:Verdana;'
	cBodyHTML += '	panose-1:2 11 6 4 3 5 4 4 2 4;}'
	cBodyHTML += '@font-face'
	cBodyHTML += '	{font-family:inherit;}'
	cBodyHTML += '/* Style Definitions */'
	cBodyHTML += 'p.MsoNormal, li.MsoNormal, div.MsoNormal'
	cBodyHTML += '	{margin:0cm;'
	cBodyHTML += '	font-size:11.0pt;'
	cBodyHTML += '	font-family:"Calibri",sans-serif;}'
	cBodyHTML += 'a:link, span.MsoHyperlink'
	cBodyHTML += '	{mso-style-priority:99;'
	cBodyHTML += '	color:#0563C1;'
	cBodyHTML += '	text-decoration:underline;}'
	cBodyHTML += 'span.EstiloDeEmail22'
	cBodyHTML += '	{mso-style-type:personal-reply;'
	cBodyHTML += '	font-family:"Calibri",sans-serif;'
	cBodyHTML += '	color:windowtext;}'
	cBodyHTML += '.MsoChpDefault'
	cBodyHTML += '	{mso-style-type:export-only;'
	cBodyHTML += '	font-size:10.0pt;}'
	cBodyHTML += '@page WordSection1'
	cBodyHTML += '	{size:612.0pt 792.0pt;'
	cBodyHTML += '	margin:70.85pt 3.0cm 70.85pt 3.0cm;}'
	cBodyHTML += 'div.WordSection1'
	cBodyHTML += '	{page:WordSection1;}'
	cBodyHTML += '--></style><!--[if gte mso 9]><xml>'
	cBodyHTML += '<o:shapedefaults v:ext="edit" spidmax="1026" />'
	cBodyHTML += '</xml><![endif]--><!--[if gte mso 9]><xml>'
	cBodyHTML += '<o:shapelayout v:ext="edit">'
	cBodyHTML += '<o:idmap v:ext="edit" data="1" />'
	cBodyHTML += '</o:shapelayout></xml><![endif]-->'
	cBodyHTML += '</head>'

	cBodyHTML += '<body lang="PT-BR" link="#0563C1" vlink="#954F72" style="word-wrap:break-word">'
	cBodyHTML += '<div class="WordSection1">'
	cBodyHTML += '<p class="MsoNormal"><o:p>&nbsp;</o:p></p>'
	cBodyHTML += '<p>Prezado cliente <strong><span style="font-family:&quot;Calibri&quot;,sans-serif">' + cCodigoCliente + " - " + cNomeCliente
	cBodyHTML += '</span></strong><o:p></o:p></p>'
	cBodyHTML += '<p>Estamos lhe enviando o boleto referente a nota fiscal de número <strong><span style="font-family:&quot;Calibri&quot;,sans-serif">' + cSerieNF + " " + cNumeroNF + " "
	cBodyHTML += '</span></strong> enviada anteriormente.<o:p></o:p></p>'
	cBodyHTML += '<p>Atenciosamente<o:p></o:p></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="mso-fareast-language:EN-US">Em caso de dúvidas entrar em contato:<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="mso-fareast-language:EN-US"><o:p>&nbsp;</o:p></span></p>'
	cBodyHTML += '<div>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;color:red">DIWIBOM - Distrib. de Prod. Alim. Ltda<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;font-family:Wingdings;color:red">('
	cBodyHTML += '</span><span style="font-size:10.0pt;color:red">054 3218-3300<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;font-family:Wingdings;color:red">)'
	cBodyHTML += '</span><span style="font-size:10.0pt;color:red">054 99118-5503<o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;font-family:Wingdings;color:red">+</span><span style="font-size:10.0pt;color:red">&nbsp;&nbsp;&nbsp;'
	cBodyHTML += '<a href="mailto:xxxxxxxxxxxxxxx@diwibom.com.br">financeiro@diwibom.com.br</a><o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span style="font-size:10.0pt;color:red">Site: <a href="http://www.diwibom.com.br/">'
	cBodyHTML += '<span style="color:red">www.diwibom.com.br</span></a><o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span lang="EN-US" style="font-size:7.5pt;font-family:&quot;Verdana&quot;,sans-serif;color:#1F497D"><o:p>&nbsp;</o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal"><span lang="EN-US" style="font-size:7.5pt;font-family:&quot;Verdana&quot;,sans-serif;color:#1F497D"><img border="0" width="110" height="76" style="width:1.1458in;height:.7916in" id="Imagem_x0020_4" src="cid:/workflow/image002.jpg@01D8E3A3.81D73A10">&nbsp;</span><span lang="EN-US" style="font-size:7.5pt;font-family:&quot;Verdana&quot;,sans-serif">'
	cBodyHTML += '<span style="color:#1F497D">&nbsp;<img border="0" width="92" height="76" style="width:.9583in;height:.7916in" id="Imagem_x0020_2" src="cid:\workflow\image003.jpg@01D8E3A3.81D73A10"></span>&nbsp;<span style="color:#1F497D">&nbsp;&nbsp;<img border="0" width="76" height="76" style="width:.7916in;height:.7916in" id="Imagem_x0020_3" src="cid:image004.png@01D8E3A3.81D73A10"><o:p></o:p></span></span></p>'
	cBodyHTML += '<p class="MsoNormal" style="background:white"><b><span style="font-size:9.0pt;color:#323130;border:none windowtext 1.0pt;padding:0cm">Aviso legal!</span></b><span style="color:#323130"><o:p></o:p></span></p>'
	cBodyHTML += '<p class="MsoNormal" style="text-align:justify;background:white"><span style="font-size:9.0pt;font-family:inherit;color:#323130;border:none windowtext 1.0pt;padding:0cm">Este e-mail e quaisquer arquivos em anexos transmitidos, de uso exclusivo do destinatário'
	cBodyHTML += 'pretendido, podem conter informações sigilosas, confidenciais, reservadas ou privilegiadas. Se você recebeu este e-mail e/ou qualquer arquivo anexo indevidamente, por favor, avise-nos imediatamente, eliminando-os em seguida de todos os seus bancos de dados.'
	cBodyHTML += 'A utilização indevida desta mensagem e arquivos caracteriza desvio de finalidade terminantemente proibido, sendo vedadas suas reproduções, cópias, transmissões, encaminhamentos, disseminações, publicações, modificações ou quaisquer outros tipos de utilização'
	cBodyHTML += 'sem a prévia e cabível autorização expressa, caso em que o remetente não assume responsabilidade. O desvio de finalidade implica ilícito e/ou uso abusivo, com previsões de garantia do direito do remetente e responsabilidades para o infrator previstas na legislação'
	cBodyHTML += 'brasileira vigente, em especial na CF 5º XII e na LGPD 3º e 5º X.</span><span style="color:#323130"><o:p></o:p></span></p>'
	cBodyHTML += '</div>'
	cBodyHTML += '<p class="MsoNormal"><span style="mso-fareast-language:EN-US"><o:p>&nbsp;</o:p></span></p>'
	cBodyHTML += '<div>'
	cBodyHTML += '<div style="border:none;border-top:solid #E1E1E1 1.0pt;padding:3.0pt 0cm 0cm 0cm">'
	cBodyHTML += '</div>'
	cBodyHTML += '</div>'
	cBodyHTML += '</body>'
	cBodyHTML += '</html>''

Return cBodyHTML

Static Function TituloTemSaldo()
Local lRetorno := .T.
Local aArea    := FWGetArea()

	nSaldo := GetAdvFVal( "SE1","E1_SALDO", FwXFilial("SE1") + SF2->F2_SERIE + SF2->F2_DOC, 1, 0 )

	// -- So gera boleto com algum valar a pagar,  mesmo que parcial
	If nSaldo <= 0

		lRetorno := .F.
	EndIf

FWRestArea( aArea )
Return lRetorno

Static Function ClienteEnviaEMail()
Local lRetorno := .T.
Local cTipo    := ""

	cTipo := GetAdvFVal( "SE1", "E1_TIPO", FwXFilial("SE1") + SF2->F2_SERIE + SF2->F2_DOC, 1, "" )
	If cTipo # "NF" .And. cTipo # "DP" .And. cTipo # "FT"

		lRetorno := .F.
	EndIF

	If SA1->A1_BOLETO <> 'S'

		lRetorno := .F.
	ELSE

		IF SC5->C5_CPAGB2B = 'BILL' "
				lRetorno := .F.
		ENDIF

	EndIf	



Return lRetorno


