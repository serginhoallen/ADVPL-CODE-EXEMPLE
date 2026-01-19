#Include 'Totvs.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ZENA060     ³ Autor ³ Leonir Donatti        ³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de Integracao de Contratos x Contatos                  ³±±
±±³          ³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ZENA060( )

	Private aButtons 	:= {}
	Private cCadastro	:= "Amarração Contrato x Contato"
	Private aRotina  	:= MenuDef()
	Private aCores	:= {	{ '(SZ2->Z2_STATUS = "A")',	'BR_VERDE'},;
						{ '(SZ2->Z2_STATUS = "I")',	'BR_PRETO'}}

	dbSelectArea("SZ2")
	mBrowse(6,1,22,75,"SZ2",,,,,,aCores)

Return( )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MenuDef     ³ Autor ³ Leonir Donatti        ³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montagem do Menu em Acoes Relacionadas.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef()                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef( )

	Local aRotina := {}

	aAdd( aRotina,{ "Pesquisar",	"AxPesqui",		0,		1} )		// botao chama a funcao pesquisar
	aAdd( aRotina,{ "Visualizar",	"U_A060VISUEXC",	0,		2} )		// botao chama a funcao visualizar
	aAdd( aRotina,{ "Incluir",		"U_A060INC",		0,		3} )		// botao chama a funcao incluir
	aAdd( aRotina,{ "Alterar",		"U_A060ALT",		0,		4} )		// botao chama a funcao alterar
	aAdd( aRotina,{ "Excluir",		"U_A060VISUEXC",	0,		5} )		// botao chama a funcao excluir

Return( aRotina )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A060INC  ³ Autor ³ Leonir Donatti	     	³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inclusão da Amarração Contrato x Contato                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A060INC()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 												                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³  								                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente Zenvia                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function A060INC( cAlias, nReg, nOpc )

	Local aAlter		:= { "Z2_CD_CONT","Z2_CONTAT","Z2_CPFCONT" }
	Local aAcho		:= { "NOUSER", "Z2_CODIGO", "Z2_NR_CTRO", "Z2_STATUS","Z2_ZENIMP","Z2_ZENINTE" }
	Local aCpos		:= { "Z2_CODIGO", "Z2_NR_CTRO", "Z2_STATUS","Z2_ZENIMP","Z2_ZENINTE" }
	Local aButtons	:= {}
	Local aCols		:= {}
	Local aHeader		:= {}

	Local oDlg
	Local oGetDados
	Local oSize
	Local oEnChoice

	A060HEAD( aHeader, aCols, .T. )	// Chama a função que popula os arrays do oGetDados

	oSize := FwDefSize():New()
   	oSize:AddObject( "MGET", 100, 30, .T., .T. )
   	oSize:AddObject( "GETDADOS",100, 70, .T., .T. )
   	oSize:lProp := .T.
   	oSize:Process()

    DEFINE MSDIALOG oDlg TITLE 'Incluir Amarração Contrato x Contato' FROM 	oSize:aWindSize[1],oSize:aWindSize[2] TO ;
     														oSize:aWindSize[3],oSize:aWindSize[4] PIXEL
	dbselectarea( cAlias )

	RegToMemory( cAlias, If( nOpc==3,.T.,.F. ) )

	oEnChoice := MsMGet():New( cAlias, nReg,nOpc,,,,aAcho,{	oSize:GetDimension( "MGET","LININI" ),;
																	oSize:GetDimension( "MGET","COLINI" ),;
																	oSize:GetDimension(" MGET","LINEND" ),;
																	oSize:GetDimension(" MGET","COLEND" )},;
																	aCpos, 3, , , ,oDlg , ,.T. )


	oGetDados := MsNewGetDados():New(	oSize:GetDimension( "GETDADOS","LININI" ),;
			                       		oSize:GetDimension( "GETDADOS","COLINI" ),;
			                       		oSize:GetDimension( "GETDADOS","LINEND" ),;
			                       		oSize:GetDimension( "GETDADOS","COLEND" ),;
			                       		GD_INSERT + GD_UPDATE + GD_DELETE , "AllwaysTrue","AllwaysTrue","++Z2_NUM",;
			                       		aAlter,0,,"AlwaysTrue","AllwaysTrue","AllwaysTrue",oDlg ,aHeader,aCols )

	ACTIVATE MSDIALOG oDlg ON INIT Eval( { || EnchoiceBar( oDlg,{ ||A060SALV( oGetDados,nOpc,aHeader,oDlg ) },{ ||oDlg:End( RollbackSX8() ) },.F.,aButtons ) } )

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A060ALT  ³ Autor ³ Leonir Donatti        | Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Alteracao da Amarração Contrato x Contato                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A060ALT ()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente Zenvia                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function A060ALT( cAlias, nReg, nOpc )

	//Local aAlter		:= { "Z2_CD_CONT","Z2_CONTAT","Z2_CPFCONT" }
	Local aAlter		:= { "Z2_CD_CONT","Z2_CONTAT","Z2_ZU5MAIL" }
	//Local aAcho		:= { "NOUSER", "Z2_CODIGO", "Z2_NR_CTRO", "Z2_STATUS","Z2_ZENIMP","Z2_ZENINTE","Z2_ZENDTAL","Z2_ZENHRAL" }
	Local aAcho		:= { "NOUSER", "Z2_CODIGO", "Z2_NR_CTRO", "Z2_STATUS" }
	Local aCpos		:= { "Z2_CD_CONT", "Z2_ZU5MAIL" }
	Local aButtons	:= {}
	Local aCols		:= {}
	Local aHeader		:= {}

	Local oDlg
	Local oGetDados
	Local oSize
	Local oEnChoice

	A060HEAD( aHeader, aCols, .F. )		// Chama a função que popula os arrays do oGetDados

	oSize := FwDefSize():New()
   	oSize:AddObject( "MGET", 100, 30, .T., .T. )
   	oSize:AddObject( "GETDADOS",100, 70, .T., .T. )
   	oSize:lProp := .T.
   	oSize:Process()

    DEFINE MSDIALOG oDlg TITLE 'Alterar Amarração Contrato x Contato' FROM	oSize:aWindSize[1],oSize:aWindSize[2] TO ;
     													 			oSize:aWindSize[3],oSize:aWindSize[4] PIXEL
	dbselectarea( cAlias )

	RegToMemory( cAlias, If( nOpc==3,.T.,.F. ) )

	oEnChoice := MsMGet():New( cAlias,nReg,nOpc,,,,aAcho,{	oSize:GetDimension( "MGET","LININI" ),;
														 			oSize:GetDimension( "MGET","COLINI" ),;
														  			oSize:GetDimension( "MGET","LINEND" ),;
														  			oSize:GetDimension( "MGET","COLEND" ) },;
														  			aCpos, 3, , , ,oDlg , ,.T. )


	oGetDados := MsNewGetDados():New(	oSize:GetDimension( "GETDADOS","LININI" ),;
			                       		oSize:GetDimension( "GETDADOS","COLINI" ),;
			                       		oSize:GetDimension( "GETDADOS","LINEND" ),;
			                       		oSize:GetDimension( "GETDADOS","COLEND" ),;
			                       		GD_INSERT + GD_UPDATE + GD_DELETE , "AllwaysTrue","AllwaysTrue","++Z2_NUM",;
			                       		aAlter,0,,"AlwaysTrue","AllwaysTrue","AllwaysTrue",oDlg ,aHeader,aCols )

	ACTIVATE MSDIALOG oDlg ON INIT Eval( { || EnchoiceBar( oDlg,{ ||A060SALV( oGetDados,nOpc,aHeader,oDlg ) },{ ||oDlg:End( RollbackSX8() ) },.F.,aButtons ) } )

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A060VISUEXC³ Autor ³ Leonir Donatti       ³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Exclusão/Visualização Amarração Contrato x Contato          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A060VISUEXC()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente Zenvia                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function A060VISUEXC( cAlias, nReg, nOpc )

	//Local aAcho		:= { "NOUSER", "Z2_CODIGO", "Z2_NR_CTRO", "Z2_STATUS","Z2_ZENIMP","Z2_ZENINTE","Z2_ZENDTAL","Z2_ZENHRAL" }
	Local aAcho		:= { "NOUSER", "Z2_CODIGO", "Z2_NR_CTRO", "Z2_STATUS" }
	Local aAlter		:= { }
	Local aCpos	   	:= { }
	Local aButtons	:= { }
	Local aCols		:= { }
	Local aAlter		:= { }
	Local aHeader		:= { }

	Local cTitulo
	Local oDlg
	Local oGetDados
	Local oSize
	Local oEnChoice

	A060HEAD( aHeader, aCols, .F. )	// Chama a função que popula os arrays do oGetDados

	oSize := FwDefSize():New()
   	oSize:AddObject( "MGET", 100, 30, .T., .T. )
   	oSize:AddObject( "GETDADOS",100, 70, .T., .T. )
   	oSize:lProp := .T.
   	oSize:Process()

	If nOpc == 2
		cTitulo := "Visualizar Amarração Contrato x Contato"
	ElseIf nOpc == 5
		cTitulo := "Excluir Amarração Contrato x Contato"
	EndIf

    DEFINE MSDIALOG oDlg TITLE cTitulo	FROM	oSize:aWindSize[1],oSize:aWindSize[2] TO ;
     												oSize:aWindSize[3],oSize:aWindSize[4] PIXEL
    dbselectarea( cAlias )

	RegToMemory( cAlias, If( nOpc==3,.T.,.F. ) )

	oEnChoice := MsMGet():New( cAlias,nReg,nOpc,,,,aAcho,{	oSize:GetDimension( "MGET","LININI" ),;
																	oSize:GetDimension( "MGET","COLINI" ),;
																	oSize:GetDimension( "MGET","LINEND" ),;
																	oSize:GetDimension( "MGET","COLEND" ) },;
																	aCpos, 3, , , ,oDlg , ,.T. )


	oGetDados := MsNewGetDados():New(	oSize:GetDimension( "GETDADOS","LININI" ),;
			                       		oSize:GetDimension( "GETDADOS","COLINI" ),;
			                       		oSize:GetDimension( "GETDADOS","LINEND" ),;
			                       		oSize:GetDimension( "GETDADOS","COLEND" ),;
			                       		GD_INSERT + GD_UPDATE + GD_DELETE , "AllwaysTrue","AllwaysTrue","++Z2_NUM",;
			                       		aAlter,0,,"AlwaysTrue","AllwaysTrue","AllwaysFalse",oDlg ,aHeader,aCols )
	ObjectMethod( oGetDados, "Disable()" )

	ACTIVATE MSDIALOG oDlg ON INIT Eval( { || EnchoiceBar( oDlg,{ ||A060EXCVISU( oGetDados,nOpc,aHeader,oDlg ) },{ ||oDlg:End( RollbackSX8() ) },.F.,aButtons ) } )

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A060EXCVISU  ³ Autor ³ Leonir Donatti     ³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Visualiza/Exclui Amarração Contrato x Contato               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                					  		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³  											   			           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente Zenvia                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A060EXCVISU( oGetDados,nOpc,aHeader,oDlg )

	Local nCnt	:= 1
	Local aArea := GetArea()

	If ( nOpc == 5 )

		dbSelectArea( "SZ2" )

		For nCont := 1 TO Len( oGetDados:aCols )

			If dbSeek(xFilial( "SZ2" ) + AllTrim( SZ2->Z2_CODIGO ) )

				RecLock( "SZ2",.F. )
					dbDelete()
				MsUnLock()

			EndIf

		Next( nCont )

		RestArea( aArea )

	EndIf

	oDlg:End()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A060SALV  ³ Autor ³ Leonir Donatti	       ³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Salva e Altera Amarração Contrato x Contato                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A060SALV()                   				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente Zenvia                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A060SALV( oGetDados,nOpc,aHeader,oDlg )

	Local aArea	:= GetArea()
	Local nCnt		:= 1
	Local lOk		:= .T.
	Local cCod		:= M->Z2_CODIGO
	Local cNum		:= M->Z2_NR_CTRO
	Local cStatus	:= M->Z2_STATUS
	Local cImp		:= M->Z2_ZENIMP
	Local cInte	:= M->Z2_ZENINTE

	Private nNum	:= aScan( aHeader,{ |x| x[2] = "Z2_NUM" } )
	Private nCont	:= aScan( aHeader,{ |x| x[2] = "Z2_CD_CONT" } )
	Private nNome	:= aScan( aHeader,{ |x| x[2] = "Z2_CONTAT" } )
	Private nCpf	:= aScan( aHeader,{ |x| x[2] = "Z2_CPFCONT" } )

	If nOpc = 3			// rotina de verificacao

		lOk := A060VERIF(oGetDados, nOpc, cCod, cNum )
	ElseIf nOpc = 4
		lOk := .T.
	ElseIf nOpc = 5							// rotina de exclusao

		dbSelectArea("SZ2")
		dbSetOrder(2)

			For nCnt := 1 TO Len(oGetDados:aCols)

				If dbSeek(xFilial("SZ2") + AllTrim(cNum) + AllTrim(oGetDados:aCols[nCnt][nCont]))
					RecLock("SZ2",.F.)
						dbDelete()
					MsUnLock()
				EndIf
			Next
			oDlg:End()
	EndIf

	If ((nOpc = 3 .OR. nOpc = 4) .AND. lOk)

		dbSelectArea("SZ2")
		dbSetOrder(2)

		For nCnt := 1 TO Len( oGetDados:aCols )

			If dbSeek( xFilial("SZ2") + cNum + oGetDados:aCols[nCnt][nCont])
				RecLock("SZ2",.F.)
			Else
				RecLock("SZ2",.T.)
			EndIf

				SZ2->Z2_FILIAL	:= xFilial("SZ2")
				SZ2->Z2_CODIGO	:= allTrim( cCod )
				SZ2->Z2_ZENDTAL	:= dDataBase
				SZ2->Z2_ZENHRAL	:= Time()
				SZ2->Z2_NR_CTRO	:= cNum
				SZ2->Z2_STATUS	:= cStatus
				SZ2->Z2_ZENIMP	:= cImp
				SZ2->Z2_ZENINTE	:= cInte
				SZ2->Z2_NUM		:= oGetDados:aCols[nCnt][nNum]
				SZ2->Z2_CD_CONT	:= oGetDados:aCols[nCnt][nCont]
				SZ2->Z2_CONTAT	:= oGetDados:aCols[nCnt][nNome]
				SZ2->Z2_CPFCONT	:= oGetDados:aCols[nCnt][nCpf]

				If nOpc = 4

					SZ2->Z2_ZENDTAL := dDataBase
					SZ2->Z2_ZENHRAL := Time()

				EndIf

         	MsUnLock()

			If aTail( oGetDados:aCols[nCnt] )

				RecLock( "SZ2",.F. )
					dbDelete()
				MsUnLock()

			EndIf
			confirmSX8( .T. )

		Next ( nCnt )

		oDlg:End()

	EndIf

	restArea(aArea)

Return
/*

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A060HEAD ³ Autor ³ Leonir Donatti	    	³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Popular o Array de header para utilizar no MsNewGetDados   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A060HEAD (aHeader, aCols, lOk)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aHeader (array vazio) ³ aCols(array vazio) ³ lOk (boleano) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³  retorna o aHeader (array de Header do MsNewGetDados       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente Zenvia                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A060HEAD( aHeader,aCols,lOk )

	Local cAliasTmp 	:= getNextAlias()
	Private cNome 	:= ""
	Private nUsado	:= 0

	dbSelectArea( "SZ2" )
	dbSelectArea( "SX3" )
	dbSetOrder(1)
	dbSeek( "SZ2" )

	While SX3->( !EOF() ) .And. ( X3_ARQUIVO == "SZ2" )

		// If ( AllTrim( X3_CAMPO ) $ "Z2_NUM|Z2_CD_CONT|Z2_CONTAT|Z2_CPFCONT")//Incluir esses campos no aHeader
		If ( AllTrim( X3_CAMPO ) $ "Z2_NUM|Z2_CD_CONT|Z2_CONTAT|Z2_SU5MAIL")//Incluir esses campos no aHeader

			If	X3USO( x3_usado ) .AND. cNivel >= x3_nivel

				nUsado := nUsado+1
				cNome  := AllTrim( X3_CAMPO )
				AADD( aHeader,{ x3Titulo(),	x3_campo,x3_picture,;
											x3_tamanho,x3_decimal,;
											x3_vlduser,x3_usado,;
											x3_tipo,"",x3_context } )

			EndIf

		EndIf
			SX3->( dbSkip() )
	EndDo

	If lOk

		AADD(aCols,Array(nUsado+1))
		aCols[1][Len(aHeader)+1] := .F.

		For nCntFor := 1 To nUsado

			If aHeader[nCntFor,2] = "Z2_NUM"
				aCols[1,nCntFor] := "001"
			Else
				aCols[1][nCntFor] := CriaVar(aHeader[nCntFor][2])
			EndIf

		Next nCntFor
// ---------------------------------- Esta Query popula o aCols --------------------------------------------------
	Else		//Popula o aCols

		cQuery := " SELECT	SZ2.Z2_NUM,"
		cQuery += " 			SZ2.Z2_CD_CONT,"
		cQuery += " 			SZ2.Z2_CONTAT,"
		cQuery += " 			SZ2.Z2_CPFCONT"
		//cQuery += " 			SZ2.Z2_SU5MAIL"
		cQuery += "       FROM " + RetSqlName("SZ2") + " SZ2,"
		cQuery += " WHERE SZ2.Z2_FILIAL = '"+xFilial("SZ2")+"'"
		cQuery += "   AND SZ2.Z2_CODIGO = " + SZ2->Z2_CODIGO
		cQuery += "   AND SZ2.D_E_L_E_T_<>'*' "
		cQuery += "   ORDER BY SZ2.Z2_NUM "
		cQuery := ChangeQuery(cQuery)

		dbUseArea( .T.,"TOPCONN",TcGenQry( ,,cQuery ),cAliasTMP,.F.,.T. )

		While ( cAliasTMP )->( !EOF() )
            /*
			AADD( aCols,{ ( cAliasTMP )->Z2_NUM,;
							( cAliasTMP )->Z2_CD_CONT,;
							( cAliasTMP )->Z2_CONTAT,;
							( cAliasTMP )->Z2_CPFCONT, .F. } )
            */
            
			AADD( aCols,{   ( cAliasTMP )->Z2_CD_CONT,;
							POSICIONE( "SU5", 1, XFILIAL("SU5") + SZ2->Z2_CD_CONT, "SU5->U5_CONTAT" ),;
							POSICIONE( "SU5", 1, XFILIAL("SU5") + SZ2->Z2_CD_CONT, "SU5->U5_EMAIL" ), ;
							.F. } )            
            
			( cAliasTMP )->( dbSkip() )

		EndDo

		( cAliasTMP )->( dbCloseArea() )

	EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A060VERIF ³ Autor ³ Leonir Donatti	       ³ Data ³23/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se os campos estão vazios                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A060VERIF()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³		      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna se os campos estao vazios 				           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente Zenvia                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A060VERIF(oGetDados, nOpc, cCod, cNum )

	Local lOk 		:= .T.
	Local nC	 	:= 1

	For nC := 1 to Len( oGetDados:aCols )

		If nOpc == 3

	   		dbSelectArea( "SZ2" )
	  		dbSetOrder(1)
			If (dbSeek( xFilial( "SZ2" ) + AllTrim( cCod ) ) .AND. lOk)

				Help( '',1,'Código Existente ',,'O código já está sendo usado, informe um código válido',1,0 )
				lOk :=  .F.

			EndIf
		EndIf

		If	( Empty( cCod ) ) .AND. lOk

			Help( '',1,'Código Vazio ',,'Não é possível inserir o registro sem o Código, informe um código válido',1,0 )
			lOk :=  .F.

		EndIf

 		If	( Empty( cNum ) ) .AND. lOk

			Help( '',1,'Nº Contrato Vazio ',,'Não é possível inserir o registro sem o nº do Contrato, informe um número válido',1,0 )
			lOk :=  .F.

		EndIf

		If ( Empty( oGetDados:aCols[nC][nCont] ) ) .AND. lOk

			Help( '',1,'Contato',,'Não é possível inserir o registro sem o código do contato, informe um código válido',1,0 )
			lOk :=  .F.

		EndIf

 	Next ( nC )

Return lOk
