//{IX} ================================================================================
//{IX} 000015 = User Function FS105WS(xParam,lMSG,oWSSNT, lRobo)
//{IX} 000071 = static function enviaws(oWSSNT)
//{IX} 000155 = static function lfmsgalert(cMens, cTit)
//{IX} 000168 = static function wfError(aErrorWF)
//{IX} ================================================================================
#include "Protheus.ch"
#include "Rwmake.ch"
#include "TbIconn.ch"
#include "TopConn.ch"
#INCLUDE "TOPCONN.CH"
#include "Fileio.ch"
Static cTitWebSrv := "WS-Síntese"
Static cNomeB2Bws := "SINTESE"
User Function FS105WS(xParam,lMSG,oWSSNT, lRobo)
   Local  aTRB     := getArea()
   Local lRet:= .f.
   Private aErrorWF   := {}
   Private aParamWS   := {}
   Private cXml       := ""
   Private aParam     := {}
   Private lMensag    := .T.
   Private cCodCot:= ""
   Private c1ZSbt := U_Z1ORIGEM(cNomeB2Bws)
   Default lMsg        := .T.
   Default lRobo      :=.f.
   lMensag := lMsg
   cCodCot := xParam
   // -- seleciona alias de cabecalho de cota
   dbselectarea("SZ7")
   dbSetOrder(2)
   // -- seleciona alias de item de cotacao
   dbselectarea("SZ8")
   dbSetOrder(2)
   dbgotop()
   if U_VLDWSS(@oWSSNT)
      dbselectarea('SZ7')
      dbSetOrder(2) // FILIAL+COD
      if SZ7->(msSeek( xFilial("SZ7")+cCodCot))
         if SZ7->Z7_STATUS == "3" .OR. lRobo
            lRet:=enviaws(@oWSSNT)
         endIf
      endIf
      // -- caso ocorra erro no percurso, enviará e-mail
      if len(aErrorWF)>0
         wfError(aErrorWF)
      endIf
      RestArea(aTRB)
   else
      LFMSGALERT("Problemas , Operação não foi executada ", cTitWebSrv )
   endif
Return lRet
//******************************************************
static function enviaws(oWSSNT)
   Local lRet:= .f.
   Local nStatus    := -1
   Local cNCotaSIN :=  SZ7->Z7_CODBION
   if empty(SZ7->Z7_ULTERR)
      reclock("SZ7",.F.)
      SZ7->Z7_ULTERR := time()
      SZ7->Z7_DTERR  := date()
      MsUnlock()
   endif
   // -- gera xml para todas as cotacoes pendentes de upload.
   oWSSNT:cNCota :=  cNCotaSIN // SZ7->Z7_COD
   oWSSNT:cErro := ''
   oWSSNT:nErro := -1
   IF !isblind()
      Processa({|| U_VldMrcs(@oWSSNT,SZ7->Z7_COD) },"Validando Marcas (Medlive x Sintese - de-para)" )  // COMENTADO - MACHADO 24/08/23 - PQ RECLASSIFICAR NA RESPOSTA ?
   endif
   c_Xml := U_SntOfr(SZ7->Z7_COD,@oWSSNT)
   if len(alltrim(c_Xml)) > 0
      oWSSNT:EnviarOfr(c_Xml)
      nStatus := oWSSNT:nErro
      if nStatus < 0
         cMsg := alltrim(oWSSNT:cErro)
         if lMensag
            LFMSGALERT(cMsg, cTitWebSrv + " - Resposta Enviada " )
            if "resposta para alterar"$cMsg
               if MsgNoYes("Deseja Reenviar como PRIMEIRA RESPOSTA ?", "Primeira Resposta Não Localizada no Site")
                  dbselectarea("SZ7")
                  dbsetorder(3)   // codbion
                  dbseek(xfilial("SZ7")+cNCotaSIN)
                  Reclock("SZ7",.F.)
                  SZ7->Z7_STATUS := '3'
                  SZ7->Z7_DTALTER:= ctod("")
                  SZ7->Z7_HRALTER:= ""
                  SZ7->Z7_UPLOAD := ''
                  msUnlock()
                  LFMSGALERT("Repita o envio.", cTitWebSrv+ "   Resposta - Enviada " )
               endif
            endif
         endif
      elseif nStatus == 0
         cMsg := alltrim(oWSSNT:cReturn) + CRLF + " Cotação : " + oWSSNT:cNCota
         LFMSGALERT(cMsg, cTitWebSrv+" -  Resposta - Enviada No Status 0 " )
      elseif nStatus > 0
         u_lfconout("nStatus="+alltrim(str(nStatus))+" RESPOSTA ENVIADA")
         cMsg := alltrim(oWSSNT:cReturn) + CRLF + " Cotação : " + oWSSNT:cNCota
         if lMensag
            LFMSGALERT(cMsg ,  cTitWebSrv+ "  Resposta - Enviada ")
         endIf
         // -- muda status da cotacao
         dbselectarea("SZ7")
         dbsetorder(3)   // codbion
         dbseek(xfilial("SZ7")+cNCotaSIN)
         Reclock("SZ7",.F.)
         SZ7->Z7_STATUS := '4'
         SZ7->Z7_DTALTER:= date()
         SZ7->Z7_HRALTER:= time()
         SZ7->Z7_UPLOAD := 'S'
         msUnlock()
         lRet:=.t.
      endif
   ELSE
      u_lfconout("Retornou tamanho zero")
   endif
return lRet
//******************************************
static function lfmsgalert(cMens, cTit)
   default cTit:=""
   if !empty(cTit)
      u_lfconout(cTit)
   endif
   u_lfconout(cMens)
   if !isblind()
      cTit:="ATENCAO"
      msgalert(cMens, cTit)
   endif
return
//******************************************
// -- funcao para envio de worwflow quando houver erro de ws
static function wfError(aErrorWF)
   Local cDescri  := "Gera email de erro de resposta de cotacao"
   Local cEmail  := 'ti@medlive.com.br; cmachado@medlive.com.br'
   Local cSubject := "Erro no Upload de Cotação"
   Local oProcess := Nil
   Local oHTML    := Nil
   local _nx      :=0
   local aItens   :={}
   SetPrvt("oFont1","oDlg1","oLBox1","oBtn1")
   // -- inicia processo que ira gerar email automatico
   oProcess := TWFProcess():New( "FB105WS", cDescri)
   oProcess:NewTask(cDescri , "\workflow\Fontes\FB105WS.htm" )
   // -- preenche dados de email a ser enviado
   oProcess:cSubject := cSubject
   oHTML :=oProcess:oHTML
   oHtml:ValByName( "cTitulo",EncodeUTF8(cSubject))
   // -- percorre array de erros para compor a grade de erros
   for _nX:= 1 to len(aErrorWF)
      aAdd( ( oHTML:ValByName( "t1.1" ) ), EncodeUTF8(aErrorWF[_nX,1]) )                   // 10    codbion
      aAdd( ( oHTML:ValByName( "t1.2" ) ), EncodeUTF8(SZ7->Z7_COD) )   // 6     cod totvs
      aAdd( ( oHTML:ValByName( "t1.3" ) ), EncodeUTF8(aErrorWF[_nX,2]) )                   // 8/10  data
      aAdd( ( oHTML:ValByName( "t1.4" ) ), EncodeUTF8(aErrorWF[_nX,3]) )                   // LIVRE erro
   next _nX
   // -- envia email
   oProcess:cTo := cEmail  //Coloque aqui o destinatario do Email.
   cID := oProcess:Start("\workflow\copia")
   oProcess:Free()
   //**************************************************
   if !isblind()
      aItens:={padl('Sintese',len(aErrorWF[1,1]                ))+" | "+;
      padl('Totvs'  ,len(SZ7->Z7_COD))+" | "+;
      padl('Data'   ,len(aErrorWF[1,2]                ))+" | "+;
      padl('Erro'   ,len(aErrorWF[1,3]                ))}
      for _nX:= 1 to len(aErrorWF)
         aadd(aItens,aErrorWF[_nX,1]+" | "+SZ7->Z7_COD+" | "+aErrorWF[_nX,2]+" | "+aErrorWF[_nX,3])
      next _nX
      oFont1     := TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
      oDlg1      := MSDialog():New( 092,232,564,918,"Erro na transmissão "+ cNomeB2Bws ,,,.F.,,,,,,.T.,,,.T. )
      oLBox1     := TListBox():New( 004,004,,aItens,328,204,,oDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,oFont1,"",,,,,,, )
      oBtn1      := TButton():New( 212,144,"Fecha",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
      oDlg1:Activate(,,,.T.)
   endif
   //**************************************************
return nil
