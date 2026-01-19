#include 'protheus.ch'
#include 'FWMVCDEF.CH'


//ZZ1

// ZXC  Cadastros de UGB X Subgrupo
//ZZ1_FILIAL
//ZZ1_UGB C 1
//ZZ1_SUBGRU C 1
//ZZ1_DESC C 80

// (1) ZZ1_FILIAL+ZXC_UGB+ZXC_SUBGRU                                                                                                                                   
// (2) ZZ1_FILIAL+ZXC_SUBGRU                                                                                                                                           
//AtualizaÁıes->Cadastros->Produtos->#UGB X SUB


// Cadastro de produtos
// SB1->B1_UGB C 1
//SB1->B1_SUBGRU C 1

//[09:46] Paulo Machado || Leef Tecnologia em Negocios
user function SUBUGB
// -------------------------------------------------------
Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
Local aRotAdic:={}
Local aButtons:={}
Private cString := "ZZ1"
//aAdd( aRotAdic, { "Duplica MesAno", "u_Duplica", 0 , 3} ) // opÁ„o que aparecer· no browse inicial da rotina
//aadd( aButtons,{'ALTERAR',u_mnugb(), 'Teste', 'Botao Teste'}) // botao que aparecer· no menu dentro da rotina
dbSelectArea("ZZ1")
dbSetOrder(1)
AxCadastro(cString,"Cadastro SUBGRUPO X UGB",cVldAlt,cVldExc, arotadic,,,,,,,abuttons)
Return


//FUN«√O PARA ATUALIZAR UGB SUBGRUPO

/*/{Protheus.doc} ATUUGBGRP
@type function
@author Jan Ravier/JP
@since 21/04/2021 - adapt 05/04/22
/*/
user function atuugb

	private cAlias     := 'SB1'
	private cCadastro  := 'Selecionando Produtos'
	private cMark      := getMark()
	private cAliasTmp  := getNextAlias()
	private cAliasMark := getNextAlias()
	Private aCpoInfo   := {}
	Private aCampos    := {}
	Private aCpoData   := {}
	private aRotina    := menuDef()
	Private oTable     := nil
	Private oMarkBrow  := nil

	fwMsgRun(,{ || fLoadData() },cCadastro,'Carregando dados')

	oMarkBrow := fwMarkBrowse():new()

	oMarkBrow:setAlias(cAliasMark)
	oMarkBrow:setTemporary()
	oMarkBrow:setColumns(aCampos)
	oMarkBrow:setFieldMark('TMP_OK')
	oMarkBrow:setMark(cMark,cAliasMark,'TMP_OK')
	oMarkBrow:setDescription(cCadastro)
	oMarkBrow:setAllMark( { ||  fwMsgRun(,{ || markAll() },'','Marcado/Desmarcando registros')})
	oMarkBrow:activate()

	if type('oTable') <> 'U'
		oTable:delete()
		oTable := nil
	endif

return

/*/{Protheus.doc} MenuDef
Monta as opcoes o browse
@type function
@author Jan Ravier/JP
@since 21/04/2021
/*/
static function menuDef

	local aRotina := {}

	//add Option aRotina Title 'Atualizar' action 'u_updManSB1()' Operation 4 Access 0
    add Option aRotina Title 'Atualizar' action 'u_updugbSB1()' Operation 4 Access 0

return aRotina

static function markAll

	dbSelectArea(cAliasMark)
	dbGoTop()

	while !(cAliasMark)->(eof())

		dbSelectArea(cAliasMark)
		recLock(cAliasMark, .F.)

		(cAliasMark)->TMP_OK := iif((cAliasMark)->TMP_OK == cMark,'  ',cMark)

		msUnlock()

		dbSelectArea(cAliasMark)
		dbSkip()

	enddo

	dbSelectArea(cAliasMark)
	dbGoTop()

	oMarkBrow:refresh()

return

/*/{Protheus.doc} fLoadData
Executa a query, monta a tebela temporarria e alimenta ela
@type function
@author Jan Ravier/JP
@since 21/04/2021
/*/
static function fLoadData

	local nI        := 0
	local nCount    := 0
	local nField    := 0
	local aFields   := {}
	local aFiltro   := {}
	local cDescPrd  := ''
	local cGrupPrd  := ''
	local cTipoPrd  := ''
	local cCodiPrd  := ''

	if type('oTable') <> 'U'
		oTable:delete()
		oTable := nil
	endif

	aFiltro := telaFiltro()

	if len(aFiltro) > 0

		cCodiPrd := aFiltro[1]
		cDescPrd := aFiltro[2]
		cGrupPrd := aFiltro[3]
		cTipoPrd := aFiltro[4]

		cWhere := '%'

		if !empty(cCodiPrd)
			cWhere += " and B1_COD = '" + cCodiPrd + "' "
		endif

		if !empty(cDescPrd)
			cWhere += " and B1_DESC like '%" + allTrim(cDescPrd) + "%' "
		endif

		if !empty(cGrupPrd)
			cWhere += " and B1_GRUPO = '" + cGrupPrd + "' "
		endif

		if !empty(cTipoPrd)
			cWhere += " and B1_TIPO = '" + cTipoPrd + "' "
		endif

		cWhere += '%'

	endif

	aCampos  := {}
	aCpoInfo := {}
	aCpoData := {}

	aAdd(aCpoData, {'TMP_OK','C' , 2, 0})

	beginSql alias cAliasTmp

	     //select SB1.B1_COD, SB1.B1_DESC, SB1.B1_TIPO, SB1.B1_GRUPO, SB1.B1_UM, SB1.B1_LOCPAD, SB1.B1_UCALSTD, SB1.B1_CUSTD, SB1.B1_UCOM, SB1.B1_UPRC, SB1.R_E_C_N_O_ RECTAB from %table:SB1% SB1 (NOLOCK) where B1_FILIAL = %xFilial:SB1% and SB1.%notdel% 
         select SB1.B1_COD, SB1.B1_DESC, SB1.B1_TIPO, SB1.B1_GRUPO, SB1.B1_UGB, SB1.B1_SUBGRU, SB1.B1_UM, SB1.B1_LOCPAD, 
          SB1.R_E_C_N_O_ RECTAB from %table:SB1% SB1 (NOLOCK) where B1_FILIAL = %xFilial:SB1% and SB1.%notdel% 

		 %exp:cWhere%

	endSQL

	aQuery := getLastQuery()
	cQuery := aQuery[2]

	memoWrit('c:/temp/fLoadDataugb.txt',cQuery)

	dbSelectArea(cAliasTmp)
	dbGoTop()

	for nCount := 1 to (cAliasTmp)->(fCount())

		aAdd(aFields,fieldName(nCount))

	next nCount

	for nField := 1 to len(aFields)

		cCmpSql := aFields[nField]

		dbSelectArea('SX3')
		dbSetOrder(2)

		if dbSeek(cCmpSql)

			cTitulo  := fwX3Titulo(cCmpSql)
			cPicture := SX3->X3_PICTURE
			nTamanho := tamSx3(cCmpSql)[1]
			nDecimal := tamSx3(cCmpSql)[2]
			cTipo    := tamSx3(cCmpSql)[3]
			nAlign   := if(tamSx3(cCmpSql)[3] = 'N',2,0)

		else

			cTitulo  := cCmpSql
			cTipo    := valtype((cAliasTmp)->&(cCmpSql))

			if !(cCmpSql $ 'R_E_C_N_O_' .or. cCmpSql $ 'D_E_L_E_T_' .or. cCmpSql $ 'R_E_C_D_E_L_' )

				if cCmpSql $ 'RECTAB'
					cPicture := ''
					nTamanho := 20
					nDecimal := 0
				else

					if cTipo = 'C'
						cPicture := '@!'
						nTamanho := 20
						nDecimal := 0
					elseif cTipo = 'N'
						cPicture := '@e 999,999.9999'
						nTamanho := 12
						nDecimal := 4
					elseif cTipo = 'D'
						cPicture := '@D'
						nTamanho := 10
						nDecimal := 0
					else
						cCmpSql := ''
					endif

				endif

			else
				cCmpSql := ''
			endif

			nAlign   := if(cTipo = 'N',2,0)

		endif

		if !empty(cCmpSql)

			aAdd(aCpoData,{cCmpSql,cTipo,nTamanho,nDecimal})

			aAdd(aCampos, FwBrwColumn():New())

			aCampos[Len(aCampos)]:SetData( &('{||' + cCmpSql + '}') )
			aCampos[Len(aCampos)]:SetTitle(cTitulo)
			aCampos[Len(aCampos)]:SetPicture(cPicture)
			aCampos[Len(aCampos)]:SetSize(nTamanho)
			aCampos[Len(aCampos)]:SetDecimal(nDecimal)
			aCampos[Len(aCampos)]:SetAlign(nAlign)

		endif

	next nField

	oTable := fwTemporaryTable():new(cAliasMark)
	oTable:setFields(aCpoData)
	oTable:create()

	dbSelectArea(cAliasTmp)
	dbGoTop()

	while !(cAliasTmp)->(eof())

		dbSelectArea(cAliasMark)
		recLock(cAliasMark, .T.)

		for nI := 2 to len(aCpoData)

			if aCpoData[nI][2] = 'D'
				(cAliasMark)->&(aCpoData[nI][1]) := sToD((cAliasTmp)->&(aCpoData[nI][1]))
			else
				(cAliasMark)->&(aCpoData[nI][1]) := (cAliasTmp)->&(aCpoData[nI][1])
			endif

		next nI

		(cAliasMark)->(msUnlock())

		dbSelectArea(cAliasTmp)
		dbSkip()

	enddo

	dbSelectArea(cAliasTmp)
	dbCloseArea()

	dbSelectArea(cAliasMark)
	dbGoTop()

return

user function updugbSB1
//static function updManTab

	local nPopup     := nOR(WS_VISIBLE,WS_POPUP) /* Propriedade torna a tela sem bordas */
	local lContinua  := .F.
	local lFecha     := .F.

	private cUGB   := " "
	private cSUBUGB:= " "

	private oTela,oPnl,oIcoSave,oIcoSair,oValor,oPercent

	/*       tDialog():new(nTop,nLeft,nBottom,nRight,cCaption,,,,  Par9,nClrText,nClrBack,,oWnd,lPixel,,,,nWidth,nHeight,lTransp) */
	oTela := tDialog():new(0000,00000,0000200,000145,      '',,,,nPopup,        ,        ,,    ,   .T.,,,,      ,       ,       )

	/*      tPanel():new(nRow,nCol,cText, oWnd,oFont,lCentered,,nClrText,nClrBack,nWidth,nHeight,lLowered,lRaised) */
	oPnl := tPanel():new(0001,0001,   '',oTela,     ,      .T.,,        ,        ,000001,0000001,        ,       )

	oPnl:align := CONTROL_ALIGN_ALLCLIENT /*Aqui defino o tamanho do painel. Vou usar todo espaco da tela*/
	oPnl:setCss('QFrame{border-radius: 1px ; border: 2px solid gray}') /* Vou setar css ao painel */

	/*          tSVG():new(              nRow,               nCol,oParent,nWidth,nHeight,       cSVGTxt,lStretch)*/
	oIcoSave := tSVG():new(oTela:nHeight/2-30,oTela:nWidth/2/2-12,   oTela,0000025,0000025,svgButCont(),     .F.)
	oIcoSair := tSVG():new(              0003,oTela:nWidth/2 - 16,   oTela,0000013,0000013,svgButSair(),     .F.)

	oIcoSave:setCSS(fwCSSVerify(getClassName(oIcoSave),'QWidget','QWidget{border: none; background: transparent;}')) /*Seto CSS pros botoes*/
	oIcoSair:setCSS(fwCSSVerify(getClassName(oIcoSair),'QWidget','QWidget{border: none; background: transparent;}')) /*Seto CSS pros botoes*/
	oIcoSave:blClicked := {|| lContinua := validaCampos(),oTela:end()} /*Acao ao clicar nos botoes*/
	oIcoSair:blClicked := {|| lFecha    := .T.,oTela:end()} /*Acao ao clicar nos botoes*/
	oIcoSave:cToolTip := 'Continuar'
	oIcoSair:cToolTip := 'Fechar'

	/*          tGet():new(nRow,nCol,                                         bSetGet, oWnd,Width,Height,                     cPict,Valid,ClrFore,nClrBack,oFont,,,lPixel,,Par16,   bWhen,,,          bChange,ReadOnly,Password,,ReadVar,,,,HasButton,NoButton,,   LabelText,LabelPos,oLabelFont,nLabelColor )*/
	oValor   := tGet():new(0020,0010,{|u| iIf(pCount() > 0, cUGB     := u, cUGB)}  ,oTela,  060,    14,pesqPict('SB1','B1_UGB'),     ,       ,        ,     ,,,   .T.,,  .F.,{||.T.,},,,{||valCampo('1')},     .F.,     .F.,,       ,,,,      .T.,        ,,'UGB'     ,       1,          ,            )
	oPercent := tGet():new(0050,0010,{|u| iIf(pCount() > 0, cSUBUGB  := u, cSUBUGB)},oTela,  060,    14,pesqPict('SB1','B1_SUBGRU'),     ,       ,        ,     ,,,   .T.,,  .F.,{||.T.,},,,{||valCampo('2')},     .F.,     .F.,,       ,,,,      .T.,        ,,'SUBGRUPO',       1,          ,            )

	oTela:activate(,,,.T.,{||lFecha .or. lContinua/*valida Saida*/},,{||/*Valida abertura da tela*/})

	if lContinua

		fwMsgRun(,{ || procUpd() },'','Processando atualizacao')

	endif

return

static function valCampo(cCampo)

	if cCampo = '1'

		cSUBUGB := ""

		if !empty(cUGB)

			oPercent:lReadOnly := .T.
			oPercent:bWhen     := {||.F.}

		else

			oPercent:lReadOnly := .F.
			oPercent:bWhen     := {||.T.}

		endif

		oPercent:refresh()

	else

		cUGB := ""

		if !empty(cSUBUGB)
			
			oValor:lReadOnly := .T.
			oValor:bWhen     := {||.F.}

		else

			oValor:lReadOnly := .F.
			oValor:bWhen     := {||.T.}
			
		endif

		oValor:refresh()

	endif

return

static function validaCampos

	local lRet := .T.

	if empty(cUGB) .and. empty(cSUBUGB)
		lRet := .F.
		msgStop('Por favor, preencha ao menos um dos campos.','Preenchimento obrigatùrio')
	endif

return lRet

static function svgButSair

	local cRet := ''

	cRet += '<?xml version="1.0" encoding="utf-8"?> '
	cRet += '<svg xmlns="http://www.w3.org/2000/svg" height="24" width="24" viewBox="0 0 24 24"> '
	cRet += '  <g> '
	cRet += '    <path id="path1" '
	cRet += '     transform="rotate(0,12,12) translate(6,6) scale(0.375,0.375)  " '
	cRet += '     fill="#C51414" '
	cRet += '     d="M4.306221,2.0226746C3.7084656,2.0226746 3.1109619,2.2404175 2.6759644,2.6759033 2.2399902,3.1119385 2,3.690918 2,4.3079834 2,4.9239502 2.2399902,5.5029297 2.6759644,5.9389648L12.029968,15.292969C12.420959,15.68396,12.420959,16.317017,12.029968,16.706909L2.6759644,26.062012C2.2399902,26.496948 2,27.075928 2,27.692993 2,28.30896 2.2399902,28.887939 2.6759644,29.323975 3.5459595,30.194946 5.065979,30.197021 5.9379883,29.323975L15.292969,19.969971C15.47998,19.781982 15.733948,19.677002 16,19.677002 16.265991,19.677002 16.519958,19.781982 16.70697,19.969971L26.061951,29.323975C26.93396,30.197021 28.453979,30.194946 29.323975,29.323975 29.759949,28.887939 30,28.30896 30,27.692993 30,27.075928 29.759949,26.496948 29.323975,26.062012L19.969971,16.706909C19.578979,16.317017,19.578979,15.68396,19.969971,15.292969L29.323975,5.9389648C29.759949,5.5029297 30,4.9239502 30,4.3079834 30,3.690918 29.759949,3.1119385 29.323975,2.6759033 28.453979,1.8049316 26.93396,1.8049316 26.061951,2.6759033L16.70697,12.029907C16.315979,12.419922,15.68396,12.419922,15.292969,12.029907L5.9379883,2.6759033C5.5019836,2.2404175,4.9039764,2.0226746,4.306221,2.0226746z M4.3079834,0C5.4580078,0,6.539978,0.44799805,7.3529663,1.2619629L16,9.907959 24.646973,1.2619629C25.459961,0.44799805 26.541992,0 27.691956,0 28.843994,0 29.925964,0.44799805 30.737976,1.2619629 31.552002,2.0739746 32,3.1560059 32,4.3079834 32,5.4580078 31.552002,6.539917 30.737976,7.3529053L22.091003,16 30.737976,24.647949C31.552002,25.459961 32,26.541992 32,27.692993 32,28.843018 31.552002,29.924927 30.737976,30.739014 29.924988,31.552002 28.843994,32 27.691956,32 26.541992,32 25.460999,31.552002 24.646973,30.739014L16,22.090942 7.3529663,30.739014C6.5390015,31.552002 5.4580078,32 4.3079834,32 3.1560059,32 2.0749512,31.552002 1.2619629,30.739014 0.44799805,29.924927 0,28.843018 0,27.692993 0,26.541992 0.44799805,25.459961 1.2619629,24.647949L9.9089966,16 1.2619629,7.3529053C0.44799805,6.539917 0,5.4580078 0,4.3079834 0,3.1560059 0.44799805,2.0739746 1.2619629,1.2619629 2.0739746,0.44799805 3.1560059,0 4.3079834,0z" /> '
	cRet += '  </g> '
	cRet += '</svg> '

return cRet

static function svgButCont

	local cRet := ''

	cRet += '<?xml version="1.0" encoding="utf-8"?> '
	cRet += '<svg xmlns="http://www.w3.org/2000/svg" height="48" width="48" viewBox="0 0 48 48"> '
	cRet += '  <g> '
	cRet += '    <path id="path1" '
	cRet += '     transform="rotate(0,24,24) translate(0,3.42749977111816) scale(1.5,1.5)  " '
	cRet += '     fill="#2F55D2" '
	cRet += '     d="M18.285034,0L32,13.71497 18.285034,27.43 18.285034,17.729008 0,17.729008 0,8.5849627 18.285034,8.5849627z" /> '
	cRet += '  </g> '
	cRet += '</svg> '

return cRet

static function procUpd

	local cUpdate := ''
	local cErro   := ''
	local lErro   := .F.
	//local nFator  := 0

	dbSelectArea(cAliasMark)
	dbGoTop()

	while !(cAliasMark)->(eof()) .and. !lErro

		incProc('Processando alteraÁ„o')

		if (cAliasMark)->TMP_OK = cMark

			If !empty(cUGB)

				cUpdate := "update SB1020 "
				cUpdate += "   set B1_UGB = '" + cUGB +"' "
				cUpdate += " where R_E_C_N_O_ = " + cValToChar((cAliasMark)->RECTAB)
			endif

			If !empty(cSUBUGB)

				cUpdate := "update SB1020 "
				cUpdate += "   set B1_SUBGRU = '" + cSUBUGB +"' "
				cUpdate += " where R_E_C_N_O_ = " + cValToChar((cAliasMark)->RECTAB)
			endif

			if tcSQLExec(cUpdate) < 0
				cErro := tcSqlError()
				lErro := .T.
			endif

		endif

		dbSelectArea(cAliasMark)
		dbSkip()

	enddo

	if lErro
		msgStop('Erro ao executar o update. Revise o script.' + CRLF + cErro,'Atencao')
	else
		msgINfo('AtualizaÁ„o realizada com sucesso.','Sucesso')
	endif

	closeBrowse()

return

static function telaFiltro

	local aParam := {}
	local aRet   := {}

	aAdd(aParam,{1,'Codigo do Produto'   ,space(tamSx3('B1_COD')[1])  ,'','','SB1','',0,.F.})
	aAdd(aParam,{1,'DescriÁ„o do produto',space(tamSx3('B1_DESC')[1]) ,'','',   '','',0,.F.})
	aAdd(aParam,{1,'Grupo do produto'    ,space(tamSx3('B1_GRUPO')[1]),'','','SBM','',0,.F.})
	aAdd(aParam,{1,'Tipo do Produto'     ,space(tamSx3('B1_TIPO')[1]) ,'','', '02','',0,.F.})

	if paramBox(aParam,'Filtrar produtos',@aRet,/* bOk */,/* aButtons */,/* lCentered */,/* nPosX */,/* nPosY */,/* oDlgWizard */,'',.F.,.F.)

		return aRet

	endif

return aRet
