#include 'protheus.ch'

/*/{Protheus.doc} ltImpTabPrc
Programa executado do ponto de entrada CM010BUT resposavel por importar arquivo com produtos para tabela de preco
@author Jan Ravier
@type function
/*/
user function ltImpTabPrc

	local nPopup    := nOR(WS_VISIBLE,WS_POPUP) /* Propriedade torna a tela sem bordas */

	private lFecha    := .F.
	private cSayArq   := 'Lendo arquivo'
	private cSayGrv   := 'Alimentando Grid'
	private cIcoWait  := svgWait()
	private cIcoCheck := svgCheck()

	private otlDlg,oPnl,oSayArq,oSayGrv,oProcArq,oProcGrv

	/*        tDialog():New(nTop,nLeft,nBottom,nRight,cCaption,Par6,Par7,Par8,  Par9,nClrText,nClrBack,,oWnd,lPixel,,,,nWidth,nHeight,lTransp) */
	otlDlg := tDialog():New(0000,00000,0000150,000250,      '',    ,    ,    ,nPopup,       0,        ,,    ,   .T.,,,,      ,       ,       )

	/*      tPanelCss():New(nRow,nCol,,  oWnd,,,,,,nWidth,nHeight,,) */
	oPnl := tPanelCss():New(0001,0001,,otlDlg,,,,,,000001,0000001,,)

	oPnl:Align := CONTROL_ALIGN_ALLCLIENT /* Tamanho do painel. Todo dialog */
	oPnl:SetCss('QFrame{border-radius: 2px ; border: 1px solid gray}')/* Vou setar css ao painel */

    /*         tSay():New(nRow,nCol,    Text,     oWnd,Picture,oFont,,,,lPixels,nClrText,nClrBack,nWidth,nHeight,,,,,,lHTML)*/
	oSayArq := tSay():New(0025,0010,{||cSayArq},otlDlg,       ,     ,,,,    .T.,        ,        ,      ,       ,,,,,,     )
	oSayGrv := tSay():New(0055,0010,{||cSayGrv},otlDlg,       ,     ,,,,    .T.,        ,        ,      ,       ,,,,,,     )

    /*          tSVG():New(nRow,nCol,oParent,nWidth,nHeight,cSVGTxt,lStretch)*/
	oProcArq := tSVG():New(0020,0085, otlDlg,000100,0000100,cIcoWait)
	oProcGrv := tSVG():New(0050,0085, otlDlg,000100,0000100,cIcoWait)

	oProcArq:setCSS(fwCSSVerify(getClassName(oProcArq),'QWidget','QWidget{border: none; background: transparent;}'))
	oProcGrv:setCSS(fwCSSVerify(getClassName(oProcGrv),'QWidget','QWidget{border: none; background: transparent;}'))

	otlDlg:activate(,,,.T.,{|| lFecha/*valida Saida*/},,{||leArquivo()/*Valida abertura da tela*/})

return

/*/{Protheus.doc} leArquivo
Le o arquivo, monta a tabela temporaria e alimenta a tabela
@author Jan Ravier
@type function
/*/
static function leArquivo

	local nRow        := 0
	local nC          := 0
	local cLinha      := ''
	local cAliasTmp   := ''
	local aStrutTable := {}
	local oTempTable

	private oXml
	private cTitulo   := 'Importar tabela de preço'
	private cArqXml   := ''
	private cError    := ''
	private cWarning  := ''

	/* Funcao abre tela para localizar o arquivo que deve ser importado */	
	cArqXml := cGetFile('(*.xml) |*.XML| ',cTitulo)

	if empty(cArqXml)
		lFecha := .T.
		otlDlg:end()
		return .F.
	endif

	ft_fUse(cArqXml)

	nContLin := ft_fLastRec()

	nnn  := 0
	nRow := 0
	cXml := ''

	ft_fGoTop()

	While !ft_fEof()

		nnn++

		oSayArq:cCaption := cSayArq + ' (' + cValToChar(round((nnn / nContLin) * 100,0)) + '%)'
		oSayArq:refresh()

		cLinha := ft_fReadLn()
		cXml   += cLinha + CRLF

		if '<Row' $ cLinha

			cXml := cLinha + CRLF

			/*Aqui vou validar se eh uma linha do excel. Eu sei que a primeira linha eh o cabec do grid e isso nao me interessa*/
			/*A segunda linha, eh o cabec dos dados e isso me interessa, quando for a linha 2, vou comecar a ler pra montar a tabela temporaria*/
			/*Da terceira linha pra braixo, sao os registros, entao vou ler pra gravar na tabela temporaria*/
			nRow++

			ft_fSkip()
			loop

		endif

		if '</Row>' $ cLinha

			oXML := xmlParser(cXml,'_',@cError,@cWarning)

			if nRow = 2

				if type('oXml:_row:_cell') <> 'U'

					if type('oXml:_row:_cell') == 'A'

						for nC := 1 to len(oXml:_row:_cell)

							if type('oXml:_row:_cell[' + cValToChar(nC) + ']:_data:text') <> 'U'

								cCampo := allTrim(subStr(oXml:_row:_cell[nC]:_data:text,1,at('(',oXml:_row:_cell[nC]:_data:text)-1))

								aAdd(aStrutTable,{cCampo,tamSx3(cCampo)[3],tamSx3(cCampo)[1],tamSx3(cCampo)[2]})

							endif

						next nC

					endif

				endif

				/*Busco o proximo alias disponivel*/
				cAliasTmp  := getNextAlias()

				/*Registro uma tabela temporaria com o alias*/
				oTempTable := fwTemporaryTable():new(cAliasTmp)

				/*Seto a estrutura da tabela*/
				oTemptable:setFields(aStrutTable)

				/*Crio a tabela temporaria*/
				oTempTable:create()

			elseif nRow >= 3

				if type('oXml:_row:_cell') <> 'U'

					if type('oXml:_row:_cell') == 'A'

						dbSelectArea(cAliasTmp)
						recLock(cAliasTmp,.T.)

						for nC := 1 to len(oXml:_row:_cell)

							if type('oXml:_row:_cell[' + cValToChar(nC) + ']:_data:text') <> 'U'

								if aStrutTable[nC][2] = 'D'

									(cAliasTmp)->&(aStrutTable[nC][1]) := cToD(oXml:_row:_cell[nC]:_data:text)

								elseif aStrutTable[nC][2] = 'N'

									/*Aqui faco um tratamento, pois ha valores nos campos float digitados direto via banco com tamanho e casas decimais maior que o permitido*/

									if type('oXml:_row:_cell[' + cValToChar(nC) + ']:_data:text') == 'N'
										nValor := oXml:_row:_cell[nC]:_data:text
									else
										nValor := val(oXml:_row:_cell[nC]:_data:text)
									endif

									/*Aqui eu pego o tamanho maximo permitido ja considerando as casas decimais e o ponto*/
									cValor := replicate('9',aStrutTable[nC][3] - aStrutTable[nC][4] - 1) + '.' + replicate('9',aStrutTable[nC][4])

									/*Se o valor foi maior, ajusto, se nao vai dar erro*/
									if nValor > val(cValor)
										nValor := val(cValor)
									endif

									(cAliasTmp)->&(aStrutTable[nC][1]) := nValor

								else

									(cAliasTmp)->&(aStrutTable[nC][1]) := oXml:_row:_cell[nC]:_data:text

								endif

							endif

						next nC

						msUnlock()

					endif

				endif

			endif

		endif

		ft_fSkip()

	Enddo

	ft_fUse()

	oProcArq:loadSVG(cIcoCheck)
	oProcArq:refresh()

	beginTran()
	grvTabPreco(cAliasTmp,aStrutTable)
	endTran()

	oProcGrv:loadSVG(cIcoCheck)
	oProcGrv:refresh()

	sleep(2000)

	lFecha := .T.

	otlDlg:end()

return

/*/{Protheus.doc} grvTabPreco
Funcao responsavel por gravar os dados na tabela de preco
@author Jan Ravier
@version 1.0
@param cAlias, character, Alias da tabela temporaria
@param aTable, array, Array contendo os campos da tabela temporaria
@type function
/*/
static function grvTabPreco(cAlias,aTable)

	local nC        := 0
	local nPosCampo := 0
	local nItem     := 0
	local uValor

	dbSelectArea(cAlias)
	dbGoTop()

	while !(cAlias)->(eof())

        //------------------
		// pesquisa item no grid
		nlinha:= ascan(aCols, {|a| a[2]==(cAlias)->AIB_CODPRO } )
		//------------------

		if nlinha==0

         	nItem++

			if nItem > len(aCols)

				/* Adiciono linhas no grid a partir do segundo registro */

				aAdd(aCols,array(len(aHeader)+1))
				aAdd(oGetDad:aCols,array(len(aHeader)+1))

				cCampo                               := 'AIB_ITEM'
				nPosCampo                            := aScan(aHeader,{|x| allTrim(x[2]) == cCampo })
				oGetDad:aCols[len(aCols)][nPosCampo] := strZero(nItem,tamSx3(cCampo)[1])

			endif

			nlinha := len(acols)

		endif

		for nC := 1 to len(aTable)

			cCampo    := aTable[nC][1]
			nPosCampo := aScan(aHeader,{|x| allTrim(x[2]) == cCampo })
			uValor    := (cAlias)->&(cCampo)

			if empty(uValor)

				/* Se o campo esta em branco, vou verificar se tem inicializador padrao */

				dbSelectArea('SX3')
				dbSetOrder(2)

				if dbSeek(cCampo)

					if !empty(SX3->X3_RELACAO)

						uValor := &(SX3->X3_RELACAO)

					endif

				endif		

			endif
			// oGetDad:aCols[len(aCols)][nPosCampo] := uValor
			oGetDad:aCols[nlinha][nPosCampo] := uValor

		next nC

		dbSelectArea(cAlias)
		dbSkip()

	enddo

	dbSelectArea(cAlias)
	dbCloseArea()

	oGetDad:refresh()

return

/*/{Protheus.doc} SvgWait
Codigo SVG de espera
@author Jan Ravier
@param cBGColor, characters, description
@type function
/*/
static function svgWait(cBGColor)

	Local cSVG := ''

	Default cBGColor := '#FFFFFF'

	cSVG := "<?xml version='1.0' standalone='no'?> <!DOCTYPE svg PUBLIC '-//W3C//DTD SVG 1.1//EN' " + Chr(13)
	cSVG += "'http://www.w3.org/Graphics/SVG/1.1/DTD/svg11.dtd'>" + Chr(13)
	cSVG += "<svg version='1.1' xmlns='http://www.w3.org/2000/svg'>" + Chr(13)
	cSVG += "<g transform='translate(18,18)' >" + Chr(13)
	cSVG += " <g transform='rotate(45)' >" + Chr(13)
	cSVG += " <circle fill='none' stroke='#424142' cx='0' cy='0' r='16' stroke-width='3' />" + Chr(13)
	cSVG += " <line x1='-13' y1='-13' x2='13' y2='13' stroke='"+ cBGColor +"' stroke-width='4' />" + Chr(13)
	cSVG += " <animateTransform attributeName='transform' type='rotate' values='0; 360'" + Chr(13)
	cSVG += " dur='2s' repeatCount='indefinite' rotate='auto'/>" + Chr(13)
	cSVG += " </g>" + Chr(13)
	cSVG += "</g>" + Chr(13)
	cSVG += "<circle fill='"+ cBGColor +"' cx='18' cy='18' r='11' stroke-width='3'/>" + Chr(13)
	cSVG += "<g transform='translate(18,18)' >" + Chr(13)
	cSVG += " <g transform='rotate(45)' >" + Chr(13)
	cSVG += "   <circle fill='none' stroke='#9C9A9C' cx='0' cy='0' r='11' stroke-width='3'/>" + Chr(13)
	cSVG += "   <circle fill='"+ cBGColor +"' cx='2' cy='0' r='11.5' stroke-width='3'/>" + Chr(13)
	cSVG += "   <line x1='0' y1='13' x2='2' y2='-12' stroke='"+ cBGColor +"' stroke-width='5' />" + Chr(13)
	cSVG += "   <line x1='2' y1='14' x2='4' y2='-14' stroke='"+ cBGColor +"' stroke-width='2' />" + Chr(13)
	cSVG += "   <line x1='4' y1='13' x2='6' y2='-13' stroke='"+ cBGColor +"' stroke-width='2' />" + Chr(13)
	cSVG += "   <animateTransform attributeName='transform' type='rotate' values='360; 0'" + Chr(13)
	cSVG += "    dur='1.3s' repeatCount='indefinite' rotate='auto'/>" + Chr(13)
	cSVG += " </g>" + Chr(13)
	cSVG += "</g>" + Chr(13)
	cSVG += "</svg>" + Chr(13)

	memoWrit('c:/temp/SvgWait.txt',cSVG)

return cSVG

/*/{Protheus.doc} SvgWait
Codigo SVG de processamento ok
@author Jan Ravier
@param cBGColor, characters, description
@type function
/*/
static function svgCheck()

	local cSVG := ''

	cSVG := "<?xml version='1.0' encoding='UTF-8' standalone='no'?>" + Chr(13)
	cSVG += "<svg viewBox='0 0 60 60' width='110' height='110' xmlns='http://www.w3.org/2000/svg'>" + Chr(13)
	cSVG += "   <g stroke='#2ca02c' stroke-width='2.3' fill='#fff'> " + Chr(13)
	cSVG += "      <circle cx='10' cy='10' r='8.5'/> " + Chr(13)
	cSVG += "   </g> " + Chr(13)
	cSVG += "   <g transform='scale(0.48) translate(9,10)' fill='#2ca02c'> " + Chr(13)
	cSVG += "      <path d='M20.285 2l-11.285 11.567-5.286-5.011-3.714 3.716 9 8.728 15-15.285z'/> " + Chr(13)
	cSVG += "   </g> "+ Chr(13)
	cSVG += "</svg> "+ Chr(13)

	memoWrit('c:/temp/SvgCheck.txt',cSVG)

return cSVG
