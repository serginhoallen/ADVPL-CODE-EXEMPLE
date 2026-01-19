#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "AP5MAIL.CH"     


User Function LMBEnvMail(cEMails, cAssunto, cMensagem, cAnexo, cCC)
Return xSendMail(cEMails, cAssunto, cMensagem, cAnexo,.T.,.T., cCC)

Static Function xSendMail(cPara, cAssunto, cCorpo, aAnexos, lMostraLog, lUsaTLS, cCC)
    
    Local aArea        := GetArea()
    Local nAtual       := 0
    Local lRet         := .T.
    Local oMsg         := Nil
    Local oSrv         := Nil
    Local nRet         := 0
    Local cFrom        := Alltrim(GetMV("MV_RELACNT"))
    Local cUser        := SubStr(cFrom, 1, At('@', cFrom)-1)
    Local cPass        := Alltrim(GetMV("MV_RELPSW"))
    Local cSrvFull     := Alltrim(GetMV("MV_RELSERV"))
    Local cServer      := ""
    Local nPort        := 0
    Local nTimeOut     := GetMV("MV_RELTIME")
    Local cLog         := ""
    Local cContaAuth   := ""
    Local cPassAuth    := ""
    Local cProcessos   := ""

	Local cCCOC        := SuperGetMv("LMB_CCOCUL", .F., "") // Determina os e-mails que receberão cópia oculta
    
    Default cPara      := ""
    Default cAssunto   := ""
    Default cCorpo     := ""
    Default aAnexos    := {}
    Default lMostraLog := .F.
    Default lUsaTLS    := .T.

    //Se tiver em branco o destinatário, o assunto ou o corpo do email
    If Empty(cPara) .Or. Empty(cAssunto) .Or. Empty(cCorpo)
        cLog += "001 - Destinatario, Assunto ou Corpo do e-Mail vazio(s)!" + CRLF
        lRet := .F.
    EndIf
    
    If lRet
        cContaAuth := cFrom
        cPassAuth  := cPass
        cServer      := Iif(':' $ cSrvFull, SubStr(cSrvFull, 1, At(':', cSrvFull)-1), cSrvFull)
        nPort        := Iif(':' $ cSrvFull, Val(SubStr(cSrvFull, At(':', cSrvFull)+1, Len(cSrvFull))), 587)
        //Cria a nova mensagem
        oMsg := TMailMessage():New()
        oMsg:Clear()
        //Define os atributos da mensagem
        //oMsg:cDate    := cValToChar(Date())
        oMsg:cFrom    := cFrom
        oMsg:cTo      := cPara
        oMsg:cSubject := cAssunto
        oMsg:cBody    := cCorpo
		oMsg:cCC	  := cCC
        If !Empty(cCCOC)
		    oMsg:cBCC	  := cCCOC
        EndIf
        //Percorre os anexos
        For nAtual := 1 To Len(aAnexos)
            //Se o arquivo existir
            If File(aAnexos[nAtual])
                //Anexa o arquivo na mensagem de e-Mail
                nRet := oMsg:AttachFile(aAnexos[nAtual])
                If nRet < 0
                    cLog += "002 - Nao foi possivel anexar o arquivo '"+aAnexos[nAtual]+"'!" + CRLF
                EndIf
                //Senao, acrescenta no log
            Else
                cLog += "003 - Arquivo '"+aAnexos[nAtual]+"' nao encontrado!" + CRLF
            EndIf
        Next
        //Cria servidor para disparo do e-Mail
        oSrv := tMailManager():New()
        //Define se irá utilizar o TLS
        If lUsaTLS
            oSrv:SetUseTLS(.T.)
        EndIf
        //Inicializa conexão
        nRet := oSrv:Init("", cServer, cUser, cPass, 0, nPort)
        If nRet != 0
            cLog += "004 - Nao foi possivel inicializar o servidor SMTP: " + oSrv:GetErrorString(nRet) + CRLF
            lRet := .F.
        EndIf
        If lRet
            //Define o time out
            nRet := oSrv:SetSMTPTimeout(nTimeOut)
            If nRet != 0
                cLog += "005 - Nao foi possivel definir o TimeOut '"+cValToChar(nTimeOut)+"'" + CRLF
            EndIf
            //Conecta no servidor
            nRet := oSrv:SMTPConnect()
            If nRet <> 0
                cLog += "006 - Nao foi possivel conectar no servidor SMTP: " + oSrv:GetErrorString(nRet) + CRLF
                lRet := .F.
            EndIf
            If lRet
                //Realiza a autenticação do usuário e senha
                nRet := oSrv:SmtpAuth(cContaAuth, cPassAuth)
                If nRet <> 0
                    cLog += "007 - Nao foi possivel autenticar no servidor SMTP: " + oSrv:GetErrorString(nRet) + CRLF
                    lRet := .F.
                EndIf
                If lRet
                    //Envia a mensagem
                    nRet := oMsg:Send(oSrv)
                    If nRet <> 0
                        cLog += "008 - Nao foi possivel enviar a mensagem: " + oSrv:GetErrorString(nRet) + CRLF
                        lRet := .F.
                    EndIf
                EndIf
                //Disconecta do servidor
                nRet := oSrv:SMTPDisconnect()
                If nRet <> 0
                    cLog += "009 - Nao foi possivel disconectar do servidor SMTP: " + oSrv:GetErrorString(nRet) + CRLF
                EndIf
            EndIf
        EndIf
    EndIf
    //Se tiver log de avisos/erros
    If !Empty(cLog)
        cLog := "+======================= zEnvMail =======================+" + CRLF + ;
            "zEnvMail  - "+dToC(Date())+ " " + Time() + CRLF + ;
            "Funcao    - " + FunName() + CRLF + ;
            "Processos - " + cProcessos + CRLF + ;
            "Para      - " + cPara + CRLF + ;
            "Assunto   - " + cAssunto + CRLF + ;
            "Corpo     - " + cCorpo + CRLF + ;
            "Existem mensagens de aviso: "+ CRLF +;
            cLog + CRLF +;
            "+======================= zEnvMail =======================+"
        FWLogMsg("WARN", /*cTransactionId*/, "LMBBCNF", /*cCategory*/, /*cStep*/, /*cMsgId*/, cLog, /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
        //Se for para mostrar o log visualmente e for processo com interface com o usuário, mostra uma mensagem na tela
        If lMostraLog .And. ! IsBlind()
            Aviso("Log", cLog, {"Ok"}, 2)
        EndIf
    EndIf
    RestArea(aArea)

Return lRet
