#include "rwmake.ch"
#Include "Protheus.ch"
#INCLUDE "tbiconn.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "totvs.ch"
#include 'fileio.ch'

// Programa...: ZZX
// Autor......: Robert Koch
// Data.......: 29/05/2011
// Descricao..: Manutencao de arquivos XML de NF-e recebidos de fornecedores.
//
// Historico de alteracoes:
// 19/08/2011 - Robert - Tratamento para tacao de XML destinado a outras filiais.
//                     - Melhorada leitura de XML de cancelamentos de notas.
// 05/09/2011 - Robert - Nao preenchia completamente o campo ZZX_DOC quando havia poucas posicoes no XML.
// 06/12/2011 - Robert - Importava tags cNF e cCT como numero da nota, quando o correto eh usar as tags nNF e nCT.
//                     - VerIfica se o layout 'enviNFe' contem a tag 'infNFe' (alguns XML parecem nao conter esse nivel).
// 30/05/2012 - Robert - Adicionado suporte a versao 1.04 de CT-e.
//            /         - Conversao para UTF8 eventualmente gera caracteres especiais no inicio da string do XML.
// 25/06/2012 - Robert - Implementada funcionalidade de importacao automatica (batch)
//                     - Criado tratamento para tag TOMA03 em conhecimentos de frete.
//                     - Criado envio de e-mail de aviso de importacao cd XML de cancelamento.
// 04/07/2012 - Robert - Criado envio de e-mail de aviso de importacao cd XML de devolucao.
// 30/08/2012 - Robert - Implementado botao de consulta da chave na SEFAZ.
// 01/09/2012 - Robert - Apos importar arquivo jah faz a consulta da chave na SEFAZ.
// 31/10/2012 - Robert - Passa a aceitar retorno 150 (NF-e autorizada fora do prazo).
// 12/02/2013 - Elaine - Trata a variavel _F1CHVNFE como Private, setando-a antes de ir para as consistencias da geracao da NF, para o MT100TOK
//                       saber qual é a chave
// 16/05/2013 - Robert - Tratamento para quando o tomador do servico de frete eh um CPF e nao CNPJ.
// 20/06/2013 - Elaine - Inclui rotina para inclusao de ZZX por baixa de anexos por email
// 23/08/2013 - Robert - Passa a verificar se deve gerar nota tipo 'B'.
// 30/08/2013 - Leandro	- Considerar e importar também cancelamentos por evento e carta de correção. Foram criados campos para dIferenciar estes 2 eventos.
// 06/09/2013 - Leandro - Considera os 3 layouts dIferentes para eventos (cancelamento ou carta de correção) e grava motivo ou justIficativa na SYD
//

// --------------------------------------------------------------------------
User Function ZZX ()
	Local _aCores     := U_ZZXLG (.T.)
	Private cPerg     := "ZZX"
	Private aRotina   := {}
	Private cCadastro := "XML das NFe de entrada"

	_i:=1
	_ValidPerg ()
	pergunte (cPerg, .F.)
	aadd (aRotina, {"&Pesquisar",       "AxPesqui",    0, 1})
	aadd (aRotina, {"&Visualizar",      "AxVisual",    0, 2})
	aadd (aRotina, {"&Importar",        "U_ZZXI ()",   0, 3})
	aadd (aRotina, {"&Importa e Gera",        "U_ZZXML ()",   0, 3})
	//	aadd (aRotina, {"Importar - Email", "U_ZZXIE()",   0, 3})
	//	aadd (aRotina, {"Revalida XML",     "U_ZZXR ()",   0, 2})
	aadd (aRotina, {"&Gerar NF entr.",  "U_ZZXG ()",   0, 3})
	aadd (aRotina, {"&Excluir",         "U_ZZXE ()",   0, 5})
	aadd (aRotina, {"&Consulta Chave",  "U_ZZXCC (.F.)",  0, 5})
	aadd (aRotina, {"Pa&rametros",      "Pergunte (cPerg, .T.)", 0, 5})
	Private cString  := "ZZX"
	dbSelectArea(cString)
	dbSetOrder(1)
	mBrowse(,,,,cString,,,,,2, _aCores)
Return

// --------------------------------------------------------------------------
// Mostra legenda ou retorna array de cores, cfe. o caso.
User Function ZZXLG (_lRetCores)
	Local _aCores  := {}
	Local _aCores2 := {}
	Local _i:=1

	aadd (_aCores, {"SD1->(MsSeek(xFilial('SD1')+ZZX->ZZX_DOC+ZZX->ZZX_SERIE+ZZX->ZZX_CLIFOR+ZZX->ZZX_LOJA)) == .T.", 'BR_VERMELHO', 'NF gerada'})
	aadd (_aCores, {"SD1->(MsSeek(xFilial('SD1')+ZZX->ZZX_DOC+ZZX->ZZX_SERIE+ZZX->ZZX_CLIFOR+ZZX->ZZX_LOJA)) == .F.", 'BR_VERDE',    'NF nao gerada'})

	If ! _lRetCores
		For _i := 1 to len (_aCores)
			aadd (_aCores2, {_aCores [_i, 2], _aCores [_i, 3]})
		Next
		BrwLegenda (cCadastro, "Legenda", _aCores2)
	Else
		For _i = 1 to len (_aCores)
			aadd (_aCores2, {_aCores [_i, 1], _aCores [_i, 2]})
		Next
		Return _aCores
	EndIf
Return

// Exclusao.
User Function ZZXE ()
	Local _lContinua := .T.
	Local _sCodmemo  := ZZX->ZZX_CodMem
	Private altera   := .F.
	Private inclui   := .F.
	Private aGets    := {}
	Private aTela    := {}

	// Pesquisa no SF1 em vez de consultar o campo ZZX_NFGER por que a nota pode ter sido
	// digitada manualmente.
	If _lContinua
		sf1 -> (dbsetorder (1))  // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
		If sf1 -> (dbseek (xfilial ("SF1") + right (ZZX->ZZX_doc, tamsx3 ("F1_DOC")[1]) + ZZX->ZZX_serie + ZZX->ZZX_clIfor + ZZX->ZZX_loja + ZZX->ZZX_tipoNF, .F.))
			_lContinua = msgyesno ("Existe no sistema a nota fiscal referente a este XML. Deseja excluir o XML mesmo assim?")
		EndIf
	EndIf

	If _lContinua
		// Cria variaveis M->... para a enchoice (a funcao nao cria sozinha)
		RegToMemory ("ZZX", inclui, inclui)

		If AxDeleta ("ZZX", ZZX-> (recno ()), 5) == 2

			// Exclui campo memo.
			If ! Empty(_sCodMemo)
				CursorWait ()
				msmm (_sCodMemo,,,, 2,,, "ZZX", "ZZX_CODMEM")
				Cursorarrow ()
			EndIf
		EndIf
	EndIf
Return


// --------------------------------------------------------------------------
// Revalida arquivo XML.
User Function ZZXR ()
	//_logIni ()
	U_ZZXI (NIL,"","R",ZZX->(recno()),.F.)
	//_logFim ()
Return
// --------------------------------------------------------------------------
// Busca XML pela Chave. 20170411 - Adaljan Marques
User Function ZZXML()

	Local _cCHAVE 		:= Space(44)
	Local _cDestino		:= AllTrim(mv_par01)
	Local aFiles		
	Local _cFile		:= ""
	Local _nFileSize	:= 0
	Local nBtLidos		:= 0
	Local nOpc			:= 0
	Private nHdl  		:= 0

	DEFINE MSDIALOG oDlg TITLE "Busca pela Chave da NFe"	From 9,00 To 15,63 OF oMainWnd
	@ 001.4,001 SAY "Chave NFe: "   	Size 040,17 Of oDlg
	@ 001.0,005 MSGet _cCHAVE			Size 145,17 Of oDlg
	@ 001.1,050 BUTTON "OK"   			Size 30,15 ACTION ( nOpc := 1 , Close(oDlg))
	ACTIVATE MSDIALOG oDlg CENTERED

	If nOpc == 1
		aFiles := Directory(_cDestino+_cCHAVE+"*.XML", "D")
		For nArq = 1 To Len(aFiles)
			_cFile := AllTrim(_cDestino+aFiles[nArq,1])
			nHdl		:= fOpen(_cFile,0)
			_nFileSize 	:= fseek(nHdl,0,2)
			fSeek(nhdl,0,0)
			cBuffer		:= Space(_nFileSize)
			nBtLidos	:= fRead(nHdl,@cBuffer,_nFileSize)
			fClose(nHdl)
			If AT(Alltrim(_cCHAVE), AllTrim(cBuffer)) >0
				U_ZZXI (_cFile)
				U_ZZXG()
				Exit
			EndIf
		Next
	EndIf
Return 

// --------------------------------------------------------------------------
// Importacao de arquivo XML.
User Function ZZXI (_sArquivo, _sResultTo, _cImpEmail, _cRecno, lAutoE)
	Local   _cFilAnt   := ""
	Local   _lContinua := .T.
	Local   _sMsg      := ""
	Local   _cQuery    := ""
	Private _lAuto     := lAutoE
	Private altera     := .F.
	Private inclui     := .T.
	Private aGets      := {}
	Private aTela      := {}
	Private _lImportar := .F.
	Private _sArqOrig  := ""
	Private _ZZXTipoNF := ""  // Deixar Private para ser usada em inicializacao de campos.
	Private _ZZXDoc    := ""  // Deixar Private para ser usada em inicializacao de campos.
	Private _ZZXSerie  := ""  // Deixar Private para ser usada em inicializacao de campos.
	Private _ZZXCliFor := ""  // Deixar Private para ser usada em inicializacao de campos.
	Private _ZZXLoja   := ""  // Deixar Private para ser usada em inicializacao de campos.
	Private _ZZXArqXML := ""  // Deixar Private para ser usada em inicializacao de campos.
	Private _ZZXXML    := ""  // Deixar Private para ser usada em inicializacao de campos.
	Private _ZZXChave  := ""  // Deixar Private para ser usada em inicializacao de campos.
	Private _ZZXLayout := ""  // Deixar Private para ser usada em inicializacao de campos.
	Private _ZZXVersao := ""  // Deixar Private para ser usada em inicializacao de campos.
	Private _ZZXTpEven := ""
	Private _ZZXSeqEvt := ""
	Private _ZZXTxtEvt := ""
	Private _ZZXMemTxt := ""
	Private _ZZXJust   := ""
	Private _sFilDest  := ""
	Private _sFldImpor := "Importados"  // Pasta para arquivos ignorados.
	Private _sFldIgnor := "Ignorados"  // Pasta para arquivos ignorados.
	Private _lImEmail  := .F.
	Private _cAnexo    := ""
	Private _cStatus  := "2"

	//_logIni ()

	If Empty(_cImpEmail)
		_lImEmail := .F.
	Else
		_lImEmail := .T.
	EndIf

	// Se recebeu um nome de arquivo a importar, trata-se de rotina automatica e nao precisa abrir tela para o usuario.
	If _sArquivo != NIL //.and. _cImpEmail == NIL
		_log ("Iniciando importacao automatica do arquivo", _sArquivo)
		_lAuto = .T.
		_sArqOrig = _sArquivo
		processa ({|| _lImportar := _AndaLogo ("N", "")})
	Else
		If _cImpEmail == NIL

			_sArqOrig := cGetFile ("XML|*.XML", "Selecione arquivo", 0, AllTrim(mv_par01), .T., GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_NETWORKDRIVE)

			If ! Empty(_sArqOrig)
				processa ({|| _lImportar := _AndaLogo ("N", "")})
				//Processa( {|| U_TestSX3(aCampos) }, "Aguarde...", "Carregando definição dos campos...",.F.)
			EndIf
		Else

			If _cImpEmail == "R"  // Se estiver revalidando, bloquear registro para uma única pessoa mexer
				If ! softlock ("ZZX")
					If _lAuto
						_log ("Registro em uso por outra estacao.")
					Else
						u_help ("Registro em uso por outra estacao, aguarde!")
					EndIf
					_lContinua := .F.
				EndIf
			EndIf

			If _lContinua
				_sQuery := ""
				_sQuery += " SELECT ZZX_XML " //ZZX_CODMEM ARQ  "
				_sQuery +=   " FROM " + RetSQLName ("ZZX") + " ZZX "
				_sQuery +=  " WHERE D_E_L_E_T_ = ''"
				_sQuery +=    " AND R_E_C_N_O_ = '" + cvaltochar(_cRecno) + "'"

				_sBusca = GetNextAlias ()

				DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery), _sBusca,.F.,.F.)
				If !(_sBusca) -> (eof ())
					_cAnexo = (_sBusca) ->ZZX_XML//MSMM ((_sBusca) -> ARQ,,,,3)
				Else
					_lContinua := .F.
				EndIf
				(_sBusca) -> (dbclosearea ())
			EndIf

			If _lContinua
				processa ({|| _lImportar := _AndaLogo (_cImpEmail, _cRecno)})
			EndIf
		EndIf
	EndIf

	IF !Empty(_sArqOrig) .AND. _lImportar //20180504 - Acrescentado validação

		If (_lImportar .or. !_cImpEmail == NIL) .or. (!_lImportar .AND. _cImpEmail == NIL)   //_cImpEmail $ "R/E"
			If _cImpEmail == NIL  // Importa pela busca de arquivo em diretorio
				// Se for importacao automatica nao precisa abrir tela para o usuario.
				//If _lAuto
				If !_lImportar .and. _cStatus == '2'
					_cStatus := '3'
				EndIf
				Reclock ("ZZX", .T.)
				ZZX->ZZX_FILIAL := xFilial("ZZX")
				ZZX->ZZX_TIPONF := _ZZXTipoNF
				ZZX->ZZX_DOC    := _ZZXDoc
				ZZX->ZZX_SERIE  := _ZZXSerie
				ZZX->ZZX_CLIFOR := _ZZXCliFor
				ZZX->ZZX_LOJA   := _ZZXLoja
				ZZX->ZZX_XML    := _ZZXXml
				ZZX->ZZX_ARQXML := _ZZXArqXML
				ZZX->ZZX_CHAVE  := _ZZXChave
				ZZX->ZZX_LAYOUT := _ZZXLayout
				ZZX->ZZX_VERSAO := _ZZXVersao
				ZZX->ZZX_STATUS := _cStatus
				ZZX->ZZX_DTIMP  := Date()
				ZZX->ZZX_USER   := __CUSERID
				ZZX->ZZX_TPEVEN := _ZZXTpEven
				ZZX->ZZX_SEQEVT := _ZZXSeqEvt
				Msunlock ()
				_lContinua = .T.
				//Else
				//	_lContinua = axinclui ("ZZX", ZZX -> (recno ()), 3, NIL, "allwaystrue ()") == 1
				//EndIf

				If _lContinua
					CursorWait ()

					// Altera filial destino, se for o caso.
					If !Empty(_sFilDest)
						Reclock ("ZZX", .F.)
						ZZX->ZZX_FILIAL = _sFilDest
						Msunlock ()

						// Grava campo memo na filial de destino.
						_cFilAnt = cFilAnt
						cFilAnt = _sFilDest
						_ZZXXML := ZZX->ZZX_XML
						_ZZXJust := ZZX->ZZX_TXTEVT
						cFilAnt = _cFilAnt
					Else
						// Grava campo memo.
						_ZZXXML := ZZX->ZZX_XML
						_ZZXJust := ZZX->ZZX_TXTEVT
					EndIf
				EndIf
			Else   // Importa pela baixa de anexos de emails

				// Se já existir registro com a mesma chave e com protocolo e retorno sefaz, não atualiza
				_cQuery := ""
				_cQuery += "SELECT R_E_C_N_O_ REG, ZZX_DOC NF, ZZX_SERIE SERIE, ZZX_CLIFOR CLIFOR "
				_cQuery += " FROM " + RetSqlName("ZZX")
				_cQuery += " WHERE R_E_C_N_O_ <> '" + cvaltochar(_cRecno) + "' "
				_cQuery += "   AND D_E_L_E_T_ = ' ' "
				_cQuery += "   AND ZZX_CHAVE  = '" + _ZZXChave + "' "
				If !Empty(_sFilDest)
					_cQuery += " AND ZZX_FILIAL = '" + _sFilDest + "'"
				Else
					_cQuery += " AND ZZX_FILIAL = '" + xfilial ("ZZX") + "'"
				EndIf
				/*
				_cQuery += "   AND ZZX_RETSEF  <> '' "
				_cQuery += "   AND ZZX_PROTOC  <> '' "
				_cQuery += "   AND ZZX_STATUS IN('2','') "
				*/
				_sDupli = GetNextAlias ()

				DbUseArea(.t.,'TOPCONN',TcGenQry(,,_cQuery), _sDupli,.F.,.F.)
				If !(_sDupli) -> (eof ())
					If !_lAuto
						u_help("Ja existe outro registro com esta chave. NF: " + (_sDupli) -> NF + " SERIE: " + (_sDupli) -> SERIE + " CLI/FOR: " + (_sDupli) ->CLIFOR + ". Sera importado com Status em Duplicidade.")
					Else
						_log("Ja existe outro registro com esta chave. NF: " + (_sDupli) -> NF + " RECNO: " + cvaltochar((_sDupli) -> REG))
					EndIf
					_lContinua := .F.
				EndIf
				(_sDupli) -> (dbclosearea ())


				// Desbloqueia registro e atualiza
				dbselectarea ("ZZX")
				msunlock ()

				_cQuery := ""
				_cQuery += "UPDATE " + RetSqlName("ZZX")
				If !Empty(_sFilDest)
					_cQuery += " SET ZZX_FILIAL = '" + _sFilDest + "'"
				Else
					_cQuery += " SET ZZX_FILIAL = '" + xfilial ("ZZX") + "'"
				EndIf
				_cQuery += ",     ZZX_TIPONF = '" + _ZZXTipoNF + "'"
				_cQuery += ",     ZZX_DOC    = '" + _ZZXDoc + "'"
				_cQuery += ",     ZZX_SERIE  = '" + _ZZXSerie + "'"
				_cQuery += ",     ZZX_CLIFOR = '" + _ZZXCliFor + "'"
				_cQuery += ",     ZZX_LOJA   = '" + _ZZXLoja + "'"
				_cQuery += ",     ZZX_CHAVE  = '" + _ZZXChave + "'"
				_cQuery += ",     ZZX_LAYOUT = '" + _ZZXLayout + "'"
				_cQuery += ",     ZZX_VERSAO = '" + _ZZXVersao + "'"
				_cQuery += ",     ZZX_STATUS = '" + _cStatus + "'"
				_cQuery += ",     ZZX_TPEVEN = '" + _ZZXTpEven + "'"
				_cQuery += ",     ZZX_SEQEVT = '" + _ZZXSeqEvt + "'"
				_cQuery += ",     ZZX_XML    = '" + _ZZXXML + "'"
				_cQuery += ",     ZZX_TXTEVT = '" + _ZZXJust + "'"
				If _cImpEmail == "R"
					_cQuery += ",  ZZX_REVALI = 'S' "
				EndIf
				_cQuery += " WHERE R_E_C_N_O_ = '" + cvaltochar(_cRecno) + "'"
				If TCSQLExec (_cQuery) < 0
					_log ("Problema no update da tabela ZZX A")
					_lContinua = .F.
				Else
					_lContinua = .T.
				EndIf

				If !Empty(_sFilDest)
					ZZX-> (dbgoto (_cRecno))

					// Grava campo memo na filial de destino.
					_cFilAnt = cFilAnt
					cFilAnt = _sFilDest
					_ZZXXML  := ZZX->ZZX_XML
					_ZZXJust := ZZX->ZZX_TXTEVT
					cFilAnt = _cFilAnt
				EndIf

			EndIf

			// Faz a verIficacao da chave junto `a SEFAZ.
			//U_ZZXCC (_lAuto, _cRecno) //20201210 Klaus

			CursorArrow ()
		EndIf
	EndIf
	// Se foi especIficado e-mail para envio dos resultados...
	If _sResultTo != NIL .and. ! _lImportar  .and. _lContinua // Somente erros.
		// Formata mensagem com os dados principais.
		_sMsg = "XML da NF " + ZZX->ZZX_doc + " tipo " + ZZX->ZZX_tiponf + " do fornecedor/cliente " + ZZX->ZZX_clIfor + " foi importado com sucesso."
		_Msg (_sMsg, _sResultTo, _lImportar)
	EndIf
	//_logFim ()
Return



// --------------------------------------------------------------------------
Static Function _AndaLogo (_pTpImp, _cRecno)
	Local _lContinua := .T.
	Local _sDrvRmt   := ""
	Local _sDirRmt   := ""
	Local _sArqRmt   := ""
	Local _sExtRmt   := ""
	Local _sVersao   := ""
	Local _sUTF8     := ""
	Local _nOpcao    := 0
	Local _nNota	 := 0
	Private _oXml    := NIL
	Private cError   := ''
	Private cWarning := ''
	Private _cErroImp := ""
	_sTipo := ''
	_CnpjDest := ''

	If _pTpImp $ "E/R"  //Importacao por email ou revalida XML

		_ZZXXML := _cAnexo
		If Empty(_ZZXXML) .or. _ZZXXML == "ARQUIVO SEM CONTEUDO"
			_Msg ("Arquivo vazio.")
			_lContinua = .F.
			_cErroImp := "CONTEUDO XML INVALIDO: VAZIO"
			_cStatus := "3"
		EndIf
	Else
		// Separa drive, diretorio, nome e extensao.
		SplitPath (_sArqOrig, @_sDrvRmt, @_sDirRmt, @_sArqRmt, @_sExtRmt )
		_ZZXArqXML = _sArqRmt + substr (_sExtRmt, 1)  // A funcao retorna dois pontos (..) antes da extensao.

		// Guarda caminho para usar na proxima execucao, sem a barra final, pois ela atrapalha no cGetFile.
		If ! _lAuto
			//U_GravaSX1 (cPerg, '01', substr (_sDrvRmt + _sDirRmt, 1, len (alltrim (_sDrvRmt + _sDirRmt)) - 1)) 20150527 
		EndIf

		If _lContinua
			If ! file (_sArqOrig)
				_Msg ("Arquivo '" + _sArqOrig + "' nao encontrado.")
				_lContinua = .F.
				_cErroImp := "CONTEUDO XML INVALIDO: VAZIO"
				_cStatus := "3"
			EndIf
		EndIf


		// Leitura do arquivo XML
		If _lContinua
			nHdl := FOPEN(_sArqOrig, FO_READ + FO_SHARED)

			If nHdl == -1
				MsgAlert("Erro ao ler arquivo")
			Else
				_ZZXXML := FReadStr( nHdl, 1048476 )
			EndIf

			//_ZZXXML = memoread (_sArqOrig)
			If Empty(_ZZXXML)
				_Msg ("Arquivo vazio.")
				_lContinua = .F.
				_cErroImp := "CONTEUDO XML INVALIDO: VAZIO"
				_cStatus := "3"
			EndIf
		EndIf
	EndIf  // finaliza teste tipo de importacao

	// Converte para conjunto de caracteres padrao (remove letras acentuadas, etc.).
	// Se retornar vazio, tenta manter o formato original.
	If _lContinua
		_sUTF8 = EncodeUTF8 (_ZZXXML)
		If ! Empty(_sUTF8)

			// Em alguns casos a conversao para UTF-8 aparecem caracteres especiais no inicio da string...
			If Upper (substr (_sUTF8, 7, 5)) == '<?XML'
				_sUTF8 = substring (_sUTF8, 7, len (_sUTF8))
			EndIf
			_ZZXXML = _sUTF8
		EndIf
	EndIf


	// Cria objeto XML para leitura dos dados.
	If _lContinua
		_oXml := XmlParser(_ZZXXML, "_", @cError, @cWarning )
		If !Empty (cError)
			_Msg (cError)
			_cErroImp := "CONTEUDO XML INVALIDO: ERRO XML"
			_cStatus := "3"
			_lContinua = .F.
		EndIf
		If !Empty (cWarning)
			_Msg (cWarning)
			_cErroImp := "CONTEUDO XML INVALIDO: ADVERTENCIAS XML"
			_cStatus := "3"
			_lContinua = .F.
		EndIf
	EndIf

	If _lContinua
		If XMLError () != 0
			_Msg ("Erro na geracao do objeto XML")
			_cErroImp := "CONTEUDO XML INVALIDO: OBJETO XML"
			_cStatus := "3"
			_lContinua = .F.
		EndIf
	EndIf


	// VerIfica o Layout (tipo de documento XML) e faz as chamadas para as funcoes de importacao
	// passando como parametro apenas a parte (subnivel) do XML que interessa. Por exemplo, o
	// layout 'NFe' eh semelhante ao subnivel 'NFe' do 'nfeProc' e, por isso, a funcao de
	// importacao pode ser a mesma, desde que receba o nivel certo do XML.

	If _lContinua
		do case
			case type ("_oXml:_nfeProc") == "O" // Layout de compartilhamento da NF-e.
			_ZZXLayout = 'procNFe'
			_ZZXVersao = _oXml:_nfeProc:_versao:TEXT
			_lContinua = _Importa (_oXml:_nfeProc:_NFe:_infNfe, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)

			case type ("_oXml:_NFe") == "O"  // Layout da NF-e.
			_ZZXLayout = 'NFe'
			_ZZXVersao = _oXml:_NFe:_infNfe:_versao:TEXT
			_lContinua = _Importa (_oXml:_NFe:_infNfe, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)

			case type ("_oXml:_cteProc") == "O"  // Conhecimento de frete
			_ZZXLayout = 'procCTe'
			_ZZXVersao = _oXml:_cteProc:_versao:TEXT
			_lContinua = _Importa (_oXml:_cteProc:_CTe:_infCte, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)

			case type ("_oXml:_CTe") == "O"  // Conhecimento de frete
			_ZZXLayout = 'CTe'
			_ZZXVersao = _oXml:_CTe:_infCte:_versao:TEXT
			_lContinua = _Importa (_oXml:_CTe:_infCte, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)

			case type ("_oXml:_enviNFe") == "O"  // Mensagem de envio de lote de NF-e.
			_ZZXLayout = 'enviNFe'
			_ZZXVersao = _oXml:_enviNFe:_versao:TEXT

			// Importa em loop, pois este tipo de documento pode ter mais de uma nota.
			If valtype (_oXml:_enviNFe:_NFe) == "A"  // Mais de uma nota
				for _nNota = 1 to len (_oXml:_enviNFe:_NFe)
					If type ("_oXmlOri:_enviNFe:_NFe[_nNota]:_ide") == "O"
						_lContinua = _Importa (_oXml:_enviNFe:_NFe[_nNota], _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)
					ElseIf type ("_oXmlOri:_enviNFe:_NFe[_nNota]:_infNFe") == "O"
						_lContinua = _Importa (_oXml:_enviNFe:_NFe[_nNota]:_infNFe, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)
					EndIf
					If ! _lContinua
						exit
					EndIf
				next
			Else
				If type ("_oXmlOri:_enviNFe:_NFe:_ide") == "O"
					_lContinua = _Importa (_oXml:_enviNFe:_NFe, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)
				ElseIf type ("_oXmlOri:_enviNFe:_NFe:_infNFe") == "O"
					_lContinua = _Importa (_oXml:_enviNFe:_NFe:_infNFe, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)
				EndIf
			EndIf

			case type ("_oXml:_resultadoConsulta") == "O"
			If _pTpImp $ "E/R"
				_cErroImp := "CONTEUDO XML INVALIDO: NAO CONTEM DADOS NFE - SOMENTE CONSULTA"
				_cStatus := "3"
			Else
				_cErroImp := "CONTEUDO XML INVALIDO: NAO CONTEM DADOS NFE - SOMENTE CONSULTA"
				_cStatus := "3"
				If _lAuto
					_Msg ("Arquivo de consulta de situacao da NFe. Nao contem dados de NFe.")
				Else
					_Msg ("Arquivo de consulta de situacao da NFe. Nao contem dados de NFe, por isso será automaticamente movido para a pasta 'erros'")
					_Move (_sArqOrig, 'erros')
				EndIf
			EndIf

			case type ("_oXml:_procCancNFe") == "O"
			_ZZXLayout = "cancNFe"
			_ZZXVersao = _oXml:_procCancNfe:_versao:TEXT
			_lContinua = _Cancela (_oXml, _ZZXLayout, _ZZXVersao)

			case type ("_oXml:_procEventoNFe") == "O" .and. (type ("_oXml:_procEventoNFe:_Evento") == "O" .or. type ("_oXml:_procEventoNFe:_EnvEvento") == "O")

			If type ("_oXml:_procEventoNFe:_Evento:_InfEvento") == "O"
				_sTipo := _oXml:_procEventoNFe:_Evento:_InfEvento:_TpEvento:TEXT //(Carta de Correcao = 110110 ou Cancelamento = 110111)

				If XmlChildEx (_oXML:_PROCEVENTONFE, "_RETENVEVENTO") != NIL
					_CnpjDest := _oXML:_PROCEVENTONFE:_RETENVEVENTO:_RETEVENTO:_INFEVENTO:_CNPJDEST:TEXT // CNPJ do destinatário (Aliança)
				Else
					_CnpjDest := _oXml:_ProcEventoNfe:_RetEvento:_InfEvento:_CNPJDEST:TEXT // CNPJ do destinatário (Aliança)
				EndIf

				_ZZXTpEven := _oXml:_procEventoNFe:_Evento:_InfEvento:_TpEvento:TEXT
				_ZZXSeqEvt := _oXml:_ProcEventoNfe:_Evento:_InfEvento:_nSeqEvento:TEXT

				If _sTipo == "110110"
					_ZZXLayout = "procEventoNfe"
					_ZZXVersao = _oXml:_procEventoNFe:_versao:TEXT
					_ZZXJust := _oXml:_ProcEventoNfe:_Evento:_InfEvento:_DetEvento:_xCorrecao:TEXT
					_lContinua = _Importa (_oXml:_ProcEventoNfe:_Evento:_InfEvento, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)
				ElseIf _sTipo == "110111"
					_ZZXLayout = "procEventoNfe"
					_ZZXVersao = _oXml:_procEventoNFe:_versao:TEXT
					_ZZXJust := _oXml:_ProcEventoNfe:_Evento:_InfEvento:_DetEvento:_xJust:TEXT
					_lContinua = _Importa (_oXml:_ProcEventoNfe:_Evento:_InfEvento, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)
				EndIf

			ElseIf type ("_oXml:_procEventoNFe:_Evento:_EnvEvento") == "O"
				_sTipo := _oXML:_ProcEventoNfe:_Evento:_EnvEvento:_Evento:_InfEvento:_TpEvento:TEXT //(Carta de Correcao = 110110 ou Cancelamento = 110111)
				_CnpjDest := _oXML:_ProcEventoNfe:_RetEvento:_RetEnvEvento:_RetEvento:_InfEvento:_CNPJDest:TEXT // CNPJ do destinatário (Aliança)
				_ZZXTpEven := _oXML:_ProcEventoNfe:_Evento:_EnvEvento:_Evento:_InfEvento:_TpEvento:TEXT
				_ZZXSeqEvt := _oXML:_ProcEventoNfe:_Evento:_EnvEvento:_Evento:_InfEvento:_nSeqEvento:TEXT

				If _sTipo == "110110"
					_ZZXLayout = "procEventoNfe"
					_ZZXVersao = _oXml:_procEventoNFe:_versao:TEXT
					_ZZXJust := _oXML:_ProcEventoNfe:_Evento:_EnvEvento:_Evento:_InfEvento:_DetEvento:_xCorrecao:TEXT
					_lContinua = _Importa (_oXML:_ProcEventoNfe:_Evento:_EnvEvento:_Evento:_InfEvento, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)
				ElseIf _sTipo == "110111"
					_ZZXLayout = "procEventoNfe"
					_ZZXVersao = _oXml:_procEventoNFe:_versao:TEXT
					_ZZXJust := _oXML:_ProcEventoNfe:_Evento:_EnvEvento:_Evento:_InfEvento:_DetEvento:_xJust:TEXT
					_lContinua = _Importa (_oXML:_ProcEventoNfe:_Evento:_EnvEvento:_Evento:_InfEvento, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)
				EndIf

			ElseIf type ("_oXml:_procEventoNFe:_EnvEvento") == "O"
				_sTipo := _oXML:_ProcEventoNfe:_EnvEvento:_Evento:_InfEvento:_TpEvento:TEXT //(Carta de Correcao = 110110 ou Cancelamento = 110111)
				If type ("_oXML:_ProcEventoNfe:_RetEnvEvento:_RetEvento:_InfEvento:_CNPJDest") != "O"
					_cStatus := "3"
					_lContinua = .F.
				Else
					_CnpjDest := _oXML:_ProcEventoNfe:_RetEnvEvento:_RetEvento:_InfEvento:_CNPJDest:TEXT // CNPJ do destinatário (Aliança)
				EndIf
				_ZZXTpEven := _oXML:_ProcEventoNfe:_EnvEvento:_Evento:_InfEvento:_TpEvento:TEXT
				_ZZXSeqEvt := _oXML:_ProcEventoNfe:_EnvEvento:_Evento:_InfEvento:_nSeqEvento:TEXT

				If _lContinua
					If _sTipo == "110110"
						_ZZXLayout = "procEventoNfe"
						_ZZXVersao = _oXml:_procEventoNFe:_versao:TEXT
						_ZZXJust := _oXML:_ProcEventoNfe:_EnvEvento:_Evento:_InfEvento:_DetEvento:_xCorrecao:TEXT
						_lContinua = _Importa (_oXML:_ProcEventoNfe:_EnvEvento:_Evento:_InfEvento, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)
					ElseIf _sTipo == "110111"
						_ZZXLayout = "procEventoNfe"
						_ZZXVersao = _oXml:_procEventoNFe:_versao:TEXT
						_ZZXJust := _oXML:_ProcEventoNfe:_EnvEvento:_Evento:_InfEvento:_DetEvento:_xJust:TEXT
						_lContinua = _Importa (_oXML:_ProcEventoNfe:_EnvEvento:_Evento:_InfEvento, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTpImp, _cRecno)
					EndIf
				EndIf
			EndIf

			otherwise
			_cStatus := "3"
			_cErroImp := "CONTEUDO XML INVALIDO: LAYOUT DE XML DESCONHECIDO"
			_Msg ("Layout de XML desconhecido na rotina " + procname ())
			If _lAuto
				_Msg ('Conteudo do arquivo:' + chr (13) + chr (10) + _ZZXXML)
			EndIf
			_lContinua = .F.
		endcase
	EndIf


	// Move o arquivo para outro diretorio, conforme o resultado da importacao.
	If _pTpImp == "N"
		If _lContinua
			_Move (_sArqOrig, _sFldImpor)
		Else
			If _lAuto
				_Msg ("A importacao do arquivo '" + _sArqOrig + "' nao foi realizada.")
				If file (_sArqOrig)
					_Msg ("Movendo arquivo para a pasta 'erros'")
					_Move (_sArqOrig, 'erros')
				EndIf
			Else
				// Se o arquivo ainda nao foi movido (por exemplo, quando jah havia sido importado)
				If file (_sArqOrig)
					do while .T.
						_nOpcao = aviso ("Arquivo nao importado", ;
						"O arquivo '" + _sArqRmt + "' nao foi importado." + chr (13) + chr (10) + chr (13) + chr (10) + ;
						"Voce pode tentar visualiza-lo ou move-lo para a pasta de arquivos ignorados", ;
						{"Visualizar", "Mover", "Cancelar"}, ;
						3)
						If _nOpcao == 1
							U_ZZXV (_ZZXXML)
						ElseIf _nOpcao == 2
							_Move (_sArqOrig, _sFldIgnor)
							exit
						ElseIf _nOpcao == 3
							exit
						EndIf
					EndDo
				EndIf
			EndIf
		EndIf
	EndIf

Return _lContinua



// --------------------------------------------------------------------------
Static Function _Importa (_oXml, _ZZXLayout, _ZZXVersao, _ZZXXML, _pTipo, _cRecno)
	Local _lContinua := .T.
	Local _sQuery    := ""
	Local _sSQL      := ""
	Local _sTipoDoc  := ""
	Local _aCFOP     := {}
	Local _sEmit     := ""
	Local _sDest     := ""
	Local _sNomeDest := ""
	Local _sNomeEmit := ""
	Local _sNome     := ""
	Local _nDet      := 0
	Local _aAreaSM0  := {}
	Local _nTamDoc   := TamSX3 ('ZZX_DOC')[1]

	// Busca dados principais do documento.
	//	If _lContinua .and. _ZZXVersao $ "1.10/1.03/2.00"
	If _lContinua .AND. _ZZXVersao $ "1.10/1.03/2.00/3.10/4.00"   //20141006 incluida a versão 3.1 para testes 
		_ZZXChave  = Substr(_oXml:_Id:TEXT,4,44) //20180327
		_ZZXSerie  = _oXml:_ide:_serie:TEXT
		_sEmit     = _oXml:_emit:_CNPJ:TEXT
		_sNomeEmit = _oXml:_emit:_xNome:TEXT
	Else
		u_help ("Versao '" + _ZZXVersao + "' de XML nao suportada.")
		_lContinua = .F.
	EndIf

	// Extrai dados principais do documento.
	If _lContinua
		Do Case
			Case _ZZXLayout $ 'procCTe/CTe' .and. _ZZXVersao $ "1.03/1.04/2.00/3.00"
			_sTipoDoc  = "CTE"
			_ZZXDoc    = padl (alltrim (_oXml:_ide:_nCT:TEXT), _nTamDoc, '0')

			// VerIfica quem eh o tomador do servico.
			If ValType(XmlChildEx (_oXml:_ide, '_TOMA3')) == "O"  // Deve ser testado com letras maiusculas.
				If _OXML:_IDE:_TOMA3:_TOMA:TEXT == "0"  // Remetente
					_sDest     = _oXml:_rem:_CNPJ:TEXT
					_sNomeDest = _oXml:_rem:_xNome:TEXT
				ElseIf _OXML:_IDE:_TOMA3:_TOMA:TEXT == "1"  // Expedidor
					_cErroImp := "TOMADOR DE SERVICO TIPO 03 - EXPEDIDOR"
					_cStatus := "7"
					_Msg ("Tomador de servico tipo '03': Leitura do 'expedidor' ainda nao implementada.")
					_lContinua = .F.
				ElseIf _OXML:_IDE:_TOMA3:_TOMA:TEXT == "2"  // Recebedor
					_cErroImp := "TOMADOR DE SERVICO TIPO 03 - RECEBEDOR"
					_cStatus := "7"
					_Msg ("Tomador de servico tipo '03': Leitura do 'recebedor' ainda nao implementada.")
					_lContinua = .F.
				ElseIf _OXML:_IDE:_TOMA3:_TOMA:TEXT == "3"  // Destinatario
					_sDest     = iIf (valtype (XmlChildEx (_oXml:_dest, '_CNPJ')) == "O", _oXml:_dest:_CNPJ:TEXT, _oXml:_dest:_CPF:TEXT)
					_sNomeDest = _oXml:_dest:_xNome:TEXT
				Else
					_cErroImp := "NAO IDENTIFICOU TOMADOR DE SERVICO"
					_cStatus := "7"
					_Msg ("Tomador de servico tipo '03': Nao foi possivel identIficar o tomador do servico.")
					_lContinua = .F.
				EndIf
			ElseIf ValType(XmlChildEx (_OXML:_IDE, '_TOMA4')) == "O"
				_cErroImp := "TOMADOR DE SERVICO TIPO 04 - SEM TRATAMENTO"
				_cStatus := "7"
				_Msg ("Nao ha tratamento neste programa para tomador de servico de transporte tipo '4'.")
				_lContinua = .F.
			Else
				//_sDest     = _oXml:_rem:_CNPJ:TEXT
				_sDest     = _oXml:_dest:_CNPJ:TEXT
				//_sNomeDest = _oXml:_rem:_xNome:TEXT
				_sNomeDest = _oXml:_dest:_xNome:TEXT
			EndIf

			aadd (_aCFOP, _oXml:_ide:_CFOP:TEXT)
			//	case _ZZXLayout $ 'procNFe/NFe/enviNFe' .and. _ZZXVersao $ "1.10/2.00"
			Case _ZZXLayout $ 'procNFe/NFe/enviNFe' .and. _ZZXVersao $ "1.10/2.00/3.10/4.00"
			_sTipoDoc  = "NF"
			_ZZXDoc    = padl (alltrim (_oXml:_ide:_nNF:TEXT), _nTamDoc, '0')
			_sDest     = iIf (valtype (XmlChildEx (_oXml:_dest, '_CNPJ')) == "O", _oXml:_dest:_CNPJ:TEXT, _oXml:_dest:_CPF:TEXT)
			_sNomeDest = _oXml:_dest:_xNome:TEXT

			// Monta lista dos CFOPs da nota
			If ValType(_oXml:_det) == "A"  // Tem mais de um item na nota
				For _nDet = 1 to len (_oXml:_det)
					aadd (_aCFOP, _oXml:_det[_nDet]:_prod:_CFOP:TEXT)
				Next
			Else
				aadd (_aCFOP, _oXml:_det:_prod:_CFOP:TEXT)
			EndIf
			Case _ZZXLayout $ "procEventoNfe"
			If _sTipo == "110110"
				_sTipoDoc  := "CCe"
				_ZZXJust := _oXml:_DetEvento:_xCorrecao:TEXT
			ElseIf _sTipo == "110111"
				_sTipoDoc  := "Canc"
				_ZZXJust := _oXml:_detevento:_xJust:TEXT
			Else
				u_help ("Tipo de evento '" + _sTipo + "' desconhecido!")
			EndIf

			_ZZXSerie := substr(_oXml:_ChNfe:TEXT,25,1)
			_ZZXDoc := substr(_oXml:_ChNfe:TEXT,26,9)
			_sDest     := _CnpjDest
			_ZZXTpEven := _oXml:_TpEvento:TEXT
			_ZZXSeqEvt := _oXml:_NSeqEvento:TEXT

			Otherwise
			_cErroImp := "CONTEUDO XML INVALIDO: LAYOUT DESCONHECIDO - OUTROS"
			_cStatus := "3"
			_Msg ("Layout de XML '" + _ZZXLayout + "' desconhecido ou versao '" + _ZZXVersao + "' de XML nao suportada na rotina " + procname ())
			_lContinua = .F.
		EndCase
	EndIf

	// VerIfica se o destinatario eh outra filial do sistema.
	_sFilDest = ""
	If _lContinua .AND. AllTrim(_sDest) != AllTrim(SM0->M0_CGC)
		dbselectarea ("SM0")
		_aAreaSM0 = GetArea()
		SM0->(DbGoTop())
		Do While !SM0->(Eof())
			If AllTrim (_sDest) == AllTrim(SM0->M0_CGC)
				If MsgYesNo ("Este arquivo XML destina-se `a filial " + SM0->M0_CODFIL + "(" + AllTrim(SM0->M0_FILIAL) + "). Deseja importa-lo nessa filial?")
					_sFilDest = SM0->M0_CODFIL
				Else
					_lContinua = .F.
				EndIf
			EndIf
			SM0->(DbSkip())
		EndDo
		Restarea (_aAreaSM0)
	EndIf

	// VerIfica destinatario.
	If _lContinua
		If alltrim (_sDest) != alltrim (sm0 -> m0_cgc) .and. Empty(_sFilDest)
			_Msg ("Arquivo XML destina-se ao CNPJ/CPF '" + _sDest + ;
			"' (" + alltrim (_sNomeDest) + ")" + chr (13) + chr (10) + chr (13) + chr (10) + ;
			" CNPJ emitente: '" + _sEmit + "' (" + alltrim (_sNomeEmit) + ")")

			_cErroImp := "XML DESTINA-SE A OUTRO CNPJ"
			_cStatus := "4"
			_lContinua = .F.
		EndIf
	EndIf


	// EspecIfico para notas de retorno do deposito -
	If sm0 -> m0_cgc == '88612486000160' .and. _sEmit == '88612486000402'
		_ZZXTipoNF = "D" 
	Else
		// VerIfica tipo de documento atraves do CFOP do primeiro item da nota.
		If _lContinua
			_ZZXTipoNF = "N"  // A maioria eh normal.
			If _sTipoDoc == "NF"
				for _nDet = 1 to len (_aCFOP)
					// Todos os CFOP de entrada  ---> If left (_aCFOP [_nDet], 1) $ "567" .and. substr (_aCFOP [_nDet], 2, 3) $ "201/202/208/209/210/410/411/412/413/503/553/555/556/660/661/662/664/665/902/903/906/907/909/913/916/918/919/921/925"

					// VerIfica se trata-se de CFOP de devolucao de clientes
					If left (_aCFOP [_nDet], 1) $ "567" .and. substr (_aCFOP [_nDet], 2, 3) $ "201/202/210/410/411/412/413/503/553/555/556/603/660/661/909/913/918/919"
						_ZZXTipoNF = "D"
						exit
					ElseIf left (_aCFOP [_nDet], 1) $ "567" .and. substr (_aCFOP [_nDet], 2, 3) $ "901"
						_ZZXTipoNF = "B"
						exit
					ElseIf left (_aCFOP [_nDet], 1) $ "567" .and. substr (_aCFOP [_nDet], 2, 3) $ "208/209/662/664/665/902/903/906/907/916/921/925"
						_ZZXTipoNF = "N"
						exit
					EndIf
				next
			EndIf
		EndIf
	EndIf

	// VerIfica cadastro do fornecedor ou cliente, conforme o caso.
	If _lContinua
		If _ZZXTipoNF == "N"
			sa2 -> (dbsetorder (3))  // A2_FILIAL+A2_CGC
			If ! sa2 -> (dbseek (xfilial ("SA2") + _sEmit, .F.))
				_cErroImp := "REMETENTE DESCONHECIDO/FORNECEDOR DO XML NAO ENCONTRADO NO SISTEMA"
				_cStatus := "6"
				_Msg ("Fornecedor nao encontrado com o CNPJ lido no XML ('" + _sEmit + "'). Este XML nao sera' importado.")
				_lContinua = .F.
			Else
				_ZZXCliFor = sa2 -> a2_cod
				_ZZXLoja   = sa2 -> a2_loja
				_sNome   = sa2 -> a2_nome
			EndIf
		Else
			sa1 -> (dbsetorder (3))  // A1_FILIAL+A1_CGC
			If ! sa1 -> (dbseek (xfilial ("SA1") + _sEmit, .F.))
				_cErroImp := "REMETENTE DESCONHECIDO/CLIENTE DO XML NAO ENCONTRADO NO SISTEMA"
				_cStatus := "6"
				_Msg ("Cliente nao encontrado com o CNPJ lido no XML ('" + _sEmit + "'). Este XML nao sera' importado.")
				_lContinua = .F.
			Else
				_ZZXCliFor = sa1 -> a1_cod
				_ZZXLoja   = sa1 -> a1_loja
				_sNome   = sa1 -> a1_nome
			EndIf
		EndIf
	EndIf

	// VerIfica se o xml jah foi importado
	If _lContinua
		_sQuery := ""
		_sQuery += " SELECT COUNT (*)"
		_sQuery +=   " FROM " + RetSQLName ("ZZX") + " ZZX "
		_sQuery +=  " WHERE D_E_L_E_T_ = ''"
		_sQuery +=    " AND ZZX_FILIAL = '" + iIf (Empty(_sFilDest), xfilial ("ZZX"), _sFilDest) + "'"
		_sQuery +=    " AND ZZX_CLIFOR = '" + _ZZXCliFor + "'"
		_sQuery +=    " AND ZZX_LOJA   = '" + _ZZXLoja   + "'"
		_sQuery +=    " AND ZZX_DOC    = '" + _ZZXDoc    + "'"
		_sQuery +=    " AND ZZX_SERIE  = '" + _ZZXSerie  + "'"
		_sQuery +=    " AND ZZX_TIPONF = '" + _ZZXTipoNF  + "'"
		/*_sQuery +=    " AND ZZX_RETSEF  <> '' "
		_sQuery +=    " AND ZZX_PROTOC  <> '' "*/
		_sQuery +=    " AND ZZX_STATUS IN('2','') "
		If !Empty(_cRecno)
			_sQuery += " AND R_E_C_N_O_ <> '" + cvaltochar(_cRecno) + "'"
		EndIf
		If U_RetSQL (_sQuery) != 0
			If  !_lImEmail
				_Msg ("A NF: " + _ZZXDoc + " Série: " + _ZZXSerie + " já foi importada para o Fornecedor: " + _ZZXCliFor + ' Loja: ' + _ZZXLoja + ". Movendo arquivo para a pasta 'Importados'")
				_Move (_sArqOrig, "importados")
			EndIf
			_cErroImp := "XML JÁ IMPORTADO/VALIDADO/ACEITO"
			_cStatus := "8"
			_lContinua = .F.
		EndIf
	EndIf
Return _lContinua


User Function ZZXIE()  // gera arquivo ZZX pela importação via email

	u_recmail(.F.)

Return


// --------------------------------------------------------------------------
// Tratamento para mensagem de cancelamento de NFe.
Static Function _Cancela (_oXml, _ZZXLayout, _ZZXVersao)
	Local _lContinua := .T.
	Local _sJustIf   := ""
	Local _lAutoriz  := .F.

	If _ZZXVersao $ '2.00'

		If type ("_oXml:_PROCCANCNFE:_ENVEVENTO") == "O"
			_ZZXChave := alltrim(_oXml:_PROCCANCNFE:_ENVEVENTO:_EVENTO:_INFEVENTO:_CHNFE:TEXT)
			_sJustIf  := alltrim(_oXml:_PROCCANCNFE:_ENVEVENTO:_EVENTO:_INFEVENTO:_DETEVENTO:_XJUST:TEXT)
			_sStatus  := alltrim(_oXml:_PROCCANCNFE:_PROCEVENTONFE:_RETEVENTO:_INFEVENTO:_CSTAT:TEXT)
			If _sStatus == '135' .or. _sStatus == '101'
				_lAutoriz := .T.
			EndIf
		Else
			If substr (_oXml:_procCancNFe:_cancNFe:_infCanc:_Id:TEXT, 1, 2) == "ID"
				_ZZXChave = substr (_oXml:_procCancNFe:_cancNFe:_infCanc:_Id:TEXT, 3)
			Else
				_ZZXChave = _oXml:_procCancNFe:_cancNFe:_infCanc:_Id:TEXT
			EndIf

			// Procura justIficativa para o cancelamento.
			If valtype (XmlChildEx (_oXml:_procCancNFe:_retCancNfe:_infCanc, '_xJust')) == 'O'
				_sJustIf = _oXml:_procCancNFe:_retCancNfe:_infCanc:_xJust:TEXT
			Else
				If valtype (XmlChildEx (_oXml:_procCancNFe:_cancNFe:_infCanc, '_xJust')) == 'O'
					_sJustIf = _oXml:_procCancNFe:_cancNFe:_infCanc:_xJust:TEXT
				EndIf
			EndIf
			If _oXml:_procCancNFe:_retCancNfe:_infCanc:_cStat:TEXT == '101'  // Cancelamento autorizado
				_lAutoriz = .T.
			EndIf
		EndIf
	Else
		_Msg ("Versao '" + _ZZXVersao + "' sem tratamento na funcao " + procname ())
		_cStatus := "3"
		_cErroImp := "CONTEUDO XML INVALIDO: VERSAO SEM TRATAMENTO"
		_log(_cErroImp)

	EndIf
	If ! _lAutoriz
		_cStatus := "3"
		_cErroImp := "CONTEUDO XML INVALIDO: NAO ENCONTRADA AUTORIZACAO PARA CANCELAMENTO"
		_log(_cErroImp)
	EndIf
Return _lContinua

// --------------------------------------------------------------------------
// Move o arquivo importado para uma subpasta, para evitar nova tentativa de importacao.
Static Function _Move (_sArq, _sDest)
	Local _sDrvRmt := ""
	Local _sDirRmt := ""
	Local _sArqRmt := ""
	Local _sExtRmt := ""
	Local _sPath   := ""

	// Separa drive, diretorio, nome e extensao.
	SplitPath (_sArq, @_sDrvRmt, @_sDirRmt, @_sArqRmt, @_sExtRmt )

	// Cria diretorio, caso nao exista
	makedir (_sDrvRmt + _sDirRmt + _sDest)

	// Copia o arquivo e depois deleta do Local original.
	copy file (_sDrvRmt + _sDirRmt + _sArqRmt + _sExtRmt) to (_sDrvRmt + _sDirRmt + _sDest + "\" + _sArqRmt + _sExtRmt)
	If ! file (_sDrvRmt + _sDirRmt + _sDest + "\" + _sArqRmt + _sExtRmt)
		_Msg ("Erro ao mover arquivo " + _sArqRmt + _sExtRmt)
	Else
		delete file (_sDrvRmt + _sDirRmt + _sArqRmt + _sExtRmt)
	EndIf
Return


// --------------------------------------------------------------------------
// Geracao de NF de entrada no sistema.
User Function ZZXG ()
	Local _sXML      := ""
	Local _lContinua := .T.
	Local _aAmbAnt   := {}
	Local cError     := ""
	Local cWarning   := ""
	Local _oXml      := NIL
	Local _oXmlOri   := NIL
	Local _aAutoSF1  := {}
	Local _aAutoSD1  := {}
	Local _aRetQry   := {}
	Local _sProduto  := ""
	Local _sUF       := ""
	Local _nTamDoc   := TamSX3 ('ZZX_DOC')[1]
	Local _nNota	 := 0
	Local _nItem	 := 0
	/// 20170510 
	Local nx
	Local nI
	Local lConfirma := .T.
	Local _aAreaPV1 := GetArea()
	Local cLinhaOk	:= "U_LinOkXML(oGetDados)" //20190325
	Private aHeader := {}
	Private lRefresh := .T.
	Private aCols 		:= {}
	//
	Private lMsHelpAuto := .F.  // se .t. direciona as mensagens de help
	Private lMsErroAuto := .F.  // necessario a criacao
	Private altera   := .F.
	Private inclui   := .T.
	Private aGets    := {}
	Private aTela    := {}
	Private _F1CHVNFE := "" // Deixar Private para ser vista por outros programas.
	Public cZS1Fornec := "" //Variavel para filtro da consulta SC7
	Public cZS1FoLoja := ""	//Variavel para filtro da consulta SC7
	_lCompra := .F.

	//nUsado := 5 - 20180419 

	If Empty(ZZX->ZZX_status) .or. ZZX->ZZX_status == '2'
		_lContinua := .T.
	Else
		_lContinua := .F.
		_Msg ("Nao pode ser gerado NF a partir deste registro, verIfique o status!")

	EndIf

	// Cria objeto XML para leitura dos dados.
	If _lContinua
		_sXML = ZZX->ZZX_XML //MSMM (ZZX->ZZX_CodMem,,,,3)
		_oXmlOri := XmlParser(_sXML, "_", @cError, @cWarning )   // XMLXFUN: normal: 30/09/09 16:11
		If !Empty (cError)
			_Msg (cError)
			_lContinua = .F.
		EndIf
		If !Empty (cWarning)
			_Msg (cWarning)
			_lContinua = .F.
		EndIf
	EndIf
	If _lContinua
		If XMLError () != 0
			_Msg ("Erro na geracao do objeto XML")
			_lContinua = .F.
		EndIf
	EndIf

	// VerIfica o Layout (tipo de documento XML) e separa a parte do XML que interessa para a importacao.
	If _lContinua
		Do Case
			Case Upper (alltrim (ZZX->ZZX_layout)) == "PROCNFE"
			_oXml = _oXmlOri:_nfeProc:_NFe:_infNfe
			Case Upper (alltrim (ZZX->ZZX_layout)) == "NFE"
			_oXml = _oXmlOri:_NFe:_infNfe
			Case Upper (alltrim (ZZX->ZZX_layout)) == "PROCCTE"
			_oXml = _oXmlOri:_cteProc:_CTe:_infCte
			Case Upper (alltrim (ZZX->ZZX_layout)) == "CTE"
			_oXml = _oXmlOri:_CTe:_infCte
			Case Upper (alltrim (ZZX->ZZX_layout)) == "ENVINFE"

			// Como este tipo de documento pode ter mais de uma nota, percorre os elementos
			// ateh encontrar a nota correta (para cada nota do XML foi gerado um registro
			// no ZZX e, agora, estah sendo processado apenas um desses registros do ZZX).
			If valtype (_oXmlOri:_enviNFe:_NFe) != "A"  // Havia apenas uma nota
				// Transforma o nodo em array
				XmlNode2Arr (_oXmlOri:_enviNFe, "_enviNFe")
			EndIf
			for _nNota = 1 to len (_oXmlOri:_enviNFe:_NFe)
				If _oXmlOri:_enviNFe:_NFe[_nNota]:_ide:_serie:TEXT     == ZZX->ZZX_serie ;
				.and. _oXml:_enviNFe:_NFe[_nNota]:_emit:_CNPJ:TEXT == ZZX->ZZX_clIfor ;
				.and. padl (alltrim (_oXml:_enviNFe:_NFe[_nNota]:_ide:_nNF:TEXT), _nTamDoc, '0') == ZZX->ZZX_doc ;
				.and. _oXml:_enviNFe:_NFe[_nNota]:_dest:_CNPJ:TEXT == sm0 -> m0_cgc
					_oXml = _oXmlOri:_enviNFe:_NFe[_nNota]:_infNFe
					exit
				EndIf
			next

			otherwise
			_Msg ("Layout de XML desconhecido na rotina " + procname ())
			_cStatus := "3"
			_cErroImp := "CONTEUDO XML INVALIDO: LAYOUT XML DESCONHECIDO"
			_log(_cErroImp)
			_lContinua = .F.
		endcase
	EndIf

	If _lContinua .and. valtype (_oXml) == NIL
		_cStatus := "3"
		_cErroImp := "CONTEUDO XML INVALIDO: NAO FOI POSSIVEL EXTRAIR DADOS SUFICIENTES DO XML"
		_log(_cErroImp)
		_Msg ("Nao foi possivel extrair dados suficientes do XML na rotina " + procname ())
		_lContinua = .F.
	EndIf
	If _lContinua .and. Upper (alltrim (ZZX->ZZX_Layout)) $ 'PROCCTE/CTE'
		_lContinua = .T.
	EndIf
	/*If _lContinua .and. ZZX->ZZX_TipoNF == "D"
	_cStatus := "3"
	_cErroImp := "CONTEUDO XML INVALIDO: GERACAO DE DEVOLUCOES AINDA NAO IMPLEMENTADA"
	_log(_cErroImp)
	_Msg ("Geracao de devolucoes ainda nao implementada.")
	_lContinua = .F.
	EndIf
	*/
	If _lContinua .and. Upper(AllTrim(ZZX->ZZX_LAYOUT)) $ 'PROCNFE/NFE/ENVINFE' .AND. ZZX->ZZX_VERSAO $ '1.10/2.00/3.10/4.00' //20141006 - incluido versão 3.1

		// Pesquisa no SF1 em vez de consultar o campo ZZX_NFGER por que a nota pode ter sido digitada manualmente.
		sf1 -> (dbsetorder (1))  // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
		If sf1 -> (dbseek (xfilial ("SF1") + right (ZZX->ZZX_doc, tamsx3 ("F1_DOC")[1]) + ZZX->ZZX_serie + ZZX->ZZX_clIfor + ZZX->ZZX_loja + ZZX->ZZX_tipoNF, .F.))
			_cStatus := "8"
			_cErroImp := "XML JÁ IMPORTADO/VALIDADO/ACEITO: NOTA JA EXISTENTE NO SISTEMA"
			_log(_cErroImp)
			_Msg ("Ja existe no sistema a nota / pre-nota fiscal referente a este XML.")
			_lContinua = .F.
		EndIf

		// Posiciona cliente ou fornecedor, conforme o tipo de nota.
		If _lContinua
			If ZZX->ZZX_TipoNF == 'N'
				sa2 -> (dbsetorder (1))
				If ! sa2 -> (dbseek (xfilial ("SA2") + ZZX->ZZX_clIfor + ZZX->ZZX_loja, .F.))
					_cStatus := "6"
					_cErroImp := "REMETENTE DESCONHECIDO/FORNECEDOR DO XML NAO ENCONTRADO NO SISTEMA"
					_log(_cErroImp)
					_Msg ("Fornecedor/loja '" + ZZX->ZZX_clIfor + '/' + ZZX->ZZX_loja + "' nao encontrado.")
					_lContinua = .F.
				Else
					cZS1Fornec := SA2->A2_COD
					cZS1FoLoja := SA2->A2_LOJA	
					_sUF = sa2 -> a2_est
				EndIf
			Else
				sa1 -> (dbsetorder (1))
				If ! sa1 -> (dbseek (xfilial ("SA1") + ZZX->ZZX_clIfor + ZZX->ZZX_loja, .F.))
					_cStatus := "6"
					_cErroImp := "REMETENTE DESCONHECIDO/CLIENTE DO XML NAO ENCONTRADO NO SISTEMA"
					_log(_cErroImp)
					_Msg ("Cliente/loja '" + ZZX->ZZX_clIfor + '/' + ZZX->ZZX_loja + "' nao encontrado.")
					_lContinua = .F.
				Else
					_sUF = sa1 -> a1_est
				EndIf
			EndIf
		EndIf

		// Leitura das duplicatas para tentar definir a condicao de pagamento.
		If _lContinua .and. mv_par05 == 2  // Gerar nota
			_sCondPag = mv_par07
		EndIf

		If _lContinua
			_aAutoSF1 := {}
			_F1CHVNFE := Substr(ZZX->ZZX_chave,1,44) 

			AADD( _aAutoSF1, { "F1_DOC"      , right (alltrim (ZZX->ZZX_doc), tamsx3 ("F1_DOC")[1]),           Nil } )
			AADD( _aAutoSF1, { "F1_SERIE"    , ZZX->ZZX_Serie,        Nil } )
			AADD( _aAutoSF1, { "F1_TIPO"     , ZZX->ZZX_TipoNF, nil})
			AADD( _aAutoSF1, { "F1_FORMUL"   , "N",            Nil } )
			If ZZX->ZZX_versao $ '1.10/2.00'
				AADD( _aAutoSF1, { "F1_EMISSAO"  , stod (strtran (_oXml:_ide:_dEmi:TEXT, '-', '')),      Nil } )
			Else 
				AADD( _aAutoSF1, { "F1_EMISSAO"  , stod (strtran (_oXml:_ide:_dhEmi:TEXT, '-', '')),     Nil } ) 
			EndIf //stod (strtran (_oXml:_ide:_demi:TEXT, '-', '')),      Nil } )//AADD( _aAutoSF1, { "F1_EMISSAO"  , stod(ZZX_DTIMP)/* stod (strtran (_oXml:_ide:_dEmi:TEXT, '-', ''))*/,      Nil } )
			AADD( _aAutoSF1, { "F1_FORNECE"  , ZZX->ZZX_CliFor,      Nil } )
			AADD( _aAutoSF1, { "F1_LOJA"     , ZZX->ZZX_Loja,         Nil } )
			AADD( _aAutoSF1, { "F1_EST"      , _sUF,           Nil } )
			AADD( _aAutoSF1, { "F1_ESPECIE"  , "SPED",         Nil } )
			AADD( _aAutoSF1, { "F1_CHVNFE"   , _F1CHVNFE ,         Nil } )
			If mv_par05 == 2  // Gerar nota
				AADD( _aAutoSF1, { "F1_COND"     , _sCondPag,          Nil } )
			EndIf


			// Prepara array com o item para a nota
			_aAutoSD1 = {}

			// Transforma os nodos de detalhes em array (caso a nota tenha apenas um item o mesmo)
			// estarah como tipo 'NOD') para poder processar todos da mesma forma.
			If valtype (_oXml:_det) != "A"
				XmlNode2Arr (_oXml:_det, "_det")
			EndIf

			DbSelectArea("SX3")
			DbSetOrder(1)
			DbSeek("SD1")

			aCampSD1 := {"D1_COD"}
			nUsado := 4
			cValid := ""
			Aadd(aHeader,{'Item Nota','_ItemNota',	 		'@! 9999' ,04,0,cValid		,"",'C'	,''	  	 ,'V'})
			Aadd(aHeader,{'Produto Nota','_ProdNota', 		'@! ' 	  ,15,0,cValid		,"",'C'	,''	  	 ,'V'})
			Aadd(aHeader,{'Produto','_ProdComp',	 		'@!'	  ,15,0,cValid		,"",'C'	,'SB1'	 ,'V'})
			Aadd(aHeader,{'Desc Produto','_DescProd',		'@!'	  ,30,0,cValid		,"",'C'	,''	  	 ,'V'})
			If mv_par08 == 1 //20180419
				Aadd(aHeader,{'Pedido Compra','_PedComp',		'@!'	  ,08,0,'U_NumPedC(_PedComp)'	,"",'C'	,'SC7XML','V'})
				Aadd(aHeader,{'Item Pedido Compra','_ItemComp',	'@!'	  ,04,0,cValid		,"",'C'	,'SC7ITE','V'})
				nUsado++
				nUsado++
			EndIf

			For _nItem = 1 to Len(_oXml:_det)

				// Tenta buscar o codigo do produto pelo cadastro de produto X fornecedor ou produto X cliente
				_sProduto	:= ""
				_aRetQry 	:= {}
				xProd		:= ""
				xDescProd	:= ""
				If ZZX->ZZX_TipoNF == 'N'
					_sQuery := ""
					_sQuery += " SELECT A5_PRODUTO, A5_NOMPROD"
					_sQuery +=   " FROM " + RetSQLName ("SA5") + " SA5 "
					_sQuery +=  " WHERE D_E_L_E_T_ = ''"
					_sQuery +=    " AND A5_FILIAL  = '" + xfilial ("SA5") + "'"
					_sQuery +=    " AND A5_FORNECE = '" + ZZX->ZZX_clIfor + "'"
					_sQuery +=    " AND A5_LOJA    = '" + ZZX->ZZX_loja + "'"
					_sQuery +=    " AND A5_CODPRF  = '" + alltrim (_oXml:_det [_nItem]:_prod:_cProd:TEXT) + "'"
					_aRetQry := U_Qry2Array (_sQuery)
				Else
					_sQuery := ""
					_sQuery += " SELECT A7_PRODUTO, A7_DESCCLI"
					_sQuery +=   " FROM " + RetSQLName ("SA7") + " SA7 "
					_sQuery +=  " WHERE D_E_L_E_T_ = ''"
					_sQuery +=    " AND A7_FILIAL  = '" + xfilial ("SA7") + "'"
					_sQuery +=    " AND A7_CLIENTE = '" + ZZX->ZZX_clIfor + "'"
					_sQuery +=    " AND A7_LOJA    = '" + ZZX->ZZX_loja + "'"
					_sQuery +=    " AND A7_CODCLI  = '" + alltrim (_oXml:_det [_nItem]:_prod:_cProd:TEXT) + "'"
					_aRetQry := U_Qry2Array (_sQuery)
				EndIf

				////////////////////////////////////////////////////////////////////

				_aTmp := Array(nUsado+1)

				If len(_aRetQry) > 0
					xProd		:= _aRetQry[1][1]
					xDescProd	:= _aRetQry[1][2]
				Else
					xProd		:= Space(15)
					xDescProd	:= AllTrim(_oXml:_det [_nItem]:_prod:_xProd:TEXT)
				EndIf
				_aTmp[aScan(aHeader, {|x| AllTrim(x[2])=="_ItemNota"})]    := alltrim (_oXml:_det [_nItem]:_nItem:TEXT)
				_aTmp[aScan(aHeader, {|x| AllTrim(x[2])=="_ProdNota"})]    := alltrim (_oXml:_det [_nItem]:_prod:_cProd:TEXT)
				_aTmp[aScan(aHeader, {|x| AllTrim(x[2])=="_ProdComp"})]    := xProd //TODO Tamanho do campo //_aRetQry[nx][1]//aItem[nx,3,2]
				_aTmp[aScan(aHeader, {|x| AllTrim(x[2])=="_DescProd"})]    := xDescProd //TODO Tamanho do campo //_aRetQry[nx][2]//aItem[nx,4,2]
				If mv_par08 == 1 //20180419
					_aTmp[aScan(aHeader, {|x| AllTrim(x[2])=="_PedComp" })]    := Space(8)
					_aTmp[aScan(aHeader, {|x| AllTrim(x[2])=="_ItemComp"})]    := Space(4)
				EndIf

				_aTmp[nUsado+1] := .F. // campo de delete

				Aadd(aCols,_aTmp)

			Next
			//20180327 - Bloco foi movido, era executado para cada item buscado no XML, foi adaptado para fazer a varredura do Array
			//20180327 aAlter := {"_ProdComp","_DescProd","_PedComp","_ItemComp"}	//Campos que podem ser alterados
			If mv_par08 == 1 //20180419
				aAlter := {"_ProdComp","_DescProd","_PedComp","_ItemComp"}	//Campos que podem ser alterados
			Else
				aAlter := {"_ProdComp","_DescProd"}
			EndIf
			//aAlter := {"_ProdComp","_DescProd"}
			lOk := .T.
			If !Empty(Len(aCols))
				@ 100,005 TO 500,900 DIALOG oDlgPedidos TITLE "Itens Associados ao XML selecionado!"
				//oGetDados := MsNewGetDados():New(006, 005, 180, 370, GD_UPDATE + GD_DELETE, "U_LINHAOK", "U_VALTC9",, aAlter, , 10, "U_FIELDOK", "U_SUPERDEL" , "U_DELOK", oDlgPedidos,aHeader,@aCols)
				oGetDados := MsNewGetDados():New(006, 005, 180, 450, GD_UPDATE + GD_DELETE,cLinhaOk,,, aAlter, , 10, ,,, oDlgPedidos,aHeader,@aCols)
				@ 182,400 BUTTON "Confirmar"		SIZE 45,15 PIXEL OF oDlgPedidos Action (lOk := .T., oDlgPedidos:End()) //20190318 MsAguarde({||VerDuplic(oGetDados:aCols,oDlgPedidos)})
				@ 182,350 BUTTON "Cancelar"		   	SIZE 45,15 PIXEL OF oDlgPedidos Action (lOk := .F., oDlgPedidos:End())
				ACTIVATE DIALOG oDlgPedidos CENTERED

				If lOk .AND. U_LinOkXML(oGetDados)
					aCols := aClone(oGetDados:aCols)	//Preenche aCols conforme alteração na tela
					_aRetQry := {}
					For nx := 1 To Len(aCols)
						If mv_par08 == 1 //20180419 
							Aadd(_aRetQry, {aCols[nx,3],aCols[nx,4],aCols[nx,5],aCols[nx,6] })
						Else
							Aadd(_aRetQry, {aCols[nx,3],aCols[nx,4] })
						EndIf	
						//Aadd(_aRetQry, {aCols[nx,3],aCols[nx,4] })
					Next
					For i := 1 To Len(aCols)
						////////////////////////////////////////////////////////////////////
						///////////////////////////////////
						// Se nao encontrou o codigo do produto, deixa-o como generico.
						//If len (_aRetQry) == 0
						If Empty(_aRetQry [i, 1])
							_sProduto = mv_par03
						Else
							_sProduto = _aRetQry [i, 1]
						EndIf

						// Posiciona SB1 no produto para leitura de dados adicionais.
						sb1 -> (dbsetorder (1))
						If ! sb1 -> (dbseek (xfilial ("SB1") + _sProduto, .F.))
							_cStatus := "9"
							_cErroImp := "PRODUTO NAO CADASTRADO"
							_log(_cErroImp)
							_Msg ("Produto '" + _sProduto + "' nao cadastrado.")
							_lContinua = .F.
							exit
						EndIf

						// Define a descricao do produto
						If mv_par06 == 1
							_sDescri  = alltrim (_oXml:_det [i]:_prod:_xProd:TEXT)
						ElseIf mv_par06 == 2 .and. !Empty(_aRetQry [i, 1])
							_sDescri  = _aRetQry [i, 2]
						Else
							_sDescri  = sb1 -> b1_desc
						EndIf

						// Define o TES. Aqui poderia ser melhorado.
						If mv_par05 == 2  // Gerar nota
							_sTES = mv_par04
						EndIf

						_nVlTot  = val (_oXml:_det [i]:_prod:_vProd:TEXT)
						_nQuant  = val (_oXml:_det [i]:_prod:_qCom:TEXT)
						_sUM     = _oXml:_det [i]:_prod:_uCom:TEXT


						// Arredonda valor total p/ 2 casas p/ compatibilizar com SFT, SF3, SE2, CD2, contabilizacao, SPED, etc, coisa e tal...
						_nQuant = round (_nQuant, TamSX3 ("D1_QUANT")[2])
						_nVlUni = _nVlTot / _nQuant
						_nVlTot = round (_nQuant * _nVlUni, 2)

						// 20130226 - validação para incluir o documento de entrada se algum valor vier zerado
						If _nQuant <= 0
							_nQuant := 1
						EndIf           

						If _nVlUni <= 0
							_nVlUni := 1
						EndIf

						If _nVlTot <= 0
							_nVlTot := _nVlUni*_nQuant
						EndIf 

						_aLinha := {}

						ImpProd(ZZX->ZZX_CLIFOR, ZZX->ZZX_LOJA, SB1->B1_COD, AllTrim(_oXml:_det [i]:_prod:_cProd:TEXT))

						AADD(_aLinha , {"D1_COD"     , sb1 -> b1_cod   , Nil } )
						AADD(_aLinha , {"D1_DESCRI"  , _sDescri        , Nil } )
						AADD(_aLinha , {"D1_TOTAL"   , _nVlTot         , Nil } )
						AADD(_aLinha , {"D1_UM"      , sb1 -> B1_UM    , Nil } )
						AADD(_aLinha , {"D1_TP"      , sb1 -> B1_TIPO  , Nil } )
						AADD(_aLinha , {"D1_LOCAL"   , sb1 -> B1_LOCPAD, Nil } )
						AADD(_aLinha , {"D1_QUANT"   , _nQuant         , Nil } )
						AADD(_aLinha , {"D1_VUNIT"   , _nVlUni         , Nil } )
						If mv_par05 == 2  // Gerar nota
							AADD(_aLinha , {"D1_TES"     , _sTES       , Nil } )
						EndIf
						If mv_par08 == 1
							AADD(_aLinha , {"D1_PEDIDO"	 , _aRetQry [i, 3]       , Nil } )
							AADD(_aLinha , {"D1_ITEMPC"  , _aRetQry [i, 4]       , Nil } )
						EndIf					
						//AADD(_aAutoSD1, _aLinha[i])	
						AADD(_aAutoSD1, aClone (U_OrdAuto (_aLinha)))
					Next i
				Else
					_lContinua := .F. //20180424
				EndIf

			EndIf

			/*// 20170420 - Adaljan Marques
			DbSelectArea(cArqTemp2)
			//cArqTemp2->(DbCloseArea())
			Ferase(cArqTemp2+".DBF")
			Ferase(cArqTemp2+OrdBagExt())
			*/
		EndIf

		//20141113 - CTE
	ElseIf _lContinua .AND. Upper(AlLTrim(ZZX->ZZX_LAYOUT)) $ 'PROCCTE' .AND. ZZX->ZZX_VERSAO $ '1.04/2.00/3.00'

		//mostra tela de parametros
		pergunte (cPerg, .T.)
		// Pesquisa no SF1 em vez de consultar o campo ZZX_NFGER por que a nota pode ter sido digitada manualmente.
		sf1 -> (dbsetorder (1))  // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
		If sf1 -> (dbseek (xfilial ("SF1") + right (ZZX->ZZX_doc, tamsx3 ("F1_DOC")[1]) + ZZX->ZZX_serie + ZZX->ZZX_clIfor + ZZX->ZZX_loja + ZZX->ZZX_tipoNF, .F.))
			_cStatus := "8"
			_cErroImp := "XML JÁ IMPORTADO/VALIDADO/ACEITO: NOTA JA EXISTENTE NO SISTEMA"
			_log(_cErroImp)
			_Msg ("Ja existe no sistema a nota / pre-nota fiscal referente a este XML.")
			_lContinua = .F.
		EndIf

		// Posiciona cliente ou fornecedor, conforme o tipo de nota.
		If _lContinua
			If ZZX->ZZX_TipoNF == 'N'
				SA2->(DbSetOrder(1))
				If !SA2->(DbSeek(xFilial("SA2") + ZZX->ZZX_CLIFOR + ZZX->ZZX_LOJA, .F.))
					_cStatus := "6"
					_cErroImp := "REMETENTE DESCONHECIDO/FORNECEDOR DO XML NAO ENCONTRADO NO SISTEMA"
					_log(_cErroImp)
					_Msg ("Fornecedor/loja '" + ZZX->ZZX_CLIFOR + '/' + ZZX->ZZX_LOJA + "' nao encontrado.")
					_lContinua = .F.
				Else
					_sUF := SA2->A2_EST 
				EndIf
			Else
				sa1 -> (dbsetorder (1))
				If ! sa1 -> (dbseek (xfilial ("SA1") + ZZX->ZZX_CLIFOR + ZZX->ZZX_LOJA, .F.))
					_cStatus := "6"
					_cErroImp := "REMETENTE DESCONHECIDO/CLIENTE DO XML NAO ENCONTRADO NO SISTEMA"
					_log(_cErroImp)
					_Msg ("Cliente/loja '" + ZZX->ZZX_CLIFOR + '/' + ZZX->ZZX_LOJA + "' nao encontrado.")
					_lContinua = .F.
				Else
					_sUF = sa1 -> a1_est
				EndIf
			EndIf
		EndIf

		// Leitura das duplicatas para tentar definir a condicao de pagamento.
		If _lContinua .and. mv_par05 == 2  // Gerar nota
			_sCondPag = mv_par07
		EndIf

		_F1CHVNFE := _oXml:_infctenorm:_infdoc:_infnfe:_chave:TEXT

		_lCompra:=.F. // 20141217 - verIfica se é NF de Entrada para Adicionar dados na tabela SF8
		//verIfica se é CTE de entrada ou de saida
		cQuery := " SELECT F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA "
		cQuery += " FROM " + RetSqlName("SF1")"
		cQuery += " WHERE D_E_L_E_T_ ='' "
		cQuery += " AND F1_FILIAL='" + xfilial ("SF1") + "'"
		cQuery += " AND F1_CHVNFE='"+_F1CHVNFE+"'"
		_aCTEQry = U_Qry2Array (cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),'SF8',.F.,.F.)

		_aSF8		:={}
		//adiciona dados na tabela SF8 de amarração NF OrigX NF Imp/Frete
		AADD(_aSF8, {"F8_FILIAL"	,xfilial ("SF8")	})
		AADD(_aSF8, {"F8_NFDIFRE"	,ZZX->ZZX_doc		})
		AADD(_aSF8, {"F8_SEDIFRE"	,ZZX->ZZX_Serie	})
		AADD(_aSF8, {"F8_DTDIGIT"	,date()				})
		AADD(_aSF8, {"F8_TRANSP"	,ZZX->ZZX_CliFor	})
		AADD(_aSF8, {"F8_LOJTRAN"	,ZZX->ZZX_Loja	})
		AADD(_aSF8, {"F8_NFORIG"	,SF8->F1_DOC		})
		AADD(_aSF8, {"F8_SERORIG"	,SF8->F1_SERIE		})
		AADD(_aSF8, {"F8_FORNECE"	,ZZX->ZZX_CliFor	})
		AADD(_aSF8, {"F8_LOJA"		,ZZX->ZZX_Loja	})
		AADD(_aSF8, {"F8_TIPO"		,'F'				})

		DbSelectArea("SF8")
		DBCloseArea()
		_lCompra :=.F.
		If len(_aCTEQry)>0 // como comprador
			If _lContinua
				_lCompra :=.T.
				_aAutoSF1	:= {}
				AADD( _aAutoSF1, { "F1_DOC"      , right (alltrim (ZZX->ZZX_doc), tamsx3 ("F1_DOC")[1]),  	Nil } )
				AADD( _aAutoSF1, { "F1_SERIE"    , ZZX->ZZX_Serie,        									Nil } )
				//	AADD( _aAutoSF1, { "F1_TIPO"     , ZZX->ZZX_TipoNF, 										   	nil } )
				AADD( _aAutoSF1, { "F1_TIPO"     , "C",				 										   	NIL } )
				AADD( _aAutoSF1, { "F1_FORMUL"   , " ",           												Nil } )
				AADD( _aAutoSF1, { "F1_EMISSAO"  , stod (strtran (_oXml:_ide:_dhEmi:TEXT, '-', '')),      		Nil } )
				AADD( _aAutoSF1, { "F1_FORNECE"  , ZZX->ZZX_CliFor,      										Nil } )
				AADD( _aAutoSF1, { "F1_LOJA"     , ZZX->ZZX_Loja,         									Nil } )
				AADD( _aAutoSF1, { "F1_EST"      , _sUF,           												Nil } )
				AADD( _aAutoSF1, { "F1_ESPECIE"  , "CTE",         												Nil } )
				AADD( _aAutoSF1, { "F1_CHVNFE"  , _F1CHVNFE,         												Nil } )
				If mv_par05 == 2  // Gerar nota
					AADD( _aAutoSF1, { "F1_COND"     , _sCondPag,         										 Nil } )
				EndIf

				// Prepara array com o item para a nota
				_aAutoSD1 = {}
				cQuery1 := " SELECT D1_ITEM, D1_COD, D1_UM, D1_QUANT, D1_VUNIT, D1_TOTAL, D1_TES  "
				cQuery1 += " FROM " + RetSqlName("SD1")"
				cQuery1 += " WHERE D_E_L_E_T_ ='' "
				cQuery1 += " AND D1_FILIAL='" 	+ xfilial ("SD1") + "'"
				cQuery1 += " AND D1_DOC='"		+_aCTEQry[1,1]+"'"
				cQuery1 += " AND D1_SERIE='"	+_aCTEQry[1,2]+"'"
				cQuery1 += " AND D1_FORNECE='"	+_aCTEQry[1,3]+"'"
				cQuery1 += " AND D1_LOJA='"		+_aCTEQry[1,4]+"'"
				_aSD1Qry = U_Qry2Array (cQuery1)

				// valor total do frete
				_nVlTotF  = val (_oXML:_VPREST:_VTPREST:TEXT)

				//soma os totais
				_total:=0
				for _nItem := 1 to len (_aSD1Qry)
					_total:= _total+_aSD1Qry [_nItem,6]
				Next

				//% de cada item para rateio posterior do frete
				_sPercIT	:={}
				_nPerc		:=0
				_cItem		:=""

				for _nItem := 1 to len (_aSD1Qry)
					_cItem	:= _aSD1Qry [_nItem,1]
					_nPerc	:= (100*_aSD1Qry [_nItem,6])/_total
					_valItem:= (_nVlTotF * _nPerc)/100

					AADD(_sPercIT,{_cItem,_valItem})
				Next

				for _nItem := 1 to len (_aSD1Qry)

					_sProduto = _aSD1Qry[_nItem, 2]

					// Posiciona SB1 no produto para leitura de dados adicionais.
					sb1 -> (dbsetorder (1))
					If ! sb1 -> (dbseek (xfilial ("SB1") + _sProduto, .F.))
						_cStatus := "9"
						_cErroImp := "PRODUTO NAO CADASTRADO"
						_log(_cErroImp)
						_Msg ("Produto '" + _sProduto + "' nao cadastrado.")
						_lContinua = .F.
						exit
					EndIf

					// Define a descricao do produto
					_sDescri  = sb1 -> b1_desc

					// Define o TES. Aqui poderia ser melhorado.
					If mv_par05 == 2  // Gerar nota
						_sTES = mv_par04
					EndIf

					_aLinha  = {}
					AADD(_aLinha , {"D1_COD"     , sb1 -> b1_cod   		, Nil } )
					AADD(_aLinha , {"D1_DESCRI"  , _sDescri        		, Nil } )
					AADD(_aLinha , {"D1_TOTAL"   , _sPercIT[_nItem,2]   , Nil } )
					AADD(_aLinha , {"D1_UM"      , sb1 -> B1_UM    		, Nil } )
					AADD(_aLinha , {"D1_TP"      , sb1 -> B1_TIPO  		, Nil } )
					AADD(_aLinha , {"D1_LOCAL"   , sb1 -> B1_LOCPAD		, Nil } )
					AADD(_aLinha , {"D1_QUANT"   , 0		         	, Nil } )
					AADD(_aLinha , {"D1_VUNIT"   , _sPercIT[_nItem,2]   , Nil } )
					If mv_par05 == 2  // Gerar nota
						AADD(_aLinha , {"D1_TES"     , _sTES       , Nil } )
					EndIf
					AADD(_aAutoSD1, aClone (U_OrdAuto (_aLinha)))
				next
			EndIf

		Else

			If _lContinua
				_aAutoSF1 := {}
				AADD( _aAutoSF1, { "F1_DOC"      , right (alltrim (ZZX->ZZX_doc), tamsx3 ("F1_DOC")[1]),           Nil } )
				AADD( _aAutoSF1, { "F1_SERIE"    , ZZX->ZZX_Serie,        Nil } )
				AADD( _aAutoSF1, { "F1_TIPO"     , ZZX->ZZX_TipoNF, nil})
				AADD( _aAutoSF1, { "F1_FORMUL"   , "N",            Nil } )
				AADD( _aAutoSF1, { "F1_EMISSAO"  , stod (strtran (_oXml:_ide:_dhEmi:TEXT, '-', '')),      Nil } )
				AADD( _aAutoSF1, { "F1_FORNECE"  , ZZX->ZZX_CliFor,      Nil } )
				AADD( _aAutoSF1, { "F1_LOJA"     , ZZX->ZZX_Loja,         Nil } )
				AADD( _aAutoSF1, { "F1_EST"      , _sUF,           Nil } )
				AADD( _aAutoSF1, { "F1_ESPECIE"  , "CTE",         Nil } )
				If mv_par05 == 2  // Gerar nota
					AADD( _aAutoSF1, { "F1_COND"     , _sCondPag,          Nil } )
				EndIf


				// Prepara array com o item para a nota
				_aAutoSD1 = {}

				//busca o codigo do produto/serviço do parametro indicado no sistema
				_sQuery := " SELECT B1_COD, B1_DESC, B1_UM "
				_sQuery += " FROM " + RetSQLName ("SB1")
				_sQuery += " WHERE D_E_L_E_T_ = '' "
				_sQuery += " AND B1_FILIAL  = '" + xfilial ("SB1") + "'"
				_sQuery += " AND B1_COD='"+mv_par03+"' "
				_aRetQry = U_Qry2Array (_sQuery)


				// Se nao encontrou o codigo do produto envia msg para usuario
				If len (_aRetQry) == 0
					_Msg ("Produto não informado no parâmetro. VerIfique!")
					_lContinua = .F.
				Else
					_sProduto = _aRetQry [1, 1]
				EndIf

				If _lContinua=.T.
					// Posiciona SB1 no produto para leitura de dados adicionais.
					sb1 -> (dbsetorder (1))
					If ! sb1 -> (dbseek (xfilial ("SB1") + _sProduto, .F.))
						_cStatus := "9"
						_cErroImp := "PRODUTO NAO CADASTRADO"
						_log(_cErroImp)
						_Msg ("Produto '" + _sProduto + "' nao cadastrado.")
						_lContinua = .F.
					EndIf
					If _lContinua=.T.
						// Define a descricao do produto
						_sDescri  = _aRetQry [1, 2]

						// Define o TES. Aqui poderia ser melhorado.
						If mv_par05 == 2  // Gerar nota
							_sTES = mv_par04
						EndIf

						_nVlTot = val (_oXML:_VPREST:_VTPREST:TEXT)
						_nVlUni = _nVlTot / 1
						_nVlTot = round (1 * _nVlUni, 2)

						_aLinha  = {}
						AADD(_aLinha , {"D1_COD"     , sb1 -> b1_cod   , Nil } )
						AADD(_aLinha , {"D1_DESCRI"  , _sDescri        , Nil } )
						AADD(_aLinha , {"D1_TOTAL"   , _nVlTot         , Nil } )
						AADD(_aLinha , {"D1_UM"      , sb1 -> B1_UM    , Nil } )
						AADD(_aLinha , {"D1_TP"      , sb1 -> B1_TIPO  , Nil } )
						AADD(_aLinha , {"D1_LOCAL"   , sb1 -> B1_LOCPAD, Nil } )
						AADD(_aLinha , {"D1_QUANT"   , 1         	   , Nil } )
						AADD(_aLinha , {"D1_VUNIT"   , _nVlUni         , Nil } )
						AADD(_aLinha , {"D1_NFFATUR" , right (alltrim (ZZX->ZZX_doc), tamsx3 ("F1_DOC")[1]) , Nil } ) //20141217 - Adicionada a NF no campo de rastreamento simetall
						If mv_par05 == 2  // Gerar nota
							AADD(_aLinha , {"D1_TES"     , _sTES       , Nil } )
						EndIf
						AADD(_aAutoSD1, aClone (U_OrdAuto (_aLinha)))
					EndIf
				EndIf
			EndIf
		EndIf

	Else
		_cStatus := "3"
		_cErroImp := "CONTEUDO XML INVALIDO: LAYOUT DE XML DESCONHECIDO"
		_log(_cErroImp)
		_Msg ("Layout ou versao de XML desconhecidos na rotina " + procname ())
		_lContinua = .F.
	EndIf

	// Gera a NF ou pre-NF de entrada.
	If _lContinua
		_aAmbAnt := U_SalvaAmb ()  // As rotinas automaticas alteram o conteudo das variaveis mv_par.
		DbSelectArea("SF1")
		If mv_par05 == 1  // Gerar pre-nota
			MSExecAuto({|x,y,z,a,b| MATA140(x,y,z,a,b)}, _aAutoSF1, _aAutoSD1, 3,,)
		ElseIf mv_par05 == 2  // Gerar nota
			// Abre tela do doc. entrada (parametro .T.) para possibilitar conferencia e manutencao do usuario.
			MATA103 (_aAutoSF1, _aAutoSD1, 3, .T.)
		EndIf
		U_SalvaAmb (_aAmbAnt)
		If lMsErroAuto
			MostraErro()
		Else
			// VerIfica se a nota foi gravada (usuario pode ter cancelado no final)
			If sf1 -> f1_filial         == xfilial ("SF1") ;
			.and. sf1 -> f1_doc     == right (ZZX->ZZX_doc, tamsx3 ("F1_DOC")[1]) ;
			.and. sf1 -> f1_serie   == ZZX->ZZX_serie ;
			.and. sf1 -> f1_fornece == ZZX->ZZX_clIfor ;
			.and. sf1 -> f1_loja    == ZZX->ZZX_loja
				reclock ("ZZX", .F.)
				ZZX->ZZX_NFGer = 'S'
				msunlock ()

				//20141217 - grava tabela SF8 caso seja compra com frete
				If _lCompra ==.T.
					reclock ("SF8", .T.)
					SF8->F8_FILIAL	:= _aSF8[1,2]
					SF8->F8_NFDIFRE	:= _aSF8[2,2]
					SF8->F8_SEDIFRE	:= _aSF8[3,2]
					SF8->F8_DTDIGIT	:= _aSF8[4,2]
					SF8->F8_TRANSP	:= _aSF8[5,2]
					SF8->F8_LOJTRAN	:= _aSF8[6,2]
					SF8->F8_NFORIG	:= _aSF8[7,2]
					SF8->F8_SERORIG	:= _aSF8[8,2]
					SF8->F8_FORNECE	:= _aSF8[9,2]
					SF8->F8_LOJA	:= _aSF8[10,2]
					SF8->F8_TIPO	:= _aSF8[11,2]
					msunlock ()

				EndIf
				_Msg ("Documento '" + sf1 -> f1_doc + "' gerado com sucesso.")
			EndIf
		EndIf
	EndIf
Return



// --------------------------------------------------------------------------
// Trata avisos e erros encontrados no processamento.
Static Function _Msg (_sMsg, _sResultTo, _lImportOK)
	Static _sCompleto := ""
	//_logIni ()

	// Acumula todas as mensagens.
	_sCompleto += _sMsg + chr (13) + chr (10)

	If _sResultTo != NIL
		//	If type ('_sArqLog') == 'C'
		//		_sCompleto += chr (13) + chr (10) + "Mais detalhes no arquivo de log '" + _sArqLog + "'"
		//	EndIf

		// Limpa a mensagem completa, para nao misturar com a proxima.
		_sCompleto = ""
	Else
		u_help (_sMsg)
	EndIf
	//_logFim ()
Return



// --------------------------------------------------------------------------
// Consulta chave na SEFAZ.
User Function ZZXCC (_lAuto, _RecnoZZX)
	//Local _oNFe     := ClsNFe():New ()
	Local cChvnFe	:= ""
	Local _sMsg     := ""
	Local _aRetSEFAZ:= {}
	Local _cQuery   := ""
	Local _lOK      := .T.
	Local cIdEnt	:= "000002" //RetIdEnti() //20180327 

	If _RecnoZZX != NIL
		ZZX-> (dbgoto (_RecnoZZX))
	EndIf
	cChvnFe = alltrim(ZZX->ZZX_chave)

	If !Empty(ZZX->ZZX_chave)
		Processa ({|| _aRetSEFAZ := aClone(ValidSefaz(cChvnFe,cIdEnt))}, "Verificando chave na SEFAZ")
		_log ('retorno sefaz para a chave ', ZZX->ZZX_chave,':', _aRetSEFAZ)
	Else
		_lOK := .F.
	EndIf

	If len (_aRetSEFAZ) == 0 .and. _lOK
		_sMsg += "Nao foi possivel verificar a chave de NF-e"
		_cErroImp := "PROBLEMA NA CHAVE NFE: NAO FOI POSSIVEL VERIFICAR"
		_cStatus := "5"
		If !Empty(_RecnoZZX)
			_cQuery := ""
			_cQuery += "UPDATE " + RetSqlName("ZZX")
			_cQuery += " SET ZZX_STATUS  = '" + _cStatus + "'"
			_cQuery += " WHERE R_E_C_N_O_ = '" + cvaltochar(_RecnoZZX) + "'"
			If TCSQLExec (_cQuery) < 0
				_log ("Problema no update da tabela ZZX C")
			EndIf
		EndIf
	ElseIf _lOK
		If !("Autorizado" $ _aRetSEFAZ [3]) 
			_sMsg += "NF-e foi enviada em ambiente de homologacao. Nao tem valor fiscal."
			_sMsg += ZZX->ZZX_Doc
			_cErroImp := "PROBLEMA NA CHAVE NFE: AMBIENTE HOMOLOGACAO"
			_cStatus := "5"
			If !Empty(_RecnoZZX)
				_cQuery := ""
				_cQuery += "UPDATE " + RetSqlName("ZZX")
				_cQuery += " SET ZZX_STATUS  = '" + _cStatus + "'"
				_cQuery += "  ,  ZZX_DUCC    = '" + dtos(date ()) + "'"
				_cQuery += "  ,  ZZX_HUCC    = '" + left (time (), 5) + "'"
				_cQuery += " WHERE R_E_C_N_O_ = '" + cvaltochar(_RecnoZZX) + "'"
				If TCSQLExec (_cQuery) < 0
					_log(_cQuery)
					_log ("Problema no update da tabela ZZX D")
				EndIf
			EndIf
		Else
			If !Empty(_RecnoZZX)
				_cQuery := ""
				_cQuery += "UPDATE " + RetSqlName("ZZX")
				_cQuery += " SET ZZX_DPCC    = ZZX_DUCC "
				_cQuery += "  ,  ZZX_DUCC    = '" + dtos(date ()) + "'"
				_cQuery += "  ,  ZZX_HUCC    = '" + left (time (), 5) + "'"
				_cQuery += "  ,  ZZX_RETSEF  = '" + _aRetSEFAZ [1] + "'"
				_cQuery += "  ,  ZZX_PROTOC  = '" + _aRetSEFAZ [4] + "'"
				_cQuery += "  ,  ZZX_STATUS  = '" + _cStatus + "'"
				_cQuery += " WHERE R_E_C_N_O_ = '" + cvaltochar(_RecnoZZX) + "'"
				If TCSQLExec (_cQuery) < 0
					_log(_cQuery)
					_log ("Problema no update da tabela ZZX E")
				EndIf

			Else
				reclock ("ZZX", .F.)
				ZZX->ZZX_DPCC = ZZX->ZZX_DUCC
				ZZX->ZZX_DUCC = date ()
				ZZX->ZZX_HUCC = left (time (), 5)
				ZZX->ZZX_RetSEF = _aRetSEFAZ [1]
				ZZX->ZZX_Protoc = _aRetSEFAZ [4]
				msunlock ()
			EndIf

			// Monta mensagem somente se teve dados de retorno.
			If Empty(_aRetSEFAZ [1])
				_sMsg += "Nao foi possivel verificar a chave de NF-e"
				_cErroImp := "PROBLEMA NA CHAVE NFE: NAO FOI POSSIVEL VERIFICAR"
				_cStatus := "5"
				If !Empty(_RecnoZZX)
					_cQuery := ""
					_cQuery += "UPDATE " + RetSqlName("ZZX")
					_cQuery += " SET ZZX_STATUS  = '" + _cStatus + "'"
					_cQuery += " WHERE R_E_C_N_O_ = '" + cvaltochar(_RecnoZZX) + "'"
					If TCSQLExec (_cQuery) < 0
						_log(_cQuery)
						_log ("Problema no update da tabela ZZX F")
					EndIf
				EndIf

			Else
				If ! _aRetSEFAZ [1] $ '100/150'
					If _aRetSEFAZ [1] == '101'
						_sMsg += "Cencelamento de NF-e Homologado!" + chr (13) + chr (10) + chr (13) + chr (10)
						_cStatus := "0"
					Else
						_sMsg += "NF-e NAO autorizada ou autorizada em ambiente de homologacao!" + chr (13) + chr (10) + chr (13) + chr (10)
						_cErroImp := "PROBLEMA NA CHAVE NFE: AMBIENTE HOMOLOGACAO OU NAO AUTORIZADA"
						_cStatus := "5"
						If !Empty(_RecnoZZX)
							_cQuery := ""
							_cQuery += "UPDATE " + RetSqlName("ZZX")
							_cQuery += " SET ZZX_STATUS  = '" + _cStatus + "'"
							_cQuery += "  ,  ZZX_DUCC    = '" + dtos(date ()) + "'"
							_cQuery += "  ,  ZZX_HUCC    = '" + left (time (), 5) + "'"
							_cQuery += " WHERE R_E_C_N_O_ = '" + cvaltochar(_RecnoZZX) + "'"
							If TCSQLExec (_cQuery) < 0
								_log(_cQuery)
								_log ("Problema no update da tabela ZZX G")
							EndIf
						EndIf
					EndIf
				EndIf
				//_sMsg += 'Mensagem de retorno: ' + _aRetSEFAZ [1] + ' - ' + _aRetSEFAZ [2] + chr (13) + chr (10) + chr (13) + chr (10)
				//_sMsg += 'Protocolo: ' + _aRetSEFAZ [4] + chr (13) + chr (10)
				_sMsg += "Mensagem de retorno: " + _aRetSEFAZ[3] + chr (13) + chr (10) + chr (13) + chr (10)
				_sMsg += "Protocolo: " + _aRetSEFAZ[4]
			EndIf
		EndIf
	EndIf
	If ! _lAuto .and. ! Empty(_sMsg) .and. Empty(_RecnoZZX)
		u_help (_sMsg)
	EndIf
	//_logFim ()
Return

// 20170412 - Adaljan Marques
Static Function AP_APONTA()

	//LOCAL _cNotas := ""
	LOCAL _aSolic := {}
	_Marcou := .F.
	DbSelectArea(cArqTemp2)
	DbGoTop()
	ProcRegua(RecCount())

	While !eof()

		If ((cArqTemp2)->A5_OK == cMarca)
			_Marcou := .T.
			Aadd(_aSolic,  {(cArqTemp2)->A5_PRODUTO, (cArqTemp2)->A5_NOMPROD})
			/*If Empty(_cNotas)
			_cNotas += (cArqTemp2)->C1_PRODUTO
			Else
			_cNotas += ";"+(cArqTemp2)->C1_PRODUTO
			EndIf*/
		EndIf
		DbSelectarea(cArqTemp2)
		dbskip()
	EndDo

	If ! _Marcou
		msgAlert("Nenhuma solicitação selecionada!")
	EndIf
Return (_aSolic)

Static Function ValidSefaz(cChave, cIdent)
	//20180327 - Função para validar NFe no SEFAZ
	Local cURL := "http://127.0.0.1:8090" //PadR(GetNewPar("MV_SPEDURL","http://"),250)
	Local cMensagem := ""
	Local oWS
	Local cCodRet := ""
	Local cVersao := ""
	Local aRet := {}
	
	oWs:= WsNFeSBra():New()
	oWs:cUserToken := "TOTVS"
	oWs:cID_ENT := cIdent
	ows:cCHVNFE := cChave
	oWs:_URL := AllTrim(cURL)+"/NFeSBRA.apw"

	If oWs:ConsultaChaveNFE()
		cCodRet := oWs:oWSCONSULTACHAVENFERESULT:cCODRETNFE
		cVersao := oWs:oWSCONSULTACHAVENFERESULT:cVERSAO
		cMensagem := oWs:oWSCONSULTACHAVENFERESULT:cMSGRETNFE
		cProtocolo := oWs:oWSCONSULTACHAVENFERESULT:cPROTOCOLO

		aadd(aRet,cCodRet)
		aadd(aRet,cVersao)
		aadd(aRet,cMensagem)
		aadd(aRet,cProtocolo)
	Else
		Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
	EndIf

Return aRet

Static Function ImpProd(cCliFor, cLoja, cProd, cProdPRF)

	If cProd <> mv_par03
		If ZZX->ZZX_TIPONF == 'N'
			DbSelectArea("SA5")
			DbSeek(xFilial("SA5") + cCliFor + cLoja + cProd)
			If Found() 
				If AllTrim(SA5->A5_CODPRF) <> AllTrim(cProdPRF) 
					Reclock("SA5", .F.)
					SA5->A5_CODPRF	:= cProdPRF
					Msunlock()
				EndIf
			Else
				Reclock("SA5", .T.)
				SA5->A5_FILIAL	:= xFilial("SA5")
				SA5->A5_FORNECE := cCliFoR
				SA5->A5_LOJA	:= cLoja
				SA5->A5_PRODUTO	:= cProd
				SA5->A5_NOMPROD	:= Posicione("SB1",1,xFilial("SB1")+cProd,"B1_DESC")
				SA5->A5_CODPRF	:= cProdPRF
				Msunlock()			
			EndIf
		Else
			DbSelectArea("SA7")
			DbSeek(xFilial("SA7") + cCliFor + cLoja + cProd)
			If Found() 
				If AllTrim(SA7->A7_CODCLI) <> AllTrim(cProdPRF) 
					Reclock("SA7", .F.)
					SA7->A7_CODCLI	:= cProdPRF
					Msunlock()
				EndIf			
			Else
				Reclock("SA7", .T.)
				SA7->A7_FILIAL	:= xFilial("SA5")
				SA7->A7_CLIENTE	:= cCliFoR
				SA7->A7_LOJA	:= cLoja
				SA7->A7_PRODUTO	:= cProd
				SA7->A7_DESCCLI	:= Posicione("SB1",1,xFilial("SB1")+cProd,"B1_DESC")
				SA7->A7_CODCLI	:= cProdPRF
				Msunlock()				
			EndIf
		EndIf
	EndIf

Return

User Function NumPedC(_PedComp)

	//_PedComp := aCols[n][5]		//Retorno da seleção do Filtro

	//VERIFICAR SE O CONTEUDO DO CAMPO FOI APAGADO

	If !Empty(_PedComp) // .And. empty(aCols[n][4])
		DbSelectArea("SC7")
		DbSetOrder(4)	//Produto + Nr. Pedido
		If DbSeek(xFilial("SC7")+aCols[n][3]+Alltrim(_PedComp))
			//Filtro já preenche automatico número do Pedido e do item se encontrado
			aCols[n][5] := _PedComp
			aCols[n][6] := SC7->C7_ITEM
		Else

			MsgAlert("Não foi encontrado o Produto no Pedido Selecionado!", "Alerta do Sistema")

			aCols[n][5] := Tamsx3("C7_NUM")[1]
			aCols[n][6] := Tamsx3("C7_ITEM")[1]
			_PedComp    := ""

		EndIf
	Else
		aCols[n][5] := ""
		aCols[n][6] := ""
	EndIf

	SysRefresh()

Return .T.

User Function VA_IniPd (_sCampo, _lBrowse)
	Local _xRet     := NIL
	Local _sQuery   := ""
	Local _aAreaSX3 := {}
	Local _nLinha   := 0
	Local _n        := 0
	Local _sUser    := ""

	If _sCampo == "ZZX_NOME"
		if _lBrowse
			if zzx -> zzx_tiponf == "N"
				_xRet = fbuscacpo ("SA2", 1, xFilial ("SA2")+ zzx -> zzx_clifor + zzx -> zzx_loja, "A2_NOME")
			else
				_xRet = fbuscacpo ("SA1", 1, xFilial ("SA1")+ zzx -> zzx_clifor + zzx -> zzx_loja, "A1_NOME")
			endif
		else
			if m->zzx_tiponf == "N"
				_xRet = fbuscacpo ("SA2", 1, xFilial ("SA2")+ m->zzx_clifor + m->zzx_loja, "A2_NOME")
			else
				_xRet = fbuscacpo ("SA1", 1, xFilial ("SA1")+ m->zzx_clifor + m->zzx_loja, "A1_NOME")
			endif
		endif
	Endif
Return _xRet

Static Function _Log(_sTexto)
	local _nHdl    := 0
	local _sArqLog := "c:\log.txt"

	if file (_sArqLog)
		_nHdl = fopen(_sArqLog, 1)
	else
		_nHdl = fcreate(_sArqLog, 0)
	endif

	fseek (_nHdl, 0, 2)  // Encontra final do arquivo
	fwrite (_nHdl, _sTexto + chr (13) + chr (10))
	fclose (_nHdl)
Return

// --------------------------------------------------------------------------
// Cria Perguntas no SX1
Static Function _ValidPerg ()
	Local _aRegsPerg := {}

	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes Help
	aadd (_aRegsPerg, {01, "Local do arquivo XML          ", "C", 60, 0,  "",   "DIR", {},    ""})
	aadd (_aRegsPerg, {02, "Caminho(completo)visualizador ", "C", 60, 0,  "",   "DIR", {},    ""})
	aadd (_aRegsPerg, {03, "Cod.produto generico p/entrada", "C", 15, 0,  "",   "SB1", {},    ""})
	aadd (_aRegsPerg, {04, "TES padrao para NF de entrada ", "C", 3,  0,  "",   "SF4", {},    ""})
	aadd (_aRegsPerg, {05, "Gerar pre-nota    			  ", "N", 1,  0,  "",   "   ", {"Pre-nota", "Nota"}, ""})
	aadd (_aRegsPerg, {06, "Buscar descricao do produto em", "N", 1,  0,  "",   "   ", {"XML", "Prod.X fornecedor", "Cadastro produtos"}, ""})
	aadd (_aRegsPerg, {07, "Cond.pagto.padrao p/NF entrada", "C", 3,  0,  "",   "SE4", {},    ""})
	aadd (_aRegsPerg, {08, "Considera Pedido de Compra?	  ", "C", 3,  0,  "",   "   ", {"Sim", "Não"},""})
	U_ValPerg (cPerg, _aRegsPerg)
Return

Static Function VerDuplic(aItem,oDlgPedidos)

	Local Duplicado := "Os seguintes itens possuem ordem de compra duplicada: " + CRLF
	Local _lDp := .T.
	Local _lRet := .T.
	Local LimVal := ''


	//VerIfica se em um dos itens não foi inserido pedido de compra
	For i := 1 To Len(aItem)
		If AllTrim(aItem[i][4]) == ""

			MsgAlert("Há item(ns) sem Pedido de Compra vinculado. É necessário preencher para continuar!","Aviso do Sistema")
			_lRet := .F.
			Exit

		EndIf
	Next
	If !_lRet
		Return .F.
	EndIf


	For i:= 1 to len(aItem)
		For j := 1 to len(aItem)
			_Num1 := AllTrim(aItem[i][4])+AllTrim(aItem[i][5])
			_Num2 := AllTrim(aItem[j][4])+AllTrim(aItem[j][5])
			If _Num1 == _Num2 .And. !(i == j) .And. _Num1 <> ""
				Duplicado += " "+aItem[i][1]+"/"+aItem[i][2]+","
				_lDp := .F.
			EndIf
		Next
	Next


	If _lDp //.And. _lRet
		Close(oDlgPedidos)
		_lConfirma := .T.
	ElseIf !_lDp
		MsgAlert(Duplicado)
	EndIf
Return

User Function LinOkXML(aItem)
	Local lRet := .T.
	Local i
	Local x
	Local _li  

	If aItem:oBrowse <> Nil
		_li  := aItem:oBrowse:nAt
		For x := 1 to Len(aItem:aCols[_li]) - 1
			If Empty(aItem:aCols[_li][x])
				//MsgAlert("Todos os campos devem ser preenchidos!", "Aviso")
				//Return .F.
			EndIf
		Next x	
	Else
		For i := 1 To Len(aItem:aCols)
			For x := 1 to Len(aItem:aCols[i]) - 1
				If Empty(aItem:aCols[i][x])
					//MsgAlert("Todos os campos devem ser preenchidos!", "Aviso")
					//Return .F.
				EndIf
			Next x
		Next i		
	EndIf
Return lRet