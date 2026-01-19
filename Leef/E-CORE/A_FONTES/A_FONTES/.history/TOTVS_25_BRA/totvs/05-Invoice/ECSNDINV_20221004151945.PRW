#Include "Protheus.ch"
#Include "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#include 'FWPrintSetup.ch'
#INCLUDE "RPTDEF.CH"
#include 'parmtype.ch'
#include "tbiconn.ch"
#INCLUDE "RPTDEF.CH"

/*
Area -> (D2_CLVL/C6_CLVL/Z3_CLVL)
Category -> (D2_EC09CR/C6_EC09CR/Z3_EC09DB)

1 Em anexo precisa ir o PDF da Nota, porém é preciso que o sistema pergunte qual o tipo de invoice, se vai ser "License", "Atlassian Service" ou "Other Services", pois a mensagem no inicio do e-mail " Find attached the invoice regarding Atlassian License/Services" o final vai ser "Atlassian Licenses, "Atlassian Services" e "e-Core services";
2 Outro ponto sobre o anexo, o sistema precisa perguntar junto de qual o tipo de invoice, precisa perguntar qual o modelo de invoice será enviado, modelo 1, modelo 2 ou modelo 3;
3 Se possivel, ter como escolher qual será o título do email, pois alguns clientes nos pedem um título especifico no e-mail;
4 Endereço de envio dos email, acredito que vamos pegar dos campos A1_EMAIL + E1_MAILCOB;
5 Se possivel, deixar como padrão que os email serão enviados com cópia da billing@e-core.com e comercial@e-core.com;

Claro, segue respostas:
1- Pergunte qual o tipo de invoice, se vai ser "License", "Atlassian Service" ou "OtherServices"   seria os modelos modelo 1, modelo 2 ou modelo 3.
 Ok, mas de onde irá gerar o e-mail ? do faturamento ?
A questão do modelo 1, modelo 2 ou modelo 3 invoice, o sistema vai perguntar pro usuário qual ele deseja usar, conforme Ponto importante n° 2 informado na abertura do chamado. 
Esta pergunta se é uma invoice de "License", "Atlassian Service" ou "Other Services" é apenas para ajustar o corpo do e-mail. Se preferir, podemos definir um cadastro de DE/PARA de acordo com a area (D2_CLVL/C6_CLVL/Z3_CLVL) ou da Category (D2_EC09CR/C6_EC09CR/Z3_EC09DB) que for usada no faturamento. (Ponto importante é que naõ é comum, mas pode acontecer de ter 1 Invoice com mais de 1 area ou category, dai não sei como colocar isto na lógica do programa).
A ideia é enviar o email a partir da rotina de Invoices (

2 -  pois a mensagem no inicio do e-mail " Find attached the invoice regarding Atlassian License/Services" o final vai ser "Atlassian Licenses, "Atlassian Services" e "e-Core services"
Estas mensagens já estãio funcionando hoje ? 
Hoje a gente envia emails padrões, mas é tudo feito na mão no gmail. Não tem um envio via Protheus

3- Se possivel, ter como escolher qual será o título do email, pois alguns clientes nos pedem um título especifico no e-mail;
 Sim é possível, mas tem que criar um campo no Cadastro dos Clientes 
Ok, pode ser. Teria como na tela do Protheus, ter um parametro "Título de email padrão"?  se tive sim, segue o normal, se não, dai o usuário preencheria na tela, na hora

4 - Endereço de envio dos email, acredito que vamos pegar dos campos A1_EMAIL + E1_MAILCOB;
 Sim, como é na Carta de Cobrança
Ok,

5- Se possivel, deixar como padrão que os email serão enviados com cópia da billing@e-core.com e comercial@e-core.com;
     Sim é possível.
Ok,
*/



User Function ECSNDI(cEmail ,aAnexo,lInterno,cInvoice,cCliente)
	Local cHTML := ''
	Local cAviso:="E-mail(s) inválido(s) " + CRLF + cEmail + CRLF + "Corrija e reenvie"
	Local cAtencao:="e-Mail inválido"
	Local aRet:={}
	If __LANGUAGE=='PORTUGUESE'
		cAviso:="E-mail(s) inválido(s) " + CRLF + cEmail + CRLF + "Corrija e reenvie"
		cAtencao:="e-Mail inválido"
	Else
		cAviso:="Invalid email(s) "+ CRLF + cEmail + CRLF +"Correct and resend"
		cAtencao:="Invalid e-Mail"
	Endif
    /* Testar os Email */
	if ',' $ cEmail
		cEmail:=strtran(cEmail,',',';')
	endif
	aRet:=VldMail(cEmail)
	if !(aRet[1])
		MsgAlert(cAviso + CRLF + aRet[2], cAtencao)
		Return
	endif
	cHTML:=U_InvMBody(lInterno)
	Processa( {|| U_LFSNDNF(cEmail ,aAnexo ,cHTML,cInvoice,cCliente) }, "Waiting...", "Sending Invoice ... ",.F.)
Return

User Function LFSNDNF(cEmail ,aAnexo,cHTML,cInvoice,cCliente)
	Local lRet      := .F.
	local cAssunto := ''
	//Local lPosJAX 	:= ( SF2->(FieldPos('F2_LFXML')) != 0)   // Campo customizado Caracter Tam 1
	if (FWIsInCallStack("U_ECOR030"))
		cAssunto:= "e-Core - Invoice " + cInvoice + " - "  + cCliente
	elseif (FWIsInCallStack("U_ECOR040") )
		cAssunto:= "e-Core - Invoice " + cInvoice + " - "  + cCliente
	elseif (FWIsInCallStack("U_ECOR050") )
		cAssunto:= "e-Core - Invoice " + cInvoice + " - "  + cCliente
	endif
	if len(aAnexo) >0
		lRet:= U_SLMAIL(cEmail ,aAnexo,cHTML,,cAssunto,'billing@e-core.com')
		/*
		if lRet
			if lPosJAX
				RecLock("SF2")
				SF2->F2_LFXML := "S"
				MsUnlock()
			endif
		endif
		*/
	endif
Return(lRet)

static function VldMail(cEmail)
	Local lOk:=.t.
	local nKK:=1
	Local cMailEr := ''
	aLstMail := StrTokArr( cEmail, ";" )
	for nKK:=1 to len(aLstMail)
		if !(isEmail(aLstMail[nKK]))
			cMailEr+= aLstMail[nKK] + CRLF
			lOk:=.f.
		endif
	Next nKK
return({lOk,cMailEr})
