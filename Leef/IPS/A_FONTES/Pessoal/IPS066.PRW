#INCLUDE "PROTHEUS.CH"
#INCLUDE "FOLDER.CH"

/*
Programa para manutencao do cadastro de questoes da prova demissional.
*/

User Function IPS066()

	Local aArea			:= GetArea()
	Local aAreaZZH		:= ZZH->( GetArea() )
	Local aAreaZZI		:= ZZI->( GetArea() )
	Local cFiltraZZH	:= ""
	Local lSv__Acento	:= __lAcento

	Private aRotina := {;
							{ "Pesquisar" ,"AxPesqui"		, 0 , 1		}	,;
	                    	{ "Visualizar","U_IPS066Rot"	, 0 , 2		}	,;	
	                    	{ "Incluir"   ,"U_IPS066Rot"	, 0 , 3		}	,;	
	                    	{ "Alterar"   ,"U_IPS066Rot"	, 0 , 4, 20 }	,;	
	                    	{ "Legenda"   ,"U_IPS066LegBrw"	, 0 , 4		}	 ; 	
	                    }

	Private aIndexZZH	:= {}
	Private bFiltraBrw	:= { || NIL }
	Private cCadastro	:= OemToAnsi( "Questoes e Alternativas" )


	//	Aceita acentuacoes
	__lAcento := .T.

	//	Filtra o Arquivo de Questoes
	bFiltraBrw 	:= { || FilBrowse( "ZZH" , @aIndexZZH , @cFiltraZZH ) }
	Eval( bFiltraBrw )

	//	Endereca a funcao de BROWSE
	mBrowse( 6 , 1 , 22 , 75 , "ZZH" , NIL , NIL , NIL , NIL , NIL , IPS066MrkBrw() )
	
	//	Deleta o filtro utilizando a funcao FilBrowse
	EndFilBrw( "ZZH" , aIndexZZH )
	
	//	Restaura a Acentuacao
	__lAcento := lSv__Acento

	//	Restauro as areas
	RestArea( aAreaZZH )
	RestArea( aAreaZZI )
	RestArea( aArea )

Return( Nil )


/* Definicao da Legenda */
Static Function IPS066MrkBrw()

	Local aCoresBrw	:=	{	{ "ZZH->ZZH_ATIVO == '1'" , 'BR_VERDE'		}	,;
    	         			{ "ZZH->ZZH_ATIVO <> '1'" , 'BR_VERMELHO'	}	 }
Return( aCoresBrw )


/* Texto da legenda */
User Function IPS066LegBrw()

	BrwLegenda(	OemToAnsi( cCadastro )						,;
				OemToAnsi( "Legenda" )						,;
				{	{"BR_VERDE"		,OemToAnsi( "Questao Ativa"   )	},;
					{"BR_VERMELHO"	,OemToAnsi( "Questao Inativa" )	} } )
	
Return( .T. )


/*	Rotina de manutencao dos registros  */
User Function IPS066Rot( cAlias1, nReg, nOpcx )

	Local aAdvSize		:= {}
	Local aInfoAdvSize	:= {}
	Local aObjCoords	:= {}
	Local aObjSize		:= {}
	Local aPages		:= {}
	Local aTitles		:= {}
	Local aSaveArea 	:= GetArea()
	Local bCampo		:= { |nCPO| Field(nCPO) }
	Local bSet15		:= { || NIL }
	Local bSet24		:= { || NIL }
	Local lGetd 		:= .F.
	Local lOpcOk		:= .F.
	Local nControl		:= 0
	Local nI			:= 0
	Local nFCount		:= 0
	Local oDlgFolder	:= NIL
	Local oNome			:= NIL
	Local oFont			:= NIL
	Local oGetDados		:= NIL
	Local oEnchoice		:= NIL
	
	Private oFolder 
	Private cNome		:= ""
	Private aCols		:= {}
	Private aHeader 	:= {}
	Private nOpcao 		:= nOpcx
	
	Private nGetSX8Len := GetSX8Len()
	
	//	Deleta o filtro utilizando a funcao FilBrowse
	EndFilBrw( "ZZH", aIndexZZH )
	aIndexZZH := {}
	ZZH->( MsGoto( nReg ) )
	
	Begin Sequence
	
		//	Lock do Registro quanto Alteracao ou Exclusao
		IF ( ( nOpcX == 4 ) .or. ( nOpcx == 5 ) )
			IF !( SoftLock( "ZZH" ) )
				Break
			EndIF
		EndIF
		
		//	Configura‡Æo da Enchoice  - Folder 01
		DbSelectArea( "ZZH" )
		ZZH->( dbSetOrder(1) )
		nFCount := ZZH->( FCount() )
		For nI := 1 To nFCount
			M->&( Eval( bCampo, nI ) ) := ZZH->( FieldGet( nI ) )
			If ( nOpcao == 3 )		// inclusao
				If ( lInit := ExistIni( Eval( bCampo, nI ) ) )
					M->&( Eval( bCampo, nI ) ) := InitPad( SX3->X3_RELACAO )
					If ( ValType( M->&( Eval( bCampo, nI ) ) ) == "C" )
						M->&( Eval( bCampo, nI ) ) := Padr( M->&( Eval( bCampo, nI ) ), SX3->X3_TAMANHO )
					Endif
					If ( M->&( Eval( bCampo, nI ) ) == NIL )
						lInit := .F.
					EndIf
				EndIf
				If ( !lInit )
					If ( ValType( M->&( Eval( bCampo, nI ) ) ) == "C" )
						M->&( Eval( bCampo, nI ) ) := Space( Len( M->&( Eval( bCampo, nI ) ) ) )
					ElseIf ( ValType( M->&( Eval( bCampo, nI ) ) ) == "N" )
						M->&( Eval( bCampo, nI ) ) := 0
					ElseIf ( ValType( M->&( Eval( bCampo, nI ) ) ) == "D" )
						M->&( Eval( bCampo, nI ) ) := Ctod( "  /  /  " )
					ElseIf ( ValType( M->&( Eval( bCampo, nI ) ) ) == "L" )
						M->&( Eval( bCampo, nI ) ) := .F.
					EndIf
				EndIf
			EndIf
		Next
		
		//	Configura‡Æo da GetDados - Folder 02
		//	*** Alternativas das Questoes
		I066Config( "ZZI", 1, "ZZI_QUEST" )
		
		//	Configura variaveis do Objeto Folder
		Aadd( aTitles, OemToAnsi( "&Questoes" ) )
		Aadd( aTitles, OemToAnsi( "&Alternativas" ) )
		nControl++
		
		Aadd( aPages,"HEADER" )
		Aadd( aPages,"DETAIL" )
		nControl++
		
		If( nOpcao # 2 ) // Visual
			lGetD :=.T.
		EndIf
		
		//	Calcula as Dimensoes do Dialogo Principal
		//	e do Objeto Folder
		aAdvSize		:= MsAdvSize()
		aInfoAdvSize	:= { aAdvSize[ 1 ] , aAdvSize[ 2 ] , aAdvSize[ 3 ] , aAdvSize[ 4 ] , 0 , 0 }
		aAdd( aObjCoords , { 10 , 10 , .T. , .F. } )
		aAdd( aObjCoords , { 00 , 00 , .T. , .T. } )
		aObjSize := MsObjSize( aInfoAdvSize , aObjCoords )
		
		SETAPILHA()
		DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
		DEFINE MSDIALOG oDlgFolder TITLE cCadastro FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
		
			@ aObjSize[ 1, 1 ], aObjSize[ 1, 2 ] SAY oNome PROMPT cNome SIZE 300,7 OF oDlgFolder PIXEL FONT oFont
			oFolder := TFolder():New( aObjSize[ 2, 1 ], aObjSize[ 2, 2 ], aTitles, aPages, oDlgFolder, NIL, NIL, NIL, .T., .F., aObjSize[ 2, 4 ], aObjSize[ 2, 3 ] )
			oFolder:bSetOption := { |nAtu| I066Muda( nAtu, oFolder:nOption, oNome, M->ZZH_TIPO, oEnchoice ) }
				
			For nI := 1 to Len( oFolder:aDialogs )
				oFolder:aDialogs[ nI ]:oFont := oDlgFolder:oFont
			Next nI
		
			//	Ajusta as Coordenadas da Enchoice e da Get
			//	dados para que se ajustem ao objeto Folder
			aObjSize[ 2, 1 ] -= 20
			aObjSize[ 2, 2 ] += 02
			aObjSize[ 2, 3 ] -= 35
			aObjSize[ 2, 4 ] -= 02
		
			//	Folder 01
			Zero()
			oEnchoice := MsMGet():New( "ZZH", nReg, nOpcao,,,,, aObjSize[ 2 ],,,,,, oFolder:aDialogs[ 1 ],,, .T. )
		
			//	Folder 02
			oGetDados := MSGetDados():New( aObjSize[ 2, 1 ], aObjSize[ 2, 2 ], aObjSize[ 2, 3 ], aObjSize[ 2, 4 ], nOpcao, "U_I066LinOk", "U_I066TudOk", "+ZZI_ALTERN", lGetD,, 1,,,,,,, oFolder:aDialogs[ 2 ] )

			//	Define os Blocos para os Botoes OK e Cancel
			bSet15 := { || IF( I066Chk( nOpcx, oEnchoice ) ,( I066Grava( cAlias1 , nReg , nOpcx ), lOpcOk := .T., oDlgFolder:End() ), .F. ) }
			bSet24 := { || lOpcOk := .F., oDlgFolder:End() }
		
		ACTIVATE MSDIALOG oDlgFolder ON INIT EnchoiceBar( oDlgFolder, bSet15  , bSet24 ) CENTERED
		SETAPILHA()
	
	End Sequence
	
	IF ( lOpcOk )
		While ( GetSX8Len() > nGetSX8Len )
			ConfirmSX8()
		End While
	Else
		//	RollBack da Numeracao Automatica
		While ( GetSX8Len() > nGetSX8Len )
			RollBackSX8()
		End While
	EndIF	
	
	//	Inicializa o filtro utilizando a funcao FilBrowse
	Eval( bFiltraBrw )
	ZZH->( MsGoTo( nReg ) )  
	ZZH->( MsUnLock() )
	
	//	Restaura Arquivos
	RestArea( aSaveArea )
	
Return( NIL )


/*	Monta o acols com as alternativas  */
Static Function I066Config( cAlias, nFolder, cString )

	Local nUsado:= 0
	Local nCnt	:= 0
	Local nI	:= 0
	
	//	Monta aheader
	DbSelectArea( "SX3" )
	sx3->( DbSetOrder( 1 ) )
	sx3->( DbSeek( cAlias ) )
	nUsado := 0
	While SX3->( !EOF() .And. ( X3_ARQUIVO == cAlias ) )
		If SX3->( X3USO( X3_USADO ) .AND. cNivel >= X3_NIVEL .And. ;
			( ! Trim( SX3->X3_CAMPO ) $ cString ) )
			nUsado++
			SX3->(;
					AADD(	aHeader,{ TRIM( X3Titulo()), X3_CAMPO, X3_PICTURE,;
					X3_TAMANHO, X3_DECIMAL, X3_VALID,;
					X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } );
				  )	
		EndIf
		SX3->( dbSkip() )
	End
	
	If( nOpcao # 3	) // Diferente de inclusao
		dbSelectArea( cAlias )
		( cAlias )->( dbSetOrder( 1 ) )
		( cAlias )->( dbSeek( ZZH->ZZH_FILIAL + ZZH->ZZH_QUEST ) )
		While ( cAlias )->(;
							!EOF() .And.; 
							ZZH_FILIAL + ZZH_QUEST == ZZI->ZZI_FILIAL + ZZI->ZZI_QUEST ;
						)	
			nCnt++
			( cAlias )->( dbSkip() )
		EndDo	
	
		nCnt := IF( nCnt = 0, nCnt := 1, nCnt )
	
		If( nOpcao == 2	) // Visualizacao
			aCols := Array( nCnt, Len( aHeader ) )
		Else
			aCols := Array( nCnt, Len( aHeader ) + 1 )
		EndIf	
		
		nCnt := 0
		dbSelectArea( cAlias )
		( cAlias )->( dbSetOrder( 1 ) )
		( cAlias )->( dbSeek( ZZH->ZZH_FILIAL + ZZH->ZZH_QUEST ) )
		While ( cAlias )->(;
							!EOF() .And.;
							ZZH_FILIAL + ZZH_QUEST == ZZI->ZZI_FILIAL + ZZI->ZZI_QUEST;
						)	
			nCnt++
			nUsado:=0
			dbSelectArea( "SX3" )
			sx3->( dbSeek( cAlias ) )
			While SX3->( !EOF() .And. X3_ARQUIVO == cAlias )
				If SX3->( X3USO(X3_USADO) .AND. cNivel >= X3_NIVEL .And.;
					( ! Trim( SX3->X3_CAMPO ) $ cString ) )
					nUsado++
					If SX3->X3_CONTEXT # "V"
						aCols[ nCnt ][ nUsado ] := &( cAlias + "->" + SX3->X3_CAMPO )
					ElseIf SX3->X3_CONTEXT == "V"
						aCols[ nCnt ][ nUsado ] := CriaVar( AllTrim( SX3->X3_CAMPO ) )
					EndIf
				EndIf
				SX3->( dbSkip() )
			End
			dbSelectArea( cAlias )
			( cAlias )->( dbSkip() )
		End
	Else	
		aCols := Array( 1, Len( aHeader ) + 1 )
	EndIf
	
	//	Monta Array de 1 elemento
	//	vazio. Se inclusao.
	If ( nOpcao == 3 ) .Or. Empty( aCols[ 1 ][ 1 ] )	//Inclusao ou arquivo vazio
		dbSelectArea( "SX3" )
		SX3->( dbSeek( cAlias ) )
		nUsado := 0
		While SX3->( !EOF() .And. ( X3_ARQUIVO == cAlias ) )
			If SX3->( X3USO( X3_USADO ) .AND. cNivel >= X3_NIVEL .And.;
				( ! Trim( SX3->X3_CAMPO ) $ cString ) )
				nUsado++
				If( SX3->X3_TIPO == "C" )
					If( Trim( aHeader[ nUsado ][ 2 ]) == "ZZI_ALTERN" )
						aCols[ 1 ][ nUsado ] := Repl( "0", SX3->X3_TAMANHO - 1 ) + "1"
					Else
						aCols[ 1 ][ nUsado ] := SPACE( SX3->X3_TAMANHO )
					EndIf	
				ElseIf( SX3->X3_TIPO == "N" )
					aCols[ 1 ][ nUsado ] := 0
				ElseIf( SX3->X3_TIPO == "D" )
					aCols[ 1 ][ nUsado ] := CTOD( "  /  /  " )
				ElseIf( SX3->X3_TIPO == "M" )
					aCols[ 1 ][ nUsado ] := ""
				Else
					aCols[ 1 ][ nUsado ] := .F.
				EndIf
				If( SX3->X3_CONTEXT == "V" )
					aCols[ 1 ][ nUsado ] := CriaVar( allTrim( SX3->X3_CAMPO ) )
				EndIf
			EndIf
			SX3->( dbSkip() )
		End		
	EndIf
	
	If nOpcao # 2	// Diferente de visualizacao
		For nI:=1 To Len( aCols )
			aCols[ nI ][ Len( aHeader ) + 1 ] := .F.
		Next nI	
	EndIf	

Return( NIL )


/* Valida a mudanca de folder */
Static Function I066Muda( nIndo, nEstou, oNome, cTipoObj, oEnchoice )

	Local lRetChg   := .T.
	                       
	If cTipoObj == "3"
		MsgAlert( "Questao dissertativa nao possui alternativas." )
		lRetChg := .F.
		
	//	Salva Ambiente do Folder Atual
	ElseIf ( nEstou == 1 )
		lRetChg 	:= Obrigatorio( oEnchoice:aGets, oEnchoice:aTela )
		cNome		:= OemtoAnsi( "Questao: " ) + M->ZZH_QUEST + " - " + M->ZZH_DESC
		oNome:Refresh()
	EndIf
	
Return( lRetChg )


/*	Validacao da linha da getdados (alternativas)  */
User Function I066LinOk()

	Local ny	:= 0
	
	If Len( aCols ) > 1 .And. M->ZZH_TIPO != "3"
		For ny := 1 to Len( aHeader )
			If ( Trim( aHeader[ ny ][ 2 ] ) == "ZZI_ALTERNA"  .Or.;
				 Trim( aHeader[ ny ][ 2 ] ) == "ZZI_DESC" ) .And.;
				 Empty( aCols[ n ][ ny ] ) .And.;
				 !aCols[ n ][ Len( aCols[ n ] ) ]
				 MsgAlert( "Verifique os campos de Alternativa ou descricao devem ser preenchidos" )
				 Return( .F. )
			EndIf
		Next ny
	EndIf	

Return( .T. )


/*	Valida todas as linhas e colunas da getdados (alternativas)  */
User Function I066TudOk()

	Local ny		:= 0
	Local nPosPerc	:= 0
	Local nContPerc	:= 0
	Local i			:= 0
	Local lDel		:= .T.
	
	If Len( aCols ) == 1 .And. Empty( aCols[ 1 ][ 2 ] ) .And. M->ZZH_TIPO == "3"
		Return( .T. )
	EndIf
	
	For i:=1 To Len( aCols )
		If !aCols[ i ][ Len( aCols[ i ] ) ]
			lDel:= .F.
			Exit
		EndIf
	Next i
	
	If( lDel )
		Return( .T. )
	EndIf
	
Return( .T. )


/*	Validacao de folders  */
Static Function I066Chk( nOpc, oEnchoice)
       
	Local nPosDesc	:= GdFieldPos( "ZZI_DESC" )
	Local lChkVld	:= .T.
	
	If( nOpc == 3 .Or. nOpc == 4 )
		If( M->ZZH_TIPO != "3" )
			If !( Obrigatorio( oEnchoice:aGets, oEnchoice:aTela ) )
				lChkVld := .F.
			ElseIf 	( Len( acols ) == 1 .And. Empty( acols[ 1 ][ nPosDesc ] ) ) .And.  M->ZZH_TIPO != "3" 
				Aviso( "Atencao", "Para este tipo de questao deve ser informado Alternativas." , { "OK" } )
				lChkVld := .F.   		
			EndIf
		EndIf
	EndIf
	
	If !lChkVld
	
		//	RollBack da Numeracao Automatica            				   ³
		While ( GetSX8Len() > nGetSX8Len )
			RollBackSX8()
		End While
	EndIf

Return( lChkVld )


/*	Grava as informacoes na base de dados  */
Static Function I066Grava( cAlias , nReg , nOpc )

	Local bCampo    := { |nCPO| Field(nCPO) }
	Local nI		:= 0
	Local lChkVld	:= .T.
	Local cQuestao	:= ""
	Local cFilZZH	:= xFilial( "ZZH" )
	Local nFcount	:= 0
	
	If ( nOpcao == 2 )     // Visual
	    Return( .T. )
	EndIf
	
	cQuestao := M->ZZH_QUEST
	
	dbSelectArea( "ZZH" )
	ZZH->( dbSetOrder( 1 ) )
	ZZH->( dbSeek( cFilZZH + M->ZZH_QUEST ) )

	//Atualizar dados das Questoes - ZZH
	ZZH->( RecLock( "ZZH", If( Found(), .F., .T. ) ) )
		nFcount := ZZH->( FCount() )
		For nI := 1 To nFcount
			If ( FieldName( nI ) == "ZZH_FILIAL" )
				ZZH->( FieldPut( nI, cFilZZH ) )
			Else
				ZZH->( FieldPut( nI, M->&( FieldName( nI ) ) ) )
			EndIf
		Next nI
		ZZH_QTDALT := Len( aCols )
		ZZH_QTDRSP := Iif( M->ZZH_TIPO == "1", Len( aCols ), 1 )
	ZZH->( MsUnlock() )
	
	//Atualizar dados das Alternativas
	If M->ZZH_TIPO != "3"
		IPS66Atu( "ZZI", cQuestao, 1 )
	EndIf

Return( lChkVld )

/*	Atualiza dados das alternativas  */
Static Function IPS66Atu( cAlias, cQuestao, nFolder )

	Local cVar		:= ""
	Local cFilZZI	:= xFilial( "ZZI" )
	Local aAnterior	:= {}
	Local lFound	:= .T.
	Local ny		:= 0
	Local nx		:= 0
	
	// Quando nao possui alternativas
	If Len( aCols ) == 1 .And. Empty( aCols[ 1 ][ 2 ] )
		Return( .T. )
	EndIf
	
	dbSelectArea( cAlias )
	If nOpcao == 3 // Inclusao

		For nx := 1 to Len( aCols )
			If !aCols[ nx ][ Len( aCols[ nx ] ) ]// Deletado
				( cAlias )->( RecLock( cAlias, .T. ) )
					( cAlias )->( ZZI_FILIAL ) := cFilZZI
					( cAlias )->( ZZI_QUEST	) := cQuestao
					For ny := 1 to Len( aHeader )
						If aHeader[ ny ][ 10 ] # "V"
							cVar := Trim( aHeader[ ny ][ 2 ] )
							( cAlias )->( &( cVar ) ) := aCols[ nx ][ ny ]
						Endif
					Next ny
				( cAlias )->( MsUnlock() )
			EndIf	
		Next nx	
		
		IPS66Reseq( cQuestao )

	ElseIf nOpcao == 4 // Alteracao

		( cAlias )->( dbSetOrder(1) )
		( cAlias )->( dbSeek( cFilZZI + cQuestao ) )
		While ( cAlias )->( !Eof() .And. cFilZZI + cQuestao == ZZI_FILIAL + ZZI_QUEST )
			( cAlias )->( Aadd( aAnterior, RecNo() ) )
			( cAlias )->( dbSkip() )
		End	
		
		For nx:=1 To Len( aCols )
			If Len( aAnterior ) >= nx // Alteracao
				( cAlias )->( dbGoto( aAnterior[ nx ] ) )
				If aCols[ nx ][ Len( aCols[ nx ] ) ] // Deletado
					( cAlias )->( RecLock( cAlias, .F., .T.) )
						( cAlias )->( dbDelete() )
					( cAlias )->( MsUnlock() )
					Loop
				Else
					lFound:=.F.	// Atualiza os ja existentes
				EndIf
			Else	// Inclusao de mais dados
				lFound:= .T.	
			EndIf
			
			If !aCols[ nx ][ Len( aCols[ nx ] ) ] // Deletado
				( cAlias )->( RecLock( cAlias, lFound ) )
					( cAlias )->( ZZI_FILIAL  )	:= cFilZZI
					( cAlias )->( ZZI_QUEST )	:= cQuestao
					For ny = 1 to Len( aHeader )
						If aHeader[ ny ][ 10 ] # "V"
							cVar := Trim( aHeader[ ny ][ 2 ] )
							( cAlias )->( &( cVar ) ) := aCols[ nx ][ ny ]
						EndIf
					Next ny
				( cAlias )->( MsUnlock() )
			EndIf	
		Next nx

		IPS66Reseq( cQuestao )

	EndIf

Return( NIL )

/*	Resequencia o codigo da alternativa  */
Static Function IPS66Reseq( cQuestao )

	Local cFilZZI	:= xFilial( "ZZI" )
	Local nItem		:= 0
	
	dbSelectArea( "ZZI" )
	ZZI->( dbSetOrder( 1 ) )
	If ZZI->( dbSeek( cFilZZI + cQuestao ) )
		While ZZI->( !Eof() .And. cFilZZI + cQuestao== ZZI_FILIAL + ZZI_QUEST )
			nItem++							
			ZZI->( RecLock( "ZZI", .F. ) )
				ZZI->ZZI_ALTERN := StrZero( nItem, 2 )
			ZZI->( MsUnlock() )
			ZZI->( dbSkip() )
		EndDo						
	EndIf

Return( .T. )
