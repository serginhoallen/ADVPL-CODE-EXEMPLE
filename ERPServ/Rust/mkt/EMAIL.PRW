#include "rwmake.ch"
#include 'Ap5Mail.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEMAIL     บAutor  ณ Eduardo Matias     บ Data ณ21/07/2008   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Envio de Email via AP8    	                  	          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function span()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤBฟ
//ณDefina o caminho do servidor              ณ
//ณLocal cServer   := "apolo"                ณ
//ณLocal cServer   := "smtp.microsiga.com.br"ณ
//ณMV_RELSERV                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤBู
Local cServer   := "mail.rust.com.br"
Local cAccount  := 'eduardo'
Local cEnvia    := 'EDUARDO@RUST.COM.BR'
Local cRecebe   := 'EDUARDO@RUST.COM.BR'
Local cPassword := 'cbt3823'
Local aFiles    := {}
Local nI        := 1
Local cMensagem := ''
Local cTos
Local CRLF      := Chr(13) + Chr(10)

cMensagem := 'Teste de mensagem, com arquivo anexo.' + CRLF +;
'Segunda Linha'

CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword Result lConectou

If lConectou
	Alert("Conectado com servidor de E-Mail - " + cServer)
Endif

aFiles := { "\system\teste.txt", "\system\teste2.txt" }

If MsgYesNo("Envia Atachado")
	SEND MAIL FROM cEnvia;
	TO cRecebe;
	SUBJECT 'Email pelo Protheus' ;
	BODY cMensagem ;
	ATTACHMENT aFiles[1], aFiles[2];
	RESULT lEnviado
Else
	SEND MAIL FROM cEnvia;
	TO cRecebe;
	SUBJECT 'Email pelo Protheus';
	BODY cMensagem;
	RESULT lEnviado
Endif

If lEnviado
	Alert("Enviado E-Mail")
Else
	cMensagem := ""
	GET MAIL ERROR cMensagem
	Alert(cMensagem)
Endif

DISCONNECT SMTP SERVER Result lDisConectou

If lDisConectou
	Alert("Desconectado com servidor de E-Mail - " + cServer)
Endif

Return
