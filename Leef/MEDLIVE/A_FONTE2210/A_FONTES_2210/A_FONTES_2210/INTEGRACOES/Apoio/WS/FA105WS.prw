//{IX} ================================================================================
//{IX} 000033 = User Function FA105WS(xParam,lMSG,lRobo)
//{IX} 000108 = Static Function enviaWS()
//{IX} 000205 = static function wfError(aErrorWF)
//{IX} 000250 = User Function Sem006Apoio(_xParam)
//{IX} ================================================================================
#include "Protheus.ch"
#include "Rwmake.ch"
#include "TbIconn.ch"
#include "TopConn.ch"
#INCLUDE "TOPCONN.CH"
#include "Fileio.ch"
#define ln chr(13)+chr(10)
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ FB101FAT ³ Autor ³ Alisson R. Teles            ³ Data ³ 10/06/15  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ³ TRS              ³Contato ³ alisson.teles@totvs.com.br            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ upload de resposta para cotacoes                                  ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³  /  /  ³                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FA105WS(xParam,lMSG,lRobo)
   Local  aTRB     := getArea()
   Local   nHdl         := 0
   local lRet:= .f.
   Private aErrorWF   := {}
   Private oObj     := Nil
   Private aParamWS   := {}
   Private cXml       := ""
   Private aParam     := {}
   Private lMensag    := .T.
   Private cCodCot:= ""
   Default lMsg       := .T.
   Default lRobo      :=.f.
   lMensag := lMsg
   // -- PREPARA AMBIENTE PARA SCHEDULE
   //u_lfconout("",3)  // inicia log para upload de respostas
   cCodCot := xParam
   // -- seleciona alias de cabecalho de cota
   dbselectarea("SZ7")
   dbSetOrder(2)
   // -- seleciona alias de item de cotacao
   dbselectarea("SZ8")
   dbSetOrder(2)
   dbgotop()
   // -- inicia objeto para web service
   oObj := WSApoioBeanService():New()
   dbSelectArea("SZ9")
   dbsetorder(2)  // filial+origem
   dbseek(xfilial("SZ9")+"A")
   // -- preenchimento de parametros para requisitar dados
   oObj:clogin     := alltrim(SZ9->Z9_USUARIO)
   oObj:cpassword  := alltrim(SZ9->Z9_SENHA)
   oObj:coperation := "WHS"
   oObj:cparameters:= "LAYOUT=WSF02"
   // -- caso seja automatico roda todas as cotacoes senao retorna apenas a selecionada
   // -- seleciona alias de cabecalho de cota
   dbselectarea('SZ7')
   dbSetOrder(2) // FILIAL+COD
   //u_lfconout("modo resposta unica")
   if SZ7->(msSeek( xFilial("SZ7")+cCodCot))
      // -- alteracao
      if SZ7->Z7_UPLOAD == "S"
         // -- caso seja alteracao de resposta
         if SZ7->(!EMPTY(Z7_DTALTER) .and. !EMPTY(Z7_HRALTER))
            oObj:coperation := "WHU"
            oObj:cparameters:= "LAYOUT=WSF03"
            //u_lfconout("Alteracao da cotacao "+sz7->z7_codbion)
         else
            //u_lfconout("Resposta para cotacao "+sz7->z7_codbion)
         endif
      else
         //u_lfconout("Resposta para cotacao "+sz7->z7_codbion)
      endif
      //u_lfconout("oObj:cparameters:"+oObj:cparameters+" oObj:coperation:" +oObj:coperation)
      if SZ7->Z7_STATUS == "3" .OR. lRobo
         lRet:=enviaWS()
      endIf
   endIf
   // -- caso ocorra erro no percurso, enviará e-mail
   if len(aErrorWF)>0
      wfError(aErrorWF)
   endIf
   If nHdl > 0
      u_Sem006(nHdl)
      nHdl := 0
   Endif
   RestArea(aTRB)
   // -- PREPARA AMBIENTE PARA SER
   if Valtype(xParam) == "A"
      RpcClearEnv()
   endif
   //u_lfconout("FIM")
   //u_lfconout(,0) // desliga log de processo
Return lRet
//************************************************************
Static Function enviaWS()
   Local lGeraEmail := .T.
   Local cMsg       := ""
   local lRet:= .f.
   if !empty(SZ7->Z7_ULTERR)
      //
   else
      // -- guarda a ocorrencia do ultimo erro com a cotacao
      reclock("SZ7",.F.)
      SZ7->Z7_ULTERR := time()
      SZ7->Z7_DTERR  := date()
      MsUnlock()
   endif
   // -- gera xml para todas as cotacoes pendentes de upload.
   cXml    := U_FB110FAT(SZ7->Z7_COD)
   //
   //conout(cXml)
   //
   oObj:cXml := cXml
   // -- posta dados do xml no servidor Apoio
   if oObj:post() == .T.
      _sTeste:= oObj:creturn    +chr(13)+chr(10)
      _sTeste+= oObj:clogin     +chr(13)+chr(10)
      _sTeste+= oObj:cpassword  +chr(13)+chr(10)
      _sTeste+= oObj:coperation +chr(13)+chr(10)
      _sTeste+= oObj:cparameters+chr(13)+chr(10)
      _sTeste+= oObj:cXml       +chr(13)+chr(10)
      // -- captura de retorno do webservice
      aParamWS := strTokArr(oObj:creturn,";")
      if len(aParamWS)>1
         cStatus  := aParamWS[1]
         cData   := aParamWS[2]
      else
         cStatus  := "-1"
         cData   := dtoc(date())
      endif
      // -- verifica qual o status da consulta
      Do Case
         Case val(cStatus) < 0
            // -- envia workflow com erro
            if len(aParamWS) >1
               cMsg     := aParamWS[3]
            else
               cMsg     := alltrim(aParamWS[1])
            endif
            if lMensag
               alert(cMsg)
               //-----------------------------------
               if "resposta para alterar"$cMsg
                  if MsgNoYes("Deseja Reenviar como PRIMEIRA RESPOSTA ?", "Primeira Resposta Não Localizada no Site")
                     Reclock("SZ7",.F.)
                     SZ7->Z7_STATUS := '3'
                     SZ7->Z7_DTALTER:= ctod("")
                     SZ7->Z7_HRALTER:= ""
                     SZ7->Z7_UPLOAD := ''
                     msUnlock()
                     if !isblind()
                        alert("Repita o envio.")
                     endif
                  endif
               endif
               //-----------------------------------
            endif
            if lGeraEmail
               // -- adiciona erro a lista de erros
               aAdd(aErrorWF,{SZ7->Z7_CODBION,cData,cMsg})
               // -- guarda a ocorrencia do ultimo erro com a cotacao
               reclock("SZ7",.F.)
               SZ7->Z7_ULTERR := time()
               SZ7->Z7_DTERR  := date()
               MsUnlock()
            endIf
         Case val(cStatus) == 0
            // -- nao existe registro com os parametros informados
            cMsg := "não existe cotação dentro dos parâmetros informados"
         Case val(cStatus) > 0
            if lMensag
               if !isblind()
                  msgInfo("Cotação respondida com sucesso!")
               endif
            endIf
            // -- muda status da cotacao
            Reclock("SZ7",.F.)
            SZ7->Z7_STATUS := '4'
            SZ7->Z7_DTALTER:= date()
            SZ7->Z7_HRALTER:= time()
            SZ7->Z7_UPLOAD := 'S'
            msUnlock()
            lRet:=.t.
            //---------------------
      EndCase
   else
      //u_lfconout("Erro POST APOIO !!!!!!!!!!!!!!!!")
      //u_lfconout(GetWsCError())
   endIf
Return lRet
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
      aItens:={padl('Apoio',len(aErrorWF[1,1]                ))+" | "+;
      padl('Totvs'  ,len(SZ7->Z7_COD))+" | "+;
      padl('Data'   ,len(aErrorWF[1,2]                ))+" | "+;
      padl('Erro'   ,len(aErrorWF[1,3]                ))}
      for _nX:= 1 to len(aErrorWF)
         aadd(aItens,aErrorWF[_nX,1]+" | "+SZ7->Z7_COD+" | "+aErrorWF[_nX,2]+" | "+aErrorWF[_nX,3])
      next _nX
      oFont1     := TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
      oDlg1      := MSDialog():New( 092,232,564,918,"Erro na transmissão APOIO",,,.F.,,,,,,.T.,,,.T. )
      oLBox1     := TListBox():New( 004,004,,aItens,328,204,,oDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,oFont1,"",,,,,,, )
      oBtn1      := TButton():New( 212,144,"Fecha",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
      oDlg1:Activate(,,,.T.)
   endif
   //**************************************************
return nil
// -- rotina usada para semaforo
User Function Sem006Apoio(_xParam)
   local _nHdl      := 0
   local _sArq      := ""
   local _sDados    := ""
   local _nTamDado  := 20
   local _lTenta    := .T.
   local _sProcesso := ""
   // Se o parametro informado for do tipo caracter, entendo que seja a descricao/codigo
   // do processo a ser bloqueado. Usarei esse codigo na criacao do arquivo de bloqueio.
   // Se o parametro informado for do tipo numero, entendo que seja o 'handle' do
   // arquivo de lock criado na chamada anterior e que deverah, portanto, ser desbloqueado.
   if valtype(_xParam) == "C"
      _sProcesso := _xParam
      _sArq := "\semaforo\"+procname()+"_"+alltrim (_xParam)+".lck"
   elseif valtype(_xParam) == "N"
      FClose(_xParam)
      return 0
   else
      //u_lfconout("recebeu parametro incorreto da funcao "+procname (1))
      return 0
   endif
   // Cria o arquivo, caso ainda nao exista.
   //u_lfconout("arquivo de semaforo "+_sArq)
   if !file(_sArq)
      _nHdl := FCreate(_sArq)
      if _nHdl == -1
         //u_lfconout("Erro na criacao do arquivo de semaforo "+_sArq)
         return 0
      else
         FClose(_nHdl)
      endif
   endif
   // Tenta abrir o arquivo para gravacao
   _lTenta := .T.
   do while _lTenta
      _nHdl := FOpen(_sArq, FO_WRITE+FO_DENYWRITE)
      if _nHdl == -1
         //u_lfconout("Nao consegui abrir para gravacao")
         _nHdl := FOpen(_sArq, FO_READ+FO_SHARED)
         if _nHdl == -1
            //u_lfconout("Processo '"+_sProcesso+"' bloqueado. Nao foi possivel abrir o arquivo de bloqueio para saber qual o usuario que esta bloqueando. Nome do arquivo: "+_sArq)
            return 0
         else
            //FClose (_nHdl)
            return 0
         endif
      else
         //u_lfconout("consegui abrir para gravacao")
         _sDados := padr(left(cUserName,                      _nTamDado), _nTamDado, " ")
         _sDados+= padr(left(getcomputername(),             _nTamDado), _nTamDado, " ")
         _sDados+= padr(left(dtoc(date())+"-"+time(), _nTamDado), _nTamDado, " ")
         _sDados+= padr(left(procname(1),                   _nTamDado), _nTamDado, " ")
         fwrite (_nHdl, _sDados)
         return _nHdl
      endif
   enddo
return 0
