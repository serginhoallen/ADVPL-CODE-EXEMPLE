#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

#DEFINE DIRDOC AllTrim(GetMV("MV_DIRDOC")) + IIf(Substr(AllTrim(GetMV("MV_DIRDOC")), Len(AllTrim(GetMV("MV_DIRDOC"))), 1) == "\", "CO", "\CO")

/*/{Protheus.doc} LMBBCNF
    Realiza o envio de Notas em PDF contidas no Banco de Conhecimento
    de Pedidos de Compras
@type function
@version 1.0
@author Leonardo Magalhães Barbosa 
@since 06/09/2022
/*/
User Function LMBBCNF(aParam)
	
    Local aAttachments := {}
    Local aInfos   := {}
    Local lSendOk   := .F.
    Local nX := 0
    Local cTo := ""
    Local cSubject := ""
    Local cBody := "Segue anexo NF's"

    Default aParam := {'01','01'}
	
    RPCSetType(3)  // Nao utilizar licenca

    PREPARE ENVIRONMENT EMPRESA aParam[1] FILIAL aParam[2] FUNNAME FunName() TABLES 'SC7','SM0'

    //Begin Transaction

        cTo := GetMv("MV_XEMAILC",,"nfe.comfica@taxdocs-inbound.avalarabrasil.com.br;Financeiro@comfica.com.br")
        aAttachments := getAttachments()
        
        If Len(aAttachments) > 0
            aInfos := getInfos(aAttachments)

            For nX := 1 To Len(aInfos)
                
                cSubject := "[Nota fiscal] - Pedido de Compra: " + aInfos[nX][1] + " - Fornecedor: " + aInfos[nX][2] + " via banco de conhecimento" 

                lSendOk := xSendMail(cTo, cSubject, cBody, aInfos[nX][3], .T., .T.)

                If lSendOk 
                    flagACB(aInfos[nX][4])
                EndIf

                Sleep(5000)

            Next nX

        EndIf

    //End Transaction

    RESET ENVIRONMENT
	
Return Nil


/*/{Protheus.doc} getAttachments
description
@type function
@version  
@author PC
@since 06/09/2022
@return variant, return_description
/*/
Static Function getAttachments()

    Local cAliasQry	:= ""
	Local cFile		:= ""
    Local aArqAnexo := {}
    Local cExt      := ""
    Local cDataCorte := DToS(SuperGetMv("ZZ_DTCBCNF", .F., Date()))
		
    cAliasQry := GetNextAlias()

    BeginSQL Alias cAliasQry		
        SELECT      
        DISTINCT    ACB_OBJETO
        FROM        %Table:SC7% SC7
        JOIN        %Table:AC9% AC9
        ON          AC9_FILIAL = %xFilial:AC9%
                    AND AC9_FILENT = C7_FILIAL
                    AND AC9_ENTIDA = %Exp:"SC7"%
                    AND AC9_CODENT = C7_FILIAL+C7_NUM+C7_ITEM
                    AND AC9.%NotDel%
        JOIN        %Table:ACB% ACB
        ON          ACB_FILIAL = %xFilial:ACB%
                    AND ACB_CODOBJ = AC9_CODOBJ 
                    AND ACB.%NotDel%
        WHERE       C7_EMISSAO >= %Exp:cDataCorte%
                    AND ACB_XENVML <> 'S'
                    AND SC7.%NotDel%
    EndSQL

    While !(cAliasQry)->(Eof())
        
        cFile := DIRDOC + cEmpAnt +"\SHARED\"+ AllTrim((cAliasQry)->ACB_OBJETO) 
        
        If File(cFile)
            SplitPath(cFile, /*@cDrive*/, /*@cDir*/, /*@cNome*/, @cExt)
            If AllTrim(Upper(cExt)) == ".PDF"
                aAdd(aArqAnexo, cFile)
            EndIf
            cExt := ""
        EndIf
        
        (cAliasQry)->(DbSkip())
        
    EndDo

    (cAliasQry)->(DbCloseArea())

Return aArqAnexo


/*/{Protheus.doc} xSendMail
Função para disparo do e-mail utilizando TMailMessage e tMailManager com opção de múltiplos anexos
@author Atilio
@since 26/05/2017
@version 1.0
@type function
@param cPara, characters, Destinatário que irá receber o e-Mail
@param cAssunto, characters, Assunto do e-Mail
@param cCorpo, characters, Corpo do e-Mail (com suporte à html)
@param aAnexos, array, Anexos que estarão no e-mail (devem estar na mesma pasta da protheus data)
@param lMostraLog, logical, Define se será mostrado mensagem de log ao usuário (uma tela de aviso)
@param lUsaTLS, logical, Define se irá utilizar o protocolo criptográfico TLS
@return lRet, Retorna se houve falha ou não no disparo do e-Mail
@example Exemplos:
-----
1 - Mensagem Simples de envio
u_xSendMail("teste@servidor.com.br", "Teste", "Teste TMailMessage - Protheus", , .T.)
-----
2 - Mensagem com anexos (devem estar dentro da Protheus Data)
aAnexos := {}
aAdd(aAnexos, "\pasta\arquivo1.pdf")
aAdd(aAnexos, "\pasta\arquivo2.pdf")
aAdd(aAnexos, "\pasta\arquivo3.pdf")
u_xSendMail("teste@servidor.com.br", "Teste", "Teste TMailMessage com anexos - Protheus", aAnexos)
u_xSendMail("informatica@patral.com.br", "Teste", "Teste TMailMessage", , .T.)
@obs Deve-se configurar os parâmetros:
* MV_RELACNT - Conta de login do e-Mail    - Ex.: email@servidor.com.br
* MV_RELPSW  - Senha de login do e-Mail    - Ex.: senha
* MV_RELSERV - Servidor SMTP do e-Mail     - Ex.: smtp.servidor.com.br:587
* MV_RELTIME - TimeOut do e-Mail           - Ex.: 120
/*/
Static Function xSendMail(cPara, cAssunto, cCorpo, aAnexos, lMostraLog, lUsaTLS)
    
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
        oMsg:cBCC     := SuperGetMv("ZZ_BCCOEML", .F., "leonardo.magalhaes@conectaerp.com.br")
        oMsg:cSubject := cAssunto
        oMsg:cBody    := cCorpo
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


/*/{Protheus.doc} getInfos
description Funcao que retorna informacoes de Numero Pedido, Fornecedor, Anexo e RECNO da ACB para flag
@type function
@version  1.0
@author leonardo.magalhaes
@since 06/09/2022
@param aAttachments, array, Array com anexos a serem avaliados
@return aInfos, Informações dos anexos
/*/
Static Function getInfos(aAttachments)

    Local cAliasQry	:= ""
    Local aInfos    := {}
    Local nX        := 0
    Local cNumPed   := ""
    Local cFile     := ""
    Local cNome     := ""
    Local cExt      := ""

    For nX := 1 To Len(aAttachments)

        cFile := aAttachments[nX]

        If File(cFile)
            SplitPath(cFile, /*@cDrive*/, /*@cDir*/, @cNome, @cExt)
        EndIf

        cArqAnexo := cNome + cExt

        cAliasQry := GetNextAlias()

        BeginSQL Alias cAliasQry		
            SELECT      ACB.R_E_C_N_O_ ACBRECNO,
                        SC7.C7_NUM NUMPED,
                        A2_NOME NOMFOR
            FROM        %Table:SC7% SC7
            JOIN        %Table:SA2% SA2
            ON          A2_FILIAL = %xFilial:SA2%
                        AND A2_COD = C7_FORNECE 
                        AND SA2.%NotDel%
            JOIN        %Table:AC9% AC9
            ON          AC9_FILIAL = %xFilial:AC9%
                        AND AC9_FILENT = C7_FILIAL
                        AND AC9_ENTIDA = %Exp:"SC7"%
                        AND AC9_CODENT = C7_FILIAL+C7_NUM+C7_ITEM
                        AND AC9.%NotDel%
            JOIN        %Table:ACB% ACB
            ON          ACB_FILIAL = %xFilial:ACB%
                        AND ACB_CODOBJ = AC9_CODOBJ 
                        AND ACB.%NotDel%
            WHERE       ACB_OBJETO = %Exp:cArqAnexo%
                        AND ACB_XENVML <> 'S'
                        AND SC7.%NotDel%
            ORDER
            BY          NUMPED
        EndSQL

        While !(cAliasQry)->(Eof())
            //aAdd(aInfos, {(cAliasQry)->ACBRECNO, (cAliasQry)->NUMPED, AllTrim((cAliasQry)->NOMFOR), aAttachments[nX]}})
            If cNumPed <> (cAliasQry)->NUMPED
                cNumPed := (cAliasQry)->NUMPED
                aAdd(aInfos, {(cAliasQry)->NUMPED, AllTrim((cAliasQry)->NOMFOR), {aAttachments[nX]}, {(cAliasQry)->ACBRECNO}})
            Else
                aAdd(aInfos[Len(aInfos)][3], aAttachments[nX])
                aAdd(aInfos[Len(aInfos)][4], (cAliasQry)->ACBRECNO)
            EndIf
            (cAliasQry)->(DbSkip())
        EndDo

        (cAliasQry)->(DbCloseArea())

    Next nX

Return aInfos


/*/{Protheus.doc} flagACB
description
@type function
@version  
@author PC
@since 06/09/2022
@param aRecnosACB, array, param_description
@return variant, return_description
/*/
Static Function flagACB(aRecnosACB)

    Local nX := 0

    For nX := 1 To Len(aRecnosACB)
        cUpd := " UPDATE " + RetSQLName("ACB")
        cUpd += " SET   ACB_XENVML = 'S'" 
        cUpd += " WHERE R_E_C_N_O_ = " + cValToChar(aRecnosACB[nX])
    Next nX

    If TCSqlExec(cUpd) < 0
        FWLogMsg("WARN", /*cTransactionId*/, "[LMBBCNF]", /*cCategory*/, /*cStep*/, /*cMsgId*/, "TCSQLError(): " + TCSQLError(), /*nMensure*/, /*nElapseTime*/, /*aMessage*/)
    EndIf

Return
