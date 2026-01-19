#Include "rwmake.ch"
#Include "protheus.ch"
#Include "Ap5mail.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma       ³LIB_MAIL  ºAutor  ³ Adilson Silva      º Data ³ 06/07/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.          ³ Funcoes para Controle de Envio de Emails.                  º±±
±±º               ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º fSomaDia      ³ Funcao para Somar Dias a Uma Data.                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fEnvMail ºAutor  ³ Adilson Silva      º Data ³ 19/04/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para Envio de Emails.                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function fEnvMail( cSubject, cMensagem, cEMail, aFiles, lText )

Local lEnvioOK    := .F.         // Variavel que verifica se foi conectado OK
Local cMailCta1   := GETMV( "MV_EMCONTA",,"" )
Local cMailCta2   := GETMV( "MV_RELACNT",,"" )
Local cMailServer := GETMV( "MV_RELSERV",,"" )
Local cMailSenha  := GETMV( "MV_EMSENHA",,"" )
Local lMailAuth   := GETMV( "MV_RELAUTH",,.F. )
Local lSSL        := GETMV( "MV_RELSSL",,.F. )
Local lTLS        := GETMV( "MV_RELTLS",,.F. )
Local cMailConta  := ""
Local lAutentic   := .T.
Local lResult
Local cMailAuth

If !lMailAuth
   lResult := .T.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia email                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMailServer) .And. !Empty(cMailCta1)
   // Processa Com Autenticação do MV_EMCONTA
   cMailConta := cMailCta1
   If lSSL .And. lTLS
      CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk TLS SSL
   ElseIf lSSL
      CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk SSL
   ElseIf lTLS
      CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk TLS
   Else
      CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk
   EndIf
   
   //-- Faz autenticacao no servidor
   If lOk .And. lMailAuth
      lAutentic  := MailAuth(cMailConta, cMailSenha)
      If !lAutentic
         If ( nAt := At("@", cMailConta) ) > 0
            cMailAuth := Substr(cMailConta, 1, nAt - 1)
            lAutentic := MailAuth(cMailAuth, cMailSenha)
         EndIf
      EndIf
   EndIf

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Envia o email                                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lOk .And. lAutentic
      If ( MailSend( cMailConta, {cEmail}, {}, {}, cSubject, cMensagem, aFiles, lText ))
         lEnvioOK := .T.
      EndIf
   EndIf
   MailSmtpOff()

   // Processa Com Autenticação do MV_RELACNT
   If !lEnvioOK .And. !Empty(cMailCta2)
      cMailConta := cMailCta2
      If lSSL .And. lTLS
         CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk TLS SSL
      ElseIf lSSL
         CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk SSL
      ElseIf lTLS
         CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk TLS
      Else
         CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk
      EndIf
      
      //-- Faz autenticacao no servidor
      If lOk .And. lMailAuth
         lAutentic  := MailAuth(cMailConta, cMailSenha)
         If !lAutentic
            If ( nAt := At("@", cMailConta) ) > 0
               cMailAuth := Substr(cMailConta, 1, nAt - 1)
               lAutentic := MailAuth(cMailAuth, cMailSenha)
            EndIf
         EndIf
      EndIf

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Envia o email                                                ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If lOk .And. lAutentic
         If ( MailSend( cMailConta, {cEmail}, {}, {}, cSubject, cMensagem, aFiles, lText ))
            lEnvioOK := .T.
         EndIf
      EndIf
      MailSmtpOff()
   EndIf
EndIf

Return( lEnvioOK )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fAsrMail ºAutor  ³Adilson Silva       º Data ³ 06/07/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Envia e-mails de com os logs                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function fAsrMail( cAnexo, cTo, cMensag )

Local cServer    := GetMV( "MV_RELSERV" )
Local cAccount   := GetMV( "MV_RELACNT" )
Local cFrom      := GetMV( "MV_RELACNT" )
Local cEmailTo   := Alltrim( cTo )
Local cAssunto   := "Email enviado pelo Protheus"
Local cPassword  := GetMV( "MV_RELPSW" )  //GETMV( "MV_EMSENHA" )
Local cAttach    := AllTrim( cAnexo )
Local cMensagem  := cMensag
Local lConectou  := .F.
Local lEnviado   := .F.
Local lDisconect := .F.
Local nAt         //, cError

If Len(Alltrim( cServer )) > 0 .And. Len(Alltrim( cAccount )) > 0 .And. Len(Alltrim( cEMailTo )) > 0
   CONNECT SMTP SERVER cServer ACCOUNT cAccount PASSWORD cPassword RESULT lConectou

   If lConectou .And. GetMv( "MV_RELAUTH" )
      lConectou := MailAuth(cAccount,cPassword)
      If !lConectou
         nAt       := At("@",cAccount)
         cUser     := If(nAt>0,SubStr(cAccount,1,nAt-1),cAccount)
         lConectou := MailAuth(cUser, cPassword)
      EndIf
   EndIf
   
   If lConectou
      SEND MAIL FROM cFrom TO cEmailTo SUBJECT cAssunto BODY cMensagem ATTACHMENT cAttach RESULT lEnviado
   
      // Tratamento de Erros
      //If !lEnviado
      //   GET MAIL ERROR cError
      //   Aviso( "ATENCAO","Erro no Envio do Email " + cError,{"Continuar"} )
      //EndIf

      DISCONNECT SMTP SERVER Result lDisconect
   Else
      // Tratamento de Erros
      //GET MAIL ERROR cError
      //Aviso( "ATENCAO","Nao Conectou ao Servidor de Email " + cError,{"Continuar"} )
   EndIf
EndIf

// Exemplo da Chamada da Funcao
//Processa( {||U_fAsrMail(_cArquivo,cTo,cMensag)},"Processamento - CDP","Aguarde, Enviando Log do Processamento...")

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GpeMail      ³ Autor ³ R.H. Natie       ³ Data ³ 12/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia emails                                              |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gpeMail(cSubject,cMensagem,cEMail)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ cSubject  - Assunto                                       ³±±
±±³          ³ cMensagem - Corpo do E-mail                               ³±±
±±³          ³ cEMail     - Conta que recebera o eMail                   ³±±
±±³          ³ aFiles     -                                              ³±±
±±³          ³ lMensagem  - Define se exibe aviso de erro de Autenticação³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function fGpeMail(cSubject,cMensagem,cEMail,aFiles,lMensagem)

Local lEnvioOK    := .F.   // Variavel que verifica se foi conectado OK
Local lMailAuth   := SuperGetMv("MV_RELAUTH",,.F.)
Local cMailServer := SuperGetMv("MV_RELSERV",, "")
Local cMailConta  := SuperGetMV("MV_RELACNT",, "")
Local cMailSenha  := SuperGetMV("MV_RELPSW" ,, "")
Local lUseSSL     := SuperGetMV("MV_RELSSL" ,,.F.)
Local lUseTLS     := SuperGetMV("MV_RELTLS" ,,.F.)
Local oMail       := NIL
Local nErro       := 0
Local nArqErro    := 0
Local cMsgErro    := ""
Local cUsuario    := SubStr(cMailConta,1,At("@",cMailConta)-1)
Local cFrom       := SuperGetMV("MV_RELFROM",,"" )
Local oMessage    := NIL
Local nPort       := 0
Local nAt         := 0
Local cServer     := ""
Local nX          := 0
Local lErroFile       := .F.

DEFAULT aFiles    := {}
DEFAULT lMensagem := .T.

//Em servidores linux, é necessário que os arquivos estejam em caracteres minusculos
If GetSrvInfo()[2] == "Linux"
    For nX := 1 to len(aFiles)
        aFiles[nx] := Lower(aFiles[nX]) 
   Next nX
EndIf 

If Empty(cFrom)
   If At("@",cMailConta) > 0
      cFrom := cMailConta
   Else
      MsgAlert( OemToAnsi( "STR0024" ) )
      Return Nil
   EndIf
EndIf

If (!Empty(cMailServer)) .AND. (!Empty(cMailConta)) .AND. (!Empty(cMailSenha))
      
   oMail := TMailManager():New()
   oMail:SetUseSSL(lUseSSL)
   oMail:SetUseTLS(lUseTLS)
   nAt   :=  At(':' , cMailServer)
      
   // Para autenticacao, a porta deve ser enviada como parametro[nSmtpPort] na chamada do método oMail:Init().
   // A documentacao de TMailManager pode ser consultada por aqui : http://tdn.totvs.com/x/moJXBQ
   If ( nAt > 0 )
      cServer := SubStr(cMailServer , 1 , (nAt - 1) )
      nPort   := Val(AllTrim(SubStr(cMailServer , (nAt + 1) , Len(cMailServer) )) )
   Else
      cServer := cMailServer
   EndIf
      
   oMail:Init("", cServer, cMailConta, cMailSenha , 0 , nPort) 
      
   nErro := oMail:SMTPConnect()
      
   If ( nErro == 0 )

      If lMailAuth

         // try with account and pass
         nErro := oMail:SMTPAuth(cMailConta, cMailSenha)
         If nErro != 0
            // try with user and pass
            nErro := oMail:SMTPAuth(cUsuario, cMailSenha)
            If nErro != 0
                If lMensagem
                  Aviso(OemToAnsi("Atencao"),OemToAnsi("Falha na conexão com servidor de e-mail") + CHR(13) + oMail:GetErrorString(nErro) ,{"Ok"})
               EndIf
               Return Nil
            EndIf
         EndIf
      Endif
      
      oMessage := TMailMessage():New()
      
      //Limpa o objeto
      oMessage:Clear()
      
      //Popula com os dados de envio
      oMessage:cFrom    := cFrom
      oMessage:cTo      := cEmail
      oMessage:cCc      := ""
      oMessage:cBcc     := ""
      oMessage:cSubject := cSubject
      oMessage:cBody    := cMensagem
      
      For nX :=1 to Len(aFiles)
         nArqErro := oMessage:AttachFile( aFiles[nX] )
         
         If (nArqErro < 0)
            Aviso(OemToAnsi("ATENÇÃO") + OemToAnsi(" STR0023"),"Falha no envio do e-mail. Erro retornado: " + CHR(13) + cMsgErro,{"OK"})
            lErroFile   := .T.
            Exit
         EndIf
      Next     
      
      If !lErroFile
         //Envia o e-mail
         nErro := oMessage:Send( oMail )
         
         If !(nErro == 0)
            cMsgErro := oMail:GetErrorString(nErro)
            Aviso(OemToAnsi("ATENÇÃO ") + OemToAnsi("STR0023"),"Falha no envio do e-mail. Erro retornado: " + CHR(13) + cMsgErro,{"OK"})
         Else
            lEnvioOk := .T.
         EndIf
      EndIf

      //Desconecta do servidor
      oMail:SmtpDisconnect()
      
   Else
      
      cMsgErro := oMail:GetErrorString(nErro)
      Aviso(OemToAnsi("Atencao"),OemToAnsi("Falha na conexão com servidor de e-mail") + CHR(13) + cMsgErro ,{"Ok"})
      
   EndIf
      
Else

   If ( Empty(cMailServer) )
      Help(" ",1,"SEMSMTP")   //"O Servidor de SMTP nao foi configurado !!!" ,"Atencao"
   EndIf

   If ( Empty(cMailConta) )
      Help(" ",1,"SEMCONTA")  //"A Conta do email nao foi configurado !!!" ,"Atencao"
   EndIf
      
   If Empty(cMailSenha)
      Help(" ",1,"SEMSENHA")  //"A Senha do email nao foi configurado !!!" ,"Atencao"
   EndIf
      
EndIf

Return( lEnvioOK )
