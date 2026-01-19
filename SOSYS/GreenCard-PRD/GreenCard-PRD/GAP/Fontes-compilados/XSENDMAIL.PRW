#Include "Ap5Mail.ch"
#Include "Protheus.ch"
#Include "Ap5Mail.ch"
#Include "Protheus.ch"
#Include "TbiConn.ch

/*
Função para envio de e-mail
Parametros ExpC1: Endereco(s) de e-mail de destino (To)
           ExpC2: Assunto do e-mail
           ExpC3: Conteúdo do e-mail
           ExpC4: Arquivos anexos
           ExpC5: Execucao em Job (T/F)
           ExpC6: Endereco(s) de e-mail para copia (Cc)
           ExpC7: Endereco(s) de e-mail de origem (From)
		   ExpC8: Autenticacao SMTP (T/F)
		   ExpC9: Formato Texto ou HTML (T/F)
*/
User Function xSendMail(cMailDestino,cAssunto,cTexto,cAnexos,lJob,cCopia,cEmailDe,lAutentica,lFormatoTexto)

Local lEnvio := .F.

/* DEFINE valores padroes */
Default	cMailDestino:= ""
Default cAssunto	:= ""
Default cTexto		:= ""
Default lJob		:= .F.
Default	cCopia		:= ""
Default lAutentica	:= .T.//.F.

/* Avalia conteudo */
If 	Empty( cMailDestino )
	cMensagem := "Conta(s) de Email Destino - NAO INFORMADA."
	Iif( lJob , ConOut( cMensagem ) , MsgStop( cMensagem ) )
	Return(.F.)
EndIf
If 	Empty( cAssunto )
	cMensagem := "Assunto do E-mail - NAO INFORMADO"
	Iif( lJob , ConOut( cMensagem ) , MsgStop( cMensagem ) )
	Return(.F.)
EndIf
If 	Empty( cTexto )
	cMensagem := "Texto do E-mail - NAO INFORMADO"
	Iif( lJob , ConOut( cMensagem ) , MsgStop( cMensagem ) )
	Return(.F.)
EndIf

If  lJob
	lEnvio := SendMail2( cMailDestino,cAssunto,cTexto,cAnexos,lJob,cCopia,cEmailDe,lAutentica,lFormatoTexto)
Else
	Processa({|| lEnvio := SendMail2( cMailDestino,cAssunto,cTexto,cAnexos,lJob,cCopia,cEmailDe,lAutentica,lFormatoTexto)})
EndIf

Return(lEnvio)

/*/ 
SendMail2 - Executa o envio de e-mail
/*/
Static Function SendMail2( cMailDestino,cAssunto,cTexto,cAnexos,lJob,cCopia,cEmailDe, lAutentica, lFormatoTexto )

Local cMailServer 	:= GETMV("MV_RELSERV")
Local cAutMailServer:= GETMV("MV_RELSERV") //GETMV("MV_AUTRELS",,'smtp.dominio.com.br')
Local cMailConta  	:= GETMV("MV_RELACNT") // Nao alterar esse parametro no SX6
Local cMailSenha  	:= GETMV("MV_RELPSW")  // Nao alterar esse parametro no SX6

// O parametro MV_RELACNT tem que ser igual ao MV_RELFROM
// O parametro MV_RELPSW tem que ser igual ao MV_RELAPSW
// Senao ocorrera o erro de autenticacao no servidor.

DEFAULT cEmailDe 	:= cMailConta

//-- DEVE ser informado .T. sempre que o destinatario for != @microsiga.com.br
DEFAULT lAutentica 	:= .F.

DEFAULT lFormatoTexto := .F.

lConexao			:= .F.
lEnvio   			:= .F.
lDesconexao			:= .F.
lRetAutenticacao	:= .T.
cErro_Conexao 		:= ""
cErro_Envio			:= ""
cErro_Desconexao	:= ""

If 	!( lJob )
	/// Inicializa regua processamento
	ProcRegua(3)
	
	IncProc("Conectando ao servidor de Email !!!")
End
/*
 
 EXECUTA conex o ao servidor mencionado no parametro 
  */
If 	!lAutentica
	Connect Smtp Server cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lConexao
Else
	Connect Smtp Server cAutMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lConexao
	lRetAutenticacao := MailAuth(cMailConta,cMailSenha)
Endif

IF !lConexao
	GET MAIL ERROR cErro_Conexao
	cMensagem := "Nao foi possivel estabelecer a CONEXAO com o servidor - " + cErro_Conexao
	Iif( lJob , ConOut( cMensagem ) , MsgStop( cMensagem ) )
	Return( .F. )
ENdIf

IF !lRetAutenticacao
	cMensagem := "AUTENTICACAO falhou no servidor smtp.dominio.com.br"
	Iif( lJob , ConOut( cMensagem ) , MsgStop( cMensagem ) )
	Return( .F. )
ENdIf

If  !( lJob )
	IncProc("Enviando Email")
EndIf

/* EXECUTA envio da mensagem */
If  !( Empty( cAnexos ) )
	If  lFormatoTexto
		Send Mail From cEmailDe To cMAILDESTINO CC cCOPIA SubJect cASSUNTO BODY cTEXTO FORMAT TEXT ATTACHMENT cANEXOS RESULT lENVIO
	Else
		Send Mail From cEmailDe To cMAILDESTINO CC cCOPIA SubJect cASSUNTO BODY cTEXTO ATTACHMENT cANEXOS RESULT lENVIO
	EndIf
Else
	If  lFormatoTexto
		Send Mail From cEmailDe To cMAILDESTINO CC cCOPIA SubJect cASSUNTO BODY cTEXTO FORMAT TEXT RESULT lENVIO
	Else
		Send Mail From cEmailDe To cMAILDESTINO CC cCOPIA SubJect cASSUNTO BODY cTEXTO RESULT lENVIO
	EndIf
EndIf

If !lEnvio
	Get Mail Error cErro_Envio
	cMensagem := "Nao foi possivel ENVIAR a mensagem - " + cErro_Envio
	Iif( lJob , ConOut( cMensagem ) , MsgStop( cMensagem ) )
	Return( .F. )
EndIf

If 	!( lJob )
	IncProc("Desconectando do servidor de Email !!!")
EndIf

/* EXECUTA disconexao ao servidor SMTP */
DisConnect Smtp Server Result lDesconexao
IF !lDesconexao
	Get Mail Error cErro_Desconexao
	cMensagem := "Nao foi possivel DESCONECTAR do servidor - " + cErro_Desconexao
	Iif( lJob , ConOut( cMensagem ) , MsgStop( cMensagem ) )
	Return( .F. )
EndIf

Return(lEnvio)
