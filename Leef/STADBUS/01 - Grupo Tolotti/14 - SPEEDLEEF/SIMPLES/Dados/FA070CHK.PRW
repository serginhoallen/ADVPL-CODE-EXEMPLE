//{IX} ================================================================================
//{IX} 000021 = User Function FA070CHK()
//{IX} ================================================================================
#include "Protheus.ch"
#INCLUDE 'RWMAKE.CH'
#INCLUDE "TOTVS.CH"
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: FA070CHK.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 18/06/2020                                                          ##
// Objetivo..: Bloquear a exclusão de baixas de titulos enviados para a SpeedLeef  ##
//           :                                                                     ##
// ##################################################################################
User Function FA070CHK()
   Local aAlias   := GetArea()
   Local cTxtUser := ""
   Local lRet     := .T.
   If !Empty(SE1->E1_IDSPEED)
      lRet     := .F.
      cTxtUser := "Título enviado para a Speed Leef. Não é possível realizar a baixa." + CRLF
      cTxtUser += "Situação: " + U_SPEEDSIT(Posicione("YA1", 2, SE1->E1_IDSPEED, "YA1_ITSSIT"))
      If !iSBlind()
         MsgBox(cTxtUser, "Speed Leef", "ALERT")
      Else
         Conout(FwNoAccent(cTxtUser))
      EndIf
   EndIf
   RestArea(aAlias)
Return lRet
