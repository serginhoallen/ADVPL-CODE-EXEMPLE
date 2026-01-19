#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH' 
#INCLUDE 'fileio.ch'
#INCLUDE "jpeg.ch"    

// -------------------------------------------------------------------------------------- //
// Sosys Business Insight                                                                 //
// -------------------------------------------------------------------------------------- //
// Fonte.....: ANALISE_EFD.PRW                                                            //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                        //
// -------------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                                    //
// Data......: 15/04/2021                                                                 //
// Objetivo..: Programa que gera consulta para realizar análise dos lançamentos EDF.      //
// -------------------------------------------------------------------------------------- //

USER FUNCTION ANALISE_EFD()

   Local lChumba     := .F.

   Private aTiposReg := {"1 - Pela Data de Exclusão","2 - Pela Data de Emissão"}
   Private aTipoData := {"1 - Emissão", "2 - Exclusão"}

   Private dDataIni  := Ctod("  /  /    ")
   Private dDataFim  := Ctod("  /  /    ")
   Private cNotaIni  := Space(09)
   Private cNotaFim  := Space(09)
   Private cSerie 	 := Space(03)

   Private cComboBx1
   Private cComboBx2   
   Private oGet1
   Private oGet2
   Private oGet3
   Private oGet4
   Private oGet5

   Private oVerde    := LoadBitmap(GetResources(),'br_verde')
   Private oVermelho := LoadBitmap(GetResources(),'br_vermelho')
   Private oAzul     := LoadBitmap(GetResources(),'br_azul')
   Private oAmarelo  := LoadBitmap(GetResources(),'br_amarelo')
   Private oPreto    := LoadBitmap(GetResources(),'br_preto')
   Private oLaranja  := LoadBitmap(GetResources(),'br_laranja')
   Private oCinza    := LoadBitmap(GetResources(),'br_cinza')
   Private oBranco   := LoadBitmap(GetResources(),'br_branco')
   Private oPink     := LoadBitmap(GetResources(),'br_pink')
   Private oCancel   := LoadBitmap(GetResources(),'br_cancel')
   Private oEncerra  := LoadBitmap(GetResources(),'br_marrom')

   Private aBrowse  := {}
   Private oBrowse

   Private __RetornoP  := ""
   Private __Convenio  := ""
   Private __ChaveApli := ""
   Private __URLBoleto := ""
   Private __UrlToken  := ""
   Private __BaseToken := ""

   Private oDlg

   aAdd( aBrowse, { "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })

   DEFINE MSDIALOG oDlg TITLE "Consulta Documentos - Análise EFD" FROM C(183),C(002) TO C(620),C(1000) PIXEL

   @ C(206),C(005) Jpeg FILE "br_verde.png"    Size C(009),C(009) PIXEL NOBORDER OF oDlg
   @ C(206),C(095) Jpeg FILE "br_vermelho.png" Size C(009),C(009) PIXEL NOBORDER OF oDlg

   @ C(206),C(017) Say "Documentos Válidos"    Size C(071),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(206),C(108) Say "Documentos Deletados"  Size C(092),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(005),C(005) Say "Data de"       Size C(024),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(042) Say "Data até"      Size C(024),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(082) Say "Tipo de Data"  Size C(036),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(133) Say "NF de"         Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(171) Say "NF até"        Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(210) Say "Série"         Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(231) Say "Tipo Exclusão" Size C(039),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(014),C(005) MsGet oGet1 Var             dDataIni  Size C(032),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(014),C(043) MsGet oGet2 Var             dDataFim  Size C(032),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(014),C(082) ComboBox    cComboBx1 Items aTipoData Size C(046),C(010) PIXEL OF oDlg ON CHANGE ( IIF(Substr(cComboBx1,01,01) == "2", lChumba := .T., lChumba := .F.) )
   @ C(014),C(133) MsGet oGet3 Var             cNotaIni  Size C(032),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(014),C(171) MsGet oGet4 Var             cNotaFim  Size C(032),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(014),C(210) MsGet oGet5 Var             cSerie    Size C(015),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(014),C(231) ComboBox    cComboBx2 Items aTiposReg Size C(072),C(010) PIXEL OF oDlg When lChumba

   @ C(014),C(309) Button "Pesquisar" Size C(037),C(009) PIXEL OF oDlg ACTION( CarregaAnalise() )
   @ C(203),C(421) Button "Excel"     Size C(037),C(012) PIXEL OF oDlg ACTION( GeraSaidaExcelEFD() )
   @ C(203),C(461) Button "Voltar"    Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

   oBrowse := TCBrowse():New( 035 , 005, 633, 220,,{'Legenda'          ,;  // 01
                                                    'Filial'           ,;  // 02
                                                    'Nº Documento'     ,;  // 03
                                                    'série'            ,;  // 04
                                                    'Data Emissão'     ,;  // 05
                                                    'Produto'          ,;  // 06
                                                    'Nome Produto'     ,;  // 07
                                                    'Total Produto'    ,;  // 08
                                                    'Valor Desconto'   ,;  // 09
                                                    '% Desconto'       ,;  // 10
                                                    'TES'              ,;  // 11
                                                    'Gera Dupli'       ,;  // 12
                                                    'NFSe transmitida' ,;  // 13
                                                    'Nfs Subst'        ,;  // 14
                                                    'Prefixo'          ,;  // 15
                                                    'Cód. Cliente'     ,;  // 16
                                                    'Nome Cliente'     ,;  // 17
                                                    'Contrato'         ,;  // 18
                                                    'Data Exclusão'    ,;  // 19
                                                    'Usuário'          ,;  // 20
                                                    'Motivo'          },;  // 21
													{20,50,50,50},oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
   
   // Seta vetor para a browse
   oBrowse:SetArray(aBrowse) 

   // Monta a linha a ser exibina no Browse ##
   oBrowse:bLine := {||{ If(Alltrim(aBrowse[oBrowse:nAt,01]) == "1", oBranco  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "2", oVerde   ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "3", oPink    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "4", oAmarelo ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "5", oAzul    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "6", oLaranja ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "7", oPreto   ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "8", oVermelho,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "X", oCancel  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "9", oEncerra, "")))))))))),;                         
                         aBrowse[oBrowse:nAt,02],;
                         aBrowse[oBrowse:nAt,03],;
                         aBrowse[oBrowse:nAt,04],;
                         aBrowse[oBrowse:nAt,05],;
                         aBrowse[oBrowse:nAt,06],;
                         aBrowse[oBrowse:nAt,07],;
                         aBrowse[oBrowse:nAt,08],;
                         aBrowse[oBrowse:nAt,09],;
                         aBrowse[oBrowse:nAt,10],;
                         aBrowse[oBrowse:nAt,11],;
                         aBrowse[oBrowse:nAt,12],;
                         aBrowse[oBrowse:nAt,13],;
                         aBrowse[oBrowse:nAt,14],;
                         aBrowse[oBrowse:nAt,15],;
                         aBrowse[oBrowse:nAt,16],;
                         aBrowse[oBrowse:nAt,17],;
                         aBrowse[oBrowse:nAt,18],;
                         aBrowse[oBrowse:nAt,19],;
                         aBrowse[oBrowse:nAt,20],;
                         aBrowse[oBrowse:nAt,21]}}

   ACTIVATE MSDIALOG oDlg CENTERED 

Return(.T.)

// Função que carrega o array Browse
Static Function CarregaAnalise()

   MsgRun("Aguarde! Pesquisando documentos para o período informado ...", "Pesquisa Documentos",{|| xCarregaAnalise() })

Return(.T.)

// Função que realiza a pesquisa dos ocumentos
Static Function xCarregaAnalise()

   Local cSql      := ""

   If dDataIni == Ctod("  /  /    ")
      MsgAlert("Data de vencimento inicial para pesquisa não informada. Verifique!", "ATENÇÃO!")
      Return(.T.)
   Endif   

   If dDataFim == Ctod("  /  /    ")
      MsgAlert("Data de vencimento final para pesquisa não informada. Verifique!", "ATENÇÃO!")
      Return(.T.)
   Endif   

   aBrowse   := {}

   If Select("T_NOTAS") > 0
      T_NOTAS->( dbCloseArea() )
   EndIf

   If Substr(cComboBx1,01,01) == "2"

      // Pesquisa notas fiscais canceladas/excluídas
      cSql := ""
      cSql := "SELECT SD2.D2_FILIAL, "
      cSql += "SD2.D2_DOC, "
      cSql += "SD2.D2_SERIE, "
      cSql += "SD2.D2_EMISSAO, "
      cSql += "SD2.D2_COD, "
      cSql += "(SELECT B1_DESC FROM SB1010 WHERE B1_COD = SD2.D2_COD AND D_E_L_E_T_ = ' ') AS B1_DESC, "
      cSql += "SD2.D2_TOTAL, "
      cSql += "SD2.D2_DESC, "
      cSql += "SD2.D2_DESCON, "
      cSql += "SD2.D2_TES, "
      cSql += "SF4.F4_DUPLIC, "
      cSql += "(SELECT TOP 1 F2_NFELETR FROM " + RetSqlName("SF2") + " WHERE F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE AND D_E_L_E_T_ = '*' ORDER BY R_E_C_N_O_ DESC) AS F2_NFELETR, "
      cSql += "(SELECT TOP 1 C5_NFSUBST FROM " + RetSqlName("SC5") + " WHERE SD2.D2_PEDIDO = C5_NUM ORDER BY R_E_C_N_O_ DESC) AS C5_NFSUBST, "
      cSql += "(SELECT TOP 1 C5_SERSUBS FROM " + RetSqlName("SC5") + " WHERE SD2.D2_PEDIDO = C5_NUM ORDER BY R_E_C_N_O_ DESC) AS C5_SERSUBS, "
      cSql += "(SELECT TOP 1 F2_CLIENTE FROM " + RetSqlName("SF2") + " WHERE F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE AND D_E_L_E_T_ = '*' ORDER BY R_E_C_N_O_ DESC) AS F2_CLIENTE, "
      cSql += "(SELECT A1_NOME    FROM " + RetSqlName("SA1") + " WHERE A1_COD = SD2.D2_CLIENTE AND D_E_L_E_T_ = ' ') AS A1_NOME, "
      cSql += "(SELECT TOP 1 F2_ZENCTRO FROM " + RetSqlName("SF2") + " WHERE F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE AND D_E_L_E_T_ = '*' ORDER BY R_E_C_N_O_ DESC) AS F2_ZENCTRO, "
      cSql += "(SELECT TOP 1 F2_DTEXCL  FROM " + RetSqlName("SF2") + " WHERE F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE AND D_E_L_E_T_ = '*' ORDER BY R_E_C_N_O_ DESC) AS F2_DTEXCL, "
      cSql += "(SELECT TOP 1 F2_USEXCL  FROM " + RetSqlName("SF2") + " WHERE F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE AND D_E_L_E_T_ = '*' ORDER BY R_E_C_N_O_ DESC) AS F2_USEXCL, "
      cSql += "(SELECT TOP 1 COALESCE(CAST(CAST(F2_MTEXCL AS VARBINARY(8000)) AS VARCHAR(8000)),' ') FROM " + RetSqlName("SF2") + " WHERE F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE AND D_E_L_E_T_ = '*' ORDER BY R_E_C_N_O_ DESC) AS F2_MTEXCL, "
      cSql += "SD2.D_E_L_E_T_ AS DELETADO "

      cSql += "  FROM " + RetSqlName("SF2") + " SF2, "
      cSql += "       " + RetSqlName("SD2") + " SD2, "
      cSql += "       " + RetSqlName("SF4") + " SF4  "
      cSql += " WHERE SF2.F2_FILIAL   = '"  + Alltrim(cFilAnt)        + "'"

      Do Case 
         Case Substr(cComboBx2,01,01) == "1"
              cSql += "   AND SF2.F2_DTEXCL  >= '" + Alltrim(DTOS(dDataIni)) + "'" 
              cSql += "   AND SF2.F2_DTEXCL  <= '" + Alltrim(DTOS(dDataFim)) + "'"  
         Case Substr(cComboBx2,01,01) == "2"
              cSql += "   AND SF2.F2_EMISSAO >= '" + Alltrim(DTOS(dDataIni)) + "'" 
              cSql += "   AND SF2.F2_EMISSAO <= '" + Alltrim(DTOS(dDataFim)) + "'"  
      EndCase              

      cSql += "   AND SF2.D_E_L_E_T_  = '*'"

      If !Empty(Alltrim(cNotaIni)) 
         cSql += "  AND SF2.F2_DOC >= '" + Alltrim(cNotaIni) + "'"
         cSql += "  AND SF2.F2_DOC <= '" + Alltrim(cNotaFim) + "'"      
      Endif

      If !Empty(Alltrim(cSerie))
         cSql += "   AND SF2.F2_SERIE    = '" + Alltrim(cSerie) + "'"
      Endif   

      cSql += "   AND SD2.D2_FILIAL  = SF2.F2_FILIAL "
      cSql += "   AND SD2.D2_DOC     = SF2.F2_DOC    "
      cSql += "   AND SD2.D2_SERIE   = SF2.F2_SERIE  "
      cSql += "   AND SD2.D2_CLIENTE = SF2.F2_CLIENTE"
      cSql += "   AND SD2.D2_LOJA    = SF2.F2_LOJA   "
      cSql += "   AND SD2.D_E_L_E_T_ = '*'           "
      cSql += "   AND SF4.F4_CODIGO  = SD2.D2_TES    "
      cSql += "   AND SF4.D_E_L_E_T_ = ''            " 

   Else

      // Pesquisa os Registros na Tabela SD2 - Ítens de nota Fiscal
      cSql := ""
      cSql := "SELECT SD2.D2_FILIAL, "
      cSql += "SD2.D2_DOC, "
      cSql += "SD2.D2_SERIE, "
      cSql += "SD2.D2_EMISSAO, "
      cSql += "SD2.D2_COD, "
      cSql += "(SELECT B1_DESC FROM SB1010 WHERE B1_COD = SD2.D2_COD AND D_E_L_E_T_ = ' ') AS B1_DESC, "
      cSql += "SD2.D2_TOTAL, "
      cSql += "SD2.D2_DESC, "
      cSql += "SD2.D2_DESCON, "
      cSql += "SD2.D2_TES, "
      cSql += "SF4.F4_DUPLIC, "
      cSql += "(SELECT TOP 1 F2_NFELETR FROM " + RetSqlName("SF2") + " WHERE F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE AND D_E_L_E_T_ = ' ' ORDER BY R_E_C_N_O_ DESC) AS F2_NFELETR, "
      cSql += "(SELECT TOP 1 C5_NFSUBST FROM " + RetSqlName("SC5") + " WHERE  SD2.D2_PEDIDO = C5_NUM AND D_E_L_E_T_ = ' ' ORDER BY R_E_C_N_O_ DESC)  AS C5_NFSUBST, "
      cSql += "(SELECT TOP 1 C5_SERSUBS FROM " + RetSqlName("SC5") + " WHERE  SD2.D2_PEDIDO = C5_NUM AND D_E_L_E_T_ = ' ' ORDER BY R_E_C_N_O_ DESC)  AS C5_SERSUBS, "
      cSql += "(SELECT TOP 1 F2_CLIENTE FROM " + RetSqlName("SF2") + " WHERE  F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE AND D_E_L_E_T_ = ' ' ORDER BY R_E_C_N_O_ DESC) AS F2_CLIENTE, "
      cSql += "(SELECT A1_NOME FROM " + RetSqlName("SA1") + " WHERE A1_COD = SD2.D2_CLIENTE AND D_E_L_E_T_ = ' ')  AS A1_NOME, "
      cSql += "(SELECT TOP 1 F2_ZENCTRO FROM " + RetSqlName("SF2") + " WHERE  F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE AND D_E_L_E_T_ = ' ' ORDER BY R_E_C_N_O_ DESC) AS F2_ZENCTRO, "
      cSql += "(SELECT TOP 1 F2_DTEXCL FROM " + RetSqlName("SF2") + " WHERE  F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE AND D_E_L_E_T_ = ' ' ORDER BY R_E_C_N_O_ DESC) AS F2_DTEXCL, "
      cSql += "(SELECT TOP 1 F2_USEXCL FROM " + RetSqlName("SF2") + " WHERE  F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE AND D_E_L_E_T_ = ' ' ORDER BY R_E_C_N_O_ DESC) AS F2_USEXCL, "
      cSql += "(SELECT TOP 1 COALESCE(CAST(CAST(F2_MTEXCL AS VARBINARY(8000)) AS VARCHAR(8000)),' ') FROM " + RetSqlName("SF2") + " WHERE  F2_FILIAL = SD2.D2_FILIAL AND F2_DOC = SD2.D2_DOC AND F2_SERIE = SD2.D2_SERIE 	AND D_E_L_E_T_ = ' ' ORDER BY R_E_C_N_O_ DESC) AS F2_MTEXCL, "
      cSql += "SD2.D_E_L_E_T_ AS DELETADO "
      cSql += "  FROM " + RetSqlName("SD2") + " SD2, "
      cSql += "       " + RetSqlName("SF4") + " SF4  "
      cSql += " WHERE SD2.D2_FILIAL   = '" + Alltrim(cFilAnt)        + "'"
      cSql += "   AND SD2.D2_EMISSAO >= '" + Alltrim(DTOS(dDataIni)) + "'"   
      cSql += "   AND SD2.D2_EMISSAO <= '" + Alltrim(DTOS(dDataFim)) + "'"      
 
      If !Empty(Alltrim(cNotaIni)) 
         cSql += "  AND SD2.D2_DOC >= '" + Alltrim(cNotaIni) + "'"
         cSql += "  AND SD2.D2_DOC <= '" + Alltrim(cNotaFim) + "'"      
      Endif

      If !Empty(Alltrim(cSerie))
         cSql += "   AND SD2.D2_SERIE    = '" + Alltrim(cSerie) + "'"
      Endif   

      cSql += "   AND SD2.D_E_L_E_T_ = ''
      cSql += "   AND SF4.F4_CODIGO  = SD2.D2_TES 
      cSql += "   AND SF4.D_E_L_E_T_ = ''
      cSql += " ORDER BY SD2.D2_EMISSAO, SD2.D2_DOC, SD2.D2_SERIE"

   Endif
   ConOut(cSql)
   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_NOTAS", .T., .T. )

   T_NOTAS->( DbGoTop() )

   WHILE !T_NOTAS->( EOF() )

      _Legenda  := IIF(Empty(Alltrim(T_NOTAS->DELETADO)), "2", "8")

      _DataEmis := Substr(T_NOTAS->D2_EMISSAO,07,02) + "/" + ;
                   Substr(T_NOTAS->D2_EMISSAO,05,02) + "/" + ;
                   Substr(T_NOTAS->D2_EMISSAO,01,04)

      _DataExcl := Substr(T_NOTAS->F2_DTEXCL,07,02) + "/" + ;
                   Substr(T_NOTAS->F2_DTEXCL,05,02) + "/" + ;
                   Substr(T_NOTAS->F2_DTEXCL,01,04)

      aAdd( aBrowse, { _Legenda            ,; // 01
                       T_NOTAS->D2_FILIAL  ,; // 02
                       T_NOTAS->D2_DOC     ,; // 03
                       T_NOTAS->D2_SERIE   ,; // 04
                       _DataEmis           ,; // 05
                       T_NOTAS->D2_COD     ,; // 06
                       T_NOTAS->B1_DESC    ,; // 07
                       T_NOTAS->D2_TOTAL   ,; // 08
                       T_NOTAS->D2_DESC    ,; // 09
                       T_NOTAS->D2_DESCON  ,; // 10
                       T_NOTAS->D2_TES     ,; // 11
                       T_NOTAS->F4_DUPLIC  ,; // 12
                       T_NOTAS->F2_NFELETR ,; // 13
                       T_NOTAS->C5_NFSUBST ,; // 14
                       T_NOTAS->C5_SERSUBS ,; // 15
                       T_NOTAS->F2_CLIENTE ,; // 16
                       T_NOTAS->A1_NOME    ,; // 17
                       T_NOTAS->F2_ZENCTRO ,; // 18
                       _DataExcl           ,; // 19            
                       T_NOTAS->F2_USEXCL  ,; // 20
                       T_NOTAS->F2_MTEXCL  }) // 21
      T_NOTAS->( DbSkip() )

   ENDDO

   If Len(aBrowse) == 0
      aAdd( aBrowse, { "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
   Endif 

   // Seta vetor para a browse
   oBrowse:SetArray(aBrowse) 

   // Monta a linha a ser exibina no Browse ##
   oBrowse:bLine := {||{ If(Alltrim(aBrowse[oBrowse:nAt,01]) == "1", oBranco  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "2", oVerde   ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "3", oPink    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "4", oAmarelo ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "5", oAzul    ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "6", oLaranja ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "7", oPreto   ,;                         
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "8", oVermelho,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "X", oCancel  ,;
                         If(Alltrim(aBrowse[oBrowse:nAt,01]) == "9", oEncerra, "")))))))))),;                         
                         aBrowse[oBrowse:nAt,02],;
                         aBrowse[oBrowse:nAt,03],;
                         aBrowse[oBrowse:nAt,04],;
                         aBrowse[oBrowse:nAt,05],;
                         aBrowse[oBrowse:nAt,06],;
                         aBrowse[oBrowse:nAt,07],;
                         aBrowse[oBrowse:nAt,08],;
                         aBrowse[oBrowse:nAt,09],;
                         aBrowse[oBrowse:nAt,10],;
                         aBrowse[oBrowse:nAt,11],;
                         aBrowse[oBrowse:nAt,12],;
                         aBrowse[oBrowse:nAt,13],;
                         aBrowse[oBrowse:nAt,14],;
                         aBrowse[oBrowse:nAt,15],;
                         aBrowse[oBrowse:nAt,16],;
                         aBrowse[oBrowse:nAt,17],;
                         aBrowse[oBrowse:nAt,18],;
                         aBrowse[oBrowse:nAt,19],;
                         aBrowse[oBrowse:nAt,20],;
                         aBrowse[oBrowse:nAt,21]}}

Return(.T.)

// Função que gera a saída do array aBrowse em Excel
Static Function GeraSaidaExcelEFD()

   Local aCabExcel   :={}
   Local aItensExcel :={}

   If aBrowse[01,01] == "1"
      MsgAlert("Necessário realizar a pesquisa para gerar Excel. Verifique!", "ATENÇÃO!")
      Return(.T.)
   Endif   

   AADD(aCabExcel, {'Legenda'         , "C", 001, 00 })
   AADD(aCabExcel, {'Filial'          , "C", 006, 00 })
   AADD(aCabExcel, {'Nº Documento'    , "C", 009, 00 })
   AADD(aCabExcel, {'série'           , "C", 003, 00 })
   AADD(aCabExcel, {'Data Emissão'    , "C", 010, 00 })
   AADD(aCabExcel, {'Produto'         , "C", 006, 00 })
   AADD(aCabExcel, {'Nome Produto'    , "C", 040, 02 })
   AADD(aCabExcel, {'Total Produto'   , "N", 014, 00 })
   AADD(aCabExcel, {'Valor Desconto'  , "N", 005, 00 })
   AADD(aCabExcel, {'% Desconto'      , "N", 012, 02 })
   AADD(aCabExcel, {'TES'             , "C", 003, 02 })
   AADD(aCabExcel, {'Gera Dupli'      , "C", 001, 00 })
   AADD(aCabExcel, {'NFSe transmitida', "C", 010, 00 })
   AADD(aCabExcel, {'Nfs Subst'       , "C", 009, 00 })
   AADD(aCabExcel, {'Prefixo'         , "C", 003, 00 })
   AADD(aCabExcel, {'Cód. Cliente'    , "C", 006, 00 })
   AADD(aCabExcel, {'Nome Cliente'    , "C", 040, 00 })
   AADD(aCabExcel, {'Contrato'        , "C", 017, 00 })
   AADD(aCabExcel, {'Data Exclusão'   , "C", 010, 00 })
   AADD(aCabExcel, {'Usuário'         , "C", 020, 00 })
   AADD(aCabExcel, {'Motivo'          , "C", 254, 00 })

   MsgRun("Aguarde! Preparando Dados ..."     , "Selecionando os Registros", {|| kkkSaidaExcel(aCabExcel, @aItensExcel)})
   MsgRun("Aguarde! Gerando Arquivo Excel ...", "Exportando os Registros para o Excel", {||DlgToExcel({{"GETDADOS","Documentos referente ao período de " + Dtoc(dDataIni) + " até " + Dtoc(dDataFim), aCabExcel,aItensExcel}})})

Return(.T.)

// Função que gera o arquivo CSV para gravação ##
Static Function kkkSaidaExcel(aHeader, aCols)

   Local nContar := 0
   
   For nContar = 1 to Len(aBrowse)
       
       _Legenda := IIF(aBrowse[nContar,01] == "2", "N", "S")

       aAdd( aCols, { _Legenda           ,;  
                     aBrowse[nContar,02] ,;
                     aBrowse[nContar,03] ,;       
                     aBrowse[nContar,04] ,;       
                     aBrowse[nContar,05] ,;       
                     aBrowse[nContar,06] ,;       
                     aBrowse[nContar,07] ,;       
                     aBrowse[nContar,08] ,;       
                     aBrowse[nContar,09] ,;       
                     aBrowse[nContar,10] ,;       
                     aBrowse[nContar,11] ,;       
                     aBrowse[nContar,12] ,;       
                     aBrowse[nContar,13] ,;       
                     aBrowse[nContar,14] ,;
                     aBrowse[nContar,15] ,;
                     aBrowse[nContar,16] ,; 
                     aBrowse[nContar,17] ,;
                     aBrowse[nContar,18] ,;
                     aBrowse[nContar,19] ,;
                     aBrowse[nContar,20] ,;  
                     aBrowse[nContar,21] ,;  
                     ""                  })                                                                                                                                                                                                                                                                                                                                                                                                                                           
   Next nContar

Return(.T.)
