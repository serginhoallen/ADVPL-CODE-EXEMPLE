//{IX} ================================================================================
//{IX} 000027 = User function M460NOTA()
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
///*
//
//Ponto de entrada 'M460NOTA', executado ao final do processamento de todas as
//notas fiscais selecionadas na markbrowse e recebe como
//parametro o alias da tabela.
//
//*/
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: M460NOTA.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 11/12/2019                                                          ##
// Objetivo..: Mostrar tela com o status dos títulos transmitidos para a           ##
//           : SPEEDLEEF via Prep. Documento de Saida (MATA460A)                   ##
// ##################################################################################
User function M460NOTA()
   Local aAlias := GetArea()
   // Local lRem   := .F.
   /*
   If ProcName(2) == "MA460NOTA"
      If U_SPEEDPRM() //## Se existe Remessas Pendentes
         lRem := U_SPEEDREV()
      EndIf
      If !lRem
         U_SPEEDTMB() // Função responsável por mostrar tela com os titulos
      EndIf
   EndIf
   */
   RestArea(aAlias)
Return
