#include "Protheus.ch"
#include 'RwMake.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'


user function trataret(lRejeit, cC7Filial, cC7Num, CCrUser, cCrNivel, cCrGrupo, cOrigem)
   Local cemail   := ""
   local filscr   := xFilial("SCR")

   dbselectarea("SC7")
   DBSETORDER(1)
   DBSeek(cC7Filial+cC7Num) // Posiciona o Pedido
   if lrejeit
      // se foi rejeitado, so tem que avisar o comprador/solicitante
      // bloqueia o pedido e avisa o solicitante
      do while cC7Filial+cC7Num==sc7->c7_filial+sc7->c7_num .and. !eof()
         RecLock("SC7",.f.)
         SC7->C7_ConaPro := "R"
         MsUnLock()
         dbskip()
      enddo
      dbselectarea("SC7")
      DBSeek(cC7Filial+cC7Num) // Posiciona o Pedido
      //Finaliza processo - nao tem mais aprovador
      DBSelectarea("SCR")   // Posiciona a Liberacao
      DBSetorder(2)
      DBSeek(filscr+"PC"+cC7Num)
      do while !EOF() .and. ALLTRIM(SCR->CR_Num) == cC7Num
         cEmail += Lower(Alltrim(UsrRetMail(SCR->CR_USER)))+';'
         IF SCR->CR_STATUS $ '01,02'
            RecLock("SCR",.f.)
            SCR->CR_DataLib := dDataBase
            scr->cr_sjustif := alltrim(scr->cr_sjustif)+" [REJ "+cOrigem+" "+dtoc(date())+" "+time()+"]"
            SCR->CR_UserLib := SAK->AK_USER
            if cCrNivel==SCR->CR_NIVEL
               SCR->CR_STATUS  := "06"
            ELSE
               SCR->CR_STATUS  := "07"
            ENDIF
            MsUnLock()
         EndIf
         DBSkip()
      enddo
      DBSelectarea("SCR")
      DBSeek(filscr+"PC"+cC7Num)
      //
      u_AvisaSol(cC7Filial, cC7Num, cemail)
      //
   else
      dbSelectArea('SCR')     
      scrrecno:=recno()
      DBSeek(filscr+"PC"+cC7Num)
      do while !eof() .and. alltrim(scr->cr_num)==alltrim(cC7Num)
         if scr->cr_user==cCrUser
            RecLock('SCR',.F.)
            SCR->CR_STATUS := "03"
            SCR->CR_UserLib:= SAK->AK_USER
            SCR->CR_DATALIB:= DATE()
            scr->cr_sjustif:= alltrim(scr->cr_sjustif)+" [APV "+cOrigem+" "+dtoc(date())+" "+time()+"]"
            MsUnLock()
         endif
         dbskip()
      enddo
      dbgoto(scrrecno)
      //      
	  u_apvbygod(cCrGrupo, cCrUser, cC7Num)                  // criterio de aprovação por nivel maximo 14/10/20 machado
      u_chkscr(sc7->c7_filial, sc7->c7_num)                  // verifica se precisa trocar alquem
      aEmailOrg:=u_lstApvs(sc7->c7_filial, sc7->c7_num)      // verifica se ainda falta alguma aprovação
      if len(aEmailOrg)==0                                   // se nao tem aptrovação pendente
         DBSelectarea("SCR")   // Posiciona a Liberacao
         DBSetorder(2)
         DBSeek(filscr+"PC"+cC7Num)
         do while !EOF() .and. ALLTRIM(SCR->CR_Num) == cC7Num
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
         dbseek(cC7Filial+cC7Num)
         do while !eof() .and. cC7Filial+cC7Num==SC7->C7_FILIAL+SC7->C7_NUM
            reclock("SC7", .f.)
            sc7->c7_saprova:=.t.
            sc7->c7_conapro:='L'  // MACHADO 09/10/20
            if empty(SC7->C7_LGAPROV)
               SC7->C7_LGAPROV:=if(cOrigem=="MT094","GTP","WF2")+"="+dtos(date())+TIME()
            endif
            msunlock()
            dbskip()
         enddo
         dbselectarea("SC7")
         dbsetorder(1)
         dbseek(cC7Filial+cC7Num)
         restarea(mac01)
         dbselectarea("SC7")
         dbsetorder(1)
         dbseek(cC7Filial+cC7Num)
         //
         u_avisasol(cC7Filial,cC7Num, cemail)
         //
         If !Empty(SC7->(C7_NUMSC + C7_ITEMSC)) // Envia e-mail somente de pedidos com Solicitação de Compras
            U_FB901COM(.F.,SC7->C7_FILIAL,SC7->C7_FORNECE,SC7->C7_LOJA,SC7->C7_NUM)
         EndIf
      else
         // ----------------------------------
         // SOLICITA APROVAÇÃO PARA o PROXIMO NIVEL - machado - 13/03/20
         //
         u_SndToApr("", aEmailOrg, cC7Filial, cC7Num)
         //
         dbSelectArea('SCR')
         dbGoto(scrrecno)         // reposiciona
         // ----------------------------------
      endif  // se tem mais aprovadores
   endIF  // lrejeit
