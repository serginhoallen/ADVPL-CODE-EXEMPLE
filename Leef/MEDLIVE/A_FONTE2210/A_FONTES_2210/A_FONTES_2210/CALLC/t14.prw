//{IX} ================================================================================
//{IX} 000024 = User Function t14  // Tela 14 - Enviar por email  (E)
//{IX} 000061 = static function MontaEm(lc,lve,lvi,cc,cve,cvi,cOut)  // prepara envio do email
//{IX} 000083 = Static Function envEm(pAnexo)
//{IX} 000184 = Static Function fImprime(pMail)// Imprime cotação
//{IX} 000262 = Static Function fImpCabec( oPrinter )///  Imprime cabeçalho
//{IX} 000306 = Static Function fImpRoda( oPrinter, nLinhaAtu, lUltima, nTotal ) //Imprime rodapé
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "TBICONN.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "ap5mail.ch"
#DEFINE IMP_DISCO 1
#DEFINE IMP_SPOOL 2
#DEFINE IMP_EMAIL 3
#DEFINE IMP_EXCEL 4
#DEFINE IMP_HTML  5
#DEFINE IMP_PDF   6
User Function t14  // Tela 14 - Enviar por email  (E)
   // Leef Tecnologia - Paulo Machado - Dezembro/2018
   // -----------------------------------------------
   Private cEEmlOut    := Space(100)
   Private lEEmlCli    := .F.
   Private lEEmlExt    := .F.
   Private lEEmlInt    := .F.
   Private cEEmlCli    := ""
   Private cEEmlExt    := ""
   Private cEEmlInt    := ""
   SetPrvt("oEDlg1","oEGrp1","oESay1","oESay2","oESay3","oESay4","oeToCli","oeToExt","oeToInt","oEGet1","oEBtn1","oEBtn2")
   // contato cliente
   if o5CBOX3:nAt>0
      cEEmlCli := lower(alltrim(posicione("SU5",1,filSU5+aContatC[o5CBOX3:nAt],"U5_EMAIL")))
   endif
   // vendedor interno
   cEEmlInt    := lower(alltrim(posicione("SA3",1,filSA3+aViCod[o5CBVInt:nAt],"A3_EMAIL")))
   // vendedor externo
   if o5CBVExt:nAt>0
      cEEmlExt := lower(alltrim(posicione("SA3",1,filSA3+aVeCod[o5CBVExt:nAt],"A3_EMAIL")))
   endif
   //
   oEDlg1      := MSDialog():New( 092,232,374,909,"TELA T14 - Enviar Por Emai-02/02/23",,,.F.,,,,,,.T.,,,.T. )
   oEGrp1      := TGroup():New( 004,004,112,328,"Destinatários",oEDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oESay1      := TSay():New( 016,012,{||"Contato/Comprador/Cliente"},oEGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,090,008)
   oESay2      := TSay():New( 040,012,{||"Vendedor Externo"},oEGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,090,008)
   oESay3      := TSay():New( 064,012,{||"Vendedor Interno"},oEGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,090,008)
   oESay4      := TSay():New( 088,012,{||"Outros"},oEGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,090,008)
   oeToCli     := TCheckBox():New( 024,012,cEEmlCli,{|u| If(PCount()>0,lEEmlCli:=u,lEEmlCli)},oEGrp1,300,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oeToExt     := TCheckBox():New( 048,012,cEEmlExt,{|u| If(PCount()>0,lEEmlExt:=u,lEEmlExt)},oEGrp1,300,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oeToInt     := TCheckBox():New( 072,012,cEEmlInt,{|u| If(PCount()>0,lEEmlInt:=u,lEEmlInt)},oEGrp1,300,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oEGet1      := TGet():New( 096,012,{|u| If(PCount()>0,cEEmlOut:=u,cEEmlOut)},oEGrp1,308,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cEEmlOut",,)
   oEBtn1      := TButton():New( 116,100,"ENVIA"  ,oEDlg1,{||MontaEm(lEEmlCli,lEEmlExt,lEEmlInt,cEEmlCli,cEEmlExt,cEEmlInt,cEEmlOut)},037,012,,,,.T.,,"",,,,.F. )
   oEBtn2      := TButton():New( 116,176,"Cancela",oEDlg1,{||oEDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oEDlg1:Activate(,,,.T.)
Return
//************************************
static function MontaEm(lc,lve,lvi,cc,cve,cvi,cOut)  // prepara envio do email
   Local cTodosEm := ''
   If lc //cliente
      cTodosEm += cc + ';'
   EndIf
   If lve //vend ext
      cTodosEm += cve + ';'
   EndIf
   If lvi //vend Int
      cTodosEm += cvi + ';'
   endIf
   //outros
   cTodosEm += alltrim(cOut)
   If alltrim(cTodosEm) == ''
      msginfo('Nenhum email selecionado','ATENÇÃO')
   Else
      msginfo(cTodosEm,'DESTINATARIO(S)')
      alert("Esta rotina não está disponivel")
   EndIf
   oEDlg1:End()
return
//************************************
Static Function envEm(pAnexo)
   Local cMsg       := ""
   Local cBcc       := ""
   Local cSubject   := ''
   Local cTextoEmail:= ''
   Local cTo        := cTodosEm
   Local cServer    := ALLTRIM(GETMV("MV_RELSERV"))    // smtplw.com.br:587
   Local cAccount   := ALLTRIM(GETMV("MV_RELACNT"))    // medilar-idc
   Local cFrom      := ALLTRIM(GETMV("MV_RELAUSR"))    // erp@medlive.com.br
   Local cPassword  := ALLTRIM(GETMV("MV_RELPSW"))     // KOzVDrMK9677
   Local cUser      := ""
   Local cPass      := ""
   Local xRet
   Local oServer
   Local oMessage
   Private LMSGERROR
   // só é possivel anexar o que estiver no servidor,
   CpyT2S(PANEXO+".pdf","\ACOTACAO\" , .T. )
   PANEXO:="\ACOTACAO\"+C5CODIGO+".PDF"
   //
   cServer:=strtran(cServer,":587","")
   cUser  :=cAccount
   cPass  :=cPassword
   //
   oServer := tMailManager():New()
   oServer:SetUseTLS( .T. )
   xRet    := oServer:Init( "", cServer, cAccount, cPassword, 0, 587 )
   if xRet != 0
      cMsg := "Falha na inicialização do servidor SMTP : " + oServer:GetErrorString( xRet )
      alert( cMsg )
      return
   endif
   xRet := oServer:SetSMTPTimeout( 60 )
   if xRet != 0
      cMsg := "Tempo para ajuste do protocolo  " + cProtocol + " expirou em " + cValToChar( nTimeout )
      alert( cMsg )
   endif
   xRet := oServer:SMTPConnect()
   if xRet <> 0
      cMsg := "Falha ao conectar no Servidor SMTP: " + oServer:GetErrorString( xRet )
      alert( cMsg )
      return
   endif
   xRet := oServer:SmtpAuth( cUser, cPass )
   if xRet <> 0
      cMsg := "Falha ao autenticar no servidor SMTP : " + oServer:GetErrorString( xRet )
      alert( cMsg )
      oServer:SMTPDisconnect()
      return
   endif
   //
   cBcc        := ""
   cSubject    := "Cotação " + c5Codigo + " MEDILAR"
   cTextoEmail := "<html>Prezado(a) Cliente,"+ CRLF+ CRLF
   cTextoEmail += " <br>"
   cTextoEmail += "Estamos encaminhando a cotação número " +c5Codigo+ " em anexo " + CRLF
   cTextoEmail += " <br>"
   cTextoEmail += "<table>"
   //cTextoEmail += " <tr><td rowspan="4"><img src='"+..?..+"' border="0" align="top"></td></tr>"
   cTextoEmail += " <tr><td>Atenciosamente</td></tr>"
   cTextoEmail += " <br>"
   cTextoEmail += " <tr><td>"+posicione("SA3",1,xFilial("SA3")+ aViCod[o5CBVInt:nAt],"A3_NOME")+"</td></tr>"
   cTextoEmail += " <tr><td>"+sm0->m0_nomecom+"</td></tr>"
   cTextoEmail += " <tr><td>Tel.: +55 (51) 3718-7600</td></tr>"
   cTextoEmail += " <tr><td>"+cEEmlInt+"</td></tr>"
   cTextoEmail += "</table>"
   cTextoEmail += "</html>"
   //
   oMessage := TMailMessage():New()
   oMessage:Clear()
   oMessage:cDate    := cValToChar( Date() )
   oMessage:cFrom    := cFrom
   oMessage:cTo      := cTo
   oMessage:cSubject := "Cotação " + c5Codigo + " MEDILAR"
   oMessage:cBody    := cTextoEmail
   if !empty(pAnexo)
      xRet := oMessage:AttachFile( pAnexo )
      if xRet < 0
         cMsg := "Falha ao anexar arquivo :" + pAnexo
         alert( cMsg )
         oServer:SMTPDisconnect()
         return
      endif
   endif
   xRet :=oMessage:Send( oServer )
   if xRet <> 0
      cMsg := "Falha ao enviar a mensagem : " + oServer:GetErrorString( xRet )
      alert( cMsg )
   else
      msginfo(cto, "Email Enviado !")
   endif
   if file(pAnexo)
      ferase(pAnexo)
   endif
   xRet := oServer:SMTPDisconnect()
   if xRet <> 0
      cMsg := "Falha ao disconectar do servidor SMTP: " + oServer:GetErrorString( xRet )
      alert( cMsg )
   endif
Return
//*****************************************************
Static Function fImprime(pMail)// Imprime cotação
   Local oPrinter:= nil
   Local nOpc := 1
   Local nMaxLin := 520
   Local nTotal := 0
   Local  cPathInServer   := "C:\ACOTACAO"
   //
   PRIVATE nLargura := 189
   PRIVATE nAltura  := 67
   PRIVATE nLargura2:= 46
   PRIVATE nAltura2 := 72
   PRIVATE nLinIni  := 30
   PRIVATE nColIni  := 12
   PRIVATE nLinFim  := 580//830
   PRIVATE nColFim  := 830//580
   //
   PRIVATE nColSecCli  := 15
   PRIVATE nColItem    := nColSecCli +  40
   PRIVATE nColCod     := nColItem   +  40
   PRIVATE nColDesc    := nColCod    +  40
   PRIVATE nColUN      := nColDesc   + 450
   PRIVATE nColQuant   := nColUn     +  40
   PRIVATE nColPrUnit  := nColQuant  +  60
   PRIVATE nColTotal   := nColPrUnit +  60
   PRIVATE nLinAux
   Private _oFont18N := TFont():New( "ARIAL", , -18, .T. )
   Private _oFont12N := TFont():New( "ARIAL", , -12, .T. )
   Private _oFont12  := TFont():New( "ARIAL", , -12, .F. )
   Private _oFont10  := TFont():New( "ARIAL", , -10, .F. )
   Private _oFont9   := TFont():New( "ARIAL", , -9, .F. )
   Private _oFont9N  := TFont():New( "ARIAL", , -9, .T. )
   Private _oFont8   := TFont():New( "ARIAL", , -8, .F. )
   Private _oFont7N  := TFont():New( "ARIAL", , -7, .T. )
   Private _oFont7   := TFont():New( "ARIAL", , -7, .F. )
   Private _oFont6N  := TFont():New( "ARIAL", , -6, .T. )
   Private _oFont6   := TFont():New( "ARIAL", , -6, .F. )
   Private nPagina := 0
   dbselectarea("SUB5")
   dbgotop()
   If oPrinter <> nil
      FreeObj(oPrinter)
   endif
   if !ExistDir("C:\ACOTACAO")
      MakeDir("C:\ACOTACAO")
   endif
   cArqFile:=c5Codigo
   oPrinter:=FWMSPrinter():New( cArqFile, IMP_PDF, .F., cPathInServer, pMail )
   oPrinter:SetLandScape()
   oPrinter:SetPaperSize( 9 )//-- 620 x 876 A4
   oPrinter:SetMargin( 10, 10, 10, 10 )
   oPrinter:cPathPDF := "C:\ACOTACAO\"
   // Imprime cabeçalho
   nLinAux := fImpCabec(@oPrinter)
   do while !eof()
      If nLinAux >= nMaxLin
         nLinAux := fImpRoda(@oPrinter, nLinAux, .F.,0)
      EndIf
      nLinAux += 12
      // (  Todos  )  ou  ( Selecionados  e marcados OK )  ou  (não selecionados e não marcados)
      If (nOpc == 1) .OR. (nOpc==2 .AND. SUB5->OK==cMark) .OR. ( nOpc==3 .AND. SUB5->OK!=cMark )
         oPrinter:Say( nLinAux, nColSecCli ,SUB5->UBITEMPC                          , _oFont10, 50, CLR_BLACK )
         oPrinter:Say( nLinAux, nColItem   ,SUB5->UBITEM                            , _oFont10, 50, CLR_BLACK )
         oPrinter:Say( nLinAux, nColCod    ,SUB5->UBPRODUTO                         , _oFont10, 50, CLR_BLACK )
         oPrinter:Say( nLinAux, nColDesc   ,POSICIONE("SB1",1,filSB1+SUB5->UBPRODUTO,"B1_DESC"), _oFont10, 50, CLR_BLACK )
         oPrinter:Say( nLinAux, nColUN     ,SUB5->UBUM                                         , _oFont10, 50, CLR_BLACK )
         oPrinter:Say( nLinAux, nColQuant  ,Transform( SUB5->UBQUANT, "@E 999,999"  )                  , _oFont10, 50, CLR_BLACK )
         oPrinter:Say( nLinAux, nColPrUnit ,Transform( SUB5->UBVRUNIT, "@E 99,999,999.9999" )             , _oFont10, 50, CLR_BLACK )
         oPrinter:Say( nLinAux, nColTotal  ,Transform( SUB5->UBQUANT*SUB5->UBVRUNIT, "@E 999,999,999.99" ), _oFont10, 50, CLR_BLACK )
         nTotal += SUB5->UBQUANT*SUB5->UBVRUNIT
      EndIf
      dbskip()
   end
   fImpRoda( oPrinter, nLinAux, .T., nTotal)
   oPrinter:EndPage()
   oPrinter:Print()
   FreeObj(oPrinter)
Return cPathInServer+"\"+carqFile
//*****************************************************
Static Function fImpCabec( oPrinter )///  Imprime cabeçalho
   Local cBitmap  := GetSrvProfString("StartPath", "") + "LogoCota.bmp"
   Local cBitmap2 := GetSrvProfString("StartPath", "") + "LogoCota2.bmp"
   Local oBrush1 := TBrush():New( , CLR_BLACK)
   Local cPDFEnd := ''
   Local cPDFMun := ''
   oPrinter:StartPage()
   nPagina += 1
   nLinAux := nLinIni
   oPrinter:Box( nLinIni, nColIni, nLinFim, nColFim )
   oPrinter:SayBitmap( nLinIni + 10, nColIni + 5, cBitmap, nLargura, nAltura )
   oPrinter:Say( nLinIni + 10, nLargura +10, "MEDILAR IMPORTACAO E DISTRIBUICAO DE PRODUTOS MEDICO HOSPITALARES S/A" , _oFont12N, 50, CLR_BLACK )
   oPrinter:Say( nLinIni + 30, nLargura +10, "CNPJ:     07.752.236/000-23"           , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinIni + 45, nLargura +10, "Endereço: R NORBERTO OTTO WILD"          , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinIni + 60, nLargura +10, "Cidade/UF: VERA CRUZ/RS"            , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinIni + 75, nLargura +10, "Telefone: (51)3718-7600"             , _oFont12, 50, CLR_BLACK )
   oPrinter:SayBitmap( nLinIni +  7 , nColFim - nLargura2 - 5, cBitmap2, nLargura2, nAltura2 )
   oPrinter:FillRect({ nLinIni + 80 /*TOP*/, nColIni  /*LEFT*/, nLinIni + 80 /*BOTTOM*/, nColFim /*RIGHT*/ }, oBrush1, "-2" )
   nLinAux +=  90
   oPrinter:Say( nLinAux +5, nColIni +10, "NR. COTAÇÃO: " + c5Codigo, _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux +5, nColDesc   , "VALIDADE : "   + dToC(d5DtVal)+space(30)+IF(EMPTY(SUA->UA_CODBION),"","t14COTAÇÃO ID : "+SUA->UA_CODBION),_oFont12,50,CLR_BLACK )
   nLinAux += 20
   If nPagina == 1
      cPDFEnd := POSICIONE("SA1",1,xfilial('SA1')+c5Cliente,"A1_END")
      cPDFMun := alltrim(POSICIONE("SA1",1,xfilial('SA1')+c5Cliente,"A1_MUN"))+ ' / ' + alltrim(POSICIONE("SA1",1,xfilial('SA1')+c5Cliente,"A1_EST"))
      oPrinter:Say( nLinAux   , nColIni + 10, "Cód./Cliente:  "+ c5Cliente + c5RazSoc  , _oFont12, 50, CLR_BLACK )
      oPrinter:Say( nLinAux+15, nColIni + 10, "CNPJ:             "+ c5cnpj           , _oFont12, 50, CLR_BLACK )
      oPrinter:Say( nLinAux+30, nColIni + 10, "Endereço:       "+ cPDFEnd      , _oFont12, 50, CLR_BLACK )
      oPrinter:Say( nLinAux+45, nColIni + 10, "Cidade/UF:     "+ cPDFMun     , _oFont12, 50, CLR_BLACK )
      nLinAux += 55
   EndIf
   oPrinter:FillRect( { nLinAux /*TOP*/, nColIni  /*LEFT*/, nLinAux /*BOTTOM*/, nColFim  /*RIGHT*/ }, oBrush1, "-2" )
   nLinAux += 15
   oPrinter:Say( nLinAux, nColSecCli,"Seq.Cli."    , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColItem   ,"Item"       , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColCod    ,"Código"     , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColDesc   ,"Descrição " , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColUN     ,"UN."        , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColQuant  ,"Quantidade" , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColPrUnit ,"Preço Unit" , _oFont12, 50, CLR_BLACK )
   oPrinter:Say( nLinAux, nColTotal  ,"Total"      , _oFont12, 50, CLR_BLACK )
   nLinAux += 15
Return nLinAux
//*****************************************************
Static Function fImpRoda( oPrinter, nLinhaAtu, lUltima, nTotal ) //Imprime rodapé
   Local cTexto1 := "Dúvidas sobre esta cotação, por gentileza entrar em contato com seu vendedor, tendo em mãos o número da cotação."
   Local nLinAux := 0
   Local nTam := 0
   Local i     :=0
   // Rodapé do rodapé
   oPrinter:Say( nLinFim -5 , nColIni + 10, cTexto1, _oFont7N, 100, CLR_BLACK )
   If lUltima
      oPrinter:Say( nLinhaAtu + 15, nColQuant   , "TOTAL: R$"                     , _oFont12  , 50 , CLR_BLACK)
      oPrinter:Say( nLinhaAtu + 15, nColTotal   , Transform( nTotal, "@E 9,999,999,999.99" )    , _oFont12N , 50 , CLR_BLACK)
      oPrinter:Say( nLinhaAtu + 15, nColIni + 10, "Obs:"                , _oFont9   , 100, CLR_BLACK )
      nLinhaAtu +=10
      nTam := len(c5Obs)
      nLin := mlcount(c5Obs,40)
      For i := 1 to nLin
         oPrinter:Say( nLinhaAtu + (i*10), nColIni + 10, memoline(c5Obs,40,i) , _oFont12   , 100, CLR_BLACK )
      Next
      nLinhaAtu += 20
      oPrinter:Say( nLinFim -25, nColIni + 10, "Data e Local: " + dToC(date()) + " VERA CRUZ / RS" , _oFont9   , 100, CLR_BLACK )
      oPrinter:Say( nLinFim -15, nColIni + 10, "Vendedor: "     + c5VenInt             , _oFont9   , 100, CLR_BLACK )
   Else
      oPrinter:EndPage()
      nLinAux := fImpCabec( @oPrinter )
   EndIf
Return nLinAux
//*****************************************************
