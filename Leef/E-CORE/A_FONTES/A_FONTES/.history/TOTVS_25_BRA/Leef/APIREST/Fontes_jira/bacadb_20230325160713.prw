
#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDSPEED.CH"

User Function UPDZZ5()
	Local aSay      := {}
	Local aButton   := {}
	Local aMarcadas := {}
	Local cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS - SPEED LEEF - BOLETO SIMPLES"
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
	If lOk
		aMarcadas := EscEmpresa()
		If !Empty( aMarcadas )
			If MsgNoYes( "Confirma a atualização dos dicionários ?",  "UPDZZ5"  ) //"Confirma a atualização dos dicionários ?"
				oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas) }, "Atualizando", "Aguarde, atualizando ...", .F. ) //"Atualizando"###"Aguarde, atualizando ..."
				oProcess:Activate()
				If lOk
					MsgStop( "Atualização não Realizada.", "UPDZZ5" ) //"Atualização Realizada."
				Else
					MsgStop( "Atualização não Realizada.", "UPDZZ5" ) //"Atualização não Realizada."
				EndIf
				dbCloseAll()
			Else
				MsgStop( "Atualização não Realizada.", "UPDZZ5" ) //"Atualização não Realizada."
			EndIf
		Else
			MsgStop( "Atualização não Realizada.", "UPDZZ5" ) //"Atualização não Realizada."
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
	Private cTokenBS  := ''
	Private cLogMail := 'isaura@leef.com.br'
	// - RETIRAR !  após teste
	cTokenBS:= 'QsYDFO5ojiPZcaL_Ltd7QKa2g5pB_P7AP3YxLYncNsc'
	//  Chumbado para teste - RETIRAR !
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
					MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0014 ) //"Atualização da empresa "###" não efetuada."
					Exit
				EndIf
				SM0->( dbGoTo( aRecnoSM0[nI][1] ) )
				RpcSetType( 3 )
				RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
				lMsFinalAuto := .F.
				lMsHelpAuto  := .F.
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( Replicate( " ", 128 ) )
				AutoGrLog( STR0032 ) //"LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS"
				AutoGrLog( Replicate( " ", 128 ) )
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( " " )
				AutoGrLog( STR0033 ) //" Dados Ambiente"
				AutoGrLog( " --------------------" )
				AutoGrLog( STR0034 + cEmpAnt + "/" + cFilAnt ) //" Empresa / Filial...: "
				AutoGrLog( STR0035 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Empresa.......: "
				AutoGrLog( STR0036 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Filial........: "
				AutoGrLog( STR0037 + DtoC( dDataBase ) ) //" DataBase...........: "
				AutoGrLog( STR0038 + DtoC( Date() )  + " / " + Time() ) //" Data / Hora Ínicio.: "
				AutoGrLog( STR0039 + GetEnvServer()  ) //" Environment........: "
				AutoGrLog( STR0040 + GetSrvProfString( "StartPath", "" ) ) //" StartPath..........: "
				AutoGrLog( STR0041 + GetSrvProfString( "RootPath" , "" ) ) //" RootPath...........: "
				AutoGrLog( STR0042 + GetVersao(.T.) ) //" Versão.............: "
				AutoGrLog( STR0043 + __cUserId + " " +  cUserName )
				AutoGrLog( STR0044 + GetComputerName() ) //" Computer Name......: "
				aInfo   := GetUserInfo()
				If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
					AutoGrLog( " " )
					AutoGrLog( STR0045 ) //" Dados Thread"
					AutoGrLog( " --------------------" )
					AutoGrLog( STR0046 + aInfo[nPos][1] ) //" Usuário da Rede....: "
					AutoGrLog( STR0047 + aInfo[nPos][2] ) //" Estação............: "
					AutoGrLog( STR0048 + aInfo[nPos][5] ) //" Programa Inicial...: "
					AutoGrLog( STR0039 + aInfo[nPos][6] ) //" Environment........: "
					AutoGrLog( STR0049 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) ) //" Conexão............: "
				EndIf
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( " " )
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( STR0015 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF ) //"Empresa : "
				oProcess:SetRegua1( 8 )
				oProcess:IncRegua1( STR0016 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de arquivos"

				FSAtuSX2()
				FSAtuSX3()
				oProcess:IncRegua1( STR0017 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de índices"
				FSAtuSIX()
				oProcess:IncRegua1( STR0018 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de dados"
				oProcess:IncRegua2( STR0019 ) //"Atualizando campos/índices"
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
						MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //"Ocorreu um erro desconhecido durante a atualização da tabela : "###". Verifique a integridade do dicionário e da tabela."###"ATENÇÃO"
						AutoGrLog( STR0023 + aArqUpd[nX] ) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
					EndIf
					If TcInternal( 89 ) == "CLOB_SUPPORTED"
						TcInternal( 25, "OFF" )
					EndIf
				Next nX
				oProcess:IncRegua1( STR0024 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de parâmetros"
				FSAtuSX6()
				oProcess:IncRegua1( STR0027 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de consultas padrão"
				FSAtuSXB()
				oProcess:IncRegua1( STR0028 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de tabelas sistema"
				FSAtuSX5()
				InsereYA0()
				InsereYA3()
				InsereY4()
				InsereY5()
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( STR0050 + DtoC( Date() ) + " / " + Time() ) //" Data / Hora Final.: "
				AutoGrLog( Replicate( "-", 128 ) )
				RpcClearEnv()
			Next nI
			cTexto := LeLog()
			Define Font oFont Name "Mono AS" Size 5, 12
			Define MsDialog oDlg Title STR0051 From 3, 0 to 340, 417 Pixel //"Atualização concluida."
			@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
			oMemo:bRClicked := { || AllwaysTrue() }
			oMemo:oFont     := oFont
			Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
			Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, "" ), If( cFile == "", .T., MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel
			Activate MsDialog oDlg Center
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
	Local cAlias    := ""
	Local cCpoUpd   := "X2_ROTINA /X2_UNICO  /X2_DISPLAY/X2_SYSOBJ /X2_USROBJ /X2_POSLGT /"
	Local cEmpr     := ""
	Local cPath     := ""
	Local nI        := 0
	Local nJ        := 0
	AutoGrLog( STR0055 + " SX2" + CRLF ) //"Ínicio da Atualização"
	aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
		"X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
		"X2_POSLGT" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }
	dbSelectArea( "SX2" )
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbGoTop() )
	cPath := SX2->X2_PATH
	cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
	cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
	//
	// Tabela YA0
	//




	aAdd( aSX2, { ;
		'YA0'                 , ; //X2_CHAVE
	cPath                 , ; //X2_PATH
	'YA0'+cEmpr                , ; //X2_ARQUIVO
	"Conexoes SPEED"                                                         , ; //X2_NOME
	"Conexoes SPEED"                                                         , ; //X2_NOMESPA
	"Conexoes SPEED"                                                         , ; //X2_NOMEENG
	'E'                  , ; //X2_MODO
	''                  , ; //X2_TTS
	''                  , ; //X2_ROTINA
	''                  , ; //X2_PYME
	''                  , ; //X2_UNICO
	''                  , ; //X2_DISPLAY
	''                  , ; //X2_SYSOBJ
	''                  , ; //X2_USROBJ
	''                  , ; //X2_POSLGT
	'E'                  , ; //X2_MODOEMP
	'E'                  , ; //X2_MODOUN
	0                  } ) //X2_MODULO
	//
	// Tabela YA1
	//
	aAdd( aSX2, { ;
		'YA1'                 , ; //X2_CHAVE
	cPath                 , ; //X2_PATH
	'YA1'+cEmpr                , ; //X2_ARQUIVO
	"Boletos SPEED"                                                         , ; //X2_NOME
	"Boletos SPEED"                                                         , ; //X2_NOMESPA
	"Boletos SPEED"                                                         , ; //X2_NOMEENG
	'E'                  , ; //X2_MODO
	''                  , ; //X2_TTS
	''                  , ; //X2_ROTINA
	''                  , ; //X2_PYME
	''                  , ; //X2_UNICO
	''                  , ; //X2_DISPLAY
	''                  , ; //X2_SYSOBJ
	''                  , ; //X2_USROBJ
	''                  , ; //X2_POSLGT
	'E'                  , ; //X2_MODOEMP
	'E'                  , ; //X2_MODOUN
	0                  } ) //X2_MODULO


	//
	// Tabela YA3     - Header de URL das TechFin
	//
	aAdd( aSX2, { ;
		'YA3'                 , ; //X2_CHAVE
	cPath                 , ; //X2_PATH
	'YA3'+cEmpr                , ; //X2_ARQUIVO
	"Headers SPEED"                                                         , ; //X2_NOME
	"Headers SPEED"                                                         , ; //X2_NOMESPA
	"Headers SPEED"                                                         , ; //X2_NOMEENG
	'E'                  , ; //X2_MODO
	''                  , ; //X2_TTS
	''                  , ; //X2_ROTINA
	''                  , ; //X2_PYME
	''                  , ; //X2_UNICO
	''                  , ; //X2_DISPLAY
	''                  , ; //X2_SYSOBJ
	''                  , ; //X2_USROBJ
	''                  , ; //X2_POSLGT
	'E'                  , ; //X2_MODOEMP
	'E'                  , ; //X2_MODOUN
	0                  } ) //X2_MODULO
	//
	// Tabela YA4     - Funcoes e Detalhes das TechFin
	//
	aAdd( aSX2, { ;
		'YA4'                 , ; //X2_CHAVE
	cPath                 , ; //X2_PATH
	'YA4'+cEmpr                , ; //X2_ARQUIVO
	"Funcoes SPEED - TechFin"                                                         , ; //X2_NOME
	"Funcoes SPEED - TechFin"                                                         , ; //X2_NOMESPA
	"Funcoes SPEED - TechFin"                                                         , ; //X2_NOMEENG
	'E'                  , ; //X2_MODO
	''                  , ; //X2_TTS
	''                  , ; //X2_ROTINA
	''                  , ; //X2_PYME
	''                  , ; //X2_UNICO
	''                  , ; //X2_DISPLAY
	''                  , ; //X2_SYSOBJ
	''                  , ; //X2_USROBJ
	''                  , ; //X2_POSLGT
	'E'                  , ; //X2_MODOEMP
	'E'                  , ; //X2_MODOUN
	0                  } ) //X2_MODULO
	//
	// Tabela YA5
	//
	aAdd( aSX2, { ;
		'YA5'                 , ; //X2_CHAVE
	cPath                 , ; //X2_PATH
	'YA5'+cEmpr                , ; //X2_ARQUIVO
	"Cadastros TechFin"                                                         , ; //X2_NOME
	"Cadastros TechFin"                                                         , ; //X2_NOMESPA
	"Cadastros TechFin"                                                         , ; //X2_NOMEENG
	'E'                  , ; //X2_MODO
	''                  , ; //X2_TTS
	''                  , ; //X2_ROTINA
	''                  , ; //X2_PYME
	''                  , ; //X2_UNICO
	''                  , ; //X2_DISPLAY
	''                  , ; //X2_SYSOBJ
	''                  , ; //X2_USROBJ
	''                  , ; //X2_POSLGT
	'E'                  , ; //X2_MODOEMP
	'E'                  , ; //X2_MODOUN
	0                  } ) //X2_MODULO
	oProcess:SetRegua2( Len( aSX2 ) )
	dbSelectArea( "SX2" )
	dbSetOrder( 1 )
	For nI := 1 To Len( aSX2 )
		oProcess:IncRegua2( STR0056 ) //"Atualizando Arquivos (SX2)..."
		If !SX2->( dbSeek( aSX2[nI][1] ) )
			If !( aSX2[nI][1] $ cAlias )
				cAlias += aSX2[nI][1] + "/"
				AutoGrLog( STR0057 + aSX2[nI][1] ) //"Foi incluída a tabela "
			EndIf
			RecLock( "SX2", .T. )
			For nJ := 1 To Len( aSX2[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
						FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
					Else
						FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
					EndIf
				EndIf
			Next nJ
			MsUnLock()
		Else
			If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
				RecLock( "SX2", .F. )
				SX2->X2_UNICO := aSX2[nI][12]
				MsUnlock()
				If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
					TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
				EndIf
				AutoGrLog( STR0058 + aSX2[nI][1] ) //"Foi alterada a chave única da tabela "
			EndIf
			RecLock( "SX2", .F. )
			For nJ := 1 To Len( aSX2[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					If PadR( aEstrut[nJ], 10 ) $ cCpoUpd
						FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
					EndIf
				EndIf
			Next nJ
			MsUnLock()
		EndIf
	Next nI
	AutoGrLog( CRLF + STR0060 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"
Return NIL
//--------------------------------------------------------------------
//## Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------

static function TabZZ5
Private aStruct	:= SZ2->(DbStruct())
	Private aFields := {}
	aAdd(aFields, {'Z2_INTEGRA','C',3,0}) 	// Está Integrado ?
	aAdd(aFields, {'Z2_EMPRE','C',2,0}) 	// Grupo de Empresa
	aAdd(aFields, {'Z2_PROBLEM','C',150,0}) // Problema/Motivo da Não Integrção
	For nX := 1 To Len(aStruct)
		aAdd(aFields,{aStruct[nX][1], aStruct[nX][2], aStruct[nX][3], aStruct[nX][4]} )
	Next nX
	aStruct:=aFields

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
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'01'                 , ; //X3_ORDEM
	'YA0_FILIAL'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	TamSX3("E1_FILIAL")[01]                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Filial"                                                             , ; //X3_TITULO
	"Filial"                   , ; //X3_TITSPA
	"Filial"                   , ; //X3_TITENG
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
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'02'                 , ; //X3_ORDEM
	'YA0_FUNCAO'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	10                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Funcao"                                                             , ; //X3_TITULO
	"Funcao"                   , ; //X3_TITSPA
	"Funcao"                   , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)  , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'03'                 , ; //X3_ORDEM
	'YA0_CNPJ'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	14                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"CNPJ"                                                                 , ; //X3_TITULO
	"CNPJ"                       , ; //X3_TITSPA
	"CNPJ"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'04'                 , ; //X3_ORDEM
	'YA0_FOLDER'               , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Folder"                                                             , ; //X3_TITULO
	"Folder"                   , ; //X3_TITSPA
	"Folder"                   , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'05'                 , ; //X3_ORDEM
	'YA0_TYPE'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	50                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"TYPE"                                                                 , ; //X3_TITULO
	"TYPE"                       , ; //X3_TITSPA
	"TYPE"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'06'                 , ; //X3_ORDEM
	'YA0_HASH'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	50                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"HASH"                                                                 , ; //X3_TITULO
	"HASH"                       , ; //X3_TITSPA
	"HASH"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'07'                 , ; //X3_ORDEM
	'YA0_URL'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"URL"                                                                 , ; //X3_TITULO
	"URL"                       , ; //X3_TITSPA
	"URL"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'08'                 , ; //X3_ORDEM
	'YA0_URLHML'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	250                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"URL_SANDBOX"                                                                 , ; //X3_TITULO
	"URL_SANDBOX"                       , ; //X3_TITSPA
	"URL_SANDBOX"                       , ; //X3_TITENG
	"URL SandBox"                       , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME
	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'09'                 , ; //X3_ORDEM
	'YA0_TECHFI'        , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	6                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Codigo da Empresa TECHFI "                                                                 , ; //X3_TITULO
	"Codigo Empresa TECHFI"                       , ; //X3_TITSPA
	"Code Campany TECHFI"                       , ; //X3_TITENG
	""                                    , ; //X3_DESCRIC
	""                                    , ; //X3_DESCSPA
	""                                       , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'A'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME

	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'10'                         , ; //X3_ORDEM
	'YA0_GRUPO'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	30                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Grupo SAS"                                                          , ; //X3_TITULO
	"Grupo SAS"                      , ; //X3_TITSPA
	"Grupo SAS"                   , ; //X3_TITENG
	"Grupo Managersaas"                                , ; //X3_DESCRIC
	"Grupo Managersaas"                                , ; //X3_DESCSPA
	"Grupo Managersaas"                                   , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME

	aAdd( aSX3, { ;
		'YA0'                 , ; //X3_ARQUIVO
	'10'                         , ; //X3_ORDEM
	'YA0_METOD'                   , ; //X3_CAMPO
	'C'                  , ; //X3_TIPO
	15                  , ; //X3_TAMANHO
	0                  , ; //X3_DECIMAL
	"Method"                                                          , ; //X3_TITULO
	"Method"                      , ; //X3_TITSPA
	"Method"                   , ; //X3_TITENG
	"Metodo (POST/GET/PUT)"                                , ; //X3_DESCRIC
	"Metodo (POST/GET/PUT)"                                , ; //X3_DESCSPA
	"Metodo (POST/GET/PUT)"                                   , ; //X3_DESCENG
	''                    , ; //X3_PICTURE
	''                  , ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     , ; //X3_USADO
	''                  , ; //X3_RELACAO
	''                  , ; //X3_F3
	0                  , ; //X3_NIVEL
	Chr(254) + Chr(192)              , ; //X3_RESERV
	''                  , ; //X3_CHECK
	''                  , ; //X3_TRIGGER
	'U'                  , ; //X3_PROPRI
	'N'                  , ; //X3_BROWSE
	'V'                  , ; //X3_VISUAL
	'R'                  , ; //X3_CONTEXT
	''                  , ; //X3_OBRIGAT
	''                  , ; //X3_VLDUSER
	''                  , ; //X3_CBOX
	''                  , ; //X3_CBOXSPA
	''                  , ; //X3_CBOXENG
	''                  , ; //X3_PICTVAR
	''                  , ; //X3_WHEN
	''                  , ; //X3_INIBRW
	''                     , ; //X3_GRPSXG
	''                  , ; //X3_FOLDER
	''                  , ; //X3_CONDSQL
	''                  , ; //X3_CHKSQL
	''                  , ; //X3_IDXSRV
	'N'                  , ; //X3_ORTOGRA
	''                  , ; //X3_TELA
	''                  , ; //X3_POSLGT
	'N'                  , ; //X3_IDXFLD
	''                  , ; //X3_AGRUP
	''                  } ) //X3_PYME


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
