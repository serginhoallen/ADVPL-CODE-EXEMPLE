// Programa:  Help
// Autor:     Robert Koch
// Data:      22/07/2009
// Cliente:   Generico
// Descricao: Direciona mensagens conforme o ambiente em uso.
//            Criada inicialmente para uso em rotinas sem interface com o usuario.
//
// Historico de alteracoes:
// 19/01/2010 - Testa variavel oMainWnd para ver se existe interf. com usuario,
//              pois a funcao IsBlind () nao atendeu rotinas automaticas.
//

// --------------------------------------------------------------------------
user function Help (_sMsg)
	if type ("oMainWnd") == "O"  // Se tem interface com o usuario
		msgalert (_sMsg, procname (1) + " => " + procname (2))
	else
		_sMsg = procname () + " ==> " + procname (1) + ": " + procname (2) + ": " + cvaltochar (_sMsg)
		if type ("_sArqLog") == "C" .and. ! empty (_sArqLog) .and. ExistBlock ("LOG")  // Se pode gerar arquivo de log
			U_Log (_sMsg)
		else  // Direciona para a console do servidor.
			ConOut (_sMsg)
		endif
	endif
Return
