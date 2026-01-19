#Include 'Totvs.ch'
#Include 'rwmake.ch'
#INCLUDE "PROTHEUS.CH"

User Function SX5NOTA()  // valida quais series serão apresentadas como opcao
//  Local cFilial  := Paramixb[1]  //Filial
//  Local cTabela  := Paramixb[2]  //Tabela da SX5
	Local cSerie    := Paramixb[3]  //Chave da Tabela na SX5
	Local lRet      := .t.
	Local cECSERIE := Alltrim( SuperGetMV("EC_SERFIL", ,"*") )
	Local aECSerie := {}
	FSAtuSX6()
	if cECSERIE <> '*'
		aECSerie:=StrTokArr2(cECSERIE, ";", .T.)
	endif
//  Local _cDescri  := Paramixb[4]  //Conteúdo da Chave indicada
	if cEmpAnt == '01' .and. cECSERIE <> '*'
		cSerie  :=left(cSerie,3)

		if cFilAnt == '0101' .AND. cSerie == "NFS"
			lRet:=.F.
		endif
		if cFilAnt == '0104' .AND. cSerie == "RPS"
			lRet:=.F.
		endif

		nPosSer := aScan(aECSerie,{|x| alltrim(x) == alltrim(cSerie) })
		if nPosSer ==  0 
			lRet:=.F.
		endif
	endif
Return lRet


Static Function FSAtuSX6()
	Local aEstrut   := {}
	Local aSX6      := {}
	Local cAlias    := ""
	Local lContinua := .T.
	Local lReclock  := .T.
	Local nI        := 0
	Local nJ        := 0
	Local nTamFil   := Len( SX6->X6_FIL )
	Local nTamVar   := Len( SX6->X6_VAR )
	Conout("Ínicio da Atualização" + " SX6" + CRLF ) //"Ínicio da Atualização"
	aEstrut := { "X6_FIL"    , "X6_VAR"    , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , ;
		"X6_DSCSPA1", "X6_DSCENG1", "X6_DESC2"  , "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", ;
		"X6_CONTENG", "X6_PROPRI" , "X6_VALID"  , "X6_INIT"   , "X6_DEFPOR" , "X6_DEFSPA" , "X6_DEFENG" , ;
		"X6_PYME"   }
	DbSelectArea( "SM0" )
	DbSetOrder(1)
	DbSeek(SM0->M0_CODIGO)
	While !EOF()
		nSize := FWSizeFilial()
		cCodF    := PadR( AllTrim(SM0->M0_CODFIL), nSize )
		aAdd( aSX6, { ;
			cCodF                 , ; //X6_FIL
		'EC_SERFIL'               , ; //X6_VAR
		'C'                      , ; //X6_TIPO
		"Series para listar no prepara Documento"                             , ; //X6_DESCRIC
		"Series para listar no prepara Documento"              , ; //X6_DSCSPA
		"Series para listar no prepara Documento"                                         , ; //X6_DSCENG
		""                                                                      , ; //X6_DESC1
		""                                          , ; //X6_DSCSPA1
		""                                                                      , ; //X6_DSCENG1
		''                  , ; //X6_DESC2
		''                  , ; //X6_DSCSPA2
		''                  , ; //X6_DSCENG2
		'*'               , ; //X6_CONTEUD
		''                  , ; //X6_CONTSPA
		''                  , ; //X6_CONTENG
		'U'                  , ; //X6_PROPRI
		''                  , ; //X6_VALID
		''                  , ; //X6_INIT
		''                  , ; //X6_DEFPOR
		''                  , ; //X6_DEFSPA
		''                  , ; //X6_DEFENG
		''                  } ) //X6_PYME
		DbSkip()
	Enddo
	// oProcess:SetRegua2( Len( aSX6 ) )
	dbSelectArea( "SX6" )
	dbSetOrder( 1 )
	For nI := 1 To Len( aSX6 )
		lContinua := .F.
		lReclock  := .F.
		If !SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
			lContinua := .T.
			lReclock  := .T.
			Conout( "Foi incluído o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conteúdo [" + AllTrim( aSX6[nI][13] ) + "]" ) //"Foi incluído o parâmetro "###" Conteúdo ["
		EndIf
		If lContinua
			If !( aSX6[nI][1] $ cAlias )
				cAlias += aSX6[nI][1] + "/"
			EndIf
			RecLock( "SX6", lReclock )
			For nJ := 1 To Len( aSX6[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
		EndIf
		//oProcess:IncRegua2( STR0109 ) //"Atualizando Arquivos (SX6)..."
	Next nI
	Conout( CRLF + "Final da Atualização" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF ) 
Return NIL
