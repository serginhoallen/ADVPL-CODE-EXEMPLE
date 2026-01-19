//{IX} ================================================================================
//{IX} 000010 = user function LFMail(p4rm,p5ds,p5cc,p5bc, p6ti, p7cp, p8at)
//{IX} ================================================================================
#include "TOTVS.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

user function LFMail(p4rm,p5ds,p5cc,p5bc, p6ti, p7cp, p8at)
   // Parametros: 
   // remetente   =array ou string
   // destinatario=array ou string
   // copia       =array ou string
   // copiaoculta =array ou string
   // assunto     =string
   // corpo       =string (preferencia html)
   // anexo       =array ou string
   // Leef - Paulo Machado
   Local lRet   := .f.
   local p3sv   := ALLTRIM(GetMv("MV_RELSERV"))
   local p1ct   := ALLTRIM(GetMv("MV_RELACNT"))
   local p2ps   := ALLTRIM(GetMv("MV_RELPSW"))
   local lstfrom:= ""
   local lstdest:= ""
   local lstccop:= ""
   local lstccoc:= ""
   local cAnexo := ""
   local lst_i  := 0
   local ap8at  := {}
   local p8     := 0
   Default p5cc := ""
   Default p5bc := ""
   Default p8at := ""
   //---------------------------------------------
   //remetente/FROM
   if valtype(p4rm)=="A"
      if len(p4rm)>0
         lstfrom:=p4rm[1]
         for lst_i:=2 to len(p4rm)
            lstfrom:=lstfrom+";"+p4rm[lst_i]
         next
      endif
   else
      lstfrom:=p4rm
   endif
   //destinatario/TO
   if valtype(p5ds)=="A"
      if len(p5ds)>0
         lstdest:=p5ds[1]
         for lst_i:=2 to len(p5ds)
            lstdest:=lstdest+";"+p5ds[lst_i]
         next
      endif
   else
      lstdest:=p5ds
   endif
   //copia/CC
   if valtype(p5cc)=="A"
      if len(p5cc)>0
         lstccop:=p5cc[1]
         for lst_i:=2 to len(p5cc)
            lstccop:=lstccop+";"+p5cc[lst_i]
         next
      endif
   else
      lstccop:=p5cc
   endif
   //copia oculta/CCo
   if valtype(p5bc)=="A"
      if len(p5bc)>0
         lstccoc:=p5bc[1]
         for lst_i:=2 to len(p5bc)
            lstccoc:=lstccoc+";"+p5bc[lst_i]
         next
      endif
   else
      lstccoc:=p5bc
   endif
   //anexo
   if !existdir("\BOLETOS")
      makedir("\BOLETOS")
   endif
   if valtype(p8at)=="A"
      ap8at:=p8at
   else
      if !empty(p8at)
         aadd(ap8at,p8at)
      endif
   endif
   if len(ap8at)>0

      for p8:=1 to len(ap8at)
         cAnexo:=alltrim(ap8at[p8])
         CpyT2S(cAnexo,"\BOLETOS" , .T. )
         ap8at[p8]:=+alltrim(substr(ap8at[p8], rat("\", ap8at[p8])+1,50))
      next
   endif
   // --------------------------------------------
   p3sv:=strtran(p3sv,":587","")  //nao pode ter porta no nome do server.
   // --------------------------------------------
   oServer:=tMailManager():New()
   oServer:SetUseTLS( .T. )
   oServer:SetUseSSL( .F. )
   xRet    := oServer:Init( "", p3sv, p1ct, p2ps,0,587 )
   if xRet != 0
      cMsg := "v.100321-Falha na inicializacao do servidor SMTP : " + oServer:GetErrorString( xRet )
      alert( cMsg )
      return
   endif
   xRet := oServer:SetSMTPTimeout( 60 )
   if xRet != 0
      cMsg := "v.100321-Tempo para ajuste do protocolo expirou em " + cValToChar( nTimeout )
      alert( cMsg )
   endif
   xRet := oServer:SMTPConnect()
   if xRet <> 0
      cMsg := "v.100321-Falha ao conectar no Servidor SMTP: " + oServer:GetErrorString( xRet )
      alert( cMsg )
      return
   endif
   xRet := oServer:SmtpAuth( p1ct, p2ps )
   if xRet <> 0
      cMsg := "v.100321-Falha ao autenticar no servidor SMTP : " + oServer:GetErrorString( xRet )
      alert( cMsg )
      oServer:SMTPDisconnect()
      return
   endif
   //
   oMessage := TMailMessage():New()
   oMessage:Clear()
   oMessage:cDate    := cValToChar( Date() )
   oMessage:cFrom    := lstfrom
   oMessage:cTo      := lstdest
   oMessage:cCC      := lstccop
   oMessage:cBCC     := lstccoc   // todo replyto
   oMessage:cSubject := p6ti
   oMessage:cBody    := p7cp
   if len(ap8at)>0
      for p8:=1 to len(ap8at)
         cAnexo:="\BOLETOS\"+ap8at[p8]
         xRet := oMessage:AttachFile( cAnexo )
         if xRet < 0
            cMsg := "v.100321-Falha ao anexar arquivo :" + cAnexo
            alert( cMsg )
            oServer:SMTPDisconnect()
            return
         endif
      next
   endif
   xRet :=oMessage:Send( oServer )
   if xRet <> 0
      cMsg := "v.100321-Falha ao enviar a mensagem : " + oServer:GetErrorString( xRet )
     alert( cMsg )
   else
      //msginfo(lstdest, "Email Enviado !")
      lRet:= .T.
   endif
   if !empty(cAnexo)
      if file(cAnexo)
         ferase(cAnexo)
      endif
   endif
   xRet := oServer:SMTPDisconnect()
   if xRet <> 0
      cMsg := "v.100321-Falha ao disconectar do servidor SMTP: " + oServer:GetErrorString( xRet )
     alert( cMsg )
   endif
Return lRet
//****************************************************
