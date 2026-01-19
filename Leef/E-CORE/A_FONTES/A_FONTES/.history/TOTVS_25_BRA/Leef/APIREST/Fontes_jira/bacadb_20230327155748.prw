
#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------------------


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
	Private aFrom2   := {"SZ2","SZ8"}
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
					MsgStop( "Atualização Realizada.", "UPDSZ8" ) //"Atualização Realizada."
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
	Local   aRecnoSM0 := {}
	Local   lOpen     := .F.
	Local   lRet      := .T.
	Local   nI        := 0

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
					MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." ) //"Atualização da empresa "###" não efetuada."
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
					elseIf AllTrim( aEstrut[nJ] ) == "X2_CHAVE"
						FieldPut( FieldPos( aEstrut[nJ] ), aFrom2[2])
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
	Local nSeqAtu   := 0
	Private aFields := {}
	aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
		{ "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
		{ "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
		{ "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
		{ "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
		{ "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
		{ "X3_AGRUP"  , 0 }, { "X3_PYME"   , 0 } }
	aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )
	nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
	nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
	nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
	nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
	nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
	SX3->(dbSetOrder( 1 ))
	SX3->(dbSeek( aFrom2[1] , .T. ))
	Do While !(SX3->(Eof())) .and. alltrim(SX3->X3_ARQUIVO) == aFrom2[1]
		acampos:={}
		For nJ := 1 To Len( aEstrut )
			if nJ == nPosArq
				xConteudo := aFrom2[2]
			elseif nJ == nPosCpo
				xConteudo:= STRTRAN( SX3->(FieldGet( aEstrut[nJ][2])), 'Z2','Z8')
			else
				xConteudo:= SX3->(FieldGet( aEstrut[nJ][2]))
			endif
			aadd(acampos,xConteudo)
		Next nJ
		aAdd( aSX3,acampos)
		nSeqAtu := Val( RetAsc(  SX3->X3_ORDEM, 3, .F. ) )
		SX3->(DbSkip())
	Enddo
	nSeqAtu++
	cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )
	aAdd(aFields, {'Z8_EMPRE','C',2,0,"Empresa",cSeqAtu}) 	// Grupo de Empresa
	nSeqAtu++
	cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )
	aAdd(aFields, {'Z8_PROBLEM','C',150,0,"Problemas",cSeqAtu}) // Problema/Motivo da Não Integrção
	For nX := 1 To Len(aFields)
		aAdd( aSX3, { ;
			'SZ8'                 , ; //X3_ARQUIVO
		aFields[nX,6]                 , ; //X3_ORDEM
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
	aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )
	dbSelectArea( "SX3" )
	dbSetOrder( 2 )
	cAliasAtu := ""
	For nI := 1 To Len( aSX3 )
		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			SX3->( FieldPut(aEstrut[nJ][2], aSX3[nI][nJ] ) )
		Next nJ
		dbCommit()
		MsUnLock()
	Next nI
Return NIL

Static Function FSAtuSIX(oPanel as object)
	Local aEstrut   := {}
	Local aSIX      := {}
	Local lAlt      := .F.
	Local lDelInd   := .F.
	Local nI        := 0
	Local nJ        := 0
	AutoGrLog("Ínicio da Atualização SIX" + CRLF ) //"Ínicio da Atualização"
	aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
		"DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }
	aAdd( aSIX, { ;
		'SZ8'                 , ; //INDICE
	'1'                  , ; //ORDEM
	'Z8_FILIAL+Z8_WORKLOG'                            , ; //CHAVE
	"WorkLog"                               , ; //DESCRICAO
	"WorkLog"                               , ; //DESCSPA
	"WorkLog"                               , ; //DESCENG
	'U'                  , ; //PROPRI
	''                  , ; //F3
	''                  , ; //NICKNAME
	'N'                  } ) //SHOWPESQ
	dbSelectArea( "SIX" )
	SIX->( dbSetOrder( 1 ) )
	For nI := 1 To Len( aSIX )
		lAlt    := .F.
		lDelInd := .F.
		If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
			RecLock( "SIX", .T. )
			For nJ := 1 To Len( aSIX[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
				EndIf
			Next nJ
		endif
		MsUnLock()
		dbCommit()
	Next nI
Return NIL




Static Function EscEmpresa()

//---------------------------------------------
// Parâmetro  nTipo
// 1 - Monta com Todas Empresas/Filiais
// 2 - Monta só com Empresas
// 3 - Monta só com Filiais de uma Empresa
//
// Parâmetro  aMarcadas
// Vetor com Empresas/Filiais pré marcadas
//
// Parâmetro  cEmpSel
// Empresa que será usada para montar seleção
//---------------------------------------------
Local   aRet      := {}
Local   aSalvAmb  := GetArea()
Local   aSalvSM0  := {}
Local   aVetor    := {}
Local   cMascEmp  := "??"
Local   cVar      := ""
Local   lChk      := .F.
//Local   lOk       := .F.
Local   lTeveMarc := .F.
Local   oNo       := LoadBitmap( GetResources(), "LBNO" )
Local   oOk       := LoadBitmap( GetResources(), "LBOK" )
Local   oDlg, oChkMar, oLbx, oMascEmp, oSay
Local   oButDMar, oButInv, oButMarc, oButOk, oButCanc

Local   aMarcadas := {}


If !MyOpenSm0(.F.)
	Return aRet
EndIf


dbSelectArea( "SM0" )
aSalvSM0 := SM0->( GetArea() )
dbSetOrder( 1 )
dbGoTop()

While !SM0->( EOF() )

	If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
		aAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL } )
	EndIf

	dbSkip()
End

RestArea( aSalvSM0 )

Define MSDialog  oDlg Title "" From 0, 0 To 280, 395 Pixel

oDlg:cToolTip := "Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", "Empresa" Size 178, 095 Of oDlg Pixel
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt "Todos" Message "Marca / Desmarca"+ CRLF + "Todos" Size 40, 007 Pixel Of oDlg;
on Click MarcaTodos( lChk, @aVetor, oLbx )

// Marca/Desmarca por mascara
@ 113, 51 Say   oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Máscara Empresa ( ?? )"  Of oDlg
oSay:cToolTip := oMascEmp:cToolTip

@ 128, 10 Button oButInv    Prompt "&Inverter"  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Inverter Seleção" Of oDlg
oButInv:SetCss( CSSBOTAO )
@ 128, 50 Button oButMarc   Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando" + CRLF + "máscara ( ?? )"    Of oDlg
oButMarc:SetCss( CSSBOTAO )
@ 128, 80 Button oButDMar   Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando" + CRLF + "máscara ( ?? )" Of oDlg
oButDMar:SetCss( CSSBOTAO )
@ 112, 157  Button oButOk   Prompt "Processar"  Size 32, 12 Pixel Action (  RetSelecao( @aRet, aVetor ), IIf( Len( aRet ) > 0, oDlg:End(), MsgStop( "Ao menos um grupo deve ser selecionado", "UPDTOT" ) ) ) ;
Message "Confirma a seleção e efetua" + CRLF + "o processamento" Of oDlg
oButOk:SetCss( CSSBOTAO )
@ 128, 157  Button oButCanc Prompt "Cancelar"   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ;
Message "Cancela o processamento" + CRLF + "e abandona a aplicação" Of oDlg
oButCanc:SetCss( CSSBOTAO )

Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos
Função auxiliar para marcar/desmarcar todos os ítens do ListBox ativo

@param lMarca  Contéudo para marca .T./.F.
@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} InvSelecao
Função auxiliar para inverter a seleção do ListBox ativo

@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} RetSelecao
Função auxiliar que monta o retorno com as seleções

@param aRet    Array que terá o retorno das seleções (é alterado internamente)
@param aVetor  Vetor do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaMas
Função para marcar/desmarcar usando máscaras

@param oLbx     Objeto do ListBox
@param aVetor   Vetor do ListBox
@param cMascEmp Campo com a máscara (???)
@param lMarDes  Marca a ser atribuída .T./.F.

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] := lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} VerTodos
Função auxiliar para verificar se estão todos marcados ou não

@param aVetor   Vetor do ListBox
@param lChk     Marca do CheckBox do marca todos (referncia)
@param oChkMar  Objeto de CheckBox do marca todos

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0
Função de processamento abertura do SM0 modo exclusivo

@author TOTVS Protheus
@since  17/08/2022
@obs    Gerado por EXPORDIC - V.7.3.1.1 EFS / Upd. V.5.2.1 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MyOpenSM0(lShared)
Local lOpen := .F.
Local nLoop := 0

If FindFunction( "OpenSM0Excl" )
	For nLoop := 1 To 20
		If OpenSM0Excl(,.F.)
			lOpen := .T.
			Exit
		EndIf
		Sleep( 500 )
	Next nLoop
Else
	For nLoop := 1 To 20
		dbUseArea( .T., , "SIGAMAT.EMP", "SM0", lShared, .F. )

		If !Empty( Select( "SM0" ) )
			lOpen := .T.
			dbSetIndex( "SIGAMAT.IND" )
			Exit
		EndIf
		Sleep( 500 )
	Next nLoop
EndIf

If !lOpen
	MsgStop( "Não foi possível a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return lOpen


//--------------------------------------------------------------------
/*/{Protheus.doc} LeLog
Função de leitura do LOG gerado com limitacao de string

@author TOTVS Protheus
@since  17/08/2022
@obs    Gerado por EXPORDIC - V.7.3.1.1 EFS / Upd. V.5.2.1 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function LeLog()
Local cRet  := ""
Local cFile := NomeAutoLog()
Local cAux  := ""

FT_FUSE( cFile )
FT_FGOTOP()

While !FT_FEOF()

	cAux := FT_FREADLN()

	If Len( cRet ) + Len( cAux ) < 1048000
		cRet += cAux + CRLF
	Else
		cRet += CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		cRet += "Tamanho de exibição maxima do LOG alcançado." + CRLF
		cRet += "LOG Completo no arquivo " + cFile + CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		Exit
	EndIf

	FT_FSKIP()
End

FT_FUSE()

Return cRet

