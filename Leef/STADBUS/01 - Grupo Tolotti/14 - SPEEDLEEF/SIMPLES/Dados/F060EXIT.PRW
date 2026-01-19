//{IX} ================================================================================
//{IX} 000027 = User function F060EXIT()
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
///*
//A função F060EXIT é utilizada em 03 (três) momentos no Sistema:
//
//na geração do borderô,
//no cancelamento da geração, e
//após a transferência.
//*/
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: F060EXIT.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 25/11/2019                                                          ##
// Objetivo..: Mostrar tela com o status dos títulos transmitidos para a           ##
//           : SPEEDLEEF via bordero                                               ##
// ##################################################################################
User function F060EXIT()
   Local aAlias  := GetArea()
   Local lRem    := .F.
   If Alias() != "SE1"
      Return
   EndIf
   If ProcName(2) == "FA060BORDE"
      If U_SPEEDPRM() //## Se existe Remessas Pendentes
         lRem := U_SPEEDREV()
      EndIf
      If !lRem
         U_SPEEDTMB() // Função responsável por mostrar tela com os titulos transmitidos
      EndIf
   EndIf
   RestArea(aAlias)
Return
