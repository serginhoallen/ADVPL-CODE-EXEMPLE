// Programa:  Help
// Descricao: Direciona mensagens conforme o ambiente em uso.
//            Criada inicialmente para uso em rotinas sem interface com o usuario.
//
// Historico de alteracoes:
// 19/01/2010 - Robert - Testa variavel oMainWnd para ver se existe interf. com usuario,
//                       pois a funcao IsBlind () nao atendeu rotinas automaticas.
// 26/10/2012 - Robert - Possibilidade de mostrar dados adicionais.
// 21/05/2013 - Robert - Criado tratamento para alimentar a variavel _sErroAuto, caso exista.
// 12/09/2014 - Robert - Criado tratamento para modulo ACD.
//

// --------------------------------------------------------------------------
user function Help (_sMsg, _sDAdic)

	// Sempre gera log da mensagem. Fica mais lento, mas auxilia no rastreamento de problemas.
	U_Log (_sMsg)

	// Se esta variavel estiver definida, eh por que estah sendo executada alguma rotina automatica, e a mensagem deve ser retornada atraves dela.
	if type ("_sErroAuto") == "C"
		_sErroAuto += _sMsg + chr (10) + chr (13) + iif (valtype (_sDAdic) == "C", _sDAdic + chr (10) + chr (13), "")
	endif

	if type ("oMainWnd") == "O"  // Se tem interface com o usuario
		if valtype (_sDAdic) == "C" .and. ! empty (_sDAdic) .and. existblock ("SHOWMEMO")
			U_ShowMemo (_sMsg + chr (13) + chr (10) + chr (13) + chr (10) + "Dados adicionais:" + chr (13) + chr (10) + _sDAdic, procname (1) + " => " + procname (2))
		else
			msgalert (_sMsg, procname (1) + " => " + procname (2))
		endif
	else
		if cModulo == "ACD"
			vtalert (_sMsg)
		endif
		_sMsg = procname () + " ==> " + procname (1) + ": " + procname (2) + ": " + cvaltochar (_sMsg)
		if type ("_sArqLog") == "C" .and. ! empty (_sArqLog) .and. ExistBlock ("LOG")  // Se pode gerar arquivo de log
//			U_Log (_sMsg)
			if valtype (_sDAdic) == "C" .and. ! empty (_sDAdic)
				u_log ("Dados adicionais: ", _sDAdic)
			endif
		else  // Direciona para a console do servidor.
			ConOut (_sMsg)
			if valtype (_sDAdic) == "C" .and. ! empty (_sDAdic)
				ConOut ("Dados adicionais: " + _sDAdic)
			endif
		endif
	endif
return
