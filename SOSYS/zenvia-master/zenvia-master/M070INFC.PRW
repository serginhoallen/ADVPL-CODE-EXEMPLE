#Include "Protheus.ch"
#Include "restful.ch"
#Include "totvs.ch"              
#Include "FWMVCDef.ch"
#include "TOPCONN.CH"
#Include "restful.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "TBICONN.CH"
#Include "AP5MAIL.CH"
 
// --------------------------------------------------------------------------------------- //
// Sosys Business Insight                                                                  //
// --------------------------------------------------------------------------------------- //
// Fonte.....: M070INFC.PRW                                                                //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                         //
// --------------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                                     //
// Data......: 29/04/2021                                                                  //
// Objetivo..: Ponto de entrada que dispara email a usuários                               //
// Utilização: Quando for incluído um novo Banco, deverá ser enviado um email de aviso aos //
//             emails constantes na variável ZEN_EBANC                                     //
// --------------------------------------------------------------------------------------- //

USER FUNCTION M070INFC()

   // Envia para a função que envia email a usuários contantes na variável ZEN_EBANC quando for inclusão de bancos
   If GETMV("ZEN_EBANC") == NIL .OR. Empty(Alltrim(GETMV("ZEN_EBANC")))
      Return
   Else   
      NotificaIncBanco()
   Endif

Return

// ----------------------------------------------------------- //
// Função que envia email de notificação de inclusão de Bancos //
// ----------------------------------------------------------- //
Static Function NotificaIncBanco()        
   MsgRun("Aguarde! Enviando notificação inclusão de Banco ...", "Notificação!",{|| xNotificaIncBanco() })		
Return(.T.)

Static Function xNotificaIncBanco()

   Local cEmailTo  := Trim(GetMV('ZEN_EBANC'))    	    // E-mail de destino
   Local cEmailBcc := ""								// E-mail de copia
   Local cError    := ""								// String de erro
   Local lResult   := .F.								// Se a conexao com o SMPT esta ok
   Local lRet	   := .F.								// Se tem autorizacao para o envio de e-mail
   Local cCtaAut   := Trim(GetMV('MV_RELAUSR')) 		// usuario para Autenticacao Ex.: fuladetal
   Local cConta    := Trim(GetMV('MV_RELACNT')) 		// Conta Autenticacao Ex.: fuladetal@fulano.com.br
   Local cPsw      := Trim(GetMV('MV_RELAPSW')) 		// Senha de acesso Ex.: 123abc
   Local cServer   := Trim(GetMV('MV_RELSERV')) 		// Ex.: smtp.ig.com.br ou 200.181.100.51
   Local cFrom	    := Trim(GetMV('MV_RELFROM')) 		// e-mail utilizado no campo From'MV_RELACNT' ou 'MV_RELFROM' e 'MV_RELPSW'
   Local lRelauth  := SuperGetMv("MV_RELAUTH",, .F.)	// Parametro que indica se existe autenticacao no e-mail
   Local cHtml     := ""                                // Recebe o texto do Html

   Default cAttach := ""  

   // Assunto do Email
   cAssunto	:= "Inclusão Cadastro de Banco - Sistema Protheus"

   // Mensagem do Email
   cMensagem := ""
   cMensagem += "<p>"
   cMensagem += "Prezado(a)," + "<br/><br/><br/>"
   cMensagem += "Informamos que houve a inclusão de um novo banco no cadastro de Bancos do sistema Protheus conforme informações abaixo:" + "<br/><br/><br/>"      
   cMensagem += "<b>Banco:</b> "          + M->A6_COD     + "<br/>"      
   cMensagem += "<b>Nome:</b> "           + M->A6_NOME    + "<br/>"      
   cMensagem += "<b>Agência:</b> "        + M->A6_AGENCIA + " DV: " + M->A6_DVAGE + "<br/>"      
   cMensagem += "<b>Conta:</b> "          + M->A6_NUMCON  + " DV: " + M->A6_DVCTA + "<br/>"
   cMensagem += "<b>Conta Contábil:</b> " + M->A6_CONTA   +  "<br/><br/><br/>"
   cmensagem += "Atenciosamente," + "<br/><br/><br/>"      
   cMensagem += Alltrim(cUserName)
   cMensagem += "</p>"

   // Inicializa o remetende do Email
   cDe := GetMv( "MV_RELACNT" )
   
   // Cria a conexão com o server STMP ( Envio de e-mail )
   oServer := TMailManager():New() 

   // CABECALHO E ESTILO DE TABELA
   cHtml := ""
   cHtml += ' <!DOCTYPE html>                                                                           '
   cHtml += ' <html>                                                                                    '
   cHtml += ' <head>                                                                                    '
   cHtml += ' <style>                                                                                   '
   cHtml += ' table {                                                                                   '
   cHtml += '     width:100%;                                                                           '
   cHtml += ' }                                                                                         '
   cHtml += ' table, th, td {                                                                           '
   cHtml += '     border: 1px solid black;                                                              '
   cHtml += '     border-collapse: collapse;                                                            '
   cHtml += ' }                                                                                         '
   cHtml += ' th, td {                                                                                  '
   cHtml += '     padding: 15px;                                                                        '
   cHtml += '     text-align: left;                                                                     '
   cHtml += ' }                                                                                         '
   cHtml += ' table#t01 tr:nth-child(even) {                                                            '
   cHtml += '     background-color: #eee;                                                               '
   cHtml += ' }                                                                                         '
   cHtml += ' table#t01 tr:nth-child(odd) {                                                             '
   cHtml += '    background-color: #fff;                                                                '
   cHtml += ' }                                                                                         '
   cHtml += ' table#t01 th {                                                                            '
   cHtml += '     background-color: DARKRED;                                                            '
   cHtml += '     color: white;                                                                         '
   cHtml += ' }                                                                                         '
   cHtml += ' </style>                                                                                  '
   cHtml += ' </head>                                                                                   '
   cHtml += ' <body>                                                                                    '

   // Prapara o texto do email para o formato HTML
//   cHtml += ' <p>' + Strtran(Strtran(cMensagem, "<quebra>", "<p>"), "<quebra>", "<p>") 
   cHtml += cMensagem
   cHtml += ' </table>

   //Finalização Html
   cHtml += ' </body>                                                                                   '
   cHtml += ' </html>

   // // Inicializa o destinatário do email
   // If Empty(Alltrim(cEmailTo))
   //   MsgAlert("Email de destino não parametrizado em ZN_EMNT. Verifique!", "ATENÇÃO!")
   //	lRet := .T.
   // Endif           

   // Cria a conexão para envio do email
   CONNECT SMTP SERVER cServer ACCOUNT cConta PASSWORD cPsw RESULT lResult

   If lResult // Se a conexao com o SMPT esta ok
	  If lRelauth // Se existe autenticacao para envio valida pela funcao MAILAUTH
	 	 lRet := Mailauth( cCtaAut, cPsw )
	  Else
	 	 lRet := .T.
	  Endif
		
	  If lRet
		 SEND MAIL               ; 
		      FROM 		cFrom    ;
		      TO      	cEmailTo ;
		      BCC     	cEmailBcc;
		      SUBJECT 	cAssunto ;
		      BODY    	cHtml    ;
		      ATTACHMENT  ""     ;
		      RESULT lResult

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
			Help( " ", 1, "02 - " + "ATENCAO", , cError, 4, 5 ) // "Autenticacao"
		 Else
		    ApMsgInfo("02 - " + "ATENÇÃO" + " " + cError )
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
