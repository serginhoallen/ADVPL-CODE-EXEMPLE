//{IX} ================================================================================
//{IX} 000006 = User Function MT120FIM()
//{IX} 000071 = User Function AtuaSC7(cFilPC, cNumPC, cSolicit, pNDFAut)
//{IX} ================================================================================
#include 'Protheus.ch'
#include 'RwMake.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'

User Function MT120FIM()
   Local aArea   := GetArea()
   Local nOpcao  := PARAMIXB[1]   // Opção Escolhida pelo usuario
   Local cNumPC  := PARAMIXB[2]   // Numero do Pedido de Compras
   Local nOpcA   := PARAMIXB[3]   // Indica se a ação foi Cancelada = 0  ou Confirmada = 1
   Local cSolicit:= Alltrim(UsrRetName(__CUSERID))
   local filsc7  :=xFilial("SC7")
   //Leef  Chamado de migração erro de variavel não existente CFILPC - 12/09/22
   local cFilPC  :=xFilial("SCR")
   dbSelectArea("SC7")
   dbSetOrder(1)
   dbSeek( filsc7+ cNumPC)
   if found() .and. (nOpcao==9 .or. nOpcao==3) .and. nOpcA == 1
      // segue
   else
      return
   endif
   If !Empty(SC7->C7_NUMSC+sc7->C7_ITEMSC)
      dbSelectArea("SC1")
      dbSetOrder(1)
      If dbSeek(SC7->C7_FILIAL + SC7->C7_NUMSC + SC7->C7_ITEMSC)
         cSolicit := Alltrim(SC1->C1_SOLICIT)
      EndIf
   EndIf
   dbSelectArea("SC7")
   do while !eof() .and. filsc7+ cNumPC==sc7->c7_filial+sc7->c7_num
      dbSelectArea("SC7")
      reclock("SC7",.f.)
      sc7->c7_lgaprov := ""
      sc7->c7_lgenvio := ""
      sc7->c7_saprova := .f.
      sc7->c7_senvia  := .f.
      sc7->c7_proc    := ""
      sc7->c7_codobs  := ""
      If Empty(SC7->C7_SSOLICI)
         SC7->C7_SSOLICI := cSolicit
      EndIf
	  MSUNLOCK()
      dbskip()
   enddo
   // reposiciona
   dbSeek(filsc7+ cNumPC)
   // Grava na Liberacao de Docs
   dbSelectArea("SCR")
   dbSetOrder(1)
   If dbSeek(cFilPC + "PC" + cNumPC)
      While ! SCR->(EOF()) .And. Alltrim(SCR->CR_FILIAL + SCR->CR_TIPO + SCR->CR_NUM) == cFilPC + "PC" + cNumPC
         If Empty(SCR->CR_SSOLICI)
            RecLock("SCR",.F.)
            SCR->CR_SSOLICI := cSolicit
            MsUnlock()
            //Leef SCR->(dbSkip()) retirado para fora do IF
         EndIf
         SCR->(dbSkip())
      EndDo
   EndIf
   RestArea(aArea)			
   // reposiciona
   dbSelectArea("SC7")
   dbSetOrder(1)
   dbSeek(filsc7+ cNumPC)
   //chamado 35722 - adicionada validação para envio automático do email para aprovação de pedido
   //------------------------------------------------------------------------------------------------------
   //FONTE NAO LOCALIZADO
  // u_chkscr(filsc7,cNumPC)     // verifica/substitui aprovadores ausentes  // scr->cr_filial+scr->cr_tipo+scr->cr_num+scr->cr_nivel
   If MsgYesNo("Deseja enviar email solicitando aprovação para os aprovadores?","ATENÇÃO","YESNO") //SC7->C7_SURGENT
      U_ShowDest(sc7->c7_filial, sc7->c7_num)   // envia o pedido de aprovação por email
   ENDIF
   //fim chamado 35722
   //-------------------------------------------------------------------------------------------------------
Return
//*************************************************************
