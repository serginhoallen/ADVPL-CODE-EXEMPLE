#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "jpeg.ch" 
#include "fileio.ch"
#INCLUDE "TbiConn.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "XMLXFUN.CH"

// ##################################################################################
// SOLUTIO IT SOLUÇÕES CORPORATIVAS                                                ##
// ------------------------------------------------------------------------------- ##
// Referencia: SOLTATRA.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                             ##
// Data......: 17/10/2018                                                          ##
// Objetivo..: Consulta de Pogramações em atraso da entrega                        ##
// Parâmetros: Nenhum                                                              ##
// ##################################################################################

User Function SOLTATRA()

   Local cSql        := ""

   Local cMemo1	 := ""
   Local oMemo1
   Local nContar

   Private lAbreBtn    := .F.
   Private aClientes   := {}
   Private aPesquisa   := {"0 - Selecione", "1 - Pedidos Não Faturados", "2 - Pedidos Faturados", "3 - Ambos"}

   Private cComboBx1
   Private cComboBx2

   Private _Clientes := ""

   Private aBrowse := {}
   Private oBrowse

   Private oDlg

   cComboBx2 := "3 - Ambos"

   // #####################################################
   // Verifica se o equipamento possui o execl instalado ##
   // #####################################################
   If !ApOleClient("MSExcel")
      MsgAlert("Atenção!" + Chr(13) + Chr(10) + Chr(13) + Chr(10) + "Microsoft Excel não instalado neste equipamento!")
      lAbreBtn := .F.
   Else
      lAbreBtn := .T.   
   EndIf

   // ######################################################################
   // Carrega os clientes parametrizados para carrega o combo de clientes ##
   // ######################################################################
   If Select("T_PARAMETROS") > 0
      T_PARAMETROS->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT ZPE_FILIAL,"
   cSql += "       ZPE_CLIE   "
   cSql += "  FROM " + retSqlName("ZPE")
   cSql += " WHERE ZPE_FILIAL = '" + Alltrim(cFilAnt) + "'"
   cSql += "   AND D_E_L_E_T_ = ''"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PARAMETROS", .T., .T. )

   If T_PARAMETROS->( EOF() )
      MsgAlert("Atenção!"                                              + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Parâmetros de EDI não configurado."                    + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Necessário configurar parâmetros antes de prosseguir.")
      Return(.F.)
   Endif
                     
   If Empty(Alltrim(T_PARAMETROS->ZPE_CLIE))
      MsgAlert("Atenção!"                                                   + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Clientes de EDI não configurados."                          + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Necessário configurar este parâmetro antes de prosseguir.")
      Return(.F.)
   Else
      xZPE_CLIE := T_PARAMETROS->ZPE_CLIE
   Endif

   // ###########################################
   // Carrega o combo de clientes para seleção ##
   // ###########################################
   aAdd(aClientes, "000000.00 - Selecione" )   
   aAdd(aClientes, "999999.99 - Todos os Clientes" )
   
   For nContar = 1 to U_P_OCCURS(xZPE_CLIE, "|", 1)
       xxCodigo  := Substr(U_P_CORTA(xZPE_CLIE, "|", nContar),01,06)
       xxLoja    := Substr(U_P_CORTA(xZPE_CLIE, "|", nContar),07,02)
       xxNome    := POSICIONE("SA1",1,XFILIAL("SA1") + xxCodigo + xxLoja, "A1_NOME")
       _Clientes := _Clientes + "'" + xxCodigo + "." + xxLoja + "'," 
       aAdd(aClientes, xxCodigo + "." + xxLoja + " - " + xxNome )
   Next nContar

   cComboBx1 := "999999.99 - Todos os Clientes" 

   // ############################################ 
   // Elimina a última , da string dos clientes ##
   // ############################################
   _Clientes := Substr(_Clientes,01, Len(Alltrim(_Clientes)) -1)

   DEFINE MSDIALOG oDlg TITLE "Programação de Peças/Materiais - Consulta de Atrasos de Entregas" FROM C(183),C(002) TO C(618),C(1000) PIXEL

   @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(106),C(030) PIXEL NOBORDER OF oDlg

   @ C(036),C(002) GET oMemo1 Var cMemo1 MEMO Size C(495),C(001) PIXEL OF oDlg

   @ C(040),C(005) Say "Clientes"         Size C(020),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(040),C(159) Say "Tipo de Pesquisa" Size C(046),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(049),C(005) ComboBox cComboBx1 Items aClientes Size C(149),C(010) PIXEL OF oDlg
   @ C(049),C(159) ComboBox cComboBx2 Items aPesquisa Size C(094),C(010) PIXEL OF oDlg

   @ C(047),C(258) Button "Pesquisar"           Size C(037),C(012) PIXEL OF oDlg ACTION( PsqAtrasos() )
   @ C(203),C(005) Button "Exportar para Excel" Size C(058),C(012) PIXEL OF oDlg ACTION( kkGeraExcel() ) When lAbreBTN
   @ C(203),C(461) Button "Voltar"              Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

   aAdd( aBrowse, { "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })

   oBrowse := TCBrowse():New( 080 , 005, 631, 173,,{"Pedido Venda"           ,; // 01
                                                    "Data inclusão"          ,; // 02
                                                    "Pedido Compra"          ,; // 03
                                                    "Ordem produção"         ,; // 04
                                                    "Cliente"                ,; // 05
                                                    "Loja"                   ,; // 06
                                                    "Descrição dos Clientes" ,; // 07
                                                    "Item"                   ,; // 08
                                                    "Produto"                ,; // 09
                                                    "Descrição dos Produtos" ,; // 10
                                                    "Quantidade"             ,; // 11
                                                    "Unitário"               ,; // 12
                                                    "Valor Total"            ,; // 13
                                                    "TES"                    ,; // 14
                                                    "Data Prevista"          ,; // 15
                                                    "Nota Fiscal"            ,; // 16
                                                    "Série NF"               ,; // 17
                                                    "Data Faturamento"       ,; // 18
                                                    "Dias em Atraso"   ,},{20,50,50,50},oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

   oBrowse:SetArray(aBrowse) 

   oBrowse:bLine := {||{ aBrowse[oBrowse:nAt,01] ,;                         
                         aBrowse[oBrowse:nAt,02] ,;
                         aBrowse[oBrowse:nAt,03] ,;
                         aBrowse[oBrowse:nAt,04] ,;
                         aBrowse[oBrowse:nAt,05] ,;
                         aBrowse[oBrowse:nAt,06] ,;
                         aBrowse[oBrowse:nAt,07] ,;
                         aBrowse[oBrowse:nAt,08] ,;
                         aBrowse[oBrowse:nAt,09] ,;
                         aBrowse[oBrowse:nAt,10] ,;
                         aBrowse[oBrowse:nAt,11] ,;
                         aBrowse[oBrowse:nAt,12] ,;
                         aBrowse[oBrowse:nAt,13] ,;
                         aBrowse[oBrowse:nAt,14] ,;
                         aBrowse[oBrowse:nAt,15] ,;
                         aBrowse[oBrowse:nAt,16] ,;
                         aBrowse[oBrowse:nAt,17] ,;
                         aBrowse[oBrowse:nAt,18] ,;
                         aBrowse[oBrowse:nAt,19] }}

   ACTIVATE MSDIALOG oDlg CENTERED 

Return(.T.)

// #########################################################################
// Função que realiza a pesquisa dos dados conforme parâmetros informados ##
// #########################################################################
Static Function PsqAtrasos()

   MsgRun("Aguarde! Pesquisando atrasos ...", "Pograma Peças/Materiais",{|| xPsqAtrasos() })

Return(.T.)

// #########################################################################
// Função que realiza a pesquisa dos dados conforme parâmetros informados ##
// #########################################################################
Static Function xPsqAtrasos()

   If Substr(cComboBx1,01,09) == "000000.00"
      MsgAlert("Atenção!"                 + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Cliente não selecionado." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif
      
   If Substr(cComboBx2,01,01) == "0"
      MsgAlert("Atenção!"                          + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Tipo de Pesquisa não selecionado." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif

   aBrowse := {}

   If Select("T_CONSULTA") > 0
      T_CONSULTA->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT SC6.C6_FILIAL ,"
   cSql += "       SC6.C6_NUM    ,"
   cSql += "       SC5.C5_EMISSAO,"
   cSql += "	   SC6.C6_NUMPCOM,"
   cSql += "       SC6.C6_NUMOP  ,"
   cSql += "	   SC6.C6_CLI    ,"
   cSql += "	   SC6.C6_LOJA   ,"
   cSql += "       SA1.A1_NOME   ,"
   cSql += "	   SC6.C6_ITEM   ,"
   cSql += "	   SC6.C6_PRODUTO,"
   cSql += "	   SB1.B1_DESC   ,"
   cSql += "	   SC6.C6_QTDVEN ,"
   cSql += "	   SC6.C6_PRCVEN ,"
   cSql += "	   SC6.C6_VALOR  ,"
   cSql += "	   SC6.C6_TES    ,"
   cSql += "	   SC6.C6_ENTREG ,"
   cSql += "	   SC6.C6_NOTA   ,"
   cSql += "	   SC6.C6_SERIE  ,"
   cSql += "	   SC6.C6_DATFAT  "
   cSql += "  FROM " + RetSqlName("SC6") + " SC6, "
   cSql += "       " + RetSqlName("SC5") + " SC5, " 
   cSql += "       " + RetSqlName("SA1") + " SA1, "
   cSql += " 	   " + RetSqlName("SB1") + " SB1  "
   cSql += " WHERE SA1.A1_COD     = SC6.C6_CLI    "
   cSql += "   AND SA1.A1_LOJA    = SC6.C6_LOJA   "
   cSql += "   AND SA1.D_E_L_E_T_ = ''            "
   cSql += "   AND SB1.B1_COD     = SC6.C6_PRODUTO"
   cSql += "   AND SB1.D_E_L_E_T_ = ''            "
   cSql += "   AND SC5.C5_FILIAL  = SC6.C6_FILIAL "
   cSql += "   AND SC5.C5_NUM     = SC6.C6_NUM    "
   cSql += "   AND SC5.D_E_L_E_T_ = ''            "
   cSql += "   AND (SC6.C6_ENTREG < '" + Dtos(dDataBase) + "' OR SC6.C6_DATFAT > SC6.C6_ENTREG)"   
   
   If tcGetDb() == "MSSQL"
      If Substr(cComboBx1,01,09) == "999999.99"
         cSql += "  AND SC6.C6_CLI + '.' + SC6.C6_LOJA IN (" + _Clientes + ")"
      Else
         cSql += "  AND SC6.C6_CLI + '.' + SC6.C6_LOJA = '" + Substr(cCombobx1,01,09) + "'"   
      Endif   
   Else
      If Substr(cComboBx1,01,09) == "999999.99"
         cSql += "  AND SC6.C6_CLI ||'.'|| SC6.C6_LOJA IN (" + _Clientes + ")"
      Else
         cSql += "  AND SC6.C6_CLI ||'.'|| SC6.C6_LOJA = '" + Substr(cCombobx1,01,09) + "'"   
      Endif   
   Endif     

   Do Case
      Case Substr(cComboBx2,01,01) == "1" 
           cSql += " AND SC6.C6_NOTA = ''"
      Case Substr(cComboBx2,01,01) == "2" 
           cSql += " AND SC6.C6_NOTA <> ''"
   EndCase        
      
   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CONSULTA", .T., .T. )

   T_CONSULTA->( DbGoTop() )
   
   WHILE !T_CONSULTA->( EOF() )

      dEmissao     := Ctod(Substr(T_CONSULTA->C5_EMISSAO,07,02) + "/" + ;
                           Substr(T_CONSULTA->C5_EMISSAO,05,02) + "/" + ;
                           Substr(T_CONSULTA->C5_EMISSAO,01,04))

      dEntrega     := Ctod(Substr(T_CONSULTA->C6_ENTREG,07,02) + "/" + ;
                           Substr(T_CONSULTA->C6_ENTREG,05,02) + "/" + ;
                           Substr(T_CONSULTA->C6_ENTREG,01,04))

      dFaturamento := Ctod(Substr(T_CONSULTA->C6_DATFAT,07,02) + "/" + ;
                           Substr(T_CONSULTA->C6_DATFAT,05,02) + "/" + ;
                           Substr(T_CONSULTA->C6_DATFAT,01,04))

      If dFaturamento == Ctod("  /  /    ")
         nAtraso := Date() - dentrega
      Else
         nAtraso := dFaturamento - dEntrega
      Endif
   
      aAdd( aBrowse, { T_CONSULTA->C6_NUM     ,;
                       dEmissao               ,;
                       T_CONSULTA->C6_NUMPCOM ,;
                       T_CONSULTA->C6_NUMOP   ,;
                       T_CONSULTA->C6_CLI     ,;
                       T_CONSULTA->C6_LOJA    ,;
                       T_CONSULTA->A1_NOME    ,;
                       T_CONSULTA->C6_ITEM    ,;
                       T_CONSULTA->C6_PRODUTO ,;
                       T_CONSULTA->B1_DESC    ,;
                       T_CONSULTA->C6_QTDVEN  ,;
                       T_CONSULTA->C6_PRCVEN  ,;
                       T_CONSULTA->C6_VALOR   ,;
                       T_CONSULTA->C6_TES     ,;
                       dEntrega               ,;
                       T_CONSULTA->C6_NOTA    ,;
                       T_CONSULTA->C6_SERIE   ,;
                       dFaturamento           ,;
                       nAtraso                })

      T_CONSULTA->( DbSkip() )
      
   ENDDO   

   If Len(aBrowse) == 0
      MsgAlert("Não existem dados a serem visualizados para esta consulta.")
      aAdd( aBrowse, { "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
   Endif
      
   oBrowse:SetArray(aBrowse) 

   oBrowse:bLine := {||{ aBrowse[oBrowse:nAt,01] ,;                         
                         aBrowse[oBrowse:nAt,02] ,;
                         aBrowse[oBrowse:nAt,03] ,;
                         aBrowse[oBrowse:nAt,04] ,;
                         aBrowse[oBrowse:nAt,05] ,;
                         aBrowse[oBrowse:nAt,06] ,;
                         aBrowse[oBrowse:nAt,07] ,;
                         aBrowse[oBrowse:nAt,08] ,;
                         aBrowse[oBrowse:nAt,09] ,;
                         aBrowse[oBrowse:nAt,10] ,;
                         aBrowse[oBrowse:nAt,11] ,;
                         aBrowse[oBrowse:nAt,12] ,;
                         aBrowse[oBrowse:nAt,13] ,;
                         aBrowse[oBrowse:nAt,14] ,;
                         aBrowse[oBrowse:nAt,15] ,;
                         aBrowse[oBrowse:nAt,16] ,;
                         aBrowse[oBrowse:nAt,17] ,;
                         aBrowse[oBrowse:nAt,18] ,;
                         aBrowse[oBrowse:nAt,19] }}

Return(.T.)

// ######################################
// Função que gera a consulta em Excel ##
// ######################################
Static Function kkGeraExcel()

   Local aCabExcel   :={}
   Local aItensExcel :={}

   If Empty(Alltrim(aBrowse[oBrowse:nAt,01]))
      MsgAlert("Atenção!"                                                    + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Não existem dados a serem utilizados para geração de Excel." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Realize pesquisa para geração de resultado em Excel.")
      Return(.T.)
   Endif
                         
   AADD(aCabExcel, {"Pedido Venda"           , "C", 06, 00 }) 
   AADD(aCabExcel, {"Data inclusão"          , "D", 10, 00 })
   AADD(aCabExcel, {"Pedido Compra"          , "C", 10, 00 })
   AADD(aCabExcel, {"Ordem produção"         , "C", 10, 00 })
   AADD(aCabExcel, {"Cliente"                , "C", 06, 00 })
   AADD(aCabExcel, {"Loja"                   , "C", 02, 00 })
   AADD(aCabExcel, {"Descrição dos Clientes" , "C", 60, 00 })
   AADD(aCabExcel, {"Item"                   , "C", 02, 00 })
   AADD(aCabExcel, {"Produto"                , "C", 30, 00 })
   AADD(aCabExcel, {"Descrição dos Produtos" , "C", 60, 00 })
   AADD(aCabExcel, {"Quantidade"             , "N", 10, 03 })
   AADD(aCabExcel, {"Unitário"               , "N", 10, 02 })
   AADD(aCabExcel, {"Valor Total"            , "N", 10, 02 })
   AADD(aCabExcel, {"TES"                    , "C", 03, 00 })
   AADD(aCabExcel, {"Data Prevista"          , "D", 10, 00 })
   AADD(aCabExcel, {"Nota Fiscal"            , "C", 10, 00 })
   AADD(aCabExcel, {"Série NF"               , "C", 03, 00 })
   AADD(aCabExcel, {"Data Faturamento"       , "D", 10, 00 })
   AADD(aCabExcel, {"Dias em Atraso"         , "N", 05, 00 })
   AADD(aCabExcel, {""                       , "C", 01, 00 })
   
   cTitulo := "RELAÇÃO DE PROGRAMAÇÕES DE PEÇAS/MATERIAIS EM ATRASO" + chr(13) + chr(10) + ;
              "Clientes: " + cComboBx1                               + chr(13) + chr(10) + ;
              "Tipo Pesquisa: " + cComboBx2                          + chr(13) + chr(10) + ;
              "Data de Emissão: " + Dtoc(Date())
   
   MsgRun("Favor Aguarde! Gerando Arquivo Excel ...", "Selecionando os Registros", {|| kProcItens(aCabExcel, @aItensExcel)})
   MsgRun("Favor Aguarda! Gerando Arquivo Excel ...", "Exportando os Registros para o Excel", {||DlgToExcel({{"GETDADOS",cTitulo, aCabExcel,aItensExcel}})})

Return(.T.)

// ##############################################
// Função que gera o arquivo CSV para gravação ##
// ##############################################
Static Function kProcItens(aHeader, aCols)

   Local nContar
   
   For nContar = 1 to Len(aBrowse)

       aAdd( aCols, { aBrowse[nContar,01]        ,;
                      aBrowse[nContar,02]        ,;
                      aBrowse[nContar,03]        ,;
                      aBrowse[nContar,04]        ,;
                      aBrowse[nContar,05]        ,;
                      aBrowse[nContar,06]        ,;
                      aBrowse[nContar,07]        ,;
                      aBrowse[nContar,08]        ,;
                      aBrowse[nContar,09]        ,;
                      aBrowse[nContar,10]        ,;
                      aBrowse[nContar,11]        ,;
                      aBrowse[nContar,12]        ,;
                      aBrowse[nContar,13]        ,;
                      aBrowse[nContar,14]        ,;
                      aBrowse[nContar,15]        ,;
                      aBrowse[nContar,16]        ,;
                      aBrowse[nContar,17]        ,;
                      aBrowse[nContar,18]        ,;
                      aBrowse[nContar,19]        ,;
                      ""                         })
   Next nContar

Return(.T.)
