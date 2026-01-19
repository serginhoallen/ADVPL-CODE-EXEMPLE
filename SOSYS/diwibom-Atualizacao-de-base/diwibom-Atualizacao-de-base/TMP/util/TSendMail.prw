#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

//Envia e-mail direto pelo Smtp
User Function TSendMail(_cDest, _cCC, _cAssunto,_cMens,_nPorta, _cAnexo, cMsgError) // se porta Nil == 25
	
	Local   _cMail 		:= ""
	Local	_cMailServ  := ""
	Local	_cMailCta   := ""
	Local	_cMailSenha := ""
	Local	_lSmtpAuth  := ""
	Local	_lTLS       := ""
	Local	_lSSL       := ""
	Local  _cMsg 		:= ""
	Local	_lOK        := .T.
	Local oMail, oMessage
	Local nErro

	DEFAULT cMsgError   := ""
	
	_lMenu := .F.
	If Select("SX2") <> 0
	_lMenu := .t.
	Endif


	If !_lMenu
		Prepare Environment Empresa "01" Filial "00"
	Endif

	_cMail 		:= alltrim(GETMV("MV_RELACNT"))
	_cMailServ  := "smtp.office365.com" //alltrim(GETMV("MV_RELSERV"))""			// Servidor de e-mail
	_cMailCta   := alltrim(GETMV("MV_RELAUSR"))			// Conta de e-mail
	_cMailSenha := GETMV("MV_RELAPSW")			// Senha
	_lSmtpAuth  := GetMv("MV_RELAUTH")      			  // Precisa de Autenticação S/N
	_lTLS       := GetMv("MV_RELTLS")
	_lSSL       := GetMv("MV_RELSSL")

	
	If _nPorta == Nil
		_nPorta := 587
	Endif
	
	If _cAssunto == Nil .or. Empty(_cAssunto)
		_cAssunto := "Mensagem do Protheus"
	Endif
	
	if Empty(_cDest) .or. Empty(_cMens)
		Return .F.
	Endif
	
	oMail := TMailManager():New()
	If _lTLS
		oMail:SetUseTLS(_lTLS)
	ElseIf _lSSL
		oMail:SetUseSSL(.T.)
	Endif
	
	oMail:Init("", _cMailServ, _cMailCta, _cMailSenha,0,587)
	oMail:SetSmtpTimeOut( 120 )
	
	nErro := oMail:SmtpConnect()
	
	if nErro <> 0
		conout("ERROR:" + oMail:GetErrorString(nErro))
		//msgalert("ERROR:" + oMail:GetErrorString(nErro))
		oMail:SMTPDisconnect()
		_lOk := .F.

		cMsgError += oMail:GetErrorString(nErro)
	else
		//msgalert("Conectou")
	Endif
	
	
	If _lOk // se não deu problema para conectar
		
		nErro := oMail:SmtpAuth(_cMailCta ,_cMailSenha)
		
		If nErro <> 0
			conout("ERROR:" + oMail:GetErrorString(nErro))
			//msgalert("ERROR:" + oMail:GetErrorString(nErro))
			oMail:SMTPDisconnect()
			_lOk := .F.

			cMsgError += oMail:GetErrorString(nErro)
		else
			//msgalert("Autenticou")
		Endif
		
		
		
		if _lOk
			oMessage := TMailMessage():New()
			oMessage:Clear()
			oMessage:cFrom                  := AllTrim(_cMail)
			oMessage:cTo                    := AllTrim(_cDest)
			oMessage:cCc                    := AllTrim(_cCC)
			oMessage:cSubject               := _cAssunto
			oMessage:cBody                  := _cMens
			

			If _cAnexo <> Nil
				nErro := oMessage:AttachFile( _cAnexo )
				if nErro < 0
					conout("ERROR: Nao Foi possivel anexar "+_cAnexo)
					oMail:SMTPDisconnect()
					_lOk := .F.

					cMsgError += oMail:GetErrorString(nErro)
					return _lOk
				endif
			Endif
			
			if _lOK
				nErro := oMessage:Send( oMail )
				
				if nErro <> 0
					conout("ERROR:" + oMail:GetErrorString(nErro))
					//msgalert("ERROR:" + oMail:GetErrorString(nErro))
					oMail:SMTPDisconnect()
					_lOk := .F.

					cMsgError += oMail:GetErrorString(nErro)
				else
					//msgalert("Enviou")
				Endif
				
			Endif
			
			oMail:SMTPDisconnect()
		Endif
	Endif

	If !_lMenu
		RESET ENVIRONMENT
	Endif

Return _lOk


