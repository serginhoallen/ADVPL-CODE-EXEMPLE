#INCLUDE "PROTHEUS.CH"
// -------------------------------------------------------------------------------------
/*/{Protheus.doc} MA140BUT
Tela para informar Rateio Multi Naturezas na Pré-Nota Entrada
@param: Nil
@author: MBarros
@since: 29/11/2016
@Uso: A GERADORA
/*/
// -------------------------------------------------------------------------------------
User Function MA140BUT

Local aUsButtons := {}
Local aAreaAtu   := GetArea()
Local nX         := 0
Local nY         := 0
Local lQuery     := .T.
Local cAliasSDE  := ""
Local aStruSDE   := {}
Local cQuery     := ""
Local cItemSDE   := ""
Local nItemSDE   := 0

Public aHeadSDE     := {}
Public aColsSDE     := {}
Public aBackColsSDE := {}
Public aRecSDE      := {}
/*
Local aEntidades := {}
Local nEnt		 := 0
Local nDeb		 := 0
Local nTamItem	 := TamSX3("DE_ITEM")[1]
Local nPosItem   := 0
Local nPosPerc   := 0
Local nPosCC     := 0
Local nPosConta  := 0
Local nPosItCta  := 0
Local nPosCLVL   := 0
Local nPosACols	 := 0
Local nCt        := 0
Local nLinha	 := 0
*/

IF Type("aBackSDE") <> "A"
   PUBLIC aBackSDE := {}
ENDIF   

Aadd(aUsButtons, {'S4WB013N',{||oGetDados:oBrowse:lDisablePaint:=.T.,U_NfeRatCC(aHeadSDE,aColsSDE,.T./*l103Inclui.Or.l103Class*/),oGetDados:oBrowse:lDisablePaint:=.F.,aBackColsSDE:=ACLONE(aColsSDE) },OemToAnsi("Rateio do item por Centro de Custo"/*+" - <F9> "*/),"Rateio CC"} ) //"Rateio do item por Centro de Custo"

lQuery    := .T.
aStruSDE  := SDE->(dbStruct())
cAliasSDE := "A140NFISCAL"
cQuery    := "SELECT SDE.*,SDE.R_E_C_N_O_ SDERECNO "
cQuery    += "  FROM "+RetSqlName("SDE")+" SDE "
cQuery    += " WHERE SDE.DE_FILIAL	 ='"+xFilial("SDE")+"'"
cQuery    += "   AND SDE.DE_DOC		 ='"+cNFiscal+"'"
cQuery    += "   AND SDE.DE_SERIE	 ='"+cSerie+"'"
cQuery    += "   AND SDE.DE_FORNECE  ='"+cA100For+"'"
cQuery    += "   AND SDE.DE_LOJA     ='"+cLoja+"'"
cQuery    += "   AND SDE.D_E_L_E_T_  =' ' "
cQuery    += " ORDER BY "+SqlOrder(SDE->(IndexKey()))
cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSDE,.T.,.T.)
For nX := 1 To Len(aStruSDE)
	If aStruSDE[nX,2]<>"C"
		TcSetField(cAliasSDE,aStruSDE[nX,1],aStruSDE[nX,2],aStruSDE[nX,3],aStruSDE[nX,4])
	EndIf
Next nX

While ( !(cAliasSDE)->(Eof()) .And. xFilial('SDE') == (cAliasSDE)->DE_FILIAL .And. SF1->F1_DOC == (cAliasSDE)->DE_DOC .And. SF1->F1_SERIE == (cAliasSDE)->DE_SERIE .And. SF1->F1_FORNECE == (cAliasSDE)->DE_FORNECE .And. SF1->F1_LOJA == (cAliasSDE)->DE_LOJA )
	If Empty(aBackSDE)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do aHeader                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		SX3->(DbSetOrder(1))
		SX3->(MsSeek("SDE"))
		While ( !SX3->(EOF()) .And. SX3->X3_ARQUIVO == "SDE" )
			If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .And. !"DE_CUSTO"$SX3->X3_CAMPO
				aadd(aBackSDE,{ TRIM(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT })
			EndIf
			SX3->(dbSkip())
		EndDo
	EndIf
	aHeadSDE  := AClone(aBackSDE)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona os campos de Alias e Recno ao aHeader para WalkThru.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ADHeadRec("SDE",aHeadSDE)
	
	aadd(aRecSDE,If(lQuery,(cAliasSDE)->SDERECNO,SDE->(RecNo())))
	If cItemSDE <> (cAliasSDE)->DE_ITEMNF
		cItemSDE	:= (cAliasSDE)->DE_ITEMNF
		aadd(aColsSDE,{cItemSDE,{}})
		nItemSDE++
	EndIf
	
	aadd(aColsSDE[nItemSDE][2],Array(Len(aHeadSDE)+1))
	For nY := 1 to Len(aHeadSDE)
		If IsHeadRec(aHeadSDE[nY][2])
			aColsSDE[nItemSDE][2][Len(aColsSDE[nItemSDE][2])][nY] := IIf(lQuery , (cAliasSDE)->SDERECNO , SDE->(Recno())  )
		ElseIf IsHeadAlias(aHeadSDE[nY][2])
			aColsSDE[nItemSDE][2][Len(aColsSDE[nItemSDE][2])][nY] := "SDE"
		ElseIf ( aHeadSDE[nY][10] <> "V")
			aColsSDE[nItemSDE][2][Len(aColsSDE[nItemSDE][2])][nY] := (cAliasSDE)->(FieldGet(FieldPos(aHeadSDE[nY][2])))
		Else
			aColsSDE[nItemSDE][2][Len(aColsSDE[nItemSDE][2])][nY] := (cAliasSDE)->(CriaVar(aHeadSDE[nY][2]))
		EndIf
		aColsSDE[nItemSDE][2][Len(aColsSDE[nItemSDE][2])][Len(aHeadSDE)+1] := .F.
	Next nY
	
	(cAliasSDE)->(dbSkip())

EndDo

aBackColsSDE:=ACLONE(aColsSDE)

If lQuery
	DbSelectArea(cAliasSDE)
	dbCloseArea()
	DbSelectArea("SDE")
EndIf

RestArea(aAreaAtu)
Return aUsButtons
// -------------------------------------------------------------------------------------
/*/{Protheus.doc} NfeRatCC
Tela para informar Rateio Multi Naturezas na Pré-Nota Entrada
@param: Nil
@author: MBarros
@since: 29/11/2016
@Uso: A GERADORA
/*/
// -------------------------------------------------------------------------------------
User Function NfeRatCC(aHeadSDE,aColsSDE,lAltera,lValidX3)

Local aArea       := GetArea()
Local aSavaRotina := aClone(aRotina)
Local aColsCC     := {}
Local aButtons	  := {}
Local aButtonUsr  := {}
Local aHeadSD1    := {}
Local aColsSD1    := {}
Local aNoFields   := {"DE_CUSTO1","DE_CUSTO2","DE_CUSTO3","DE_CUSTO4","DE_CUSTO5"}
Local bSavKeyF4   := SetKey(VK_F4 ,Nil)
Local bSavKeyF5   := SetKey(VK_F5 ,Nil)
Local bSavKeyF6   := SetKey(VK_F6 ,Nil)
Local bSavKeyF7   := SetKey(VK_F7 ,Nil)
Local bSavKeyF8   := SetKey(VK_F8 ,Nil)
Local bSavKeyF9   := SetKey(VK_F9 ,Nil)
Local bSavKeyF10  := SetKey(VK_F10,Nil)
Local bSavKeyF11  := SetKey(VK_F11,Nil)
Local nPItemNF	  := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"} )
Local nPCC	      := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_CC"} )
Local nPConta	  := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_CONTA"} )
Local nPItemCta   := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEMCTA"} )
Local nPCLVL	  := Ascan(aHeader,{|x| AllTrim(x[2]) == "D1_CLVL"} )
Local nPDECC	  := 0
Local nPDEConta	  := 0
Local nPDEItemCta := 0
Local nPDECLVL	  := 0
Local nPRateio    := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_RATEIO"} )
Local nColTotal   := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_TOTAL"} )
Local nItem  	   := aScan(aColsSDE,{|x| x[1] == aCols[n][nPItemNF]})
Local nX          := 0
Local nSavN       := N
Local nPPercSDE   := 0
Local nTotPerc    := 0
Local nOpcA       := 0
Local nNewTam     := 0
Local lContinua   := .T.
Local lRet        := .T.
Local lMT103LRAT  := .T.
Local oDlg
Local cCampo      := ReadVar()
Local nAviso      := 0
Local oSize
Local lMA103REPRAT:=ExistBlock("MA103REPRAT")
Local aColsSDEcpy := {}

DEFAULT aHeadSDE  := {}
DEFAULT aColsSDE  := {}
DEFAULT lAltera   := .T.
DEFAULT lValidX3  := .F.

Private aOrigHeader := aClone(aHeader)
Private aOrigAcols  := aClone(aCols)
Private oGetMan
Private nOrigN      := N
Private nPercRat    := 0
Private nPercARat	  := 100
Private oPercRat
Private oPercARat
Private cItNfEntr  := aCols[n, nPItemNF] //utilizado pela funcao PcoVldLan() modulo PCO
Private nVlrTotal  := aCols[n, nColTotal] //utilizado pela funcao PcoVldLan() modulo PCO
Private oGetDad


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada para inibir o Rateio do item por    	 ³
//³ Centro de Custo                           			     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("NFEINICC")
	lRet := Execblock("NFEINICC",.F.,.F.)
	If ValType(lRet) <> "L"
		lRet := .T.
	EndIf
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa os botoes da toolbar                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aadd(aButtons,{'AUTOM',{||  a103RatPCnf(aHeadSde,oGetDad) },'Escolha de Rateio Pre-Configurado',OemToAnsi("Pre-Configurado")}) //'Escolha de Rateio Pre-Configurado'

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada Padrao                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("A103BRCC")
		aButtonUsr := ExecBlock("A103BRCC",.F.,.F.,{{|x|aHeadSde}})
		If ValType(aButtonUsr) == "A"
			For nX   := 1  To  Len(aButtonUsr)
				aadd(aButtons,aClone(aButtonUsr[nX]))
			Next nX
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impede de executar a rotina quando a tecla F3 estiver ativa		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("InConPad") == "L"
		lContinua := !InConPad
	EndIf
	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do aHeader do SDE                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aHeadSDE)
			dbSelectArea("SX3")
			dbSetOrder(1)
			MsSeek("SDE")
			While !EOF() .And. (SX3->X3_ARQUIVO == "SDE")
				IF X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .And. !"DE_CUSTO"$SX3->X3_CAMPO
					AADD(aHeadSDE,{ TRIM(x3Titulo()),;
					SX3->X3_CAMPO,;
					SX3->X3_PICTURE,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_TIPO,;
					SX3->X3_F3,;
					SX3->X3_CONTEXT } )
				EndIf
				dbSelectArea("SX3")
				dbSkip()
			EndDo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Adiciona os campos de Alias e Recno ao aHeader para WalkThru.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ADHeadRec("SDE",aHeadSDE)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³A rotina a seguir limpa o rateio digitado no item quando o mesmo for ³
		//³acionado pela validacao do campo D1_RATEIO com conteudo igual a NAO. ³
		//³Quando o rateio e disparado pela tecla F9, o D1_RATEIO sempre sera   ³
		//³igual a SIM e o lValidX3 assume o default .F., porem quando o rateio ³
		//³for acionado pela validacao do D1_RATEIO o lValidX3 sera .T. e aciona³
		//³a rotina a seguir para confirmar ou nao a exclusao do rateio no item.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nItem > 0 .And. lValidX3
			If M->D1_RATEIO == "2"
				If Aviso("STR0018","STR0030",{"STR0008","STR0007"})==1
					nNewTam   := Len(aColsSDE)-1
					aColsSDE  := aSize(aDel(aColsSDE,nItem), nNewTam)
					nItem := aScan(aColsSDE,{|x| x[1] == aCols[n][nPItemNF]})
				EndIF
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do aCols do SDE                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nItem > 0
			aColsCC := aClone(aColsSDE[nItem][2])
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Totaliza o % ja Rateado ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPercRat := 0
			For nX   := 1  To  Len(aColsCC)
				If aColsCC[nX][aScan(aHeadSDE,{|x| AllTrim(x[2])=="DE_PERC"})] <> NIL
					nPercRat += aColsCC[nX][aScan(aHeadSDE,{|x| AllTrim(x[2])=="DE_PERC"})]
				EndIf
			Next nX
			
			nPercARat := 100 - nPercRat
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ aHeader e aCols do SD1 devem ser salvos pois a FillGetDados destroe ³
			//³ ambos por serem PRIVATE, independente da construcao do aColsCC.     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aHeadSD1 := aClone(aHeader)
			aColsSD1 := aClone(aCols)
			aHeadSDE := {}
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FillGetDados(IIf(lAltera,3,2),"SDE",1,,,,aNoFields,,,,,.T.,aHeadSDE,aColsCC,,,)
			aColsCC[1][aScan(aHeadSDE,{|x| Trim(x[2])=="DE_ITEM"})] := StrZero(1,Len(SDE->DE_ITEM))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de Entrada para açterar array de rateio por CC       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("MT100RTX") .And. ( !lValidX3 .Or. (lValidX3 .And. M->D1_RATEIO == "1") )
				If ValType(aColsCC) == "A"
					aColsCC:= ExecBlock("MT100RTX",.F.,.F.,{aHeadSDE,aColsSDE})
				Endif
			Endif
			
			aHeader := aHeadSD1
			aCols   := aColsSD1
			
		EndIf
		If !(Type('l103Auto') <> 'U' .And. l103Auto)
			aHeadSD1 := aClone(aHeader)
			aColsSD1 := aClone(aCols)
			DEFINE MSDIALOG oDlg FROM 100,100 TO 350,740 TITLE "Rateio por Centro de Custo" Of oMainWnd PIXEL
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calcula dimensões                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oSize := FwDefSize():New(.T.,,,oDlg)
			oSize:AddObject( "CABECALHO",  100, 10, .T., .T. ) // Totalmente dimensionavel
			oSize:AddObject( "GETDADOS" ,  100, 80, .T., .T. ) // Totalmente dimensionavel
			oSize:AddObject( "RODAPE"   ,  100, 10, .T., .T. ) // Totalmente dimensionavel
			
			oSize:lProp 	:= .T. // Proporcional
			oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3
			
			oSize:Process() 	   // Dispara os calculos
			
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI") SAY RetTitle("F1_DOC")  OF oDlg PIXEL SIZE 20,09
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+30 SAY Substr(cSerie,1,3)+"/"+cNFiscal OF oDlg PIXEL SIZE 50,09
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+93 SAY RetTitle("D1_ITEM") OF oDlg PIXEL SIZE 20,09
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+112 SAY aCols[N][nPItemNF]  OF oDlg PIXEL SIZE 20,09
			
			oGetDad := MsNewGetDados():New(oSize:GetDimension("GETDADOS","LININI"),oSize:GetDimension("GETDADOS","COLINI"),;
			oSize:GetDimension("GETDADOS","LINEND"),oSize:GetDimension("GETDADOS","COLEND"),;
			IIF(lAltera,GD_INSERT+GD_UPDATE+GD_DELETE,0),"NfeRatLOk","NfeRatTOk","+DE_ITEM",,,999,/*fieldok*/,/*superdel*/,/*delok*/,oDlg,aHeadSDE,aColsCC)
			oGetMan := oGetDad
			
			@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI") Say OemToAnsi("% Rateada: ") FONT oDlg:oFont OF oDlg PIXEL
			@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+30  Say oPercRat VAR nPercRat Picture PesqPict("SDE","DE_PERC") FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL
			@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+180 Say OemToAnsi("% A Ratear: ") FONT oDlg:oFont OF oDlg PIXEL
			@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+214 Say oPercARat VAR nPercARat Picture PesqPict("SDE","DE_PERC") FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL
			ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||IIF(oGetDad:TudoOk(),(nOpcA:=1,oDlg:End()),(nOpcA:=0))},{||oDlg:End()},,aButtons)
			
			If lAltera
				aColsCC := Aclone(oGetDad:aCols)
			Else
				aHeader := aHeadSD1
				aCols   := aColsSD1
			EndIf
		Else
			nOpcA := 1
		EndIf
		nPPercSDE := aScan(aHeadSDE,{|x| AllTrim(x[2])=="DE_PERC"})
		nTotPerc := 0
		
		aColsPar :={}
		AEval( aColsCC, { |x| If( !x[ Len(aHeadSDE) + 1], AAdd( aColsPar, x ), ) } )
		aColsCC := aClone( aColsPar )
		
		For nX := 1 To Len(aColsCC)
			nTotPerc += aColsCC[nX][nPPercSDE]
		Next nX
		
		nPDECC	      := aScan(aHeadsde,{|x| AllTrim(x[2]) == "DE_CC"} )
		nPDEConta	  := aScan(aHeadsde,{|x| AllTrim(x[2]) == "DE_CONTA"} )
		nPDEItemCta   := aScan(aHeadsde,{|x| AllTrim(x[2]) == "DE_ITEMCTA"} )
		nPDECLVL	  := Ascan(aHeadsde,{|x| AllTrim(x[2]) == "DE_CLVL"} )
		
		If nOpcA == 1 .And. lAltera
			If nTotPerc > 0
				If nItem > 0
					aColsSDE[nItem][2]	:= aClone(aColsCC)
				Else
					aadd(aColsSDE,{aCols[N][nPItemNF],aClone(aColsCC)})
				EndIf
				
				aCols[N][nPRateio] := "1"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//|Ponto de Entrada que irá indicar se o aCOLS continuará  |
				//|preenchido quando houver rateio por Centro de Custo	   |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock("MT103LRAT")
					lMT103LRAT:=ExecBlock("MT103LRAT",.F.,.F.,{aHeadSDE,aColsSDE})
					If ValType(lMT103LRAT)<>"L"
						lMT103LRAT:=.T.
					EndIf
				EndIf
				
				If lMT103LRAT
					If nPCC <> 0 .And. nPDECC <> 0
						aCols[N][nPCC]     := Space(Len(aCols[N][nPCC]))
					EndIf
					If nPConta <> 0 .And. nPDEConta <> 0
						aCols[N][nPConta]  := Space(Len(aCols[N][nPConta]))
					EndIf
					If nPItemCta <> 0 .And. nPDEItemCta <> 0
						aCols[N][nPItemCta]:= Space(Len(aCols[N][nPItemCta]))
					EndIf
					If nPCLVL <> 0 .And. nPDECLVL <> 0
						aCols[N][nPCLVL]   := Space(Len(aCols[N][nPCLVL]))
					EndIf
				EndIf
				If Len(aCols)>1
					nAviso := Aviso("Atenção","Replicar informações para os demais itens do documento?",{"Sim","Nao","Todos"})
					If nAviso == 3
						aColsSDE := {}
					EndIf
					If nAviso <> 2
						For nX := 1 To Len(aCols)
							nItem  	  := aScan(aColsSDE,{|x| x[1] == aCols[nX][nPItemNF]})
							If nItem == 0
								aadd(aColsSDE,{aCols[nX][nPItemNF],aClone(aColsCC)})
								
								//aCols[nX][nPRateio] := "1"
								
								If lMT103LRAT
									If nPCC <> 0 .And. nPDECC <> 0
										aCols[NX][nPCC]     := Space(Len(aCols[NX][nPCC]))
									EndIf
									If nPConta <> 0 .And. nPDEConta <> 0
										aCols[NX][nPConta]  := Space(Len(aCols[NX][nPConta]))
									EndIf
									If nPItemCta <> 0 .And. nPDEItemCta <> 0
										aCols[NX][nPItemCta]:= Space(Len(aCols[NX][nPItemCta]))
									EndIf
									If nPCLVL <> 0 .And. nPDECLVL <> 0
										aCols[NX][nPCLVL]   := Space(Len(aCols[NX][nPCLVL]))
									EndIf
								EndIf
								If nAviso == 3 .And. lMA103REPRAT
									aColsSDEcpy:=ExecBlock("MA103REPRAT",.F.,.F.,{aHeadSDE,aColsSDE})
									If ValType(aColsSDEcpy) == 'A'
										aColsSDE:= aColsSDEcpy
									EndIf
								EndIf
							EndIf
						Next nX
					EndIf
				EndIf
			Else
				If nItem > 0
					aColsSDE[nItem][2]	:= aClone(aColsCC)
				Else
					aadd(aColsSDE,{aCols[N][nPItemNF],aClone(aColsCC)})
				EndIf
				IF nPRateio > 0 
					aCols[nSavN][nPRateio] := "2"
				Endif	
				M->D1_RATEIO := "2"
			EndIf
		ElseIf !l103Visual
			If nTotPerc > 0 .And. nItem > 0
				If "D1_RATEIO" $ cCampo
					&cCampo := "1"
				EndIf
				IF nPRateio > 0 
					aCols[nSavN][nPRateio] := "1"
				ENDIF
				M->D1_RATEIO := "1"
			Else
				If "D1_RATEIO" $ cCampo
					&cCampo := "2"
				EndIf
				IF nPRateio > 0 
					aCols[nSavN][nPRateio] := "2"
				ENDIF
			EndIf
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da rotina                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotina	:= aClone(aSavaRotina)
N := nSavN
SetKey(VK_F4 ,bSavKeyF4)
SetKey(VK_F5 ,bSavKeyF5)
SetKey(VK_F6 ,bSavKeyF6)
SetKey(VK_F7 ,bSavKeyF7)
SetKey(VK_F8 ,bSavKeyF8)
SetKey(VK_F9 ,bSavKeyF9)
SetKey(VK_F10,bSavKeyF10)
SetKey(VK_F11,bSavKeyF11)
RestArea(aArea)
Return(.T.)
