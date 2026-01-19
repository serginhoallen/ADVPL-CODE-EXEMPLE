//Bibliotecas
#Include "Protheus.ch"
 
/*/{Protheus.doc} zEnvMail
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
    u_zEnvMail("teste@servidor.com.br", "Teste", "Teste TMailMessage - Protheus", , .T.)
 
    u_zEnvMail("haraldhans@gmail.com", "teste envio email", "Bom Dia Harald", , .T.)
  
    -----
    2 - Mensagem com anexos (devem estar dentro da Protheus Data)
    aAnexos := {}
    aAdd(aAnexos, "\pasta\arquivo1.pdf")
    aAdd(aAnexos, "\pasta\arquivo2.pdf")
    aAdd(aAnexos, "\pasta\arquivo3.pdf")
    u_zEnvMail("teste@servidor.com.br", "Teste", "Teste TMailMessage com anexos - Protheus", aAnexos)
 
@obs Deve-se configurar os parâmetros:
    * MV_RELACNT - Conta de login do e-Mail    - Ex.: email@servidor.com.br
    * MV_RELPSW  - Senha de login do e-Mail    - Ex.: senha
    * MV_RELSERV - Servidor SMTP do e-Mail     - Ex.: smtp.servidor.com.br:587
    * MV_RELTIME - TimeOut do e-Mail           - Ex.: 120
/*/

User Function zEnvMail() 

   Local cPara	     := Space(250)
   Local cAssunto    := Space(250)
   Local cMensagem   := ""
	
   Local lMostraErro := .F.
   Local lUSATLS     := .F.

   Local oCheckBox1
   Local oCheckBox2

   Local oGet1
   Local oGet2
   Local oMemo1

   Private cAnexos   := ""
   Private cArquivo1 :=	""
   Private cCaminho1 := ""    
   Private oMemo2   

   Private oDlg

   DEFINE MSDIALOG oDlg TITLE "Envio de Email com ou sem Anexo" FROM C(178),C(181) TO C(490),C(967) PIXEL

   @ C(005),C(005) Say "Para"            Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(028),C(005) Say "Assunto"         Size C(023),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(050),C(005) Say "Mensagem(Corpo)" Size C(062),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	   
   @ C(015),C(005) MsGet oGet1  Var cPara          Size C(187),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(037),C(005) MsGet oGet2  Var cAssunto       Size C(187),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(060),C(005) GET   oMemo1 Var cMensagem MEMO Size C(187),C(073) PIXEL OF oDlg
   @ C(015),C(199) GET   oMemo2 Var cAnexos   MEMO Size C(189),C(117) PIXEL OF oDlg

   @ C(138),C(005) CheckBox oCheckBox1 Var lMostraErro Prompt "Mostrar Log de Erro" Size C(060),C(008) PIXEL OF oDlg
   @ C(138),C(073) CheckBox oCheckBox2 Var lUSATLS     Prompt "Usar TLS"            Size C(048),C(008) PIXEL OF oDlg

   @ C(002),C(199) Button "Anexar" Size C(037),C(010) PIXEL OF oDlg ACTION (fSelecFile(@cArquivo1,@cCaminho1))
   @ C(136),C(309) Button "Enviar" Size C(037),C(012) PIXEL OF oDlg ACTION( U_zzEnvMail(cPara, cAssunto, cMensagem, cAnexos, lMostraErro, lUSATLS) )
   @ C(136),C(351) Button "Voltar" Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() ) 

   ACTIVATE MSDIALOG oDlg CENTERED 

Return(.T.)

// Função que abre janela para permitir usuário selecionar o arquivo a ser anexado ao envio do email
Static Function fSelecFile(cArquivo,cCaminho)

	Local cTipoArq := "Arquivo (*.*)        | *.* | "
    Local nI       := 0

	cCaminho		:= cGetFile(cTipoArq,"Escolha o caminho do Arquivo")
	
	For nI := Len(cCaminho) TO 1 Step -1
		If SubStr(cCaminho,nI,1) == "\"
	   	   cArquivo :=	SubsTr(cCaminho,nI+1,Len(cCaminho))
		   Exit
		EndIf
	Next nI

    cAnexos := cAnexos + Alltrim(cCaminho) + "|" + Chr(13) + CHR(10)

Return

//Static Function zzEnvMail(pPara, pAssunto, pCorpo, pAnexos, pMostraLog, pUsaTLS)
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
   Local nContar      := 0

   //Default cPara      := ""
   //Default cAssunto   := ""
   //Default cCorpo     := ""
   //Default aAnexos    := {}
   //Default lMostraLog := .F.
   //Default lUsaTLS    := .F.
 
   cPara      := Alltrim(pPara)
   cAssunto   := Alltrim(pAssunto)
   cCorpo     := pCorpo
   lMostraLog := pMostraLog
   lUsaTLS    := pUsaTLS

   If !Empty(Alltrim(pAnexos))
      aAnexos := {}
      For nContar = 1 to U_P_OCCURS(pAnexos, "|", 1)
          aAdd(aAnexos, Alltrim(U_P_CORTA(strtran(strtran(pAnexos, CHR(10), ""), CHR(13), ""), "|", nContar)))
      Next nContar
   Endif   

   //Se tiver em branco o destinatário, o assunto ou o corpo do email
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
 
       // Define se irá utilizar o TLS
       If lUsaTLS
          oSrv:SetUseTLS(.T.)
       EndIf
 
       // Inicializa conexão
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
             //Realiza a autenticação do usuário e senha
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
 
       // Se for para mostrar o log visualmente e for processo com interface com o usuário, mostra uma mensagem na tela
       If lMostraLog .And. ! IsBlind()
          Aviso("Log", cLog, {"Ok"}, 2)
       EndIf
    EndIf
 
    RestArea(aArea)

Return lRet
