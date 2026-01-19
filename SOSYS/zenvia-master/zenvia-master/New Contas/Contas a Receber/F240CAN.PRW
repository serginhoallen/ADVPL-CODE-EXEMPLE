#INCLUDE "PROTHEUS.CH"

//**********************************************************************************
// SOSYS Business Insight                                                          *
// ------------------------------------------------------------------------------- *
// Referencia: F240CAN.PRW                                                         *
// Parâmetros: Nenhum                                                              *
// Tipo......: (X) Programa  ( ) Gatilho  (  ) Ponto de Entrada                    *
// ------------------------------------------------------------------------------- *
// Autor.....: Harald Hans Löschenkohl                                             *
// Data......: 11/01/2021                                                          *
// Objetivo..: Ponto de Entrada executado logo após a exclusão de Borderô Contas a *
//             Pagar. Objetivo desse PE, é excluir da tabela de LOG de Geração   e *
//             elaboração do arquivo de título os lançamentos referente ao Borderô *
//             excluído. Tabela de Log - ZZ2                                       *
// Parâmetros: Sem Parâmetros                                                      * 
//**********************************************************************************

User Function F240CAN

   Local cSql := ""

   If Select("T_ZZ2") > 0
      T_ZZ2->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT ZZ2_FILIAL,"
   cSql += "       ZZ2_DATA  ,"
   cSql += "       ZZ2_HORA  ,"
   cSql += "       ZZ2_USUA  ,"
   cSql += "       ZZ2_BORD  ,"
   cSql += "       ZZ2_TITU  ,"
   cSql += "       ZZ2_PREF  ,"
   cSql += "       ZZ2_PARC  ,"
   cSql += "       ZZ2_FORN  ,"
   cSql += "       ZZ2_LOJA  ,"
   cSql += "       ZZ2_ARQU  ,"
   cSql += "       R_E_C_N_O_ AS REGZZ2"
   cSql += "  FROM " + RetSqlName("ZZ2")
   cSql += " WHERE ZZ2_FILIAL = '" + Alltrim(cFilAnt)         + "'"
   cSql += "   AND ZZ2_BORD   = '" + Alltrim(MV_PAR01)        + "'"
   cSql += "   AND ZZ2_TITU   = '" + Alltrim(SEA->EA_NUM)     + "'"
   cSql += "   AND ZZ2_PREF   = '" + Alltrim(SEA->EA_PREFIXO) + "'"
   cSql += "   AND ZZ2_PARC   = '" + Alltrim(SEA->EA_PARCELA) + "'"
   cSql += "   AND ZZ2_FORN   = '" + Alltrim(SEA->EA_FORNECE) + "'"
   cSql += "   AND ZZ2_LOJA   = '" + Alltrim(SEA->EA_LOJA)    + "'"
   cSql += "   AND D_E_L_E_T_ = ''"

   cSql := ChangeQuery(cSql)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSql),"T_ZZ2",.T.,.T.)   

   If !T_ZZ2->( EOF() )
      
      DbSelectArea("ZZ2")
      DbSetorder(1)
      DbGoTo( T_ZZ2->REGZZ2 )
      RecLock("ZZ2", .F.)
      ZZ2->( dbDelete() )
      MsUnLock()           
   Endif

   dbSelectArea("SEA")

Return(.T.)
