#Include "Protheus.ch"
#Include "Parmtype.ch"
#Include "FWMVCDEF.CH"
#Include 'RestFul.CH'
#include "Fileio.ch"
#INCLUDE "AP5MAIL.CH"


User Function JOB001(aDados)
	Default aDados:={"01","01"}
	If Select("SX3")==0
		RpcSetEnv(aDados[1],aDados[2])
		CONOUT("Iniciando abertura de Empresa ----> [JOB001]: Empresa-"+"01"+" Filial-"+"01")
	EndIf	
	U_JOB001UPD()
	
	RpcClearEnv()
Return


User Function JOB001UPD()
	Local aAreaAtu  := GetArea()
	Local aAreaSE1  := SE1->(GetArea())
	Local aAreaSEE  := SEE->(GetArea())
	Local cFilSEE   := FwXFilial("SEE")
	Local cAliasQry := GetNextAlias()
	Local sServer   := GetMv("MV_XFTPBOL",,"conciliacao.grupogreencard.com.br")
	Local sUser     := GetMv("MV_XUSERFTP",,"totvs")
	Local sPassword := GetMv("MV_XSENFTP",,"18sG!PqoB#;[R}M&S,|EbV")
	Local sRemotePath := GetMv("MV_XPSTFTP",,"/totvs/DEV/")
	Local sArqPdf
	Local nStatus
	Local cError
	Local aInfo
	Local aRet
	Local cDestino   := GetMv("GR_EMLBOL",,"usuario@email.com.br")
    Local lSendMail  := GetMv("GR_SENDEML",,.F.)
	Local cDiaHora   := DtoC(Date()) + ' - ' + Time()
	Local nSE1Count  := 0
	Local aMailDet   := {}
	Local bSE1Mail   := {|| "Prefixo/Num./Parcela: " + SE1->(E1_PREFIXO + " " + E1_NUM + " " + E1_PARCELA) + " " + cSE1Msg }
	Local cSE1Msg    := ""

	CONOUT("Iniciando Consulta p/ envio ao FTP----> [JOB001UPD]: ")

	BeginSql Alias cAliasQry
		Select SE1.R_E_C_N_O_ RECSE1, SE1.E1_FILIAL
		From %Table:SE1% SE1
		Where SE1.E1_PREFIXO Between ' ' And 'zzzz'
		And SE1.E1_NUM     Between ' ' And 'zzzz'
		And SE1.E1_PARCELA Between ' ' And 'zzzz'
		And SE1.E1_CLIENTE Between ' ' And 'zzzz'
		And SE1.E1_LOJA    Between ' ' And 'zzzz'
		And SE1.E1_XBOLFTP=' '
		And SE1.E1_NUMBOR<>' '
		And SE1.%NotDel%
		ORDER BY SE1.E1_FILIAL, SE1.E1_NUM
	EndSql

	SEE->(DbSetOrder(1))// EE_FILIAL+EE_CODIGO+EE_AGENCIA+EE_CONTA+EE_SUBCTA
	Do While (cAliasQry)->(!Eof())
		SE1->(DbGoTo((cAliasQry)->RECSE1))

		cSubCta:=""
		If SEE->(DbSeek(cFilSEE+ SE1->(E1_PORTADO+E1_AGEDEP+E1_CONTA) ))
			// Aadd(aRet, "Protestar dia " + cValtoChar(SE1->E1_VENCREA+VAL(SEE->EE_DIASPRT))+"." )
			cSubCta:=SEE->EE_SUBCTA
		EndIf
		
		
		cSvFilAnt := cFilAnt
		
		cFilAnt := (cAliasQry)->E1_FILIAL

		aRet:=SE1->(U_GRN00002(E1_PREFIXO, E1_PREFIXO, E1_NUM, E1_NUM, E1_PARCELA, E1_PARCELA, E1_TIPO, E1_TIPO, E1_EMISSAO, E1_EMISSAO, E1_PORTADO, E1_AGEDEP, E1_CONTA, cSubCta, .T., .F., E1_PEDIDO, E1_VENCREA))
		
		cFilAnt := cSvFilAnt
		
		If Empty(aRet)
			(cAliasQry)->(DbSkip())
			Loop
		EndIf

		nSE1Count++

		sFileName   := aRet[1]
		aInfo:=Separa(sFileName,"\")
		If Empty(aInfo)
			aInfo:=Separa(sFileName,"/")
		EndIf
		sArqPdf 	:= Atail(aInfo)
		cError      := ""
		cSE1Msg     := ""
		nStatus     := SFTPUpld1( sFileName, sRemotePath+sArqPdf, sServer, sUser, sPassword , @cError )

		SE1->(RecLock("SE1",.F.))
		If nStatus==0
			SE1->E1_XBOLFTP  := Dtoc(MsDate())+"-"+Time()
			SE1->E1_XERROFT := ""

			cSE1Msg := "Enviado em: " + SE1->E1_XBOLFTP
		Else
			SE1->E1_XERROFT := IIf(Empty(cError),"Erro indeterminado("+AllTrim(Str(nStatus))+")",cError )

			cSE1Msg := "Erro ao enviar: " + SE1->E1_XERROFT
		EndIf
		
		aAdd(aMailDet,Eval(bSE1Mail))

		SE1->(MsUnLock())
		Ferase(sFileName)

		(cAliasQry)->(DbSkip())
	EndDo

	If lSendMail
        cAssunto := "Geração de Boletos"
        cTexto   := "Processo de geração de boletos finalizado." + CRLF
        cTexto   += "Data/Hora de Início: " + cDiaHora + CRLF
		cTexto   += "Data/Hora de Término: " + DtoC(Date()) + " - " + Time() + CRLF
        cTexto   += Varinfo( "Detalhes do processo:", aMailDet, , .F. )

        //Envia o e-mail
        u_xSendMail(cDestino,cAssunto,cTexto,,.T.)
    EndIf

	CONOUT("Fim do processo envio ao FTP----> [JOB001UPD]: ")

	RestArea(aAreaSEE)
	RestArea(aAreaSE1)
	RestArea(aAreaAtu)

Return
