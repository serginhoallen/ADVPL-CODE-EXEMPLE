//{IX} ================================================================================
//{IX} 000021 = User Function FA60CAN2()
//{IX} ================================================================================
#include "protheus.ch"
///*
//O ponto de entrada será executado após gravar o SE1 (restauração) no estorno do borderô.
//*/
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: FA60CAN2.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 14/01/2019                                                          ##
// Objetivo..: Deletar/Cancelar um título enviado para o Speed Leef                ##
//           :                                                                     ##
// ##################################################################################
User Function FA60CAN2()
   Local aAlias    := GetArea()
   Local cFunCham  := AllTrim(Upper(ProcName(2)))
   Local cNumDoc   := ""
   Local cIdSpeed  := ""
   If cFunCham != "FA060CANC"
      Return
   EndIf
   If Select("SE1") > 0 .And. Empty(SE1->E1_NUMBOR)
      dbSelectArea("YA1")
      dbSetOrder(1)
      If dbSeek(SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)
         cNumDoc  := YA1->YA1_NRDOC
         cIdSpeed := YA1->YA1_SPEED
         If U_SPEEDBAI(cNumDoc, cIdSpeed)
            // ## Título Excluído
         EndIf
      EndIf
   EndIf
   RestArea(aAlias)
Return
