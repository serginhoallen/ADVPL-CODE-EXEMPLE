#Include "Protheus.ch"
 
User Function Resumo(cEmails, aInfoRotina, cDataVen, cNomeArq)
    
      Local aEmails := StrToKarr2(cEmails, ';')
      Local cAssunto := 'Resumo de reembolso_' + cDataVen
      Local cCorpo := 'Arquivo Excel com o resumo da rotina de pagamento autom·tica de reembolso.'
      Local nI := 0
      Local nTotal := 0
      Local nQtd := 0
      Local aStyles := {1}
      Local oExcel
      Local cArquivo := '\system\Reembolso_' + cNomeArq + '_' + FWTimeStamp() + '.xls'

      //Criando o objeto que ir· gerar o conte˙do do Excel
      oExcel := FWMsExcelEx():New()
      oExcel:AddworkSheet("Resumo CNAB")
      oExcel:AddTable("Resumo CNAB","Reembolso " + cDataVen)

      //Criando Colunas
      oExcel:AddColumn("Resumo CNAB", "Reembolso " + cDataVen,"BANCO"       ,2,1,.F.)
      oExcel:AddColumn("Resumo CNAB", "Reembolso " + cDataVen,"BORDER‘"     ,2,2,.F.)
      oExcel:AddColumn("Resumo CNAB", "Reembolso " + cDataVen,"VALOR"       ,2,3,.F.)
      oExcel:AddColumn("Resumo CNAB", "Reembolso " + cDataVen,"TOTAL BANCOS",2,3,.F.)
      oExcel:AddColumn("Resumo CNAB", "Reembolso " + cDataVen,"QUANTIDADE"  ,2,1,.F.)
      
      oExcel:SetCelBold(.T.)
      oExcel:SetCelBgColor('#7B933F')
      oExcel:SetLineBgColor('#FFFFFF')

      //Criando as Linhas
      For nI := 1 to Len(aInfoRotina)
         if nI == 1
            oExcel:AddRow("Resumo CNAB", "Reembolso " + cDataVen,{AllTrim(aInfoRotina[nI][1]),aInfoRotina[nI][2],aInfoRotina[nI][3],'',aInfoRotina[nI][4]}, aStyles)
         elseif aInfoRotina[nI][1] == aInfoRotina[nI-1][1]
            oExcel:AddRow("Resumo CNAB", "Reembolso " + cDataVen,{AllTrim(aInfoRotina[nI][1]) + '-OUTROS',aInfoRotina[nI][2],aInfoRotina[nI][3],aInfoRotina[nI][3] + aInfoRotina[nI-1][3],aInfoRotina[nI][4]}, aStyles)
         else 
            oExcel:AddRow("Resumo CNAB", "Reembolso " + cDataVen,{AllTrim(aInfoRotina[nI][1]),aInfoRotina[nI][2],aInfoRotina[nI][3],'',aInfoRotina[nI][4]}, aStyles)
         endif 
         nTotal += aInfoRotina[nI][3]
         nQtd += aInfoRotina[nI][4]
      Next nI
      
      oExcel:AddRow("Resumo CNAB", "Reembolso " + cDataVen,{,,,,}, aStyles)
      oExcel:AddRow("Resumo CNAB", "Reembolso " + cDataVen,{,,nTotal,,nQtd}, aStyles)

      oExcel:SetTitleSizeFont(14)
      oExcel:SetTitleBold(.T.)
      oExcel:SetTitleFrColor('#FFFFFF')
      oExcel:SetTitleBgColor('#79983D')

      oExcel:SetHeaderSizeFont(12)
      oExcel:SetHeaderBold(.T.)
      oExcel:SetBgColorHeader('#CBDCA1')
      oExcel:SetFrColorHeader('#000000')

      oExcel:SetLineFrColor('#000000')

      //Ativando o arquivo e gerando o xml
      oExcel:Activate()
      oExcel:GetXMLFile(cArquivo)
      oExcel:DeActivate()
           
      For nI := 1 to Len(aEmails)
         U_zzEnvMail(aEmails[nI], cAssunto, cCorpo, cArquivo, .F., .F.)
      next nI

      if Ferase(cArquivo) <> -1
         ConOut('Arquivo excel apagado')
      else 
         ConOut('Erro ao apagar arquivo excel')
      endif  
Return

// Envia e-mail com anexo
User Function zzEnvMail(pPara, pAssunto, pCorpo, pAnexos, pMostraLog, pUsaTLS)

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
   Local cServer      := Iif(':' $ cSrvFull, SubStr(cSrvFull, 1, At(':', cSrvFull)-1), cSrvFull)
   Local nPort        := Iif(':' $ cSrvFull, Val(SubStr(cSrvFull, At(':', cSrvFull)+1, Len(cSrvFull))), 587)
   Local nTimeOut     := GetMV("MV_RELTIME")
   Local cLog         := ""
   Local aAnexos      := {}
 
   cPara      := Alltrim(pPara)
   cAssunto   := Alltrim(pAssunto)
   cCorpo     := pCorpo
   lMostraLog := pMostraLog
   lUsaTLS    := pUsaTLS

   aadd(aAnexos,pAnexos) 

   //Se tiver em branco o destinat√°rio, o assunto ou o corpo do email
   If Empty(cPara) .Or. Empty(cAssunto) .Or. Empty(cCorpo)
      cLog += "001 - Destinatario, Assunto ou Corpo do e-Mail vazio(s)!" + CRLF
      lRet := .F.
   EndIf
 
   If lRet
      //Cria a nova mensagem
      oMsg := TMailMessage():New()
      oMsg:Clear()
 
      //Define os atributos da mensagem
      oMsg:cFrom    := cFrom
      oMsg:cTo      := cPara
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
 
       // Cria servidor para disparo do e-Mail
       oSrv := tMailManager():New()
 
       // Define se ir√° utilizar o TLS
       If lUsaTLS
          oSrv:SetUseTLS(.T.)
       EndIf
 
       // Inicializa conex√£o
       nRet := oSrv:Init("", cServer, cUser, cPass, 0, nPort)
       If nRet != 0
          cLog += "004 - Nao foi possivel inicializar o servidor SMTP: " + oSrv:GetErrorString(nRet) + CRLF
          lRet := .F.
       EndIf
 
       If lRet
          // Define o time out
          nRet := oSrv:SetSMTPTimeout(nTimeOut)
          If nRet != 0
             cLog += "005 - Nao foi possivel definir o TimeOut '"+cValToChar(nTimeOut)+"'" + CRLF
          EndIf
 
          // Conecta no servidor
          nRet := oSrv:SMTPConnect()
          If nRet <> 0
             cLog += "006 - Nao foi possivel conectar no servidor SMTP: " + oSrv:GetErrorString(nRet) + CRLF
             lRet := .F.
          EndIf
 
          If lRet
             //Realiza a autentica√ß√£o do usu√°rio e senha
             nRet := oSrv:SmtpAuth(cFrom, cPass)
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
 
             // Disconecta do servidor
             nRet := oSrv:SMTPDisconnect()
             If nRet <> 0
                cLog += "009 - Nao foi possivel disconectar do servidor SMTP: " + oSrv:GetErrorString(nRet) + CRLF
             EndIf
          EndIf
       EndIf
    EndIf
 
    // Se tiver log de avisos/erros
    If !Empty(cLog)
       cLog := "zEnvMail - " + dToC(Date()) + " " + Time() + CRLF + ;
               "Funcao - " + FunName() + CRLF + CRLF +;
               "Existem mensagens de aviso: "+ CRLF +;
                cLog
       ConOut(cLog)
 
       // Se for para mostrar o log visualmente e for processo com interface com o usu√°rio, mostra uma mensagem na tela
       If lMostraLog .And. ! IsBlind()
          Aviso("Log", cLog, {"Ok"}, 2)
       EndIf
    EndIf
 
    RestArea(aArea)

Return lRet

