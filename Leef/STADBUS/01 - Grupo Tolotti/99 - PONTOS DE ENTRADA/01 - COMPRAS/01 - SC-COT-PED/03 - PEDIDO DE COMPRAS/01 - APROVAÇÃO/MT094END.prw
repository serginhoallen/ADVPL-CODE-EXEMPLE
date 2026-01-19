//{IX} ================================================================================
//{IX} 000014 = user function mt094end
//{IX} 000152 = User Function TransPC( cFilDoc,_cDocto, _cTranSA2)
//{IX} 000174 = User function avisaSol(pcFilial, pcNum, pcemail)  // aviso para solicitante sobre aprovacao
//{IX} ================================================================================
#include 'totvs.ch'
#Include "TopConn.ch"
//Funcao para Identificar a Transportadora no Pedido de Compras.
//Parametros:
//cFilDoc = Filial do documento
//cDocto  = Número do Pedido de Compras
//_cTranSA2 = Código da Transportadora, identificada no cadastro do Fornecedor do Pedido de Compras
//
//REVISAO MACHADO - 28/04/2020 17:16
user function mt094end
   Local docnume := PARAMIXB[1]  // Número do Documento
   Local doctipo := PARAMIXB[2]  // Tipo do documento (PC, NF, SA, IP, AE)
   Local docoper := PARAMIXB[3]  // Operação a ser executada (1-Aprovar, 2-Estornar, 3-Aprovar pelo Superior, 4-Transferir para Superior, 5-Rejeitar, 6-Bloquear)
   Local docfili := PARAMIXB[4]  // Filial do documento
   local filscr  := xFilial("SCR")
   local lrejeit := .f.
   Local cemail  := ""
   local cruser  := SCR->CR_USER
   local cnivel  := SCR->CR_NIVEL
   local cgapv   := SCR->CR_GRUPO
   Local cCodEmp := FWCodEmp()
   cfildoc:=docfili
   cnumdoc:=left(docnume,6)
   // a primeira coisa é saber se rejeitou ou aprovou
   lrejeit:=(docoper>4)
   dbselectarea("SC7")
   DBSETORDER(1)
   DBSeek(cFilDoc+cNumdoc) // Posiciona o Pedido
   pId:="APV"+cNumDoc
   u_lfconout(Pid, "C7 posicionado em:"+cFilDoc+cNumdoc)
   if lrejeit
      u_lfconout(Pid, "rejeitado")
      // se foi rejeitado, so tem que avisar o comprador/solicitante
      //bloqueia o pedido e avisa o solicitante
      do while cFilDoc+cnumdoc==sc7->c7_filial+sc7->c7_num .and. !eof()
         RecLock("SC7",.f.)
         SC7->C7_ConaPro := "R"
         MsUnLock()
         dbskip()
      enddo
      dbselectarea("SC7")
      DBSeek(cFilDoc+cNumDoc) // Posiciona o Pedido
      //Finaliza processo - nao tem mais aprovador
      DBSelectarea("SCR")   // Posiciona a Liberacao
      DBSetorder(2)
      DBSeek(filscr+"PC"+cNumdoc)
      do while !EOF() .and. ALLTRIM(SCR->CR_Num) == cNumDoc
         cEmail += Lower(Alltrim(UsrRetMail(SCR->CR_USER)))+';'
         IF SCR->CR_STATUS $ '01,02'
            RecLock("SCR",.f.)
            SCR->CR_DataLib := dDataBase
            scr->cr_sjustif := alltrim(scr->cr_sjustif)+" [REJ MT094 "+dtoc(date())+" "+time()+"]"
            SCR->CR_UserLib := ->AK_USER
            if cNivel==SCR->CR_NIVEL
               SCR->CR_STATUS  := "06"
            ELSE
               SCR->CR_STATUS  := "07"
            ENDIF
            MsUnLock()
         EndIf
         DBSkip()
      enddo
      DBSelectarea("SCR")
      DBSeek(filscr+"PC"+cNumdoc)
      //
      u_AvisaSol(cfildoc, cNumDoc, cemail)
      u_lfconout(Pid, "avisa solicitante:"+cemail)
      //
   else
      // criterio de aprovação por nivel maximo 14/10/20 machado
      //If cCodEmp=='02'  // somente conesul
         u_apvbygod(cgapv, cruser, cnumdoc)
      //endif   
      // senao entra no processo de cascateamento
      dbSelectArea('SCR')      // FORÇO A GRAVAÇAO DA LIBERAÇÃO
      scrrecno:=recno()
      DBSeek(filscr+"PC"+cNumdoc)
      u_lfconout(Pid, "posiciona SCR em:"+filscr+"PC"+cNumdoc)
      do while !eof() .and. alltrim(scr->cr_num)==alltrim(cNumDoc)
         if scr->cr_user==cruser
            RecLock('SCR',.F.)
            SCR->CR_STATUS := "03"
            SCR->CR_UserLib:= ->AK_USER
            SCR->CR_DATALIB:= DATE()
            scr->cr_sjustif:= alltrim(scr->cr_sjustif)+" [APV MT094 "+dtoc(date())+" "+time()+"]"
            MsUnLock()
         endif
         dbskip()
      enddo
      dbgoto(scrrecno)      
      //
      // Consulta se o pedido está liberado por todos os níveis de aprovação
      cQuery := " SELECT COUNT(CR_DATALIB) AS QUANT "
      cQuery += " FROM " + RetSqlName("SCR")
      cQuery += " WHERE CR_FILIAL = '" + cfildoc + "' "
      cQuery += " AND  CR_NUM  = '" + cnumdoc + "' "
      cQuery += " AND  CR_DATALIB = '' "
      cQuery += " AND  D_E_L_E_T_ = '' "
      aSCR := U_Qry2Array(cQuery)
      lValidSCR := .F.
      If aSCR[1,1] == 0   // é o ultimo !
         // pega os emails
         u_lfconout(Pid, "eh o ultimo !")
         DBSelectarea("SCR")   // Posiciona a Liberacao
         DBSetorder(2)
         DBSeek(filscr+"PC"+cNumdoc)
         do while !EOF() .and. ALLTRIM(SCR->CR_Num) == cNumDoc
            cEmail += Lower(Alltrim(UsrRetMail(SCR->CR_USER)))+';'
            DBSkip()
         enddo
         DBSelectarea("SCR")
         dbgoto(scrrecno)
         //
         lValidSCR := .T.
         // seta aprovado
         mac01:=getarea()
         dbselectarea("SC7")
         dbsetorder(1)
         dbseek(cFilDoc+cnumDoc)
         do while !eof() .and. cfildoc+cnumdoc==SC7->C7_FILIAL+SC7->C7_NUM
            reclock("SC7", .f.)
            sc7->c7_saprova:=.t.
            sc7->c7_conapro:='L'  // MACHADO 09/10/20
            if empty(SC7->C7_LGAPROV)
               SC7->C7_LGAPROV:="GTP="+dtos(date())+TIME()
            endif
            msunlock()
            dbskip()
         enddo
         dbselectarea("SC7")
         dbsetorder(1)
         dbseek(cFilDoc+cnumDoc)
         restarea(mac01)
         If EMPTY(SC7->C7_LGENVIO) .and. !EMPTY(SC7->C7_LGAPROV)  // machado060320
            // Grava Transportadora no campo C7_STRANSP, buscado do cad do forncedor
            cTranSA2 := Posicione("SA2",1,xFilial("SA2") + SC7->(C7_FORNECE + C7_LOJA), "A2_TRANSP")
            U_TransPC(SC7->C7_NUM, cTranSA2)
            // -- executa rotina de envio de e mail de pedido de compra
            PUTMV("MV_SPEDCOM","")
            dbselectarea("SC7")
            dbsetorder(1)
            dbseek(cFilDoc+cnumDoc)
            //
            u_avisasol(cFilDoc,cnumDoc, cemail)
            //
            If !Empty(SC7->(C7_NUMSC + C7_ITEMSC)) // Envia e-mail somente de pedidos com Solicitação de Compras
               U_FB901COM(.F.,SC7->C7_FILIAL,SC7->C7_FORNECE,SC7->C7_LOJA,SC7->C7_NUM)
            EndIf
         EndIf
      else
         // ----------------------------------
         // SOLICITA APROVAÇÃO PARA o PROXIMO NIVEL - machado - 13/03/20
         //
         u_lfconout(Pid, "SOLICITA APROVAÇÃO PARA o PROXIMO NIVEL")
         u_lfconout(Pid, "chama sndtoapr com PD:"+cNumDoc+" FL:"+cFilDoc+" NV:"+scr->cr_nivel)
         u_SndToApr("", cNumDoc, cFilDoc, scr->cr_nivel)
         //
         dbSelectArea('SCR')
         dbGoto(scrrecno)         // reposiciona
         //
         If Select('SCR_NIVEL') > 0
            dbSelectArea('SCR_NIVEL')
            dbCloseArea()
         EndIf
         // ----------------------------------
      endif  // se tem mais aprovadores
   endIF  // lrejeit
return .t.


User Function TransPC( cFilDoc,_cDocto, _cTranSA2)
   Local ATRB := GetArea()
   Local nRecnoSC7 := 0
   dbSelectArea("SC7")
   SC7->(dbSetOrder(1))
   nRecnoSC7 := RECNO()
   dbGotop()
   If SC7->(dbSeek( cFilDoc + _cDocto))
      While ! SC7->(EOF()) .And. SC7->(C7_FILIAL + C7_NUM) == xFilial("SC7") + SubStr(_cDocto,1,6)
         If RecLock("SC7",.F.) .and. ! Empty(_cTranSA2) .And. Empty(SC7->C7_STRANSP)
            SC7->C7_STRANSP := _cTranSA2
            MsUnlock()
         EndIf
         SC7->(dbSkip())
      EndDo
   EndIf
   dbSelectArea("SC7")
   dbGoTop()
   dbGoTo(nRecnoSC7)
   RestArea(ATRB)
Return

User function avisaSol(pcFilial, pcNum, pcemail)  // aviso para solicitante sobre aprovacao
   local oProcess
   Local cEmail    := pcemail  // emails dos aprovadores
   Local cMailSolic:= ""       // emails do solicitantes e compradores
   Local cNum      := pcNum
   local filsa2    := xfilial("SA2")
   local filsc1    := xfilial("SC1")
   local filsb1    := xfilial("SB1")
   dbSelectArea('SC7')
   dbSetOrder(1)
   dbSeek(pcfilial+cNum)
   oProcess := TWFProcess():New( "WfPedApr", "Resposta da Aprovação")
   oProcess:NewTask( "Aprovacao de Pedido", "\WORKFLOW\Compras\WFSOLFeedback.HTM" )
   oHTML := oProcess:oHTML
   ///*** Preenche os dados do cabecalho ***/
   oHtml:ValByName( "FILIAL"        , SC7->C7_FILIAL )
   oHtml:ValByName( "NUMERO"        , SC7->C7_NUM )
   oHtml:ValByName( "SOLICITANTE"   , SC7->C7_SSOLICI )
   oHtml:ValByName( "COD_FORNECEDOR", SC7->C7_FORNECE )
   //
   dbSelectArea('SA2')
   dbSetOrder(1)
   dbSeek(filsa2+SC7->C7_FORNECE)
   oHtml:ValByName( "FORNECEDOR", SA2->A2_NOME )
   nTotal := 0
   //
   if empty(SC7->C7_NUMSC)
      cMailSolic := Lower(Alltrim(UsrRetMail(SC7->C7_USER)))
   else
      dbselectarea('SC1')
      DBSetorder(1)
      if dbSeek(filsc1 + SC7->C7_NUMSC)
         cMailSolic := Alltrim(UsrRetMail(SC1->C1_USER))+";"+Lower(Alltrim(UsrRetMail(SC7->C7_USER)))
      EndIf
   endif
   dbSelectArea('SC7')
   dbSetOrder(1)
   dbSeek(pcfilial+cNum)
   // Alimenta a grid de itens
   While !SC7->(Eof()) .and. SC7->C7_NUM == cNum
      nTotal := nTotal + SC7->C7_TOTAL
      AAdd((oHtml:ValByName("t1.cItem"  )),SC7->C7_ITEM  )
      AAdd((oHtml:ValByName("t1.STATUS" )),IIF(SC7->C7_CONAPRO=="L",'APROVADO','REPROVADO') )
      AAdd((oHtml:ValByName("t1.cCodPro"  )),SC7->C7_PRODUTO  )
      dbSelectArea('SB1')
      dbSetOrder(1)
      dbSeek(filsb1+SC7->C7_PRODUTO)
      dbSelectArea('SC7')
      AAdd((oHtml:ValByName("t1.cDescPro" )),SB1->B1_DESC  )
      AAdd((oHtml:ValByName("t1.nQuant"  )),TRANSFORM( SC7->C7_QUANT,'@E 999,999.99' )  )
      AAdd((oHtml:ValByName("t1.nVlUnit"  )),TRANSFORM( SC7->C7_PRECO,'@E 999,999.99' )  )
      AAdd((oHtml:ValByName("t1.nVlTot"  )),TRANSFORM( SC7->C7_TOTAL,'@E 999,999.99' )  )
      dbSkip()
   Enddo
   dbSelectArea('SC7')
   dbSetOrder(1)
   dbSeek(pcfilial+cNum)
   oHtml:ValByName( "nTotalSel" ,TRANSFORM(nTotal,'@E 999,999.99'))
   oHtml:ValByName( "nTotal" ,TRANSFORM(nTotal,'@E 999,999.99'))
   oProcess:cSubject  := "Resposta da aprovação do Pedido de Compra " + cNum+"."
   oProcess:cFromName  := "WF"
   cEmail:= cEmail+iif(alltrim(cMailSolic)<>'',alltrim(cMailSolic)+";",'')
   oProcess:cTo := cEmail
   oProcess:Start()
   oProcess:Finish()
return .t.
//**********************************************************
user function apvbygod(cgapv, cruser, cnumdoc)  // aprovacao por nivel maximo
   // 091020 MACHADO - VERIFICA SE EH O APROVADOR FINAL
   local cquery  :=""
   local maxnvgp :=""
   local scrrecno:=0
   local godarea :=getarea()
   // qual o maior nivel deste grupo ?
   cQuery:="SELECT MAX(AL_NIVEL) AS ALNIVEL FROM "+RetSqlName("SAL")+" WHERE AL_COD='"+cgapv+"' AND D_E_L_E_T_=''"
   TCQUERY cQuery NEW ALIAS 'XSAL'
   dbgotop()
   maxnvgp:=xsal->ALNIVEL
   dbclosearea()
   // este aprovador tem o maior nivel ?
   cQuery:="SELECT AL_NIVEL FROM "+RetSqlName("SAL")+" WHERE AL_COD='"+cgapv+"' AND D_E_L_E_T_='' AND AL_USER='"+cruser+"'"
   TCQUERY cQuery NEW ALIAS 'XSAL'
   dbgotop()
   if xsal->al_nivel>=maxnvgp
      // ESTE APROVADOR TEM O MAIOR NIVEL DO GRUPO, PORTANTO CONSIDERA COMO APROVAÇÃO FINAL
      dbSelectArea('SCR')      // FORÇO A GRAVAÇAO DA LIBERAÇÃO
      scrrecno:=recno()
      DBSeek(filscr+"PC"+cNumdoc)
      do while !eof() .and. alltrim(scr->cr_num)==alltrim(cNumDoc)
         if     scr->cr_STATUS=='01' //Bloqueado (aguardando outros níveis)
            RecLock('SCR',.F.)
            SCR->CR_STATUS := "05"   // Documento Liberado por outro usuário
            SCR->CR_UserLib:= ->AK_USER
            SCR->CR_DATALIB:= DATE()
            scr->cr_sjustif:= alltrim(scr->cr_sjustif)+" [APV MT094 "+dtoc(date())+" "+time()+"]"
            MsUnLock()
         ELSEIF scr->cr_STATUS=='02' //Aguardando Liberação do usuário
            RecLock('SCR',.F.)
            SCR->CR_STATUS := "03"   //Documento Liberado pelo usuário
            SCR->CR_UserLib:= ->AK_USER
            SCR->CR_DATALIB:= DATE()
            scr->cr_sjustif:= alltrim(scr->cr_sjustif)+" [APV MT094 "+dtoc(date())+" "+time()+"]"
            MsUnLock()
         endif
         dbskip()
      enddo
      dbgoto(scrrecno)               
   ENDIF
   dbselectarea("XSAL")
   dbclosearea()
   restarea(godarea)
return
//**********************************************************
