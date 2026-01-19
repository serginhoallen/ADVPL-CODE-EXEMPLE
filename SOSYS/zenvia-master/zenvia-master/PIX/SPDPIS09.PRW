#INCLUDE 'RWMAKE.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH' 
#INCLUDE 'fileio.ch'
#INCLUDE 'PROTHEUS.CH'

// #################################################################################################
// Sosys Business Insight                                                                         ##
// ---------------------------------------------------------------------------------------------- ##
// Fonte: SPDPIS09.PRW                                                                            ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada  	                                ##
// ---------------------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                                            ##
// Data......: 09/02/2021                                                                         ##
// Objetivo..: Permite adicionar linhas nos registros F100, 0150, 0500 e 0600 do SPED PIS/COFINS. ##
// #################################################################################################

User Function SPDPIS09()

   Local _cFilial  := PARAMIXB[1]
   Local _dDataIni := PARAMIXB[2]   
   Local _dDataFim := PARAMIXB[3]  
   Local aRetF100  := {}
   Local aNotas    := {}
   Local aVetSE1   := {}
   Local lTemNota  := .F.
   Local dData     := STOD("20151101")  
   Local cSql      := ""

   Private lMsErroAuto := .F.

   // ----------------------------------------------------------------------------------- ##
   // REGISTRO F0100                                                                      ##
   // Pesquisa as notas fiscais de Série SVA e que tenham TES com o campo F4_DUPLIC = "N" ##
   // ----------------------------------------------------------------------------------- ##
   If Select("T_SD2") > 0
      T_SD2->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT SD2.D2_FILIAL ,"
   cSql += "       SD2.D2_DOC    ,"
   cSql += "       SD2.D2_SERIE  ,"
   cSql += "       SD2.D2_EMISSAO,"
   cSql += "       SD2.D2_CLIENTE,"
   cSql += "       SD2.D2_LOJA   ,"
   cSql += "       SA1.A1_NOME   ,"
   cSql += "       SD2.D2_COD    ,"
   cSql += "       SD2.D2_TES    ,"
   cSql += "       SD2.D2_TOTAL  ,"
   cSql += "       SD2.D2_BASIMP5,"
   cSql += "       SD2.D2_BASIMP6,"
   cSql += "       SD2.D2_ALQIMP5,"
   cSql += "       SD2.D2_ALQIMP6,"   
   cSql += "       SD2.D2_VALIMP5,"
   cSql += "       SD2.D2_VALIMP6,"
   cSql += "       SB1.B1_CTACLIE,"
   cSql += "       SB1.B1_CTACUST,"
   cSql += "       SF4.F4_DUPLIC ,"
   cSql += "      (SELECT F2_VALBRUT"
   cSql += "         FROM " + RetSqlName("SF2") 
   cSql += "        WHERE F2_FILIAL  = SD2.D2_FILIAL"
   cSql += "          AND F2_DOC     = SD2.D2_DOC"
   cSql += "          AND F2_SERIE   = SD2.D2_SERIE"
   cSql += "          AND F2_CLIENTE = SD2.D2_CLIENTE"
   cSql += "          AND F2_LOJA    = SD2.D2_LOJA"
   cSql += "          AND D_E_L_E_T_ = '') AS F2_VALBRUT" 
   cSql += "  FROM " + RetSqlName("SD2") + " SD2 "
   cSql += "  LEFT JOIN " + RetSqlName("SF4") + " SF4 ON SF4.F4_FILIAL = ''"
   cSql += "                                  AND SF4.F4_CODIGO        = SD2.D2_TES"
   cSql += "	                               AND SF4.D_E_L_E_T_       = ''"
   cSql += "  LEFT JOIN " + RetSqlName("SB1") + " SB1 ON SB1.B1_FILIAL = ''"
   cSql += "                                  AND SB1.B1_COD           = SD2.D2_COD"
   cSql += "	                               AND SB1.D_E_L_E_T_       = '',"
   cSql += "       " + RetSqlName("SA1") + " SA1  "
   cSql += " WHERE SD2.D2_FILIAL   = '" + Alltrim(xFilial("SD2")) + "'"
   cSql += "   AND SD2.D2_EMISSAO >= '" + Dtos(_dDataIni) + "'"
   cSql += "   AND SD2.D2_EMISSAO <= '" + Dtos(_dDataFim) + "'"
   cSql += "   AND SD2.D2_SERIE    = 'SVA'"
   cSql += "   AND SD2.D_E_L_E_T_  = ''"
   cSql += "   AND SF4.F4_DUPLIC   = 'N'"
   cSql += "   AND SA1.A1_COD      = SD2.D2_CLIENTE"
   cSql += "   AND SA1.A1_LOJA     = SD2.D2_LOJA"
   cSql += "   AND SA1.D_E_L_E_T_  = ''"

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SD2", .T., .T. )

   If T_SD2->( EOF() )
      aRetF100 := {}
      Return aRetF100
   Endif

   // Gera os registros F100
   T_SD2->( DbGoTop() )

   WHILE !T_SD2->( EOF() )
   
      // Carrega o array aRetF100 com os documentos a serem incluídos no registro do Sped F100

      _DOperacao   := "Operação referente a NF nº " + Alltrim(T_SD2->D2_DOC) + " Série: " + Alltrim(T_SD2->D2_SERIE)
      _DataEmissao := STOD(T_SD2->D2_EMISSAO)

      Aadd( aRetF100, { 'F100'            ,; // F100 - 01 - REG
                        '1'               ,; // F100 - 02 - IND_OPER ( 0 - Entrada, > 0 - Saida )
                        T_SD2->D2_CLIENTE ,; // F100 - 03 - COD_PART (Entrada= SA2->A2_COD, Saida= SA1->A1_COD)
                        ''                ,; // F100 - 04 - COD_ITEM
                        _DataEmissao      ,; // F100 - 05 - DT_OPER
                        T_SD2->D2_TOTAL   ,; // F100 - 06 - VL_OPER
                        '01'              ,; // F100 - 07 - CST_PIS (01 - Tributada com alíquota básica, 02 - Diferenciada)
                        T_SD2->D2_BASIMP6 ,; // F100 - 08 - VL_BC_PIS
                        T_SD2->D2_ALQIMP6 ,; // F100 - 09 - ALIQ_PIS
                        T_SD2->D2_VALIMP6 ,; // F100 - 10 - VL_PIS
                        '01'              ,; // F100 - 11 - CST_COFINS  ** Ver com Fernanda
                        T_SD2->D2_BASIMP5 ,; // F100 - 12 - VL_BC_COFINS
                        T_SD2->D2_ALQIMP5 ,; // F100 - 13 - ALIQ_COFINS
                        T_SD2->D2_VALIMP5 ,; // F100 - 14 - VL_COFINS
                        ''                ,; // F100 - 15 - NAT_BC_CRED
                        ''                ,; // F100 - 16 - IND_ORIG_CRED
                        T_SD2->B1_CTACLIE ,; // F100 - 17 - COD_CTA
                        ''                ,; // F100 - 18 - COD_CCUS
                        _DOperacao        ,; // F100 - 19 - DESC_DOC_OPER
                        ''                ,; // F100 - 20 - LOJA (Entarada = SA2->A2_LOJA, Saida = SA1->A1_LOJA)
                        ''                ,; // F100 - 21 - INDICE DE CUMULATIVIDADE( 0 - Cumulativo, 1 - Nao cumultivo )
                        ''                ,; // 0150 - 02 - COD_PART
                        ''                ,; // 0150 - 03 - NOME
                        ''                ,; // 0150 - 04 - COD_PAIS
                        ''                ,; // 0150 - 05 - CNPJ
                        ''                ,; // 0150 - 06 - CPF
                        ''                ,; // 0150 - 07 - IE
                        ''                ,; // 0150 - 08 - COD_MUN
                        ''                ,; // 0150 - 09 - SUFRAMA
                        ''                ,; // 0150 - 10 - END
                        ''                ,; // 0150 - 11 - NUM
                        ''                ,; // 0150 - 12 - COMPL
                        ''                ,; // 0150 - 13 - BAIRRO
                        ''                ,; // 0500 - 02 - DT_ALT
                        ''                ,; // 0500 - 03 - COD_NAT_CC
                        ''                ,; // 0500 - 04 - IND_CTA
                        ''                ,; // 0500 - 05 - NIVEL
                        ''                ,; // 0500 - 06 - COD_CTA
                        ''                ,; // 0500 - 07 - NOME_CTA
                        ''                ,; // 0500 - 08 - COD_CTA_REF
                        ''                ,; // 0500 - 09 - CNPJ_EST
                        ''                ,; // Codigo da tabela da Natureza da Receita.
                        ''                ,; // Codigo da Natureza da Receita
                        ''                ,; // Grupo da Natureza da Receita
                        ''                ,; // Dt.Fim Natureza da Receita
                        ''                ,; // 0600 - 02 - DT_ALT
                        ''                ,; // 0600 - 03 - COD_CCUS
                        ''                ,; // 0600 - 04 - CCUS
                        'SA1'             }) // SA1 para considerar cadastro de cliente, ou SA2 para considerar cadastro de Fornecedor
      T_SD2->( DbSkip() )

   EndDo

   // Inclui Registros F100 para documentos que estejam EXCLUÍDO (D_E_L_E_T_ = '*') em que o mês/ano da data de exclusão seja 
   // superior ao mês/ano da data de emissão da noat fiscal
   If Select("T_SD2") > 0
      T_SD2->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT SD2.D2_FILIAL ,"       
   cSql += "       SD2.R_E_C_D_E_L_ AS REGDEL,"
   cSql += "       SD2.D2_DOC    ,"       
   cSql += "       SD2.D2_SERIE  ,"       
   cSql += "       SD2.D2_EMISSAO,"       
   cSql += "       SD2.D2_CLIENTE,"       
   cSql += "       SD2.D2_LOJA   ,"       
   cSql += "       SA1.A1_NOME   ,"       
   cSql += "       SD2.D2_COD    ,"       
   cSql += "       SD2.D2_TES    ,"       
   cSql += "       SD2.D2_TOTAL  ,"       
   cSql += "       SD2.D2_BASIMP5,"       
   cSql += "       SD2.D2_BASIMP6,"       
   cSql += "       SD2.D2_ALQIMP5,"       
   cSql += "       SD2.D2_ALQIMP6,"       
   cSql += "       SD2.D2_VALIMP5,"       
   cSql += "       SD2.D2_VALIMP6,"       
   cSql += "       SB1.B1_CTACLIE,"       
   cSql += "       SB1.B1_CTACUST,"       
   cSql += "      (SELECT F2_VALBRUT"         
   cSql += "         FROM " + RetSqlName("SF2")
   cSql += "        WHERE F2_FILIAL  = SD2.D2_FILIAL"          
   cSql += "          AND F2_DOC     = SD2.D2_DOC"          
   cSql += "          AND F2_SERIE   = SD2.D2_SERIE"          
   cSql += "          AND F2_CLIENTE = SD2.D2_CLIENTE"          
   cSql += "          AND F2_LOJA    = SD2.D2_LOJA) AS F2_VALBRUT,"
   cSql += "      (SELECT F2_DTEXCL"
   cSql += "         FROM " + RetSqlName("SF2")
   cSql += "        WHERE F2_FILIAL  = SD2.D2_FILIAL"          
   cSql += "          AND F2_DOC     = SD2.D2_DOC"          
   cSql += "          AND F2_SERIE   = SD2.D2_SERIE"          
   cSql += "          AND F2_CLIENTE = SD2.D2_CLIENTE"          
   cSql += "          AND F2_LOJA    = SD2.D2_LOJA) AS F2_DTEXCL"
   cSql += "  FROM " + RetSqlName("SD2") + " SD2 "
   cSql += "        LEFT JOIN " + RetSqlName("SB1") + " SB1 ON SB1.B1_FILIAL  = ''"                                  
   cSql += "                            AND SB1.B1_COD     = SD2.D2_COD"
   cSql += "                            AND SB1.D_E_L_E_T_ = '',"       
   cSql += "      " + RetSqlName("SA1") + " SA1 "   
   cSql += " WHERE SD2.D2_FILIAL   = '" + Alltrim(xFilial("SD2")) + "'"
   cSql += "   AND SD2.D2_EMISSAO >= '" + Dtos(_dDataIni) + "'"
   cSql += "   AND SD2.D2_EMISSAO <= '" + Dtos(_dDataFim) + "'"
   cSql += "   AND SD2.D2_SERIE    = 'SVA'"   
   cSql += "   AND SD2.D_E_L_E_T_ <> ''"
   cSql += "   AND SA1.A1_COD      = SD2.D2_CLIENTE"   
   cSql += "   AND SA1.A1_LOJA     = SD2.D2_LOJA"   
   cSql += "   AND (SELECT F2_DTEXCL"
   cSql += "         FROM " + RetSqlName("SF2")
   cSql += "        WHERE F2_FILIAL  = SD2.D2_FILIAL"
   cSql += "          AND F2_DOC     = SD2.D2_DOC"          
   cSql += "          AND F2_SERIE   = SD2.D2_SERIE"          
   cSql += "          AND F2_CLIENTE = SD2.D2_CLIENTE"          
   cSql += "          AND F2_LOJA    = SD2.D2_LOJA) <> ''"

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SD2", .T., .T. )

   // Gera os registros F100
   T_SD2->( DbGoTop() )

   WHILE !T_SD2->( EOF() )
    
      // Verifica se o registro pode ser considerado ou não pela regra
      If SUBSTR(T_SD2->F2_DTEXCL,05,02) + SUBSTRING(T_SD2->F2_DTEXCL,01,04) <= ;
         SUBSTR(T_SD2->D2_EMISSAO,05,02) + SUBSTR(T_SD2->D2_EMISSAO,01,04)
         T_SD2->( DbSkip() )   
         Loop
      Endif   

      // Carrega o array aRetF100 com os documentos a serem incluídos no registro do Sped F100
      _DOperacao   := "Operação referente a NF nº " + Alltrim(T_SD2->D2_DOC) + " Série: " + Alltrim(T_SD2->D2_SERIE)
      _DataEmissao := STOD(T_SD2->D2_EMISSAO)

      // Carrega o array aRetF100 
      Aadd( aRetF100, { 'F100'            ,; // F100 - 01 - REG
                        '1'               ,; // F100 - 02 - IND_OPER ( 0 - Entrada, > 0 - Saida )
                        T_SD2->D2_CLIENTE ,; // F100 - 03 - COD_PART (Entrada= SA2->A2_COD, Saida= SA1->A1_COD)
                        ''                ,; // F100 - 04 - COD_ITEM
                        _DataEmissao      ,; // F100 - 05 - DT_OPER
                        T_SD2->D2_TOTAL   ,; // F100 - 06 - VL_OPER
                        '01'              ,; // F100 - 07 - CST_PIS (01 - Tributada com alíquota básica, 02 - Diferenciada)
                        T_SD2->D2_BASIMP6 ,; // F100 - 08 - VL_BC_PIS
                        T_SD2->D2_ALQIMP6 ,; // F100 - 09 - ALIQ_PIS
                        T_SD2->D2_VALIMP6 ,; // F100 - 10 - VL_PIS
                        '01'              ,; // F100 - 11 - CST_COFINS  ** Ver com Fernanda
                        T_SD2->D2_BASIMP5 ,; // F100 - 12 - VL_BC_COFINS
                        T_SD2->D2_ALQIMP5 ,; // F100 - 13 - ALIQ_COFINS
                        T_SD2->D2_VALIMP5 ,; // F100 - 14 - VL_COFINS
                        ''                ,; // F100 - 15 - NAT_BC_CRED
                        ''                ,; // F100 - 16 - IND_ORIG_CRED
                        T_SD2->B1_CTACLIE ,; // F100 - 17 - COD_CTA
                        ''                ,; // F100 - 18 - COD_CCUS
                        _DOperacao        ,; // F100 - 19 - DESC_DOC_OPER
                        ''                ,; // F100 - 20 - LOJA (Entarada = SA2->A2_LOJA, Saida = SA1->A1_LOJA)
                        ''                ,; // F100 - 21 - INDICE DE CUMULATIVIDADE( 0 - Cumulativo, 1 - Nao cumultivo )
                        ''                ,; // 0150 - 02 - COD_PART
                        ''                ,; // 0150 - 03 - NOME
                        ''                ,; // 0150 - 04 - COD_PAIS
                        ''                ,; // 0150 - 05 - CNPJ
                        ''                ,; // 0150 - 06 - CPF
                        ''                ,; // 0150 - 07 - IE
                        ''                ,; // 0150 - 08 - COD_MUN
                        ''                ,; // 0150 - 09 - SUFRAMA
                        ''                ,; // 0150 - 10 - END
                        ''                ,; // 0150 - 11 - NUM
                        ''                ,; // 0150 - 12 - COMPL
                        ''                ,; // 0150 - 13 - BAIRRO
                        ''                ,; // 0500 - 02 - DT_ALT
                        ''                ,; // 0500 - 03 - COD_NAT_CC
                        ''                ,; // 0500 - 04 - IND_CTA
                        ''                ,; // 0500 - 05 - NIVEL
                        ''                ,; // 0500 - 06 - COD_CTA
                        ''                ,; // 0500 - 07 - NOME_CTA
                        ''                ,; // 0500 - 08 - COD_CTA_REF
                        ''                ,; // 0500 - 09 - CNPJ_EST
                        ''                ,; // Codigo da tabela da Natureza da Receita.
                        ''                ,; // Codigo da Natureza da Receita
                        ''                ,; // Grupo da Natureza da Receita
                        ''                ,; // Dt.Fim Natureza da Receita
                        ''                ,; // 0600 - 02 - DT_ALT
                        ''                ,; // 0600 - 03 - COD_CCUS
                        ''                ,; // 0600 - 04 - CCUS
                        'SA1'             }) // SA1 para considerar cadastro de cliente, ou SA2 para considerar cadastro de Fornecedor
      T_SD2->( DbSkip() )

   EndDo

Return aRetF100
