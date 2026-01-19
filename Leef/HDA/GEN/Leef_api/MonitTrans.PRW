#include "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE "RWMAKE.CH"
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                                    ##
// ------------------------------------------------------------------------------- ##
// Referencia: RDMONITor.PRW                                                       ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | DANIEL ASSIS                                      ##
// Data......: 04/01/2021                                                          ##
// Objetivo..: Tela Monitor Transação API                                          ##
//           :                                                                     ##
// ##################################################################################
User function RDMNT(cCmpMcro)
   Private cPerg     := "RDMNT"
   Private cCadastro := "Monitor Transações RD Station - API "
   Private cCli:= '' 
   /*
   if valtype(cCmpMcro) <> "U" 
      cCli:= &cCmpMcro
   endif
   */
   ValidPerg(cPerg)
   If Pergunte(cPerg, .T.)
      montaTela(cCli)
   EndIf
Return

Static Function montaTela(cCli)
   Local aCores   := {}
   Local aIndArq  := {}
   PRIVATE cCondicao := ""
   CHKFILE("ZRD")
   cCondicao := "ZRD_FILIAL == '" + xFilial("ZRD") + "' "
   If !Empty(MV_PAR01) 
       cTipoPar:=ValType(MV_PAR01)
       cCondicao += ".AND. ZRD_DATA >= ctod('"+dtoc(MV_PAR01)+"') .AND. ZRD_DATA <=ctod('" + dtoc(MV_PAR02) + "') "
   endif 
   /*
   if alltrim(cCli)<> ''  
       cCondicao += ".AND. (ZRD_COD = '"+cCli+"') " 
   endif
  */
   aRotina := SLMenu()
   aCores  := {;
   {"empty(ZRD_STATUS)", 'DISABLE'   },; 
   {"!(empty(ZRD_STATUS))", 'ENABLE' } } 
   Eval({|| FilBrowse("ZRD", @aIndArq, @cCondicao)})
   mBrowse(6, 1, 20, 60, "ZRD",,,,,,aCores,/*cTopFun*/,/*cBotFun*/,/*nFreeze*/,/*bParBloco*/,/*lNoTopFilter*/,.F.,.F.,)
   EndFilBrw("ZRD", aIndArq)
Return NIL

Static Function ValidPerg(cPergs)
   Local aPerg := {}
   If cPergs == "RDMNT"
   	aadd(aPerg, {'01','Data  De?'	           ,'','','mv_ch01','D',10,0,,'G','','MV_PAR01',''   ,'','','',''   ,'','','','','','','','','','S','','',''})
	   aadd(aPerg, {'02','Data  Ate?'           ,'','','mv_ch02','D',10,0,,'G','','MV_PAR02',''   ,'','','',''   ,'','','','','','','','','','S','','',''})
   EndIf
   U_RDSX1(aPerg, cPergs)
Return Nil

Static Function SLMenu()
   Private aRotina := {}
   aadd(aRotina, {"Pesquisar"      , "AxPesqui"  , 0, 1,0,.F.})
   aadd(aRotina, {"Visualizar"     , "AxVisual"  , 0, 2})
   aadd(aRotina, {"Legenda"        , "U_SLTLEG" , 0, 2})
 //  aadd(aRotina, {"Teste Owner"    , "U_RDGET('assis@leef.com.br')" , 0, 2})
Return aRotina


User Function SLTLEG()
   Local aLegenda := {}
   Aadd(aLegenda, {"ENABLE"  , "Transação OK!"})
   Aadd(aLegenda, {"DISABLE" , "Erro na Transação."})
   BrwLegenda(cCadastro, "Legenda", aLegenda)
Return Nil

