//{IX} ================================================================================
//{IX} 000034 = User Function FB105WS(xParam,lMSG)  // 21/12/21
//{IX} 000154 = Static Function enviaWS()
//{IX} 000243 = static function wfError(aErrorWF)
//{IX} 000288 = User Function isTimeBio(dUltData,cUltHora)
//{IX} ================================================================================
#include "Protheus.ch"
#include "Rwmake.ch"
#include "TbIconn.ch"
#include "TopConn.ch"
#INCLUDE "TOPCONN.CH"
#include "Fileio.ch"
#define ln chr(13)+chr(10)

User Function FB105WS(xParam,lMSG)  // upload de resposta para cotacoes   
   Local  aTRB     := getArea()
   Private aErrorWF   := {}
   Private oObj     := Nil
   Private aParamWS   := {}
   Private lAuto      := .T.
   Private cXml       := ""
   Private aParam     := {}
   Private lMensag    := .T.
   Private cCodCot:= ""
   Default lMsg        := .T.
   lMensag := lMsg
   // -- PREPARA AMBIENTE PARA SCHEDULE
   if Valtype(xParam) == "A"
      RpcSetType(3)
      RpcSetEnv(XParam[1],XParam[2],,,"FAT")
      Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
   elseif Valtype(xParam) == "C"
      cCodCot := xParam
   endif
   // -- seleciona alias de cabecalho de cota
   dbselectarea("SZ7")
   dbSetOrder(2)
   // -- seleciona alias de item de cotacao
   dbselectarea("SZ8")
   dbSetOrder(2)
   dbgotop()
   if !empty(cCodCot)
      lAuto := .F.
   endif
   // -- inicia objeto para web service
   oObj := WSBionexoBeanService():New()
   dbSelectArea('SZ9')
   dbsetorder(2)  // filial+origem
   dbseek(xFilial("SZ9")+"B")
   // -- preenchimento de parametros para requisitar dados
   oObj:clogin     := alltrim(SZ9->Z9_USUARIO)
   oObj:cpassword  := alltrim(SZ9->Z9_SENHA)
   oObj:coperation := "WHS"
   oObj:cparameters:= "LAYOUT=WH"
   // -- caso seja automatico roda todas as cotacoes senao retorna apenas a selecionada
   // -- seleciona alias de cabecalho de cota
   dbselectarea('SZ7')
   dbSetOrder(2) // FILIAL+COD
   if !lAuto
      if SZ7->(msSeek( xFilial('SZ7') + cCodCot))
         // -- alteracao
         lRetEnv:=.f.
         if SZ7->Z7_UPLOAD == "S"
            // -- caso seja alteracao de resposta
            if !EMPTY(SZ7->Z7_DTALTER) .and. !EMPTY(SZ7->Z7_HRALTER)
               oObj:coperation := "WHU"
            endif
         endif
         if SZ7->Z7_STATUS == "3"
            lRetEnv:=enviaWS()
         endIf
      endIf
      if !lRetEnv
         // machado 14/09/22 - tenta mandar como alteração "na marra"
         // pois pode ter sido respondida pelo robo anteriormente.
         aErrorWF   := {}
         oObj:coperation := "WHU"
         lRetEnv:=enviaWS()
      endif
      if !lRetEnv
         if !isBlind()
            alert("Não foi possivel Responder nem Alterar a cotação !")
         endif
      endif   
   else
      u_lfconout("modo resposta automatica")
      // -- seleciona cotacoes aptas para resposta automatica
      cQuery := "SELECT *"+ ln
      cQuery += " FROM " + retSQLTab('SZ7')+ ln
      cQuery += " WHERE "+ RetSqlCond('SZ7')+ ln
      cQuery += " AND (Z7_UPLOAD='S' OR Z7_STATUS='3')"+ ln
      cQuery += " AND Z7_ORIGEM='B'"
      // -- cria arquivo fisico da tabela de cotacoes
      TCQUERY cQuery NEW ALIAS "COT"
      COT->(dbgotop())
      While !COT->( EOF())
         // -- posiciona na cotacao correspondente
         COT->(dbGoTo(COT->R_E_C_N_O_))
         oObj:coperation := "WHS"
         // -- alteracao
         if SZ7->Z7_UPLOAD == "S"
            // -- caso seja alteracao de resposta
            if !EMPTY(SZ7->Z7_DTALTER) .and. !EMPTY(SZ7->Z7_HRALTER)
               oObj:coperation := "WHU"
            endif
         endif
         if SZ7->Z7_STATUS == "3"
            enviaWS()
         endIf
         COT->(dbSkip())
      EndDo
   endIf
   // -- caso ocorra erro no percurso, enviará e-mail
   if len(aErrorWF)>0
      wfError(aErrorWF)
   endIf
   RestArea(aTRB)
   // -- PREPARA AMBIENTE PARA SER
   if Valtype(xParam) == "A"
      RpcClearEnv()
   endif
Return Nil
Static Function enviaWS()
   Local lGeraEmail := .T.
   Local cMsg       := ""
   local lRetPost   := .F.
   if !empty(SZ7->Z7_ULTERR)
      // -- guarda a ocorrencia do ultimo erro com a cotacao
      reclock("SZ7",.F.)
      SZ7->Z7_ULTERR := time()
      SZ7->Z7_DTERR  := date()
      MsUnlock()
   endif
   // -- gera xml para todas as cotacoes pendentes de upload
   cXml    := u_fb110fat(SZ7->Z7_COD)
   oObj:cXml := cXml
   //
   // -- posta dados do xml no servidor bionexo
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
            if len(aParamWS) >=1
               if len(aParamWS) >1
                  cMsg     := aParamWS[3]
               else
                  cMsg     := alltrim(aParamWS[1])
               endif
               if !lAuto .and. lMensag
                  //-----------------------------------
                  if "resposta para alterar"$cMsg
                     if MsgNoYes("Deseja Reenviar como PRIMEIRA RESPOSTA ?", "Primeira Resposta Não Localizada no Site")
                        Reclock("SZ7",.F.)
                        SZ7->Z7_STATUS := '3'
                        SZ7->Z7_DTALTER:= ctod("")
                        SZ7->Z7_HRALTER:= ""
                        SZ7->Z7_UPLOAD := ''
                        msUnlock()
                        alert("Repita o envio.")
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
            else
               if !isblind()
                  msgalert("Bionexo Retornou Parametro ZERADO !, REPITA O ENVIO", "Aviso")
               endif   
            endif   
         Case val(cStatus) == 0
            // -- nao existe registro com os parametros informados
            cMsg := "105/252 não existe cotação dentro dos parâmetros informados"
         Case val(cStatus) > 0
            if !lAuto .and. lMensag
               msgInfo("Cotação respondida com sucesso!")
            endIf
            // -- muda status da cotacao
            Reclock("SZ7",.F.)
            SZ7->Z7_STATUS := '4'
            SZ7->Z7_DTALTER:= date()
            SZ7->Z7_HRALTER:= time()
            SZ7->Z7_UPLOAD := 'S'
            msUnlock()
            lretPost:=.T.
            //---------------------
      EndCase
   endIf
Return lRetPost
// -- funcao para envio de worwflow quando houver erro de ws
static function wfError(aErrorWF)
   Local cDescri  := "Gera email de erro de resposta de cotacao"
   Local cEmail  := 'ti@medlive.com.br; cmachado@medlive.com.br' //(TRB_PARAM)->&(PRX_PARAM + "EMAIL")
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
      aItens:={padl('Bionexo',len(aErrorWF[1,1]                ))+" | "+;
      padl('Totvs'  ,len(SZ7->Z7_COD))+" | "+;
      padl('Data'   ,len(aErrorWF[1,2]                ))+" | "+;
      padl('Erro'   ,len(aErrorWF[1,3]                ))}
      for _nX:= 1 to len(aErrorWF)
         aadd(aItens,aErrorWF[_nX,1]+ " | "+SZ7->Z7_COD+ " | "+aErrorWF[_nX,2]+ " | "+aErrorWF[_nX,3])
      next _nX
      oFont1     := TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
      oDlg1      := MSDialog():New( 092,232,564,918,"Erro na transmissão BIONEXO",,,.F.,,,,,,.T.,,,.T. )
      oLBox1     := TListBox():New( 004,004,,aItens,328,204,,oDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,oFont1,"",,,,,,, )
      oBtn1      := TButton():New( 212,144,"Fecha",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
      oDlg1:Activate(,,,.T.)
   endif
   //**************************************************
return nil
// -- calcula diferenca de horas, só retorna verdadeiro para diferencas maiores de uma hora
User Function isTimeBio(dUltData,cUltHora)
   Local lRet    := .T.
   Local cAtuHora:= time()
   Local dAtuData:= date()
   // -- caso a data de ultimo erro seja anterior a data atual retorna verdadeiro senao
   If dUltData >= dAtuData
      If Abs(SubHoras(cAtuHora,cUltHora))<1
         lRet := .F.
      EndIf
   EndIf
Return lRet
