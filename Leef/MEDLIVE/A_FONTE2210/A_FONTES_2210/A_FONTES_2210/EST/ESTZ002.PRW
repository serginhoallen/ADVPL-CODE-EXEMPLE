#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "FONT.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³ANALISE   ºAutor  ³Paulo Soares       º Data ³  24/11/2011 º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ |conciliação             º±±
±±º          ³  Conciliação tabela spark                                º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ SC9                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ESTZ002()

	Local  cTitulo      //01->Titulo da Janela
	Local cAliasEnchoice //02->Alias da Enchoice
//	Local  uUndefinedPar  //03->Nao Usado (Para Compatibilizar com a Modelo3 Padrao equivalente a cAlias2)
	Local  aFieldsEnchoice//04->Array com campos da Enchoice
//	Local  uGdLinhaOk     //05->Linha OK na GetDados (Public Function or CodeBlock)
//	Local  uGdTudoOk     //06->Tudo Ok na GetDados  (Public Function or CodeBlock)
	Local  nOpcEnchoice   //07->nOpc da Enchoice
	Local  nOpcGetDados   //08->nOpc da GetDados
	//Local  cFieldOk       //09->Validacao para todos os campos da GetDados
	Local   lVirtual       //10->Permite visualizar campos virtuais na enchoice
	Local   nLinhas        //11->Numero Maximo de linhas na getdados
	Local   aAlteraEnchoice//12->Array com campos da Enchoice Alteraveis
//	Local   nFreeze        //13->Congelamento das colunas na GetDados
	Local   oEnchoice      //14->Objeto Enchoiche (MsMGet():New())
	STATIC  oGetDados      //15->Objeto GetDados (MsNewGetDados:New())
	Local  aAlteraGetDados//16->Array com campos da GetDados Alteraveis
///	Local   uGdDelOk       //17->Validar Delecao de Item na GetDados (Public Function or CodeBlock)
	Static  aGdHeader      //18->Array com os Campos da GetDados
	Static  aGdCols        //19->Array com os Itens da GetDados
//	Local  cGdAutFieldNum //20->Campo para Numeracao Automatica na GetDados (Sample:"+ZF_SEQ")
///	Local  aEncValid      //21->Array com campos que devem ser Validados na Enchoice
	//Local  aEncNotValid   //22->Array com campos que nao devem ser Validados na Enchoice
	//Local aButtons      //23->Array com os Botoes para a EnchoiceBar
	Local   lDlgPadSiga    //24->Dialog Padrao Siga
	Local  oDlg           //25->Objeto Dialog
	Local  aObjSize       //26->Coordenadas Para os Objetos Enchoice e GetDados
//	Local  cTudoOk        //27->String Com Funcao para o TudoOk da Enchoice
//	Local  bTudoOk        //28->Bloco para Validar Todas as Informacoes da GetDados e da Enchoice
//	Local   bSet15         //29->Bloco para Acao do Botao OK
//	Local bSet24         //30->Bloco para Acao do Botao Cancel
//	Local bMsDialogInit  //31->Bloco para a Inicializacao do Dialog
//	Local cAtela         //32->cAtela (Enchoice)
//	Local lNoFolder      //33->lNoFolder (Enhcoice)
	Local  lColumn        //34->Se os Dados ficarao em apenas uma coluna (Enchoice)
	Local  lDisableF3     //35->Desabilitar Consulta via Tecla F3 (Enchoice)
//	Local nColMens       //36->nColMens (Enchoice)
//	Local cMensagem      //37->cMensagem (Enchoice)
//	Local uSuperDel      //38->Funcao ou CodeBlock para executar SuperDel na GetDados

	Local aSvKeys:=GetKeys()
	Local bModelo3:={||Modelo3()}
	Local aAdvSize
	Local aInfoAdvSize
	Local aObjCoords
	Local lRet
	Local lActivate:=!(ValType("oDlg") =="O")
	Local lObjSize:=!(ValType(aObjSize) =="A")
	Local nOpca:=0
	Local nX:=0
	Local nReg:=0
	Private aTela
	Private aGets
	Private Altera:=.T.
	Private Inclui:=.T.
	Private aBotoes:={}
	Private oDlg
	Private lRefresh:=.T.
	DEFAULT nOpcEnchoice:=3
	DEFAULT nOpcGetDados:=3
	DEFAULT lVirtual:=.T.
	DEFAULT nLinhas:=9999
	DEFAULT lDlgPadSiga:=.F.
	SetMVValue("ESTZ002","MV_PAR01",Date()) //Atualizo o valor da terceira pergunta para a data de hoje
	SetMVValue("ESTZ002","MV_PAR02",Date()+30) //Atualizo o valor da terceira pergunta para a data de hoje
	SetMVValue("ESTZ002","MV_PAR07","'NESTLE'")



	iF !Pergunte("ESTZ002",.T.)
		FWAlertInfo("O Filtro n�o encontrou dados", "ATEN��O")
		Return NIL
	EndIf
	DO CASE
	CASE MV_PAR01>MV_PAR02
		FWAlertInfo("Data inicial menor que data final ", "ATEN��O")
		Return NIL
	CASE MV_PAR02-MV_PAR01>60
		FWAlertInfo("Opera��o n�o permitida para um intervalo de data superior a 60 dias ", "ATEN��O")
		Return NIL
	CASE MV_PAR02-MV_PAR01>30
		If !FWAlertNoYes("O Intervalo de datas � superior a 30 dias deseja continuar?", "T�tulo ESTZ002")
			Return NIL
		EndIf

	ENDCASE
	IF (;
			(lObjSize);
			.or.;
			(lActivate);
			)
		aAdvSize:=MsAdvSize(NIL,lDlgPadSiga)
		aInfoAdvSize:={aAdvSize[1],aAdvSize[2],aAdvSize[3],aAdvSize[4],0,0}
	EndIF
	IF (lActivate)
		oDlg:=MSDialog():New(0,aAdvSize[7],aAdvSize[6], aAdvSize[5],cTitulo,,,,nOr(WS_VISIBLE,WS_POPUP),,,,,.T.,,,,.F.)
		//DEFINE MSDIALOG oDlg TITLE cTitulo FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF GetWndDefault() PIXEL
	EndIF
	IF (lObjSize)
		aObjCoords:=Array(2)
		aObjCoords[1]:={000,080,.T.,.F.}
		aObjCoords[2]:={000,000,.T.,.T.}
		aObjSize:=MsObjSize(aInfoAdvSize,aObjCoords)
	EndIF
	cAliasEnchoice:="SC0"
	aFieldsEnchoice:={'C0_NUM','C0_TIPO','C0_OBS'}
	aAlteraEnchoice:={'C0_TIPO','C0_OBS'}
	lDisableF3:=.T.
	lVirtual:=.T.
	lColumn:=.F.
	oEnchoice:=MsMGet():New(;
		cAliasEnchoice,;    //01->cAlias->Alias da Tabela
	nReg,;              //02->nReg->Registro (Recno())
	nOpcEnchoice,;      //03->nOpc->Opcao retornada pelo aRotina
	NIL,;               //04->aCra
	NIL,;               //05->cLetras
	NIL,;               //06->cTexto
	aFieldsEnchoice,;   //07->aAcho->Array de Campos que aparecerao na Enchoice
	aObjSize[1],;       //08->aPos->Array com as Coordenadas da Enchoice
	aAlteraEnchoice,;   //09->aCpos->Array de Campos Alteraveis
	3,;                 //10->nModelo
	,;          //11->nColMens
	,;         //12->cMensagem
	,;           //13->cTudoOk->String Com Funcao para o TudoOk da Enchoice
	oDlg,;              //14->oWnd->Objeto Dialog para a Enchoice
	lDisableF3,;        //15->lF3->Desabilitar Consulta via Tecla F3
	lVirtual,;          //16->lMemoria->Se os Dados são de Memoria (DEFAULT) ou Arquivo
	lColumn,;           //17->lColumn->Se os Dados ficarao em apenas uma coluna
	,;            //18->cAtela
	;          //19->lNoFolder
	)
	aAlteraGetDados:={'XX_OK','B8_DTVALID','B8_PRODUTO','B8_LOCAL','B8_SALDO','B8_NUMLOTE','B8_LOTECTL','B8_DOC','B8_SERIE'}
	aGdHeader:={}
	aGdCols:={}
	aAdd(aGdHeader,{'','XX_OK','@BMP'   , 2, 0, '.F.' , '', 'C', '', 'V', '', '', '', 'V'})
	For nX=1 to Len(aAlteraGetDados)
		SX3->(DbSetOrder(2))

		If SX3->(DbSeek(aAlteraGetDados[nX]))
			Aadd(aGdHeader, {;
				X3TITULO(),;//X3Titulo()
			SX3->X3_CAMPO,;  //X3_CAMPO
			SX3->X3_PICTURE,;//X3_PICTURE
			SX3->X3_TAMANHO,;            //X3_TAMANHO
			SX3->X3_DECIMAL,;            //X3_DECIMAL
			SX3->X3_VALID,;            //X3_VALID
			SX3->X3_USADO,;            //X3_USADO
			SX3->X3_TIPO,;            //X3_TIPO
			SX3->X3_F3,;             //X3_F3
			SX3->X3_CONTEXT,;            //X3_CONTEXT
			SX3->X3_CBOX,;            //X3_CBOX
			SX3->X3_RELACAO,;            //X3_RELACAO
			SX3->X3_WHEN})            //X3_WHEN
		EndIf
	Next nX
//Exemplo de Chamada
	Processa({|| fSB8()}, "Aguarde...")

	iF Len(aGdCols)>0
		M->C0_NUM:=GETSXENUM('SC0','C0_NUM')
		M->C0_OBS:='VALIDADE CURTA'
		oGetDados:=MsNewGetDados():New(;
			aObjSize[2,1],;     //01->nTop->Linha Inicial
		aObjSize[2,2],;     //02->nLelft->Coluna Inicial
		aObjSize[2,3],;     //03->nBottom->Linha Final
		aObjSize[2,4],;     //04->nRight->Coluna Final
		,;      //05->nStyle:Controle do que podera ser realizado na GetDado
		,;        //06->ulinhaOK:Funcao ou CodeBlock para validar a edicao da linha
		,;         //07->uTudoOK:Funcao ou CodeBlock para validar todas os registros da GetDados
		,;    //08->cIniCpos:Campo para Numeracao Automatica
		aAlteraGetDados,;   //09->aAlter:Array unidimensional com os campos Alteraveis
		,;           //10->nfreeze:Numero de Colunas para o Freeze
		,;           //11->nMax:Numero Maximo de Registros na GetDados
		,;          //12->cFieldOK:
		,;         //13->usuperdel:Funcao ou CodeBlock para executar SuperDel na GetDados
		,;          //14->udelOK:Funcao,Logico ou CodeBlock para Verificar se Determinada Linha da GetDados pode ser Deletada
		oDlg,;              //15->oWnd:Objeto Dialog onde a GetDados sera Desenhada
		aGdHeader,;         //16->aParHeader:Array com as Informacoes de Cabecalho
		aGdCols;            //17->aParCols:Array com as Informacoes de Detalhes
		)
		IF (lActivate)

			ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar(oDlg,{|| fGrava(),oDlg:End() },{||oDlg:End()},,aBotoes) )

		EndIF

		RestKeys(aSvKeys,.T.)
		lRet:=(nOpca ==1)

	else
		FWAlertInfo("O Filtro n�o encontrou dados", "ATEN��O")

	EndIf
Return(lRet)
Static Function fSB8()
	Local aArea  := GetArea()
	Local nAtual := 0
	Local nTotal := 0
	Local Nx:=0
	lOCAL cQuery:=' '
	Local aColsIt:={}
	if SELECT("_SB8")>0
		dbselectarea("_SB8")
		_SB8->(DbCloseArea())
	endif
	cQuery:= "SELECT  (B8_SALDO-B8_EMPENHO) AS B8_SALDO, * FROM SB8010 "
	cQuery+= " INNER JOIN SB1010 ON B1_COD=B8_PRODUTO AND B1_FILIAL=B8_FILIAL"
	cQuery+= " WHERE SB8010.D_E_L_E_T_=' ' AND SB1010.D_E_L_E_T_=' ' "
	cQuery+=" AND  B8_SALDO-B8_EMPENHO >0 "
	cQuery+=" AND  B8_FILIAL='" + xFilial("SB8")+"'"
	cQuery+=" AND  B8_DTVALID >='"+ DTOS(MV_PAR01) + "' "
	cQuery+=" AND  B8_DTVALID <='"+ DTOS(MV_PAR02) + "' "
	cQuery+=" AND  B8_PRODUTO >='"+ (MV_PAR03) + "' "
	cQuery+=" AND  B8_PRODUTO <='"+ (MV_PAR04) + "' "
	cQuery+=" AND  B8_LOCAL >='"+ (MV_PAR05) + "' "
	cQuery+=" AND  B8_LOCAL <='"+ (MV_PAR06) + "' "
	If !Empty(MV_PAR07)
		cQuery+=" AND  B1_FABRIC NOT IN ("+ MV_PAR07 + ")"
	EndIf

	cQuery+=" ORDER BY   B8_DTVALID "

	TCQUERY cQuery NEW ALIAS "_SB8"
	//Conta quantos registros existem, e seta no tamanho da r�gua
	Count To nTotal
	ProcRegua(nTotal)

	//Percorre todos os registros da query
	_SB8->(DbGoTop())
	If _SB8->(!Eof())
		while _SB8->(! eof())
			aColsIt:={}
			For Nx:=1 To Len (aGdHeader)
				If aGdHeader[NX][2]=='XX_OK'
					aAdd(aColsIt, 'WFUNCHK')
				ElseIf aGdHeader[NX][2]=='B8_DTVALID'
					aAdd(aColsIt, STOD(&('_SB8->'+aGdHeader[NX][2] )))
				else
					aAdd(aColsIt, &('_SB8->'+aGdHeader[NX][2] ))
				EndIf
			Next Nx
			//Incrementa a mensagem na r�gua
			nAtual++
			IncProc("Analisando registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")

			aAdd(aColsIt, .F.)
			aAdd(aGdCols, aColsIt)
			_SB8->(dbSkip())
		Enddo
	ENDIF
	_SB8->(DbCloseArea())

	RestArea(aArea)
Return
Static Function fGrava()
	Local aOperacao := {}
	Local cNumero := '' //C0_NUM
	Local cProduto := ' '
	Local cLocal := ''//C0_LOCAL
	Local nQuant := 0 //C0_QUANT
	Local aLote := {}
	Local cLote
	Local cLotectl
	Local cLocal2
	Local cSerie

	Local nOpc := 1 //1 - Inclui, 2 - Altera, 3 - Exclui
	Local lReservOk := .T.
	Local nX:=0
	Local aColsAux := oGetDados:aCols
	Local aHeaderAux := oGetDados:aHeader
	Private aHeader := {}
	Private aCols := {}
	cNumero:= M->C0_NUM
	For nX=1 to len(aColsAux)
		If Empty(cNumero)
			cNumero:=GETSXENUM('SC0','C0_NUM')
		EndIf
		//MONTAGEM DO HEADER E ACOLS PARA CAMPOS CUSTOMIZADOS OU PADRAO
		aadd(aCOLS,aColsAux[nX][AScan(aHeaderAux, {|x| AllTrim(x[2]) == "B8_DTVALID"})])
		cLote :=padr(aColsAux[nX][AScan(aHeaderAux, {|x| AllTrim(x[2]) == "B8_NUMLOTE"})],tamsx3('B8_NUMLOTE')[1])
		cLotectl:=padr(aColsAux[nX][AScan(aHeaderAux, {|x| AllTrim(x[2]) == "B8_LOTECTL"})],tamsx3('B8_LOTECTL')[1])
		cLocal2 :=padr(aColsAux[nX][AScan(aHeaderAux, {|x| AllTrim(x[2]) == "B8_LOCAL"})],tamsx3('B8_LOCAL')[1])
		cSerie :=padr(aColsAux[nX][AScan(aHeaderAux, {|x| AllTrim(x[2]) == "B8_SERIE"})],tamsx3('B8_SERIE')[1])
		aLote     := {cLote ,cLotectl ,' ' ,' '}
		cProduto:=padr(aColsAux[nX][AScan(aHeaderAux, {|x| AllTrim(x[2]) == "B8_PRODUTO"})],tamsx3('B8_PRODUTO')[1])
		cLocal:=padr(aColsAux[nX][AScan(aHeaderAux, {|x| AllTrim(x[2]) == "B8_LOCAL"})],tamsx3('B8_LOCAL')[1])
		nQuant:=aColsAux[nX][AScan(aHeaderAux, {|x| AllTrim(x[2]) == "B8_SALDO"})]
		aOperacao:= {nOpc,'VD',cNumero,AllTrim(cUserName) , xFilial("SB8"),padr(M->C0_OBS,tamsx3('C0_OBS')[1])}
		MsAguarde({|| lReservOk := a430Reserv(aOperacao,cNumero,cProduto,cLocal,nQuant,aLote)}, "Aguarde", "Reservando produto "  + cProduto    )
		If lReservOk
			//Conout('Reserva cadastrada com Sucesso!')
			//C0_FILIAL+C0_NUM+C0_PRODUTO+C0_LOCAL
			DbSelectArea("SC0")
			DbSetOrder(1)
			IF SC0->(MsSeek(xFilial("SC0") + cNumero+cProduto+cLocal))
				While !SC0->(Eof()) .and. SC0->(C0_FILIAL+C0_NUM+C0_PRODUTO+C0_LOCAL) == xFilial("SC0") +cNumero+cProduto+cLocal
					If SC0->C0_LOTECTL==cLotectl
						RecLock("SC0",.F.)
						SC0->C0_VALIDA := aColsAux[nX][AScan(aHeaderAux, {|x| AllTrim(x[2]) == "B8_DTVALID"})]
						MsUnLock()
					EndIf
					SC0->(DbSkip())
				EndDo
			EndIf
			ConfirmSx8()
			cNumero:= ' '
		Else
			RollBackSX8()
			cNumero:= ' '
			FWAlertInfo("Erro ao reservaro produto " + cProduto  , "ATEN��O")
			//Conout('Problemas ao cadastrar reserva')
		EndIf
	Next Nx
Return  nil

