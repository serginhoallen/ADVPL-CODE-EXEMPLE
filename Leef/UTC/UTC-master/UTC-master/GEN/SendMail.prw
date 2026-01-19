// Programa:   SendMail
// Descricao:  Rotina de envio de e-mail
// Exemplo de uso:
// --------------------------------------------------------------------------
user Function SendMail (_sTo, _sSubject, _sBody, _aArq, _sCtaMail, _sGrupoZZU)
	local _lContinua := .T.
	local _oHtml     := NIL
	local _oProcess  := NIL
	local _sArqHTM   := "\fontes\rh\Email_generico.htm"
	local _nArq      := 0
	local _sMsgErro  := ""
	local _aAreaAnt  := U_ML_SRArea ()
	local _sArqMail  := ""
	
	if _lContinua
		_aArq      := iif (_aArq      == NIL, {}, _aArq)
		_sSubject  := iif (_sSubject  == NIL, "", _sSubject)
		_sBody     := iif (_sBody     == NIL, "", _sBody)
		_sGrupoZZU := iif (_sGrupoZZU == NIL, "", _sGrupoZZU)
		if empty (_sTo)
			u_help ("[" + procname () + "]: Nao foi especificado destinatario do e-mail")
			_lContinua = .F.
		endif
	endif

//	if _lContinua .and. ("TESTE" $ upper (GetEnvServer()) .OR. 'WMS' $ upper (GetEnvServer()))
//		if type ("oMainWnd") == "O"  // Se tem interface com o usuario
//			_lContinua = msgnoyes ("Ambiente de TESTE. Normalmente o envio de e-mails nao e´ usado. Deseja enviar a mensagem '" + alltrim (_sSubject) + "' mesmo assim?")
//		else
//			u_help ("[" + procname () + "]: Ambiente de TESTES. O envio de e-mail deve ser confirmado pelo usuario, quando houver interface em uso.")
//			_lContinua = .F.
//		endif
//	endif

	if _lContinua .and. ! file (_sArqHTM)
		u_help ("[" + procname () + "]: Arquivo '" + _sArqHTM + "' necessario para o envio de e-mail nao foi encontrado." + iif (type ("_sArqLog") == "C", " Mais detalhes no arquivo de log '" + _sArqLog + "'.", ""))
//		u_AvisaTI ("[" + procname () + "]: Arquivo '" + _sArqHTM + "' necessario para o envio de e-mail nao foi encontrado." + iif (type ("_sArqLog") == "C", " Mais detalhes no arquivo de log '" + _sArqLog + "'.", ""))
		_lContinua = .F.
	endif

	// Se foi especificado um endereco para retorno, preciso usar essa mesma conta para autenticacao no envio do e-mail.
	if _lContinua .and. valtype (_sCtaMail) == "C" .and. ! empty (_sCtaMail)
		_sCtaMail = upper (alltrim (_sCtaMail))
		wf7 -> (dbsetorder (1))  // WF7_FILIAL+WF7_PASTA
		if ! wf7 -> (dbseek (xfilial ("WF7") + _sCtaMail, .F.))
			_sMsgErro = "Conta de correio '" + _sCtaMail + "' nao cadastrada na tabela WF7. O e-mail sera´ enviado usando a conta padrao do sistema. "
			_sCtaMail = ""
		else
			_sCtaMail = wf7 -> wf7_pasta
		endif
	endif

	if _lContinua
		procregua (2)
		incproc ("Aguarde, enviando e-mail...")
		
		// Se o texto recebido tem quebras de linha, troca-as por tags de nova linha em HTML.
		_sBody = '<p><font face="Courier New" size="2">' + _sBody
		_sBody = strtran (_sBody, chr(10), "")
		_sBody = strtran (_sBody, chr(13), "<br>")
		_sBody = _sBody + "</p>"
		
		_oProcess := Nil
		_oProcess := TWFProcess():New("SendMail", "Envio de e-mail generico" )
		if ! empty (_sCtaMail)
			_oProcess:oWF:cMailBox = _sCtaMail
		endif
		_oProcess:NewTask ("SendMail", _sArqHTM)
		for _nArq = 1 to len (_aArq)
			_oProcess:AttachFile (_aArq [_nArq])
		next
		_oProcess:cSubject := _sSubject
		_oHtml :=_oProcess:oHTML
		if valtype (_oHtml) == "O"
			_oHtml:ValByName ("TITULO", _sSubject)
			_oHtml:ValByName ("TEXTO", _sBody)
			_oHtml:ValByName ("DataHora", dtoc (date ()) + " - " + time ())
			_oHtml:ValByName ("Usuario", cUserName)
			_oHtml:ValByName ("Rotina", FunName ())
			_oHtml:ValByName ("Environment", GetEnvServer () + " Emp/filial: " + sm0 -> m0_codigo + '/' + sm0 -> m0_codfil)
			_oHtml:ValByName ("GrupoZZU", _sGrupoZZU)
			_oProcess:cTo = _sTo
			_sArqMail = _oProcess:Start()
		endif
		_oProcess:Free()
		
		// Se nao for a conta padrao do sistema, os e-mails nao sao enviados automaticamente.
		if ! empty (_sCtaMail)
			u_log ('Forcando o envio')
			StartJob( "WFLauncher", GetEnvServer(), .f., { "WFSndMsg", { cEmpAnt, cFilAnt, AllTrim( _sCtaMail ), .t. } } )
		endif

		u_log ("[" + procname () + "]: e-mail enviado para '" + _sTo + "'. Arquivo relacionado: " + _sArqMail)
	endif
	if ! empty (_sMsgErro)
		_sMsgErro = "[" + procname () + "]: Processo: " + _sArqMail + " " + _sMsgErro
//		U_AvisaTI (_sMsgErro)
		U_Help (_sMsgErro)
	endif
	if ! _lContinua
		u_log ("[" + procname () + "]: parametros recebidos: ", _sTo, _sSubject, _sBody, _aArq, _sCtaMail)
		u_log ("[" + procname () + "]: pilha de chamadas:")
		u_logPCham ()
	endif
	U_ML_SRArea (_aAreaAnt)
Return
