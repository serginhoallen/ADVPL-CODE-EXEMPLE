#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH' 
#INCLUDE 'fileio.ch'
#DEFINE  ENTER CHR(13)+CHR(10) 

// #########################################################################################
// Sosys Business Insight                                                                 ##
// -------------------------------------------------------------------------------------- ##
// Fonte: CONSULTA_FT.PRW                                                                 ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                        ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                                    ##
// Data......: 08/02/2021                                                                 ##
// Objetivo..: Programa que gera consulta da Tabela SFT e mostra resultado em Grid poden- ##
//             do o usuário exportar os dados para Excel.                                 ##
// #########################################################################################

USER FUNCTION CONSULTA_FT()

   Private dDataInicial := Ctod("  /  /    ")
   Private dDataFinal   := cTod("  /  /    ")
   Private cNotaFiscal  := Space(09)

   Private oGet1
   Private oGet2
   Private oGet3

   Private aBrowse    := {}
   Private oBrowse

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

   Private oDlgLog

   If Len(aBrowse) == 0
      aAdd( aBrowse, {"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
   Endif

   DEFINE MSDIALOG oDlgLog TITLE "Relação Documentos SFT" FROM C(183),C(002) TO C(620),C(1000) PIXEL

   @ C(003),C(005) Say "Data Inicial" Size C(029),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(003),C(053) Say "Data Final"   Size C(030),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(003),C(101) Say "Nota Fiscal"  Size C(032),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog

   @ C(012),C(005) MsGet oGet1 Var dDataInicial Size C(042),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog
   @ C(012),C(053) MsGet oGet2 Var dDataFinal   Size C(042),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog
   @ C(012),C(101) MsGet oGet3 Var cNotaFiscal  Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog
	
   @ C(012),C(167) Button "Pesquisar"  Size C(037),C(009) PIXEL OF oDlgLog ACTION( PesquisaSFT() )   
   @ C(203),C(421) Button "Ger. Excel" Size C(037),C(012) PIXEL OF oDlgLog ACTION( GeraSFTExcel() )   
   @ C(203),C(461) Button "Voltar"     Size C(037),C(012) PIXEL OF oDlgLog ACTION( oDlgLog:End() )

   oBrowse := TCBrowse():New( 035 , 005, 633, 219,,{'Filial'            ,; // 01
	                                                'Data Entrada'      ,; // 02
                                                    'Dat Emissão'       ,; // 03
                                                    'Nº NFiscal'        ,; // 04
                                                    'Fornecedor'        ,; // 05
                                                    'UF'                ,; // 06
                                                    'Valor Contábil'    ,; // 07
                                                    'Espécie'           ,; // 08
                                                    'Conta Contábil'    ,; // 09
                                                    'Produto'           ,; // 10
                                                    'Descrição Produto' ,; // 11
                                                    'Tipo Mvtº'         ,; // 12
                                                    'Quantidade'        ,; // 13
                                                    'Preco Unitário'    ,; // 14
                                                    'Valor Desconto'    ,; // 15
                                                    'Valor Total'       ,; // 16
                                                    'Centro de Custo'   ,; // 17
                                                    'Item Contabil'     ,; // 18
                                                    'Pedido de Venda'  },; // 19
													{20,50,50,50},oDlgLog,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, ) // 40

   // Seta vetor para a browse
   oBrowse:SetArray(aBrowse) 
    
   // Monta a linha a ser exibina no Browse ##
   oBrowse:bLine := {||{ aBrowse[oBrowse:nAt,01],;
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
                         aBrowse[oBrowse:nAt,19]}}

   ACTIVATE MSDIALOG oDlgLog CENTERED 

Return(.T.)

// Função que realiza a pesquisa na tabela SFT conforme datas passadas no parâmetro
Static Function PesquisaSFT()

   MsgRun("Aguarde! Pesquisa Documentos no período ..."     , "Selecionando Documentos SFT", {|| xPesquisaSFT() })

Return(.T.)

// Função que realiza a pesquisa na tabela SFT conforme datas passadas no parâmetro
Static Function xPesquisaSFT()

   Local _DataInicial := ""
   Local _DataFinal   := ""

   If dDataInicial == Ctod("  /  /    ")
      MsgAlert("Data Inicial para pesquisa não informada. Verifique!", "ATENÇÃO!")
      Return(.T.)
   Endif   

   If dDataFinal == Ctod("  /  /    ")
      MsgAlert("Data Final para pesquisa não informada. Verifique!", "ATENÇÃO!")
      Return(.T.)
   Endif   

   If dDataInicial > dDataFinal
      MsgAlert("Data Inicial não pode ser maior que a Data Final. Verifique!", "ATENÇÃO!")
      Return(.T.)
   Endif   

   aBrowse := {}

   _DataInicial := Strzero(Year(dDataInicial),04) + "/" + Strzero(Month(dDataInicial),2) + "/" + Strzero(Day(dDataInicial),2)
   _DataFinal   := Strzero(Year(dDataFinal)  ,04) + "/" + Strzero(Month(dDataFinal)  ,2) + "/" + Strzero(Day(dDataFinal)  ,2)

   If Select("T_SFT") > 0
      T_SFT->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT FT_FILIAL  as Filial              ,"
   cSql += "       FT_ENTRADA as Data_Entrada        ,"
   cSql += "       FT_EMISSAO as Data_Emissao        ,"
   cSql += "       FT_NFISCAL as Documento_Fiscal    ,"
   cSql += "       FT_CLIEFOR as Fornecedor          ,"
   cSql += "       A2_NOME    as Nome_Fornecedor     ,"
   cSql += "       FT_ESTADO  as Estado_Ref          ,"
   cSql += "       FT_VALCONT as Valor_Contabil      ,"
   cSql += "       FT_ESPECIE as Especie_NF          ,"
   cSql += "       FT_CONTA   as Conta_Contabil      ,"
   cSql += "       FT_PRODUTO as Produto             ,"
   cSql += "       B1_DESC    as Nome_Produto        ,"
   cSql += "       FT_TIPOMOV as Tipo_de_Movimentacao,"
   cSql += "       FT_QUANT   as Quantidade          ,"
   cSql += "       FT_PRCUNIT as Preco_Unitario      ,"
   cSql += "       FT_DESCONT as Valor_de_Desconto   ,"
   cSql += "       FT_TOTAL   as Valor_Total         ,"
   cSql += "       D1_CC      as Centro_de_Custo     ,"
   cSql += "       D1_ITEMCTA as Item_Contabil       ,"
   cSql += "       D1_PEDIDO  as Pedido_de_Venda      "
   cSql += "  FROM " + RetSqlName("SFT") + " FT " 
   cSql += "  LEFT JOIN " + RetSqlName("SD1") + " D1 on D1_FILIAL = FT.FT_FILIAL "
   cSql += "                                  AND D1_DOC          = FT.FT_NFISCAL"
   cSql += "                                  AND D1.D1_FORNECE   = FT.FT_CLIEFOR"
   cSql += "                                  AND D1.D1_LOJA      = FT.FT_LOJA   "
   cSql += "                                 AND D1.D_E_L_E_T_    = ''"
   cSql += " INNER JOIN " + RetSqlName("SA2") + " A2 ON FT.FT_CLIEFOR = A2.A2_COD "
   cSql += "                                        AND FT.FT_LOJA    = A2.A2_LOJA" 
   cSql += "                                        AND A2.D_E_L_E_T_ = ''        "
   cSql += " INNER JOIN " + RetSqlName("SB1") + " B1 ON D1.D1_COD = B1.B1_COD"
   cSql += "                                  AND B1.D_E_L_E_T_   = ''"
   cSql += " WHERE FT.D_E_L_E_T_ <> '*'" 
   cSql += "   AND FT.FT_ENTRADA >= '" + Alltrim(_dataInicial) + "'"
   cSql += "   AND FT.FT_ENTRADA <= '" + Alltrim(_DataFinal)   + "'"   
   cSql += "   AND FT.FT_TIPOMOV  = 'E'"

   If !Empty(Alltrim(cNotaFiscal))
      cSql += " AND FT.FT_NFISCAL = '" + Alltrim(cNotaFiscal) + "'"
   Endif   

   cSql += " ORDER BY FT_ENTRADA"

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SFT", .T., .T. )

   T_SFT->( DbGoTop() )

   WHILE !T_SFT->( EOF() )

      _Entrada := Substr(T_SFT->DATA_ENTRADA,07,02) + "/" + ;
                  Substr(T_SFT->DATA_ENTRADA,05,02) + "/" + ;
                  Substr(T_SFT->DATA_ENTRADA,01,04)

      _Emissao := Substr(T_SFT->DATA_EMISSAO,07,02) + "/" + ;
                  Substr(T_SFT->DATA_EMISSAO,05,02) + "/" + ;
                  Substr(T_SFT->DATA_EMISSAO,01,04)

      aAdd( aBrowse, {T_SFT->Filial              ,;
                      _Entrada                   ,;
                      _Emissao                   ,;
                      T_SFT->Documento_Fiscal    ,;
                      T_SFT->Fornecedor          ,;
                      T_SFT->Nome_Fornecedor     ,;
                      T_SFT->Estado_Ref          ,;
                      T_SFT->Valor_Contabil      ,;
                      T_SFT->Especie_NF          ,;
                      T_SFT->Conta_Contabil      ,;
                      T_SFT->Produto             ,;
                      T_SFT->Nome_Produto        ,;
                      T_SFT->Tipo_de_Movimentacao,;
                      T_SFT->Quantidade          ,;
                      T_SFT->Preco_Unitario      ,;
                      T_SFT->Valor_de_Desconto   ,;
                      T_SFT->Valor_Total         ,;
                      T_SFT->Centro_de_Custo     ,;
                      T_SFT->Item_Contabil       ,;
                      T_SFT->Pedido_de_Venda     }) 
      T_SFT->( DbSkip() )

   EndDo

   If Len(aBrowse) == 0
      aAdd( aBrowse, {"", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})      
      MsgAlert("Não existem dados a serem visualizados para esse intervalo de datas.", "ATENÇÃO!")
   Endif   

   // Seta vetor para a browse
   oBrowse:SetArray(aBrowse) 
    
   // Monta a linha a ser exibina no Browse ##
   oBrowse:bLine := {||{ aBrowse[oBrowse:nAt,01],;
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
                         aBrowse[oBrowse:nAt,19]}}

Return(.T.)

// Função que gera a saída do array aBrowse em Excel
Static Function GeraSFTExcel()

   Local aCabExcel   :={}
   Local aItensExcel :={}

   aAdd(aCabExcel, {"Filial"           , "C", 002, 00 })
   aAdd(aCabExcel, {"Data Entrada"     , "C", 010, 00 })
   aAdd(aCabExcel, {"Data Emissão"     , "C", 010, 00 })
   aAdd(aCabExcel, {"Nº NFiscal"       , "C", 009, 00 })
   aAdd(aCabExcel, {"Código Fornecedor", "C", 006, 00 })
   aAdd(aCabExcel, {"Nome Fornecedor"  , "C", 040, 00 })
   aAdd(aCabExcel, {"UF"               , "C", 002, 00 })
   aAdd(aCabExcel, {"Valor Contábil"   , "N", 014, 02 })
   aAdd(aCabExcel, {"Espécie NF"       , "C", 005, 00 })
   aAdd(aCabExcel, {"Conta Contábil"   , "C", 020, 00 })
   aAdd(aCabExcel, {"Código Produto"   , "C", 015, 00 })
   aAdd(aCabExcel, {"Nome Produto"     , "C", 040, 00 })
   aAdd(aCabExcel, {"TP Mvto."         , "C", 001, 00 })
   aAdd(aCabExcel, {"Quantidade"       , "N", 016, 02 })
   aAdd(aCabExcel, {"Preço Unitário"   , "N", 016, 02 })
   aAdd(aCabExcel, {"Valor Desconto"   , "N", 016, 02 })
   aAdd(aCabExcel, {"Valor Total"      , "N", 016, 02 })
   aAdd(aCabExcel, {"Centro de Custo"  , "C", 014, 00 })
   aAdd(aCabExcel, {"Item Contábil"    , "C", 014, 00 })
   aAdd(aCabExcel, {"Pedido de Venda"  , "C", 006, 00 })

   MsgRun("Aguarde! Preparando Dados ..."     , "Selecionando os Registros", {|| kkSaidasft(aCabExcel, @aItensExcel)})
   MsgRun("Aguarde! Gerando Arquivo Excel ...", "Exportando os Registros para o Excel", {||DlgToExcel({{"GETDADOS","NOTAS FISCAIS REFERENTE AO PERÍODO DE " + Dtoc(dDataInicial) + " ATÉ " + Dtoc(dDataFinal), aCabExcel,aItensExcel}})})

Return(.T.)

// ##############################################
// Função que gera o arquivo CSV para gravação ##
// ##############################################
Static Function kkSaidaSFT(aHeader, aCols)

   Local nContar := 0
   
   For nContar = 1 to Len(aBrowse)

       aAdd( aCols, {aBrowse[nContar,01] ,;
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
                     ""                  })                                                                                                                                                                                                                                                                                                                                                                                                                                           
   Next nContar

Return(.T.)





/*

// Função que abre janela com o resumo da importação do tírulos realizada.
Static Function MostraResumoBaixa(kArquivo, aConsulta)

   Local lChumba       := .F.
   Local cNomeArquivo  := kArquivo
   Local oGet1
   Local nContar      := 0
   Local lDataExiste  := .F.
   Local nLancado     := 0
   Local aDatasLanc	  := {}
   Local cComboBx1
   
   Private aBrowse    := {}
   Private oBrowse

   Private nTotRegistros := 0
   Private nTotRecebido  := 0
   Private nTotBoletos   := 0
   Private nTotRetencao  := 0
   Private nTotCartao    := 0

   Private oGet2
   Private oGet3
   Private oGet4
   Private oGet5
   Private oGet6

   Private oDlgLog

   aAdd( aDatasLanc, "Todas as Datas" )

   For nContar = 1 to Len(aConsulta)
       
       // Trata a legenda
	   Do Case
	      Case Substr(aConsulta[nContar,10],01,01) == "0"
	           _Legenda := "2"
	      Case Substr(aConsulta[nContar,10],01,01) == "X"
	           _Legenda := "5"
	      Case Substr(aConsulta[nContar,10],01,01) == "9"
	           _Legenda := "8"
          Otherwise  
		       _Legenda := "1"
       EndCase

       // Carrega o array aBrowse
	   aAdd( aBrowse, { _Legenda              ,;
	                    aConsulta[nContar,01] ,;
	                    aConsulta[nContar,02] ,;	   
	                    aConsulta[nContar,03] ,;	   
	                    aConsulta[nContar,04] ,;	   
	                    aConsulta[nContar,05] ,;	   
	                    aConsulta[nContar,06] ,;	   
	                    aConsulta[nContar,07] ,;	   
	                    aConsulta[nContar,08] ,;	   
	                    aConsulta[nContar,09] ,;	   
	                    aConsulta[nContar,10] ,;	   
	                    aConsulta[nContar,11] })
       
       nTotRegistros := nTotRegistros + 1
       nTotRecebido  := nTotRecebido  + Val(aConsulta[nContar,06])
       nTotBoletos   := nTotBoletos    + Val(aConsulta[nContar,07])
       nTotRetencao  := nTotRetencao  + Val(aConsulta[nContar,08])
       nTotCartao    := nTotCartao    + Val(aConsulta[nContar,09])

	   // Verifica se a data lida já está registrada no array aDatasLanc
       lDataExiste := .F.
	   
	   For nLancado = 1 to Len(aDatasLanc)
           If aDatasLanc[nLancado] == aConsulta[nContar,05]
		      lDataExiste := .T.
			  Exit
		   Endif
	   Next nLancado	   	  

       If lDataExiste == .F.
	      aAdd( aDatasLanc, aConsulta[nContar,05])
	   Endif	  

   Next nContar 

   If Len(aBrowse) == 0
      aAdd( aBrowse, {"1", "", "", "", "", "", 0, 0, 0, 0, "", 0})
   Endif

   DEFINE MSDIALOG oDlgLog TITLE "Resumo Baixa de Títulos Total Voice" FROM C(183),C(002) TO C(620),C(1000) PIXEL

   @ C(002),C(005) Say "Arquivo de Títulos Importado" Size C(073),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(002),C(382) Say "Data a ser pesquisa"          Size C(053),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(005) Say "Total Registros da Data"      Size C(064),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(077) Say "Total Recebido"               Size C(050),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(149) Say "Total Taxa Boletos"           Size C(051),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(220) Say "Total Retenções"              Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(292) Say "Total Taxa Cartões"           Size C(051),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog

   @ C(012),C(382) ComboBox cComboBx1 Items aDatasLanc Size C(092),C(010) PIXEL OF oDlgLog On Change PESQDATACON(aConsulta, cComboBx1)

   @ C(012),C(005) MsGet oGet1 Var cNomeArquivo Size C(359),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba

   @ C(203),C(006) MsGet oGet2 Var Transform(nTotRegistros, "@E 999999")         Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba
   @ C(203),C(077) MsGet oGet3 Var Transform(nTotRecebido , "@E 999,999,999.99") Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba
   @ C(203),C(149) MsGet oGet4 Var Transform(nTotBoletos  , "@E 999,999,999.99") Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba
   @ C(203),C(220) MsGet oGet5 Var Transform(nTotRetencao , "@E 999,999,999.99") Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba
   @ C(203),C(292) MsGet oGet6 Var Transform(nTotCartao   , "@E 999,999,999.99") Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba

   @ C(203),C(361) Button "Taxas"      Size C(020),C(012) PIXEL OF oDlgLog ACTION( kMostraTaxas() )
   @ C(203),C(381) Button "Corrigir"   Size C(037),C(012) PIXEL OF oDlgLog ACTION( kAcertaRegistro() )
   @ C(203),C(421) Button "Ger. Excel" Size C(037),C(012) PIXEL OF oDlgLog ACTION( GeraSaidaExcel() )   
   @ C(203),C(461) Button "Voltar"     Size C(037),C(012) PIXEL OF oDlgLog ACTION( oDlgLog:End() )

   oBrowse := TCBrowse():New( 035 , 005, 633, 209,,{'Leg'                ,; // 01 - Legenda
	                                                'Data Liquidação.'   ,; // 02 - Data de Liquidação do Título
                                                    'Nº Título'          ,; // 03 - Nº do Título
                                                    'Prefixo'            ,; // 04 - Prefixo
                                                    'Parcela'            ,; // 05 - Parcela
                                                    'Data Crédito'       ,; // 06 - Data de Crédito
                                                    'Valor Recebido'     ,; // 07 - Valor Recebido
                                                    'Taxa Boleto'        ,; // 08 - Valor Taxa Boleto
                                                    'Retenção'           ,; // 09 - Valor Retenção
                                                    'Taxa Cartão'        ,; // 10 - valor Taxa Cartão
                                                    'Status da Baixa'    ,; // 11 - Status da Baixa
                                                    'Recno'             },; // 12 - Recno SE5
													{20,50,50,50},oDlgLog,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, ) // 40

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
                         aBrowse[oBrowse:nAt,12]}}

   ACTIVATE MSDIALOG oDlgLog CENTERED 

Return(.T.)

// Função que carrega o browse aBrowse com dados da data selecionada no comnobox
Static Function PESQDATACON(aConsulta, cComboBx1)

   Local nContar := 0

   aBrowse := {}

   nTotRegistros := 0
   nTotRecebido  := 0
   nTotBoletos   := 0
   nTotRetencao  := 0
   nTotCartao    := 0

   For nContar = 1 to Len(aConsulta)

       If Upper(Alltrim(cComboBx1)) == "TODAS AS DATAS"
       Else
	      If Alltrim(aConsulta[nContar,05]) <> Alltrim(cComboBx1)
             Loop
		  Endif
	   Endif	  

       // Trata a legenda
	   Do Case
	      Case Substr(aConsulta[nContar,10],01,01) == "0"
	           _Legenda := "2"
	      Case Substr(aConsulta[nContar,10],01,01) == "X"
	           _Legenda := "5"
	      Case Substr(aConsulta[nContar,10],01,01) == "9"
	           _Legenda := "8"
          Otherwise  
		       _Legenda := "1"
       EndCase

       // Carrega o array aBrowse
       aAdd( aBrowse, { _Legenda              ,; 
                        aConsulta[nContar,01] ,;
                        aConsulta[nContar,02] ,;	   
                        aConsulta[nContar,03] ,;	   
                        aConsulta[nContar,04] ,;	   
                        aConsulta[nContar,05] ,;	   
                        aConsulta[nContar,06] ,;	   
                        aConsulta[nContar,07] ,;	   
                        aConsulta[nContar,08] ,;	   
                        aConsulta[nContar,09] ,;	   
                        aConsulta[nContar,10] ,;	   
                        aConsulta[nContar,11] })

       nTotRegistros := nTotRegistros + 1
       nTotRecebido  := nTotRecebido  + Val(aConsulta[nContar,06])
       nTotBoletos   := nTotBoletos   + Val(aConsulta[nContar,07])
       nTotRetencao  := nTotRetencao  + Val(aConsulta[nContar,08])
       nTotCartao    := nTotCartao    + Val(aConsulta[nContar,09])

   Next nContar	   

   If len(aBrowse) == 0
      aAdd( aBrowse, {"1", "", "", "", "", "", 0, 0, 0, 0, "", 0})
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
                         aBrowse[oBrowse:nAt,12]}}

   oBrowse:Refresh()

Return(.t.)   

// Função que gera a saída do array aBrowse em Excel
Static Function GeraSaidaExcel()

   Local aCabExcel   :={}
   Local aItensExcel :={}

   AADD(aCabExcel, {"Data liquidação"  , "C", 010, 00 })
   AADD(aCabExcel, {"Nº Título"        , "C", 009, 00 })
   AADD(aCabExcel, {"Prefixo"          , "C", 003, 00 })
   AADD(aCabExcel, {"Parcela"          , "C", 002, 00 })
   AADD(aCabExcel, {"Data Crédito"     , "C", 010, 00 })
   AADD(aCabExcel, {"Valor Recebido"   , "N", 010, 02 })
   AADD(aCabExcel, {"Taxa Boleto"      , "N", 005, 00 })
   AADD(aCabExcel, {"Retenção"         , "N", 010, 02 })
   AADD(aCabExcel, {"Taxa cartão"      , "N", 005, 00 })
   AADD(aCabExcel, {"Status da Baixa"  , "C", 150, 02 })

   MsgRun("Aguarde! Preparando Dados ..."     , "Selecionando os Registros", {|| kkSaidaExcel(aCabExcel, @aItensExcel)})
   MsgRun("Aguarde! Gerando Arquivo Excel ...", "Exportando os Registros para o Excel", {||DlgToExcel({{"GETDADOS","BAIXAS DE TÍTULOS REFERENTE AO ARQUIVO: " + Alltrim(cArquivo1), aCabExcel,aItensExcel}})})

Return(.T.)

// ##############################################
// Função que gera o arquivo CSV para gravação ##
// ##############################################
Static Function kkSaidaExcel(aHeader, aCols)

   Local nContar := 0
   
   For nContar = 1 to Len(aBrowse)

       aAdd( aCols, {aBrowse[nContar,02] ,;
                     aBrowse[nContar,03] ,;       
                     aBrowse[nContar,04] ,;       
                     aBrowse[nContar,05] ,;       
                     aBrowse[nContar,06] ,;       
                     aBrowse[nContar,07] ,;       
                     aBrowse[nContar,08] ,;       
                     aBrowse[nContar,09] ,;       
                     aBrowse[nContar,10] ,;       
                     aBrowse[nContar,11] ,;       
                     ""                  })                                                                                                                                                                                                                                                                                                                                                                                                                                           
   Next nContar

Return(.T.)

// ###############################################
// Função que acerta o lançamento selecioinados ##
// ###############################################
Static Function kAcertaRegistro()

   Local nContar := 0

   For nContar = 1 To Len(aBrowse)
   
       If aBrowse [nContar,01] <> "2"
          Loop
       Endif

       // Corrige o lançamento da Movimentação Bancária (SE5)
       DbSelectArea("SE5")
       DbSetOrder(1)
       DbGoTo( aBrowse[nContar,12] )
       RecLock("SE5",.F.)
       SE5->E5_BANCO   := "P02"
       SE5->E5_AGENCIA := "P0002"
       SE5->E5_CONTA   := "P00000002 "
       SE5->( MsUnLock() )

   Next nContar

   oDlgLog:End()

   MsgAlert("Registros corrigidos com sucesso!")

Return(.T.)

// #######################################
// Função que mostra os valores da taxa ##
// #######################################
Static Function kMostraTaxas()

   Local nContar   := 0
   Local cMensagem := ""

   cMensagem := ""

   For nContar = 1 to Len(aCartao)
       cMensagem := cMensagem + Dtoc(aCartao[nContar,01]) + " = R$ " + Alltrim(Str(aCartao[nContar,02],10,02)) + chr(13) + chr(10)
   Next nContar

   MsgAlert(cmensagem, "Valor Taxa Cartão")    

Return(.T.)   

*/
