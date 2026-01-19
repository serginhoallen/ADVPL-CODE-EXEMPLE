#include "protheus.ch"
#include "ap5mail.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMAILSCH   บAutor  ณPro-UPPER LTDA.     บ Data ณ  08/11/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Envio de DANFE por e-mail                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SCHALTER Ltda.                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USER Function MAILSCH(cFilePath,cFileName,cCliente,cNumNota,cSerieNF,cTransp,lch42010)

	Local cAnexos		:= ""
	Local cEndDanfe		:= ""
	Local cDestino		:= "\DANFES\"
	Local cExtensao		:= ".pdf"
	Local lOk			:= .T.
	Local cServer		:= 	GETMV("MV_RELSERV")
	Local cAccount		:= 	GETMV("MV_RELACNT")
	Local cPassword		:= 	GETMV("MV_RELPSW")
	Local cDiretorio	:= ""
	Local cFrom			:= GETMV("MV_RELFROM")
	Local cTo			:= GETMV("MV_EMDANFE")
	Local cMailEst		:= ""
	Local CC			:= ""
	Local cCC			:= "josuev@proupper.com.br"
	Local cSubject		:= "EMISSAO DE NF " + ALLTRIM(cNumNota) + " / " + ALLTRIM(cSerieNF) + " - " + dToc(dDatabase)
	Local cBody			:= OEMTOANSI("EMISSAO DE NF") + CRLF
	Local lAuth			:= Getmv("MV_RELAUTH")
	Local lResult		:= .F.
	Local c_BCC         := "josuev@proupper.com.br"

	cBody	+= "<BR>"
	cBody	+= OEMTOANSI("Em anexo DANFE referente a Nota Fiscal <B>") + ALLTRIM(cNumNota) + " / " + ALLTRIM(cSerieNF)+ "</B><BR>"
	cBody	+= OEMTOANSI("emitida para o Cliente / Fornecedor <B>") + OEMTOANSI(cCliente) + "</B>.<BR><BR>"
	cBody	+=OEMTOANSI("Usuario: ") + AllTrim(SubStr(cUsuario,7,15)) + " - " + AllTrim(SM0->M0_NOME) + OEMTOANSI(" - FATURAMENTO (MAILSCH)")

	cEndDanfe := ALLTRIM(cFilePath)+ALLTRIM(cFileName)+".pdf"
     if lch42010
         c_BCC += ";homologacao@schalter.com.br"
     endif
	CpyT2S(cEndDanfe,cDestino)

	CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lResult	

		lResult := MailAuth( cAccount,cPassword )

		SEND MAIL FROM cFrom TO cTo BCC c_BCC ;
		SUBJECT cSubject ;
	    BODY	cBody ;
	    ATTACHMENT cDestino + ALLTRIM(cFileName) + ".pdf"

		If !lResult
			GET MAIL ERROR cError
			MsgInfo( cError, OemToAnsi( "Nao foi possivel enviar o email, erro de Conexao. Avisar T.I." ) )
		EndIf

	DISCONNECT SMTP SERVER

Return()