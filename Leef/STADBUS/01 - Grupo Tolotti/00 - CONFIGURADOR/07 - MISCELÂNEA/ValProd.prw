// Programa:  ValProd
// Autor:     Robert Koch - TCX021
// Data:      18/04/2007
// Cliente:   Spheros
// Descricao: Valida uso do produto em diversas situacoes, cfe. seu status.
//
// Historico de alteracoes:
// 01/06/2007 - Robert - Nao estava mostrando mensagem para inclusao de componentes na estrutura.
// 04/02/2008 - Robert Koch - Desabilitada geracao de arquivos de log (nao mais necessarios)
//

// --------------------------------------------------------------------------

/*/{Protheus.doc} ValProd
Valida uso do produto em diversas situacoes, cfe. seu status.
@author Robert Koch - TCX021
@since 18/04/2007
@version 1.0
@param _sProduto, String, Produto
@param _nQual,Numeric, -
@param _lMsg, Logic, Tem mensagem 
@param _dDtVenda, Date, Data de venda
@return _lRet, resultado das validações 
/*/User Function ValProd (_sProduto, _nQual, _lMsg, _dDtVenda)
	local _lRet      := .T.
	local _aAreaAnt  := U_ML_SRArea ()
	local _sLiberad  := ""  // Lista de quais os status liberados para a situacao em questao
	local _aEstrut   := {}
	local _nLinha    := 0
	local _lContinua := .T.
	local _sParamSuc := "ML_USRVSUC"
	local _sParamBlq := "ML_VALSTAT"
//	private _sArqLog := iif (type ("_sArqLog") == "C", _sArqLog, procname () + "_" + alltrim (cUserName) + ".log")
//	delete file (_sArqLog)
	//u_log ("Verificando se pode usar o produto " + _sProduto + " na aplicacao " + cvaltochar (_nQual))

	// Tudo liberado ateh prova em contrario.
	_lRet = .T.
	
	// A verificacao pode ser inibida via parametro.
	if _lContinua .and. _nQual != 2
		//u_log ("Parametro " + _sParamBlq + " = " + cvaltochar (getmv (_sParamBlq)))
		_lContinua = (getmv (_sParamBlq) == "S")
	endif

	if _lContinua
		_lMsg     := iif (_lMsg     == NIL, .T.,       _lMsg)
		_dDtVenda := iif (_dDtVenda == NIL, dDataBase, _dDtVenda)

		sb1 -> (dbsetorder (1))
		if ! sb1 -> (dbseek (xfilial ("SB1") + _sProduto, .F.))
			if _lMsg
				msgalert ("Programa " + procname () + ": produto '" + _sProduto + "' nao cadastrado (verificacao foi solicitada pelo programa " + procname (1) + ").")
			endif
			_lRet = .F.
		endif

		if _lRet
			do case
			case _nQual == 1  // Pedido de compra
				_sLiberad = "NAPLIC/PROTOT/PRESER/SERIE/REPOSI/NAONOV"
				//u_log ("Liberacoes: " + _sLiberad)
				if _lMsg
					_Msg (sb1 -> b1_cod, alltrim (sb1 -> b1_desc), sb1 -> b1_status, _sLiberad)
				endif

			case _nQual == 2  // Ordem de producao
				_sLiberad = "NAPLIC/PRESER/SERIE/REPOSI/NAONOV/PROTOT"
				//u_log ("Liberacoes: " + _sLiberad)
			
				// Verifica toda a estrutura
				sb1 -> (dbsetorder (1))
				_aEstrut := {{_sProduto, 1, 1, "", "", 1}}
				_aEstrut = U_ML_Comp2 (_aEstrut, dDataBase)
				for _nLinha = 1 to len (_aEstrut)
					if ! sb1 -> (dbseek (xfilial ("SB1") + _aEstrut [_nLinha, 1], .F.))
						if _lMsg
							msgalert ("Programa " + procname () + ": produto '" + _aEstrut [_nLinha, 1] + "' nao cadastrado (verificacao foi solicitada pelo programa " + procname (1) + ").")
						endif
						_lRet = .F.
						exit
					endif
					//u_log ("b1_status  = " + sb1 -> b1_status)
	
					if ! upper (alltrim (sb1 -> b1_status)) $ _sLiberad
						if _lMsg
							_Msg (sb1 -> b1_cod, alltrim (sb1 -> b1_desc) + " (componente do " + alltrim (_sProduto) + ")", sb1 -> b1_status, _sLiberad)
						endif
						_lRet = .F.
					endif
				next
	
			case _nQual == 3  // Peca de reposicao
				_sLiberad = "NAPLIC/PRESER/SERIE/REPOSI/NAONOV"
				//u_log ("Liberacoes: " + _sLiberad)
				if _lMsg
					_Msg (sb1 -> b1_cod, alltrim (sb1 -> b1_desc), sb1 -> b1_status, _sLiberad)
				endif
	
			case _nQual == 4  // Inclusao em nova estrutura
				_sLiberad = "NAPLIC/PROTOT/PRESER/SERIE"
				//u_log ("Liberacoes: " + _sLiberad)
				if _lMsg
					_Msg (sb1 -> b1_cod, alltrim (sb1 -> b1_desc), sb1 -> b1_status, _sLiberad)
				endif

			case _nQual == 5  // Pedido de venda: Tratamento feito na 'linha ok' do pedido.

			case _nQual == 6  // Emissao de NF
				_sLiberad = "NAPLIC/PROTOT/PRESER/SERIE/REPOSI/NAONOV"
				//u_log ("Liberacoes: " + _sLiberad)
				if _lMsg
					_Msg (sb1 -> b1_cod, alltrim (sb1 -> b1_desc), sb1 -> b1_status, _sLiberad)
				endif
	
			otherwise
				if _lMsg
					msgalert ("Programa " + procname () + ": tipo de verificacao desconhecida foi solicitada pelo programa " + procname (1))
				endif
				_lRet = .F.
			endcase
		endif
	endif

	//u_log ("Retornando", _lRet)
	U_ML_SRArea (_aAreaAnt)
return _lRet



// --------------------------------------------------------------------------
static function _Msg (_sProduto, _sDescPro, _sStatus, _sLiberad)
	local _sMsg     := ""
	_sMsg := "Movimentacao nao permitida" + chr (13) + chr (10) + chr (13) + chr (10)
	_sMsg := "Produto '" + alltrim (_sProduto) + "' " + alltrim (_sDescPro) + " com status " + _sStatus + " - " + fBuscaCpo ("SX5", 1, xfilial ("SX5") + "93" + _sStatus, "X5_DESCRI") + chr (13) + chr (10) + chr (13) + chr (10)
	_sMsg += "Apenas os status abaixo estao liberados para este tipo de movimentacao:" + chr (13) + chr (10) + chr (13) + chr (10)
	sx5 -> (dbseek (xfilial ("SX5") + "93", .T.))
	do while ! sx5 -> (eof ()) .and. sx5 -> x5_filial == xfilial ("SX5") .and. sx5 -> x5_tabela == "93"
		if upper (alltrim (sx5 -> x5_chave)) $ _sLiberad
			_sMsg += sx5 -> x5_descri + chr (13) + chr (10)
		endif
		sx5 -> (dbskip ())
	enddo
	msgalert (_sMsg)
return
