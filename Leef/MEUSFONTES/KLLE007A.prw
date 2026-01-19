#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE007A
//Tela para impressao de etiquetas - Endereço
//Config impressora - altura 10, largura  8.5 - 180
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/

User Function KLLE007A()

	Local	 _cQuery		:= ""
	Local	 aPerg  		:= {}
	Local	 nn	         	:= 0
	Private  cPerg          := PadR("KLLEEF",Len( SX1->X1_GRUPO ))
	Private  _nReg      	:= 0
	Private lRefresh 		:= .T.

	aAdd( aPerg , { "01", "Produto De?"    , "mv_ch1", "C", 15 , 0, "MV_PAR01" ,"G","SB1","" ,""    ,""    ,""    ,""  ,""  ,""} )
	aAdd( aPerg , { "02", "Produto Ate?"   , "mv_ch2", "C", 15 , 0, "MV_PAR02" ,"G","SB1","" ,"ZZZZZZZZZZZZ"    ,""    ,""    ,""  ,""  ,""} )
	aAdd( aPerg , { "03", "Endereço De?"   , "mv_ch3", "C", 15,  0, "MV_PAR03" ,"G","SBFKLL" ,""    ,""    ,""    ,""    ,""  ,""  ,""} )
	aAdd( aPerg , { "04", "Endereço Ate?"  , "mv_ch4", "C", 15,  0, "MV_PAR04" ,"G","SBFKLL" ,"ZZZZZZZZZZZZ" ,""    ,""    ,""   ,""  ,""  ,""} )
	aAdd( aPerg , { "05", "Local De?"      , "mv_ch5", "C",  2,  0, "MV_PAR05" ,"G",""  ,""  ,""    ,""    ,""    ,""  ,""  ,""} )
	aAdd( aPerg , { "06", "Local Ate?"     , "mv_ch6", "C",  2,  0, "MV_PAR06" ,"G",""  ,""  ,"ZZZZZZZZZZZZ"    ,""    ,""    ,""  ,""  ,""} )
	aAdd( aPerg , { "07", "Lote Ate?"      , "mv_ch7", "C",  15, 0, "MV_PAR06" ,"G",""  ,""  ,"ZZZZZZZZZZZZ"    ,""    ,""    ,""  ,""  ,""} )
	aAdd( aPerg , { "08", "Lote Ate?"      , "mv_ch8", "C",  15, 0, "MV_PAR06" ,"G",""  ,""  ,"ZZZZZZZZZZZZ"    ,""    ,""    ,""  ,""  ,""} )


	dbSelectArea("SX1")
	dbSetOrder(1)
	For nn := 1 to Len( aPerg )
		If !dbSeek(cPerg + aPerg[nn,01] )

			RecLock("SX1",.T.)
			Replace ;
				X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
				X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
				X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
				X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
				X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
				X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
				X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
				X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15],;
				X1_Picture With aPerg[nn,16]
			MsUnlock()
		End
	Next nn

	If !Pergunte(cPerg,.T.)
		Return()
	Else

		_cQuery+="SELECT BF_PRODUTO, BF_LOCAL, BF_LOCALIZ,BF_LOTECTL,BF_QUANT"
		_cQuery+=" FROM "+RetSQLName("SBF")+" BF"
		_cQuery+=" WHERE BF_PRODUTO <= '"+MV_PAR01+ "'"
		_cQuery+=" AND BF_PRODUTO >='"+MV_PAR02+"'"
		_cQuery+=" AND BF_LOCALIZ BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
		_cQuery+=" AND BF_LOCAL BETWEEN  '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
		_cQuery+=" AND BF_LOTECTL BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"
		_cQuery+=" ORDER BY BF_LOCAL,BF_PRODUTO,BF_LOCALIZ, BF_LOTECTL"

		If (Select("TMP") <> 0)
			TMP->(DbCloseArea())
		EndIf

		TcQuery _cQuery New Alias "TMP"

		DbSelectArea("TMP")
		TMP->(DbGotop())

		If TMP->( EOF() )
			MsgInfo("Conforme parametros informados não foi encontrado nenhum registro!","Registros não encontrados")
			TMP->(dbCloseArea())
			Return()
		ELse
			dbSelectArea("TMP")
			//Contando os registros e voltando ao topo da tabela
			Count To _nReg
			TMP->(DbGoTop())
			DesenhaTela()
		EndIf

	EndIf

	If MsgYesNo("Deseja retornar para tela de parâmetros ?","Seleção de parâmetros")
		u_KLLE007A()
	EndIf

Return()


/*/{Protheus.doc} DesenhaTela
//Montando a tela de monitoramento
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/
Static Function DesenhaTela()

	Local cTitDialog	:= "Endereço- imp. etiquetas: "
	Local nOpcA			:= 0
	Local _y

	Private oDlgVis, oFldDados

	//botoes de legenda
	Private oBtnLSD1		:= Nil

	//botoes de pesquisa nos itens das getdados
	Private oPesqSS1		:= Nil

	//variaveis da aba ordens de servico
	Private aColSSBF 	:= {}
	Private oGDSBF		:= Nil
	Private aHeadSBF	:= {}
	Private aCols		:= {}
	Private _aBotao		:= {} //botoes EnchoiceBar

	Private oSize		:= nil
	Private aInfo		:= {}
	Private aPosObj		:= {}

	Private _lProces	:= .F.

	//cria aHeader e preencha aCols
	RptStatus({|| DadosSBF() },cTitDialog)

	//monta tela principal
	aSizeAut	:= MsAdvSize(,.F.,400)
	aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }

	oDlgVis 	:= 	MSDIALOG():New(aSizeAut[2],aSizeAut[1],aSizeAut[6],aSizeAut[5],cTitDialog,,,,,,,,,.T.)
	oDlgVis:lEscClose  := .T.
	oDlgVis:lMaximized := .T. //Maximizar a Janela

	//Objetos de tamanho da tela
	oSize := FwDefSize():New(.T.,,,oDlgVis)

	oSize:AddObject('HEADER',100,00,.T.,.F.)
	oSize:AddObject('GRID'  ,100,10,.T.,.T.)
	//oSize:AddObject('FOOT'  ,100,90,.T.,.F.)

	oSize:aMargins 	:= { 3, 3, 3, 3 }
	oSize:Process()

	aPosObj := {}
	aAdd(aPosObj,{oSize:GetDimension('HEADER', 'LININI'),oSize:GetDimension('HEADER', 'COLINI'),oSize:GetDimension('HEADER', 'LINEND'),oSize:GetDimension('HEADER', 'COLEND')})
	aAdd(aPosObj,{oSize:GetDimension('GRID'  , 'LININI'),oSize:GetDimension('GRID'  , 'COLINI'),oSize:GetDimension('GRID'  , 'LINEND'),oSize:GetDimension('GRID'  , 'COLEND')})
	//aAdd(aPosObj,{oSize:GetDimension('FOOT'  , 'LININI'),oSize:GetDimension('FOOT'  , 'COLINI'),oSize:GetDimension('FOOT'  , 'LINEND'),oSize:GetDimension('FOOT'  , 'COLEND')})

	Aadd( _aBotao, {"#Qtd Impres. = Qtd."  , {|| AtuImpQtd()}, "#Qtd. Impressão...", "#Qtd Impres. = Qtd." , {|| .T.}} )
	Aadd( _aBotao, {"#Qtd Impres. = 1"     , {|| AtuImp1()}, "#Qtd. Impressão = 1...", "#Qtd Impres. = 1." , {|| .T.}} )
	Aadd( _aBotao, {"#Zerando Qtd. Impres.", {|| AtuImp0()}, "#Zerando Qtd. Impres...", "#Zerando Qtd. Impres." , {|| .T.}} )

	//getdado
	oGDSBF 		:= MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],;
	/*GD_INSERT+GD_UPDATE+GD_DELETE+GD_UPDATE*/GD_UPDATE ,;//0
		,;
		,;
		,;
		{"QtdImp"},;
		,;
		9999,,,,oDlgVis,@aHeadSBF,@aColSSBF)

	ACTIVATE MSDIALOG oDlgVis CENTERED ON INIT EnchoiceBar(oDlgVis,{||nOpcA:=1,oDlgVis:End()},{||nOpcA:=0,oDlgVis:End()},,_aBotao)

	//caso o usuario clique no OK
	If (nOpcA == 1)

		If (_lProces <> .T.) //validando forcando para entrar somente

			//processamento posterior - confirmacao da tela
			//	_xnQtdImp := aScan(aHeadSBF, { |x| x[2] == "QtdImp"})
			_xnLCLIZ  := aScan(aHeadSBF, { |x| x[2] == "BF_LOCALIZ"})
			_xnLOCAL  := aScan(aHeadSBF, { |x| x[2] == "BF_LOCAL"})
			_xnQUANT  := aScan(aHeadSBF, { |x| x[2] == "BF_QUANT"})
			_xnPROD   := aScan(aHeadSBF, { |x| x[2] == "BF_PRODUTO"})
			_xnLOTE   := aScan(aHeadSBF, { |x| x[2] == "BF_LOTECTL"})



			For _y:= 1 to Len(oGDSBF:aCols)

				If (oGDSBF:aCols[_y][_xnQUANT] > 0)

					If (Alltrim(oGDSBF:aCols[_y][_xnLCLIZ]) <> "" )
						//_cCodBar := Posicione("SB1",1,xFilial("SB1") + oGDSBF:aCols[_y][_xnOPP],"B1_CODBAR")
						aadd(aCols,{oGDSBF:aCols[_y][_xnLCLIZ],;
							oGDSBF:aCols[_y][_xnQUANT],;
							oGDSBF:aCols[_y][_xnPROD],;
							oGDSBF:aCols[_y][_xnLOTE],;
							oGDSBF:aCols[_y][_xnLOCAL]})
						//oGDSBF:aCols[_y][_xnDOP],;
							//SUBSTR(oGDSBF:aCols[_y][_xnOP],2,10),;
							//_cCodBar ,;
							//oGDSBF:aCols[_y][_xnDtDig] ,;
							//	oGDSBF:aCols[_y][_xnQtdImp],;
							//oGDSBF:aCols[_y][_xnLCLIZ],;
							//oGDSBF:aCols[_y][_xFornece],;
							//oGDSBF:aCols[_y][_xLojaFor] })
					Else
						//_cCodBar := Posicione("SB1",1,xFilial("SB1") + oGDSBF:aCols[_y][_xnDOCP],"B1_CODBAR")
						aadd(aCols,{oGDSBF:aCols[_y][_xnLCLIZ],;
							oGDSBF:aCols[_y][_xnQUANT],;
							oGDSBF:aCols[_y][_xnPROD],;
							oGDSBF:aCols[_y][_xnLOTE],;
							oGDSBF:aCols[_y][_xnLOCAL]})
						//oGDSBF:aCols[_y][_xnDDoc],;
							//oGDSBF:aCols[_y][_xnLote],;
							//_cCodBar ,;
							//oGDSBF:aCols[_y][_xnDtDig],;
							//oGDSBF:aCols[_y][_xnQtdImp],;
							//oGDSBF:aCols[_y][_xnLCLIZ],;
							//oGDSBF:aCols[_y][_xFornece],;
							//oGDSBF:aCols[_y][_xLojaFor] })
					EndIf

					//_cCodBar := ""

				EndIf

			Next _y

			//verificando impressao etiqueta
			If (Len( aCols ) > 0)
				ProcesImp()
			EndIf

			_lProces := .T.

		Endif

	EndIf

Return()



/*/{Protheus.doc} DadosSBF
//Listando dados para a tela de monitoramento
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/
Static Function DadosSBF()

	Aadd(aHeadSBF, {;
		"Produto",;		//X3Titulo()
	"BF_PRODUTO",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("BF_PRODUTO")[1],;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN
	Aadd(aHeadSBF, {;
		"Endereço",;	 //X3Titulo()
	"BF_LOCALIZ",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("BF_LOCALIZ")[1] ,;	//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN

	Aadd(aHeadSBF, {;
		"Local",;	 //X3Titulo()
	"BF_LOCAL",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("BF_LOCAL")[1] ,;	//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN

	Aadd(aHeadSBF, {;
		"Lote",;		//X3Titulo()
	"BF_LOTECTL",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("BF_LOTECTL")[1],;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN

	Aadd(aHeadSBF, {;
		"Quantidade",;		//X3Titulo()
	"BF_QUANT",;  	//X3_CAMPO
	"@!",;		//X3_PICTURE
	TamSx3("BF_QUANT")[1],;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",; 			//X3_F3
	"R",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN

	//limpa aCols
	aColSSBF	:= {}

	ProcRegua(_nReg)

	Do While TMP->(!EOF())

		Aadd( aColSSBF,{ ;
			TMP->BF_PRODUTO,;
			TMP->BF_LOCALIZ,;
			TMP->BF_LOCAL,;
			TMP->BF_LOTECTL,;
			TMP->BF_QUANT,;
			})
		IncProc(Alltrim(TMP->BF_PRODUTO)+" "+alltrim(TMP->BF_LOCALIZ) +" "+ TMP->BF_LOCAL +" "+ cValtoChar(TMP->BF_QUANT)+" "+Alltrim(TMP->BF_LOTECTL))
		dbSelectArea("TMP")
		TMP->(dbSkip())

	EndDo

Return()


/*/{Protheus.doc} AtuImpQtd
//Atualiza Impressao conforme quantidade
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/
Static Function AtuImpQtd()

	Local _nQtdImp := aScan(aHeadSBF, { |x| x[2] == "QtdImp"})
	Local _nQuant  := aScan(aHeadSBF, { |x| x[2] == "BF_QUANT"})
	Local _x

	For _x:= 1 to Len(aColSSBF)
		aColSSBF[_x][_nQtdImp] := aColSSBF[_x][_nQuant]
	Next _x

	//getdado
	oGDSBF 		:= MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],;
		GD_UPDATE ,;
		,;
		,;
		,;
		{"QtdImp"},;
		,;
		9999,,,,oDlgVis,@aHeadSBF,@aColSSBF)

	oDlgVis:refresh()

Return()


/*/{Protheus.doc} AtuImp0
//zerando quantidade de impressao
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/
Static Function AtuImp0()

	Local _nQtdImp := aScan(aHeadSBF, { |x| x[2] == "QtdImp"})
	Local _x

	For _x:= 1 to Len(aColSSBF)
		aColSSBF[_x][_nQtdImp] := 0
	Next _x

	//getdado
	oGDSBF 	:= MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],;
		GD_UPDATE,;
		,;
		,;
		,;
		{"QtdImp"},;
		,;
		9999,,,,oDlgVis,@aHeadSBF,@aColSSBF)

	oDlgVis:refresh()

Return()


/*/{Protheus.doc} AtuImp
//zerando quantidade de impressao
@author Celso Rene
@since 24/06/2019
@version 1.0
@type function
/*/
Static Function AtuImp1()()

	Local _nQtdImp := aScan(aHeadSBF, { |x| x[2] == "QtdImp"})
	Local _x

	For _x:= 1 to Len(aColSSBF)
		aColSSBF[_x][_nQtdImp] := 1
	Next _x

	//getdado
	oGDSBF 	:= MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],;
		GD_UPDATE,;
		,;
		,;
		,;
		{"QtdImp"},;
		,;
		9999,,,,oDlgVis,@aHeadSBF,@aColSSBF)

	oDlgVis:refresh()

Return()


/*/{Protheus.doc} ProcesImp
//Processamento de impressao de etiquetas
@author Celso Rene
@since 26/06/2019
@version 1.0
@type function
/*/
Static Function ProcesImp()

	Local _cFonte            := "Courier"

	Private cFilePrint		:= "etiqueta_recebimento_"+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Private cPathInServer	:= "\spool\"
	Private cSession		:= GetPrinterSession()
	Private aDevice			:= {}
	Private lOk				:= .F.
	Private lExec			:= .F.

	Private nLin    		:= 0
	Private nLinBar 		:= 0
	Private nCol 			:= 0
	Private nColBar 		:= 0

	Private oPrinter	  		:= Nil
	Private oSetup  		:= Nil

	Private oFont08N		:= TFont():New(_cFonte,,08,.T.,.T.)
	Private oFont09N		:= TFont():New(_cFonte,,09,.T.,.T.)
	Private oFont10N		:= TFont():New(_cFonte,,10,.T.,.T.)
	Private oFont14N		:= TFont():New(_cFonte,,14,.T.,.T.)
	Private oFont22N		:= TFont():New(_cFonte,,22,.T.,.T.)

	aAdd(aDevice,"DISCO") // 1
	aAdd(aDevice,"SPOOL") // 2
	aAdd(aDevice,"EMAIL") // 3
	aAdd(aDevice,"EXCEL") // 4
	aAdd(aDevice,"HTML" ) // 5
	aAdd(aDevice,"PDF"  ) // 6

	nLocal       	:= 2 //If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
	nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
	cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
	nPrintType		:= aScan( aDevice,{|x| x == cDevice } )

	nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	oSetup := FWPrintSetup():New( nFlags , cFilePrint )

	oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
	oSetup:SetPropert(PD_ORIENTATION , nOrientation)
	oSetup:SetPropert(PD_DESTINATION , nLocal)
	oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})
	oSetup:SetPropert(PD_PAPERSIZE   , 6)

	lAdjustToLegacy := .F.
	lDisableSetup   := .T.
	lViewPDF        := .T.
	lPdfAsPng       := .T.

	nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	oSetup := FWPrintSetup():New( nFlags , cFilePrint )

	oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
	oSetup:SetPropert(PD_ORIENTATION , nOrientation)
	oSetup:SetPropert(PD_DESTINATION , nLocal)
	oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})
	oSetup:SetPropert(PD_PAPERSIZE   , 6)

	lAdjustToLegacy := .F.
	lDisableSetup   := .T.
	lViewPDF        := .T.
	lPdfAsPng       := .T.

	oPrinter := FWMSPrinter():New( cFilePrint ,IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )

	fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
	oPrinter:cPrinter := oSetup:aOptions[PD_VALUETYPE]
	oPrinter:SetPortrait()

	Processa( {|| lExec := R001Exec() }, "Imprimindo etiquetas" ,"Aguarde...." )

	If lExec
		oPrinter:Preview() // Abre preview do PDF
	EndIf

	FreeObj( oPrinter )
	FreeObj( oSetup )
	oPrinter   := Nil
	oSetup   := Nil

Return()


/*/{Protheus.doc} xImpEtiq
//Impressao de etiquetas - documento de entrada
@author Celso Rene
@since 25/06/2019
@version 1.0
@type function
/*/
Static Function xImpEtiq( cEndere, nQuant ,cProd,cLote, cLocal/*cCodProd, cDescProd, cLoteProd, cCodBar , cEmis , _cDoc , _cSer, _CFornece, _cLojaF*/ )

	Local i
	Local cDescProd := ""

	nCol 	:= 60
	nLin 	:= 66

	//_cCQ    := ""

	//Busca Forncedor (NOME)
	//DBSelectArea("SA2")
	//DBSetOrder(1)
	//DBSeek(xFilial("SA2")+_CFornece+_cLojaF)

	//_cFornece := ALLTRIM(SA2->A2_NOME)

	oPrinter:Say( nLin	, nCol 		, AllTrim(cProd)		, oFont22N)

	nMaxC := 25 //para a fonte 10
	nLind := mlcount(cValToChar(nQuant),nMaxC,,.t.)

	cDescProd := ALLTRIM(Posicione("SB1",1,xFilial("SB1")+cProd,"B1_DESC"))

	//DESCRICAO DO PRODUTO
	nLind := mlcount(AllTrim(cDescProd),nMaxC,,.t.)

	For i:=1 to 3
		nLin := nLin + 10
		oPrinter:Say(nLin,nCol, memoline(ALLTRIM(cDescProd),nMaxC,i,,.t.) ,oFont09N)
	Next i

	_cCQ := Posicione("SB1",1,xFilial("SB1") + cProd ,"B1_TIPOCQ")
	if (_cCQ == "Q")
		nLin := nLin + 13
		oPrinter:Say( nLin	, nCol	, "INSPECAO C.Q."  , oFont14N)
	endif

	nLin := 100
	oPrinter:Say( nLin 	, nCol		, "ENDEREÇO: "	   , oFont09N)
	oPrinter:Say( nLin	, nCol	+ 50, Alltrim(cEndere) , oFont09N)

	//Codigo de barras DOC
	nWidth		:= 1.75 //Numero da Largura da barra. Default 0.025
	nHeigth		:= 25   //Numero da Altura  da barra. Default 1.5
	nTotalWidth := 100

	nLin := nLin + 008
	oPrinter:Code128( nLin ,nCol + 010 , AllTrim(cLocal) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

	nLin := nLin + 27

//	cDescProd := ALLTRIM(Posicione("SB1",1,xFilial("SB1")+cProd,"B1_DESC"))
//
//	//DESCRICAO DO PRODUTO
//	nLind := mlcount(AllTrim(cDescProd),nMaxC,,.t.)
//
//	For i:=1 to 3
//		nLin := nLin + 10
//		oPrinter:Say(nLin,nCol, memoline(ALLTRIM(cDescProd),nMaxC,i,,.t.) ,oFont09N)
//	Next i

	//nLin := nLin + 10
	//oPrinter:Say( nLin  , nCol  	, "ENDEREÇO: " + cEndere  , oFont10N)
//
	//Codigo de barras PRODUTO
	nWidth		:= 1.75 //Numero da Largura da barra. Default 0.025
	nHeigth		:= 25   //Numero da Altura  da barra. Default 1.5
	nTotalWidth := 100

	cCodBar:=POSICIONE("SB1",1,xFilial("SB1")+alltrim(cProd),"SB1->B1_CODBAR")

	nLin := nLin + 010
	oPrinter:Say( nLin	, nCol 		, "CODIGO: " + AllTrim(cCodBar)	, oFont09N )
	nLin := nLin + 005
	oPrinter:Code128( nLin ,nCol + 010 , AllTrim(cCodBar) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

	//Codigo de barras LOTE
	nWidth		:= 1.75 //Numero da Largura da barra. Default 0.025
	nHeigth		:= 25   //Numero da Altura  da barra. Default 1.5
	nTotalWidth := 100

	nLin := nLin + 035
	oPrinter:Say( nLin	, nCol 		, "LOTE: " + AllTrim(cLote)	, oFont09N )
	nLin := nLin + 005
	oPrinter:Code128( nLin ,nCol + 010 , AllTrim(cLote) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

	//Imprime unidade de Medida
	_cUnidMed := POSICIONE("SB1",1,xFilial("SB1")+Alltrim(cProd),"SB1->B1_UM")
	nLin := nLin + 15 + 25
	oPrinter:Say(nLin,nCol, "Unid. Medida: " + _cUnidMed,oFont08N)

Return()


/*/{Protheus.doc} R001Exec
//Imprimindo etiquetas
@author Celso Rene
@since 26/06/2019
@version 1.0
@type function
/*/
Static Function R001Exec()

	Local nEtq		:= 0
	Local nEnd		:= 0

	ProcRegua( Len( aCols ) )

	For nEnd := 1 To Len( aCols )

		If  aCols[nEnd][2] > 0 //Somente  imprime se a quantidade for maior que zero.

			For nEtq := 1 To aCols[nEnd][2]

				IncProc()

				oPrinter:StartPage()

				xImpEtiq( aCols[nEnd][1], aCols[nEnd][2], aCols[nEnd][3],aCols[nEnd][4],aCols[nEnd][5])

				oPrinter:EndPage()

			Next nEtq

		Endif

	Next nEnd

Return( Len(aCols) > 0 )
