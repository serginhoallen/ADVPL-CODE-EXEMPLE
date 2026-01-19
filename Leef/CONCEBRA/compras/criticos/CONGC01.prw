#include "rwmake.ch"    
/*============================================================================
* Programa....: CONGC01
* Objetivo....: Gatilho no Pedido de Compra através do Campo C7_CRUPCRI.
*             : Sera consistido o Grupo Critico do Fornecedor, caso a avaliacao                                                          
*             : estiver fora do prazo de validade, sera informado ao comprador.
* Autor.......: Reiner
* Data........: Março/2009
*-----------------------------------------------------------------------------
* Autor      |   Data   | Alteracao
*------------|----------|-----------------------------------------------------
*===========================================================================*/
User Function CONGC01()

Local aArea    := GetArea() 
Local aAreaSC7 := SC7->(GetArea())
Local cGrupCri := M->C7_GRUPCRI
Local cFornece := ca120Forn
Local cLoja    := ca120Loj
Local lPrazo   := .T.

If !Empty(cGrupCri)
   
   dbSelectArea("SAD")
   dbSetOrder(2)
   dbSeek(xFilial("SAD")+cGrupCri+cFornece+cLoja)
   If AD_GRUPCRI == "S"
      If AD_DTVALGC < dDataBase
         cGrupCri := Space(4)
         lPrazo   := .F.
      EndIf   
   EndIf
EndIf

If !lPrazo  
   If Empty(AD_DTVALGC)
      cMens := "Sem Prazo de Validade "
   Else
      cMens := "com Prazo de Validade Vencido "+DTOC(SAD->AD_DTVALGC)
   EndIf
   MsgBox(Substr(cUsuario,7,13) +", Validade do Grupo Crítico "+SAD->AD_GRUPO+" do Fornecedor "+SAD->AD_FORNECE+"-"+SAD->AD_LOJA+" ("+AllTrim(SAD->AD_NOMEFOR)+"), está "+cMens+". ","AVALIAÇÃO") 
EndIf 

// retorna area original
RestArea(aAreaSC7)
RestArea(aArea)

Return (cGrupCri)   