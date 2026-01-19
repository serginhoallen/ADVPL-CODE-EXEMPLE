
#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDSPEED.CH"

User Function UPDSZ8()
	Local aSay      := {}
	Local aButton   := {}
	Local aMarcadas := {}
	Local cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS - LEEF CUSTOMS"
	Local cDesc1    := "Esta rotina tem como função fazer a atualização dos dicionários do Sistema ( SX?/SIX )"
	Local cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
	Local cDesc3    := "usuários ou jobs utilizando o sistema. É recomendavél que se faça um BACKUP dos "
	Local cDesc4    := "DICIONÁRIOS e da BASE DE DADOS antes desta atualização, para que caso ocorram "
	Local cDesc5    := "eventuais falhas, esse backup possa ser restaurado."
	Local lOk       := .F.
	Private oMainWnd  := NIL
	Private oProcess  := NIL
	#IFDEF TOP
		TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
	#ENDIF
	__cInterNet := NIL
	__lPYME     := .F.
	Set Dele On
	aAdd( aSay, cDesc1 )
	aAdd( aSay, cDesc2 )
	aAdd( aSay, cDesc3 )
	aAdd( aSay, cDesc4 )
	aAdd( aSay, cDesc5 )
	aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
	aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )
	FormBatch(  cTitulo,  aSay,  aButton )
//     if !('LEEF'$Upper(usrFullName (RetCodUsr ( ) ))  .or. 'LEEF'$Upper(usrRetMail (RetCodUsr ( ) )))
//        MsgStop( "Not aurotized. Gotta be a Leefer", "UPDSZ8" ) //"Atualização Realizada."
//        Return NIL
//      endif
	If lOk
		aMarcadas := EscEmpresa()
		If !Empty( aMarcadas )
			If MsgNoYes( "Confirma a atualização dos dicionários ?",  "UPDSZ8"  ) //"Confirma a atualização dos dicionários ?"
				oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas) }, "Atualizando", "Aguarde, atualizando ...", .F. ) //"Atualizando"###"Aguarde, atualizando ..."
				oProcess:Activate()
				If lOk
					MsgStop( "Atualização não Realizada.", "UPDSZ8" ) //"Atualização Realizada."
				Else
					MsgStop( "Atualização não Realizada.", "UPDSZ8" ) //"Atualização não Realizada."
				EndIf
				dbCloseAll()
			Else
				MsgStop( "Atualização não Realizada.", "UPDSZ8" ) //"Atualização não Realizada."
			EndIf
		Else
			MsgStop( "Atualização não Realizada.", "UPDSZ8" ) //"Atualização não Realizada."
		EndIf
	EndIf
Return NIL

Static Function FSTProc( lEnd, aMarcadas )
	Local   aInfo     := {}
	Local   aRecnoSM0 := {}
	Local   cFile     := ""
	Local   cMask     := STR0012 + "(*.TXT)|*.txt|" //"Arquivos Texto"
	Local   cTexto    := ""
	Local   lOpen     := .F.
	Local   lRet      := .T.
	Local   nI        := 0
	Local   nPos      := 0
	Local   nX        := 0
	Local   oDlg      := NIL
	Local   oFont     := NIL
	Local   oMemo     := NIL
	Private aArqUpd   := {}

	If ( lOpen := MyOpenSm0(.T.) )
		dbSelectArea( "SM0" )
		dbGoTop()
		While !SM0->( EOF() )
			If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 .AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
				aAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
			EndIf
			SM0->( dbSkip() )
		End
		SM0->( dbCloseArea() )

		If lOpen

			For nI := 1 To Len( aRecnoSM0 )
				If !( lOpen := MyOpenSm0(.F.) )
					MsgStop( "Atualização da empresa "###" não efetuada." + aRecnoSM0[nI][2] + STR0014 ) //"Atualização da empresa "###" não efetuada."
					Exit
				EndIf
				SM0->( dbGoTo( aRecnoSM0[nI][1] ) )
				RpcSetType( 3 )
				RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
				lMsFinalAuto := .F.
				lMsHelpAuto  := .F.
				FSAtuSX2()
				FSAtuSX3()
				FSAtuSIX()
				// Alteração física dos arquivos
				__SetX31Mode( .F. )
				For nX := 1 To Len( aArqUpd )
					If TcInternal( 89 ) == "CLOB_SUPPORTED"
						If ( ( aArqUpd[nX] >= "NQ " .AND. aArqUpd[nX] <= "NZZ" ) .OR. ( aArqUpd[nX] >= "O0 " .AND. aArqUpd[nX] <= "NZZ" ) ) .AND. !aArqUpd[nX] $ "NQD,NQF,NQP,NQT"
							TcInternal( 25, "CLOB" )
						EndIf
					EndIf
					If Select( aArqUpd[nX] ) > 0
						dbSelectArea( aArqUpd[nX] )
						dbCloseArea()
					EndIf
					X31UpdTable( aArqUpd[nX] )
					If __GetX31Error()
						Alert( __GetX31Trace() )
						MsgStop("Ocorreu um erro desconhecido durante a atualização da tabela : "+ aArqUpd[nX]+". Verifique a integridade do dicionário e da tabela.","ATENÇÃO")
					EndIf
					If TcInternal( 89 ) == "CLOB_SUPPORTED"
						TcInternal( 25, "OFF" )
					EndIf
				Next nX
				RpcClearEnv()
			Next nI
		EndIf
	Else
		lRet := .F.
	EndIf
Return lRet
//--------------------------------------------------------------------
//## Função de processamento da gravação do SX2 - Arquivos
//--------------------------------------------------------------------
Static Function FSAtuSX2()
	Local aEstrut   := {}
	Local aSX2      := {}
	Local aFrom2   := {"SZ2","SZ8"}
	Local cAlias    := ""
	Local cCpoUpd   := "X2_ROTINA /X2_UNICO  /X2_DISPLAY/X2_SYSOBJ /X2_USROBJ /X2_POSLGT /"
	Local cEmpr     := ""
	Local cPath     := ""
	Local nI        := 0
	Local nJ        := 0

	AutoGrLog( "Ínicio da Atualização - SX2 " + CRLF + "Leefer >  "+usrFullName (RetCodUsr ( ) )) //
	aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
		"X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
		"X2_POSLGT" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }
	dbSelectArea( "SX2" )
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbGoTop() )
	cPath := SX2->X2_PATH
	cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
	cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
	If (SX2->( dbSeek( aFrom2[1] ) ))
		//aEstrut:= SX2->(DbStruct())

		for nJ := 1 To Len( aEstrut )
			aadd(aSX2,{alltrim(aEstrut[nJ]),  FieldGet( FieldPos( aEstrut[nJ] )  ) })
		Next nJ
		If !SX2->( dbSeek( aFrom2[2] ) )
			RecLock( "SX2", .T. )
			For nJ := 1 To Len( aEstrut )
				If FieldPos( aEstrut[nJ] ) > 0
					If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
						FieldPut( FieldPos( aEstrut[nJ] ), aFrom2[2]  + cEmpAnt +  "0" )
					Else
						FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nJ,2] )
					EndIf
				EndIf
			Next nJ
			MsUnLock()
		EndIf
	endif
Return NIL
//--------------------------------------------------------------------
//## Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------


Static Function FSAtuSX3()
	Local aEstrut   := {}
	Local aSX3      := {}
	Local cAlias    := ""
	Local cAliasAtu := ""
	Local cSeqAtu   := ""
	Local nI        := 0
	Local nJ        := 0
	Local nPosArq   := 0
	Local nPosCpo   := 0
	Local nPosOrd   := 0
	Local nPosSXG   := 0
	Local nPosTam   := 0
	Local nPosVld   := 0
	Local nSeqAtu   := 0
	Local nTamSeek  := Len( SX3->X3_CAMPO )
    Private aFields := {}
	AutoGrLog( STR0055 + " SX3" + CRLF ) //"Ínicio da Atualização"
	aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
		{ "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
		{ "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
		{ "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
		{ "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
		{ "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
		{ "X3_AGRUP"  , 0 }, { "X3_PYME"   , 0 } }
	aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )
	//
	// Campos Tabela YA0
	//
SX3->( dbSetOrder( 2 ) )
		If !( aSX3[nI][nPosArq] $ cAlias )
			cAlias += aSX3[nI][nPosArq] + "/"
			aAdd( aArqUpd, aSX3[nI][nPosArq] )
		EndIf
		If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )



nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )


	aAdd(aFields, {'Z8_EMPRE','C',2,0,"Empresa"}) 	// Grupo de Empresa
	aAdd(aFields, {'Z8_PROBLEM','C',150,0,"Problemas"}) // Problema/Motivo da Não Integrção
	
	For nX := 1 To Len(aFields)
		aAdd( aSX3, { ;
			'SZ8'                 , ; //X3_ARQUIVO
		strzero((len(aSX3)+1),2)                 , ; //X3_ORDEM
		aFields[nX,1]              , ; //X3_CAMPO
		aFields[nX,2]                    , ; //X3_TIPO
		aFields[nX,3]                   , ; //X3_TAMANHO
		0                  , ; //X3_DECIMAL
		aFields[nX,5]                                                               , ; //X3_TITULO
		aFields[nX,5]                     , ; //X3_TITSPA
		aFields[nX,5]                     , ; //X3_TITENG
		"Filial do Sistema"                    , ; //X3_DESCRIC
		"Filial do Sistema"                    , ; //X3_DESCSPA
		"Filial do Sistema"                    , ; //X3_DESCENG
		'@!'                 , ; //X3_PICTURE
		''                  , ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
			Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     , ; //X3_USADO
		''                  , ; //X3_RELACAO
		''                  , ; //X3_F3
		1                   , ; //X3_NIVEL
		Chr(254) + Chr(192) , ; //X3_RESERV
		''                  , ; //X3_CHECK
		''                  , ; //X3_TRIGGER
		'U'                 , ; //X3_PROPRI
		'N'                 , ; //X3_BROWSE
		''                  , ; //X3_VISUAL
		''                  , ; //X3_CONTEXT
		''                  , ; //X3_OBRIGAT
		''                  , ; //X3_VLDUSER
		''                  , ; //X3_CBOX
		''                  , ; //X3_CBOXSPA
		''                  , ; //X3_CBOXENG
		''                  , ; //X3_PICTVAR
		''                  , ; //X3_WHEN
		''                  , ; //X3_INIBRW
		'033'               , ; //X3_GRPSXG
		''                  , ; //X3_FOLDER
		''                  , ; //X3_CONDSQL
		''                  , ; //X3_CHKSQL
		''                  , ; //X3_IDXSRV
		''                  , ; //X3_ORTOGRA
		''                  , ; //X3_TELA
		''                  , ; //X3_POSLGT
		''                  , ; //X3_IDXFLD
		''                  , ; //X3_AGRUP
		''                  } ) //X3_PYME

	Next nX
	nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
	nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
	nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
	nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
	nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
	nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )
	aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )
	oProcess:SetRegua2( Len( aSX3 ) )
	dbSelectArea( "SX3" )
	dbSetOrder( 2 )
	cAliasAtu := ""
	For nI := 1 To Len( aSX3 )
		//
		// Verifica se o campo faz parte de um grupo e ajusta tamanho
		//
		If !Empty( aSX3[nI][nPosSXG] )
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					AutoGrLog( STR0061 + aSX3[nI][nPosCpo] + STR0062 + ; //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
					AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
						STR0063 + SXG->XG_GRUPO + "]" + CRLF ) //" por pertencer ao grupo de campos ["
				EndIf
			EndIf
		EndIf
		SX3->( dbSetOrder( 2 ) )
		If !( aSX3[nI][nPosArq] $ cAlias )
			cAlias += aSX3[nI][nPosArq] + "/"
			aAdd( aArqUpd, aSX3[nI][nPosArq] )
		EndIf
		If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )
			Conout("Campo --> " + AllToChar(aSX3[nI][nPosCpo]))
			//
			// Busca ultima ocorrencia do alias
			//
			If ( aSX3[nI][nPosArq] <> cAliasAtu )
				cSeqAtu   := "00"
				cAliasAtu := aSX3[nI][nPosArq]
				dbSetOrder( 1 )
				SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
				dbSkip( -1 )
				If ( SX3->X3_ARQUIVO == cAliasAtu )
					cSeqAtu := SX3->X3_ORDEM
				EndIf
				nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
			EndIf
			nSeqAtu++
			cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )
			RecLock( "SX3", .T. )
			For nJ := 1 To Len( aSX3[nI] )
				If nJ == nPosOrd  // Ordem
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )
					Conout("Campo --> " + AllToChar(aEstrut[nJ][1]))
				ElseIf aEstrut[nJ][2] > 0
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
			AutoGrLog( STR0064 + aSX3[nI][nPosCpo] ) //"Criado campo "
		EndIf
		oProcess:IncRegua2( STR0082 ) //"Atualizando Campos de Tabelas (SX3)..."
	Next nI
	AutoGrLog( CRLF + STR0060 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"
Return NIL
