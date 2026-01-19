#include 'Protheus.ch'
#include 'RwMake.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'

user function apvbygod(cCrGrupo, cCrUser, cC7Num)  // aprovacao por nivel maximo
   local cquery  :=""
   local maxnvgp :=""
   local scrrecno:=0
   local godarea :=getarea()
   local lRet:=.f.
   // qual o maior nivel deste grupo ?
   cQuery:="SELECT MAX(AL_NIVEL) AS ALNIVEL FROM "+RetSqlName("SAL")+" WHERE AL_COD='"+cCrGrupo+"' AND D_E_L_E_T_=''"
   TCQUERY cQuery NEW ALIAS 'XSAL'
   dbgotop()
   maxnvgp:=xsal->ALNIVEL
   dbclosearea()
   // este aprovador tem o maior nivel ?
   cQuery:="SELECT AL_NIVEL FROM "+RetSqlName("SAL")+" WHERE AL_COD='"+cCrGrupo+"' AND D_E_L_E_T_='' AND AL_USER='"+cCrUser+"'"
   TCQUERY cQuery NEW ALIAS 'XSAL'
   dbgotop()
   if xsal->al_nivel>=maxnvgp
      lRet:=.t.
      // ESTE APROVADOR TEM O MAIOR NIVEL DO GRUPO, PORTANTO CONSIDERA COMO APROVAÇÃO FINAL
      dbSelectArea('SCR')      // FORÇO A GRAVAÇAO DA LIBERAÇÃO
      scrrecno:=recno()
      DBSeek(filscr+"PC"+cC7Num)
      do while !eof() .and. alltrim(scr->cr_num)==alltrim(cC7Num)
         if     scr->cr_STATUS=='01' //Bloqueado (aguardando outros níveis)
            RecLock('SCR',.F.)
            SCR->CR_STATUS := "05"   // Documento Liberado por outro usuário
            SCR->CR_UserLib:= SAK->AK_USER
            SCR->CR_DATALIB:= DATE()
            scr->cr_sjustif:= alltrim(scr->cr_sjustif)+" [APV MT094 "+dtoc(date())+" "+time()+"]"
            MsUnLock()
         ELSEIF scr->cr_STATUS=='02' //Aguardando Liberação do usuário
            RecLock('SCR',.F.)
            SCR->CR_STATUS := "03"   //Documento Liberado pelo usuário
            SCR->CR_UserLib:= SAK->AK_USER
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
return lRet
//**********************************************************
