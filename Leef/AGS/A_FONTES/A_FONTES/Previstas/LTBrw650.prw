#include 'protheus.ch'
#include 'fwMVCDef.ch'

/*/{Protheus.doc} LT650I
Programa responsavel por abrir ler os dados da OP, gravar esses dados numa tabela temporaria pra usa-la posteriormente (funcao LTBrw650) para abrir MarkBrowse
@type function
@author Jan Ravier
@since 25/07/2021
/*/
user function LT650I

	local aCmpLT    := {}
	local aCmpSC2   := {}
	local aCmpTable := {}
	// local nCount    := 0
	local nField    := 0
	local nTamanho  := 0
	local nDecimal  := 0
	local cTipo     := ''
	local cAliasLT  := ''
	local cCampo    := ''
	local lGrava    := .T.
	local oTable

	private aDados := {}

	if SC2->C2_TPOP = 'F'
		// lGrava := .F.
	endif

	if lGrava

		// for nCount := 1 to SC2->(fCount())

		// 	cCampo := fieldName(nCount)

		//     /* Nao posso criar uma tabela com o nome dos campos iguais aos campos da SC2, então
		//     cou criar uma tabela com prefixo "LT", ex: LT_FILIAL, LT_NUM*/
		//     aAdd(aCmpLT,'LT'+ allTrim(subStr(cCampo,at('_',cCampo),10)))

		//     /* Aqui vou gravar nessse array o nome dos campos da SC2 pois vou precisar pra gravar
		//     os dados desses campos na tabela "LT" */
		//     aAdd(aCmpSC2,{allTrim(cCampo),allTrim(posicione('SX3',2,cCampo,'X3_INIBRW'))})

		// next nCount

		dbSelectArea('SX3')
		dbSetOrder(1)

		if dbseek('SC2')

			while !SX3->(eof()) .and. SX3->X3_ARQUIVO == 'SC2'

				cCampo := SX3->X3_CAMPO

				/* Nao posso criar uma tabela com o nome dos campos iguais aos campos da SC2, então
				cou criar uma tabela com prefixo "LT", ex: LT_FILIAL, LT_NUM*/
				aAdd(aCmpLT,'LT'+ allTrim(subStr(cCampo,at('_',cCampo),10)))

				/* Aqui vou gravar nessse array o nome dos campos da SC2 pois vou precisar pra gravar
				os dados desses campos na tabela "LT" */
				aAdd(aCmpSC2,{allTrim(cCampo),SX3->X3_CONTEXT,SX3->X3_INIBRW})

				dbSelectArea('SX3')
				dbSkip()

			enddo

		endif

		if type('__aDadosLT650I') == 'U'

			for nField := 1 to len(aCmpSC2)

                cCampo := aCmpSC2[nField][1]
                aDados := tamSx3(cCampo)

				if type('aDados') == 'A'

                    cTipo    := aDados[3]
                    nTamanho := aDados[1]
                    nDecimal := aDados[2]
                    
                    aAdd(aCmpTable,{aCmpLT[nField],cTipo,nTamanho,nDecimal})

				endif

			next nField

			if len(aCmpTable) > 0

                aAdd(aCmpTable,{'LT_RECNO','N',20,0})

                cAliasLT := getNextAlias()

                oTable := fwTemporaryTable():new(cAliasLT)
                oTable:setFields(aCmpTable)
                oTable:addIndex('1',{'LT_FILIAL','LT_NUM','LT_ITEM','LT_SEQUEN'})
                oTable:create()

                public __aDadosLT650I := array(5)

                __aDadosLT650I[1] := cAliasLT
                __aDadosLT650I[2] := aCmpLT
                __aDadosLT650I[3] := aCmpSC2
                __aDadosLT650I[4] := oTable
                __aDadosLT650I[5] := aCmpTable

			else
                lGrava := .F.
			endif

		else
            cAliasLT := __aDadosLT650I[1]
		endif

		if lGrava

            dbSelectArea(cAliasLT)
            recLock(cAliasLT,.T.)

			for nField := 1 to len(aCmpLT)

				if aCmpSC2[nField][2] == 'V' 
					/* Quando o campo eh virtual, executo o inicializador do browse pra alimentar o campo da tabela temporaria */
					if !empty(aCmpSC2[nField][3])
						(cAliasLT)->&(aCmpLT[nField]) := &(allTrim(aCmpSC2[nField][3]))
					endif					
				else
                	(cAliasLT)->&(aCmpLT[nField]) := SC2->&(aCmpSC2[nField][1])
				endif
			next nField

            (cAliasLT)->LT_OK    := ''
            (cAliasLT)->LT_RECNO := SC2->(recno())

            msUnlock()

		endif

	endif

return

/*/{Protheus.doc} LTBrw650
Programa responsavel por abrir MarkBrowse com todas OPs e OPIs geradas no batch
@type function
@author Jan Ravier
@since 25/07/2021
@param aParam, array, contem os dados necessarios para criacao do MarkBrowse. Os dados desse parametro eh montado no programa LT650I
					  [1] - Alia da tabela temporaria
					  [2] - Nomes dos campos da tabela temporaria
					  [3] - Nomes dos campos da tabela SC2
					  [4] - Objeto da tabela temporaria
					  [5] - Campos (nome, tipo, tamanho e decimal) da tabela temporaia
/*/
user function LTBrw650(aParam)

	local aCmpLT    := aParam[2]
	local aCmpSC2   := aParam[3]
	local aCmpTable := aParam[5]

	private cCadastro  := 'Ordens de Produção Previstas'
	private cMark      := getMark()
	private cAliasMark := aParam[1]
	private aCampos    := {}
	private aPosEnch   := {}
	private aRotina    := menuDef()
	private oTable     := aParam[4]
	private oMarkBrow  := nil

	fwMsgRun(,{ || ltLoadData(aCmpLT,aCmpSC2,aCmpTable) },'','Selecionando Ordens de Produção')

	oMarkBrow := fwMarkBrowse():new()

	oMarkBrow:setAlias(cAliasMark)
	oMarkBrow:setTemporary()
	oMarkBrow:setColumns(aCampos)
	oMarkBrow:setFieldMark('LT_OK')
	oMarkBrow:setMark(cMark,cAliasMark,'LT_OK')
	oMarkBrow:setDescription(cCadastro)
	oMarkBrow:setAllMark( { ||  fwMsgRun(,{ || markAll() },'','Marcado/Desmarcando registros')})

	oMarkBrow:activate()

	if type('oTable') <> 'U'
		oTable:delete()
		oTable := nil
	endif

return

/*/{Protheus.doc} ltLoadData
Programa responsavel por adicionar as colunas no markbrowse e carregar os dados necessarios para criacao do MarkBrowse
@type function
@author Jan Ravier
@since 25/07/2021
@param aCmpLT, array, Nomes dos campos da tabela temporaria
@param aCmpSC2, array, Nomes dos campos da tabela SC2
@param aCmpTable, array, Campos (nome, tipo, tamanho e decimal) da tabela temporaia
/*/
static function ltLoadData(aCmpLT,aCmpSC2,aCmpTable)

	local cCampoX3 := ''
	local cCampo   := ''
	local cTitulo  := ''
	local cPicture := ''
	local cTipo    := ''
	local nTamanho := 0
	local nDecimal := 0
	local nAlign   := 0
	local nField   := 0
	local nCmp     := 0

	for nCmp := 1 to len(aCmpTable)

		cCampo := allTrim(aCmpTable[nCmp][1])

		if allTrim(aCmpTable[nCmp][1]) == 'LT_RECNO'

			cTitulo  := allTrim(aCmpTable[nCmp][1])
			cPicture := ''
			nTamanho := 20
			nDecimal := 0
			cTipo    := 'N'
			nAlign   := 2

		else

			nField   := aScan(aCmpLT,allTrim(aCmpTable[nCmp][1]))
			cCampoX3 := aCmpSC2[nField][1]
			cTitulo  := fwX3Titulo(cCampoX3)
			cPicture := pesqPict('SC2',cCampoX3)
			nTamanho := tamSx3(cCampoX3)[1]
			nDecimal := tamSx3(cCampoX3)[2]
			cTipo    := tamSx3(cCampoX3)[3]
			nAlign   := if(cTipo = 'N',2,0)

		endif

		aAdd(aCampos, fwBrwColumn():New())

		aCampos[Len(aCampos)]:setData( &('{||' + cCampo + '}') )
		aCampos[Len(aCampos)]:setTitle(cTitulo)
		aCampos[Len(aCampos)]:setPicture(cPicture)
		aCampos[Len(aCampos)]:setSize(nTamanho)
		aCampos[Len(aCampos)]:setDecimal(nDecimal)
		aCampos[Len(aCampos)]:setAlign(nAlign)

	next nCmp

return

/*/{Protheus.doc} MenuDef
Monta as opcoes o browse
@type function
@author Jan Ravier
@since 25/07/2021
/*/
static function menuDef

	local aRotina := {}

	add Option aRotina Title 'Firmar OPs'  action 'u_ltFirmarOp()' Operation 4 Access 0
	add Option aRotina Title 'Alterar OPs' action 'u_ltAlteraOp()' Operation 4 Access 0
	add Option aRotina Title 'Excluir OPs' action 'u_ltExcluiOp()' Operation 4 Access 0

return aRotina

/*/{Protheus.doc} MenuDef
Monta as opcoes o browse
@type function
@author Jan Ravier
@since 25/07/2021
/*/
static function markAll

	dbSelectArea(cAliasMark)
	dbGoTop()

	while !(cAliasMark)->(eof())

		dbSelectArea(cAliasMark)
		recLock(cAliasMark, .F.)

		(cAliasMark)->LT_OK := iif((cAliasMark)->LT_OK == cMark,'  ',cMark)

		msUnlock()

		dbSelectArea(cAliasMark)
		dbSkip()

	enddo

	dbSelectArea(cAliasMark)
	dbGoTop()

	oMarkBrow:refresh()

return

/*/{Protheus.doc} ltFirmarOp
Programa responsavel por acionar programa que vai firmar as OPs
@type function
@author Jan Ravier
@since 25/07/2021
/*/
user function ltFirmarOp

	fwMsgRun(,{ || ltProc() },'','Firmando Ordens de Produção')

return

/*/{Protheus.doc} ltProc
Programa responsavel por firmar as OPs
@type function
@author Jan Ravier
@since 25/07/2021
/*/
static function ltProc

	private lMsErroAuto := .F.

	dbSelectArea(cAliasMark)
	dbGoTop()

	while !(cAliasMark)->(eof())

		if (cAliasMark)->LT_OK = cMark

			dbSelectArea('SC2')
			SC2->(dbGoTo((cAliasMark)->LT_RECNO))

			cProduto := SC2->C2_PRODUTO
			cOrdem   := SC2->C2_NUM + SC2->C2_ITEM + SC2->C2_SEQUEN

			aInf := {;
            /* Produto inicial          */ {'MV_PAR01',cProduto},;
            /* Produto final            */ {'MV_PAR02',cProduto},;
            /* OP inicial               */ {'MV_PAR03',cOrdem },;
            /* OP final                 */ {'MV_PAR04',cOrdem },;
            /* Data de entrega inicial  */ {'MV_PAR05',cToD('01/01/2011')},;
            /* Data de entrega final    */ {'MV_PAR06',cToD('31/12/2049') },;
            /* Data de inicio inicial   */ {'MV_PAR07',cToD('01/01/2011') },;
            /* Data de inicio final     */ {'MV_PAR08',cToD('31/12/2049')},;
            /* Firma OPIs 1=Sim | 2=Nao */ {'MV_PAR09',1 }}

			mata651(aInf,4)

			if lMsErroAuto
				mostraErro()
			endif

		endif

		dbSelectArea(cAliasMark)
		dbSkip()

	enddo

	msgInfo('Processo finalizado',' ')

	closeBrowse()

return

/*/{Protheus.doc} ltAlteraOp
Funcao resposavel por executar o processamento da alteracao das ops
@type function
@author Jan Ravier
@since 31/08/2021
/*/
user function ltAlteraOp

	fwMsgRun(,{ || ltAltProc() },'','Alterando Ordem de Produção')

return

/*/{Protheus.doc} ltAlteraOp
Funcao resposavel por abrir a tela de alteraca e processar da alteracao das ops
@type function
@author Jan Ravier
@since 31/08/2021
/*/
static function ltAltProc

	local nRegistro := 0
	local nPopup    := nOR(WS_VISIBLE,WS_POPUP) /* Propriedade torna a tela sem bordas */
	local lContinua := .F.
	local lFecha    := .T.
	local cForn     := space(tamSx3('A2_COD')[1])
	local cLoja     := space(tamSx3('A2_LOJA')[1])
	local cNome     := space(tamSx3('A2_NOME')[1])

	dbSelectArea(cAliasMark)
	dbGoTop()

	while !(cAliasMark)->(eof())

		if (cAliasMark)->LT_OK = cMark

			nRegistro++
			nRegTemp := (cAliasMark)->(recno())
			nRegSC2  := (cAliasMark)->LT_RECNO

			dbSelectArea('SC2')
			dbGoTo(nRegSC2)

			

			cForn := SC2->C2_FORNEC
			cLoja := SC2->C2_LOJA
			cNome := posicione('SA2',1,xFilial('SA2') + cForn + cLoja,'A2_NOME')

		endif

		dbSelectArea(cAliasMark)
		dbSkip()

	enddo

	if nRegistro = 1

		/*          tFont():New(    cName,uPar2,nHeight,uPar4,lBold,uPar6,uPar7,uPar8,uPar9,lUnderline,lItalic) */
		oFontTxt := tFont():New('RaLEWAY',     ,     18,     ,  .F.,     ,     ,     ,     ,          ,       )
		oFontDsc := tFont():New('RaLEWAY',     ,     18,     ,  .T.,     ,     ,     ,     ,          ,       )

		/*       tDialog():new(nTop,nLeft,nBottom,nRight,cCaption,,,,  Par9,nClrText,nClrBack,,oTela,lPixel,,,,nWidth,nHeight,lTransp) */
		oTela := tDialog():new(0000,00000,0000250,000500,      '',,,,nPopup,        ,        ,,    ,   .T.,,,,      ,       ,     .T.)

		/* Painel responsavel pela "borda" da tela */
		/*                tPanel():new(nRow,nCol,cText, oWnd,oFont,lCentered,,nClrText, nClrBack,nWidth,nHeight,lLowered,lRaised) */
		oMainPnl       := tPanel():new(0001,0001,   '',oTela,     ,      .T.,,        ,CLR_WHITE,000001,0000001,        ,       )
		oMainPnl:align := CONTROL_ALIGN_ALLCLIENT /*Aqui defino o tamanho do painel. Vou usar todo espaco da tela*/
		oMainPnl:setCss('QFrame{background-color: white;border-radius: 12px ; border: 2px solid gray}') /* Vou setar css ao painel */

		nWidth  := oMainPnl:nClientWidth / 2 - 2
		nHeight := oMainPnl:nClientHeight / 2 - 12

		/* Painel para armazenar os objetos (sem css) */
		/*         tPanel():new(nRow,nCol,cText, oWnd,oFont,lCentered,,nClrText, nClrBack,nWidth,nHeight,lLowered,lRaised) */
		oObjPnl := tPanel():new(0010,0001,   '',oTela,     ,      .T.,,        ,         ,nWidth,nHeight,        ,       )
		oObjPnl:setCss('QFrame{border: none}') /* Vou setar css ao painel */

		/*          tBtnBmp2():New(nTop,          nLeft,nWidth,nHeight,  cResName1,,,,         bAction, oTela,  cMsg,bWhen,uPar13,) */
		oBtnSair := tBtnBmp2():New(0003,oTela:nWidth-23,000020,0000020,'BR_CANCEL',,,,{|| oTela:end()},oTela,'Sair',     ,   .T.,)

		/*          tSVG():new(nRow,               nCol,oParent,nWidth,nHeight,    cSVGTxt,lStretch)*/
		oIcoSave := tSVG():new(0006,               0006,   oTela,0000018,0000018,svgSave(),     .F.)
		oIcoSave:setCSS(fwCSSVerify(getClassName(oIcoSave),'QWidget','QWidget{border: none; background: transparent;}')) /*Seto CSS pros botoes*/
		oIcoSave:blClicked := {|| lContinua := valData(),oTela:end()} /*Acao ao clicar nos botoes*/
		oIcoSave:cToolTip := 'Salvar'

		/*       tGet():new(nRow,nCol,                              bSetGet, oWnd,Width,Height,cPict,                              bValid,ClrFore,nClrBack,   oFont,Par12,Par13,lPixel,Par15,Par16,When,Par18,Par19,bChange,ReadOnly,Password,Par23,  ReadVar,Par25,Par26,Par27,HasButton,NoButton,   ,   LabelText,LabelPos,oLabelFont,nLabelColor)*/
		oForn := tGet():new(0030,0012,{|u| If(pCount()>0,cForn := u,cForn)},oTela,   50,    20,     ,{|o| ltValForn('oForn',cForn,cLoja)},       ,        ,oFontTxt,     ,     ,   .T.,     ,  .F.,    ,     ,     ,       ,     .F.,     .F.,'SA2',         ,     ,     ,     ,      .T.,        ,.T.,'Fornecedor',       1,          ,           )
		oLoja := tGet():new(0060,0012,{|u| If(pCount()>0,cLoja := u,cLoja)},oTela,   38,    20,     ,{|o| ltValForn('oLoja',cForn,cLoja)},       ,        ,oFontTxt,     ,     ,   .T.,     ,  .F.,    ,     ,     ,       ,     .F.,     .F.,     ,         ,     ,     ,     ,      .T.,        ,.T.,'Loja'      ,       1,          ,           )
		oNome := tGet():new(0095,0012,{|u| If(pCount()>0,cNome := u,cNome)},oTela,  225,    20,     ,                                    ,       ,        ,oFontDsc,     ,     ,   .T.,     ,  .F.,    ,     ,     ,       ,     .T.,     .F.,     ,         ,     ,     ,     ,      .T.,        ,.T.,            ,        ,          ,           )

		oTela:activate(,,,.T.,{||lFecha .or. lContinua/*valida Saida*/},,{||/*Valida abertura da tela*/})

		if lContinua

			dbSelectArea('SC2')
			SC2->(dbGoTo(nRegSC2))

			recLock('SC2',.F.)

			SC2->C2_FORNEC := cForn
			SC2->C2_LOJA   := cLoja

			msUnlock()

			dbSelectArea(cAliasMark)
			(cAliasMark)->(dbGoTo(nRegTemp))

			recLock(cAliasMark,.F.)

			(cAliasMark)->LT_FORNEC := cForn
			(cAliasMark)->LT_LOJA    := cLoja

			msUnlock()

			oMarkBrow:refresh()

		endif

	elseif nRegistro = 0
		msgStop('Para realizar alterações você deve marcar ao menos um registro.','Atenção')
	else
		msgStop('Para realizar alterações você deve marcar somente um registro.','Atenção')
	endif

return

/*/{Protheus.doc} ltValForn
Funcao resposavel por validar o fornecedor selecionado pelo usuario
@type function
@author Jan Ravier
@since 31/08/2021
@param cCampo, character, nome do campo pelo qual o usuario alterou
@param cForn, character, codigo do fornecedor
@param cLoja, character, loja do fornecedor
/*/
static function ltValForn(cCampo,cForn,cLoja)

	local lRet := .T.

	/* Se o campo for do codigo do fornecedor e tiver conteudo, forco o focu no campo da loja */
	if cCampo == 'oForn' .and. !empty(cForn)
		oLoja:setFocus()
	endif

	if !empty(cForn) .and. !empty(cLoja)

		dbSelectArea('SA2')
		dbSetOrder(1)

		if dbSeek(xFilial('SA2') + cForn + cLoja)
			oNome:cText  := SA2->A2_NOME
			oNome:buffer := SA2->A2_NOME
			oNome:refresh()
		else
			lRet := .F.
		endif

	endif

return lRet

/*/{Protheus.doc} ltExcluiOp
Funcao resposavel por executar o processamento da exclusao das ops
@type function
@author Jan Ravier
@since 31/08/2021
/*/
user function ltExcluiOp

	fwMsgRun(,{ || ltExcProc() },'','Excluindo Ordens de Produção')

return

/*/{Protheus.doc} ltExcluiOp
Funcao resposavel por processar da exclusao das ops
@type function
@author Jan Ravier
@since 31/08/2021
/*/
static function ltExcProc

	local aDadosOP  := {}
	local aOPsDelet := {}
	local aOP       := {}
	local cFilOP    := ''
	local cNumOP    := ''
	local cIteOP    := ''
	local cSeqOP    := ''
	local nX        := 0

	private lMsErroAuto := .F.

	dbSelectArea(cAliasMark)
	dbGoTop()

	while !(cAliasMark)->(eof())

		if (cAliasMark)->LT_OK = cMark

			aDadosOP := {}

			dbSelectArea('SC2')
			SC2->(dbGoTo((cAliasMark)->LT_RECNO))

			aAdd(aDadosOP,{'C2_FILIAL' ,SC2->C2_FILIAL ,nil})
			aAdd(aDadosOP,{'C2_PRODUTO',SC2->C2_PRODUTO,nil})
			aAdd(aDadosOP,{'C2_NUM'    ,SC2->C2_NUM    ,nil})
			aAdd(aDadosOP,{'C2_ITEM'   ,SC2->C2_ITEM   ,nil})
			aAdd(aDadosOP,{'C2_SEQUEN' ,SC2->C2_SEQUEN ,nil})

			lMsErroAuto := .F.

			mata650(aDadosOP,5)

			if lMsErroAuto
				mostraErro()
			else

				/* Vou gravar nesse array as ops deletadas pra remover do browse posteriormente */
				aAdd(aOPsDelet,aDadosOP)

			endif

		endif

		dbSelectArea(cAliasMark)
		dbSkip()

	enddo

	if len(aOPsDelet) > 0

		for nX := 1 to len(aOPsDelet)

			aOP    := aOPsDelet[nX]
			cFilOP := aOP[aScan(aOP,{|x| allTrim(x[1]) == 'C2_FILIAL'})][2]
			cNumOP := aOP[aScan(aOP,{|x| allTrim(x[1]) == 'C2_NUM'})][2]

			/* Vou pegar o numero da OP deletada pra remove-la do browse */
			/* Como as ops filhas sao deletadas automaticamente quando a OP de sequencia 001 eh deletada */
			/* preciso verificar se as filhas da OP tambem estao deletadas */

			dbSelectArea(cAliasMark)
			dbSetOrder(1)

			if dbSeek(cFilOP + cNumOP)

				while !(cAliasMark)->(eof()) .and. (cAliasMark)->LT_FILIAL + (cAliasMark)->LT_NUM == cFilOP + cNumOP

					cIteOP := (cAliasMark)->LT_ITEM
					cSeqOP := (cAliasMark)->LT_SEQUEN

					dbSelectArea('SC2')
					dbSetOrder(1)
					/* Vou tentar posicionar na OP pra ver se realmente esta deletada */
					if !dbSeek(cFilOP + cNumOP + cIteOP + cSeqOP)

						/* Se nao achou a OP, quer dizer que ela ta deletada, entao vou deletar do browse tambem */
						dbSelectArea(cAliasMark)
						recLock(cAliasMark,.F.)

						(cAliasMark)->(dbDelete())

						msUnlock()

					endif

					dbSelectArea(cAliasMark)
					dbSkip()

				enddo

			endif

		next nX

		msgInfo('Processo finalizado',' ')

	else
		msgStop('Nenhum registro marcado.','Atenção')
	endif

	oMarkBrow:refresh()

return

/*/{Protheus.doc} svgSave
Funcao le SVG do botao de salvar
@author Jan Ravier
@return cRet, character, String contendo o SVG
/*/
static function svgSave

	local cRet := ''

	cRet += '<?xml version="1.0" encoding="utf-8"?> '
	cRet += '<svg xmlns="http://www.w3.org/2000/svg" '
	cRet += '  height="32" '
	cRet += '  width="32" '
	cRet += '  viewBox="0 0 32 32"> '
	cRet += '  <g> '
	cRet += '  <path id="path1" '
	cRet += '    transform="rotate(0,16,16) translate(0,1.3489990234375) scale(1,1)" '
	cRet += '    fill="#4588EA" d="M29.042969,18.955L23.935974,24.063003 21.518982,21.642006 20.575989,22.583 23.935974,25.942001 29.985962,19.897001z M25.281006,15.865003C28.974976,15.865003 32,18.890005 32,22.583 32,26.277 28.974976,29.302002 25.281006,29.302002 21.588013,29.302002 18.562988,26.277 18.562988,22.583 18.562988,18.890005 21.588013,15.865003 25.281006,15.865003z M16.515991,0L20.190002,0 20.190002,8.1180008 16.515991,8.1180008z M2.5189819,0L6.7879944,0 6.7879944,7.8380025C6.7879944,8.9980028,7.7279968,9.9380014,8.8880005,9.9380014L19.594971,9.9380014C20.755005,9.9380014,21.695007,8.9980028,21.695007,7.8380025L21.695007,0 24.588013,0 28.482971,3.8950015 28.482971,15.188001C27.500977,14.760999 26.419006,14.521002 25.281982,14.521002 20.835999,14.521002 17.219971,18.136999 17.219971,22.583 17.219971,24.768005 18.096008,26.750007 19.513,28.203003L2.5189819,28.203003C1.1279907,28.203003,0,27.076004,0,25.684006L0,2.5190015C0,1.1279986,1.1279907,1.9563436E-07,2.5189819,0z" /> '
	cRet += '  </g> '
	cRet += '</svg> '

return cRet
