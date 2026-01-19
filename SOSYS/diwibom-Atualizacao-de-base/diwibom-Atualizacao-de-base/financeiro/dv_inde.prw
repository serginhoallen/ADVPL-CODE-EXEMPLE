#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#Include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  DV_INDE ³ Autor ³  Eleandro Casagrande  ³ Data ³ Fev/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro de Indenizacoes                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DV_INDE()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Array contendo as Rotinas a executar do programa      ³
	//³ ----------- Elementos contidos por dimensao ------------     ³
	//³ 1. Nome a aparecer no cabecalho                              ³
	//³ 2. Nome da Rotina associada                                  ³
	//³ 3. Usado pela rotina                                         ³
	//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
	//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
	//³    2 - Simplesmente Mostra os Campos                         ³
	//³    3 - Inclui registros no Bancos de Dados                   ³
	//³    4 - Altera o registro corrente                            ³
	//³    5 - Remove o registro corrente do Banco de Dados          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aRotina :=    { { OemToAnsi("Pesquisar") ,"AxPesqui"   ,0,1} ,;
		{ OemToAnsi("Visualizar"),"U_ML_INDE"  ,0,2} ,;
		{ OemToAnsi("Incluir")   ,"U_ML_INDE"  ,0,3} ,;
		{ OemToAnsi("Alterar")   ,"U_ML_INDE"  ,0,4} ,;
		{ OemToAnsi("Excluir")   ,"U_ML_INDE"  ,0,5} ,;
		{ OemToAnsi("Imprimir")  ,"U_DVIMPRIN" ,0,6} ,;
		{ OemToAnsi("Imp. Lista"),"U_DV_INDE2" ,0,6} ,;
		{ OemToAnsi("Legenda")   ,"U_DvLegInd" ,0,3} }
	
	aCores    := {}
	
	Private cCadastro := "Cadastro de Indenizacoes"
	
	/*AADD(aCores,{"ZB_SITUA='1'"      ,"BR_BRANCO"})       // Aguardando Impressao
	AADD(aCores,{"ZB_SITUA='2'"      ,"BR_MARROM"})       // Recolhe Confere
	AADD(aCores,{"ZB_SITUA='3'"      ,"BR_AMARELO"})       // Aguardando Laudo
	AADD(aCores,{"ZB_SITUA='4'"      ,"BR_LARANJA"})       // Aguardando Liberacao
	AADD(aCores,{"ZB_SITUA='5'"      ,"BR_PRETO"})  // Indenizacao Nao Liberada
	AADD(aCores,{"ZB_SITUA='6'"      ,"ENABLE"})    // Indenizacao Liberada
	AADD(aCores,{"ZB_SITUA='7'"      ,"BR_AZUL"})       // Indenizacao Paga parcial
	AADD(aCores,{"ZB_SITUA='8'"      ,"DISABLE"})       // Indenizacao Paga parcial*/
	
	AADD(aCores,{"ZB_SITUA='01'"      ,"BR_BRANCO"})      // Aguardando Impressao
	AADD(aCores,{"ZB_SITUA='02'"      ,"BR_MARROM"})      // Recolhe Confere
	AADD(aCores,{"ZB_SITUA='03'"      ,"BR_AMARELO"})     // Conferido Logistica                                    
	AADD(aCores,{"ZB_SITUA='04'"      ,"PMSEDT4"})     // Liberado para Setor Fiscal
	AADD(aCores,{"ZB_SITUA='05'"      ,"PMSEDT3"})     // Aguardando Laudo
	AADD(aCores,{"ZB_SITUA='06'"      ,"BR_PINK"})     	  // Aguard. Carta Correcao                                 
	AADD(aCores,{"ZB_SITUA='07'"      ,"BR_VIOLETA"})     // Liberado para Analista de Vendas                               
	AADD(aCores,{"ZB_SITUA='08'"      ,"BR_LARANJA"})     // Liberado para Coordenador                             
	AADD(aCores,{"ZB_SITUA='09'"      ,"BR_CINZA"})     // Liberado para Gerente Comercial                                  
	AADD(aCores,{"ZB_SITUA='10'"      ,"BR_AZUL"})        // Liberado para Gerente Geral                                
	AADD(aCores,{"ZB_SITUA='11'"      ,"ENABLE"})         // Liberado para Pagamento  
	AADD(aCores,{"ZB_SITUA='12'"      ,"DISABLE"})        // Pagamento Total  
	AADD(aCores,{"ZB_SITUA='13'"      ,"BR_PRETO"})       // Nao Autorizada pelo Gerente Comercial   
	AADD(aCores,{"ZB_SITUA='14'"      ,"BR_CANCEL"})      // Nao Autorizada pelo Gerente Geral
	AADD(aCores,{"ZB_SITUA='15'"      ,"SHORTCUTDEL"})      // Indenização Cancelada(Indevida
	AADD(aCores,{"ZB_SITUA='90'"      ,"F5_VERM"})      // Baixa por Inatividade
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Endereca para a funcao MBrowse                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SZB")
	DbSetOrder(1)
	DbSeek(xFilial("SZB"))
	mBrowse(06,01,22,75,"SZB",,,,,,aCores)
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura a Integridade da Rotina                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SZB")
	DbSetOrder(1)
	DbClearFilter()
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ML_INDE  ³ Autor ³  Eleandro Casagrande  ³ Data ³  Mar/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Manutencao das indenizacoes                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DV_INDE                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ML_INDE( cAlias,nReg,nOpc, xParam, lCopia )
	
	Local aArea     := GetArea()
	Local aPosObj   := {}
	Local aObjects  := {}
	Local aSize     := {}
	Local aInfo     := {}
	Local nUsado    := 0
	Local nX        := 0
	Local nOpcA     := 0
	Local nOper     := 0
	Local cCadastro := "Cadastro de Indenizacoes"
	Local lContinua := .T.
	
	Private oGetD
	Private oDlg
	Private aHeader  := {}
	Private aCols    := {}
	Private aTELA[0][0],aGETS[0]
	
	nOper  := aRotina[ nOpc, 4 ]
	Inclui := ( nOper == 3 .And. !lCopia )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa as variaveis da Enchoice                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nOper == 2 .and. !Inclui
		
	Else
		_cUser := UPPER(ALLTRIM(Substr(cUsername,1,15)))
		If !_cUser $ Alltrim(GetMV("DW_LIBE01")) 
			If _cUser <> "ADMINISTRADOR" //admin não está mais nos parametros, mas pode alterar tudo
				MsgAlert("Usuário sem permissão para alterar indenizações","Permissão")
				Return
			Endif
		Endif
	Endif
	
	if nOper == 5 //excluir
		_cUser := UPPER(ALLTRIM(Substr(cUsername,1,15)))
		If !_cUser $ "ADMINISTRADOR/SERGIO.KHUN/DIOGO" //admin não está mais nos parametros, mas pode alterar tudo
			MsgAlert("Usuário sem permissão para excluir indenizações","Permissão")
			Return
		Endif 	
	Endif
	
	
	If Inclui	
		RegToMemory( "SZB", .T., .F. )
	EndIf
	
	If !Inclui
		
		If SoftLock("SZB")
			RegToMemory( "SZB", .F., .F. )
		Else
			lContinua := .F.
		EndIf
	EndIf
	
	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o Array aHeader.                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SX3")
		DbSetOrder(1)
		DbSeek("SZC")
		Do While !Eof() .And. SX3->X3_ARQUIVO == "SZC"
			If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. SX3->X3_CONTEXT <> "V"
				If Alltrim(SX3->X3_CAMPO)<>"ZC_CODIGO" .And. Alltrim(SX3->X3_CAMPO)<>"ZC_CLIENTE" .And. ;
						Alltrim(SX3->X3_CAMPO)<>"ZC_LOJA"
					AADD(aHeader, {   AllTrim(X3Titulo()),;
						SX3->X3_CAMPO,;
						SX3->X3_PICTURE,;
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,;
						SX3->X3_VALID,;
						SX3->X3_USADO,;
						SX3->X3_TIPO,;
						SX3->X3_ARQUIVO,;
						SX3->X3_CONTEXT } )
					nUsado++
				Endif
			EndIf
			DbSelectArea("SX3")
			DbSkip()
		Enddo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o Array aCols.                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Inclui
			DbSelectArea("SZC")
			DbSetOrder(1)
			DbSeek(xFilial("SZC")+M->ZB_CODIGO)
			Do While !Eof() .And. SZC->ZC_FILIAL == xFilial("SZC") .And.;
					SZC->ZC_CODIGO == M->ZB_CODIGO
				AADD(aCols,Array(nUsado+1))
				For nX := 1 To nUsado
					If ( aHeader[nX,10] !=  "V" )
						aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX,2]))
					Else
						aCols[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
					EndIf
				Next nX
				aCols[Len(aCols)][nUsado+1] := .F.
				DbSelectArea("SZC")
				DbSkip()
			Enddo
		EndIf
		
		If Empty(aCols)
			AADD(aCols,Array(nUsado+1))
			For nX := 1 To nUsado
				//If AllTrim(aHeader[nX,2]) == "Z6_ITEM"
				//       aCols[Len(aCols)][nX] := StrZero(1,Len(SZ6->Z6_ITEM))
				//Else
				aCols[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
				//EndIf
			Next nX
			aCols[Len(aCols)][nUsado+1] := .F.
		EndIf
		
		If lCopia
			M->ZB_CODIGO := CriaVar("ZB_CODIGO",.T.)
		EndIf
		
		DbSelectArea("SZC")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o calculo automatico de dimensoes de objetos     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSize   := MsAdvSize()
		AADD( aObjects, { 100, 100, .T., .T. } )
		AADD( aObjects, { 200, 200, .T., .T. } )
		aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
		aPosObj := MsObjSize( aInfo, aObjects,.T.)
		
		DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 To aSize[6],aSize[5] of oMainWnd PIXEL
		EnChoice( "SZB", nReg, nOpc,,,,,aPosObj[1], , 3, , , , , ,.F. )
		oGetD := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_DVCONCLOK()","U_DVCONCTok()","+ZC_ITEM",(nOper==3 .Or. nOper==4),,1,,/*MAXGETDAD*/)
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA := 1,If(oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpcA := 0,oDlg:End()),nOpcA := 0)},{||oDlg:End()})
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina de Gravacao                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcA == 1 .And. nOpc > 2
			Begin Transaction
				MlconGrv(nOpc-2)
				If __lSx8
					ConfirmSx8()
				EndIf
				EvalTrigger()
			End Transaction
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura a entrada da Rotina                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If __lSx8
		RollBackSxE()
	EndIf
	
	MsUnLockAll()
	FreeUsedCode()
	
	RestArea(aArea)
Return(nOpcA)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MlconGRV  ³ Autor ³ Jeferson Rech         ³ Data ³  Jan/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Gravacao                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MlconGrv(nOpcao)
	
	Local aArea     := GetArea()
	Local aRegNo    := {}
	Local lGravou   := .F.
	Local lTravou   := .T.
	Local nX        := 0
	Local nY        := 0
	Local nUsado    := Len(aHeader)
	Local bCampo    := {|nCPO| Field(nCPO) }
	//Local cItem   := Repl("0",Len(SZC->ZC_ITEM))
	

	//20170928 
	Local lGiroRapi := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa buffer                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aUltResult := Nil
	
	Do Case
	Case nOpcao <> 3
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava o Cabecalho                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SZB")
		DbSetOrder(1)
		If DbSeek(xFilial("SZB")+M->ZB_CODIGO)
			RecLock("SZB",.F.)
		Else
			RecLock("SZB",.T.)
		EndIf
		
		_nTotalInd := 0
		For nx := 1 to Len(aCols)
			
			//apenas totaliza, valor percentual será calculado no item.
			If !GDDeleted( nx )
				_nTotalInd += GDFieldGet("ZC_TOTAL",nx)
			Endif
		
		Next 
		M->ZB_TOTAL := _nTotalInd
		
		
		For nX := 1 TO FCount()
			_cCampo := Field(nX)
			if _cCampo == "ZB_SITUA"
				if M->ZB_SITUA <> SZB->ZB_SITUA
					//20160114
					If M->ZB_SITUA $ "15" 
						_MotNega := M->ZB_MOTNAO
					
						@000, 000 TO 280, 500 DIALOG oDlg2 TITLE "Motivo"
						@ 005, 010 Say "Motivo Não Autorização"
						TMultiGet():New( 020,010,{|u| If(PCount()>0,_MotNega:=u,_MotNega)},oDlg2,210,80,,.T.,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,, )
						@ 120, 200 BMPBUTTON TYPE 1 ACTION oDlg2:END()
						ACTIVATE DIALOG oDlg2 CENTERED
					
						M->ZB_MOTNAO := _MotNega
						
					Endif
							
					U_AltSituaInd(M->ZB_CODIGO, M->ZB_SITUA)
					
					DbSelectArea("SZB")
				Endif
				
			Endif
			
			FieldPut(nX,M->&(EVAL(bCampo,nX)))
		Next nX
		SZB->ZB_FILIAL := xFilial("SZB")
		MsUnLock()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Guarda os registro para reaproveita-los                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SZC")
		DbSetOrder(1)
		DbSeek(xFilial("SZC")+M->ZB_CODIGO)
		Do While ( !Eof() .And. xFilial("SZB") == SZB->ZB_FILIAL .And. M->ZB_CODIGO == SZC->ZC_CODIGO )
			AADD(aRegNo,Recno())
			DbSelectArea("SZC")
			DbSkip()
		Enddo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os itens                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aCols)
			lTravou := .F.
			If nX <= Len(aRegNo)
				DbSelectArea("SZC")
				DbGoTo(aRegNo[nX])
				RecLock("SZC")
				lTravou := .T.
			EndIf
			If ( !aCols[nX][nUsado+1] )
				If !lTravou
					RecLock("SZC",.T.)
				EndIf
				For nY := 1 to Len(aHeader)
					If aHeader[nY][10] <> "V"
						If alltrim(aHeader[nY][2]) ==  "ZC_MOTIND"  
							_nDescMot := FBuscaCpo("SZ4",1,xFilial("SZ4")+aCols[nX][nY],"Z4_DESCRI") 
							if "ACAO GIRO RAPIDO" $_nDescMot
								lGiroRapi := .T.
							Endif
						Endif
						SZC->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
						
					EndIf
				Next nY
				// cItem := Soma1(cItem)
				SZC->ZC_FILIAL  := xFilial("SZC")
				SZC->ZC_CODIGO  := M->ZB_CODIGO
				SZC->ZC_CLIENTE := M->ZB_CLIENTE
				SZC->ZC_LOJA    := M->ZB_LOJA
				// SZ6->Z6_ITEM   := cItem
				MsUnLock()
				lGravou := .T.
			Else
				If lTravou
					SZC->(DbDelete())
				EndIf
			EndIf
			MsUnLock()
		Next nX
		
		//20170928 
		If Inclui .AND. lGiroRapi //20180504
			DbSelectArea("SZB")
			DbSetOrder(1)
			If DbSeek(xFilial("SZB")+M->ZB_CODIGO)
				
				RecLock("SZB",.F.)
					SZB->ZB_SITUA := "07" // direto para Liberado para Analista de Vendas
				MsUnlock()
				
				U_AltSituaInd(SZB->ZB_CODIGO, SZB->ZB_SITUA)

			Endif
		Endif
		
	Case nOpcao == 3
		
		DbSelectArea("SZC")
		DbSetOrder(1)
		DbSeek(xFilial("SZC")+M->ZB_CODIGO)
		Do While ( !Eof() .And. xFilial("SZC") == SZC->ZC_FILIAL .And. M->ZB_CODIGO == SZC->ZC_CODIGO )
			
			RecLock("SZC")
			DbDelete()
			MsUnLock()
			
			DbSelectArea("SZC")
			DbSkip()
			
		Enddo
		
		DbSelectArea("SZB")
		DbSetOrder(1)
		If DbSeek(xFilial("SZB")+M->ZB_CODIGO)
			RecLock("SZB")
			DbDelete()
			MsUnLock()
		EndIf
		
	EndCase
	
Return(lGravou)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DVCONCLOK³ Autor ³ Jeferson Rech         ³ Data ³  Jan/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Validacao da linha Ok                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DVCONCLOK()
	
	Local aArea     := GetArea()
	Local lRetorno  := .T.
	Local _n   := 0
	Local nx := 0
	Local _nTotal := 0
	Local _nTotLib := 0
	
	If !GDDeleted( n )
		
		If lRetorno
			//-- Verifica campos obrigatorios
			lRetorno := MaCheckCols( aHeader, aCols, n )
		EndIf
		
		If lRetorno
			//-- Verifica chave duplicada
			lRetorno := GDCheckKey( { "ZC_PRODUTO" }, 4 )
		EndIf
		
	EndIf
	
	
	//20170126 - Totaliza valor de indenização liberada
	If Inclui .or. Altera
		If !GDDeleted( n )
		
			_nPrcTabUn := 0
			DbSelectArea("DA1")
			DbSetOrder(2)
			If DbSeek(xFilial("DA1")+PADR(GDFieldGet("ZC_PRODUTO"),15)+M->ZB_LISTA)
				
				_nQe := FBuscaCpo("SB1",1,xFilial("SB1")+PADR(GDFieldGet("ZC_PRODUTO"),15),'B1_QE')
				_nPrcTabUn := Round(DA1->DA1_PRCVEN/IIF(_nQe > 0,_nQe,1),2)
				_nPerc := FBuscaCpo("SZ4",1,xFilial("SZ4")+GDFieldGet("ZC_MOTIND"),"Z4_PERC")
				
				if _nPerc == 0 
					_nPerc  := 100
				Endif
				
				_nPrcTabUn := Round(_nPrcTabUn * (_nPerc/100),2)
				_nZcTotal  := Round(GDFieldGet("ZC_QUANT") * _nPrcTabUn,2)
				
				M->ZC_VLRUNI := _nPrcTabUn
				M->ZC_TOTAL := _nZcTotal
				aCols[n,GdFieldPos("ZC_VLRUNI")] := _nPrcTabUn
				aCols[n,GdFieldPos("ZC_TOTAL")] := _nZcTotal                                                
				
			Endif
			
			
		Endif
		
		For nx := 1 to Len(aCols)
			
			//apenas totaliza, valor percentual será calculado no item.
			If !GDDeleted( nx )
				_nTotal += GDFieldGet("ZC_TOTAL",nx)
			Endif
		
		Next 
			
		
		
		M->ZB_TOTAL := _nTotal
		
	Endif
	
	RestArea(aArea)
Return(lRetorno)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DvCONCTok³ Autor ³ Jeferson Rech         ³ Data ³  Jan/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Validacao da Tudo Ok                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DvCONCTok()
	
	Local aArea    := GetArea()
	Local lRetorno := .T.
		
	RestArea(aArea)
Return(lRetorno)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DvLegInd  ³ Autor ³  Eleandro Casagrande  ³ Data ³ Dez/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Legenda                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DvLegInd()
	
	/*BrwLegenda("Indenizacoes","Legenda",{   {   "BR_BRANCO"    ,"Aguardando Impressão"  },;
		{   "BR_MARROM"    ,"Recolhe/Confere"  },;
		{   "BR_AMARELO"    ,"Aguardando Laudo"  },;
		{   "BR_LARANJA"    ,"Aguardando Liberação"  },;
		{   "BR_PRETO"    ,"Indenização Não Liberada"  },;
		{   "ENABLE"    ,"Indenização Aberta"  },;
		{   "BR_AZUL"   ,"Indenização Paga Parcial" },;
		{   "DISABLE"   ,"Indenização Paga Total" }})    */
	
	BrwLegenda("Indenizacoes","Legenda",{   {   "BR_BRANCO"    ,"Aguardando Impressão"  },;
		{   "BR_MARROM"    ,"Recolhe/Confere"  },;
		{   "BR_AMARELO"   ,"Conferido Logistica"  },;
		{   "PMSEDT4"      ,"Liberado para Setor Fiscal"  },;
		{   "PMSEDT3"      ,"Aguardando Laudo"  },;
		{   "BR_PINK"      ,"Aguard. Carta Correcao"  },;
		{   "BR_VIOLETA"   ,"Liberado para Analista de Vendas"  },;
		{   "BR_LARANJA"   ,"Liberado para Coordenador"  },;
		{   "BR_CINZA"     ,"Liberado para Gerente Comercial" },;
		{   "BR_AZUL"      ,"Liberado para Gerente Geral" },;
		{   "ENABLE"       ,"Liberado para Pagamento" },;
		{   "DISABLE"      ,"Pagamento Total" },;
		{   "BR_PRETO"     ,"Nao Autorizada pelo Gerente Comercial " },;
		{   "BR_CANCEL"    ,"Nao Autorizada pelo Gerente Geral" },;
		{   "SHORTCUTDEL"  ,"Indenização Cancelada(Indevida)" },;
		{   "F5_VERM"     ,"Baixa por Inatividade" }})
	
	
Return(.T.)






/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DvImprIn  ³ Autor ³  Eleandro Casagrande  ³ Data ³ Dez/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da indenizacao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DvImprIN()
	
	
	if MsgYesNo("Deseja imprmir lista para conferencia de indenizações?", "Indenizações")
		U_DV_INDE2()
	Endif
	
	
	cPerg :=Padr("DV_IND",Len(SX1->X1_GRUPO))
	_ValidPerg()
	pergunte(cPerg,.F.)
	
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametro         ³
	//³ mv_par01              Codigo de             ³
	//³ mv_par02              Codigo ate            ³
	//³ mv_par03              Data de               ³
	//³ mv_par04              Data ate              ³
	//³ mv_par05              Numero de vias        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cString  := "SZB"
	cDesc1   := OemToAnsi("Este programa tem como objetivo, imprimir as indenizacoes")
	cDesc2   := OemToAnsi("importadas do palm ou manuais")
	cDesc3   := ""
	tamanho  := "M"
	aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
	nomeprog := "REL_SZB"
	wnrel    := nomeprog
	aLinha   := {}
	nLastKey := 0
	titulo   := "Indenizacoes"
	cCancel  := "***** CANCELADO PELO OPERADOR *****"
	aOrd     := {"Por Codigo"}
	
	//SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,tamanho)
	//SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2  ,cDesc3,.F.,.F. ,.T.,tamanho,,.F.)
	SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.)
	
	If nLastKey == 27
		Set Filter To
		Return
	Endif
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Set Filter To
		Return
	Endif
	
	//Impressao do relatorio
	RptStatus({|| RptDetail() })
	
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao relatorio                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function RptDetail()
	
	Local _aArea    := GetArea()
	Local _aAreaSZC := {}
	Local cTmpAlias := ""
	Local _sQuery   := ""
	
  
	li       := 80
	m_pag    := 01
	cabec1   := ""
	cabec2   := ""
		
	cTmpAlias := GetNextAlias()
	_sQuery := ""
	_sQuery := "SELECT SZB.ZB_CODIGO, "
	_sQuery += "       SZB.ZB_CLIENTE, "
	_sQuery += "       SZB.ZB_LOJA, "
	_sQuery += "       SZB.ZB_AFIXO, "
	_sQuery += "       SZB.ZB_DATA, "
	_sQuery += "       SZB.ZB_LOTE, "
	_sQuery += "       SZB.ZB_MOTIND, "
	_sQuery += "       SZB.ZB_TOTAL, "
	_sQuery += "       SZB.ZB_VLRLIBE, "
	_sQuery += "       SZB.ZB_NOTA, "
	_sQuery += "       SZB.ZB_OBSERV, "
	_sQuery += "       SZB.ZB_SITUA, "
	_sQuery += "       SA1.A1_COD, "
	_sQuery += "       SA1.A1_NREDUZ, "
	_sQuery += "       SA1.A1_NOME, "
	_sQuery += "       SA1.A1_END, "
	_sQuery += "       SA1.A1_BAIRRO, "
	_sQuery += "       SA1.A1_CEP, "
	_sQuery += "       SA1.A1_MUN, "
	_sQuery += "       SA1.A1_EST, "
	_sQuery += "       SA1.A1_TEL, "
	_sQuery += "       SA1.A1_TEL1, "
	_sQuery += "       SA1.A1_TEL2, "
	_sQuery += "       SA1.A1_VEND, "
	_sQuery += "       SA1.A1_KNVPOTE, " //SA1.A1_POTENCI "
	
	_sQuery += "       ISNULL((SELECT TOP 1 F2_DOC "
	_sQuery += "   FROM "+RetSqlName("SF2")+" SF2 , "+ RetSqlName("SD2")+" SD2"
	_sQuery += "  WHERE SF2.D_E_L_E_T_ = '' "
	_sQuery += "  AND SD2.D_E_L_E_T_ = '' " 
	_sQuery += "  AND SF2.F2_FILIAL  = '"+xFilial("SF2")+"' "
	_sQuery += "  AND SF2.F2_CLIENTE = SA1.A1_COD  "
	_sQuery += "  AND SF2.F2_LOJA = SA1.A1_LOJA "
	_sQuery += "  AND SD2.D2_DOC = SF2.F2_DOC " 
	_sQuery += "  AND SD2.D2_SERIE = SF2.F2_SERIE "	
	_sQuery += "  AND SD2.D2_CLIENTE = SF2.F2_CLIENTE "
	_sQuery += "  AND SD2.D2_LOJA = SF2.F2_LOJA "
	_sQuery += "  AND SD2.D2_CF IN ('5202','5405','5102','5922','5910') " //apenas venda e remessa
	_sQuery += "  AND SF2.F2_EMISSAO BETWEEN '"+DTOS(mv_par06)+"' AND '"+DTOS(mv_par07)+"'"
	_sQuery += "  Order by F2_DOC DESC),'')  As DOC_SAIDA
	
	
	_sQuery += "  FROM "+RetSqlName("SZB")+" SZB, "
	_sQuery += "       "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SZB.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZB.ZB_FILIAL  = '"+xFilial("SZB")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery += "   AND SZB.ZB_CLIENTE = SA1.A1_COD "
	_sQuery += "   AND SZB.ZB_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SZB.ZB_CODIGO  BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	_sQuery += "   AND SZB.ZB_DATA    BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
	_sQuery += "   AND SA1.A1_VEND    BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' "
	If mv_par11 == 1
		_sQuery += "   AND SZB.ZB_SITUA = '01' "
	ElseIf mv_par11 == 2
		_sQuery += "   AND SZB.ZB_SITUA = '02' "
	Endif		
	_sQuery += "   AND SZB.ZB_MOTIND  <> '006' "
	_sQuery += "  ORDER BY DOC_SAIDA,SZB.ZB_CODIGO"
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), cTmpAlias, .F., .T.)
	TCSetField (cTmpAlias, "ZB_DATA",  "D")
	
	
	
	Do While !(cTmpAlias)->(Eof())
	
		_cDocSaida :=  (cTmpAlias)->DOC_SAIDA //U_DocSaida((cTmpAlias)->ZB_CLIENTE,(cTmpAlias)->ZB_LOJA,  mv_par06,mv_par07)
		_lSitua := .F.
		If mv_par11 == 1 .and. (cTmpAlias)->ZB_SITUA == '01'
			_lSitua := .T.
		ElseIf mv_par11 == 2 .and.  (cTmpAlias)->ZB_SITUA == '02'
			_lSitua := .T.
		ElseIf mv_par11 == 3
			_lSitua := .T. 
		Endif
		
		if mv_par10 == 1 .or. (!Empty(_cDocSaida) .and. mv_par10 == 2 .and. _lSitua)
			for _ix:=1 to mv_par05
				
				_cCliente := ZB_CLIENTE
				_cLojClie := ZB_LOJA
				_cAtivoFx := ZB_AFIXO
				
				incproc()
				
				If li>=60
					li := 01
					
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
					//li++
					
					if _ix == 1
						@ li, 028 PSAY " 1a.  V I A   P R O D U T O " + space(10) + "Data: "+dtoc((cTmpAlias)->ZB_DATA)
					endif
					if _ix == 2
						@ li, 028 PSAY " 1a.  V I A   C L I E N T E " + space(10) + "Data: "+dtoc((cTmpAlias)->ZB_DATA)
					endif
					if _ix == 3
						@ li, 028 PSAY " 1a.  V I A   V E N D E D O R " + space(10) + "Data: "+dtoc((cTmpAlias)->ZB_DATA)
					endif
					li:=li+2
					@ li, 020 PSAY "INDENIZACAO DE MERCADORIAS" + space(04) +;
						"N. "+(cTmpAlias)->ZB_CODIGO + space(05) +;
						"N.LACRE "+ALLTRIM((cTmpAlias)->ZB_LOTE)
					li:=li+2
				EndIf
				
				@ li, 010 PSAY "----------------------------------------------------------------------------------------"
				li:=li+1
				@ li, 010 PSAY "DIWIBOM DISTRIBUIDORA DE PRODUTOS ALIMENTICIOS LTDA - FONE(54)3218.3300/FAX(054)32183318"
				li:=li+1
				@ li, 010 PSAY "----------------------------------------------------------------------------------------"
				li:=li+2
				@ li, 001 PSAY "Fantasia: "+(cTmpAlias)->A1_NREDUZ
				li:=li+1
				@ li, 001 PSAY " Cliente: "+(cTmpAlias)->A1_NOME
				@ li, 060 PSAY "     Codigo: "+(cTmpAlias)->ZB_CLIENTE+"-"+(cTmpAlias)->ZB_LOJA
				li:=li+1
				@ li, 001 PSAY "Endereco: "+(cTmpAlias)->A1_END
				li:=li+1
				@ li, 001 PSAY "  Bairro: "+(cTmpAlias)->A1_BAIRRO
				@ li, 060 PSAY "        CEP: "+(cTmpAlias)->A1_CEP
				li:=li+1
				@ li, 001 PSAY "  Cidade: "+(cTmpAlias)->A1_MUN
				@ li, 060 PSAY "         UF: "+(cTmpAlias)->A1_EST
				li:=li+1
				@ li, 001 PSAY "  Fone 1: "+(cTmpAlias)->A1_TEL
				@ li, 060 PSAY "     Fone 2: "+(cTmpAlias)->A1_TEL1
				li:=li+1
				@ li, 001 PSAY "Vendedor: "+(cTmpAlias)->A1_VEND
				@ li, 060 PSAY "  Potencial: "+(cTmpAlias)->A1_KNVPOTE //A1_POTENCI
				li:=li+1
				
				_nTotInd := U_TotIndeni((cTmpAlias)->ZB_CLIENTE)
				_nVlrInd := U_VlrIndeni((cTmpAlias)->ZB_CLIENTE)
				
				@ li, 001 PSAY "Nº Inden: " + transform(_nTotInd, "999")
				@ li, 060 PSAY "Valor total: " + transform(_nVlrInd, "9,999,999.99")
				li:=li+1
				
				If !Empty((cTmpAlias)->ZB_MOTIND)
					@ li, 001 PSAY "Motivo  : " + (cTmpAlias)->ZB_MOTIND + " - " +;
						AllTrim(fBuscaCpo("SZ4",1,xFilial("SZ4")+(cTmpAlias)->ZB_MOTIND,"Z4_DESCRI"))
					li:=li+1
				Endif
				
				@ li, 001 PSAY "Observacoes"
				li:=li+1
				@ li, 001 PSAY (cTmpAlias)->ZB_OBSERV
				li:=li+1
				
				@ li, 001 PSAY "Conservadora: "+ AllTrim((cTmpAlias)->ZB_AFIXO) + " - " +;
					AllTrim(fBuscaCpo("ST9",1,xFilial("ST9")+(cTmpAlias)->ZB_AFIXO,"T9_NOME"))
				li := li + 2
				
				@ li, 010 PSAY "-----------------------------------------------------------------------------------------------------------------"
				li := li + 1
				@ li, 010 PSAY " PRODUTO   DESCRICAO                         QUANT       UNITARIO           TOTAL   MOTIVO                       "
				li := li + 1
				@ li, 010 PSAY  "-----------------------------------------------------------------------------------------------------------------"
				li := li + 1
				
				
				_nTotZBInd := 0
				_nTotQtdZBInd := 0
				
				_aAreaSZC := GetArea()
				DbSelectarea("SZC")
				DbSetorder(1)
				DbSeek(xFilial("SZC")+(cTmpAlias)->ZB_CODIGO)
				Do While !eof() .and. xFilial("SZC") == SZC->ZC_FILIAL .And. (cTmpAlias)->ZB_CODIGO == SZC->ZC_CODIGO
					
						
					If li>=60
						li := 01
						cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
					Endif
					
					_nPercMot := fBuscaCpo("SZ4",1,xFilial("SZ4")+SZC->ZC_MOTIND,"Z4_PERC")//percentual de indenização
					if _nPercMot = 0
						_nPercMot := 100
					Endif
					
					@ li, 011 PSAY ALLTRIM(SZC->ZC_PRODUTO)
					@ li, 021 PSAY LEFT(SZC->ZC_DESCRI,26)
					@ li, 050 PSAY SZC->ZC_QUANT    Picture "@E 999,999.99"
					@ li, 065 PSAY SZC->ZC_VLRUNI   Picture "@E 999,999.99"
					//@ li, 081 PSAY (SZC->ZC_TOTAL * (_nPercMot /100 ))     Picture "@E 999,999.99"
					@ li, 081 PSAY SZC->ZC_TOTAL   Picture "@E 999,999.99"
					@ li, 095 PSAY SZC->ZC_MOTIND +"-"+ AllTrim(fBuscaCpo("SZ4",1,xFilial("SZ4")+SZC->ZC_MOTIND,"Z4_DESCRI"))
					
					_nTotQtdZBInd += SZC->ZC_QUANT
					_nTotZBInd += SZC->ZC_TOTAL 
					
					li := li + 1
					
					DbSelectArea("SZC")
					DbSkip()
				EndDo
				RestArea(_aAreaSZC)
				

				li := li + 1
				@ li, 020 PSAY "Totais ---->"
				//@ li, 081 PSAY (cTmpAlias)->ZB_TOTAL Picture "@E 999,999.99"
				@ li, 050 PSAY _nTotQtdZBInd Picture "@E 999,999.99"

				//li := li + 1
				//@ li, 035 PSAY "Valor total a indenizar ---->"
				//@ li, 081 PSAY (cTmpAlias)->ZB_TOTAL Picture "@E 999,999.99"
				@ li, 081 PSAY _nTotZBInd Picture "@E 999,999.99"
				
				li := li + 3
				@ li, 020 PSAY "Numero da nota fiscal  ----->"
				@ li, 050 PSAY (cTmpAlias)->ZB_NOTA
				li := li + 4
				
				@ li, 005 PSAY "______________________                   ______________________                    ________________________"
				li := li + 1
				@ li, 005 PSAY "       Cliente                                  Logística                                Coord. Vendas     "
				li := li + 3
				@ li, 005 PSAY "______________________                   ______________________                    ________________________"
				li := li + 1
				@ li, 005 PSAY "    Gerente Vendas                            Gerente Geral                                Financeiro      "
				
				li := 80
				
			next _ix
		
			
			SZB->(DbSetOrder(1))
			SZB->(DBGOTOP())
			If SZB->(DbSeek(xFilial('SZB')+(cTmpAlias)->ZB_CODIGO))
				if Empty(SZB->ZB_SITUA) .or. SZB->ZB_SITUA <= "02"
					RecLock('SZB',.F.)
					//SZB->ZB_SITUA := "2"
					SZB->ZB_SITUA := "02"
					SZB->(MsUnlock())
					
					U_AltSituaInd(SZB->ZB_CODIGO, SZB->ZB_SITUA )
				else
					//não é primeira reimpresao e não deve mudar de status
				endif
			Endif
		Endif
		
		(cTmpAlias)->(DbSkip())
		
	enddo
	
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)
	
	If ( aReturn[5]==1 )
		Set Print to
		dbCommitall()
		ourspool(wnrel)
	EndIf
	
	MS_FLUSH()
	
	//if MsgYesNo("Deseja imprmir lista para conferencia de indenizações?", "Indenizações")
	//	U_DV_INDE2()
	//Endif
	
Return




User Function DV_INDE2()
	
	
	cPerg :=Padr("DV_IND",Len(SX1->X1_GRUPO))
	//cPerg :=Padr("DV_INDE2",Len(SX1->X1_GRUPO))
	_ValidPerg()
	pergunte(cPerg,.F.)
	
	
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametro         ³
	//³ mv_par01              Codigo de             ³
	//³ mv_par02              Codigo ate            ³
	//³ mv_par03              Data de               ³
	//³ mv_par04              Data ate              ³
	//³ mv_par05              Numero de vias        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cString  := "SZB"
	cDesc1   := OemToAnsi("Este programa tem como objetivo, imprimir as indenizacoes")
	cDesc2   := OemToAnsi("importadas do palm ou manuais")
	cDesc3   := ""
	Tamanho  := "M"
	aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
	nomeprog := "DV_INDE2"
	wnrel    := nomeprog
	aLinha   := {}
	nLastKey := 0
	titulo   := "Indenizacoes"
	cCancel  := "***** CANCELADO PELO OPERADOR *****"
	aOrd     := {"Por Codigo"}
	
	//SetPrint(cString,wnrel   ,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,.F.,.F.,Tamanho,,.F.)
	//SetPrint(cString,NomeProg,""   ,@titulo,""    , ""   , ""   ,.F.,.F.,.F.,Tamanho,,.F.)
	SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.)
	
	If nLastKey == 27
		Set Filter To
		Return
	Endif
	
	SetDefault(aReturn,cString)
	
	If nLastKey == 27
		Set Filter To
		Return
	Endif
	
	//Impressao do relatorio
	RptStatus({|| RptDet2() })
	
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao relatorio                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function RptDet2()
	
	Local _aArea    := GetArea()
	Local _aAreaSZC := {}
	Local cTmpAlias := ""
	Local _sQuery   := ""
	
	li       := 80
	m_pag    := 01
	//          1  		  2			3		  4		  5			6	        7		  8			9		  0	        1		  2			3	      4         5         6
	//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234
	cabec1 := " Cd.Indeni  Cliente     Nome Cliente                       Vendedor   Valor Indeni. Nota Fiscal   Envio     Retorno     Assinatura
	cabec2 := ""
	
	cTmpAlias := GetNextAlias()
	_sQuery := ""
	_sQuery := "SELECT SZB.ZB_CODIGO, "
	_sQuery += "       SZB.ZB_CLIENTE, "
	_sQuery += "       SZB.ZB_LOJA, "
	_sQuery += "       SZB.ZB_AFIXO, "
	_sQuery += "       SZB.ZB_DATA, "
	_sQuery += "       SZB.ZB_LOTE, "
	_sQuery += "       SZB.ZB_MOTIND, "
	_sQuery += "       SZB.ZB_TOTAL, "
	_sQuery += "       SZB.ZB_SALDO, "
	_sQuery += "       SZB.ZB_NOTA, "
	_sQuery += "       SZB.ZB_OBSERV, "
	_sQuery += "       SZB.ZB_SITUA, "
	_sQuery += "       SA1.A1_COD, "
	_sQuery += "       SA1.A1_NREDUZ, "
	_sQuery += "       SA1.A1_NOME, "
	_sQuery += "       SA1.A1_END, "
	_sQuery += "       SA1.A1_BAIRRO, "
	_sQuery += "       SA1.A1_CEP, "
	_sQuery += "       SA1.A1_MUN, "
	_sQuery += "       SA1.A1_EST, "
	_sQuery += "       SA1.A1_TEL, "
	_sQuery += "       SA1.A1_TEL1, "
	_sQuery += "       SA1.A1_TEL2, "
	_sQuery += "       SA1.A1_VEND, "
	
	_sQuery += "       ISNULL((SELECT TOP 1 F2_DOC "
	_sQuery += "   FROM "+RetSqlName("SF2")+" SF2 , "+ RetSqlName("SD2")+" SD2"
	_sQuery += "  WHERE SF2.D_E_L_E_T_ = '' "
	_sQuery += "  AND SD2.D_E_L_E_T_ = '' " 
	_sQuery += "  AND SF2.F2_FILIAL  = '"+xFilial("SF2")+"' "
	_sQuery += "  AND SF2.F2_CLIENTE = SA1.A1_COD  "
	_sQuery += "  AND SF2.F2_LOJA = SA1.A1_LOJA "
	_sQuery += "  AND SD2.D2_DOC = SF2.F2_DOC " 
	_sQuery += "  AND SD2.D2_SERIE = SF2.F2_SERIE "	
	_sQuery += "  AND SD2.D2_CLIENTE = SF2.F2_CLIENTE "
	_sQuery += "  AND SD2.D2_LOJA = SF2.F2_LOJA "
	_sQuery += "  AND SD2.D2_CF IN ('5202','5405','5102','5922','5910') " //apenas venda e remessa
	_sQuery += "  AND SF2.F2_EMISSAO BETWEEN '"+DTOS(mv_par06)+"' AND '"+DTOS(mv_par07)+"'"
	_sQuery += "  Order by F2_DOC DESC),'')  As DOC_SAIDA
	
	_sQuery += "  FROM "+RetSqlName("SZB")+" SZB, "
	_sQuery += "       "+RetSqlName("SA1")+" SA1 "
	_sQuery += " WHERE SZB.D_E_L_E_T_ = '' "
	_sQuery += "   AND SA1.D_E_L_E_T_ = '' "
	_sQuery += "   AND SZB.ZB_FILIAL  = '"+xFilial("SZB")+"' "
	_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
	_sQuery += "   AND SZB.ZB_CLIENTE = SA1.A1_COD "
	_sQuery += "   AND SZB.ZB_LOJA    = SA1.A1_LOJA "
	_sQuery += "   AND SZB.ZB_CODIGO  BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	_sQuery += "   AND SZB.ZB_DATA    BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
	_sQuery += "   AND SA1.A1_VEND    BETWEEN '"+mv_par08+"' AND '"+mv_par09+"' "
	If mv_par11 == 1
	_sQuery += "   AND SZB.ZB_SITUA = '01' "
	ElseIf mv_par11 == 2
		_sQuery += "   AND SZB.ZB_SITUA = '02' "
	Endif		
	_sQuery += "   AND SZB.ZB_MOTIND  <> '006' "
	
	//_sQuery += " ORDER BY SZB.ZB_CODIGO"
	_sQuery += " ORDER BY SA1.A1_VEND, DOC_SAIDA, SZB.ZB_CODIGO"
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), cTmpAlias, .F., .T.)
	TCSetField (cTmpAlias, "ZB_DATA",  "D")
	
	
	for _ix:=1 to mv_par05
		
		_cCliente := ZB_CLIENTE
		_cLojClie := ZB_LOJA
		_cAtivoFx := ZB_AFIXO
		_cVend    := A1_VEND
		
		If li>=60
			li := 01
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
			li:=li+2
		EndIf
		
		(cTmpAlias)->(DBGoTop())
		_cVend :=""
		
		/*_cVend :=(cTmpAlias)->A1_VEND
		@ li, 002 PSAY "ROTA : " + (cTmpAlias)->A1_VEND*/
		li:= li+3
		_lPrimeira := .T.  //para não gerar folha em branco no primeira pagina
		Do While !(cTmpAlias)->(Eof())
			
			
			incproc()
			
			If li>=60
				li := 01
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
				li++
			EndIf
			
			_cDocSaida := (cTmpAlias)->DOC_SAIDA //U_DocSaida((cTmpAlias)->ZB_CLIENTE,(cTmpAlias)->ZB_LOJA,  mv_par06,mv_par07)
			
			_lSitua := .F.
			If mv_par11 == 1 .and. (cTmpAlias)->ZB_SITUA == '01'
				_lSitua := .T.
			ElseIf mv_par11 == 2 .and.  (cTmpAlias)->ZB_SITUA == '02'
				_lSitua := .T.
			ElseIf mv_par11 == 3
				_lSitua := .T. 
			Endif
			
			_aTemp := STRTOKARR(_cDocSaida," ")
			
			//if mv_par10 == 1 .or. (!Empty(_cDocSaida) .and. mv_par10 == 2)
			if mv_par10 == 1 .or. (!Empty(_cDocSaida) .and. mv_par10 == 2 .and. _lSitua)
				
				If (cTmpAlias)->A1_VEND <> _cVend
					If _ix == 1 .and. !_lPrimeira  // apenas na primeira via pula pagina por vendedor
						cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
					Endif
					
					_lPrimeira := .F.
					@ li, 002 PSAY "ROTA : " + (cTmpAlias)->A1_VEND
					li:= li+3
				Endif
				
				@ li, 002 PSAY (cTmpAlias)->ZB_CODIGO
				@ li, 011 PSAY (cTmpAlias)->ZB_CLIENTE+"-"+(cTmpAlias)->ZB_LOJA
				@ li, 022 PSAY (cTmpAlias)->A1_NOME
				@ li, 062 PSAY (cTmpAlias)->A1_VEND
				@ li, 068 PSAY transform((cTmpAlias)->ZB_TOTAL, "9,999,999.99")
				
				if Len(_aTemp) > 0
					@ li, 085 PSAY _aTemp[1] //U_DocSaida((cTmpAlias)->ZB_CLIENTE,(cTmpAlias)->ZB_LOJA, _dDataIni, _dDataFin)
				Endif
				
				@ li, 098 PSAY "_______   ________      __________"
				
				if Len(_aTemp) > 1
					li++
					For nx := 2 to len(_aTemp)
						@ li, 085 PSAY _aTemp[nx]
						Li++
					next
				Endif
				
				li++
				li++
				
				_cVend := (cTmpAlias)->A1_VEND						
			Endif
			
			
			(cTmpAlias)->(DbSkip())
			
		enddo
		
		li := 80
		
	next _ix
	
	
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)
	
	If ( aReturn[5]==1 )
		Set Print to
		dbCommitall()
		ourspool(wnrel)
	EndIf
	
	MS_FLUSH()
	
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DV_INDE   ºAutor  ³Microsiga           º Data ³  03/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o numero de itens da indenizacao                    º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function TotIndeni(_cCodCli)
	
	Local _nTotInd := 0
	Local _aArea    := GetArea()
	Local _sQuery   := ""
	Local cTmpAlias := ""
	
	cTmpAlias := GetNextAlias()
	_sQuery := ""
	_sQuery := " SELECT COUNT(SZD.ZD_VALOR) AS TOTAL "
	_sQuery += "   FROM "+RetSqlName("SZD")+" SZD "
	_sQuery += "  WHERE SZD.D_E_L_E_T_ = '' "
	_sQuery += "    AND SZD.ZD_FILIAL  = '"+xFilial("SZD")+"' "
	_sQuery += "    AND SZD.ZD_CLIENTE = '"+_cCodCli+"' "
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), cTmpAlias, .F., .T.)
	If !(cTmpAlias)->(eof())
		_nTotind := (cTmpAlias)->TOTAL
	EndIf
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)
	
return(_nTotind)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DV_INDE   ºAutor  ³Microsiga           º Data ³  03/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que calcula e retorna o total da indenizacao posicio-º±±
±±º          ³nada na funcao RptDetail                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function VlrIndeni(_cCodCli)
	
	Local _nVlrInd  := 0
	Local _aArea    := GetArea()
	Local _sQuery   := ""
	Local cTmpAlias := ""
	
	cTmpAlias := GetNextAlias()
	_sQuery := ""
	_sQuery := " SELECT SUM(SZD.ZD_VALOR) AS VALOR "
	_sQuery += "   FROM "+RetSqlName("SZD")+" SZD "
	_sQuery += "  WHERE SZD.D_E_L_E_T_ = '' "
	_sQuery += "    AND SZD.ZD_FILIAL  = '"+xFilial("SZD")+"' "
	_sQuery += "    AND SZD.ZD_CLIENTE = '"+_cCodCli+"' "
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), cTmpAlias, .F., .T.)
	If !(cTmpAlias)->(eof())
		_nVlrInd := (cTmpAlias)->VALOR
	EndIf
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)
	
return(_nVlrind)



User Function DocSaida(_cCliente,_cLoja, _dEmissaoDe, _dEmissaoAte)
	
	Local _cNotas  := ""
	Local _aArea    := GetArea()
	Local _sQuery   := ""
	Local cTmpAlias := ""
	
	cTmpAlias := GetNextAlias()
	_sQuery := ""
	_sQuery := " SELECT TOP 1 DISTINCT F2_DOC "
	_sQuery += "   FROM "+RetSqlName("SF2")+" SF2 , "+ RetSqlName("SD2")+" SD2"
	_sQuery += "  WHERE SF2.D_E_L_E_T_ = '' "
	_sQuery += "  AND SD2.D_E_L_E_T_ = '' " 
	_sQuery += "  AND SF2.F2_FILIAL  = '"+xFilial("SF2")+"' "
	_sQuery += "  AND SF2.F2_CLIENTE = '"+_cCliente+"' "
	_sQuery += "  AND SF2.F2_LOJA = '"+_cLoja+"' "
	_sQuery += "  AND SD2.D2_DOC = SF2.F2_DOC " 
	_sQuery += "  AND SD2.D2_SERIE = SF2.F2_SERIE "
	_sQuery += "  AND SD2.D2_CLIENTE = SF2.F2_CLIENTE "
	_sQuery += "  AND SD2.D2_LOJA = SF2.F2_LOJA "
	_sQuery += "  AND SD2.D2_CF IN ('5202','5405','5102','5922','5910') " //apenas venda e remessa
	_sQuery += "  AND SF2.F2_EMISSAO BETWEEN '"+DTOS(_dEmissaoDe)+"' AND '"+DTOS(_dEmissaoAte)+"'"
	_sQuery += "  Order by F2_DOC DESC'"
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), cTmpAlias, .F., .T.)
	If !(cTmpAlias)->(eof())
		While !(cTmpAlias)->(eof())
			_cNotas += (cTmpAlias)->F2_DOC +" "
			(cTmpAlias)->(DBSkip())
		Enddo
		
	EndIf
	(cTmpAlias)->(DbCloseArea())
	RestArea(_aArea)
Return _cNotas



User Function AltSituaInd(_cCodigo, _cStatus)
	
	Local _sUserName:= ""
	
	psworder (1)  // Ordena arquivo de senhas por ID do usuario
	PswSeek(__cUserID)  // Pesquisa usuario corrente
	_sUserName := PswRet(1) [1, 2]
	
	DBSelectArea("ZZK")
	Reclock("ZZK",.T.)
	
	ZZK->ZZK_FILIAL  := xFilial("ZZK")
	ZZK->ZZK_CODIGO  := _cCodigo
	ZZK->ZZK_STATUS  := _cStatus
	ZZK->ZZK_DATA    := Date()
	ZZK->ZZK_HORA    := Time()
	ZZK->ZZK_USUARI  := __cUserID
	ZZK->ZZK_NOMUSR  := _sUserName
	
	ZZK->(Msunlock())
	
	
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()
	
	local _aArea  := GetArea ()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0
	
	_aRegs = {}
	
	//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Codigo de                    ?", "",    "",	  "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",   "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
	AADD(_aRegs,{cPerg, "02", "Codigo ate                   ?", "",	 "",	  "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",   "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",   "", ""})
	AADD(_aRegs,{cPerg, "03", "Data de                      ?", "",	 "", 	  "mv_ch3", "D", 08, 0,  0,     "G", "",   "mv_par03", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
	AADD(_aRegs,{cPerg, "04", "Data ate                     ?", "",	 "",	  "mv_ch4", "D", 08, 0,  0,     "G", "",   "mv_par04", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
	AADD(_aRegs,{cPerg, "05", "Numero de vias               ?", "",	 "",	  "mv_ch5", "N", 02, 0,  0,     "G", "",   "mv_par05", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
	AADD(_aRegs,{cPerg, "06", "Emissao NF de                ?", "",	 "",	  "mv_ch6", "D", 08, 0,  0,     "G", "",   "mv_par06", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
	AADD(_aRegs,{cPerg, "07", "Emissao NF ate               ?", "",	 "",	  "mv_ch7", "D", 08, 0,  0,     "G", "",   "mv_par07", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
	AADD(_aRegs,{cPerg, "08", "Vendedor  de                 ?", "",	 "",	  "mv_ch8", "C", 06, 0,  0,     "G", "",   "mv_par08", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
	AADD(_aRegs,{cPerg, "09", "Vendedor ate                 ?", "",	 "",	  "mv_ch9", "C", 06, 0,  0,     "G", "",   "mv_par09", "",				"",			  "",			    "",	 "",	 "",			   "",			  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
	AADD(_aRegs,{cPerg, "10", "Apenas com Notas             ?", "",	 "",	  "mv_cha", "N", 01, 0,  1,     "C", "",   "mv_par10", "Todos"            ,			  "",	            "",	 "",	 "", "Somente com NF",		  "",			  	 "",	 "",	 "",              "",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
	AADD(_aRegs,{cPerg, "11", "Imprimir Somente             ?", "",	 "",	  "mv_chb", "N", 01, 0,  1,     "C", "",   "mv_par11", "Aguard. Impressao",			  "",	            "",	 "",	 "", "Recolhe/Confe.",		  "",			  	 "",	 "",	 "", "Todas",              "",              "",	 "",	 "",              "",              "",              "",	 "",	 "",	    "",	    "",	    "",	 "", ""})
		
	
	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg + _aRegs [_i, 2])
			RecLock ("SX1", .T.)
		else
			RecLock ("SX1", .F.)
		endif
		For _j := 1 to FCount ()
			
			// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
				FieldPut (_j, _aRegs [_i, _j])
			Endif
		Next
		MsUnlock()
		
	Next
	
	// Deleta do SX1 as perguntas que nao constam em _aRegs
	DbSeek (cPerg, .T.)
	Do while ! eof () .and. x1_grupo == cPerg
		if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			reclock ("SX1", .F.)
			dbdelete ()
			msunlock ()
		EndIf
		DbSkip()
	EndDo
	
	restarea(_aArea)
	
Return



