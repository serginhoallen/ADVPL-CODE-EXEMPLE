user function tstmsg
   // teste messenger cfe https://tdn.totvs.com/pages/releaseview.action?pageId=271662413
   //MV_RELAUTHLogicoServidor de e-mail necessita de Autenticação?
   //MV_EMCONTACaracterIndica qual conta utilizada para envio de e-mails automáticos pelo sistema.
  // private lfmailsrv:=getmv("MV_RELSERV")  //CaracterNome do servidor de envio de e-mail utilizado nos relatórios
   //private lfmailfro:=getmv("MV_RELACNT")  //CaracterConta a ser utilizada no envio de e-mail para os relatórios
  // private lfmailpsw:=getmv("MV_RELPSW")   //CaracterSenha da conta de e-mail para envio de relatórios
  // private lfmaildst:="machado@leef.com.br; assis@leef.com.br"
   leefmail("TESTE HIAB -> "+dtoc(date())+" "+TIME())
   alert("tentativa de email finalizada")
return .t.  
static function LeefMail(wpMensagem)
   // envia email de eventos para leef
   //Local lfmailsrv:="smtp.gmail.com"
   //Local lfmailfro:="leefremetente@gmail.com"
   //Local lfmailpsw:="23.368.068/0001-23"
   
  Local lfmailsrv:= "smtp.gmail.com"
  Local lfmailfro:= "brumelhaus.denise@gmail.com"
  Local lfmailpsw:= "tjupupufibsoigas""
  local lfmaildst:="machado@leef.com.br; assis@leef.com.br;jp@leef.com.br"
   
   
   
   
   Local lfmailass:="Log = "+sm0->M0_NOMECOM
   local lfi      :=0
   local lfprocnam:=""
   Local lfServer
   Local lfRet
   Local lfMensag
   local pMensagem :=wpMensagem
   conout('[LEEFLOG]  '+DTOC(DATE())+' '+TIME()+REPLICATE('*',60))
   
   
   Alert(lfmailsrv + chr(13)+chr(10)+;
   		 lfmailfro + chr(13)+chr(10)+;
   		 lfmailpsw + chr(13)+chr(10);
   )
   if empty(lfmaildst)
      conout('[LEEFLOG] LF_LOGEM VAZIO')
      return .t.
   endif
   conout('[LEEFLOG]'+lfmaildst)
   if empty(pMensagem)
      pMensagem:="<hmtl>"
      for lfi:=1 to 30
         lfprocnam:=procname(lfi)+" ("+str(procline(lfi),6,0)+")"
         if empty(lfprocnam)
            exit
         endif
         pMensagem:=pMensagem+"<br>"+lfProcNam
      next
      pMensagem:=pMensagem+"</html>"
   endif
   lfMailTxt:=pMensagem
   lfServer := tMailManager():New()
   lfServer:SetUseTLS( .T. )
   lfServer:SetUseSSL( .F. )
   lfRet := lfServer:Init( "", lfmailsrv, lfmailfro, lfmailpsw,0,587 )
   if lfRet != 0
      cMsg := "Falha na inicialização do servidor SMTP : " + lfServer:GetErrorString( lfRet )
      alert( cMsg )
      conout('[LEEFLOG]'+CMSG)
      return 0
   endif
   lfRet := lfServer:SetSMTPTimeout( 60 )
   if lfRet != 0
      cMsg := "Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout )
      alert( cMsg )
      conout('[LEEFLOG]'+CMSG)
   endif
   lfRet := lfServer:SMTPConnect()
   if lfRet <> 0
      cMsg := "Falha ao conectar no Servidor SMTP: " + lfServer:GetErrorString( lfRet )
      alert( cMsg )
      conout('[LEEFLOG]'+CMSG)
      return 0
   endif
   lfRet := lfServer:SmtpAuth( lfmailfro, lfmailpsw )
   if lfRet <> 0
      cMsg := "Falha ao autenticar no servidor SMTP : " + lfServer:GetErrorString( lfRet )
      alert( cMsg )
      conout('[LEEFLOG]'+CMSG)
      lfServer:SMTPDisconnect()
      return 0
   endif
   lfMensag := TMailMessage():New()
   lfMensag:Clear()
   lfMensag:cDate    := cValToChar( Date() )
   lfMensag:cFrom    := lfmailfro
   lfMensag:cTo      := lfmaildst
   lfMensag:cSubject := lfmailass
   lfMensag:cBody    := lfmailtxt
   lfRet :=lfMensag:Send( lfServer )
   if lfRet <> 0
      cMsg := "Falha ao enviar a mensagem : " + lfServer:GetErrorString( lfRet )
      alert( cMsg )
      conout('[LEEFLOG]'+CMSG)
   else
      msginfo(p5ds, "Email Enviado !")
   endif
   lfRet := lfServer:SMTPDisconnect()
   if lfRet <> 0
      cMsg := "Falha ao disconectar do servidor SMTP: " + lfServer:GetErrorString( lfRet )
      alert( cMsg )
      conout('[LEEFLOG]'+CMSG)
   endif
Return 0