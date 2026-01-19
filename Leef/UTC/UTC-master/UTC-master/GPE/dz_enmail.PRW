#INCLUDE "PROTHEUS.CH"
#include "rwmake.ch"
#include "ap5mail.ch"
#include "colors.ch"
#include "topconn.ch"

/************************************************************************************************************

pText : Descrição do corpo da mensagem
pTit  : Assunto
pTo   : e-mail destinatario
pCC   : CC
pBC   : CCO
vaArq : Array contendo o caminho dos arquivos, os mesmos devem estar abaixo da raiz ap_data
exemplo
AADD(_aArq  ,"\sadig\faturam.txt")                                                                                                              p
AADD(_aArq  ,"\arq02.txt")
**********************************************************************************************/
user Function dz_enmail(pText,pTit,pTo,pCC,pBC,vaArq,_cFrom)
LOcal i
_xFim     := chr(13)+chr(10)
pCC  := ""
pBC  := ""


lOk         := .F.
cAccount    := Alltrim(GetMV("MV_RELACNT"))//'fiscal@reflorestadoresunidos.com.br' //colocado este e-mail para viabilizar o envio de e-mail pelo sistema, ja que com a troca realizada dia 07/03 o sistema nao estava suportando a nova configuracao
cPassword   := Alltrim(GetMV("MV_RELPSW"))
cServer     := getmv("MV_RELSERV") 
cCC         := pCC
cTo         := pTo
cBC         := pBC
cFrom       := _cFrom
cAssunto    := pTit
cMensagem   := pText
cMensagem       += " <P>"
cMensagem       += " <P>"
cMensagem       += " <P>"
cMensagem       += " <P>"
cMensagem       += "E-mail gerado pelo sistema de forma automatica. Não responda o mesmo" + chr (13) + chr (10)
//Cria 10 variaves que vao receber o caminho dos arquivos,
//gambiara pois o comando ATTACHMENT não aceitou macro do tipo ATTACHMENT &(listadearquivos)
for i:= 1 to 10
	private &("cAttach"+Alltrim(str(i)))  := " "
next

nItens := len(vaArq)
if len(vaArq) > 10
	msginfo("O sistema detectou a tentativa de envio de " + transform(len(vaArq),"@E 99") + " arquivos." + _xFim +;
	"Por questoes de segurança o sistema vai encaminhar apenas 10 arquivos","Atencao !!! ")
	nItens := 10
endif
for i:= 1 to nItens
	&('cAttach'+Alltrim(str(i))) := vaArq[i]
next

Connect Smtp Server cServer Account cAccount Password cPassword Result lOk
//MAILAUTh(cAccount,cPassword) //caso servidor de email requer autenticação utilizar esta função   

If lOk
	If ! MailAuth(cAccount,cPassword)
		Get Mail Error cErrorMsg
		Help("",1,"AVG0001056",,"Error: "+cErrorMsg,2,0)
		Disconnect Smtp Server Result lOk
		if !lOk
			Get Mail Error cErrorMsg
			Help("",1,"AVG0001056",,"Error: "+cErrorMsg,2,0)
		endif
		Return ( .f. )
	EndIf
	
	SEND MAIL FROM cFrom TO cTo CC cCC BCC cBC SUBJECT cAssunto;
	BODY cMensagem;
	ATTACHMENT cAttach1,cAttach2,cAttach3,cAttach4,cAttach5,cAttach6,cAttach7,cAttach8,cAttach9,cAttach10;
	RESULT lOk
	
	If ! lOk .AND. lVldDest //lVldDest VALIDO O EMAIL DE DESTINO, EX: ROTINA AUTOMATICA DE BOLETOS - NAOTEM@CONPASUL.COM.BR
		Get Mail Error cErrorMsg
		Help("",1,"AVG0001056",,"Error: "+cErrorMsg,2,0)
	EndIf
Else
    msgalert("bah entrei aqui")
	Get Mail Error cErrorMsg
	Help("",1,"AVG0001057",,"Error: "+cErrorMsg,2,0)
EndIf
Disconnect Smtp Server
Return
