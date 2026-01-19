#INCLUDE 'TOTVS.CH'
#INCLUDE "topconn.ch"
#include "Protheus.ch"
#INCLUDE "mata110.ch"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ gw110RatCC  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Monta a tela com o rateio do Centro de Custo				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user Function gw110RatCC(aHeadSCX,aColsSCX,lAltera)
	Local aArea       := GetArea()
	Local aSavaRotina := aClone(aRotina)
	Local aColsCC     := {}
	Local aButtons	  := {}
	Local aButtonUsr  := {}
	Local aHeadSC1    := {}
	Local aColsSC1    := {}
	Local aNoFields   := {"CX_FILIAL","CX_CUSTO1","CX_CUSTO2","CX_CUSTO3","CX_CUSTO4","CX_CUSTO5"}
	Local bSavKeyF4   := SetKey(VK_F4 ,Nil)
	Local bSavKeyF5   := SetKey(VK_F5 ,Nil)
	Local bSavKeyF6   := SetKey(VK_F6 ,Nil)
	Local bSavKeyF7   := SetKey(VK_F7 ,Nil)
	Local bSavKeyF8   := SetKey(VK_F8 ,Nil)
	Local bSavKeyF9   := SetKey(VK_F9 ,Nil)
	Local bSavKeyF10  := SetKey(VK_F10,Nil)
	Local bSavKeyF11  := SetKey(VK_F11,Nil)
	Local nPItemNF	  := GDFieldPos("C1_ITEM")
	Local nPCC	      := GDFieldPos("C1_CC") 
	Local nPConta	  := GDFieldPos("C1_CONTA")
	Local nPItemCta   := GDFieldPos("C1_ITEMCTA")
	Local nPCLVL	  := GDFieldPos("C1_CLVL")
	Local nPDECC	  := 0
	Local nPDEConta	  := 0
	Local nPDEItemCta := 0
	Local nPDECLVL	  := 0
	Local nPRateio    := GDFieldPos("C1_RATEIO")
	Local nItem  	  := aScan(aColsSCX,{|x| x[1] == aCols[n][nPItemNF]})
	Local nDeletado   := 0
	Local nX          := 0
	Local nSavN       := N
	Local nPPercSCX   := 0
	Local nTotPerc    := 0
	Local nOpcA       := 0
	Local nNewTam     := 0
	Local lContinua   := .T.
	Local lRet        := .T.
	Local oDlg
	Local cCampo      := ReadVar()
	Local nAviso      := 0
	Local oSize

	Local lVldRat	:= SuperGetMv("MV_APROVSC",.F.,.F.) .And. SuperGetMv("MV_APRSCEC",.F.,.F.)
	Local lAtuRat	:= .T.
	Local lErro	:= .F.
	Local lHelp	:= .F.
	Local nXR		:= 0
	Local nYR		:= 0
	Local aCampos 	:= {}

	DEFAULT aHeadSCX  := {}
	DEFAULT aColsSCX  := {}
	DEFAULT lAltera   := .T.

	Private aOrigHeader := aClone(aHeader)
	Private aOrigAcols  := aClone(aCols)
	Private oGetMan
	Private nOrigN      := N
	Private nPercRat    := 0
	Private nPercARat	:= 100
	Private oPercRat
	Private oPercARat
	Private oGetDad

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de Entrada para adicionar Botões na Enchoicebar do Rateio     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("MT110BTR")
		aButtonUsr:=ExecBlock("MT110BTR",.F.,.F.,{aButtons})
		If ValType(aButtonUsr)=="A"
			aButtons:=Aclone(aButtonUsr)
		EndIf
	EndIf                                                        


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impede de executar a rotina quando a tecla F3 estiver ativa	        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("InConPad") == "L"
		lContinua := !InConPad
	EndIf

	If nSavN == 0
		lContinua := .F.
	EndIf

	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do aHeader SCX ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aHeadSCX)
			dbSelectArea("SX3")
			dbSetOrder(1)
			MsSeek("SCX")
			While !EOF() .And. (SX3->X3_ARQUIVO == "SCX")
				IF X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .And. !"CX_CUSTO"$SX3->X3_CAMPO
					AADD(aHeadSCX,{ TRIM(x3Titulo()),;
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
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do aCols do SCX ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If nItem > 0

			aColsCC := aClone(aColsSCX[nItem][2])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Totaliza o % ja Rateado ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPercRat := 0
			For nX   := 1  To  Len(aColsCC)
				nPercRat += aColsCC[nX][aScan(aHeadSCX,{|x| AllTrim(x[2])=="CX_PERC"})]
			Next nX

			nPercARat := 100 - nPercRat
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ aHeader e aCols do SC1 devem ser salvos pois a FillGetDados destroe ³
			//³ ambos por serem PRIVATE, independente da construcao do aColsCC.     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aHeadSC1 := aClone(aHeader)
			aColsSC1 := aClone(aCols)
			aHeadSCX := {}
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FillGetDados(IIf(lAltera,3,2),"SCX",1,,,,aNoFields,,,,,.T.,aHeadSCX,aColsCC,,,)
			aColsCC[1][aScan(aHeadSCX,{|x| Trim(x[2])=="CX_ITEM"})] := StrZero(1,Len(SCX->CX_ITEM))

			aHeader := aHeadSC1
			aCols   := aColsSC1		
		EndIf
		If !(Type('l110Auto') <> 'U' .And. l110Auto)
			aHeadSC1 := aClone(aHeader)
			aColsSC1 := aClone(aCols)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta Dialog                                                 ³    
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DEFINE MSDIALOG oDlg FROM 000,000 TO 250,635 TITLE STR0095 Of oMainWnd PIXEL //"Rateio por Centro de Custo"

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

			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")     SAY STR0087  Of oDlg PIXEL SIZE 56 ,9 //"Documento : "
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+33  SAY cA110Num Of oDlg PIXEL SIZE 29 ,9
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+73  SAY RetTitle("C1_ITEM") Of oDlg PIXEL SIZE 65 ,9 //"Item :"
			@ oSize:GetDimension("CABECALHO","LININI") ,oSize:GetDimension("CABECALHO","COLINI")+112 SAY aCols[N][nPItemNF] Of oDlg PIXEL SIZE 37 ,9

			oGetDad := MsNewGetDados():New(oSize:GetDimension("GETDADOS","LININI"),oSize:GetDimension("GETDADOS","COLINI"),;
			oSize:GetDimension("GETDADOS","LINEND"),oSize:GetDimension("GETDADOS","COLEND"),;
			IIF(lAltera,GD_INSERT+GD_UPDATE+GD_DELETE,0),"A110RatLOk","A110RatTOk","+CX_ITEM",,,999,/* - */,/*superdel*/,/*delok*/,oDlg,aHeadSCX,aColsCC)
			oGetMan := oGetDad
			@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")     Say STR0088 FONT oDlg:oFont OF oDlg PIXEL	 // "% Rateada: "
			@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+30  Say oPercRat VAR nPercRat Picture PesqPict("SCX","CX_PERC") FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL
			@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+180 Say STR0089 FONT oDlg:oFont OF oDlg PIXEL	 // "% A Ratear: "
			@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+214 Say oPercARat VAR nPercARat Picture PesqPict("SCX","CX_PERC") FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL

			ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||IIF(oGetDad:TudoOk(),(nOpcA:=1,oDlg:End()),(nOpcA:=0))},{||oDlg:End()},,aButtons)

			If lAltera
				aColsCC := Aclone(oGetDad:aCols)		
			Else
				aHeader := aHeadSC1
				aCols   := aColsSC1
			EndIf
		Else
			nOpcA := 1
		EndIf
		nPPercSCX := aScan(aHeadSCX,{|x| AllTrim(x[2])=="CX_PERC"})
		nTotPerc := 0

		aColsPar :={}
		AEval( aColsCC, { |x| If( !x[ Len(aHeadSCX) + 1], AAdd( aColsPar, x ), ) } )
		aColsCC := aClone( aColsPar )

		For nX := 1 To Len(aColsCC)
			nTotPerc += aColsCC[nX][nPPercSCX]
		Next nX

		nPDECC	      := aScan(aHeadSCX,{|x| AllTrim(x[2]) == "CX_CC"} )
		nPDIt	      := aScan(aHeadSCX,{|x| AllTrim(x[2]) == "CX_ITEM"} )
		nPDEConta	  := aScan(aHeadSCX,{|x| AllTrim(x[2]) == "CX_CONTA"} )
		nPDEItemCta   := aScan(aHeadSCX,{|x| AllTrim(x[2]) == "CX_ITEMCTA"} )
		nPDECLVL	  := Ascan(aHeadSCX,{|x| AllTrim(x[2]) == "CX_CLVL"} )

		If nOpcA == 1 .And. lAltera
			//-- Validação para que se for alterado os itens refazer o rateio.
			If(nFAltRat>0)
				nFAltRat := 0
				If(nFAltRat2>0)
					nFAltRat2 := 0
				EndIf
				nFAltRat2++
			EndIf
			If nTotPerc > 0
				//Acerta a numeração do Item
				For nX := 1 to Len(aColsCC)
					aColsCC[nX][nPDIt] := RetAsc(Str(nX),TamSX3("CX_ITEM")[1],.T.)
				Next nX

				If nItem > 0
					aColsSCX[nItem][2]	:= aClone(aColsCC)
				Else
					aadd(aColsSCX,{aCols[N][nPItemNF],aClone(aColsCC)})
				EndIf

				aCols[N][nPRateio] := "1"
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
				If N == 1 .And. Len(aCols)>1
					nAviso := Aviso(STR0021,STR0090,{STR0059,STR0060}) //"Atenção"###"Replicar informações para os demais itens do documento?"###"Sim"###"Não"
					If nAviso == 1
						aColsSCX := {}
						For nX := 1 To Len(aCols)
							aadd(aColsSCX,{aCols[nX][nPItemNF],aClone(aColsCC)})							

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Validação por Entidades Contabeis					  			  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If lVldRat
								lErro 	:= .F.
								lAtuRat:= .T.
								aCampos := MTGETFEC("SCX","CX")
								For nXR := 1 to len(aColsCC)
									For nYR := 1 to len(aCampos)
										If !(MTVLDSOLEC(aCols[nX][GDFieldPos("C1_PRODUTO")], aColsSCX[len(aColsSCX)][2][nXR][aScan(aHeadSCX,{ |x|  x[2] = aCampos[nYR] })], aCampos[nYR]))
											lErro := .T.
											lAtuRat := .F.
											lHelp := .T.
											exit
										EndIF	
									Next nX	
									If lErro 
										exit
									EndIf		
								Next nY	
								If lErro
									ADel(aColsSCX,len(aColsSCX))
									aSize(aColsSCX,len(aColsSCX)-1)
									aCols[nX][nPRateio] := "2"						
								EndIf							
							EndIf


							If lAtuRat
								aCols[nX][nPRateio] := "1"							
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
						Next nX
						If lHelp
							Help(' ', 1,'A110RATEC')
						EndIf
					EndIf
				EndIf
			Else
				If nItem > 0
					aColsSCX[nItem][2]	:= aClone(aColsCC)
				Else
					aadd(aColsSCX,{aCols[N][nPItemNF],aClone(aColsCC)})
				EndIf
				aCols[nSavN][nPRateio] := "2"
			EndIf
		Else
			If nTotPerc > 0 .And. nItem > 0
				If "C1_RATEIO" $ cCampo
					&cCampo := "1"
				EndIf
				aCols[nSavN][nPRateio] := "1"
			Else
				If "C1_RATEIO" $ cCampo
					&cCampo := "2"
				EndIf
				aCols[nSavN][nPRateio] := "2"
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazena aHeadSCX e aColsSCX em array Private validacoes em outros pontos do fonte  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCPHSCX:=aClone(aHeadSCX)
	ACPISCX:=aClone(aColsSCX)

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