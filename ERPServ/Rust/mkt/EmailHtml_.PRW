#include "rwmake.ch"
#include "ap5mail.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEmailHtml บAutor  ณMicrosiga           บ Data ณ  08/10/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Este programa tem por objetivo o envio de Email com HTML.  บฑฑ
ฑฑบ          ณ Foi enviado o cadastro de clientes.					      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function EmailHtml()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPrivate     cAccount  := "seu@email.com.br"    ณ
//ณPrivate     cServer   := "smtp.suaconta.com.br"ณ
//ณPrivate     cPara     := "email@para.com.br    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//Private cPass := "cbt3823"
Private cPass     := Space(25)
Private cServer   := "mail.rust.com.br"
Private cAccount  := 'eduardo'
Private cPara     := 'eduardo@rust.com.br'
Private lEnvia    := .F.


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Criacao da Interface                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
@ 106,74 To 346,606 Dialog oDialog Title OemToAnsi("T E S T E -- Email")
@ 9,12 To 63,196 Title OemToAnsi("Dados para Envio de Email- REMETENTE") Object Quadro
@ 25,24 Say OemToAnsi("Servidor SMTP") Size 42,8
@ 38,25 Say OemToAnsi("Conta Email") Size 34,8
@ 49,26 Say OemToAnsi("Senha") Size 42,8

@ 24,68 Get cServer Size 115,10
@ 38,68 Get cAccount Size 115,10
//@ 51,68 Get cPass Size 115,9 PASSWORD

@ 67,25 Say OemToAnsi("Enviar Para:") Size 34,8
@ 67,68 Get cPara Size 150,10

@ 13,207 Button OemToAnsi("_Confirma") Size 36,16 Action Envia()
@ 33,207 Button OemToAnsi("_Cancela") Size 36,16 Action Close(oDialog)
Activate Dialog oDialog

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Envia    บAutor  ณMicrosiga           บ Data ณ  08/10/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Envio do Email.          								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Envia()

Close(oDialog)

cServer  := alltrim(cServer)
cAccount := alltrim(cAccount)
cPass    := alltrim(cPass)
cPara    := alltrim(cPara)
lEnvia   := .T.

EnviaEmail()

Alert("Email Enviado !")


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEnviaemailบAutor  ณMicrosiga           บ Data ณ  08/10/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Envio do Email + HTML.      								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Enviaemail()

Local cMensagem   := ''
Local aLista      := {}
Local CRLF := chr(13)+chr(10)
Local cMSG := ""

Private aDados := {}

cMsg += '<html>' + CRLF
cMsg += '<head>' + CRLF
cMsg += '<title>Teste 01</title>' + CRLF
cMsg += '</head>' + CRLF

cMsg += '<b><font size="3" face="Arial">Email enviado atraves do Siga AP8</font></b>' + CRLF

cMsg += '<font size="2" face="Arial">cadastro de Clientes</font>' + CRLF

//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAbre Tabelaณ
//ภฤฤฤฤฤฤฤฤฤฤฤู
cMsg += '<table border="1" width="100%" bgcolor="#0080C0">'
cMsg += '<tr>'
cMsg += '<td width="30%">'
cMsg += '<font size="2" face="Arial">Codigo/Loja</font></td>'
cMsg += '<td width="60%">'
cMsg += '<font size="2" face="Arial">Nome</font></td>'
cMsg += '<td width="10%">'
cMsg += '<font size="2" face="Arial">Estado</font></td>'
cMsg += '</tr>' + CRLF

aDados := BuscaDados()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPreenche Tabelaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For x:= 1 to Len(aDados)
	
	cCodigo := alltrim(aDados[x,1]) + "/" + alltrim(aDados[x,2])
	cNome   := alltrim(aDados[x,3])
	cEstado := alltrim(aDados[x,4])
	
	cMsg += '<tr>'
	cMsg += '<td width="30%">'
	cMsg += '<font size="2" Color="#FFFFFF" face="Arial">' + cCodigo + '</font></td>'
	cMsg += '<td width="60%">'
	cMsg += '<font size="2" Color="#FFFFFF" face="Arial">' + cNome + '</font></td>'
	cMsg += '<td width="10%">'
	cMsg += '<font size="2" Color="#FFFFFF" face="Arial">' + cEstado + '</font></td>'
	cMsg += '</tr>' + CRLF
	
Next

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFecha Tabelaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤู
cMsg += '</table>'
cMsg += '</body>' + CRLF
cMsg += '</html>' + CRLF

Aadd( aLista, cPara )

CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPass

SEND MAIL FROM cAccount   ;
TO aLista[1]  ;
SUBJECT 'TESTE EMAIL AP8'                     ;
BODY cMsg

DISCONNECT SMTP SERVER

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBuscaDadosบAutor  ณMicrosiga           บ Data ณ  08/10/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Busca dados do cadastro de clientes					      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function BuscaDados()

Local  nCounter := 0

// Com lDbf = .F.
cArq := CriaTrab(NIL, .F.)
//cIndice := "C9_AGREG+"+IndexKey()
//Index on &cIndice To &cArq
// Com lDbf = .T.
aStru := {}
AADD(aStru,{ "A1_FILIAL" ,"C",TamSX3("A1_FILIAL")[2], 0})
AADD(aStru,{ "AGLUT" , "C", 10, 0})
AADD(aStru,{ "NUMOP" , "C", 10, 0})
AADD(aStru,{ "PRODUTO", "C", 15, 0})
AADD(aStru,{ "QUANT" , "N", 16, 4})
AADD(aStru,{ "ENTREGA", "D", 8, 0})
AADD(aStru,{ "ENTRAJU", "D", 8, 0})
AADD(aStru,{ "ORDEM" , "N", 4, 0})
AADD(aStru,{ "GERADO" , "C", 1, 0})
cArqTrab := CriaTrab(aStru, .T.)
USE &cArqTrab ALIAS TRB NEW


/*DbSelectArea("SA1")
DbSetOrder(1)
DbGotop()

While !Eof() .AND. nCounter <= 10
	IF  SA1->A1_EMAIL1 <> ""	  
			AADD( aDados, {SA1->A1_COD,SA1->A1_NOME,SA1->A1_EMAIL1,SA1->A1_EMAIL2,SA1->A1_EMAIL3,SA1->A1_EMAIL4,SA1->A1_EMAIL5,SA1->A1_EMAIL6,SA1->A1_EMAIL7,SA1->A1_EMAIL8,} )       //CODIGO,LOJA,NOME,ESTADO
			Alert("Cliente OK !")
			nCounter++
	Endif
DbSkip()
Enddo
*/
Return(aDados)
