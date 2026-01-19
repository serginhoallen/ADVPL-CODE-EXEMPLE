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

   Private aTiposReg := {"1 - Reg. Válidos","2 - Reg. Deletados", "3 - Ambos"}

   Private dDataIni  := Ctod("  /  /    ")
   Private dDataFim  := Ctod("  /  /    ")
   Private cNotaIni  := Space(09)
   Private cNotaFim  := Space(09)
   Private cSerie 	 := Space(03)

   Private cComboBx1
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

   aAdd( aBrowse, { "1", "", "", "", "", "", "", "", "", "", "", "" })

   DEFINE MSDIALOG oDlg TITLE "Consulta Documentos - Análise EFD" FROM C(183),C(002) TO C(620),C(1000) PIXEL

   @ C(206),C(005) Jpeg FILE "br_verde.png"    Size C(009),C(009) PIXEL NOBORDER OF oDlg
   @ C(206),C(095) Jpeg FILE "br_vermelho.png" Size C(009),C(009) PIXEL NOBORDER OF oDlg

   @ C(206),C(017) Say "Documentos Válidos"    Size C(071),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(206),C(108) Say "Documentos Deletados"  Size C(092),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(005),C(005) Say "DT Emissão Inicial" Size C(044),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(054) Say "DT Emissão final"   Size C(041),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(104) Say "Nota Fiscal DE"     Size C(039),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(156) Say "Nota Fiscal ATÉ"    Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(207) Say "Série"              Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(231) Say "Tipos de Registros" Size C(049),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(015),C(005) MsGet    oGet1 Var dDataIni        Size C(043),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(015),C(054) MsGet    oGet2 Var dDataFim        Size C(043),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(015),C(104) MsGet    oGet3 Var cNotaIni        Size C(046),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(015),C(156) MsGet    oGet4 Var cNotaFim        Size C(046),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(015),C(208) MsGet    oGet5 Var cSerie          Size C(017),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(015),C(231) ComboBox cComboBx1 Items aTiposReg Size C(072),C(010)                              PIXEL OF oDlg   

   @ C(015),C(309) Button "Pesquisar" Size C(037),C(009) PIXEL OF oDlg ACTION( CarregaAnalise() )
   @ C(203),C(421) Button "Excel"     Size C(037),C(012) PIXEL OF oDlg ACTION( GeraSaidaExcelEFD() )
   @ C(203),C(461) Button "Voltar"    Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

   oBrowse := TCBrowse():New( 035 , 005, 633, 220,,{'Leg'            ,; // 01
                                                    'Filial'         ,; // 02
                                                    'Dt Emissão'     ,; // 03
                                                    'Nº Documento'   ,; // 04
                                                    'Série'          ,; // 05
                                                    'Produto'        ,; // 06
                                                    'Total Produto'  ,; // 07
                                                    'TES'            ,; // 08
                                                    'Gera Duplic.'   ,; // 09
                                                    '% Desconto'     ,; // 10
                                                    'Valor Desconto' ,; // 11
                                                    'Dt Exclusão'   },; // 12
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
                         aBrowse[oBrowse:nAt,12]}}

   ACTIVATE MSDIALOG oDlg CENTERED 

Return(.T.)

// Função que carrega o array Browse
Static Function CarregaAnalise()

   MsgRun("Aguarde! Pesquisando documentos para o período informado ...", "Pesquisa Documentos",{|| xCarregaAnalise() })

Return(.T.)

// Função que realiza a pesquisa dos ocumentos
Static Function xCarregaAnalise()

   Local cSql := ""

   If dDataIni == Ctod("  /  /    ")
      MsgAlert("Data de vencimento inicial para pesquisa não informada. Verifique!", "ATENÇÃO!")
      Return(.T.)
   Endif   

   If dDataFim == Ctod("  /  /    ")
      MsgAlert("Data de vencimento final para pesquisa não informada. Verifique!", "ATENÇÃO!")
      Return(.T.)
   Endif   

   aBrowse    := {}

   // Pesquisa os Registros na Tabela SD2 - Ítens de nota Fiscal
   If Select("T_SD2") > 0
      T_SD2->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT SD2.D2_FILIAL ,"
   cSql += "       SD2.D2_EMISSAO,"
   cSql += "	    SD2.D2_DOC    ,"
   cSql += "       SF4.F4_DUPLIC ,"	   
   cSql += "       SD2.D_E_L_E_T_ AS DELETADO,"
   cSql += "       SD2.D2_SERIE  ,"
   cSql += "	    SD2.D2_COD    ,"
   cSql += "	    SD2.D2_TOTAL  ,"
   cSql += "	    SD2.D2_TES    ,"
   cSql += "	    SD2.D2_DESC   ,"
   cSql += "	    SD2.D2_DESCON ,"
   cSql += "      (SELECT F2_DTEXCL "
   cSQl += "         FROM " + RetSqlName("SF2") 
   cSql += "        WHERE F2_FILIAL = SD2.D2_FILIAL"
   cSql += "          AND F2_DOC    = SD2.D2_DOC   "
   cSql += "          AND F2_SERIE  = SD2.D2_SERIE) AS F2_DTEXCL"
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

   Do Case 
      Case Substr(cComboBx1,01,01) == "1"
           cSql += "   AND SD2.D_E_L_E_T_ = ''
      Case Substr(cComboBx1,01,01) == "2"
           cSql += "   AND SD2.D_E_L_E_T_ = '*'
   EndCase

   cSql += "   AND SF4.F4_CODIGO = SD2.D2_TES 
   cSql += "   AND SF4.D_E_L_E_T_ = ''
   cSql += " ORDER BY SD2.D2_EMISSAO, SD2.D2_DOC, SD2.D2_SERIE"

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SD2", .T., .T. )

   T_SD2->( DbGoTop() )

   WHILE !T_SD2->( EOF() )

      _Legenda  := IIF(Empty(Alltrim(T_SD2->DELETADO)), "2", "8")
      _DataEmis := Substr(T_SD2->D2_EMISSAO,07,02) + "/" + ;
                   Substr(T_SD2->D2_EMISSAO,05,02) + "/" + ;
                   Substr(T_SD2->D2_EMISSAO,01,04)
      _DataExcl := Substr(T_SD2->F2_DTEXCL,07,02) + "/" + ;
                   Substr(T_SD2->F2_DTEXCL,05,02) + "/" + ;
                   Substr(T_SD2->F2_DTEXCL,01,04)

      aAdd( aBrowse, { _Legenda          ,; // 01
                       T_SD2->D2_FILIAL  ,; // 02
                       _DataEmis         ,; // 03
                       T_SD2->D2_DOC     ,; // 04
                       T_SD2->D2_SERIE   ,; // 05
                       T_SD2->D2_COD     ,; // 06
                       T_SD2->D2_TOTAL   ,; // 07
                       T_SD2->D2_TES     ,; // 08
                       T_SD2->F4_DUPLIC  ,; // 09
                       T_SD2->D2_DESC    ,; // 10
                       T_SD2->D2_DESCON  ,; // 11
                       _DataExcl         }) // 12
      
      T_SD2->( DbSkip() )

   ENDDO

   If Len(aBrowse) == 0
      aAdd( aBrowse, { "1", "", "", "", "", "", "", "", "", "", "", "" })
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
   
Return(.T.)

// Função que gera a saída do array aBrowse em Excel
Static Function GeraSaidaExcelEFD()

   Local aCabExcel   :={}
   Local aItensExcel :={}

   If aBrowse[01,01] == "1"
      MsgAlert("Necessário realizar a pesquisa para gerar Excel. Verifique!", "ATENÇÃO!")
      Return(.T.)
   Endif   

   AADD(aCabExcel, {"Deletada"         , "C", 001, 00 })
   AADD(aCabExcel, {"Filial"           , "C", 006, 00 })
   AADD(aCabExcel, {"Data Emissão"     , "C", 010, 00 })
   AADD(aCabExcel, {"Nº Documento"     , "C", 009, 00 })
   AADD(aCabExcel, {"Série"            , "C", 003, 00 })
   AADD(aCabExcel, {"Cód. Produto"     , "C", 015, 00 })
   AADD(aCabExcel, {"Total do Produto" , "N", 010, 02 })
   AADD(aCabExcel, {"TES"              , "C", 003, 00 })
   AADD(aCabExcel, {"gera Duplicata"   , "C", 001, 00 })
   AADD(aCabExcel, {"% Desconto"       , "N", 006, 02 })
   AADD(aCabExcel, {"Valor Desconto"   , "N", 010, 02 })   
   AADD(aCabExcel, {"Data Exclusão"    , "C", 010, 00 })   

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
                     ""                  })                                                                                                                                                                                                                                                                                                                                                                                                                                           
   Next nContar

Return(.T.)
