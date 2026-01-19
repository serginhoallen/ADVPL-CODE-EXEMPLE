#Include 'Totvs.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENA010  ³ Autor ³ william.gasparetto          ³ Data ³11/02/2016³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ³±±
±±³Descricao ³ Grava na Tabela SZ0 as informacoes da integracao do ws           ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Sintaxe   ³ ZENA010(cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus)³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Parametros³ cId     - Id da integracao                                       ³±±
±±³          ³ cRotina - Nome da Rotina em que foi chamada                      ³±±
±±³          ³ dData   - Data da gravacao                                       ³±±
±±³          ³ cHora   - Hora da gravacao                                       ³±±
±±³          ³ cDesc   - Descricao resumida                                     ³±±
±±³          ³ cObs   - Descricao detalhada                                    ³±±
±±³          ³ cTipo   - Tipo de operacao(GET, POST, PUT, DELETE)               ³±±
±±³          ³ cStatus - 1 = OK; 2 = ERRO                                       ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Retorno   ³                                                                  ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³ Uso      ³ Especifico para o cliente Zenvia                                 ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³                          ULTIMAS ALTERACOES                                 ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Programador ³ Data   ³ Motivo da Alteracao                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ZENA010(cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)

	Private aButtons 	:= {}
	Private cCadastro	:= "Log de Integração WS"
	Private aRotina  	:= MenuDef()
	Private aCores	:={	{ '(SZ0->Z0_STATUS = "1")',	'BR_VERDE'  },;
							{ '(SZ0->Z0_STATUS = "2")',	'BR_VERMELHO'}}

	dbSelectArea("SZ0")
	If !(FunName() = "ZENA010")
		A010SALV(cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)
	Else
		mBrowse(6,1,22,75,"SZ0",,,,,,aCores)
	EndIf

Return
//===============================================MENU===============================================||
		/*+---------------+
		  |Menu do mBrowse|
		  +---------------+*/
Static Function MenuDef()

	Local aRotina := {}

	aAdd(aRotina,{ "Pesquisar"		,"AxPesqui" 		, 0, 1})
	aAdd(aRotina,{ "Visualizar"		,"u_A010BROW"	, 0, 2})
	aAdd(aRotina,{ "Legenda"		,"u_A010LEG"		, 0, 7})

Return( aRotina )
//==============================================================================================||
User Function A010LEG()

	BrwLegenda("Legenda","Legenda", 	{{"BR_VERDE"		,"OK"},;
                                   				  {"BR_VERMELHO"	,"ERRO"}})

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A010SALV ³ Autor ³ william.gasparetto    ³ Data ³16/02/2016³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ³±±
±±³Descricao ³ Grava os parametros passados na tabela de Logs(SZ0)        ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A010SALV(cId, cRotina, dData, cHora, cDesc, cObs, cTipo, cStatus, cJson)

	RecLock( "SZ0", .T. )
		SZ0->Z0_FILIAL	:= xFilial('SZ0')
		SZ0->Z0_ID		:= cId
		SZ0->Z0_ROTINA	:= cRotina
		SZ0->Z0_DATA	:= dData
		SZ0->Z0_HORA	:= cHora
		SZ0->Z0_DESC	:= cDesc
		SZ0->Z0_OBS		:= cObs
		SZ0->Z0_TIPO	:= cTipo
		SZ0->Z0_STATUS	:= cStatus
		SZ0->Z0_JSONREC := cJson
	MsUnLock()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A010BROW ³ Autor ³ william.gasparetto    ³ Data ³16/02/2016³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ³±±
±±³Descricao ³ Gera um Browse para visualizacao do Log do WS              ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Parametros³                                                            ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Retorno   ³                                                            ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³ Uso      ³ Especifico para o cliente TOTVS                            ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function A010BROW()

	Local cObs := SZ0->Z0_OBS
	Local aAcho		:= {"NOUSER", "Z0_ID", "Z0_ROTINA", "Z0_DATA", "Z0_HORA", "Z0_DESC", "Z0_TIPO"} //Campos que aparecem no MsMGet
	Local aCpos		:= {}	//Campos que podem ser alterados no MsMGet

	oSize := FwDefSize():New()		//Calcula o valor total da tela
	oSize:AddObject( "MGET", 100, 20, .T., .T. )		//Ocupa 30% da Tela
	oSize:AddObject( "PANEL", 100, 80, .T., .T. )		//Ocupa 30% da Tela
	oSize:lProp := .T.	//Redimensiona os Objetos do oSize
	oSize:Process()	//Calcula o valor dos objetos e mantém na tela

	DEFINE MSDIALOG oDlg TITLE "Visualizar" FROM 	oSize:aWindSize[1],oSize:aWindSize[2] TO ;
    														oSize:aWindSize[3],oSize:aWindSize[4] PIXEL

	RegToMemory( "SZ0", .F.)
	oEnChoice:=MsMGet():New("SZ0", ,2 , , , ,aAcho , {	oSize:GetDimension("MGET","LININI"),;
												oSize:GetDimension("MGET","COLINI"),;
												oSize:GetDimension("MGET","LINEND"),;
												oSize:GetDimension("MGET","COLEND")},;
												aCpos, 3, , , ,oDlg , ,.T. )

	@oSize:GetDimension("PANEL","LININI"), oSize:GetDimension("PANEL","COLINI") TO;
	   oSize:GetDimension("PANEL","LINEND"), oSize:GetDimension("PANEL","COLEND") Label "" OF oDlg PIXEL

	oSay2:= TSay():New(77,10,{||'Detalhes: '},oDlg,,,,,,.T.,,,200,20)
	oMemo := tMultiget():new( 85, 10, {||cObs := SZ0->Z0_OBS  }, oDlg, 180, 130, , , , , , .T. )
	oMemo:lReadOnly := .T.

	ACTIVATE MSDIALOG oDlg ON INIT Eval({ || EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},.F.,aButtons)  })

Return


