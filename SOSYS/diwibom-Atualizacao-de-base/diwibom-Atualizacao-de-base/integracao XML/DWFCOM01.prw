#INCLUDE "PROTHEUS.CH"
#include "RWMAKE.ch"
#include "Colors.ch"
#include "Font.ch"
#Include "HBUTTON.CH"
#include "Topconn.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "Tbiconn.CH"
#include "fileio.ch"
#INCLUDE "APWEBSRV.CH"

// Programa...: DWFCOM01
// Autor......: Robert Koch
// Data.......: 29/05/2011
// Descricao..: Manutencao de arquivos XML de NF-e recebidos de fornecedores.
//
// Historico de alteracoes:
// 19/08/2011 - Robert - Tratamento para importacao de XML destinado a outras filiais.
//                     - Tratamento para NF de retorno deposito (especifico filial 04 Coop.Alianca).
//                     - Melhorada leitura de XML de cancelamentos de notas.
// 05/09/2011 - Robert - Nao preenchia completamente o campo ZZX_DOC quando havia poucas posicoes no XML.
// 06/12/2011 - Robert - Importava tags cNF e cCT como numero da nota, quando o correto eh usar as tags nNF e nCT.
//                     - Verifica se o layout 'enviNFe' contem a tag 'infNFe' (alguns XML parecem nao conter esse nivel).
//



// --------------------------------------------------------------------------
User Function DWFCOM01()

	local _aCores     := ZZXLG (.T.)
	private _nTamDoc  := TamSX3 ('ZS1_DOC')[1]
	private cPerg     := "ZZX       "
	Private aRotina   := {}
	private cCadastro := "XML das NFe de fornecedores"
	Private aFields   := {}
	Private aCols := {}
	Private _cMarca   := GetMark()
	Private cProds
	
	_ValidPerg ()
	pergunte (cPerg, .F.)
	aadd (aRotina, {"&Pesquisar",       "AxPesqui",    0, 1})
	aadd (aRotina, {"&Visualizar",      "AxVisual",    0, 2})
	//	aadd (aRotina, {"&Importar",        "U_ZZXI ()",   0, 3})
	aadd (aRotina, {"Visualiz. XML",    "U_ZS1V()",   0, 2})
	aadd (aRotina, {"&Gerar NF entr.",  "U_ZS1G()",   0, 3})
	aadd (aRotina, {"&Excluir",         "U_ZS1E()",   0, 5})
	aadd (aRotina, {"Pa&rametros",      "pergunte (cPerg, .T.)", 0, 5})
	Private cDelFunc := ".t."  // Valida exclusao
	Private cString  := "ZS1"
	dbSelectArea(cString)
	dbSetOrder(1)
	mBrowse(,,,,cString,,,,,2, _aCores)
return

// --------------------------------------------------------------------------
// Mostra legenda ou retorna array de cores, cfe. o caso.
Static function ZZXLG (_lRetCores)
	Local _i
	local _aCores  := {}
	local _aCores2 := {}
	Aadd (_aCores, {"ZS1->ZS1_STATUS == 'S'"	, 'BR_VERMELHO' , 'NF Gerada'		})
	Aadd (_aCores, {"ZS1->ZS1_STATUS != 'S'"	, 'BR_VERDE'	, 'NF Não Gerada'	})
	/*aadd (_aCores, {"ZS1 -> zzx_nfger == 'S'", 'BR_VERMELHO', 'NF gerada'})
	aadd (_aCores, {"ZS1 -> zzx_nfger != 'S'", 'BR_VERDE',    'NF nao gerada'})
	aadd (_aCores, {"ZS1 -> zzx_CANC  == 1"  , 'BR_PRETO',    'NF Cancelada'})*/
	
	if ! _lRetCores
		for _i = 1 to len (_aCores)
			aadd (_aCores2, {_aCores [_i, 2], _aCores [_i, 3]})
		next
		BrwLegenda (cCadastro, "Legenda", _aCores2)
	else
		for _i = 1 to len (_aCores)
			aadd (_aCores2, {_aCores [_i, 1], _aCores [_i, 2]})
		next
		return _aCores
	endif
return



// --------------------------------------------------------------------------
// Vizualizar XML
User function ZS1V (_sDados)
	local _lContinua := .T.
	local _sNomeArq  := CriaTrab ({}, .F.)
	local _sArq      := MsDocPath () + "\" + _sNomeArq + ".XML"
	local _sTmpPath  := AllTrim (GetTempPath ())
	local _nHdl      := 0
	local _sArqProg  := ""
	local _sXML      := ""
	local _nOpcao    := 0
	private altera   := .F.
	private inclui   := .F.
	private aGets    := {}
	private aTela    := {}
	
	_nOpcao = aviso ("Selecione visualizador", ;
		"Selecione o visualizador a ser usado: padrao do sistema operacional ou visualizador do SEFAZ (cfe. infomado nos parametros)", ;
		{"Padrao", "SEFAZ", "Cancelar"}, ;
		3)
	
	if _nOpcao == 2
		if _lContinua //.and. empty (mv_par02)
			xMensagem := ("Configure o caminho do visualizador nos parametros da rotina.")
			_lContinua := .F.
		endif
		//_sArqProg = alltrim (mv_par02)
		if _lContinua .and. ! file (_sArqProg)
			xMensagem := ("Programa '" + _sArqProg + "' nao encontrado. Verifique os parametros da rotina.")
			_lContinua := .F.
		endif
	elseif _nOpcao == 3
		_lContinua = .F.
	endif
	
	// Extrai o XML do arquivo de memos, grava em arquivo temporario, copia esse arquivo
	// para a pasta temporaria da estacao e deleta-o da pasta de documentos
	if _lContinua
		CursorWait ()
		if valtype (_sDados) == "C"  // Recebi o XML via parametro
			_sXML = _sDados
		else
			_sXML = MSMM (zzx -> zzx_CodMem,,,,3)
		endif
		_nHdl := MsfCreate (_sArq, 0)
		if fWrite (_nHdl, _sXML) == 0
			xMensagem := ("Erro na criacao de arquivo temporario para gravacao do XML")
			_lContinua := .F.
		endif
		fClose (_nHdl)
	endif
	if _lContinua
		CpyS2T (_sArq, _sTmpPath, .T.)
		delete file (_sArq)
		CursorArrow ()
		if _nOpcao == 1  // Visualizador padrao da estacao.
			winexec ("cmd /c start " + _sTmpPath + _sNomeArq + ".xml")
		elseif _nOpcao == 2  // Visualizador da SEFAZ.
			winexec ("cmd /c start " + _sArqProg + " -a " + _sTmpPath + _sNomeArq + ".xml")
		endif
	endif
return



// --------------------------------------------------------------------------
// Exclusao.
User function ZS1E ()
	local _lContinua := .T.
	local _sCodmemo  := zzx -> zzx_CodMem
	private altera   := .F.
	private inclui   := .F.
	private aGets    := {}
	private aTela    := {}
	
	// Pesquisa no SF1 em vez de consultar o campo ZZX_NFGER por que a nota pode ter sido
	// digitada manualmente.
	if _lContinua
		sf1 -> (dbsetorder (1))  // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
		if sf1 -> (dbseek (xfilial ("SF1") + right (zzx -> zzx_doc, tamsx3 ("F1_DOC")[1]) + zzx -> zzx_serie + zzx -> zzx_clifor + zzx -> zzx_loja + zzx -> zzx_tipoNF, .F.))
			_lContinua = msgyesno ("Existe no sistema a nota fiscal referente a este XML. Deseja excluir o XML mesmo assim?")
		endif
	endif
	
	if _lContinua
		// Cria variaveis M->... para a enchoice (a funcao nao cria sozinha)
		RegToMemory ("ZS1", inclui, inclui)
		
		if AxDeleta ("ZS1", zzx -> (recno ()), 5) == 2
			
			// Exclui campo memo.
			if ! empty (_sCodMemo)
				CursorWait ()
				//msmm (_sCodMemo,,,, 2,,, "ZS1", "ZS1_CODMEM")
				Cursorarrow ()
			endif
		endif
	endif
return



// --------------------------------------------------------------------------
// Importacao de arquivo XML.
Static function ZZXI (Arquivo)
	local   _cFilAnt   := ""
	private altera     := .F.
	private inclui     := .T.
	private aGets      := {}
	private aTela      := {}
	private _lImportar := .F.
	private _sArqOrig  := Arquivo
	private _ZZXTipoNF := ""  // Deixar private para ser usada em inicializacao de campos.
	private _ZZXDoc    := ""  // Deixar private para ser usada em inicializacao de campos.
	PRIVATE _ZZXEmi    := ""  // Deixar private para ser usada em inicializacao de campos.
	private _ZZXSerie  := ""  // Deixar private para ser usada em inicializacao de campos.
	private _ZZXCliFor := ""  // Deixar private para ser usada em inicializacao de campos.
	private _ZZXLoja   := ""  // Deixar private para ser usada em inicializacao de campos.
	private _ZZXArqXML := ""  // Deixar private para ser usada em inicializacao de campos.
	private _ZZXXML    := ""  // Deixar private para ser usada em inicializacao de campos.
	private _ZZXChave  := ""  // Deixar private para ser usada em inicializacao de campos.
	private _ZZXLayout := ""  // Deixar private para ser usada em inicializacao de campos.
	private _ZZXVersao := ""  // Deixar private para ser usada em inicializacao de campos.
	private ZZXTipoNF  := ""
	private _sFilDest  := ""
	Private xMensagem  := ''
	Private _SubArq    := ''
	
	/***
	* _________________________________________________________
	* cGetFile(<ExpC1>,<ExpC2>,<ExpN1>,<ExpC3>,<ExpL1>,<ExpN2>)
	* ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
	* <ExpC1> - Expressao de filtro
	* <ExpC2> - Titulo da janela
	* <ExpN1> - Numero de mascara default 1 para *.Exe
	* <ExpC3> - Diretório inicial se necessário
	* <ExpL1> - .F. botão salvar - .T. botão abrir
	* <ExpN2> - Mascara de bits para escolher as opções de visualização do objeto (prconst.ch)
	*/
	a := ''
	Pri := .T.
	
	/*If File(CAMINHO+"AP_D2"+Chr(nLetra)+EXTENSAO)     // ".Txt")
	nFHandle := FOpen(CAMINHO+"AP_D2"+Chr(nLetra)+EXTENSAO,2)   //".Txt",2)
	If nFHandle >= 0
		//Procura o final do arquivo e rtornaao inicio do mesmo
		nTamFile := fSeek(nFHandle,0,2)
		ProcRegua(nTamFile) // Numero de registros a processar
		fSeek(nFHandle,0,0)
		nLeitura := FRead(nFHandle,@cLinha,nTamanhoD2)
		If nLeitura <= 0
			Exit
		EndIf
		FClose(nFHandle)
		Rename CAMINHO+"AP_D2"+EXTENSAO to CAMINHO+"AP_D2"+EXTENSAO+"."+DtoS(Date())
	Endif
Endif*/
//	FT_FUSE(_sArqOrig)
//	FT_FGOTOP()
//While !FT_FEOF()
//	AADD(a,FT_FREADLN())
//	FT_FSKIP()
//Enddo
cArquivo := '\Temppppp\a.xml'
nHdl := FOpen(_sArqOrig)
cTexto := ''
cLinha := ''

/*For i := 1 to len(a)
Pos := rat('Signature'5,a[i])
If Pos > 0
	If Pri
		cTexto +=substr(a[i],Pos+1)
		Pos:=0
		Pri := .F.
	Else
		cTexto +=substr(a[i],1,Pos-1)
		Pos:=0
		Pri := .F.
	Endif
Else
	cTexto +=a[i]
EndIf
FWrite(nHdl, cTexto)
Next*/

nTamFile := fSeek(nHdl,0,2)
ProcRegua(nTamFile) // Numero de registros a processar
fSeek(nHdl,0,0)
nLeitura := FRead(nHdl,@cLinha,nTamFile)
//	FREAD(nHdl,@a,128)
FClose(nHdl)

if ! empty (_sArqOrig)
	processa ({|| _lImportar := _AndaLogo (_sArqOrig)})
endif

If Empty(_sFilDest)
	_sFilDest := '00'
Endif

if _lImportar
	
	DbSelectArea("ZS1")
	DbSetOrder(1)
	DbSeek(_sFilDest+_ZZXDoc+_ZZXSerie+_ZZXCliFor+_ZZXLoja)
	If !Found()
		reclock ("ZS1", .t.)
		ZZX->ZZX_FILIAL := _sFilDest
		ZZX->ZZX_TIPONF := _ZZXTipoNF
		ZZX->ZZX_DOC 	:= _ZZXDoc
		ZZX->ZZX_SERIE  := _ZZXSerie
		ZZX->ZZX_CLIFOR := _ZZXCliFor
		ZZX->ZZX_LOJA   := _ZZXLoja
		ZZX->ZZX_ARQXML := _ZZXArqXML
		ZZX->ZZX_TIPONF := _ZZXTipoNF
		ZZX->ZZX_CHAVE1 := _ZZXChave
		ZZX->ZZX_LAYOUT := _ZZXLayout
		ZZX->ZZX_VERSAO := _ZZXVersao
		ZZX->ZZX_USER   := 'EMAIL'
		ZZX->ZZX_DTIMP  := DDATABASE
		ZZX->ZZX_NFGER  := 'N'
		ZZX->ZZX_CANC   := 2
		ZZX->ZZX_EMISSA := StoD(_ZZXEmi)
		msunlock ()
		msmm (,,, _ZZXXML, 1,,, "ZZX", "ZZX_CODMEM")
	Endif
endif
return



// --------------------------------------------------------------------------
Static Function _AndaLogo ()
	Local _nNota
	local _lContinua := .T.
	local _sDrvRmt   := ""
	local _sDirRmt   := ""
	local _sArqRmt   := ""
	local _sExtRmt   := ""
	local _sVersao   := ""
	local _sUTF8     := ""
	local _nOpcao    := 0
	private _oXml    := NIL
	private cError   := ''
	private cWarning := ''
	
	// Separa drive, diretorio, nome e extensao.
	SplitPath (_sArqOrig, @_sDrvRmt, @_sDirRmt, @_sArqRmt, @_sExtRmt )
	_ZZXArqXML = _sArqRmt + substr (_sExtRmt, 1)  // A funcao retorna dois pontos (..) antes da extensao.
	
	if _lContinua
		if ! file (_sArqOrig)
			xMensagem := ("Arquivo '" + _sArqOrig + "' nao encontrado.")
			_lContinua = .F.
		endif
	endif
	
	// Leitura do arquivo XML
	if _lContinua
		_ZZXXML = memoread (_sArqOrig)
		if empty (_ZZXXML)
			xMensagem := ("Arquivo vazio.")
			_lContinua = .F.
		endif
	endif
	
	// Converte para conjunto de caracteres padrao (remove letras acentuadas, etc.).
	// Se retornar vazio, tenta manter o formato original.
	if _lContinua
		_sUTF8 = EncodeUTF8 (_ZZXXML)
		if ! empty (_sUTF8)
			_ZZXXML = _sUTF8
		endif
	endif
	
	
	// Cria objeto XML para leitura dos dados.
	if _lContinua
		oObj := TXmlManager():New()
		oObj:Parse(_ZZXXML)
		_oXml := XmlParser(_ZZXXML, "_", @cError, @cWarning )
		If !Empty (cError)
			xMensagem := (cError)
			_lContinua = .F.
		EndIf
		If !Empty (cWarning)
			xMensagem := (cWarning)
			_lContinua = .F.
		EndIf
	endif
	
	if _lContinua
		If XMLError () != 0
			xMensagem := ("Erro na geracao do objeto XML")
			_lContinua = .F.
		endif
	endif
	
	
	// Verifica o Layout (tipo de documento XML) e faz as chamadas para as funcoes de importacao
	// passando como parametro apenas a parte (subnivel) do XML que interessa. Por exemplo, o
	// layout 'NFe' eh semelhante ao subnivel 'NFe' do 'nfeProc' e, por isso, a funcao de
	// importacao pode ser a mesma, desde que receba o nivel certo do XML.
	if _lContinua
		do case
		case type ("_oXml:_nfeProc") == "O" // Layout de compartilhamento da NF-e.
			_ZZXLayout = 'procNFe'
			_ZZXVersao = _oXml:_nfeProc:_versao:TEXT
			_lContinua = _Importa (_oXml:_nfeProc:_NFe:_infNfe, _ZZXLayout, _ZZXVersao, _ZZXXML)
			
		case type ("_oXml:_NFe") == "O"  // Layout da NF-e.
			_ZZXLayout = 'NFe'
			_ZZXVersao = _oXml:_NFe:_infNfe:_versao:TEXT
			_lContinua = _Importa (_oXml:_NFe:_infNfe, _ZZXLayout, _ZZXVersao, _ZZXXML)
			
		case type ("_oXml:_cteProc") == "O"  // Conhecimento de frete
			_ZZXLayout = 'procCTe'
			_ZZXVersao = _oXml:_cteProc:_versao:TEXT
			_lContinua = _Importa (_oXml:_cteProc:_CTe:_infCte, _ZZXLayout, _ZZXVersao, _ZZXXML)
			
		case type ("_oXml:_CTe") == "O"  // Conhecimento de frete
			_ZZXLayout = 'CTe'
			_ZZXVersao = _oXml:_CTe:_infCte:_versao:TEXT
			_lContinua = _Importa (_oXml:_CTe:_infCte, _ZZXLayout, _ZZXVersao, _ZZXXML)
			
		case type ("_oXml:_procEventoNFe") == "O" // Cancelamento de Nota
			//If _oXml:_procEventoNFe:_evento:_infEvento:_detEvento:_descEvento:TEXT == "Cancelamento"
			//	AADD(_cNFCancelada,_oXml:_procEventoNFe:_retEvento:_infEvento:_chNFe:TEXT)
			//U_SendMail ('Info01@eletronor.com.br', "NF cancelada", NIL)
			//	Endif
		case type ("_oXml:_enviNFe") == "O"  // Mensagem de envio de lote de NF-e.
			_ZZXLayout = 'enviNFe'
			_ZZXVersao = _oXml:_enviNFe:_versao:TEXT
			
			// Importa em loop, pois este tipo de documento pode ter mais de uma nota.
			if valtype (_oXml:_enviNFe:_NFe) == "A"  // Mais de uma nota
				for _nNota = 1 to len (_oXml:_enviNFe:_NFe)
					//_lContinua = _Importa (_oXml:_enviNFe:_NFe[_nNota]:_infNFe, _ZZXLayout, _ZZXVersao, _ZZXXML)
					if type ("_oXmlOri:_enviNFe:_NFe[_nNota]:_ide") == "O"
						_lContinua = _Importa (_oXml:_enviNFe:_NFe[_nNota], _ZZXLayout, _ZZXVersao, _ZZXXML)
					elseif type ("_oXmlOri:_enviNFe:_NFe[_nNota]:_infNFe") == "O"
						_lContinua = _Importa (_oXml:_enviNFe:_NFe[_nNota]:_infNFe, _ZZXLayout, _ZZXVersao, _ZZXXML)
					endif
					if ! _lContinua
						exit
					endif
				next
			else
				//_lContinua = _Importa (_oXml:_enviNFe:_NFe:_infNFe, _ZZXLayout, _ZZXVersao, _ZZXXML)
				if type ("_oXmlOri:_enviNFe:_NFe:_ide") == "O"
					_lContinua = _Importa (_oXml:_enviNFe:_NFe, _ZZXLayout, _ZZXVersao, _ZZXXML)
				elseif type ("_oXmlOri:_enviNFe:_NFe:_infNFe") == "O"
					_lContinua = _Importa (_oXml:_enviNFe:_NFe:_infNFe, _ZZXLayout, _ZZXVersao, _ZZXXML)
				endif
			endif
			
		case type ("_oXml:_resultadoConsulta") == "O"
			xMensagem := ("Arquivo de consulta de situacao da NFe. Nao contem dados de NFe, por isso sera´ automaticamente movido para a pasta de arquivos ignorados.")
			_Move (_sArqOrig, "Ignorados")
			
		case type ("_oXml:_procCancNFe") == "O"
			_ZZXLayout = "cancNFe"
			_ZZXVersao = _oXml:_procCancNfe:_versao:TEXT
			_lContinua = _Cancela (_oXml, _ZZXLayout, _ZZXVersao)
			
		otherwise
			xMensagem := ("Layout de XML desconhecido na rotina " + procname ())
			_lContinua = .F.
		endcase
	endif
	
	
	// Move o arquivo para outro diretorio, conforme o resultado da importacao.
	if _lContinua
		_Move (_sArqOrig, "Importados")
	else
		_Move (_sArqOrig, "Ignorados")
		
	endif
	
	If !_lContinua
		nCTE := RAT ('CTE', UPPER(_sArqOrig))
		If nCTE == 0
			U_SendMail ('Info01@eletronor.com.br', "XML não importado",UPPER(_sArqOrig)+ chr(13)+chr(10)+chr(13)+xMensagem, {}, NIL)
		Endif
	Endif
	
	
	
return _lContinua



// --------------------------------------------------------------------------
static function _Importa (_oXml, _ZZXLayout, _ZZXVersao, _ZZXXML)
	local _lContinua := .T.
	local _sQuery    := ""
	local _sSQL      := ""
	local _sTipoDoc  := ""
	local _aCFOP     := {}
	local _sEmit     := ""
	local _sDest     := ""
	local _sNomeDest := ""
	local _sNomeEmit := ""
	local _sNome     := ""
	local _nDet      := 0
	local _aAreaSM0  := {}
	
	// Busca dados principais do documento.
	if _lContinua .and. _ZZXVersao $ "1.10/1.03/2.00/3.10"
		_ZZXChave  = _oXml:_Id:TEXT
		_ZZXSerie  = _oXml:_ide:_serie:TEXT
		_sEmit     = _oXml:_emit:_CNPJ:TEXT
		_sNomeEmit = _oXml:_emit:_xNome:TEXT
	else
		xMensagem := ("Versao '" + _ZZXVersao + "' de XML nao suportada.")
		_lContinua = .F.
	endif
	if _lContinua
		do case
		case _ZZXLayout $ 'procCTe/CTe' .and. _ZZXVersao $ "1.03/"
			_sTipoDoc  = "CTE"
			//_ZZXDoc    = padl (alltrim (_oXml:_ide:_nCT:TEXT), _nTamDoc, '0')
			_ZZXDoc    = val(alltrim (_oXml:_ide:_nNF:TEXT))
			_ZZXDoc    = cvaltochar(_ZZXDoc)
			_sDest     = _oXml:_rem:_CNPJ:TEXT
			_sNomeDest = _oXml:_rem:_xNome:TEXT
			aadd (_aCFOP, _oXml:_ide:_CFOP:TEXT)
		case _ZZXLayout $ 'procNFe/NFe/enviNFe' .and. _ZZXVersao $ "1.10/2.00"
			_sTipoDoc  = "NF"
			_ZZXDoc    = val(alltrim (_oXml:_ide:_nNF:TEXT))
			_ZZXDoc    = cvaltochar(_ZZXDoc)
			_ZZXEmi    := _oXml:_ide:_dEmi:TEXT
			_ZZXEmi    := SubStr(_ZZXEmi,1,4)+SubStr(_ZZXEmi,6,2)+SubStr(_ZZXEmi,9,2)
			_sDest     = iif (valtype (XmlChildEx (_oXml:_dest, '_CNPJ')) == "O", _oXml:_dest:_CNPJ:TEXT, _oXml:_dest:_CPF:TEXT)
			_sNomeDest = _oXml:_dest:_xNome:TEXT
			
			// Monta lista dos CFOPs da nota
			if valtype (_oXml:_det) == "A"  // Tem mais de um item na nota
				for _nDet = 1 to len (_oXml:_det)
					aadd (_aCFOP, _oXml:_det[_nDet]:_prod:_CFOP:TEXT)
				next
			else
				aadd (_aCFOP, _oXml:_det:_prod:_CFOP:TEXT)
			endif
		case _ZZXLayout $ 'procNFe/NFe/enviNFe' .and. _ZZXVersao $ "3.10"
			
			_sTipoDoc  = "NF"
			_ZZXDoc    = val(alltrim (_oXml:_ide:_nNF:TEXT))
			_ZZXDoc    = cvaltochar(_ZZXDoc)
			_ZZXEmi    := _oXml:_ide:_dhEmi:TEXT
			_ZZXEmi    := SubStr(_ZZXEmi,1,4)+SubStr(_ZZXEmi,6,2)+SubStr(_ZZXEmi,9,2)
			_sDest     = iif (valtype (XmlChildEx (_oXml:_dest, '_CNPJ')) == "O", _oXml:_dest:_CNPJ:TEXT, _oXml:_dest:_CPF:TEXT)
			_sNomeDest = _oXml:_dest:_xNome:TEXT
			
			// Monta lista dos CFOPs da nota
			if valtype (_oXml:_det) == "A"  // Tem mais de um item na nota
				for _nDet = 1 to len (_oXml:_det)
					aadd (_aCFOP, _oXml:_det[_nDet]:_prod:_CFOP:TEXT)
				next
			else
				aadd (_aCFOP, _oXml:_det:_prod:_CFOP:TEXT)
			endif
			
		otherwise
			xMensagem := ("Layout de XML '" + _ZZXLayout + "' desconhecido ou versao '" + _ZZXVersao + "' de XML nao suportada na rotina " + procname ())
			_lContinua = .F.
		endcase
	endif
	
	
	// Verificar se o destinatario eh outra filial do sistema.
	_sFilDest = ""
	if _lContinua .and. alltrim (_sDest) != alltrim (sm0 -> m0_cgc)
		dbselectarea ("SM0")
		_aAreaSM0 = getarea ()
		sm0 -> (dbgotop ())
		do while ! sm0 -> (eof ())
			if alltrim (_sDest) == alltrim (sm0 -> m0_cgc)
				//	if msgyesno ("Este arquivo XML destina-se `a filial " + sm0 -> m0_codfil + "(" + alltrim (sm0 -> m0_filial) + "). Deseja importa-lo nessa filial?")
				_sFilDest = sm0 -> m0_codfil
			endif
			sm0 -> (dbskip ())
		enddo
		restarea (_aAreaSM0)
	endif
	
	// Verifica destinatario.
	if _lContinua
		if alltrim (_sDest) != alltrim (sm0 -> m0_cgc) .and. empty (_sFilDest)
			xMensagem := ("Arquivo XML destina-se ao CNPJ '" + _sDest + "' (" + alltrim (_sNomeDest) + ")" + chr (13) + chr (10) + chr (13) + chr (10) + "CNPJ emitente: '" + _sEmit + "' (" + alltrim (_sNomeEmit) + ")")
			_lContinua = .F.
		endif
	endif
	
	
	// Especifico para notas de retorno
	//if sm0 -> m0_cgc == '88612486000160' .and. _sEmit == '88612486000402'
	//	_ZZXTipoNF = "D"
	//else
	// Verifica tipo de documento atraves do CFOP do primeiro item da nota.
	if _lContinua
		_ZZXTipoNF = "N"  // A maioria eh normal.
		if _sTipoDoc == "NF"
			for _nDet = 1 to len (_aCFOP)
				// Todos os CFOP de entrada  ---> if left (_aCFOP [_nDet], 1) $ "567" .and. substr (_aCFOP [_nDet], 2, 3) $ "201/202/208/209/210/410/411/412/413/503/553/555/556/660/661/662/664/665/902/903/906/907/909/913/916/918/919/921/925"
				
				// Verifica se trata-se de CFOP de devolucao de clientes
				if left (_aCFOP [_nDet], 1) $ "567" .and. substr (_aCFOP [_nDet], 2, 3) $ "201/202/210/410/411/412/413/503/553/555/556/603/660/661/909/913/918/919"
					_ZZXTipoNF = "D"
					exit
				elseif left (_aCFOP [_nDet], 1) $ "567" .and. substr (_aCFOP [_nDet], 2, 3) $ "208/209/662/664/665/902/903/906/907/916/921/925"
					_ZZXTipoNF = "N"
					exit
				endif
			next
		endif
	endif
	//endif
	
	// Verifica cadastro do fornecedor ou cliente, conforme o caso.
	if _lContinua
		if _ZZXTipoNF == "N"
			sa2 -> (dbsetorder (3))  // A2_FILIAL+A2_CGC
			if ! sa2 -> (dbseek (xfilial ("SA2") + _sEmit, .F.))
				xMensagem := ("Fornecedor nao encontrado com o CNPJ lido no XML ('" + _sEmit + "'). Este XML nao sera' importado.")
				_lContinua = .F.
			else
				_ZZXCliFor = sa2 -> a2_cod
				_ZZXLoja   = sa2 -> a2_loja
				_sNome   = sa2 -> a2_nome
			endif
		else
			sa1 -> (dbsetorder (3))  // A1_FILIAL+A1_CGC
			if ! sa1 -> (dbseek (xfilial ("SA1") + _sEmit, .F.))
				xMensagem := ("Cliente nao encontrado com o CNPJ lido no XML ('" + _sEmit + "'). Este XML nao sera' importado.")
				_lContinua = .F.
			else
				_ZZXCliFor = sa1 -> a1_cod
				_ZZXLoja   = sa1 -> a1_loja
				_sNome   = sa1 -> a1_nome
			endif
		endif
	endif
	
	// Verifica se a nota jah foi importada.
	if _lContinua
		_sQuery := ""
		_sQuery += " SELECT COUNT (*)"
		_sQuery +=   " FROM " + RetSQLName ("ZZX") + " ZZX "
		_sQuery +=  " WHERE D_E_L_E_T_ = ''"
		_sQuery +=    " AND ZZX_FILIAL = '" + iif (empty (_sFilDest), xfilial ("ZZX"), _sFilDest) + "'"
		_sQuery +=    " AND ZZX_CLIFOR = '" + _ZZXCliFor + "'"
		_sQuery +=    " AND ZZX_LOJA   = '" + _ZZXLoja   + "'"
		_sQuery +=    " AND ZZX_DOC    = '" + _ZZXDoc    + "'"
		_sQuery +=    " AND ZZX_SERIE  = '" + _ZZXSerie  + "'"
		_sQuery +=    " AND ZZX_TIPONF = '" + _ZZXTipoNF  + "'"
		if U_RetSQL (_sQuery) != 0
			xMensagem := ("Doc/serie '" + _ZZXDoc + '/' + _ZZXSerie + "' ja consta no arquivo para o fornecedor/loja '" + _ZZXCliFor + '/' + _ZZXLoja + "'")
			_lContinua = .F.
		endif
	endif
return _lContinua



// --------------------------------------------------------------------------
// Tratamento para mensagem de cancelamento de NFe.
Static Function _Cancela (_oXml, _ZZXLayout, _ZZXVersao)
	local _lContinua := .T.
	local _sJustif   := ""
	local _lAutoriz  := .F.
	
	if _ZZXVersao $ '2.00'
		_ZZXChave = _oXml:_procCancNFe:_cancNFe:_infCanc:_Id:TEXT
		
		// Procura justificativa para o cancelamento.
		if valtype (XmlChildEx (_oXml:_procCancNFe:_retCancNfe:_infCanc, '_xJust')) == 'O'
			_sJustif = _oXml:_procCancNFe:_retCancNfe:_infCanc:_xJust:TEXT
		else
			if valtype (XmlChildEx (_oXml:_procCancNFe:_cancNFe:_infCanc, '_xJust')) == 'O'
				_sJustif = _oXml:_procCancNFe:_cancNFe:_infCanc:_xJust:TEXT
			endif
		endif
		if _oXml:_procCancNFe:_retCancNfe:_infCanc:_cStat:TEXT == '101'  // Cancelamento autorizado
			_lAutoriz = .T.
		endif
	else
		u_help ("Versao '" + _ZZXVersao + "' sem tratamento na funcao " + procname ())
	endif
	_lContinua = msgnoyes ("O arquivo trata do cancelamento da NFe '" + _ZZXChave + "'" + chr (13) + chr (10) + ;
		"com a seguinte justificativa: '" + _sJustif + "'" + chr (13) + chr (10) + ;
		iif (_lAutoriz, "", "Entretanto, NAO encontrei nesse arquivo a autorizacao para o cancelamento da NF-e." + chr (13) + chr (10)) + ;
		"Deseja importar o arquivo?")
return _lContinua



// --------------------------------------------------------------------------
// Move o arquivo importado para uma subpasta, para evitar nova tentativa de importacao.
Static Function _Move (_sArq, _sDest)
	local _sDrvRmt := ""
	local _sDirRmt := ""
	local _sArqRmt := ""
	local _sExtRmt := ""
	local _sPath   := ""
	
	// Separa drive, diretorio, nome e extensao.
	SplitPath (_sArq, @_sDrvRmt, @_sDirRmt, @_sArqRmt, @_sExtRmt )
	
	// Cria diretorio, caso nao exista
	makedir (_sDrvRmt + _sDirRmt + _sDest)
	
	// Copia o arquivo e depois deleta do local original.
	copy file (_sDrvRmt + _sDirRmt + _sArqRmt + _sExtRmt) to (_sDrvRmt + _sDirRmt + _sDest + "\" + _sArqRmt + _sExtRmt)
	if ! file (_sDrvRmt + _sDirRmt + _sDest + "\" + _sArqRmt + _sExtRmt)
		u_help ("Erro ao mover arquivo " + _sArqRmt + _sExtRmt)
	else
		delete file (_sDrvRmt + _sDirRmt + _sArqRmt + _sExtRmt)
	endif
return



// --------------------------------------------------------------------------
// Geracao de NF de entrada no sistema.
User function ZS1G ()
	Local _nNota,_nItem
	local _sXML      := ""
	local _lContinua := .T.
	local _aAmbAnt   := {}
	local cError     := ""
	local cWarning   := ""
	local _oXml      := NIL
	local _oXmlOri   := NIL
	local _aAutoSF1  := {}
	local _aRetQry   := {}
	local _sProduto  := ""
	local _sUF       := ""
	Local  aCols := {}
	Local _cMarca   := getMark()
	private _aAutoSD1  := {}
	private lMsHelpAuto := .F.  // se .t. direciona as mensagens de help
	private lMsErroAuto := .F.  // necessario a criacao
	private altera   := .F.
	private inclui   := .T.
	private aGets    := {}
	private aTela    := {}
	Private xMensagem := ''
	Private _lImp
	Private oDlgZZY := nil
	Private _lConfirma := .F.
	// Cria objeto XML para leitura dos dados.
	
	SetKey(VK_F6,{||Iif(oDlgZZY == NIL,FiltraSC7(),)}) //U_VisuaSC(GDFieldGet( "C7_NUMSC" , n ), GDFieldGet( "C7_ITEMSC" , n ))
	
	
	if _lContinua
		//_sXML = MSMM (ZS1 -> ZS1_CodMem,,,,3)
		_oXmlOri := XmlParser(_sXML, "_", @cError, @cWarning )   // XMLXFUN: normal: 30/09/09 16:11
		If !Empty (cError)
			xMensagem := (cError)
			_lContinua = .F.
		EndIf
		If !Empty (cWarning)
			xMensagem := (cWarning)
			_lContinua = .F.
		EndIf
	endif
	if _lContinua
		If XMLError () != 0
			xMensagem := ("Erro na geracao do objeto XML")
			_lContinua = .F.
		endif
	endif
	
	// Verifica o Layout (tipo de documento XML) e separa a parte do XML que interessa para a importacao.
	if _lContinua
		do case
		case upper (alltrim (zzx -> zzx_layout)) == "PROCNFE"
			_oXml = _oXmlOri:_nfeProc:_NFe:_infNfe
			_cTransf := _oXml:_emit:_CNPJ:TEXT
		case upper (alltrim (zzx -> zzx_layout)) == "NFE"
			_oXml = _oXmlOri:_NFe:_infNfe
			_cTransf := _oXml:_emit:_CNPJ:TEXT
		case upper (alltrim (zzx -> zzx_layout)) == "PROCCTE"
			_oXml = _oXmlOri:_cteProc:_CTe:_infCte
		case upper (alltrim (zzx -> zzx_layout)) == "CTE"
			_oXml = _oXmlOri:_CTe:_infCte
		case upper (alltrim (zzx -> zzx_layout)) == "ENVINFE"
			
			// Como este tipo de documento pode ter mais de uma nota, percorre os elementos
			// ateh encontrar a nota correta (para cada nota do XML foi gerado um registro
			// no ZZX e, agora, estah sendo processado apenas um desses registros do ZZX).
			if valtype (_oXmlOri:_enviNFe:_NFe) != "A"  // Havia apenas uma nota
				// Transforma o nodo em array
				XmlNode2Arr (_oXmlOri:_enviNFe, "_enviNFe")
			endif
			for _nNota = 1 to len (_oXmlOri:_enviNFe:_NFe)
				if _oXmlOri:_enviNFe:_NFe[_nNota]:_ide:_serie:TEXT     == zzx -> zzx_serie ;
						.and. _oXml:_enviNFe:_NFe[_nNota]:_emit:_CNPJ:TEXT == zzx -> zzx_clifor ;
						.and. padl (alltrim (_oXml:_enviNFe:_NFe[_nNota]:_ide:_nNF:TEXT), _nTamDoc, '0') == zzx -> zzx_doc ;  // .and. _oXml:_enviNFe:_NFe[_nNota]:_ide:_cNF:TEXT   == zzx -> zz_doc ;
						.and. _oXml:_enviNFe:_NFe[_nNota]:_dest:_CNPJ:TEXT == sm0 -> m0_cgc
					_oXml = _oXmlOri:_enviNFe:_NFe[_nNota]:_infNFe
					exit
				endif
			next
			
		otherwise
			xMensagem := ("Layout de XML desconhecido na rotina " + procname ())
			_lContinua = .F.
		endcase
	endif
	
	
	
	if _lContinua .and. valtype (_oXml) == NIL
		xMensagem := ("Nao foi possivel extrair dados suficientes do XML na rotina " + procname ())
		_lContinua = .F.
	endif
	
	if _lContinua .and. upper (alltrim (zzx -> zzx_Layout)) $ 'procCTe/CTe'
		xMensagem := ("Importacao de CTe ainda nao implementada.")
		_lContinua = .F.
	endif
	if _lContinua .and. zzx -> zzx_TipoNF == "D"
		xMensagem := ("Importacao de devolucoes ainda nao implementada.")
		_lContinua = .F.
	endif
	
	if _lContinua .and. upper (alltrim (zzx -> zzx_Layout)) $ 'PROCNFE/NFE/ENVINFE' .and. zzx -> zzx_versao $ '1.10/2.00/3.10'
		
		// Pesquisa no SF1 em vez de consultar o campo ZZX_NFGER por que a nota pode ter sido digitada manualmente.
		sf1 -> (dbsetorder (1))  // F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
		if sf1 -> (dbseek (xfilial ("SF1") + zzx -> zzx_doc + zzx -> zzx_serie + zzx -> zzx_clifor + zzx -> zzx_loja + zzx -> zzx_tipoNF, .F.))
			xMensagem := ("Ja existe no sistema a nota / pre-nota fiscal referente a este XML.")
			//_lContinua = .F.
		endif
		
		// Posiciona cliente ou fornecedor, conforme o tipo de nota.
		if _lContinua
			if zzx -> zzx_TipoNF == 'N'
				sa2 -> (dbsetorder (1))
				if ! sa2 -> (dbseek (xfilial ("SA2") + zzx -> zzx_clifor + zzx -> zzx_loja, .F.))
					xMensagem := ("Fornecedor/loja '" + zzx -> zzx_clifor + '/' + zzx -> zzx_loja + "' nao encontrado.")
					_lContinua = .F.
				else
					_sUF = sa2 -> a2_est
				endif
			else
				sa1 -> (dbsetorder (1))
				if ! sa1 -> (dbseek (xfilial ("SA1") + zzx -> zzx_clifor + zzx -> zzx_loja, .F.))
					xMensagem := ("Cliente/loja '" + zzx -> zzx_clifor + '/' + zzx -> zzx_loja + "' nao encontrado.")
					_lContinua = .F.
				else
					_sUF = sa1 -> a1_est
				endif
			endif
		endif
		
		// Leitura das duplicatas para tentar definir a condicao de pagamento.
		/*if _lContinua .and. mv_par05 == 2  // Gerar nota
		_sCondPag = mv_par07
	endif*/
	_lTransf := .F.
	
	If _cTransf $ '05047273000105/05047273000296/05047273000377/05047273000458/05047273000539/05047273000610'
		_lTransf := .T.
	Endif
	_sCondPag := 001
	if _lContinua
		_aAutoSF1 := {}
		AADD( _aAutoSF1, { "F1_DOC"      , alltrim (zzx -> zzx_doc), Nil } )
		AADD( _aAutoSF1, { "F1_SERIE"    , zzx -> zzx_Serie, Nil } )
		AADD( _aAutoSF1, { "F1_TIPO"     , zzx -> zzx_TipoNF, Nil})
		AADD( _aAutoSF1, { "F1_FORMUL"   , "N", Nil } )
		If ZZX->ZZX_VERSAO $ '1.10/2.00'
			AADD( _aAutoSF1, { "F1_EMISSAO"  , stod(SubStr(strtran(_oXml:_ide:_dEmi:TEXT, '-', ''),1,8)), Nil } )
		ElseIf ZZX->ZZX_VERSAO $ '3.10'
			AADD( _aAutoSF1, { "F1_EMISSAO"  , stod(SubStr(strtran(_oXml:_ide:_dhEmi:TEXT, '-', ''),1,8)), Nil } )
		EndIf
		AADD( _aAutoSF1, { "F1_FORNECE"  , zzx -> zzx_CliFor, Nil } )
		AADD( _aAutoSF1, { "F1_LOJA"     , zzx -> zzx_Loja, Nil } )
		AADD( _aAutoSF1, { "F1_EST"      , _sUF, Nil } )
		AADD( _aAutoSF1, { "F1_ESPECIE"  , "SPED", Nil } )
		AADD( _aAutoSF1, { "F1_CHVNFE"  , substr(zzx -> zzx_chave1,4), Nil } )
		//if mv_par05 == 2  // Gerar nota
		AADD( _aAutoSF1, { "F1_COND"     , MV_PAR03, Nil } )
		
		_nPesoB := 0
		_nPesoL := 0
		
		If AttIsMemberOf(_oXml:_transp,"_vol")
			If ValType(_oXml:_transp:_vol) == "A" // Tem mais de um item na nota
				For _nVol = 1 to Len(_oXml:_transp:_vol)
					If valtype (_oXml:_transp:_vol[_nVol]:_qvol) == "O"
						AADD( _aAutoSF1, { "F1_VOLUME"+cValToChar(_nVol), val(_oXml:_transp:_vol[_nVol]:_qvol:TEXT), Nil } )
					EndIf
					If valtype (_oXml:_transp:_vol[_nVol]:_esp) == "O"
						AADD( _aAutoSF1, { "F1_ESPECI"+cValToChar(_nVol), _oXml:_transp:_vol[_nVol]:_esp:TEXT, Nil } )
					EndIf
					If valtype (_oXml:_transp:_vol[_nVol]:_pesol) == "O"
						_nPesoL += val(_oXml:_transp:_vol[_nVol]:_pesol:TEXT)
					EndIf
					If valtype (_oXml:_transp:_vol[_nVol]:_pesob) == "O"
						_nPesoB += val(_oXml:_transp:_vol[_nVol]:_pesob:TEXT)
					EndIf
				Next
			Else
				If AttIsMemberOf(_oXml:_transp:_vol,"_qvol")
					AADD(_aAutoSF1,{"F1_VOLUME1", val(_oXml:_transp:_vol:_qvol:TEXT),Nil})
				EndIf
				If AttIsMemberOf(_oXml:_transp:_vol,"_esp")
					AADD( _aAutoSF1, { "F1_ESPECI1", _oXml:_transp:_vol:_esp:TEXT, Nil } )
				EndIf
				If AttIsMemberOf(_oXml:_transp:_vol,"_pesol")
					_nPesoL += val(_oXml:_transp:_vol:_pesol:TEXT)
				EndIf
				If AttIsMemberOf(_oXml:_transp:_vol,"_pesob")
					_nPesoB += val(_oXml:_transp:_vol:_pesob:TEXT)
				EndIf
			EndIf
		EndIf
		
		AADD( _aAutoSF1, { "F1_PLIQUI"   , _nPesoL, Nil } )
		AADD( _aAutoSF1, { "F1_PBRUTO"   , _nPesoB, Nil } )
		AADD( _aAutoSF1, { "E2_NATUREZ"  , MV_PAR04, Nil } )
		//endif*/
		
		// Prepara array com o item para a nota
		_aAutoSD1 = {}
		
		// Transforma os nodos de detalhes em array (caso a nota tenha apenas um item o mesmo)
		// estarah como tipo 'NOD') para poder processar todos da mesma forma.
		if valtype (_oXml:_det) != "A"
			XmlNode2Arr (_oXml:_det, "_det")
		endif
		
		cProds := ""
		
		for _nItem = 1 to len (_oXml:_det)
			
			//Busca apenas do cadastro de produtos, pelo código alternativo
			
			_cCodXml := alltrim (_oXml:_det [_nItem]:_prod:_cProd:TEXT)
			
			_sProduto := UPPER(_oXml:_det [_nItem]:_prod:_cProd:TEXT)
			
			// Posiciona SB1 no produto para leitura de dados adicionais.
			If !_lTransf
				If  ZZX -> ZZX_CliFor == '000209' .Or. ZZX -> ZZX_CliFor == '000456'
					sb1 -> (dbOrderNickName("CODCOME"))
					if ! sb1 -> (dbseek (xfilial ("SB1") + _sProduto, .F.))
						xMensagem := ("Produto '" + _sProduto + "' não cadastrado.")
						_lContinua = .F.
					endif
				Else
					sb1 -> (dbOrderNickName("CODFAB"))
					if ! sb1 -> (dbseek (xfilial ("SB1") + _sProduto, .F.))
						xMensagem := ("Produto '" + _sProduto + "' não cadastrado.")
						_lContinua = .F.
					endif
				EndIf
			Else
				sb1 -> (DbSetOrder(1))
				if ! sb1 -> (dbseek (xfilial ("SB1") + _sProduto, .F.))
					xMensagem := ("Produto '" + _sProduto + "' não cadastrado.")
					_lContinua = .F.
				endif
			Endif
			
			/*if mv_par06 == 1
			_sDescri  = alltrim (_oXml:_det [_nItem]:_prod:_xProd:TEXT)
		elseif mv_par06 == 2 .and. len (_aRetQry) > 0
			_sDescri  = _aRetQry [1, 2]
		else
			_sDescri  = sb1 -> b1_desc
		endif*/
		_sDescri  = alltrim (_oXml:_det [_nItem]:_prod:_xProd:TEXT)
		
		
		// Define o TES. Aqui poderia ser melhorado.
		/*if mv_par05 == 2  // Gerar nota
		_sTES = mv_par04
	endif*/
	
	
	//Verificar a existencia dos campos <xPed> e <nItemPed> , se existirem, preencher campo D1_PEDIDO, D1_ITEMPC
	//Cuidar com o tamanho dos campos
	
	_nValST    := "0"
	_nValICMS  := "0"
	_nTotBase  := "0"
	_nPICMS    := "0"
	_nVlTot  = val (_oXml:_det [_nItem]:_prod:_vProd:TEXT)
	_nQuant  = val (_oXml:_det [_nItem]:_prod:_qCom:TEXT)
	_sUM     = _oXml:_det [_nItem]:_prod:_uCom:TEXT
	_PosCam := 0
	_l12 := .F.
	_cNCM := _oXML:_DET[_nItem]:_PROD:_NCM:TEXT
	
	
	
	If !_lTransf
		//Tramontina -- segunda unidade de medida 25-09-2014
		If SB1->B1_DCONV > 0
			_nQuant := Round(_nQuant/SB1->B1_DCONV,2)
		EndIf
	EndIf
	
	DbSelectArea("SZH")
	DbSetOrder(1)
	If dbSeek(xFilial("SZH")+Alltrim(_cNCM))
		If SZH->ZH_REDUCAO > 0
			_l12 := .T.
		Endif
	Endif
	
	_cFCI := ''
	If (XmlChildEx (_oXml:_DET[_NITEM]:_PROD,"_NFCI")<>Nil)
		_cFCI := (_oXml:_det[_nItem]:_prod:_nFCI:TEXT)
	Endif
	//	MsgInfo(_cFCI)
	
	Do Case
	Case (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS,"_ICMS00")<>Nil)
		If (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS00,"_vICMSST")<>Nil)
			_nValST   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS00:_vICMSST:TEXT
			_nValICMS := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS00:_vICMS:TEXT
			_nTotBase := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS00:_vBCST:TEXT
			_nPICMS   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS00:_pICMS:TEXT
		EndIf
	Case (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS,"_ICMS10")<>Nil)
		If (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS10,"_VICMSST")<>Nil)
			_nValST   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS10:_vICMSST:TEXT
			_nValICMS := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS10:_vICMS:TEXT
			_nTotBase := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS10:_vBCST:TEXT
			_nPICMS   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS10:_pICMS:TEXT
		EndIf
	Case (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS,"_ICMS20")<>Nil)
		If (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS20,"_vICMSST")<>Nil)
			_nValST   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS20:_vICMSST:TEXT
			_nValICMS := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS20:_vICMS:TEXT
			_nTotBase := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS20:_vBCST:TEXT
			_nPICMS   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS20:_pICMS:TEXT
		EndIf
	Case (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS,"_ICMS30")<>Nil)
		If (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS30,"_vICMSST")<>Nil)
			_nValST   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS30:_vICMSST:TEXT
			_nValICMS := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS30:_vICMS:TEXT
			_nTotBase := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS30:_vBCST:TEXT
			_nPICMS   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS30:_pICMS:TEXT
		EndIf
	Case (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS,"_ICMS40")<>Nil)
		If (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS40,"_vICMSST")<>Nil)
			_nValST   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS40:_vICMSST:TEXT
			_nValICMS := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS40:_vICMS:TEXT
			_nTotBase := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS40:_vBCST:TEXT
			_nPICMS   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS40:_pICMS:TEXT
		EndIf
	Case (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS,"_ICMS41")<>Nil)
		If (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS41,"_vICMSST")<>Nil)
			_nValST   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS41:_vICMSST:TEXT
			_nValICMS := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS41:_vICMS:TEXT
			_nTotBase := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS41:_vBCST:TEXT
			_nPICMS   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS41:_pICMS:TEXT
		EndIf
	Case (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS,"_ICMS50")<>Nil)
		If (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS50,"_vICMSST")<>Nil)
			_nValST   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS50:_vICMSST:TEXT
			_nValICMS := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS50:_vICMS:TEXT
			_nTotBase := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS50:_vBCST:TEXT
			_nPICMS   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS50:_pICMS:TEXT
		EndIf
	Case (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS,"_ICMS51")<>Nil)
		If (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS51,"_vICMSST")<>Nil)
			_nValST   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS51:_vICMSST:TEXT
			_nValICMS := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS51:_vICMS:TEXT
			_nTotBase := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS51:_vBCST:TEXT
			_nPICMS   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS51:_pICMS:TEXT
		EndIf
	Case (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS,"_ICMS60")<>Nil)
		If (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS60,"_vICMSST")<>Nil)
			_nValST   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS60:_vICMSST:TEXT
			_nValICMS := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS60:_vICMS:TEXT
			_nTotBase := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS60:_vBCST:TEXT
			_nPICMS   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS60:_pICMS:TEXT
		EndIf
	Case (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS,"_ICMS70")<>Nil)
		If (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS70,"_vICMSST")<>Nil)
			_nValST   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS70:_vICMSST:TEXT
			_nValICMS := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS70:_vICMS:TEXT
			_nTotBase := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS70:_vBCST:TEXT
			_nPICMS   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS70:_pICMS:TEXT
		EndIf
	Case (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS,"_ICMS90")<>Nil)
		If (XmlChildEx ( _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS90,"_vICMSST")<>Nil)
			_nValST   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS90:_vICMSST:TEXT
			_nValICMS := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS90:_vICMS:TEXT
			_nTotBase := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS90:_vBCST:TEXT
			_nPICMS   := _oXML:_DET[_nItem]:_IMPOSTO:_ICMS:_ICMS90:_pICMS:TEXT
		EndIf
	EndCase
	
	
	// Arredonda valor total p/ 2 casas p/ compatibilizar com SFT, SF3, SE2, CD2, contabilizacao, SPED, etc, coisa e tal...
	_nQuant = round (_nQuant, TamSX3 ("D1_QUANT")[2])
	_nVlUni = _nVlTot / _nQuant
	_nVlTot = round (_nQuant * _nVlUni, 2)
	_nValICMS := val(_nValICMS)
	_nValST := val(_nValST)
	_nTotBase := val(_nTotBase)
	
	_nValST := round (_nValST, TamSX3 ("D1_VALSTDA")[2])
	
	If _l12
		_nValSTDA := round (_nTotBase*0.12, TamSX3 ("D1_VALSTDA")[2])
	Else
		_nValSTDA := round (_nValST+_nValICMS, TamSX3 ("D1_VALSTDA")[2])
	EndIf
	
	If cfilant $ '02/03'
		_nValST := 0
		_nValSTDA := 0
	EndIf
	
	cProds += sb1 -> b1_cod+"/"
	_aLinha  = {}
	AADD(_aLinha , {"D1_ITEM"    , RIGHT("0000"+cvaltochar(_nItem),4)  , Nil, Nil })
	AADD(_aLinha , {"D1_COD"     , SB1->B1_COD     , Nil, Nil })
	AADD(_aLinha , {"D1_DESCRI"  , _sDescri        , Nil, Nil })
	AADD(_aLinha , {"D1_TOTAL"   , _nVlTot         , Nil, Nil })
	AADD(_aLinha , {"D1_UM"      , SB1->B1_UM      , Nil, Nil })
	AADD(_aLinha , {"D1_TP"      , SB1->B1_TIPO    , Nil, Nil })
	AADD(_aLinha , {"D1_QUANT"   , _nQuant         , Nil, Nil })
	AADD(_aLinha , {"D1_VUNIT"   , _nVlUni         , Nil, Nil })
	AADD(_aLinha , {"D1_VALSTDA" , _nValSTDA   	   , Nil, Nil })
	AADD(_aLinha , {"D1_ICMSRET" , _nValST    	   , Nil, Nil })
	AADD(_aLinha , {"D1_BRICMS"  , _nTotBase  	   , Nil, Nil })
	If !_lTransf
		aadd(_aLinha , {"D1_PEDIDO",'',.F.,Nil})
		aadd(_aLinha , {"D1_ITEMPC",'',.F.,Nil})
	EndIf
	If SB1->B1_RASTRO == 'L'
		_cLote := U_EL_RolBob(SB1->B1_COD,.T.,_nQuant)
		aadd(_aLinha,{"D1_LOTECTL",_cLote,Nil, Nil})
		//aadd(_aLinha,{"D1_LOTECTL",_cLote,.f.,Nil})
	Else
		aadd(_aLinha,{"D1_LOTECTL",'',Nil, Nil})
		//aadd(_aLinha,{"D1_LOTECTL",'',.f.,Nil})
	EndIf
	
	//EndIf
	//if mv_par05 == 2  // Gerar nota
	If !Empty(MV_PAR01)
		AADD(_aLinha , {"D1_LOCAL",MV_PAR01,Nil, Nil})
		_PosCam++
	Endif
	If !Empty(MV_PAR02)
		AADD(_aLinha , {"D1_TES", mv_par02,Nil, Nil} )
		//AADD(_aLinha , {"D1_TES", mv_par02,.f.,Nil} )
		_PosCam++
	EndIf
	
	AADD(_aAutoSD1,_aLinha)
	
next
endif

else
	xMensagem := ("Layout ou versao de XML desconhecidos na rotina " + procname ())
	_lContinua = .F.
endif


// Gera a NF ou pre-NF de entrada.
if _lContinua
	_lRet := 0
	
	If !_lTransf
		acols := AlteraTeste(_aAutoSD1)
		LimVal := QtdSup := ''
		For i := 1 to len(acols)
			If _aAutoSD1[i][2][2] == acols[i][1] .And. _aAutoSD1[i][1][2] == RIGHT("0000"+cvaltochar(i),4)
				_aAutoSD1[i][13][2] := acols[i][3]
				_aAutoSD1[i][12][2] := Alltrim(acols[i][2])
				
				If !Empty(_aAutoSD1[i][12][2])
					DbSelectArea("SC7")
					DbSetOrder(4)
					DbSeek(xFilial("SC7")+_aAutoSD1[i][2][2]+_aAutoSD1[i][12][2]+_aAutoSD1[i][13][2])
					If Found()
						_nVlUnSC7 := SC7->C7_PRECO
						_nQtdSC7 := SC7->C7_QUANT
					Else
						_nVlUnSC7 := 0.00
						_nQtdSC7  := 0.00
					Endif
					
					_nVlUnSC7 := NoRound(_nVlUnSC7,2)
					
					_nPercPerm := ((NoRound(_aAutoSD1[i][8][2],2) * 100) / _nVlUnSC7) - 100
					
					aItens := StrToKarr( GetMv("ML_PERNFPC") , '/')
					For _nItens := 1 to Len(aItens)
						_nPosDeli := Rat('-',aItens[_nItens])
						_nValor := val(substr(aItens[_nItens],1,_nPosDeli-1))
						If _aAutoSD1[i][8][2] < _nValor
							_nPerc  := val(substr(aItens[_nItens],_nPosDeli+1))
						EndIf
					Next
					
					
					If _nPercPerm > _nPerc //GetMv("ML_PERNFPC")
						
						_lRet := 1
						LimVal += AllTrim(_aAutoSD1[i][2][2])+"/"+AllTrim(_aAutoSD1[i][1][2])+"; "
					Endif
					
					//testar aqui questao da quantidade maior que no pedido
					
					if _aAutoSD1[i][7][2] > _nQtdSC7
						QtdSup += AllTrim(_aAutoSD1[i][2][2])+"/"+AllTrim(_aAutoSD1[i][1][2])+"; "
						_lRet := 2
					endif
					
				Endif
				
			Endif
		Next
		
		
		If _lRet == 1
			//	MsgBox("Valor Unitário do(s) Produto(s) "+LimVal+" fora dos padrões permitidos. Verifique!")
		ElseIf _lRet == 2
			MsgBox("Quantidade do(s) produto(s) "+QtdSup+" maior que o pedido de compra. Verifique!")
		EndIf
		
		_lPed := .T.
		For i := 1 to len(_aAutoSD1)
			If Empty(_aAutoSD1[i][12][2])
				_lPed := .F.
			Endif
		Next
		If !_lPed
			MsgAlert("Não foi encontrado Pedido de Compra!")
		Endif
	Else
		For i := 1 to len(acols)
			//	_aAutoSD1[i][11][2] := ''//acols[i][3]
			//	_aAutoSD1[i][10][2] := ''//acols[i][2]
		Next
	EndIf
	
	lMsHelpAuto := .F.  // se .t. direciona as mensagens de help
	lMsErroAuto := .F.  // necessario a criacao
	_aAmbAnt := U_SalvaAmb ()  // As rotinas automaticas alteram o conteudo das variaveis mv_par.
	DbSelectArea("SB1")
	DbsetOrder(1)
	If Dbseek(xFilial("SB1")+_aAutoSD1[1][2][2])
		a:=1
	Endif
	DbSelectArea("SF1")
	
	If Empty(MV_PAR02)
		Alert("Informe o TES!")
		//		MSExecAuto({|x,y,z|Mata140(x,y,z)},_aAutoSF1,_aAutoSD1,3)
	Else
		_lImp := .T.
		MATA103(_aAutoSF1, _aAutoSD1, 3, .T.)
		//	MATA103(_aAutoSF1, _aAutoSD1, 3)
		//	MSExecAuto({|x,y,z|MATA103(x,y,z)},_aAutoSF1,_aAutoSD1,3,NIL)
	EndIf
	
	U_SalvaAmb (_aAmbAnt)
	If !Empty (cWarning) .And. _lConfirma
		xMensagem := (cWarning)
	EndIf
	If lMsErroAuto .And. _lConfirma
		MostraErro()
		reclock ("ZZX", .F.)
		zzx -> zzx_NFGer = 'N'
		msunlock ()
	else
		// Verifica se a nota foi gravada (usuario pode ter cancelado no final)
		if sf1 -> f1_filial == xfilial ("SF1") ;
				.and. sf1 -> f1_doc     == right (zzx -> zzx_doc, tamsx3 ("F1_DOC")[1]) ;
				.and. sf1 -> f1_serie   == zzx -> zzx_serie ;
				.and. sf1 -> f1_fornece == zzx -> zzx_clifor ;
				.and. sf1 -> f1_loja    == zzx -> zzx_loja
			reclock ("ZZX", .F.)
			zzx -> zzx_NFGer = 'S'
			msunlock ()
			xMensagem := ("Documento '" + sf1 -> f1_doc + "' gerado com sucesso.")
		endif
	endif
endif
If !Empty(xMensagem) //.And. _lConfirma
	MsgInfo(xMensagem)
Endif
return



// --------------------------------------------------------------------------
// Cria Perguntas no SX1
Static Function _ValidPerg ()
	local _aRegsPerg := {}
	
	//                     PERGUNT                           TIPO TAM DEC VALID F3     Opcoes Help
	//aadd (_aRegsPerg, {01, "Local do arquivo XML          ", "C", 60, 0,  "",   "DIR", {},    ""})
	//aadd (_aRegsPerg, {02, "Caminho(completo)visualizador ", "C", 60, 0,  "",   "DIR", {},    ""})
	//aadd (_aRegsPerg, {03, "Cod.produto generico p/entrada", "C", 15, 0,  "",   "SB1", {},    ""})
	//aadd (_aRegsPerg, {04, "TES padrao para NF de entrada ", "C", 3,  0,  "",   "SF4", {},    ""})
	//aadd (_aRegsPerg, {01, "Gerar nota ou pre-nota        ", "N", 1,  0,  "",   "   ", {"Pre-nota", "Nota"},    ""})
	aadd (_aRegsPerg, {01, "Armazém                       ", "C", 2,  0,  "",   "", {},    ""})
	aadd (_aRegsPerg, {02, "TES padrao                    ", "C", 3,  0,  "",   "SF4", {},    ""})
	aadd (_aRegsPerg, {03, "Cond.pagto                    ", "C", 3,  0,  "",   "SE4", {},    ""})
	aadd (_aRegsPerg, {04, "Natureza                      ", "C", 3,  0,  "",   "SED", {},    ""})
	//aadd (_aRegsPerg, {06, "Buscar descricao do produto em", "N", 1,  0,  "",   "   ", {"XML", "Prod.X fornecedor", "Cadastro produtos"},    ""})
	//aadd (_aRegsPerg, {07, "Cond.pagto.padrao p/NF entrada", "C", 3,  0,  "",   "SE4", {},    ""})
	U_ValPerg (cPerg, _aRegsPerg)
Return



Static Function AlteraTeste(aItem)
	
	Local nx
	Local nI
	//Local oGetDados
	Local lConfirma := .T.
	Local _aAreaPV1 := GetArea()
	//Local lFecha
	/*Local aRotina := {{"Pesquisar", "AxPesqui", 0, 1},;
		{"Visualizar", "AxVisual", 0, 2},;
		{"Incluir", "AxInclui", 0, 3},;
		{"Alterar", "AxAltera", 0, 4},;
		{"Excluir", "AxDeleta", 0, 5}}   */
	//Static oDlg
	nUsado := 4
	Private aHeader := {}
	Private lRefresh := .T.
	aCols := {}
	
	//SetKey(VK_F6,{||FiltraSC7()})
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SD1")
	
	aCampSD1 := {"D1_COD"}
	
	cValid := ""
	
	Aadd(aHeader,{'Produto','TTTESTE','@!',15,0,cValid,"",'C','','V'})
	Aadd(aHeader,{'Pedido Compra','_PedComp','@!',08,0,'U_NumPedC()',"",'C','SA1','V'})
	Aadd(aHeader,{'Item Pedido Compra','_ItemComp','@!',03,0,cValid,"",'C','SA1','V'})
	Aadd(aHeader,{'Ped. Comp. RA','_cPedRA','@!',15,0,cValid,"",'C','SA1','V'})
	//	Aadd(aHeader,{'Quantidade','_QtdPed',"@E 999,999.99",09,2,cValid,"",'N','','V'})
	
	
	/*"Status",;//X3Titulo()
	"Z4_STATUS",;  //X3_CAMPO
	"@!",;		//X3_PICTURE
	1,;			//X3_TAMANHO
	0,;			//X3_DECIMAL
	"",;			//X3_VALID
	"",;			//X3_USADO
	"C",;			//X3_TIPO
	"",;			//X3_F3
	"V",;			//X3_CONTEXT
	"",;			//X3_CBOX
	"",;			//X3_RELACAO
	""})			//X3_WHEN */
	
	
	
	For nx := 1 to len(aItem)
		
		//Cria um linha em branco para prencher
		_aTmp := Array(nUsado+1)
		
		//Tem que preencher na ordem do aHeader
		
		_aTmp[aScan(aHeader, {|x| AllTrim(x[2])=="TTTESTE"})]    := aItem[nx,2,2]
		_aTmp[aScan(aHeader, {|x| AllTrim(x[2])=="_PedComp"})]   := Space(8)
		_aTmp[aScan(aHeader, {|x| AllTrim(x[2])=="_ItemComp"})]  := Space(4)
		_aTmp[aScan(aHeader, {|x| AllTrim(x[2])=="_cPedRA"})]    := Space(4)
		//	_aTmp[aScan(aHeader, {|x| AllTrim(x[2])=="_QtdPed"})]    := aItem[nx,7,2]
		
		_aTmp[nUsado+1] := .F. // campo de delete
		
		Aadd(aCols,_aTmp)
		
	Next
	
	_aCampoAlt := {"TTTESTE","_PedComp","_ItemComp","_cPedRA"}
	_at2 := {}
	aCampos := {}
	
	AADD(aCampos,{'T9_OK'			,'#','@!','2','0'})
	AADD(aCampos,{'T9_PEDIDO'		,'Pedido','@!','8','0'})
	AADD(aCampos,{'T9_PEDROC'		,'Pedido RockWell','@!','8','0'})
	AADD(aCampos,{'T9_ITEM'			,'Item','@!','3','0'})
	AADD(aCampos,{'T9_PRODUTO'		,'PRODUTO','@!','15','0'})
	AADD(aCampos,{'T9_DESC'			,'Descrição','@!','40','0'})
	AADD(aCampos,{'T9_UM'			,'Un','@!','02','0'})
	AADD(aCampos,{'T9_QTDE'			,'Qtde','@EZ 999,999.9999','10','4'})
	AADD(aCampos,{'T9_UNIT'			,'Unitario','@EZ 9,999,999.99','12','2'})
	AADD(aCampos,{'T9_TOTAL'		,'Total','@EZ 99,999,999.99','14','2'})
	AADD(aCampos,{'T9_DTPRV'		,'Dt.Prev','','10','0'})
	AADD(aCampos,{'T9_ALMOX'		,'Alm','','2','0'})
	AADD(aCampos,{'T9_OBSERV'		,'Observação','@!','30','0'})
	AADD(aCampos,{'T9_CCUSTO'		,'C.Custo','@!','6','0'})
	AADD(aCampos,{'T9_CONAPRO'		,'Bloqueio','@!','1','0'})
	
	Cria_TC9()
	Monta_TC9()
	
	
	If !Empty(TC9->(RecCount()))
		
		DbSelectArea('TC9')
		//DEFINE MSDIALOG oDlgPedidos TITLE "Dig.Cod.Substituicao" FROM C(177),C(192) TO C(509),C(659) PIXEL
		
		@ 100,005 TO 500,750 DIALOG oDlgPedidos TITLE "Pedidos de Compras Associados ao XML selecionado!"
		@ 006,005 TO 100,325 BROWSE "TC9" MARK "T9_OK" FIELDS aCampos Object _oBrwPed
		DesmarcaTudo()
		
		oGetDados := MsGetDados():New(100, 005, 190, 325, 4, "U_LINHAOK", "U_VALTC9",, .T., _at2, , .F., Len(aCols), "U_FIELDOK", "U_SUPERDEL", , "U_DELOK", oDlgPedidos)//,aHeader,aCols)
		
		
		@ 015,328 BUTTON "Marcar Tudo"         SIZE 45,15 ACTION MsAguarde({||MarcarTudo()},'Marcando Registros...')
		@ 035,328 BUTTON "Desmarcar Tudo"      SIZE 45,15 ACTION MsAguarde({||DesMarcaTudo()},'Desmarcando Registros...')
		@ 055,328 BUTTON "Processar"	       SIZE 45,15 ACTION MsAguarde({||ProcessaTudo(aItem) },'Gerando e Enviando Arquivo...')
		@ 170,328 BUTTON "Confirmar"		   SIZE 45,15 PIXEL OF oDlgPedidos Action MsAguarde({||VerDuplic(aCols,oDlgPedidos)})
		
		DbSelectArea('TC9')
		
		_oBrwPed:bMark := {|| Marcar()}
		
		ACTIVATE DIALOG oDlgPedidos CENTERED
		
	Endif
	RestArea(_aAreaPV1)
Return(acols)

Static FUNCTION Cria_TC9()
	
	If Select("TC9") <> 0
		TC9->(dbCloseArea())
	Endif
	
	
	aFields   := {}
	AADD(aFields,{"T9_OK"     ,"C",02,0})
	AADD(aFields,{"T9_PEDROC" ,"C",08,0})
	AADD(aFields,{"T9_PEDIDO" ,"C",06,0})
	AADD(aFields,{"T9_ITEM"   ,"C",04,0})
	AADD(aFields,{"T9_PRODUTO","C",15,0})
	AADD(aFields,{"T9_DESC"   ,"C",40,0})
	AADD(aFields,{"T9_UM"     ,"C",02,0})
	AADD(aFields,{"T9_QTDE"   ,"N",6,0})
	AADD(aFields,{"T9_UNIT"   ,"N",12,2})
	AADD(aFields,{"T9_TOTAL"  ,"N",14,2})
	AADD(aFields,{"T9_DTPRV"  ,"D",08,0})
	AADD(aFields,{"T9_ALMOX"  ,"C",02,0})
	AADD(aFields,{"T9_CONAPRO","C",01,0})
	AADD(aFields,{"T9_OBSERV" ,"C",30,0})
	AADD(aFields,{"T9_CCUSTO" ,"C",06,0})
	AADD(aFields,{"T9_REG" ,"N",10,0})
	cArq:=Criatrab(aFields,.T.)
	DBUSEAREA(.t.,,cArq,"TC9")
	
Return(.T.)


Static Function Monta_TC9()
	// Irá efetuar a checagem de pedidos de compras
	// em aberto para este fornecedor e os itens desta nota fiscal a ser importa
	// será demonstrado ao usuário se o pedido de compra deverá ser associado
	// a entrada desta nota fiscal
	
	cQuery := ""
	cQuery += " SELECT  C7_NUM T9_PEDIDO,     "
	cQuery += " 		C7_ITEM T9_ITEM,    "
	cQuery += " 	    C7_PRODUTO T9_PRODUTO, "
	cQuery += " 		B1_DESC T9_DESC,    "
	cQuery += " 		B1_UM T9_UM,		"
	cQuery += " 		C7_QUANT T9_QTDE,   "
	cQuery += " 		C7_PRECO T9_UNIT,   "
	cQuery += " 		C7_TOTAL T9_TOTAL,   "
	cQuery += " 		C7_DATPRF T9_DTPRV,  "
	cQuery += " 		C7_LOCAL T9_ALMOX, "
	cQuery += " 		C7_OBS T9_OBSERV, "
	cQuery += " 		C7_CC T9_CCUSTO, "
	cQuery += " 		C7_CONAPRO T9_CONAPRO, "
	cQuery += " 		C7_EPEDCRW T9_PEDROC, "
	cQuery += " 		SC7.R_E_C_N_O_ T9_REG "
	cQuery += " FROM " + RetSqlName("SC7") + " SC7, " + RetSqlName("SB1") + " SB1 "
	cQuery += " WHERE C7_FILIAL = '" + xFilial("SC7") + "' "
	cQuery += " AND B1_FILIAL = '" + xFilial("SB1") + "' "
	cQuery += " AND SC7.D_E_L_E_T_ = ' ' "
	cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += " AND C7_QUANT > C7_QUJE  "
	cQuery += " AND C7_RESIDUO = ''  "
	//cQuery += " AND C7_CONAPRO <> 'B'  "
	cQuery += " AND C7_ENCER = '' "
	cQuery += " AND C7_PRODUTO = B1_COD "
	cQuery += " AND C7_FORNECE = '" + SA2->A2_COD + "' "
	//cQuery += " AND C7_LOJA = '" + SA2->A2_LOJA + "' "
	cQuery += " AND C7_PRODUTO IN" + FormatIn( cProds, "/")
	
	cQuery += " ORDER BY C7_NUM, C7_ITEM, C7_PRODUTO "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CAD",.T.,.T.)
	TcSetField("CAD","T9_DTPRV","D",8,0)
	Dbselectarea("CAD")
	
	While CAD->(!EOF())
		RecLock("TC9",.T.)
		For _nX := 1 To Len(aFields)
			If !(aFields[_nX,1] $ 'T9_OK')
				If aFields[_nX,2] = 'C'
					_cX := 'TC9->'+aFields[_nX,1]+' := Alltrim(CAD->'+aFields[_nX,1]+')'
				Else
					_cX := 'TC9->'+aFields[_nX,1]+' := CAD->'+aFields[_nX,1]
				Endif
				_cX := &_cX
			Endif
		Next
		TC9->T9_OK := ""
		MsUnLock()
		
		DbSelectArea('CAD')
		dBSkip()
	EndDo
	
	Dbselectarea("CAD")
	DbCloseArea()
	Dbselectarea("TC9")
	DbGoTop()
	
	_cIndex:=Criatrab(Nil,.F.)
	_cChave:="T9_PEDIDO"
	Indregua("TC9",_cIndex,_cChave,,,"Ordenando registros selecionados...")
	DbSetIndex(_cIndex+ordbagext())
	SysRefresh()
	
Return(.T.)

Static Function ProcessaTudo(aItem)
	
	PassI := ""
	Dbselectarea("TC9")
	DbGoTop()
	While !EOF()
		For i:=1 to len(acols)
			If acols[i][1] == TC9->T9_PRODUTO
				If acols[i][1] == TC9->T9_PRODUTO .And. !(aItem[i][7][2] > TC9->T9_QTDE) .And. !(cvaltochar(StrZero(i,4)) $ PassI)
					PassI +="/"+cvaltochar(StrZero(i,4))
					If TC9->T9_OK == _cMarca
						aCols[i][2] := TC9->T9_PEDIDO
						aCols[i][3] := TC9->T9_ITEM
						aCols[i][4] := TC9->T9_PEDROC
						RecLock('TC9',.F.)
						TC9->T9_QTDE -= aItem[i][7][2]
						MsUnlock()
					Endif
				Endif
			EndIf
		Next
		Dbselectarea("TC9")
		dBSkip()
		_nPos :=  aCols[1][2]
	Enddo
	
Static Function MarcarTudo()
	DbSelectArea('TC9')
	dbGoTop()
	While !Eof()
		MsProcTxt('Aguarde...')
		RecLock('TC9',.F.)
		TC9->T9_OK := _cMarca
		MsUnlock()
		DbSkip()
	EndDo
	DbGoTop()
	DlgRefresh(oDlgPedidos)
	SysRefresh()
Return(.T.)

******************************************
Static Function DesmarcaTudo()
	DbSelectArea('TC9')
	dbGoTop()
	While !Eof()
		//	MsProcTxt('Aguarde...')
		RecLock('TC9',.F.)
		TC9->T9_OK := ThisMark()
		MsUnlock()
		DbSkip()
	EndDo
	DbGoTop()
	DlgRefresh(oDlgPedidos)
	SysRefresh()
Return(.T.)

******************************************
Static Function Marcar()
	DbSelectArea('TC9')
	RecLock('TC9',.F.)
	If Empty(TC9->T9_OK)
		TC9->T9_OK := _cMarca
	Endif
	MsUnlock()
	SysRefresh()
Return(.T.)


/*User Function NumPedC()
	
	If empty(aCols[n][3]) .And. !Empty(_PedComp)
		DbSelectArea("SC7")
		DbSetOrder(4)
		If DbSeek(xFilial("SC7")+aCols[n][1]+Alltrim(_PedComp))
			aCols[n][3] := SC7->C7_ITEM
		Else
			dbOrderNickName("_EPEDCRW")
			If DbSeek(xFilial("SC7")+_PedComp)
				While !EOF() .And. Alltrim(SC7->C7_EPEDCRW) == Alltrim(_PedComp)
					If Alltrim(aCols[n][1]) == Alltrim(SC7->C7_PRODUTO)
						aCols[n][2] := SC7->C7_NUM
						aCols[n][3] := SC7->C7_ITEM
						aCols[n][4] := SC7->C7_EPEDCRW
					EndIf
					DbSelectArea("SC7")
					DbSkip()
				Enddo
			Endif
		EndIf
	EndIf
Return .T.
*/


Static Function FiltraSC7()
	Local cQuery
	Local oLstSB1 := nil
	Private _bRet := .F.
	Private aDadosZZY := {}
	//SetKey(VK_F6, {||})
	//Query de marca x produto x referencia
	cQuery := " SELECT SC7.C7_NUM, SC7.C7_ITEM, SC7.C7_PRODUTO, SC7.C7_PRECO, SC7.C7_CONAPRO, SC7.C7_TOTAL, SC7.C7_QUANT, SC7.C7_EPEDCRW"+CRLF
	cQuery += " FROM "+RetSQLName("SC7") + " AS SC7 "+CRLF
	cQuery += " WHERE SC7.C7_PRODUTO = '"+aCols[n][1]+"'"+CRLF
	cQuery += " AND SC7.C7_FILENT = '"+xFilial("SC7")+"'"+CRLF
	cQuery += " AND SC7.C7_FORNECE = '"+SA2->A2_COD+"'"+CRLF
	cQuery += " AND C7_QUANT > C7_QUJE "+CRLF
	cQuery += " AND C7_RESIDUO = ''"+CRLF
	cQuery += " AND C7_ENCER = '' "+CRLF
	cQuery += " AND SC7.D_E_L_E_T_ = ' '"+CRLF
	cQuery += " ORDER BY SC7.C7_NUM "
	cAlias1:= CriaTrab(Nil,.F.)
	DbUseArea(.T.,"TOPCONN", TCGENQRY(,,cQuery),cAlias1, .F., .T.)
	
	(cAlias1)->(DbGoTop())
	If (cAlias1)->(Eof())
		Aviso( "Não existe dados a consultar", "Não existe dados a consultar", {"Ok"} )
		Return .F.
	Endif
	
	Do While (cAlias1)->(!Eof())
		
		aAdd( aDadosZZY, { (cAlias1)->C7_NUM, (cAlias1)->C7_ITEM, (cAlias1)->C7_PRODUTO, (cAlias1)->C7_QUANT, (cAlias1)->C7_PRECO, (cAlias1)->C7_TOTAL, (cAlias1)->C7_CONAPRO, (cAlias1)->C7_EPEDCRW} )
		
		(cAlias1)->(DbSkip())
		
	Enddo
	
	DbCloseArea(cAlias1)
	
	nList := 1//aScan(aDadosZZY, {|x| alltrim(x[3]) == alltrim(cCodigo)})
	
	//iif(nList = 0,nList := 1,nList)
	
	//--Montagem da Tela
	Define MsDialog oDlgZZY Title "Busca de Produtos x Pedido de Compra" From 0,0 To 280, 500 Of oMainWnd Pixel
	
	@ 5,5 LISTBOX oLstZZY ;
		VAR lVarMat ;
		Fields HEADER "Número Pedido", "Num RockWell" , "Item", "Codigo", "Quantidade", "Valor Unitário", "Valor Total", "Bloqueado" ;
		SIZE 245,110 On DblClick ( ConfZZY(oLstZZY:nAt, @aDadosZZY, @_bRet) ) ;
		OF oDlgZZY PIXEL
	
	oLstZZY:SetArray(aDadosZZY)
	oLstZZY:nAt := nList
	oLstZZY:bLine := { || {aDadosZZY[oLstZZY:nAt,1], aDadosZZY[oLstZZY:nAt,8], aDadosZZY[oLstZZY:nAt,2], aDadosZZY[oLstZZY:nAt,3], aDadosZZY[oLstZZY:nAt,4], aDadosZZY[oLstZZY:nAt,5], aDadosZZY[oLstZZY:nAt,6], aDadosZZY[oLstZZY:nAt,7]}}
	
	DEFINE SBUTTON FROM 122,5 TYPE 1 ACTION ConfZZY(oLstZZY:nAt, @aDadosZZY, @_bRet) ENABLE OF oDlgZZY
	DEFINE SBUTTON FROM 122,40 TYPE 2 ACTION oDlgZZY:End() ENABLE OF oDlgZZY
	
	Activate MSDialog oDlgZZY Centered
	//SetKey(VK_F6,{||FiltraSC7()})
	
Return _bRet

Static Function ConfZZY(_nPos, aDadosZZY, _bRet)
	
	aCols[n][4] := aDadosZZY[_nPos,8]
	aCols[n][3] := aDadosZZY[_nPos,2]
	aCols[n][2] := aDadosZZY[_nPos,1]
	_bRet := .T.
	
	oDlgZZY:End()
	
Return

Static Function VerDuplic(aItem,oDlgPedidos)
	Local Duplicado := "Os seguintes itens possuem ordem de compra duplicada: "
	Local _lDp := .T.
	Local _lRet := .T.
	Local LimVal := ''
	For i:= 1 to len(aItem)
		For j := 1 to len(aItem)
			_Num1 := aItem[i][2]+aItem[i][3]
			_Num2 := aItem[j][2]+aItem[j][3]
			If _Num1 == _Num2 .And. !(i == j)
				Duplicado += " "+aItem[i][1]+"/"+aItem[i][2]+","
				_lDp := .F.
			EndIf
		Next
		
		If !Empty(aItem[i][2])
			DbSelectArea("SC7")
			DbSetOrder(4)
			DbSeek(xFilial("SC7")+aItem[i][1]+aItem[i][2]+aItem[i][3])
			If Found()
				_nVlUnSC7 := SC7->C7_PRECO
				_nQtdSC7 := SC7->C7_QUANT
			Else
				_nVlUnSC7 := 0.00
				_nQtdSC7  := 0.00
			Endif
			
			_nPercPerm := ((_aAutoSD1[i][8][2] * 100) / _nVlUnSC7) - 100
			
			aItens := StrToKarr( GetMv("ML_PERNFPC") , '/')
			For _nItens := 1 to Len(aItens)
				_nPosDeli := Rat('-',aItens[_nItens])
				_nValor := val(substr(aItens[_nItens],1,_nPosDeli-1))
				If _aAutoSD1[i][8][2] < _nValor
					_nPerc  := val(substr(aItens[_nItens],_nPosDeli+1))
				EndIf
			Next
			
			If _nPercPerm > _nPerc //GetMv("ML_PERNFPC")
				_lRet := .F.
				LimVal += AllTrim(aCols[i][1]) + "/" + AllTrim(aCols[i][2]) + "; "
			Endif
		Endif
	Next
	
	If !_lRet
		MsgBox("Valor Unitário do(s) Produto(s) "+LimVal+" fora dos padrões permitidos. Verifique!")
	EndIf
	
	If _lDp //.And. _lRet
		Close(oDlgPedidos)
		_lConfirma := .T.
	ElseIf !_lDp
		msgalert(Duplicado)
	Endif
Return

User Function VALTC9
	
Return .T.

User Function Teste33123()
	_aAutoSF1 := {}
	_aAutoSD1 := {}
	_aLinha := {}
	
	
	AADD( _aAutoSF1, { "F1_DOC"      , "999991", Nil, Nil } )
	AADD( _aAutoSF1, { "F1_SERIE"    , "U1"    , Nil, Nil } )
	AADD( _aAutoSF1, { "F1_TIPO"     , "N", nil, Nil})
	AADD( _aAutoSF1, { "F1_FORMUL"   , "N",            Nil, Nil } )
	AADD( _aAutoSF1, { "F1_EMISSAO"  , stod("20141209"),      Nil, Nil } )
	AADD( _aAutoSF1, { "F1_FORNECE"  , "000429",      Nil, Nil } )
	AADD( _aAutoSF1, { "F1_LOJA"     , "01",         Nil, Nil } )
	AADD( _aAutoSF1, { "F1_EST"      , "SP",           Nil, Nil } )
	AADD( _aAutoSF1, { "F1_ESPECIE"  , "NF",         Nil, Nil } )
	//AADD( _aAutoSF1, { "F1_CHVNFE"  , substr(zzx -> zzx_chave1,4) ,         Nil, Nil } )
	//AADD( _aAutoSF1, { "F1_COND"     , MV_PAR03,          Nil, Nil } )
	AADD( _aAutoSF1, { "E2_NATUREZ"  , "2",          Nil, Nil } )
	
	AADD(_aLinha , {"D1_ITEM","0001", Nil, Nil })
	AADD(_aLinha , {"R20COMMD"     , SB1->B1_COD     , Nil, Nil })
	AADD(_aLinha , {"MODULO DE COMUNICACAO DEVICENET", Nil, Nil })
	AADD(_aLinha , {"D1_TOTAL"   , 100         , Nil, Nil })
	AADD(_aLinha , {"D1_UM"      , "PC"      , Nil, Nil })
	AADD(_aLinha , {"D1_TP"      , "ME"    , Nil, Nil })
	AADD(_aLinha , {"D1_QUANT"   , 1         , Nil, Nil })
	AADD(_aLinha , {"D1_VUNIT"   , 100         , Nil, Nil })
	AADD(_aLinha , {"D1_LOCAL","01",Nil, Nil})
	AADD(_aLinha , {"D1_TES", "210",Nil, Nil} )
	
	aadd(_aAutoSD1,_aLinha)
	MATA103(_aAutoSF1, _aAutoSD1, 3, .T.)
	
	a := 1
Return


