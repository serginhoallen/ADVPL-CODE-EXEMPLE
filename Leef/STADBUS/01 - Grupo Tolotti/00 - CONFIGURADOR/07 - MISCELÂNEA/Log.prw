// Programa: Log
// Autor...: Robert Koch
// Data....: 13/06/2006
// Funcao..: Grava arquivo de log em texto para conferencia
// Cliente.: Generico
//
// Historico de alteracoes:
// 22/03/2007 - Robert - Pode receber array como parametro.
// 02/04/2007 - Robert - Pode receber ateh 10 parametros e trata cada um separadamente cfe. seu tipo.
//                     - Funcao DumpArray passa a ser interna.
// 09/04/2007 - Robert - Indenta arquivo de log cfe. tags recebidas no parametro 1 (semelhante a XML).
// 30/04/2007 - Robert - Gera uma string inicial simulando XML, para enganar o editor no momento de visualizar o arquivo.
// 09/05/2007 - Robert - Funcao _aDel passa a ser interna.
// 15/05/2007 - Robert - Implementacao inicial de log de arquivos.
// 25/05/2007 - Robert - Melhoria tamanhos log de arquivos.
// 26/07/2007 - Robert - Criada funcao para exportacao da pilha de chamadas (LogPCham).
//                     - Criada funcao para exportacao da identificacao da sessao atual (LogID).
// 02/08/2007 - Robert - Dump de array passa a ser formatado, quando for uma array 'perfeita'.
// 16/08/2007 - Robert - Implementado log de parametros do SX1.
// 22/08/2007 - Robert - Melhoria indentacao log de arrays.
// 19/10/2007 - Robert - Implementadas funcoes LogIni, LogFim e LogXML.
// 10/01/2008 - Robert - Melhorada formatacao para dump de arrays.
//

// --------------------------------------------------------------------------

/*/{Protheus.doc} Log
Grava arquivo de log em texto para conferencia
@author Stadtbus
@since 13/06/2006
@version 1.0
@param _xDado1,-,- 
@param _xDado2,-,- 
@param _xDado3,-,- 
@param _xDado4,- ,- 
@param _xDado5,- , -
@param _xDado6,- , -
@param _xDado7,- , -
@param _xDado8,- , -
@param _xDado9,- , -
@param _xDado10,- ,-
/*/user function Log (_xDado1, _xDado2, _xDado3, _xDado4, _xDado5, _xDado6, _xDado7, _xDado8, _xDado9, _xDado10)
   local  _nHdl     := 0
   local _lContinua := .T.
   local _sTexto    := ""
   local _nParam    := 1
   local _xDado     := NIL
   local _nEspacos  := 0
   static _aPilhaLog := {}
   private _xDad1 := _xDado1  // Operador de macro nao reconhece variaveis locais.
   private _xDad2 := _xDado2  // Operador de macro nao reconhece variaveis locais.
   private _xDad3 := _xDado3  // Operador de macro nao reconhece variaveis locais.
   private _xDad4 := _xDado4  // Operador de macro nao reconhece variaveis locais.
   private _xDad5 := _xDado5  // Operador de macro nao reconhece variaveis locais.
   private _xDad6 := _xDado6  // Operador de macro nao reconhece variaveis locais.
   private _xDad7 := _xDado7  // Operador de macro nao reconhece variaveis locais.
   private _xDad8 := _xDado8  // Operador de macro nao reconhece variaveis locais.
   private _xDad9 := _xDado9  // Operador de macro nao reconhece variaveis locais.
   private _xDad10:= _xDado10 // Operador de macro nao reconhece variaveis locais.

   if type ("_sArqLog") == "C"

      // Controla pilha de tags, para mostrar em um formato tosco de XML...
      if valtype (_xDado1) == "C" .and. left (_xDado1, 1) == "<" .and. right (_xDado1, 1) == ">"

         // Se for final de elemento, remove a tag da pilha
         if left (_xDado1, 2) == "</"
         	_nPosPilha = ascan (_aPilhaLog, stuff (_xDado1, 2, 1, ""))
            if _nPosPilha > 0
               _aPilhaLog = aclone (_ADel (_aPilhaLog, _nPosPilha, len (_aPilhaLog)))
            endif
            _nEspacos = len (_aPilhaLog) * 3
         else
            _nEspacos = len (_aPilhaLog) * 3
            aadd (_aPilhaLog, _xDado1)
         endif
      else
         _nEspacos = len (_aPilhaLog) * 3
      endif
      do while .T.
         _xDado := &("_xDad" + cvaltochar (_nParam))
         if _xDado == NIL
            exit
         endif
         if valtype (_xDado) == "A"
            _DumpArray (aclone (_xDado), space (_nEspacos))
         else
            _sTexto := space (_nEspacos) + cValToChar (_xDado)
            if file (_sArqLog)
               _nHdl = fopen(_sArqLog, 1)
            else
               _nHdl = fcreate(_sArqLog, 0)
               fwrite (_nHdl, "<?xml?>" + chr (13) + chr (10))  // Para dar uma 'enganada' no editor SciTe e facilitar a visualizacao...
            endif
            fseek (_nHdl, 0, 2)  // Encontra final do arquivo
			fwrite (_nHdl, _sTexto + chr (13) + chr (10))
            fclose (_nHdl)
         endif
         _nParam ++
      enddo
   endif
return



// --------------------------------------------------------------------------
// Receve uma string com dados XML (jah com quebras de linha) e formata-a para o log.
user function LogXML (_sTexto)
	local _nLinha := 0
	for _nLinha = 1 to mlcount (_sTexto)
		u_log (alltrim (memoline (_sTexto,, _nLinha)))
	next
return



// --------------------------------------------------------------------------
// Gera uma linha com um tag de inicio. Se nao informado nenhum parametro, assume o nome da funcao chamadora.
user function LogIni (_sTexto)
	if _sTexto == NIL
		u_log ("<" + procname (1) + ">")
	else
		u_log ("<" + _sTexto + ">")
	endif
return



// --------------------------------------------------------------------------
// Gera uma linha com um tag de fim. Se nao informado nenhum parametro, assume o nome da funcao chamadora.
user function LogFim (_sTexto)
	if _sTexto == NIL
		u_log ("</" + procname (1) + ">")
	else
		u_log ("</" + _sTexto + ">")
	endif
return



// --------------------------------------------------------------------------
// Faz exportacao da pilha de chamadas para o arquivo de log.
user function LogPCham ()
	local _i      := 0
	local _sPilha := ""
	if type ("_sArqLog") == "C"
		do while procname (_i) != ""
			_sPilha += "   =>   " + procname (_i)
			_i++
		enddo
		u_log ("Pilha de chamadas: " + _sPilha)
	endif
return



// --------------------------------------------------------------------------
// Faz exportacao dos parametros do grupo de perguntas informado.
user function LogSX1 (_sPerg)
	local _aAreaSX1 := sx1 -> (getarea ())
	local _sVar := ""
	local _sMsg := ""
	local _uVar := NIL

	if _sPerg == NIL
		if type ("cPerg") == "C"
			_sPerg = cPerg
		endif
	endif

	DbSelectArea("SX1")
	MsSeek(_sPerg)
	While !EOF() .AND. X1_GRUPO = _sPerg
		_sVar := "MV_PAR"+StrZero(Val(X1_ORDEM),2,0)
		_sMsg := "parametro " + X1_ORDEM + ": "+ X1Pergunt() + " "
		If X1_GSC == "C"
			_sMsg += cValToChar (&(_sVar)) + " (" 
			If ( &(_sVar)==1 )
				_sMsg += X1Def01()
			ElseIf ( &(_sVar)==2 )
				_sMsg += X1Def02()
			ElseIf ( &(_sVar)==3 )
				_sMsg += X1Def03()
			ElseIf ( &(_sVar)==4 )
				_sMsg += X1Def04()
			ElseIf ( &(_sVar)==5 )
				_sMsg += X1Def05()
			EndIf
			_sMsg += ")"
		Else
			_uVar := &(_sVar)
			If ValType(_uVar) == "N"
				cPicture:= "@E "+Replicate("9",X1_TAMANHO-X1_DECIMAL-1)
				If( X1_DECIMAL>0 )
					cPicture+="."+Replicate("9",X1_DECIMAL)
				Else
					cPicture+="9"
				EndIf
				_sMsg += Transform(Alltrim(Str(_uVar)),cPicture)
			Elseif ValType(_uVar) == "D"
				_sMsg += DTOC(_uVar)
			Else
				_sMsg += _uVar
			EndIf
		EndIf
		u_log (_sMsg)
		DbSkip()
	Enddo
	sx1 -> (restarea (_aAreaSX1))
return



// --------------------------------------------------------------------------
// Faz exportacao de dados da sessao atual para o arquivo de log.
user function LogID ()
	local _sMsg := ""
	if type ("_sArqLog") == "C"
		_sMsg += "Sessao atual:"
		_sMsg += " " + dtoc (date ())
		_sMsg += " " + time ()
		_sMsg += " dDataBase=" + dtoc (dDataBase)
		_sMsg += " cNumEmp=" + cNumEmp
		_sMsg += " cUserName=" + cUserName
		_sMsg += " cModulo=" + cModulo
		_sMsg += " cArqMnu=" + cArqMnu
		_sMsg += " GetComputerName=" + getcomputername ()
		_sMsg += " GetEnvServer=" + GetEnvServer ()
		u_log (_sMsg)
	endif
return



// --------------------------------------------------------------------------
// Faz exportacao de registros de um arquivo para o arquivo de log.
user function LogTrb (_sAlias, _lCompleto, _lSemCabec)
	local _nCampo   := 0
	local _aTamCpo  := {}
	local _aEstrut  := {}
	local _sCrLf    := chr (13) + chr (10)
	local _aArea := GetArea ()
	local _aArea2 := {}

	_lCompleto := iif (_lCompleto == NIL, .F., _lCompleto)
	_lSemCabec := iif (_lSemCabec == NIL, .F., _lSemCabec)

	if type ("_sArqLog") == "C" .and. ! empty (_sAlias) .and. select (_sAlias) != 0
		
		// Monta array com os tamanhos dos campos para exportar sempre formatado.
		dbselectarea (_sAlias)
		_aEstrut = dbstruct ()
		aadd (_aTamCpo, 8)  // Para o RECNO
		for _nCampo = 1 to len (_aEstrut)
			aadd (_aTamCpo, max (12, _aEstrut [_nCampo, 3] + 2))
		next

		// Monta os titulos das colunas
		if ! _lSemCabec
			u_log ("Alias: " + _sAlias + "  registro atual: " + alltrim (cvaltochar (recno ())) + "   Indice atual: " + cvaltochar (indexord ()) + "  " + indexkey (indexord ()))
			_sLinha = "Recno() "
			for _nCampo = 1 to len (_aEstrut)
				_sLinha += padr (_aEstrut [_nCampo, 1], _aTamCpo [_nCampo + 1], " ")
			next
			U_Log (_sLinha)
		endif

		// Exporta os dados dos campos.
		_aArea2 := GetArea ()
		if _lCompleto
			dbgotop ()
		endif
		do while ! eof ()
			_sLinha = padr (left (cvaltochar (recno ()), _aTamCpo [1]), _aTamCpo [1], " ")
			for _nCampo = 1 to len (_aEstrut)
				_sLinha += padr (left (cvaltochar (fieldget (_nCampo)), _aTamCpo [_nCampo + 1]), _aTamCpo [_nCampo + 1], " ")
			next
			U_Log (_sLinha)
			if ! _lCompleto
				exit
			endif
			dbskip ()
		enddo
		restarea (_aArea2)
	endif

	restarea (_aArea)
return



/*
// --------------------------------------------------------------------------
static function _DumpArray (_aMatriz, _sEspacos)
   local _nLin      := 0
   local _nCol      := 0
   local _sDado     := ""
   local _sMensagem := ""
   local _aNovaLin  := {}
   local _aNovaMat  := {}
   local _lPerfeita := .F.
   local _nQtCol    := 0
   local _nLargCol  := 0

	// Se recebi uma matriz "quadradinha" faco com que todas as linhas tenham a mesma largura.
	if valtype (_aMatriz) == "A" .and. len (_aMatriz) > 0
		_lPerfeita = .T.
		for _nLin = 1 to len (_aMatriz)
			if valtype (_aMatriz[_nLin]) != "A"
				_lPerfeita = .F.
				exit
			endif
		next
	endif
	if _lPerfeita
		_nQtCol = len (_aMatriz [1])
		for _nLin = 1 to len (_aMatriz)
			if len (_aMatriz [_nLin]) != _nQtCol
				_lPerfeita = .F.
				exit
			endif
		next
	endif
	if _lPerfeita
		_aNovaMat = {}
		for _nLin = 1 to len (_aMatriz)
			// Passa dados para nova matriz, jah convertidos para caracter, para poder,
			// depois, deixar todas as colunas com a mesma largura.
			_aNovaLin = {}
			for _nCol = 1 to len (_aMatriz [_nLin])
				_sDado = _Arr2Char (_aMatriz [_nLin, _nCol])
				aadd (_aNovaLin, _sDado)
			next
			aadd (_aNovaMat, aclone (_aNovaLin))
		next
		for _nCol = 1 to _nQtCol
			_nLargCol = len (_aNovaMat [1, _nCol])
			for _nLin = 1 to len (_aNovaMat)
				_nLargCol = max (_nLargCol, len (_aNovaMat [_nLin, _nCol]))
			next
			for _nLin = 1 to len (_aNovaMat)
				_aNovaMat [_nLin, _nCol] = padr (_aNovaMat [_nLin, _nCol], _nLargCol, " ")
			next
		next

		// Clona a nova matriz para a matriz a ser mostrada.
		//u_log ("Exportando como array perfeita")
		_aMatriz = aclone (_aNovaMat)
	endif

   // Tratamento original para log da array.
   if valtype (_aMatriz) != "A"
      _sMensagem += _sEspacos + procname () + ": nao recebi uma array"
   else
      //_sMensagem += _sEspacos
      for _nLin = 1 to len (_aMatriz)
         if valtype (_aMatriz [_nLin]) != "A"
           _sMensagem += _sEspacos + "Linha " + cValToChar (_nLin) + " nao eh array. Contem o seguinte dado: " + cValToChar (_aMatriz [_nLin])
         else
            if len (_aMatriz [_nLin]) == 0
             _sMensagem += _sEspacos + "Linha " + cValToChar (_nLin) + " eh array, mas nao tem nenhum elemento."
            else
            	_sMensagem += "| "
               for _nCol = 1 to len (_aMatriz [_nLin])
				_sDado = _Arr2Char (_aMatriz [_nLin, _nCol]) + " | "
                  _sMensagem += _sDado
               next
            endif
         endif
         _sMensagem += _sEspacos + chr (13) + chr (10) + _sEspacos
      next
   endif
   U_Log (_sMensagem)
return
*/


// --------------------------------------------------------------------------
static function _DumpArray (_aMatriz, _sEspacos)
   local _nLin      := 0
   local _nCol      := 0
   local _sDado     := ""
   local _sMensagem := ""
   local _aNovaLin  := {}
   local _aNovaMat  := {}
   local _lPerfeita := .F.
   local _nQtCol    := 0
   local _nLargCol  := 0

	// Se recebi uma matriz "quadradinha" faco com que todas as linhas tenham a mesma largura.
	if valtype (_aMatriz) == "A" .and. len (_aMatriz) > 0
		_lPerfeita = .T.
		for _nLin = 1 to len (_aMatriz)
			if valtype (_aMatriz[_nLin]) != "A"
				_lPerfeita = .F.
				exit
			endif
		next
	endif
	if _lPerfeita
		_nQtCol = len (_aMatriz [1])
		for _nLin = 1 to len (_aMatriz)
			if len (_aMatriz [_nLin]) != _nQtCol
				_lPerfeita = .F.
				exit
			endif
		next
	endif
	if _lPerfeita
		_aNovaMat = {}
		for _nLin = 1 to len (_aMatriz)
			// Passa dados para nova matriz, jah convertidos para caracter, para poder,
			// depois, deixar todas as colunas com a mesma largura.
			_aNovaLin = {}
			for _nCol = 1 to len (_aMatriz [_nLin])
				_sDado = _Arr2Char (_aMatriz [_nLin, _nCol])
				aadd (_aNovaLin, _sDado)
			next
			aadd (_aNovaMat, aclone (_aNovaLin))
		next
		for _nCol = 1 to _nQtCol
			_nLargCol = len (_aNovaMat [1, _nCol])
			for _nLin = 1 to len (_aNovaMat)
				_nLargCol = max (_nLargCol, len (_aNovaMat [_nLin, _nCol]))
			next
			for _nLin = 1 to len (_aNovaMat)
				_aNovaMat [_nLin, _nCol] = padr (_aNovaMat [_nLin, _nCol], _nLargCol, " ")
			next
		next

		// Clona a nova matriz para a matriz a ser mostrada.
		_aMatriz = aclone (_aNovaMat)
	endif

   // Tratamento original para log da array.
//   if valtype (_aMatriz) != "A"
//      _sMensagem += _sEspacos + procname () + ": nao recebi uma array"
//   else
 //     for _nLin = 1 to len (_aMatriz)
 //        if valtype (_aMatriz [_nLin]) != "A"
 //          _sMensagem += _sEspacos + "Linha " + cValToChar (_nLin) + " nao eh array. Contem o seguinte dado: " + cValToChar (_aMatriz [_nLin])
 //        else
 //           if len (_aMatriz [_nLin]) == 0
//             _sMensagem += _sEspacos + "Linha " + cValToChar (_nLin) + " eh array, mas nao tem nenhum elemento."
//            else
//            	_sMensagem += "| "
//               for _nCol = 1 to len (_aMatriz [_nLin])
//				_sDado = _Arr2Char (_aMatriz [_nLin, _nCol]) + " | "
//                  _sMensagem += _sDado
//               next
//            endif
//         endif
//         _sMensagem += _sEspacos + chr (13) + chr (10) + _sEspacos
//      next
//   endif

   if valtype (_aMatriz) != "A"
      _sMensagem += _sEspacos + procname () + ": nao recebi uma array"
   else

      // Se for uma matriz perfeita, posso gerar uma linha acima com os numeros das colunas.
      if _lPerfeita
         _nLargTot = 0
         _sMensagem += _sEspacos + space (7)
         for _nCol = 1 to len (_aMatriz [1])
         	_nLargCol = len (_Arr2Char (_aMatriz [1, _nCol])) + 3
            _sMensagem += padr (cvaltochar (_nCol), _nLargCol, " ")
            _nLargTot += _nLargCol
         next
         _sMensagem += chr (13) + chr (10)
         _sMensagem += space (6) + replicate ("-", _nLargTot - 1) + chr (13) + chr (10)
      endif

      // Tratamento original
      for _nLin = 1 to len (_aMatriz)
         if valtype (_aMatriz [_nLin]) != "A"
           _sMensagem += _sEspacos + "Linha " + cValToChar (_nLin) + " nao eh array. Contem o seguinte dado: " + cValToChar (_aMatriz [_nLin])
         else
            if len (_aMatriz [_nLin]) == 0
               _sMensagem += _sEspacos + "Linha " + cValToChar (_nLin) + " eh array, mas nao tem nenhum elemento."
            else
               if _lPerfeita
                  _sMensagem += padr (cvaltochar (_nLin), 5, " ")
               endif
               _sMensagem += "| "
               for _nCol = 1 to len (_aMatriz [_nLin])
                  _sDado = _Arr2Char (_aMatriz [_nLin, _nCol]) + " | "
                  _sMensagem += _sDado
               next
           endif
         endif
         _sMensagem += _sEspacos + chr (13) + chr (10) + _sEspacos
      next

      // 'Fecha' a matriz com uma linha na parte de baixo.
      if _lPerfeita
         _sMensagem += space (6) + replicate ("-", _nLargTot - 1) + chr (13) + chr (10)
      endif
   endif
   U_Log (_sMensagem)
return



// --------------------------------------------------------------------------
// Converte campos de array para caracter, para exportacao para log.
static function _Arr2Char (_xDado)
	local _sDado := ""
	do case
		case valtype (_xDado) == "N"
			_sDado = alltrim (str (_xDado, 18, 6))
		case valtype (_xDado) == "D"
			_sDado = dtoc (_xDado)
		case valtype (_xDado) == "L"
			_sDado = iif (_xDado, ".T.", ".F.")
		case valtype (_xDado) == "M"
			_sDado = "*MEMO*"
		case valtype (_xDado) == "A"
			_sDado = "*ARRAY [" + alltrim (str (len (_xDado))) + "]*"
		case _xDado == NIL
			_sDado = "*NIL*"
		case valtype (_xDado) == "U"
			_sDado = "*INDEF*"
		case valtype (_xDado) == "O"
			_sDado = "*OBJETO*"
		case valtype (_xDado) == "C"
			_sDado = _xDado
			if empty (_sDado)
			_sDado = "*STR.VAZIA*"
			endif
		otherwise
			_sDado = "*ERRO*"
	endcase
return _sDado



// --------------------------------------------------------------------------
static function _ADel (_aMatriz, _nPosIni, _nPosFim)
   local _aMatAux := {}
   local _nPos    := 0

   _nPosFim := iif (_nPosFim == NIL, _nPosIni, _nPosFim)
   for _nPos = 1 to len (_aMatriz)
      if _nPos < _nPosIni .or. _nPos > _nPosFim
         if valtype (_aMatriz [_nPos]) == "A"
            aadd (_aMatAux, aclone (_aMatriz [_nPos]))
         else
            aadd (_aMatAux, _aMatriz [_nPos])
         endif
      endif
   next
return _aMatAux
