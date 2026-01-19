//{IX} ================================================================================
//{IX} 000006 = User Function MT100TOK()
//{IX} ================================================================================
#include 'totvs.ch'

User Function MT100TOK()

   Local lValid := .F.

   // Controla quando a classificação é feita pelo processo padrão (botão "Classificar")
   If IsInCallStack("U_FB104COM") // Fonte de classificação pela rotina de "Recebimento"
      lValid := .T.
   Else
      // No processo padrão, preciso confirmar para continuar
      IF INCLUI
         // documento totalmente novo  // 28/10/20
         lValid := .T.
      elseif SF1->F1_SAGUARD=='1'  // machado 141020 ch 49764
         MSGAlert('Documento aguardando recebimento','Use Pré-Classificação')
         lValid:=.f.
      else
         If cCadastro <> "Notas Fiscais de Saida"
            lValid := MsgYesNo("Deseja confirmar a Classificação da NF dispensando os processos de Pré-Classificação e Recebimento?")
         Else
            lValid = .T.
         EndIf
      EndIf
   EndIf

Return lValid
