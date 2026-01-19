/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  ML_SZR  ³ Autor ³ Jose Vergani          ³Data  ³ 16/11/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela de consultas para os pedidos de venda                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Webasto                                    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
// Historico de alteracoes:
// 24/02/2006 - Robert Koch  - Criada funcionalidade de solicitar cadastramento de produto novo.
// 14/03/2006 - Robert Koch  - Criados mais campos no SZW
// 22/03/2006 - Robert Koch  - Criados mais campos no SZW e parametros nas perguntas.
// 05/05/2006 - Robert Koch  - Buscava cod. fabricante do chassi e nao cod. do proprio chassi.
// 18/05/2006 - Robert Koch  - Possibilita ao usuario conferir a query usada para busca do produto.
// 19/06/2006 - Jose Vergani - Criado novo botao para a tela de filtro do configurador. Pois caso o produto
//                           - seja encontrado mas deve haver alteracoes em caracteristicas que nao sao utili-
//                           - zadas como filtro, a engenharia deve criar o produto com as caracteristicas pedidas
// 27/07/2006 - Robert Koch  - Incluida chamada da funcao SalvaAmb
//                           - Passa a pedir observacoes em tela separada por que tem mais de 60 caracteres.
// 04/10/2006 - Robert Koch  - Eliminadas linhas comentariadas.
//                           - Criada funcao unica para gravacao de dados na array _aSZW
// 04/02/2008 - Robert Koch - Desabilitada geracao de arquivos de log (nao mais necessarios)
//

#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/{Protheus.doc} ML_SZR
Tela de consultas para os pedidos de venda  
@author Stadtbus
@since 16/11/2005
@version 1.0
/*/User Function ML_SZR()
   local _aAreaAnt  := U_ML_SRArea ()
   local _aAmbAnt   := U_SalvaAmb ()
   local _sRet      := ""
   local _aAreaQ    := {}
   local _sAliasQ   := ""
   private cPerg    := PADR("ML_SZR", LEN(SX1->X1_GRUPO), " ")
//   private _sArqLog := procname () + alltrim (cusername) + ".log"

   //CRIA AS PERGUNTAS DA CONSULTA
   _ValidPerg()

   // Se jah existir este item de pedido no arquivo SZW, eh por que o usuario estah alterando
   // um item que jah tem solicitacao gerada via configurador. Poderei, nesse caso, resgatar
   // os parametros usados naquela vez.
   _aAreaQ := getarea ()
   _sQuery := ""
   _sQuery += " select *"
   _sQuery += "  from " + RetSQLName ("SZW") + " SZW "
   _sQuery += " where SZW.D_E_L_E_T_ != '*'"
   _sQuery += "   and SZW.ZW_STATUS  != '4'"
   _sQuery += "   and SZW.ZW_ITEMPV   = '" + GDFieldGet ("C6_ITEM") + "'"
   _sQuery += "   and SZW.ZW_PEDIDO   = '" + m->c5_num + "'"
   _sQuery += "   and SZW.ZW_FILIAL   = '" + xfilial ("SZW")  + "'"
   _sAliasQ = GetNextAlias ()
   //u_log (_sQuery)
   DbUseArea(.t., 'TOPCONN', TcGenQry (,, _sQuery), _sAliasQ, .f., .t.)
   
   // Se encontrar, deve ser um unico registro, pois os demais, se existirem, estarao cancelados.
   if ! (_sAliasQ) -> (eof ())
      if aviso ("Item ja' configurado", ;  // Titulo da barra de titulo do dialogo
                "Este item ja' foi gerado pelo configurador. Voce deseja restaurar as configuracoes originais deste item ou usar as mesmas configuracoes do seu ultimo uso do configurador?", ;  // Corpo da mensagem
                {"Restaurar", "Ultimo"}, ;  // opcoes
                2, ;  // Largura da janela (1=default, 2 = media, 3 = grande)
                "Encontrada configuracao anterior") == 1  // Texto em destaque na parte superior do dialogo
         //u_log ("Alimentando SX1 com dados do SZW")
         U_GravaSX1 (cPerg, "01", iif ((_sAliasQ) -> zw_wcompre == "S", 1, 2))
         U_GravaSX1 (cPerg, "02", iif ((_sAliasQ) -> zw_waqueci == "S", 1, 2))
         U_GravaSX1 (cPerg, "03", iif ((_sAliasQ) -> zw_wrenova == "S", 1, 2))
         U_GravaSX1 (cPerg, "04", (_sAliasQ) -> zw_wmodelo)
         U_GravaSX1 (cPerg, "05", (_sAliasQ) -> zw_wtipcon)
         U_GravaSX1 (cPerg, "06", (_sAliasQ) -> zw_wfabcar)
         U_GravaSX1 (cPerg, "07", (_sAliasQ) -> zw_wcodcar)
         U_GravaSX1 (cPerg, "08", (_sAliasQ) -> zw_manual)
         U_GravaSX1 (cPerg, "09", iif ((_sAliasQ) -> zw_wdefros == "S", 1, 2))
         U_GravaSX1 (cPerg, "10", iif ((_sAliasQ) -> zw_wkitbas == "S", 1, 2))
         U_GravaSX1 (cPerg, "11", (_sAliasQ) -> zw_wfabcha)
         U_GravaSX1 (cPerg, "12", (_sAliasQ) -> zw_wcodcha)
         U_GravaSX1 (cPerg, "13", val ((_sAliasQ) -> zw_wposmot))
         U_GravaSX1 (cPerg, "14", val ((_sAliasQ) -> zw_wvoltag))
         U_GravaSX1 (cPerg, "15", iif ((_sAliasQ) -> zw_weletro == "S", 1, 2))
         U_GravaSX1 (cPerg, "16", iif ((_sAliasQ) -> zw_wtubo   == "S", 1, 2))
      endif
   endif
   (_sAliasQ) -> (dbclosearea ())
   restarea (_aAreaQ)

   If Pergunte(cPerg, .T.)
      _sRet     := _Andalogo()
   endif

   U_SalvaAmb (_aAmbAnt)
   U_ML_SRArea (_aAreaAnt)
RETURN _sRet



// --------------------------------------------------------------------------
//FUNCAO PARA ENVIAR O VALOR SELECIONADO PARA A TELA
User Function EnvOK ()
   CloseBrowse()
   _sCodConf := sb1 -> b1_cod
Return



// --------------------------------------------------------------------------
//FUNCAO PARA ENVIAR O PEDIDO DE GERACAO DE PRODUTO PARA A
//ENGENHARIA MESMO ENCONTRANDO O PRODUTO
User Function PnotOK()
   local _nChoice   := 0
   
   _nChoice = aviso ("Produto encontrado", ;
			                 "Deseja gerar uma solicitacao de cadastramento de novo produto com essas caracteristicas, mesmo tendo sido encontrados produtos com as caracteristicas informadas?", ;
			                 {"Gerar", "Nao gerar", "Verif. query"})
   
   If _nChoice == 1
   
      CloseBrowse()
      _GravArray ()
      /*
      if type ("_aSZW") != "A"
			msgalert ("Variavel _aSZW, necessaria para este processo, nao existe. A solicitacao nao podera' ser gerada.")
		else
			// As configuracoes solicitadas pelo usuario ficarao guardadas em uma array em memoria
			// e serao gravadas somente em pontos de entrada depois da confirmacao do pedido, pois
			// o usuario pode cancelar a gravacao do pedido. O formato da array eh o seguinte:
			// Pos.1 = item do pedido
			// Pos.2 = subarray com as configuracoes solicitadas pelo usuario.
			//
			// Encontra o item atual na array (em caso de alteracao). Se nao existir, jah inclui novo.
			_nItem := ascan (_aSZW, {|_aVal| _aVal [1] == GDFieldGet ("C6_ITEM")})
			if _nItem == 0
				aadd (_aSZW, {GDFieldGet ("C6_ITEM"), {}})
				_nItem = len (_aSZW)
				_sObs = space (tamsx3 ("ZW_OBSPED") [1])
			else
				_sObs = _aSZW [_nItem, 2, 17]
			endif

			// Dialogo para o usuario informar observacoes
			_sObs = _Get ("Observacoes", "C", len (_sObs), "@S60", "", _sObs, .F.)

			// Agora que tenho a posicao na array, basta gravar os parametros fornecidos pelo usuario.
			// Caso esta ordem mude, lembrar de modificar, tambem, nos programas que gravam e leem
			// esta array, pois sao feitas consistencias em quase todos os campos.
			_aSZW [_nItem, 2]     = array (17)
			_aSZW [_nItem, 2, 1]  = iif (mv_par01 == 1, "S", "N")
			_aSZW [_nItem, 2, 2]  = iif (mv_par02 == 1, "S", "N")
			_aSZW [_nItem, 2, 3]  = iif (mv_par03 == 1, "S", "N")
			_aSZW [_nItem, 2, 4]  = mv_par04
			_aSZW [_nItem, 2, 5]  = mv_par05
			_aSZW [_nItem, 2, 6]  = mv_par06
			_aSZW [_nItem, 2, 7]  = mv_par07
			_aSZW [_nItem, 2, 8]  = mv_par08
			_aSZW [_nItem, 2, 9]  = iif (mv_par09 == 1, "S", "N") //INFORMACAO DO DEFROSTER
			_aSZW [_nItem, 2, 10] = iif (mv_par10 == 1, "S", "N") //KIT BASE
			_aSZW [_nItem, 2, 11] = mv_par11
			_aSZW [_nItem, 2, 12] = mv_par12
			_aSZW [_nItem, 2, 13] = cValToChar (mv_par13)
			_aSZW [_nItem, 2, 14] = cValToChar (mv_par14)
			_aSZW [_nItem, 2, 15] = iif (mv_par15 == 1, "S", "N")
			_aSZW [_nItem, 2, 16] = iif (mv_par16 == 1, "S", "N")
			_aSZW [_nItem, 2, 17] = _sObs  //mv_par17
			_sCodConf = GetMv ("ML_GERASZW") //.T.
		endif
		*/
		Return
   
   ElseIf _nChoice == 2
      //SUPONHO QUE O USUARIO ERROU
      Return      
   ElseIf _nChoice == 3
      //VEREMOS O QUE O USUARIO SELECIONOU
      msgalert (_sQuery)
   EndIf

Return



// --------------------------------------------------------------------------
Static Function _Andalogo()
//DEFINE AS VARIAVEIS
local _aAreaQry  := {}
local _sQry      := ""
Private _bFiltraBrw := {|| Nil}
private aRotina   := {}  // Opcoes do menu
private _aInd     := {}
private cCadastro := 'Consulta de Produtos'
private _oBrwTrb := NIL
private _cCondic := ""
private _sCodConf := ""

_sQuery := ""
_sCdCa  := ""
_sCdCh  := ""
_cCond  := ""
_cCon2  := ""
_cCon3  := ""

//SETA O FILTRO PARA A EXIBICAO DA JANELA
_cCond := ' B1_FILIAL = "'+xFilial("SB1")+'" '

///////////////////////////////////////////////////////////
//SETA O FILTRO CONFORME AS OPCOES DE SELECAO DO USUARIO //
///////////////////////////////////////////////////////////

	//ESPECIFICACOES DO PRODUTO
	If mv_par01 == 1  //COMPRESSOR
		_cCond += ' .And. B1_WCOMPRE = "S" '
	Else
		_cCond += ' .And. B1_WCOMPRE = "N" '
	EndIf
 
	If mv_par02 == 1  //AQUECIMENTO
		_cCond+=' .And. B1_WAQUECI = "S" '
	Else
		_cCond+=' .And. B1_WAQUECI = "N" '
	EndIf

	If mv_par03 == 1  //RENOVACAO
		_cCond+=' .And. B1_WRENOVA = "S" '
	Else
		_cCond+=' .And. B1_WRENOVA = "N" '
	EndIf
	
	If !empty(mv_par04) //MODELO
	   _cCond+=' .And. B1_DETAPA = "'+mv_par04+'" '	
	EndIf
	
	If !empty(mv_par05) //TIPO DE CONSTRUCAO
		_cCond+=' .And. B1_WTIPCON = "'+mv_par05+'" '
	EndIf
	
	//////////////////////////////////
	// ESPECIFICACOES DA CARROCERIA //
	//////////////////////////////////
	
	If mv_par09 == 1 //FILTRO DO DEFROSTER
	   _cCond += ' .And. B1_WDEFROS == "S" '
	Else
	   _cCond += ' .And. B1_WDEFROS == "N" '
	EndIf
	
	If !empty(mv_par07) //ADICIONA AO FILTRO O CODIGO DA CARROCERIA
		_cCond+=' .And. B1_WCODCAR = "'+mv_par07+'" '
	Else //CASO NAO EXISTA RETORNA MENSAGEM DE ERRO E SAI DA CONSULTA
		MsgALert("Não há carroceria selecionada.", "Atencao!")
		Return(.T.)
	EndIf
	
	If !empty(mv_par08) //MANUAL
		_cCond+=' .And. B1_MANUAL = "'+mv_par08+'" '
	EndIf
	
	/////////////////////////////
	//ESPECIFICACOES DO CHASSI //
	/////////////////////////////
	
	If !empty(mv_par12) //ADICIONA AO FILTRO O CODIGO DO CHASSI
		_cCond+=' .And. B1_WCODCHA == "'+mv_par12+'" '
	Else //CASO NAO EXISTA RETORNA MENSAGEM DE ERRO E SAI DA CONSULTA
		MsgALert("Não há chassi selecionado.", "Atencao!")
		Return(.T.)
	EndIf
	
	If mv_par16 == 1 //TUBO DE COBRE
	   _cCOnd+=' .And. B1_WTUBO == "S" '
	Else
	   _cCOnd+=' .And. B1_WTUBO == "N" '
	EndIf

	
	// Se nao encontrar nada, pergunta ao usuario se deve solicitar o cadastramento de novo produto.
	_aAreaQry = getarea ()
	_sQuery := " select count (*) Quantos"
	_sQuery += " from " + RetSQLName ("SB1")
	_sQuery += " where D_E_L_E_T_ != '*' and " + StrTran (StrTran (StrTran (upper(_cCond), '"', "'"), ".AND.", " AND "), "==", "=")
	_sQry = GetNextAlias ()
	DbUseArea(.t., 'TOPCONN', TcGenQry (,, _sQuery), _sQry, .f., .t.)
	if (_sQry) -> Quantos == 0
		do while .T.
			_nOpcao = aviso ("Produto nao encontrado", ;
			                 "Nao foi encontrado nenhum produto com as caracteristicas informadas. Deseja gerar uma solicitacao de cadastramento de novo produto com essas caracteristicas?", ;
			                 {"Gerar", "Nao gerar", "Verif. query"})
			if _nOpcao == 1
				_GravArray ()
				/*
				if type ("_aSZW") != "A"
					msgalert ("Variavel _aSZW, necessaria para este processo, nao existe. A solicitacao nao podera' ser gerada.")
				else
					// As configuracoes solicitadas pelo usuario ficarao guardadas em uma array em memoria
					// e serao gravadas somente em pontos de entrada depois da confirmacao do pedido, pois
					// o usuario pode cancelar a gravacao do pedido. O formato da array eh o seguinte:
					// Pos.1 = item do pedido
					// Pos.2 = subarray com as configuracoes solicitadas pelo usuario.
					//
					// Encontra o item atual na array (em caso de alteracao). Se nao existir, jah inclui novo.
					_nItem := ascan (_aSZW, {|_aVal| _aVal [1] == GDFieldGet ("C6_ITEM")})
					if _nItem == 0
						aadd (_aSZW, {GDFieldGet ("C6_ITEM"), {}})
						_nItem = len (_aSZW)
						_sObs = space (tamsx3 ("ZW_OBSPED")[1])
					else
						_sObs = _aSZW [_nItem, 2, 17]
					endif

					// Dialogo para o usuario informar observacoes
					_sObs = _Get ("Observacoes", "C", len (_sObs), "@S60", "", _sObs, .F.)

					// Agora que tenho a posicao na array, basta gravar os parametros fornecidos pelo usuario.
					// Caso esta ordem mude, lembrar de modificar, tambem, no programas que gravam e leem
					// esta array, pois sao feitas consistencias em quase todos os campos.
					_aSZW [_nItem, 2]     = array (17)
					_aSZW [_nItem, 2, 1]  = iif (mv_par01 == 1, "S", "N")
					_aSZW [_nItem, 2, 2]  = iif (mv_par02 == 1, "S", "N")
					_aSZW [_nItem, 2, 3]  = iif (mv_par03 == 1, "S", "N")
					_aSZW [_nItem, 2, 4]  = mv_par04
					_aSZW [_nItem, 2, 5]  = mv_par05
					_aSZW [_nItem, 2, 6]  = mv_par06
					_aSZW [_nItem, 2, 7]  = mv_par07
					_aSZW [_nItem, 2, 8]  = mv_par08
					_aSZW [_nItem, 2, 9]  = iif (mv_par09 == 1, "S", "N") //INFORMACAO DO DEFROSTER
					_aSZW [_nItem, 2, 10] = iif (mv_par10 == 1, "S", "N") //KIT BASE
					_aSZW [_nItem, 2, 11] = mv_par11
					_aSZW [_nItem, 2, 12] = mv_par12
					_aSZW [_nItem, 2, 13] = cValToChar (mv_par13)
					_aSZW [_nItem, 2, 14] = cValToChar (mv_par14)
					_aSZW [_nItem, 2, 15] = iif (mv_par15 == 1, "S", "N")
					_aSZW [_nItem, 2, 16] = iif (mv_par16 == 1, "S", "N")
					_aSZW [_nItem, 2, 17] = _sObs  // mv_par17
					_sCodConf = GetMv ("ML_GERASZW") //.T.
				endif
				*/
				exit
			elseif _nOpcao == 2
				exit
			elseif _nOpcao == 3
			   msgalert (_sQuery)
			endif
		enddo
	endif
	(_sQry) -> (dbclosearea ())
	restarea (_aAreaQry)


	////////////////////////////////////////////////
	//  CRIA JANELA PARA MOSTRAR OS DADOS NA TELA //
	////////////////////////////////////////////////
	if empty (_sCodConf)
	   aRotina := {}
		AADD (aRotina, {"Visualizar", "AxVisual", 0, 2})
		AADD (aRotina, {"Ok",         "U_EnvOK",  0, 4})
		AADD (aRotina, {"Cria Prod",  "U_PnotOK", 0, 3})
		
	   _aInd := {}
		dbSelectArea ("SB1")
		_bFiltraBrw := {|| FilBrowse("SB1",@_aInd,@_cCond) } //MONTA O FILTRO DOS DADOS
		Eval(_bFiltraBrw) //APLICA FILTRO 

		mBrowse(0, 0, 100, 100, "SB1",,,,, 2) //CHAMA A JANELA

		EndFilBrw("SB1",_aInd) //LIMPA O FILTRO
		RetIndex("SB1")
	endif

Return _sCodConf



// --------------------------------------------------------------------------
// Grava os parametros selecionados pelo usuario em array para posterior gravacao em arquivo.
static function _GravArray ()
      if type ("_aSZW") != "A"
			msgalert ("Variavel _aSZW, necessaria para este processo, nao existe. A solicitacao nao podera' ser gerada.")
		else
			// As configuracoes solicitadas pelo usuario ficarao guardadas em uma array em memoria
			// e serao gravadas somente em pontos de entrada depois da confirmacao do pedido, pois
			// o usuario pode cancelar a gravacao do pedido. O formato da array eh o seguinte:
			// Pos.1 = item do pedido
			// Pos.2 = subarray com as configuracoes solicitadas pelo usuario.
			//
			// Encontra o item atual na array (em caso de alteracao). Se nao existir, jah inclui novo.
			_nItem := ascan (_aSZW, {|_aVal| _aVal [1] == GDFieldGet ("C6_ITEM")})
			if _nItem == 0
				aadd (_aSZW, {GDFieldGet ("C6_ITEM"), {}})
				_nItem = len (_aSZW)
				_sObs = space (tamsx3 ("ZW_OBSPED") [1])
			else
				_sObs = _aSZW [_nItem, 2, 17]
			endif

			// Dialogo para o usuario informar observacoes
			_sObs = _Get ("Observacoes", "C", len (_sObs), "@S60", "", _sObs, .F.)

			// Agora que tenho a posicao na array, basta gravar os parametros fornecidos pelo usuario.
			// Caso esta ordem mude, lembrar de modificar, tambem, nos programas que gravam e leem
			// esta array, pois sao feitas consistencias em quase todos os campos.
			_aSZW [_nItem, 2]     = array (17)
			_aSZW [_nItem, 2, 1]  = iif (mv_par01 == 1, "S", "N")
			_aSZW [_nItem, 2, 2]  = iif (mv_par02 == 1, "S", "N")
			_aSZW [_nItem, 2, 3]  = iif (mv_par03 == 1, "S", "N")
			_aSZW [_nItem, 2, 4]  = mv_par04
			_aSZW [_nItem, 2, 5]  = mv_par05
			_aSZW [_nItem, 2, 6]  = mv_par06
			_aSZW [_nItem, 2, 7]  = mv_par07
			_aSZW [_nItem, 2, 8]  = mv_par08
			_aSZW [_nItem, 2, 9]  = iif (mv_par09 == 1, "S", "N") //INFORMACAO DO DEFROSTER
			_aSZW [_nItem, 2, 10] = iif (mv_par10 == 1, "S", "N") //KIT BASE
			_aSZW [_nItem, 2, 11] = mv_par11
			_aSZW [_nItem, 2, 12] = mv_par12
			_aSZW [_nItem, 2, 13] = cValToChar (mv_par13)
			_aSZW [_nItem, 2, 14] = cValToChar (mv_par14)
			_aSZW [_nItem, 2, 15] = iif (mv_par15 == 1, "S", "N")
			_aSZW [_nItem, 2, 16] = iif (mv_par16 == 1, "S", "N")
			_aSZW [_nItem, 2, 17] = _sObs  //mv_par17
			_sCodConf = GetMv ("ML_GERASZW") //.T.
		endif
return



// --------------------------------------------------------------------------
// Monta uma janela com texto e uma linha de get na tela. Usada para solicitar
// algum dado adicional ao usuario.
// Autor: Robert Koch - nov/2002
// Parametros: _sTexto   = texto a ser mostrado antes do get
//             _sTipo    = tipo de dado (C, D, N)
//             _nTamanho = tamanho da variavel a ser lida
//             _sMasc    = mascara (picture) a ser usada
//             _sF3      = para consulta padrao, se tiver. Senao, informar ""
//             _xIni     = inicializador para a variavel
//             _lPass    = se .T. faz leitura de senha (mostra asteriscos)
// Historico de alteracoes:
// 26/06/2003 - Robert - Implementada leitura de senha
static function _Get (_sTexto, _sTipo, _nTamanho, _sMasc, _sF3, _xIni, _lPass)
   local _oDlgGet
   local _nLargura := min (max (300, max (len (_sTexto) * 5, _nTamanho * 10)), oMainWnd:nClientwidth / 2)
   _sF3   = iif (_sF3   == NIL, "",  _sF3)
   _sMasc = iif (_sMasc == NIL, "",  _sMasc)
   _lPass = iif (_lPass == NIL, .F., _lPass)
   if _xIni != NIL .and. valtype (_xIni) != _sTipo
      msgbox ("Funcao _GET: inicializador incompativel com tipo de dado!")
      return NIL
   endif
   do case
      case _sTipo == "N"
         _xDado := iif (_xIni == NIL, 0, _xIni)
      case _sTipo == "D"
         _xDado := iif (_xIni == NIL, ctod (""), _xIni)
      case _sTipo == "C" .or. _sTipo == "M"
         _xDado := iif (_xIni == NIL, space (_nTamanho), _xIni)
   endcase
   define MSDialog _oDlgGet from 0, 0 to 120, _nLargura of oMainWnd pixel title "Entrada de dados"
      @ 10, 10 say _sTexto
      if _lPass
         @ 30, 10 get _xDado picture _sMasc size (_nTamanho * 4), 11 F3 _sF3 PASSWORD
      else
         @ 30, 10 get _xDado picture _sMasc size (_nTamanho * 4), 11 F3 _sF3
      endif
      @ 45, 10 bmpbutton type 1 action close (_oDlgGet)
   activate MSDialog _oDlgGet centered
return _xDado



//CRIA AS PERGUNTAS PARA A CONSULTA
Static Function _ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}

//           GRUPO  ORDEM PERGUNT                 PERSPA PERENG VARIAVL   TIPO TAMANHO DECIMAL PRESEL   GSC  VALID   VAR01              DEF01         DEFSPA1        DEFENG1    CNT01 VAR02         DEF02          DEFSPA2          DEFENG2   CNT02 VAR03        DEF03          DEFSPA3      DEFENG3      CNT03 VAR04 DEF04       DEFSPA4          DEFENG4         CNT04 VAR05 DEF05 DEFSPA5 DEFENG5 CNT05      F3   GRPSXG
AADD(_aRegs,{cPerg, "01", "Compressor         ?", "",    "",    "mv_ch1", "C", 01,       0,      0,     "C",   "",  "mv_par01",        "Sim",          "Si",         "Yes",     "",   "",          "Nao",           "No",            "No",     "",   "",             "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",      "",   ""})
AADD(_aRegs,{cPerg, "02", "Aquecimento        ?", "",    "",    "mv_ch2", "C", 01,       0,      0,     "C",   "",  "mv_par02",        "Sim",          "Si",         "Yes",     "",   "",          "Nao",           "No",            "No",     "",   "",             "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",      "",   ""})
AADD(_aRegs,{cPerg, "03", "Renovacao          ?", "",    "",    "mv_ch3", "C", 01,       0,      0,     "C",   "",  "mv_par03",        "Sim",          "Si",         "Yes",     "",   "",          "Nao",           "No",            "No",     "",   "",             "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",      "",   ""})
AADD(_aRegs,{cPerg, "04", "Modelo             ?", "",    "",    "mv_ch4", "C", 03,       0,      0,     "G",   "",  "mv_par04",           "",            "",            "",     "",   "",             "",             "",              "",     "",   "",             "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",   "SZ3",   ""})
AADD(_aRegs,{cPerg, "05", "Tipo de Construcao ?", "",    "",    "mv_ch5", "C", 06,       0,      0,     "G",   "",  "mv_par05",           "",            "",            "",     "",   "",             "",             "",              "",     "",   "",             "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",   "SZS",   ""})
//PERGUNTAS DA CARROCERIA
AADD(_aRegs,{cPerg, "06", "Carroceria - Fabri.?", "",    "",    "mv_ch6", "C", 06,       0,      0,     "G",   "",  "mv_par06",           "",            "",            "",     "",   "",             "",             "",              "",     "",   "",             "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",   "SZP",   ""})
AADD(_aRegs,{cPerg, "07", "Carroceria         ?", "",    "",    "mv_ch7", "C", 06,       0,      0,     "G",   "",  "mv_par07",           "",            "",            "",     "",   "",             "",             "",              "",     "",   "",             "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",   "SZTR",  ""})
AADD(_aRegs,{cPerg, "08", "Manual             ?", "",    "",    "mv_ch8", "C", 06,       0,      0,     "G",   "",  "mv_par08",           "",            "",            "",     "",   "",             "",             "",              "",     "",   "",             "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",   "SZNR",  ""})
AADD(_aRegs,{cPerg, "09", "Defroster          ?", "",    "",    "mv_ch9", "N", 01,       0,      0,     "C",   "",  "mv_par09",        "Sim",          "Si",         "Yes",     "",   "",          "Nao",           "No",            "No",     "",   "",             "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",      "",   ""})
//PERGUNTAS DO CHASSI
AADD(_aRegs,{cPerg, "10", "Kit Base           ?", "",    "",    "mv_cha", "C", 01,       0,      0,     "C",   "",  "mv_par10",        "Sim",          "Si",         "Yes",     "",   "",          "Nao",           "No",            "No",     "",   "",            "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",      "",   ""})
AADD(_aRegs,{cPerg, "11", "Chassi - Fabricante?", "",    "",    "mv_chb", "C", 06,       0,      0,     "G",   "",  "mv_par11",           "",            "",            "",     "",   "",             "",             "",              "",     "",   "",            "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",   "SZO",   ""})
AADD(_aRegs,{cPerg, "12", "Chassi             ?", "",    "",    "mv_chc", "C", 06,       0,      0,     "G",   "",  "mv_par12",           "",            "",            "",     "",   "",             "",             "",              "",     "",   "",            "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",  "SZUR",   ""})
AADD(_aRegs,{cPerg, "13", "Posicao do Motor   ?", "",    "",    "mv_chd", "C", 01,       0,      0,     "C",   "",  "mv_par13",   "Traseira",    "Traseira",    "Traseira",     "",   "",    "Dianteira",    "Dianteira",     "Dianteira",     "",   "",     "Central",     "Central",    "Center",        "",   "",   "Nao Requer",  "Nao Requer",   "Nao Requer", "",   "",   "",   "",     "",     "",      "",   ""})
AADD(_aRegs,{cPerg, "14", "Voltagem           ?", "",    "",    "mv_che", "C", 01,       0,      0,     "C",   "",  "mv_par14",        "12V",         "12V",         "12V",     "",   "",          "24V",          "24V",           "24V",     "",   "",            "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",      "",   ""})
AADD(_aRegs,{cPerg, "15", "Eletronico         ?", "",    "",    "mv_chf", "C", 01,       0,      0,     "C",   "",  "mv_par15",        "Sim",          "Si",         "Yes",     "",   "",          "Nao",           "No",            "No",     "",   "",  "Nao Requer",  "Nao Requer", "Nao Requer",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",      "",   ""})
AADD(_aRegs,{cPerg, "16", "Tubo de Cobre      ?", "",    "",    "mv_chg", "C", 01,       0,      0,     "C",   "",  "mv_par16",        "Sim",          "Si",         "Yes",     "",   "",          "Nao",           "No",            "No",     "",   "",            "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",      "",   ""})
//AADD(_aRegs,{cPerg, "17", "Observacao         ?", "",    "",    "mv_chh", "C", 60,       0,      0,     "G",   "",  "mv_par17",           "",            "",            "",     "",   "",             "",             "",              "",     "",   "",            "",            "",           "",       "",   "",   "",            "",             "",           "",   "",   "",   "",     "",     "",      "",   ""})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock ("SX1", .T.)
	else
		RecLock ("SX1", .F.)
	endif
	For _j := 1 to FCount ()
		
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut (_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock ()
	
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == Alltrim(cPerg)
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock ("SX1", .F.)
		dbdelete ()
		msunlock ()
	endif
	dbskip ()
enddo

restarea (_aArea)
Return
