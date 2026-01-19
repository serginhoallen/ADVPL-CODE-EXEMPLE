#INCLUDE "TBICONN.CH"
#INCLUDE "Protheus.Ch"
#INCLUDE "TOTVS.Ch"

//**********************************************************************************
// ZENVIA LTDA                                                                     *
// ------------------------------------------------------------------------------- *
// Referencia: PESQCTAF.PRW                                                        *
// Parâmetros: Nenhum                                                              *
// Tipo......: (X) Programa  ( ) Gatilho  (  ) Ponto de Entrada                    *
// ------------------------------------------------------------------------------- *
// Autor.....: Harald Hans Löschenkohl                                             *
// Data......: 01/12/2020                                                          *
// Objetivo..: Programa que retorna o ED_CTAFORN para Lançamento Padrão            *
// Parâmetros: cCodNat - Nº da Natureza a ser pesquisada                           *
//**********************************************************************************

User Function PESQCTAF(kFilial)

   Local cRetorno  := "" 

   
   If Funname() == "MATA103"
      If !Empty(cNatureza)
         
         If Select("T_SED") > 0
         T_SED->( dbCloseArea() )
         EndIf

         cSql := " SELECT SED.ED_CTAFORN FROM " + RetSqlName("SED") +" SED " 
         cSql += " WHERE SED.ED_CODIGO ='" +AllTrim(cNatureza)+ "' " 
         cSql += " AND ED_FILIAL = '" + Substr(kFilial,01,02) + "'"
         cSql += " AND SED.D_E_L_E_T_ = ''" 

         cSql := ChangeQuery( cSql )
         DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SED", .T., .T. )
         
         If T_SED->( EOF() )
            cRetorno := ""
         else
            If Empty(Alltrim(T_SED->ED_CTAFORN))
               cRetorno := "2010105"
            Else
               cRetorno := T_SED->ED_CTAFORN
            Endif
         Endif

      Endif
   Else 
      If Select("T_SED") > 0
         T_SED->( dbCloseArea() )
      EndIf

      cSql := "SELECT SE2.E2_NATUREZ,"
      cSql += "       SED.ED_CTAFORN "
      cSql += "  FROM " + RetSqlName("SE2") + " SE2, "
      cSql += "       " + RetSqlName("SED") + " SED  "
      cSql += "   WHERE SE2.E2_FILIAL  = '" + Substr(kFilial,01,02) + "'"
      cSql += "   AND SE2.E2_NUM     = '" + Alltrim(SD1->D1_DOC)   + "'"
      cSql += "   AND SE2.E2_PREFIXO = '" + Alltrim(SD1->D1_SERIE)       + "'"
      cSql += "   AND SE2.E2_FORNECE = '" + Alltrim(SD1->D1_FORNECEDOR)  + "'"
      cSql += "   AND SE2.E2_LOJA    = '" + Alltrim(SD1->D1_LOJA)        + "'"
      cSql += "   AND SE2.D_E_L_E_T_ = ''"
      cSql += "   AND SED.ED_FILIAL  = SE2.E2_FILIAL "
      cSql += "   AND SED.ED_CODIGO  = SE2.E2_NATUREZ"
      cSql += "   AND SED.D_E_L_E_T_ = ''" 

      cSql := ChangeQuery( cSql )
      DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SED", .T., .T. )
      
      If T_SED->( EOF() )
         cRetorno := ""
      Else
         If Empty(Alltrim(T_SED->ED_CTAFORN))
            cRetorno := "2010105"
         Else
            cRetorno := T_SED->ED_CTAFORN
         Endif   
      Endif
   Endif

Return cRetorno
