#INCLUDE "PROTHEUS.CH"

//**********************************************************************************
// ZENVIA LTDA                                                                     *
// ------------------------------------------------------------------------------- *
// Referencia.: ACERTAMOTBX.PRW                                                    *
// ParÃ¢metros: Nenhum                                                             *
// Tipo.......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                    *
// ------------------------------------------------------------------------------- *
// Autor.....: Harald Hans Löschenkohl                                             *
// Data......: 13/01/2021                                                          *
// Objetivo..: Programa que acerta o motivo da baixa para Baixas Dedutíveis        *
//**********************************************************************************

User Function ACERTAMOTBX()

   Local cSql      := ""
   
   If !MsgYesNo( "Esse programa tem por objetivo, corrigir o motivo da baixa dos registros das Baixas Total Voice. Confirma a execução desse programa?", "ATENÇÃO!" )
      Return(.T.)
   Endif   

   If Select("T_SE1") > 0
      T_SE1->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT SE1.E1_FILIAL ," 
   cSql += "       SE1.E1_FILORIG,"
   cSql += "       SE1.E1_NUM    ,"
   cSql += "       SE1.E1_PREFIXO,"
   cSql += "       SE1.E1_PARCELA,"
   cSql += "       SE1.E1_BAIXA  ,"
   cSql += "       SE1.E1_CLIENTE,"
   cSql += "       SE1.E1_LOJA   ,"   
   cSql += "       SE1.E1_HIST   ,"
   cSql += "       SE1.E1_ZENMTBX,"
   cSql += "       SE1.R_E_C_N_O_ AS REGSE1,"
   cSql += "       SE5.E5_FILIAL ,"
   cSql += "       SE5.E5_NUMERO ,"
   cSql += "       SE5.E5_PREFIXO,"
   cSql += "       SE5.E5_PARCELA,"
   cSql += "       SE5.E5_CLIFOR ,"
   cSql += "       SE5.E5_LOJA   ,"
   cSql += "       SE5.E5_MOTBX  ,"
   cSql += "       SE5.R_E_C_N_O_ AS REGSE5"
   cSql += "  FROM " + RetSqlName("SE1") + " SE1, "
   cSql += "       " + RetSqlName("SE5") + " SE5  "
   cSql += " WHERE SE1.E1_FILORIG = '" + Alltrim(cFilAnt) + "'"
   cSql += "   AND SE1.E1_HIST    = 'COBRANCA DED'"
   cSql += "   AND SE1.D_E_L_E_T_ = ''"
   cSql += "   AND SE5.E5_FILIAL  = SE1.E1_FILIAL"
   cSql += "   AND SE5.E5_NUMERO  = SE1.E1_NUM"
   cSql += "   AND SE5.E5_PREFIXO = SE1.E1_PREFIXO"
   cSql += "   AND SE5.E5_PARCELA = SE1.E1_PARCELA"
   cSql += "   AND SE5.E5_CLIFOR  = SE1.E1_CLIENTE"
   cSql += "   AND SE5.E5_LOJA    = SE1.E1_LOJA"
   cSql += "   AND SE5.E5_MOTBX   = 'RDE'"
   cSql += "   AND SE5.E5_DATA    = SE1.E1_BAIXA"
   cSql += "   AND SE5.D_E_L_E_T_ = ''"

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SE1", .T., .T. )

   If T_SE1->( EOF() )
      MsgAlert("Não existem dados a serem alterados. Verifique!")
      Return(.T.)
   Endif

   T_SE1->( DbGoTop() )

   WHILE !T_SE1->( EOF() )

      // Acerta o campo E1_ZENMTBX com DED
      DbSelectArea("SE1")
      DbSetorder(1)
      DbGoTo( T_SE1->REGSE1 )
      RecLock("SE1", .F.)
      SE1->E1_ZENMTBX := "DED"
      MsUnLock()           

      // Acerta o Motivo da baixa na tabela SE5 - Movimentação Bancária
      DbSelectArea("SE5")
      DbSetorder(1)
      DbGoTo( T_SE1->REGSE5 )
      RecLock("SE5", .F.)
      SE5->E5_MOTBX := "DED"
      MsUnLock()           

      T_SE1->( DbSkip() )

   ENDDO   

   MsgAlert("Alterações efetuadas com sucesso!")

Return(.T.)







