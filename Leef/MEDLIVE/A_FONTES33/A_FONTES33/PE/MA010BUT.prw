//{IX} ================================================================================
//{IX} 000013 = User function MA010BUT(lIsMvc)
//{IX} ================================================================================
#include 'protheus.ch'
///*/{Protheus.doc} MA010BUT
////Ponto de entrada na rotina MATA010 que adiciona botões na tela de Cadastros
//@author Marcelo Alberto Lauschner
//@since 24/06/2018
//@version 1.0
//@return aButton , array , Vetor com os botões que serão adicionadas na Enchoice da tela de Cadastro
//@type User Function
///*/
User function MA010BUT(lIsMvc)
   Local aButton   := {}
   Local lIntSpark  := GetNewPar("MVSPARKINT",.T.)    // Criar o Parâmetro por Filial e alterar para .F. quando nesta filial não deve ser executado o WMS
   Local cTpPrdInt  := GetNewPar("MVSPARKTPI","ME#PA")  //  Criar o Parâmetro por Filial e editar os Tipos de Produtos que devem ser integrados
   Local cFilExeWms  := GetNewPar("MVSPARKFIL","01001001")   //  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS
   Default lIsMvc   := .F.
   // - Trecho original Castrillon - 15/12/2012
   If Type("INCLUI") = "U"
      Private INCLUI := .F.
   EndIf
   If Type("ALTERA") = "U"
      Private ALTERA := .F.
   EndIf
   If lIsMvc
      If lIntSpark .And. cFilAnt $ cFilExeWms .And. (Alltrim(SB1->B1_TIPO) $ cTpPrdInt) .And. RetCodUsr() $ GetNewPar("MVSPARKIFD","000000")
         Aadd(aButton,{"Consultar WMS Spark", "SALVAR", {|| U_AGWMSA05(SB1->B1_COD)},'Consultar posição de estoque do Produto no WMS Spark' } )
      Endif
   Else
      If lIntSpark .And. cFilAnt $ cFilExeWms .And. (Alltrim(SB1->B1_TIPO) $ cTpPrdInt) .And. RetCodUsr() $ GetNewPar("MVSPARKIFD","000000")
         Aadd(aButton,{"VERDE" ,{|| U_AGWMSA05(SB1->B1_COD)}  ,"Consulta WMS Spark"})
      Endif
   Endif
   If lIntSpark .And. cFilAnt $ cFilExeWms
      // Efetua a chamada da criação da tabela neste ponto de entrada para evitar problemas de Transação Ativa
      // se acionado pelo PE MT010INC ou MT010ALT
      // era StaticCall(AGWMSA02,sfCreateTbl)
      u_CrtTbl02()
   Endif
Return aButton
