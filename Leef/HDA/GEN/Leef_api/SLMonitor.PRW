#include "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "RWMAKE.CH"

#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                                    ##
// ------------------------------------------------------------------------------- ##
// Referencia: SLMonitor.PRW                                                       ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | DANIEL ASSIS                                      ##
// Data......: 04/01/2021                                                          ##
// Objetivo..: Tela Monitor de Clientes na API                                     ##
//           :                                                                     ##
// ##################################################################################
User function RDMONIT()
   Private cPerg     := "RDMONIT"
   Private cCadastro := "Monitor RD Station Clientes"
   ValidPerg(cPerg)
   If Pergunte(cPerg, .T.)
      montaTela()
   EndIf
Return

Static Function montaTela()
   Local aCores   := {}
   Local aIndArq  := {}
   PRIVATE cCondicao := ""
   cCondicao := "A1_FILIAL == '" + xFilial("SA1") + "' "
   If !Empty(MV_PAR01)
      If MV_PAR01 == 1
         cCondicao += ".AND. (empty(A1_RD_UUID)) "      // Somente Registrado na Rd
      endif
      aRotina := SLMenu()
      aCores  := {;
      {"empty(A1_RD_UUID)", 'DISABLE'   },; 
      {"!(empty(A1_RD_UUID))", 'ENABLE' } } 
      Eval({|| FilBrowse("SA1", @aIndArq, @cCondicao)})
      mBrowse(6, 1, 22, 75, "SA1",,,,,,aCores,/*cTopFun*/,/*cBotFun*/,/*nFreeze*/,/*bParBloco*/,/*lNoTopFilter*/,.F.,.F.,)
      EndFilBrw("SA1", aIndArq)
   Endif   
Return NIL

Static Function ValidPerg(cPergs)
   Local aPerg := {}
   If cPergs == "RDMONIT"
      aadd(aPerg, {'01','Filtrar Clientes ?','','','mv_ch01','N',01,0,,'C','','MV_PAR01','Sim'        ,'','','','Nao','','','','','','','','','','S','','',''})
   EndIf
   U_RDSX1(aPerg, cPergs)
Return Nil

Static Function SLMenu()
   Private aRotina := {}
   aadd(aRotina, {"Visualizar"     , "AxVisual"  , 0, 2})
   aadd(aRotina, {"Envia Contato para RD"       , "U_RDLEVA", 0, 2})
   aadd(aRotina, {"Log transação com RD"    , "U_RDMNT('SA1->A1_COD')", 0, 2})  // esta no MonitTrans.prw
   if retCodusr() == "000000"
      aadd(aRotina, {"Cadastro RD-API Token"         , "U_ZSLWIN", 0, 2})  // esta no Tela_Rd.prw
      aadd(aRotina, {"Importa RD (CSV)"       , "U_LECLIRD", 0, 2}) // ALTERADO DE RD_LECLI PARA LECLIRD 20/01/2021 ALINE
   endif
   aadd(aRotina, {"Legenda"        , "U_SLmLEG" , 0, 2})
Return aRotina

User Function SLmLEG()
   Local aLegenda := {}
   Aadd(aLegenda, {"ENABLE"  , "Cliente  na RD Station."})
   Aadd(aLegenda, {"DISABLE" , "Não está na RD Station."})
   BrwLegenda(cCadastro, "Legenda", aLegenda)
Return Nil


