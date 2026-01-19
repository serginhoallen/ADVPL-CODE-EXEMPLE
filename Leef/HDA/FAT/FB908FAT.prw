#Include 'Protheus.ch'

User Function FB908FAT()
	F908RemB()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A410RemBenºAutor  ³Andre Anjos         º Data ³  04/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Exibe tela para marcacao do empenho relacionado a remessa  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA410                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F908RemB()
	Local aArea     := GetArea()
	Local lContinua := .T.
	Local lFirst    := .T.
	Local cMarca    := ""
	Local cFiltro   := ""
	Local aListSD4  := {}
	Local nOpc      := 0
	Local nX        := 0
	Local nPos      := 0
	Local lMarca    := .F.
	Local nQtde1Tot := 0
	Local nQtde2Tot := 0
	Local aTamX3    := TamSX3("D4_QUANT")
	Local aCampos   := {"",AllTrim(RetTitle("D4_OP")),AllTrim(RetTitle("D4_QUANT")),AllTrim(RetTitle("D4_QTSEGUM"))}
	Local oOk       := LoadBitMap(GetResources(), "LBOK")
	Local oNo       := LoadBitMap(GetResources(), "LBNO")

	Local nPosCod 	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_PRODUTO"})
	Local nPosDesc 	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_DESCRI"})
	Local nPosTes 	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_TES"})
	Local nPosLoc 	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_LOCAL"})
	Local nPosItem  := aScan(aHeader,{|x| AllTrim(x[2])=="C6_ITEM"})
	Local nPosQuant := aScan(aHeader,{|x| AllTrim(x[2])=="C6_QTDVEN"})
	Local nPosQtSUM := aScan(aHeader,{|x| AllTrim(x[2])=="C6_UNSVEN"})
	Local nPosLCtl  := aScan(aHeader,{|x| AllTrim(x[2])=="C6_LOTECTL"})
	Local nPosLote  := aScan(aHeader,{|x| AllTrim(x[2])=="C6_NUMLOTE"})
	Local nPosDtVal := aScan(aHeader,{|x| AllTrim(x[2])=="C6_DTVALID"})
	Local nPosEnder := aScan(aHeader,{|x| AllTrim(x[2])=="C6_LOCALIZ"})
	Local nPosNumS  := aScan(aHeader,{|x| AllTrim(x[2])=="C6_NUMSERI"})
	Local nPosLib1  := aScan(aHeader,{|x| AllTrim(x[2])=="C6_QTDLIB"})
	Local nPosLib2  := aScan(aHeader,{|x| AllTrim(x[2])=="C6_QTDLIB2"})
	Local nPosPrc 	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_PRCVEN"})
	Local nPosTot 	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_VALOR"})
	Local l410remb  := Existblock("M410REMB")
	Local nTpCtlBN  := A410CtEmpBN()
	Local aQtdEnv   := {}
	Local nQtdDigit := 0
	Local nY        := 0
	Local nPosDig   := 0
	Local aPerg		:= {}
	Local aParam	:= {}
	Local aRet		:= {}
	Private cOPIni  := Criavar("D4_OP")
		
	//aAdd( aPerg ,{1,"OP:   ",cOPIni,"@!",'existcpo("SC2")',"SC2",'.T.',50,.T.})
	aAdd( aPerg ,{1,"OP:   ",cOPIni,"@!",'.t.',"SC2",'.T.',50,.T.})
	//H000GF
	
//-- Verifica se o tipo de pedido e Beneficiamento, se produto e tipo BN e se a TES e de remessa e atualiza estoque
//-- Verifica se o tipo de pedido e Beneficiamento, se produto e tipo BN e se a TES e de remessa e atualiza estoque
	If  Empty(M->C5_TIPO) .Or. AllTrim(M->C5_TIPO) != "B"  .Or.;
			Empty(aCols[n,nPosTes]) .Or. (SF4->(dbSeek(xFilial("SF4")+aCols[n,nPosTes])) .And. AllTrim(SF4->F4_PODER3) != "R" .Or.;
			AllTrim(SF4->F4_ESTOQUE) != "S")
		lContinua := .F.
	Else
		lContinua := .T.
	EndIf
	lContinua := .T.

		
	If lContinua
		cFiltro := "D4_FILIAL = '" +xFilial("SD4") +"' .And. SUBSTR(D4_OP, 1,1) == 'H' .And. "
		cFiltro += " Posicione('SC2',1,xFilial('SC2')+D4_OP,'C2_TPOP') == 'F' .and. Posicione('SC2',1,xFilial('SC2')+D4_OP,'C2_QUANT') > Posicione('SC2',1,xFilial('SC2')+D4_OP,'C2_QUJE')  "
		If nTpCtlBN == 1 // metodo antigo - unico envio
			cFiltro += " .And. Empty(D4_NUMPVBN+D4_ITEPVBN)	"
		EndIf
		
		dbSelectArea("SD4")
		dbSetOrder(1)
		dbSetFilter({|| &cFiltro}, cFiltro)
		dbGoTop()
		cMarca := GetMark()
		If Bof() .and. Eof()
			Help(" ",1,"A410NOEMP")
		Else
			While !EOF()
				If nTpCtlBN == 1 // metodo antigo - unico envio
					nQtde1Tot := D4_QUANT
					nQtde2Tot := D4_QTSEGUM

					If aScan(aColsBn,{|x| x[2] == Recno() }) > 0
						dbSkip()
						Loop
					EndIf
				ElseIf nTpCtlBN == 2 // metodo novo - multiplos envios
					aQtdEnv   := A410QtEnBN(D4_OP, D4_COD, D4_LOCAL)
					nQtde1Tot := D4_QTDEORI - aQtdEnv[1]
					nQtde2Tot := ConvUM(D4_COD, nQtde1Tot, 0, 2)
				
					nQtdDigit := 0
					For nY := 1 to Len(aColsBn)
						nPosDig := aScan(aCols, {|x| x[1] == aColsBn[nY, 3]})
						If (nPosDig > 0 .and. n != nPosDig)
							If !(aCols[nPosDig, Len(aCols[nPosDig])]) .And. aCols[nPosDig, nPosCod] == aCols[n, nPosCod] .And. SD4->(Recno())==aColsBn[nY,2]
								nQtdDigit += aCols[nPosDig, nPosQuant]
							EndIf
						EndIf
					Next nY

					If QtdComp(nQtdDigit) > 0
						If QtdComp(nQtdDigit) >= QtdComp(nQtde1Tot) // ja informou a qtde. total disponivel para envio
							dbSkip()
							Loop
						Else
							nQtde1Tot -= nQtdDigit
							nQtde2Tot := ConvUM(D4_COD, nQtde1Tot, 0, 2)
						EndIf
					EndIf
				EndIf
			
				If Localiza(D4_COD)
					dbSelectArea("SDC")
					dbSetOrder(2)
					dbSeek(xFilial("SDC")+SD4->(D4_COD+D4_LOCAL+D4_OP+D4_TRT+D4_LOTECTL+D4_NUMLOTE))
					While !EOF() .And. DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_OP+DC_TRT+DC_LOTECTL+DC_NUMLOTE == xFilial("SDC")+SD4->(D4_COD+D4_LOCAL+D4_OP+D4_TRT+D4_LOTECTL+D4_NUMLOTE)
						If aScan(aColsBn,{|x| x[2] == Recno() }) > 0
							nQtde1Tot -= DC_QUANT
							nQtde2Tot -= DC_QTSEGUM
						EndIf
						dbSkip()
					End
					dbSelectArea("SD4")
				EndIf
				If nQtde1Tot > 0
					nPos := aScan(aListSD4,{|x| x[2] == SD4->D4_OP})
					If nPos > 0
						aListSD4[nPos,3] += If(nTpCtlBN==1, D4_QUANT, nQtde1Tot)
						aListSD4[nPos,4] += If(nTpCtlBN==1, D4_QTSEGUM, nQtde2Tot)
					Else
						aAdd(aListSD4,{lMarca,SD4->D4_OP, If(nTpCtlBN==1, D4_QUANT, nQtde1Tot), If(nTpCtlBN==1, D4_QTSEGUM, nQtde2Tot)})
					EndIf
				EndIf
				SD4->(dbSkip())
			End
			If !Empty(aListSD4)
				aSort(aListSD4,,,{|x,y| x[2] < y[2]})
				DEFINE MSDIALOG oDlg FROM 50,40 TO 500,750 TITLE "Selecione o empenho" Of oMainWnd PIXEL //"Selecione o empenho - Item"
				oListBox := TWBrowse():New(05,4,243,86,,aCampos,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
				oListBox:SetArray(aListSD4)
				oListBox:bLDblClick := {|| aListSD4[oListBox:nAt,1] := !aListSD4[oListBox:nAt,1]}
				oListBox:bLine := {|| {If(aListSD4[oListBox:nAt,1],oOk,oNo),aListSD4[oListBox:nAT,2],;
					Str(aListSD4[oListBox:nAT,3],aTamX3[1],aTamX3[2]),;
					Str(aListSD4[oListBox:nAT,4],aTamX3[1],aTamX3[2]) }}
	
				oListBox:Align := CONTROL_ALIGN_ALLCLIENT
				ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||(nOpc := 1,oDlg:End())},{||(nOpc := 0,oDlg:End())})
			Else
				Help(" ",1,"A410NOEMP")
			EndIf
		EndIf
	Else
		Help(" ",1,"A410NOBN")
	EndIf

	SD4->(dbClearFilter())
	If nOpc == 1
		nPos := n
		For nX := 1 To Len(aListSD4)
			If aListSD4[nX,1] == .F.
				Loop
			EndIf
			dbSelectArea("SD4")
			dbSetOrder(2)
			dbSeek(xFilial("SD4")+aListSD4[nX,2])
			While !EOF() .And. D4_FILIAL+D4_OP  == xFilial("SD4")+aListSD4[nX,2]
			/*If nTpCtlBN == 1 // metodo antigo - unico envio
				nQtde1Tot := D4_QUANT
				nQtde2Tot := D4_QTSEGUM
			ElseIf nTpCtlBN == 2 // metodo novo - multiplos envios
				aQtdEnv   := A410QtEnBN(D4_OP, D4_COD, D4_LOCAL)
				nQtde1Tot := D4_QTDEORI - aQtdEnv[1]
				nQtde2Tot := ConvUM(D4_COD, nQtde1Tot, 0, 2)
				
				nQtdDigit := 0
				For nY := 1 to Len(aColsBn)
					nPosDig := aScan(aCols, {|x| x[1] == aColsBn[nY, 3]})
					If (nPosDig > 0  .and. n != nPosDig)
						If !(aCols[nPosDig, Len(aCols[nPosDig])]) .And. aCols[nPosDig, nPosCod] == aCols[n, nPosCod] .And. SD4->(Recno())==aColsBn[nY,2]
							nQtdDigit += aCols[nPosDig, nPosQuant]
						EndIf
					EndIf
				Next nY

				If QtdComp(nQtdDigit) > 0
					If QtdComp(nQtdDigit) >= QtdComp(nQtde1Tot) // ja informou a qtde. total disponivel para envio
						dbSkip()
						Loop
					Else
						nQtde1Tot -= nQtdDigit
						nQtde2Tot := ConvUM(D4_COD, nQtde1Tot, 0, 2)
					EndIf
				EndIf
			EndIf

			If Localiza(aCols[n,nPosCod])*/
				dbSelectArea("SDC")
				dbSetOrder(2)
				dbSeek(xFilial("SDC")+SD4->(D4_COD+D4_LOCAL+D4_OP+D4_TRT+D4_LOTECTL+D4_NUMLOTE))
				While !EOF() .And. DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_OP+DC_TRT+DC_LOTECTL+DC_NUMLOTE == xFilial("SDC")+SD4->(D4_COD+D4_LOCAL+D4_OP+D4_TRT+D4_LOTECTL+D4_NUMLOTE)
					If !lFirst
						aAdd(aCols,aClone(aCols[n]))
						nPos := Len(aCols)
						aCols[nPos,nPosItem] := Soma1(aCols[Len(aCols)-1,nPosItem])
						aCols[nPos,nPosTes] := aCols[n,nPosTes]
					//	aCols[nPos,nPosPrc] := aCols[n,nPosPrc]
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Monta o AcolsGrade e o AheadGrade para este item - apenas compatibilizacao  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
						If MaGrade()
							If FindFunction("MsMatGrade") .And. IsAtNewGrd()
								oGrade:MontaGrade(nPos,aCols[nPos,nPosCod],.T.,,.F.)
							Else
								MatGrdMont(nPos,aCols[nPos,nPosCod],.T.)
							EndIf
						EndIf
					EndIf
					aCols[nPos,nPosCod]   := SD4->D4_COD
					aCols[nPos,nPosDesc]   := Alltrim(Posicione("SB1",1,xFilial("SB1") + SD4->D4_COD, "B1_DESC"))
					aCols[nPos,nPosLoc]   :=  SD4->DC_LOCAL
					aCols[nPos,nPosQuant] := SD4->DC_QUANT//If(nTpCtlBN==1, DC_QUANT, nQtde1Tot)
					aCols[nPos,nPosQtSUM] :=  SD4->DC_QTSEGUM//If(nTpCtlBN==1, DC_QTSEGUM, nQtde2Tot)
					aCols[nPos,nPosLCtl]  :=  SD4->DC_LOTECTL
					aCols[nPos,nPosLote]  :=  SD4->DC_NUMLOTE
					aCols[nPos,nPosEnder] :=  SD4->DC_LOCALIZ
					aCols[nPos,nPosNumS]  :=  SD4->DC_NUMSERI
					aCols[nPos,nPosTot]   := aCols[nPos,nPosQuant] * aCols[nPos,nPosPrc]
					aCols[nPos,nPosPrc]  := CriaVar("C6_PRCVEN",.F.)
					aCols[nPos,nPosLib1] := aCols[nPos,nPosQuant]
					aCols[nPos,nPosLib2] := aCols[nPos,nPosQtSUM]
					
					
					If nTpCtlBN == 1
						aAdd(aColsBn,{"SDC",Recno(),aCols[nPos,nPosItem]})
					ElseIf nTpCtlBN == 2 // metodo novo - multiplos envios
						If aScan(aColsBn,{|x| x[1] == "SDC" .And. x[2] == Recno() .And. x[3] == aCols[n, nPosItem] }) == 0 // nao eh o mesmo item
							aAdd(aColsBn,{"SDC",Recno(),aCols[nPos,nPosItem]})
						EndIf
						If aScan(aColsBn,{|x| x[1] == "SD4" .And. x[2] == SD4->(Recno()) .And. x[3] == aCols[n, nPosItem] }) == 0 // nao eh o mesmo item
							aAdd(aColsBn,{"SD4",SD4->(Recno()),aCols[nPos,nPosItem]}) // para garantir a gravacao na SGO
						EndIf
					EndIf
					
					If lFirst
						lFirst := .F.
					EndIf

					nQtde1Tot -= DC_QUANT
					nQtde2Tot -= DC_QTSEGUM
					dbSkip()
				End
				dbSelectArea("SD4")
			//EndIf
			
				If nQtde1Tot > 0
					If !lFirst
						aAdd(aCols,aClone(aCols[n]))
						nPos := Len(aCols)
						aCols[nPos,nPosItem] := Soma1(aCols[Len(aCols)-1,nPosItem])
					
						aCols[nPos,nPosTes]  := aCols[n,nPosTes]
						aCols[nPos,nPosPrc]  := aCols[n,nPosPrc]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Monta o AcolsGrade e o AheadGrade para este item - apenas compatibilizacao  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
						If MaGrade()
							If FindFunction("MsMatGrade") .And. IsAtNewGrd()
								oGrade:MontaGrade(nPos,aCols[nPos,nPosCod],.T.,,.F.)
							Else
								MatGrdMont(nPos,aCols[nPos,nPosCod],.T.)
							EndIf
						EndIf
					EndIf
				
					aCols[nPos,nPosCod]   	:= SD4->D4_COD
					aCols[nPos,nPosDesc]   	:= Alltrim(Posicione("SB1",1,xFilial("SB1") + SD4->D4_COD, "B1_DESC"))
					aCols[nPos,nPosLoc]   	:=  SD4->D4_LOCAL
					aCols[nPos,nPosQuant] 	:=  SD4->D4_QUANT///If(nTpCtlBN==1, D4_QUANT, nQtde1Tot)
					aCols[nPos,nPosQtSUM] 	:=  SD4->D4_QTSEGUM//If(nTpCtlBN==1, D4_QTSEGUM, nQtde2Tot)
					aCols[nPos,nPosLCtl]  	:=  SD4->D4_LOTECTL
					aCols[nPos,nPosLote]  	:=  SD4->D4_NUMLOTE
					aCols[nPos,nPosDtVal] 	:=  SD4->D4_DTVALID
					aCols[nPos,nPosEnder] 	:= CriaVar("C6_LOCALIZ",.F.)
					aCols[nPos,nPosNumS]  	:= CriaVar("C6_NUMSERI",.F.)
					aCols[nPos,nPosPrc]  	:= CriaVar("C6_PRCVEN",.F.)
					aCols[nPos,nPosTot]   	:= aCols[nPos,nPosQuant] * aCols[nPos,nPosPrc]
					aCols[nPos,nPosLib1] 	:= aCols[nPos,nPosQuant]
					aCols[nPos,nPosLib2] 	:= aCols[nPos,nPosQtSUM]
				
					If nTpCtlBN == 1
						aAdd(aColsBn,{"SD4",Recno(),aCols[nPos,nPosItem]})
					ElseIf nTpCtlBN == 2
						If aScan(aColsBn,{|x| x[1] == "SD4" .And. x[2] == Recno() .And. x[3] == aCols[n, nPosItem] }) == 0 // nao eh o mesmo item
							aAdd(aColsBn,{"SD4",Recno(),aCols[nPos,nPosItem]})
						EndIf
					EndIf
				
					If lFirst
						lFirst := .F.
					EndIf
				EndIf
				SD4->(dbSkip())
			End
		Next nX
		Ma410Rodap()
	EndIf

	RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A410QtEnBN  ³ Autor ³ Emerson Rony Oliveira ³Data ³ 22/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que retorna a quantidade ja enviada com base nos      ³±±
±±³			 ³ empenhos ja realizados na tabela SGO.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cOP      - Numero da OP                                      ³±±
±±³          ³ cProduto - Codigo do produto                                 ³±±
±±³          ³ cLocal   - Codigo do armazem                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³nRet - Quantidade na 1a. e 2a. UM ja enviada.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ MATA410                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function A410QtEnBN(cOP, cProduto, cLocal)
	Local aRet     := {}
	Local cSeek    := ""
	Local nQtdEnv  := 0
	Local nQtdEnv2 := 0
	Local aArea    := GetArea()

	dbSelectArea('SGO')
	dbSetOrder(1) // GO_FILIAL+GO_OP+GO_COD+GO_LOCAL
	dbSeek(cSeek := xFilial('SD4')+cOP+cProduto+cLocal)
	Do While !Eof() .And. cSeek == GO_FILIAL+GO_OP+GO_COD+GO_LOCAL
		nQtdEnv  += GO_QUANT
		nQtdEnv2 += GO_QTSEGUM
		dbSkip()
	EndDo
	aAdd(aRet, nQtdEnv)
	aAdd(aRet, nQtdEnv2)

	RestArea(aArea)
Return aRet

