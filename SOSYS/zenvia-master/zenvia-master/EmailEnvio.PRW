#Include "PROTHEUS.CH"
#Include "AP5MAIL.CH"
#include "tbiconn.ch"
#include "rwmake.ch"
#INCLUDE "topconn.ch"
#include "FINA205.ch"

Class EnviarEmail

    Data aDest as Array
    Data cAssunto as String
    Data cMensagem as String
    Data cAttach as String 

    Method new() CONSTRUCTOR
    Method Enviar()

EndClass

Method new(aDest, cAssunto, cMensagem, cAttach) class EnviarEmail 

    ::aDest     := aDest
    ::cAssunto  := cAssunto
    ::cMensagem := cMensagem
    ::cAttach   := cAttach
	
Return Self

Method Enviar() class EnviarEmail

	Local cEmailTo  := ""								// E-mail de destino
	Local cEmailBcc := ""								// E-mail de copia
    Local cError    := ""								// String de erro
    Local cEmail    := ""                               // Recebe os emails do array
	Local lResult   := .F.								// Se a conexao com o SMPT esta ok
	Local lRet	    := .F.								// Se tem autorizacao para o envio de e-mail
	Local cCtaAut   := Trim(GetMV('MV_RELAUSR')) 		// usuario para Autenticacao Ex.: fuladetal
	Local cConta    := Trim(GetMV('MV_RELACNT')) 		// Conta Autenticacao Ex.: fuladetal@fulano.com.br
	Local cPsw      := Trim(GetMV('MV_RELAPSW')) 		// Senha de acesso Ex.: 123abc
	Local cServer   := Trim(GetMV('MV_RELSERV')) 		// Ex.: smtp.ig.com.br ou 200.181.100.51
	Local cFrom	    := Trim(GetMV('MV_RELFROM')) 		// e-mail utilizado no campo From'MV_RELACNT' ou 'MV_RELFROM' e 'MV_RELPSW'
	Local lRelauth  := SuperGetMv("MV_RELAUTH",, .F.)	// Parametro que indica se existe autenticacao no e-mail
    Local nI        := 0                                // Contadores

	Default cAttach := ""  

	For nI := 1 To Len(self:aDest) // Remonta os destinatarios utilizando o vetor
		If !Empty(cEmail)
			cEmail += ';'
		EndIf
		cEmail += self:aDest[nI]
	Next

	cEmailTo := cEmail
	
	CONNECT SMTP SERVER cServer ACCOUNT cConta PASSWORD cPsw RESULT lResult

	If lResult // Se a conexao com o SMPT esta ok
		If lRelauth // Se existe autenticacao para envio valida pela funcao MAILAUTH
			lRet := Mailauth( cCtaAut, cPsw )
		Else
			lRet := .T.
		Endif
		
		If lRet
			SEND MAIL; 
			FROM 		cFrom;
			TO      	cEmailTo;
			BCC     	cEmailBcc;
			SUBJECT 	self:cAssunto;
			BODY    	self:cMensagem;
			ATTACHMENT  self:cAttach  ;
			RESULT 		lResult

			If !lResult //Erro no envio do email
				GET MAIL ERROR cError
				If !IsBlind()
					Help( " ", 1, "01 - " + "ATENCAO", , cError + " " + cEmailTo, 4, 5 )
				Else
					ApMsgInfo( "01 - " + "ATENCAO" + " " + cError + " " + cEmailTo )
				EndIf
			Endif
		Else
			GET MAIL ERROR cError
			If !IsBlind()
				Help( " ", 1, "02 - " + STR0015, , cError, 4, 5 ) // "Autenticacao"
			Else
				ApMsgInfo("02 - " + STR0016+" "+STR0017 )
			EndIf
		Endif
		DISCONNECT SMTP SERVER
	Else
		GET MAIL ERROR cError //Erro na conexao com o SMTP Server
		If !IsBlind()
			Help( " ", 1, "03 - " + "ATENCAO", , cError, 4, 5 )
		Else
			ApMsgInfo( "03 - " + "ATENCAO" + " " + cError )
		EndIf
	Endif
Return( lResult )
