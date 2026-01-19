//{IX} ================================================================================
//{IX} 000026 = User Function RecAneEm()
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "AP5MAIL.CH"                  ///   BUSCAMAIL.PRW;31/01/2020;16:52:28
#INCLUDE "SHELL.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#DEFINE  ENTER CHR(13)+CHR(10)
#IFDEF WINDOWS
#ENDIF
///*
//Programa : RecAneEm
//Autor  : Diógnes Barazzutti
//Data  : 07/2010
//Desc.  : Importa do e-mail o arquivo
//Formato  : U_RecAneEm()
//*/
User Function RecAneEm()
   Local _nX
   Local nY
   Local xxx
   Local oServer
   Private lJob      := Type( 'dDataBase' ) == 'U' // Se estah definido, eh via menu
   Private cAccount  := ''//'checknf@importadorabage.com.br' // Busca parametro de conta
   Private cPassword := ''//'.servimp*64'      // Busca parametro de senha
   Private cServer   := ''//'outlook.office365.com'   // Busca parametro de servidor
   Private cSMTPSer  := ''//'smtp.office365.com'    // Busca parametro de servidor smtp
   Private cDirXml   := ''//'C:\Temp\'      // Busca parâmetro da pasta do XML
   Private cPastaEm  := ''//'Transferidas'     // Nome da pasta do e-mail
   Private cInbox    := ''//'INBOX'       // Nome da pasta de entrada (varia dependendo do e-mail)
   Private aAllFolder:= {} // Array com todas as pastas do e-mail
   Private aInfo     := {} // Informacoes do Anexo
   Private cAnexo    := '' // Variável que guarda o Anexo
   Private nTime     := 120 // Tempo em segundos do TimeOut de resposta
   Private nConfig
   Private nRet
   Private nConecTou
   Private nNumMsg
   alert("rotina de teste - Desligada.")
   return 

   
      cAccount := "checknf@importadorabage.com.br"
      cPassword:= ".servimp*64"
      cServer  := "outlook.office365.com"
      cSMTPSer := "smp.office365.com"
      cDirXml  := "\XMLNFE\"
      cPastaEm := "Transferidas"
      cInbox   := "INBOX"    //"XMLRecebido"
      oServer:=TMailManager():New()
      oServer:SetUseSSL( .t. )
      nConfig  := oServer:Init(cServer,cSMTPSer,cAccount,cPassword,993,587)
      nTime    := oServer:SetPopTimeOut(nTime)
      nConecTou:= oServer:IMAPConnect()
      If nConecTou != 0
         alert("Erro")
         return
      Else
         aAllFolder  :=  oServer:GetAllFolderList()
         If Ascan(aAllFolder, { |x| X[1] == cPastaEm} ) == 0
            oServer:CreateFolder(cPastaEm)               // CRIA PASTA
            oServer:SetFolderSubscribe(cPastaEm, .T.)    // ASSINA PASTA, DEIXA ELA VISIVEL
            aAllFolder  := oServer:GetFolder()           // MOSTRA APENAS AS PASTAS ASSINADAS
         EndIf
         ltrocou:=oServer:ChangeFolder( cInbox )
         nRet   := oServer:GetNumMsgs(@nNumMsg)
         oMsg   := TMailMessage():New()
         For _nX :=1 To nNumMsg
            lMoveMen:=.f.
            oMsg:Clear()
            aCabMens:=oServer:GetMsgHeader(_nX)
            oMsg:Receive(oServer,_nX)
            numanx:=oMsg:GetAttachCount()
            For nY :=1 to numanx
               aInfo := oMsg:GetAttachInfo(nY)
               If (('.XML'$ upper(aInfo[4])) .OR. ('.XML'$ upper(aInfo[1])))     // Se é XML
                  cAnexo := oMsg:GetAttach(nY) //Variável que guarda o XML
                  If  !Empty(cAnexo)
                     cDestFld:=cDirXml+aInfo[1]
                     MEMOWRITE(cDestFld,cAnexo)
                     lMoveMen:=.t.
                  EndIf
               EndIf
            Next  // nY  LACO DOS ANEXOS DAS MENSAGENS
            //Move o email para pasta de transferidos
            if lMoveMen
              oServer:MoveMsg(_nX, cPastaEm)
            endif   
         next  // _nX LACO DAS MENSAGENS
         oServer:IMAPDisconnect()
      EndIf
      alert("feito")
Return
