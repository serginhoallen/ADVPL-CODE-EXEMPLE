#Include "protheus.ch"
#Include "font.ch"
#Include "colors.ch"

User Function IPS065()

	Private cCadastro := "Aplicar Teste Demissional"
	
	Private aRotina := { { "Pesquisar"     , "AxPesqui"      , 0, 1 } ,;
			             { "Visualizar"    , "AxVisual"      , 0, 2 } ,;
			             { "Prova Funcion.", "U_IP065Aciona" , 0, 3 } ,;
			             { "Prova Chefia"  , "U_IP065Aciona" , 0, 4 } ,;
			             { "Legenda"       , "U_IPS67Leg"    , 0, 5 } }

	Private cDelFunc := ".T."

	dbSelectArea("ZZG")
	dbSetOrder(1)
	
	mBrowse( 6,1,22,75,"ZZG",,,,,,U_IPS67Leg())

Return Nil

/* Mostra a tela de execucao do teste */
User Function IP065Aciona( cAlias, nReg, nOpcx )

	Local oDlg, oLbx, oFont, oBtn1, oBtn2, oGroup, oGroup1
	Local aMSG		:= Array(4)
	Local cMsg		:= AllTrim( Iif( nOpcx == 3, ZZG->ZZG_OBSF, ZZG->ZZG_OBSC ) )
	Local dData 	:= dDataBase
	Local cNome		:= ""
	Local cVar		:= ""
	Local aRet		:= {}
	Local cArqTab	:= ""
	Local cArq2		:= ""
	Local nSavRec	:= 0
	Local nOrder 	:= IndexOrd()
	Local nx		:= 0
	Local nTipo		:= 0
	
	Private oBrw13, oOK, oNOK, oRadio , oScroll
	Private nListBox:= 0 
	Private nSeq	:= 0 
	Private nSeqAnt := 1
	Private aAltern := {}
	Private aListBox:= {}
	Private aFinal  := {}
	Private aRad	:= {}
	Private cMemo	:= "" 		
	Private cMatAva := AllTrim( Iif( nOpcx == 3, ZZG->ZZG_MAT, ZZG->ZZG_CHEFIA ) )
	Private cMat    := AllTrim( ZZG->ZZG_MAT )
	Private aCampos	:= {}
	Private cArq	:= ""	//Arquivo temporario TRB
	Private	nQtdQuest := 0
	
	
	oOk := LoadBitmap( GetResources(), "LBOK" )
	oNo := LoadBitmap( GetResources(), "LBNO" )
	
	For nX := 1 To MLCount( cMsg, 90 )
		If( nX > 4 )
			Exit
		EndIf	
		aMsg[ nX ]:= MemoLine( cMSG, 90, nX, , .T. )
	Next nX

	If( nOpcx == 3 )	// Realizada por Funcionario
		If( ZZG->ZZG_STATUS $ "1/3" )
			MsgAlert( "Este Funcionario ja executou este teste." )
			Return .F.
		EndIf
	Elseif( nOpcx == 4 )	// Realizada por Chefia
		If( ZZG->ZZG_STATUS $ "2/3" )
			MsgAlert( "Esta chefia ja executou este teste." )
			Return .F.
		EndIf
	EndIf
	
	dbSelectArea( "ZZH" )
	dbGoTop()
	If( Eof() .Or. BoF() )
		MsgAlert( "Nao existe nenhuma questao cadastrada." )
		Return .F.	
	EndIf
	
	nQtdQuest := 0
	dbSelectArea( "ZZH" )
	dbGoTop()
	While !EoF()
		If( ZZH->ZZH_ATIVO == "1" )
			nQtdQuest++
		EndIf
		ZZH->( dbSkip() )
	End
	
	
	// Monta o arquivo de trabalho para executar a Avaliacao
	aCampos := {}

	AADD( aCampos, { "TRB_SEQ"		, "C", 002, 0 } )	// Sequencia das questoes
	AADD( aCampos, { "TRB_QUEST"	, "C", 004, 0 } )	// Codigo da Questao
	AADD( aCampos, { "TRB_DQUEST"	, "M", 010, 0 } )	// Descricao da Questao
	AADD( aCampos, { "TRB_ALTERN"	, "C", 002, 0 } )	// Codigo da Alternativa
	AADD( aCampos, { "TRB_DALTER"	, "C", 250, 0 } )	// Descricao da Alternativa
	AADD( aCampos, { "TRB_MEMO"		, "M", 010, 0 } )	// Resposta dissertativa
	AADD( aCampos, { "TRB_TIPO"		, "C", 001, 0 } )	// Tipo de Objeto das Respostas
	AADD( aCampos, { "TRB_RESPOS"	, "N", 001, 0 } )	// Resposta 1= se nao marcou 2= se marcou 3= se for memo
	AADD( aCampos, { "TRB_QTDRSP"	, "N", 003, 0 } )	// Quantidade de Respostas

	cArq := CriaTrab( aCampos )
	dbUseArea( .T., , cArq, "TRB", .F., .F. )
//	IndRegua( "TRB", cArq, "TRB_SEQ")

	_cChave1 := Left( cArq, 7 ) + "A"
	_cChave2 := Left( cArq, 7 ) + "B"
	
	IndRegua( "TRB", _cChave1, "TRB_SEQ" )
	IndRegua( "TRB", _cChave2, "TRB_QUEST" )
	
	DbClearIndex( )
	
	DbSetIndex( _cChave1 + OrdBagExt() )
	DbSetIndex( _cChave2 + OrdBagExt() )	

	cNome := SubStr( Posicione( "SRA", 1, xFilial("SRA") + cMatAva, "RA_NOME" ), 1, 40 )
	//1- Descricao   2- Qtde Questoes 
	Aadd( aListbox, { "Teste Demissional", Alltrim( Str( nQtdQuest, 0 ) ) } )

	DEFINE FONT oFont 	NAME "Arial Negrito" SIZE 0,-11
	DEFINE MSDIALOG oDlg TITLE OemtoAnsi("Efetuar Avaliacao") From 6.6,0 To 26.6,80 OF oMainWnd
	
		@ 005,005 GROUP oGroup TO 95,300 LABEL "" OF oDlg PIXEL 
		oGroup:oFont:= oFont		
		@ 010,010 SAY OemToAnsi("Avaliado: ") SIZE 30,10 OF oDlg PIXEL FONT oFont
		@ 010,050 SAY Alltrim( cMat + " - " + cNome ) SIZE 200,10 OF oDlg PIXEL FONT oFont 
		
	   	@ 020,010 LISTBOX oLbx VAR cVar FIELDS HEADERS 	OemtoAnsi( "Avaliacao" ), OemtoAnsi( "Qtde Questoes" ) SIZE 200,60 OF oDlg PIXEL

	   	oLbx:SetArray( aListBox )
	   	oLbx:bLine := { || { aListBox[ oLbx:nAt, 1 ], aListBox[ oLbx:nAt, 2 ] } }
		
		@ 100,005 GROUP oGroup1 TO 140,300 LABEL OemtoAnsi(" Recados ") OF oDlg PIXEL
		oGroup1:oFont:= oFont
		
		@ 107,010 SAY OemtoAnsi( Alltrim( aMSG[ 1 ] ) ) SIZE 280, 7 OF oDlg PIXEL
		@ 114,010 SAY OemtoAnsi( Alltrim( aMSG[ 2 ] ) ) SIZE 280, 7 OF oDlg PIXEL
		@ 121,010 SAY OemtoAnsi( Alltrim( aMSG[ 3 ] ) ) SIZE 280, 7 OF oDlg PIXEL
		@ 128,010 SAY OemtoAnsi( Alltrim( aMSG[ 4 ] ) ) SIZE 280, 7 OF oDlg PIXEL
	
		@ 30,235	BUTTON oBTN1 PROMPT OemtoAnsi("CONFIRMAR");
				 	SIZE 50,15 OF oDlg PIXEL ACTION ( IPS065CAPA( nOpcx ), oDlg:End() );
					FONT oFont 
					
		@ 50,235	BUTTON oBTN2 PROMPT OemtoAnsi("CANCELAR");
				 	SIZE 50,15 OF oDlg PIXEL ACTION oDlg:End();
					FONT oFont
					
	ACTIVATE MSDIALOG oDlg
	
	RspDelTRB()
	
	DeleteObject( oOk )
	DeleteObject( oNo )
	    
Return 

/* Monta os dados para avaliacao */

Static Function IPS065Capa( nOpc )

	Local oDlgCapa, oBtn1
	Local nx	:= 0
	Local lRet	:= .F. 
	Local nTipo	:= 1     
	
	Private oMemo
	Private cPergMemo	:= ""
	Private aQuestoes   := {}
	               
	nTipo := nOpc

	nSeq    	:= 0
	nSeqAnt 	:= 1
	cPergMemo	:= ""
	aAltern		:={}
	Final		:={}
	aRad		:={}
	nRadio 		:= 0
	
	IPS065Preenche( nTipo )

	DEFINE FONT oFont 	NAME "Arial" SIZE 0,-11 BOLD
	DEFINE MSDIALOG oDlgCapa TITLE OemtoAnsi("Inicio da Avaliacao") From 10,35 To 20,73

		@ 07,11 	SAY OemtoAnsi("Avaliacao:  ") + Substr( aListBox[ 1 ][ 1 ], 1, 30 );
					OF oDlgCapa PIXEL FONT oFont COLOR CLR_BLUE
		@ 17,11  SAY OemtoAnsi("Qtde Questoes:  ") + aListBox[ 1 ][ 2 ];
					OF oDlgCapa PIXEL FONT oFont COLOR CLR_BLUE

		@ 45,40 BUTTON oBTN1 PROMPT OemtoAnsi("Clique Aqui para Iniciar"); 
			 		SIZE 75,20 OF oDlgCapa PIXEL ACTION ( lRet := .T., IPS065Teste(nOpc), oDlgCapa:End() );
					FONT oFont 
				
	ACTIVATE MSDIALOG oDlgCapa VALID lRet
		
	IPS065Final()

Return .T.

/* Preenche o arquivo temporario com as questoes e alternativas */
Static Function IPS065Preenche( nTipo )

	Local aSaveArea := GetArea()

	nSeq := 1
	
	dbSelectArea( "ZZH" )
	dbGoTop()
	While !Eof()
		If( ZZH->ZZH_ATIVO == "1" )
			dbSelectArea( "ZZI" )
			dbSetOrder( 1 )
					 
			If dbSeek( xFilial("ZZI") + ZZH->ZZH_QUEST )
		
				While !Eof() .And. xFilial("ZZI") + ZZH->ZZH_QUEST == ZZI->ZZI_FILIAL + ZZI->ZZI_QUEST	

					If ZZG->ZZG_STATUS == "4"
						aAdd (aQuestoes, { StrZero( nSeq, 2 ), ZZH->ZZH_QUEST, ZZH->ZZH_DESC, ZZI->ZZI_ALTERN, ZZI->ZZI_DESC, 1, ZZH->ZZH_TIPO, Nil ,ZZH->ZZH_QTDRSP } )
					Else
						RecLock( "TRB", .T. )
						Replace TRB_SEQ		With StrZero( nSeq, 2 )
						Replace TRB_QUEST 	With ZZH->ZZH_QUEST
						Replace TRB_DQUEST	With ZZH->ZZH_DESC
						Replace TRB_ALTERN 	With ZZI->ZZI_ALTERN
						Replace TRB_DALTER 	With ZZI->ZZI_DESC
						Replace TRB_RESPOS 	With 1
						Replace TRB_TIPO	With ZZH->ZZH_TIPO
						Replace TRB_QTDRSP	With ZZH->ZZH_QTDRSP
						MsUnlock()	       
					EndIf
											
					dbSelectArea( "ZZI" )
					dbSetOrder( 1 )
					ZZI->( dbSkip() )
				EndDo
				
			ElseIf ZZH->ZZH_TIPO == "3"	//Nao tiver alternativa e tipo = Memo

				If ZZG->ZZG_STATUS == "4"
					aAdd (aQuestoes, { StrZero( nSeq, 2 ), ZZH->ZZH_QUEST, ZZH->ZZH_DESC, ZZI->ZZI_ALTERN, ZZI->ZZI_DESC, 1, ZZH->ZZH_TIPO, Space( 1 ),ZZH->ZZH_QTDRSP } )
				Else
					RecLock( "TRB", .T. )
					Replace TRB_SEQ		With StrZero( nSeq, 2 )
					Replace TRB_QUEST 	With ZZH->ZZH_QUEST
					Replace TRB_DQUEST	With ZZH->ZZH_DESC
					Replace TRB_ALTERN 	With ZZI->ZZI_ALTERN
					Replace TRB_DALTER 	With ZZI->ZZI_DESC
					Replace TRB_RESPOS 	With 1
					Replace TRB_TIPO	With ZZH->ZZH_TIPO
					Replace TRB_MEMO	With Space( 1 )
					Replace TRB_QTDRSP	With ZZH->ZZH_QTDRSP
					MsUnlock()
				EndIf

			EndIf
	    EndIf
		nSeq++	       
		dbSelectArea( "ZZH" )
		ZZH->( dbSkip() )
	EndDo

	DbSelectArea("ZZJ")
	DbSetOrder(4) // ZZJ_FILIAL + ZZJ_MAT + ZZJ_CHEFIA + ZZJ_CODQST + ZZJ_CODALT

	For nX := 1 to Len(aQuestoes)
	
		If dbSeek( xFilial("ZZJ") + ZZG->ZZG_MAT + ZZG->ZZG_CHEFIA + aQuestoes[nX][2] + aQuestoes[nX][4] )
		
			aQuestoes[nX][6] := Val(ZZJ->ZZJ_RESP)

			If aQuestoes[nX][8] <> Nil
				aQuestoes[nX][8] := ZZJ->ZZJ_MRESP
			EndIf
		
		EndIf

	Next nX

	For nX := 1 to Len(aQuestoes)
	
		RecLock( "TRB", .T. )
		Replace TRB_SEQ		With aQuestoes[nX][1]
		Replace TRB_QUEST 	With aQuestoes[nX][2]
		Replace TRB_DQUEST	With aQuestoes[nX][3]
		Replace TRB_ALTERN 	With aQuestoes[nX][4]
		Replace TRB_DALTER 	With aQuestoes[nX][5]
		Replace TRB_RESPOS 	With aQuestoes[nX][6]
		Replace TRB_TIPO	With aQuestoes[nX][7]
		If aQuestoes[nX][8] <> Nil
			Replace TRB_MEMO	With aQuestoes[nX][8]
		EndIf
		Replace TRB_QTDRSP	With aQuestoes[nX][9]
		MsUnlock()

	Next nX

    nSeq := 1
	IPS065Perg()
	
	RestArea( aSaveArea )

Return( .T. )

/* Controla a sequencia de perguntas do teste */
Static Function IPS065Perg()

	Local cSeq		:= StrZero( nSeq, 2 )
	Local aSaveArea := GetArea()
	
	dbSelectArea( "TRB" )
	dbSetOrder( 1 )
	If( dbSeek( cSeq ) )
		cPergMemo := TRB->TRB_DQUEST
	EndIf

	RestArea( aSaveArea )

Return( .T. )

/* Tela de finalizacao do teste */
Static Function IPS065Final()

	Local oFont, oDlg, oLbx, oBtn1
	Local cVar	:= ""
	Local i		:= ""
	Local lRet	:= .F.
	
	DEFINE FONT oFont 	NAME "Arial Negrito" SIZE 0,-11
	DEFINE MSDIALOG oDlg TITLE OemtoAnsi("Final da Avaliacao") From 6.6,0 To 26.6,80 OF oMainWnd
	
		@ 1.5,2 LISTBOX oLbx VAR cVar ;
				  FIELDS HEADERS 	OemtoAnsi("Avaliacao"),;
									OemtoAnsi("Qtde Questoes") SIZE 250,80
		oLbx:SetArray( aFinal )
		oLbx:bLine := { || { "Avaliacao Demissional", nQtdQuest } }
		
		@ 120,110 BUTTON oBtn1 PROMPT OemtoAnsi("Clique Aqui para Sair"); //
					 SIZE 75,20 OF oDlg PIXEL ACTION ( lRet := .T., oDlg:End() );
					 FONT oFont 
	
	ACTIVATE MSDIALOG oDlg VALID lRet

Return( .T. )

/* Abre a tela do teste */
Static Function IPS065Teste(nOpcx2)

	Local oSeq		, oDlgTeste	, oScrolMemo
	Local oCol		, oCol2
	Local oBtn1		, oBtn2		, oBtn3		, oBtn4   , oBtn5 
	Local oPerg01
	Local lRet		:= .F.
	Local cTitulo 	:= OemtoAnsi( aListBox[ 1 ][ 1 ] )
	Local bBlock
	
	DEFINE FONT oFont   NAME "Arial" SIZE 0,-11 BOLD
	DEFINE MSDIALOG oDlgTeste TITLE OemtoAnsi( cTitulo ) From 6.6,0 To 26.6,80 
	
		@ 05,10 GROUP oGroup TO 050,260 LABEL OemtoAnsi(" Pergunta ") OF oDlgTeste PIXEL COLOR CLR_BLACK
		oGroup:oFont:= oFont
	
		// Caixa de dialogo para Visualizacao da Pergunta (memo).
		@ 12,12 GET oPerg01 VAR cPergMemo MEMO SIZE 245,35 PIXEL OF oGroup NO MODIFY
		oPerg01:oFont 		:= oFont 
		oPerg01:bRClicked 	:= {||AllwaysTrue()}
	
		@ 05,275 GROUP oGroup TO 22,308 LABEL "" OF oDlgTeste PIXEL COLOR CLR_BLACK
		oGroup:oFont:= oFont
	
		@ 13,282 SAY oSeq	VAR Str( nSeq, 2 ) + OemtoAnsi(" de ") + Alltrim( aListBox[ 1 ][ 2 ] ) SIZE 25,7 OF oDlgTeste PIXEL FONT oFont COLOR CLR_BLUE
		
		//  Alternativas de Multipla escolha - Checkbox.
		oCol:= TcColumn():New("")	// 1a Coluna
		oCol:lNoLite	:= .T.
		oCol:bClrFore 	:= {|| CLR_BLUE}
		oCol:bClrBack 	:= {|| CLR_HGRAY}
		oCol:nWidth 	:= 5
		oCol:lBitmap 	:= .T.
	
		oBrw13	:= TSBrowse():New(65,12,245,080,oDlgTeste,,16,oFont,1)
		oBrw13:AddColumn(oCol)
		oBrw13:bLDblClick := {|| IPS065Clique()} 
		
		oCol2:= TcColumn():New("")	// 2a Coluna
		oCol2:lNoLite 	:= .T.
		oCol2:bClrFore 	:= {|| CLR_BLUE}
		oCol2:bClrBack 	:= {|| CLR_HGRAY}
		oCol2:nWidth 	:= 50
	
		oBrw13:AddColumn(oCol2)
		oBrw13:SetArray(aAltern)
		oBrw13:Hide()
	
		@ 55,10 GROUP oGroup TO 150,260 LABEL OemtoAnsi(" Resposta ") OF oDlgTeste PIXEL COLOR CLR_BLACK
		oGroup:oFont:= oFont
	
		//	Botoes.
		@ 110,550 	BTNBMP oBtn1 NAME "AVANCAR"   SIZE 60,25;	//"Proximo"   
				  	ACTION (IPS065Grava(1),;
						  IPS065Perg(),;
						  IPSRefresh( oPerg01, oSeq ),;
						  IPS065Altern(cTitulo,oPerg01,oSeq,oBtn1, oBtn2, oBtn3, oBtn4, oBtn5));
						  OF oDlgTeste PIXEL
		oBtn1:cToolTip:= OemtoAnsi("Proxima questao")
			
		@ 150,550 	BTNBMP oBtn2 NAME "VOLTAR"   SIZE 60,25;	//"Anterior"
					ACTION (IPS065Grava(2),;
						  IPS065Perg(),;
						  IPSRefresh( oPerg01, oSeq ),;
						  IPS065Altern(cTitulo,oPerg01,oSeq,oBtn1, oBtn2, oBtn3, oBtn4, oBtn5));
						  OF oDlgTeste PIXEL
		oBtn2:cToolTip:= OemtoAnsi("Questao anterior")
			
		@ 190,550 	BTNBMP oBtn3 NAME "S4WB022N"   	SIZE 60,25;	//"Ir Para"
					ACTION (IPS065Grava(3),;
					     IPS065Go(),;
						 IPS065Perg(),;  
						 IPSRefresh( oPerg01, oSeq ),;
					  	 IPS065Altern(cTitulo,oPerg01,oSeq,oBtn1, oBtn2, oBtn3, oBtn4, oBtn5));
						 OF oDlgTeste PIXEL
		oBtn3:cToolTip := OemtoAnsi("Ir para uma questao")
	
		//Salva - Joao Mattos - 15/05/2008
		@ 230,550 	BTNBMP oBtn5 NAME "S4WB001N"   	SIZE 60,25;	//"Salva"
					ACTION ( IF( msgYesNo(OemtoAnsi("Voce deseja Salvar e Sair para posterior retorno a esta Avaliacao ?"), OemtoAnsi("Atencao")), ( IPS065Grava(3), GravaTeste(nOpcx2,1), lRet:= .T., oDlgTeste:End() ), ), ) OF oDlgTeste PIXEL 

		oBtn5:cToolTip := OemtoAnsi("Salva Avaliacao")

		@ 270,550 	BTNBMP oBtn4 NAME "S4WB060N"	SIZE 60,25;	//"Sair"
					ACTION IF( ValidObrig(cTitulo,oPerg01,oSeq,oBtn1, oBtn2, oBtn3, oBtn4, oBtn5), IF( msgYesNo(OemtoAnsi("Voce deseja realmente concluir esta Avaliacao ?"), OemtoAnsi("Atencao")), ( IPS065Grava(3), GravaTeste(nOpcx2,0), lRet:= .T., oDlgTeste:End() ), ), ) OF oDlgTeste PIXEL 
		oBtn4:cToolTip := OemtoAnsi("Concluir Avaliacao")
	
	ACTIVATE MSDIALOG oDlgTeste VALID lRet ON INIT ( IPS065Altern( cTitulo, oPerg01, oSeq, oBtn1, oBtn2, oBtn3, oBtn4, oBtn5 ) )

Return

/* Monta a alternativa selecionada */
Static Function IPS065Altern( clTitulo, oPerg01, oSeq, oBtn1, oBtn2, oBtn3, oBtn4, oBtn5)

	Local cSeq		:= StrZero( nSeq, 2 )
	Local aSaveArea := GetArea()
	Local nLinha 	:= nLinha2 := 1
	Local cTipoObj 	:= ""
	Local oDlg, oDlgMemo, Obt1
	
	Static cObjAnt  
	
	aAltern	:= {} 
	aRad	:= {}
	
	dbSelectArea("TRB")
	dbSetOrder(1)
	If dbSeek( cSeq )
		cObjAnt := Iif( cObjAnt == Nil, TRB->TRB_TIPO, cObjAnt )
		While !Eof() .And. cSeq == TRB->TRB_SEQ
			cTipoObj := TRB->TRB_TIPO   
				                    
			If( cTipoObj == "1" ) //Check
				If( TRB->TRB_RESPOS == 2 ) // Marcou
					Aadd( aAltern, { oOk, TRB->TRB_DALTERN } )
				ElseIf( TRB->TRB_RESPOS == 1 ) // Nao Marcou
					Aadd( aAltern, { oNO, TRB->TRB_DALTERN } )
				EndIf	
				
			ElseIf cTipoObj == "2" 	// Radio
				Aadd( aAltern, Alltrim( TRB->TRB_DALTERN ) )  
				Aadd( aRad, Iif( TRB->TRB_RESPOS == 2, 2, 1 ) )
									
			ElseIf cTipoObj == "3"	// Memo
				Aadd( aAltern, { oNO, TRB->TRB_MEMO } )
				cMemo := TRB->TRB_MEMO
			EndIf               
	
			// Determina o maior tamanho de linha para definir padrao para as alternativas.
			nLinha2 := 1 + ( Int( Len( Alltrim( TRB->TRB_DALTERN ) ) / 75 ) ) 
			If nLinha2 > nLinha
				nLinha := nLinha2
			EndIf
			
			dbSkip()
		EndDo	
	EndIf
	
	If cObjAnt == "1" 		// Objeto anterior = Check
		Iif( oBrw13:lVisible,oBrw13:Hide(), )
		
	ElseIf cObjAnt == "2"	// Objeto anterior = Radio
		Iif( oRadio != Nil, Iif( oRadio:lVisible, oRadio:Hide(), ), )
		Iif( oScroll != Nil, Iif( oScroll:lVisible, oScroll:Hide(), ), )
	
		If oRadio != Nil
			Release Objects oRadio                                    
		EndIf
		If oScroll != Nil
			Release Objects oScroll
		EndIf
	
	ElseIf cObjAnt == "3" 	// Objeto anterior = Memo
		Iif( oScroll != Nil, Iif( oScroll:lVisible, oScroll:Hide(), ), )
		
		If oScroll != Nil
			Release Objects oScroll
		EndIf
		
	EndIf              
	
	// Atualiza objetos atuais
	
	If cTipoObj == "1"	// Check
	
		oBrw13:SetArray( aAltern )
		oBrw13:nFreeze := 1   
		oBrw13:nLinhas := nLinha		 
		oBrw13:Show()
		oBrw13:Refresh()
	
	ElseIf cTipoObj == "2"	// Radio
	
		// O objeto oRadio esta sendo recriado a cada vez que e' exibido devido nao
		// atualizar o seu conteudo.
	
		// Scrollbox contendo Alternativas.
		@65,12 SCROLLBOX oScroll HORIZONTAL VERTICAL SIZE 080,245 OF oDlg BORDER
		oScroll:Show()     
		
		// Janela tipo Radio - 1 alternativa correta.
		nRadio 	:= Ascan(aRad, {|x| x == 2})
		bBlock 	:= { |x| If(ValType(x)=='U', nRadio , nRadio := x ) } 
	 	oRadio 	:= TRadMenu():New( 00, 00, aAltern, bBlock, oScroll,,,,,,,,1000,10)
		nRadio 	:= oRadio:nOption
		oRadio:oFont:= oFont
	    oRadio:Show()
		
	ElseIf cTipoObj == "3"	// Memo
	
		// Caixa de dialogo para Visualizacao (memo).
		@65,12 SCROLLBOX oScroll HORIZONTAL VERTICAL SIZE 080,245 OF oDlg BORDER
		oScroll:Show()     
	
		@ 01,01 GET oMemo VAR cMemo MEMO SIZE 240,75 PIXEL OF oScroll // NO MODIFY
		oMemo:oFont 	:= oFont 
		oMemo:bRClicked	:= {|| AllwaysTrue()}
	EndIf
	
	RestArea( aSaveArea )
	
	cObjAnt := cTipoObj

Return .T.

/* Grava no TRB a resposta selecionada e controla as perguntas */
Static Function IPS065Grava( nAnda )

	Local aSaveArea := GetArea()
	Local cSeq		:= StrZero( nSeq, 2 )
	Local nTipo		:= 0
	Local nCont		:= 0    
	
	If oMemo != Nil                        
		oMemo:lActive := .F.
		oMemo:lVisible:= .F.
	EndIf
	
	dbSelectArea("TRB")
	dbSetOrder(1)
	If dbSeek( cSeq )
		While !Eof() .And. cSeq == TRB->TRB_SEQ

			nCont++        
			
	        If( TRB->TRB_TIPO == "1" )
			    nTipo := Iif( aAltern[nCont][1] == oOk, 2, 1 )
	        ElseIf( TRB->TRB_TIPO == "2" .Or. TRB->TRB_TIPO == "4" )
	        	nTipo := Iif( nCont == nRadio, 2, 1 )
	        ElseIf( TRB->TRB_TIPO == "3" )
				nTipo := 3 
			EndIf	
	
			RecLock( "TRB", .F. )
				Replace TRB_RESPOS With nTipo	// Marcado   
				If( TRB->TRB_TIPO == "3" )
	 				Replace TRB->TRB_MEMO With cMemo
	 			EndIf
			MsUnlock()	
			dbSkip()
		EndDo
		nRadio := 0
	EndIf
	
	nSeqAnt := nSeq
	If( nAnda == 1 ) // Proximo
		nSeq++
		If( nSeq > Val( aListBox[ 1 ][ 2 ] ) )
			MsgAlert("Ultima questao")
			nSeq--
		EndIf
	ElseIf( nAnda == 2 ) // Anterior
		nSeq--
		If( nSeq <= 0 )
			MsgAlert("Primeira questao")
			nSeq++
		EndIf
	EndIf 
	
	RestArea( aSaveArea )

Return( .T. )

/* Faz o refresh dos objetos */
Static Function IPSRefresh( oPerg01, oSeq )
	oPerg01:Refresh()
	oSeq:Refresh()
Return .T.

/* Vai diretamente a uma pergunta */
Static Function IPS065Go()

	Local oDlgGo
	Local oFont
	Local cPergunta	:= Space( 03 )
	Local nOpca		:= 0
	Local lRet		:= .F.
	
	DEFINE FONT oFont 	NAME "Arial" SIZE 0,-11 BOLD
	DEFINE MSDIALOG oDlgGo TITLE "" From 10,20 To 17,55
	
		@ 15,20 SAY OemtoAnsi("Ir para: ")  	OF oDlgGo PIXEL FONT oFont COLOR CLR_BLUE
		@ 15,50 MSGET cPergunta PICTURE "999";
										VALID IPS065Ir( cPergunta );
										SIZE 20,10 OF oDlgGo PIXEL 
	
	   DEFINE SBUTTON FROM 10,95  TYPE 1 ACTION ( lRet := .T., nOpca := 1, oDlgGo:End() ) ENABLE OF oDlgGo	// Confirma
	   DEFINE SBUTTON FROM 26,95  TYPE 2 ACTION ( lRet := .T., oDlgGo:End() ) ENABLE OF oDlgGo			// Cancela
	
	ACTIVATE MSDIALOG oDlgGo VALID lRet
	
	If( nOpca == 1 ) //Confirma
		nSeq:= Val( cPergunta )
	EndIf

Return( .T. )

/* Verifica a pergunta digitada pelo usuario */
Static Function IPS065Ir( cPerg )
	Local _lRet := .T.
	If ( Val( cPerg ) <= 0 ) .Or. ( Val( cPerg ) > Val( aListBox[ 1 ][ 2 ] ) )
		MsgAlert("Pergunta esta vazio ou nao existe.")
		_lRet := .F.
	EndIf	
Return( _lRet )

/* Marca/desmarca alternativas */
Static Function IPS065Clique()  

	Local nQtResp 	:= 0
	Local cSeq		:= StrZero( nSeq, 2 )
	           
	dbSelectArea("TRB")
	dbSetOrder(1)
	dbSeek( cSeq )
	
	If( aAltern[ oBrw13:nAt ][ 1 ] == oOK )
		aAltern[ oBrw13:nAt ][ 1 ] := oNo
	Else     
		Aeval( aAltern,{ |x| If( x[ 1 ] == oOk, nQtResp++, ) } )                
		
		If( nQtResp >= TRB->TRB_QTDRSP )
			Aviso("Aviso","Ultrapassou o Numero maximo de Respostas",{"Ok"})
		Else
			aAltern[ oBrw13:nAt ][ 1 ] := oOk
		EndIf	
	EndIf
	
	oBrw13:Refresh()

Return( .T. )

/* Atualiza a base de dados com o resultado do teste */
// Atualiza os dados do curriculo com o teste feito pelo candidato
Static Function GravaTeste(nOpcx3,nSalva)

	DbSelectArea("ZZJ")
	DbSetOrder(4) // ZZJ_FILIAL + ZZJ_MAT + ZZJ_CHEFIA + ZZJ_CODQST + ZZJ_CODALT

	dbSelectArea("TRB")
	dbGotop()
	While !Eof()
		DbSelectArea("ZZJ")
		If DbSeek(xFilial("ZZJ") + ZZG->ZZG_MAT + ZZG->ZZG_CHEFIA + TRB->TRB_QUEST + TRB->TRB_ALTERN )
			RecLock( "ZZJ", .f. )
			Replace ZZJ_TIPOFC	With Iif( nOpcx3 == 3, "F", "C" )
			Replace ZZJ_RESP	With AllTrim( Str( TRB->TRB_RESPOS ) )
			If TRB->TRB_TIPO == "3"	// Campo Memo
				Replace ZZJ_MRESP With TRB->TRB_MEMO
			EndIf
			MsUnlock()
        Else
			RecLock( "ZZJ", .T. )
			Replace ZZJ_FILIAL 	With xFilial("ZZJ")
			Replace ZZJ_MAT	    With ZZG->ZZG_MAT
			Replace ZZJ_CHEFIA	With ZZG->ZZG_CHEFIA
			Replace ZZJ_TIPOFC	With Iif( nOpcx3 == 3, "F", "C" )
			Replace ZZJ_CODQST	With TRB->TRB_QUEST
			Replace ZZJ_TIPO	With TRB->TRB_TIPO
			Replace ZZJ_CODALT	With TRB->TRB_ALTERN
			Replace ZZJ_RESP	With AllTrim( Str( TRB->TRB_RESPOS ) )
			If TRB->TRB_TIPO == "3"	// Campo Memo
				Replace ZZJ_MRESP With TRB->TRB_MEMO
			EndIf
			MsUnlock()
		EndIf

		dbSelectArea("TRB")
		dbSkip()
	EndDo

	If nSalva == 0 // Confirmou a Avaliacao
		RecLock( "ZZG", .F. )
			If ZZG->ZZG_STATUS == "4" // Estava em Andamento
				ZZG->ZZG_STATUS := Iif( nOpcx3 == 3, "1", "2" )
			Else
				ZZG->ZZG_STATUS := Iif( ZZG->ZZG_STATUS $ "12", "3", Iif( nOpcx3 == 3, "1", "2" ) )
			EndIf
		MsUnlock()
	Else // Salvou - Em andamento
		RecLock( "ZZG", .F. )
			ZZG->ZZG_STATUS := "4"
		MsUnlock()
	EndIf	

Return( .T. )


Static Function ValidObrig(cTitulo,oPerg01,oSeq,oBtn1, oBtn2, oBtn3, oBtn4)

	Local _lRet := .T.
	Local _lResp := .F.
	
	dbSelectArea( "ZZH" )
	ZZH->( dbGotop() )
	While !ZZH->( Eof() ) .And. _lRet
	
		If( ZZH->ZZH_OBRIGA != '1' .Or. ZZH->ZZH_ATIVO == '2' )
			ZZH->( dbSkip() )
			Loop
		EndIf
	
		dbSelectArea( "TRB" )
		dbSetOrder( 2 )
		dbSeek( ZZH->ZZH_QUEST )
			
		While !TRB->( Eof() ) .And. ZZH->ZZH_QUEST == TRB->TRB_QUEST .And. !_lResp
			_lResp := TRB->TRB_RESPOS != 1
			TRB->( dbSkip() )
		End
		
		If( !_lResp ) // Obrigatorio em branco
			MsgAlert( "Questao Obrigatoria Nao Respondida!" )
			nSeq:= Val( ZZH->ZZH_QUEST )
			IPS065Perg();IPSRefresh( oPerg01, oSeq );IPS065Altern( cTitulo,oPerg01,oSeq,oBtn1, oBtn2, oBtn3, oBtn4 )
			_lRet := .F.
		Else
			_lResp := .F.
		EndIf

		ZZH->( dbSkip() )
	
	EndDo

Return( _lRet )