//{IX} ================================================================================31/08/20
//{IX} 000022 = User Function MT120APV()
//{IX} ================================================================================
#include "Protheus.ch"
#INCLUDE 'RWMAKE.CH'
#INCLUDE "TOTVS.CH"
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA                                                           ##
// ------------------------------------------------------------------------------- ##
// Referencia: MT120APV.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 10/08/2020                                                          ##
// Objetivo..: Buscar na tabela SAL o codigo do grupo de aprovadores de acordo com ##
//           : o centro de custo do pedido (Chamado 48568)                         ##
//           :                                                                     ##
// ##################################################################################
User Function MT120APV()
   Local aAlias  := GetArea()
   Local cQuery  := ""
   Local cRet    := Nil
   Local cCodEmp := FWCodEmp()
   If Type("PARAMIXB") == "U" .and. cCodEmp=='02'  // somente conesul
      // se não recebeu parametros entao foi chamado do pedido de compras e o SC7 está posicionado
      // neste ponto qualquer retorno diferente de CARACTERE será ignorado pelo protheus
      If !Empty(sc7->c7_cc) .or. !Empty(sc7->c7_LOCAL)
         cQuery := "SELECT AL_COD, AL_CCUSTOS, AL_ARMAZ From " + RetSqlname("SAL")
         cQuery += "WHERE AL_FILIAL = '" + xFilial("SAL") + "' "
         cQuery += "   AND D_E_L_E_T_ = ' ' "
         cQuery := ChangeQuery(cQuery)
         dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "XSAL", .F., .T. )
         DBGOTOP()
         DO WHILE !EOF()
            IF !EMPTY(SC7->C7_CC) .AND. LEFT(SC7->C7_CC,4)$XSAL->AL_CCUSTOS
               cRet := XSAL->(AL_COD)
               EXIT
            ELSEIF !EMPTY(SC7->C7_LOCAL) .AND. SC7->C7_local$XSAL->AL_ARMAZ
               cRet := XSAL->(AL_COD)
               EXIT
            EndIf
            DBSKIP()
         ENDDO
         dbclosearea()
      EndIf
      RestArea(aAlias)
   EndIf
Return cRet
