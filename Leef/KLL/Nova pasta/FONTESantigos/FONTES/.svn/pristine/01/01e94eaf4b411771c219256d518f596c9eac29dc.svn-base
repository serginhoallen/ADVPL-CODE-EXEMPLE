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
// Referencia: SOLTEAVI.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                             ##
// Data......: 24/09/2018                                                          ##
// Objetivo..: Gera Aviso de embarque Automaticamente por Schedule                 ##
//   PREPARE ENVIRONMENT EMPRESA '01' FILIAL '01'                                  ##
//   RESET ENVIRONMENT                                                             ##
// ##################################################################################

User Function SOLTEAVI()

   Local cSql        := ""
   Local nContar     := 0
   Local nLaco       := 0
   Local nProximo    := ""
   Local nQuantidade := 0

   Private aLista  := {}
   Private aBrowse := {}

   // ##################################
   // Variáveis do Parametrizador EDI ##
   // ##################################
   Private xZPE_IPRO := Space(003)
   Private xZPE_VERS := Space(002)
   Private xZPE_CTRA := Space(005)
   Private xZPE_CTMI := Space(008)
   Private xZPE_NTMI := Space(025)
   Private xZPE_CREC := Space(008)
   Private xZPE_NREC := Space(025)
   Private xZPE_UPEC := Space(250)
   Private xZPE_UPED := Space(250)
   Private xZPE_UGER := Space(250)
   Private xZPE_UAPR := Space(250)
   Private xZPE_UREP := Space(250)
   Private xZPE_UEST := Space(250)
   Private xZPE_UTRA := Space(250)
   Private xZPE_CLIE := Space(250)
   Private xZPE_CPEC := Space(250)
   Private xZPE_CAVI := Space(250)
   Private xZPE_LPEC := Space(001)
   Private xZPE_LAVI := Space(001)
   Private xZPE_HPEC := Space(001)
   Private xZPE_HAVI := Space(001)

   Private nHdl

   SET CENTURY ON
   SET DATE BRIT

   // #############################################
   // Prepra o ambiente para rodar via Scheduler ##
   // #############################################
   Prepare Environment Empresa "99" Filial "01" Modulo "FAT" tables "SC5", "SC6", "SB1", "SE4", "DA0", "SA1"

   // ########################################################################
   // Verifica se existe a pasta \LOGPARAMEDI. Caso não exista, será criada ##
   // ########################################################################
   If !ExistDir( "\LOGPARAMEDI" )

      nRet := MakeDir( "\LOGPARAMEDI" )

      If nRet != 0
         RESET ENVIRONMENT
         Return(.T.)
      Endif

   Endif

   // ################################################################################
   // Envia para a função que consiste e carrega as variáveis do parametrizador EDI ##
   // ################################################################################
   If pCargaParametros()
   Else
      RESET ENVIRONMENT
      Return(.T.)
   Endif

   If xZPE_LAVI == "N"

      cString := ""
      cString += "--------------------------------------------------------------------------" + chr(13) + chr(10)
      cString += "LOG DE ERRO DO PARAMETRIZADOR EDI"                                          + chr(13) + chr(10)
      cString += "--------------------------------------------------------------------------" + chr(13) + chr(10)
      cString += "Data do Log.: " + Dtoc(Date())                                              + chr(13) + chr(10)
      cString += "Hora do Log.: " + Time()                                                    + chr(13) + chr(10)
      cString += "Usuário.....: " + cUserName                                                 + chr(13) + chr(10)
      cString += "--------------------------------------------------------------------------" + chr(13) + chr(10)
      cString += "Sistema está parametrizado para não executar o Envio de Aviso de Embarque." + chr(13) + chr(10)
      cString += "Verifique o parametrizador de EDI para habilitar este processo."            + chr(13) + chr(10)
      cString += "--------------------------------------------------------------------------"

      kData    := Strzero(Day(date()),2) + Strzero(Month(date()),2) + Strzero(Year(date()),4)
      kHora    := Substr(Time(),01,02) + Substr(Time(),04,02) + Substr(Time(),07,02)
      cLogEDIPar := "\LOGPARAMEDI\LOGPARAMEDI_" + aLista[nContar,04] + "_" + kData + "_" + kHora + ".TXT"
      nHdl := fCreate(Alltrim(cLogEDIPar))
      fWrite (nHdl, cString )
      fClose(nHdl)

      RESET ENVIRONMENT
      Return(.T.)

   Endif

   // #################################################################################
   // Prepara a data inicial e final para pesquisa (Sempre o período do mês vigente) ##
   // #################################################################################
   cInicial := Ctod("01/" + Strzero(Month(Date()),2) + "/" + Strzero(Year(Date()),4))

   Do Case
      Case Alltrim(Str(Month(Date())))$("1#3#5#7#8#10#12")
           cFinal   := Ctod("31/" + Strzero(Month(Date()),2) + "/" + Strzero(Year(Date()),4))
      Case Alltrim(Str(Month(Date())))$("4#6#9#11")
           cFinal   := Ctod("30/" + Strzero(Month(Date()),2) + "/" + Strzero(Year(Date()),4))
      Case Alltrim(Str(Month(Date())))$("2")
           cFinal   := Ctod(IIF(Mod(Year(Date()),4) == 0, "29/", "28/") + Strzero(Month(Date()),2) + "/" + Strzero(Year(Date()),4))
   EndCase

   // ###################################################################################
   // Pesquisa as notas fiscais que ainda não foi enviado o Aviso de embarque a Scania ##
   // ###################################################################################
   For nContar = 1 to U_P_OCCURS(T_PARAMETROS->ZPE_CLIE, "|", 1)

       // ################################################################
       // Separa o código do cliente/ loja para pesquisa dos documentos ##
       // ################################################################
       cCliente := Substr(U_P_CORTA(T_PARAMETROS->ZPE_CLIE, "|", nContar),01,06)
       cLoja    := Substr(U_P_CORTA(T_PARAMETROS->ZPE_CLIE, "|", nContar),07,02)

       aBrowse := {}

       // #################################################################################
       // Pesquisa os documentos que ainda não foram enviados para a Filial/cliente/loja ##
       // #################################################################################
       If Select("T_NOTAS") > 0
          T_NOTAS->( dbCloseArea() )
       EndIf

       cSql := ""
       cSql := "SELECT SD2.D2_FILIAL ,"
       cSql += "       SD2.D2_EMISSAO,"
       cSql += "       SD2.D2_DOC    ,"
       cSql += "	   SD2.D2_SERIE  ,"
       cSql += "       SD2.D2_CLIENTE,"
       cSql += "       SD2.D2_LOJA   ,"
       cSql += "	   SD2.D2_ITEM   ,"
       cSql += "	   SD2.D2_COD    ,"
       cSql += "	   SB1.B1_DESC   ,"
       cSql += "	   SD2.D2_UM     ,"
       cSql += "	   SD2.D2_QUANT  ,"
       cSql += "	   SD2.D2_PRCVEN ,"
       cSql += "	   SD2.D2_TOTAL  ,"
       cSql += " 	   SD2.D2_DESCON ,"
       cSql += "	   SD2.D2_BASEICM,"
       cSql += "	   SD2.D2_PICM   ,"
       cSql += "	   SD2.D2_VALICM ,"
       cSql += "	   SD2.D2_BASEIPI,"
       cSql += "	   SD2.D2_IPI    ,"
       cSql += "	   SD2.D2_VALIPI ,"
       cSql += "       SD2.D2_AEMB    "
       cSql += "  FROM " + RetSqlName("SD2") + " SD2, "
       cSql += "       " + RetSqlName("SB1") + " SB1  "
       cSql += " WHERE SD2.D2_FILIAL   = '" + Alltrim(cFilAnt) + "'"
       cSql += "   AND SD2.D2_EMISSAO >= CONVERT(DATETIME,'" + Dtoc(cInicial) + "', 103)"
       cSql += "   AND SD2.D2_EMISSAO <= CONVERT(DATETIME,'" + Dtoc(cFinal)   + "', 103)"
       cSql += "   AND SD2.D_E_L_E_T_  = ''"
       cSql += "   AND SB1.B1_COD      = SD2.D2_COD"
       cSql += "   AND SB1.D_E_L_E_T_  = ''"
       cSql += "   AND SD2.D2_CLIENTE  = '" + Alltrim(cCliente) + "'"
       cSql += "   AND SD2.D2_LOJA     = '" + Alltrim(cLoja)    + "'"
       cSql += "   AND SD2.D2_AEMB     = ''"

       cSql := ChangeQuery( cSql )
       dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_NOTAS", .T., .T. )

       T_NOTAS->( DbGotop() )

       WHILE !T_NOTAS->( EOF() )

          // ########################################################
          // Pesquisa a quantidade de produtos da nota fiscal lida ##
          // ########################################################
          If Select("T_QPRODUTOS") > 0
             T_QPRODUTOS->( dbCloseArea() )
          EndIf

          cSql := ""
          cSql := "SELECT COUNT(D2_COD) AS QTD_PRODUTOS "
          cSql += "  FROM " + RetSqlNAme("SD2")
          cSql += " WHERE D2_FILIAL  = '" + Alltrim(T_NOTAS->D2_FILIAL)  + "'"
          cSql += "   AND D2_DOC     = '" + Alltrim(T_NOTAS->D2_DOC)     + "'"
          cSql += "   AND D2_SERIE   = '" + Alltrim(T_NOTAS->D2_SERIE)   + "'"
          cSql += "   AND D2_CLIENTE = '" + Alltrim(T_NOTAS->D2_CLIENTE) + "'"
          cSql += "   AND D2_LOJA    = '" + Alltrim(T_NOTAS->D2_LOJA)    + "'"
          cSql += "   AND D_E_L_E_T_ = ''"

          cSql := ChangeQuery( cSql )
          dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_QPRODUTOS", .T., .T. )

          // ###############################################################################
          // Pesquisa o valor total dos produtos para proporcionalizar valores adicionais ##
          // ###############################################################################
          If Select("T_TPRODUTOS") > 0
             T_TPRODUTOS->( dbCloseArea() )
          EndIf

          cSql := ""
          cSql := "SELECT SUM(D2_TOTAL) AS TOT_PRODUTOS "
          cSql += "  FROM " + RetSqlNAme("SD2")
          cSql += " WHERE D2_FILIAL  = '" + Alltrim(T_NOTAS->D2_FILIAL)  + "'"
          cSql += "   AND D2_DOC     = '" + Alltrim(T_NOTAS->D2_DOC)     + "'"
          cSql += "   AND D2_SERIE   = '" + Alltrim(T_NOTAS->D2_SERIE)   + "'"
          cSql += "   AND D2_CLIENTE = '" + Alltrim(T_NOTAS->D2_CLIENTE) + "'"
          cSql += "   AND D2_LOJA    = '" + Alltrim(T_NOTAS->D2_LOJA)    + "'"
          cSql += "   AND D_E_L_E_T_ = ''"

          cSql := ChangeQuery( cSql )
          dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_TPRODUTOS", .T., .T. )

          // ################################################################################
          // Pesquisa os valores de Frete, Desconto, Despesas e Seguro da Nota Fiscal lida ##
          // ################################################################################
          If Select("T_VALORES") > 0
             T_VALORES->( dbCloseArea() )
          EndIf

          cSql := ""
          cSql := "SELECT F2_FILIAL ,"
          cSql += "       F2_DOC    ,"
 	      cSql += "       F2_SERIE  ,"
 	      cSql += "       F2_FRETE  ,"
 	      cSql += "       F2_SEGURO ,"
  	      cSql += "       F2_DESCONT,"
          cSql += "       F2_DESPESA "
          cSql += "  FROM " + RetSqlName("SF2")
          cSql += " WHERE F2_FILIAL  = '" + Alltrim(T_NOTAS->D2_FILIAL)  + "'"
          cSql += "   AND F2_DOC     = '" + Alltrim(T_NOTAS->D2_DOC)     + "'"
          cSql += "   AND F2_SERIE   = '" + Alltrim(T_NOTAS->D2_SERIE)   + "'"
          cSql += "   AND F2_CLIENTE = '" + Alltrim(T_NOTAS->D2_CLIENTE) + "'"
          cSql += "   AND F2_LOJA    = '" + Alltrim(T_NOTAS->D2_LOJA)    + "'"
          cSql += "   AND D_E_L_E_T_ = ''""

          cSql := ChangeQuery( cSql )
          dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_VALORES", .T., .T. )

          // ########################################
          // Calcula Valores Adicionais ao produto ##
          // ########################################
          kFrete    := (T_VALORES->F2_FRETE   * ((T_NOTAS->D2_TOTAL / T_TPRODUTOS->TOT_PRODUTOS) * 100)/100)
          kSeguro   := (T_VALORES->F2_SEGURO  * ((T_NOTAS->D2_TOTAL / T_TPRODUTOS->TOT_PRODUTOS) * 100)/100)
          kDesconto := (T_VALORES->F2_DESCONT * ((T_NOTAS->D2_TOTAL / T_TPRODUTOS->TOT_PRODUTOS) * 100)/100)
          kDespesa  := (T_VALORES->F2_DESPESA * ((T_NOTAS->D2_TOTAL / T_TPRODUTOS->TOT_PRODUTOS) * 100)/100)
          kTotal    := T_NOTAS->D2_TOTAL + kFrete + kSeguro - kDesconto - kDespesa

          // ##########################################################
          // Carrega o Array aBrowse com os dados a serem utilizados ##
          // ##########################################################
          aAdd( aBrowse, { .T.                ,; // 01
                           ""                 ,; // 02
                           T_NOTAS->D2_EMISSAO,; // 03
                           T_NOTAS->D2_DOC    ,; // 04
                           T_NOTAS->D2_SERIE  ,; // 05
                           T_NOTAS->D2_ITEM   ,; // 06
                           T_NOTAS->D2_COD    ,; // 07
                           T_NOTAS->B1_DESC   ,; // 08
                           T_NOTAS->D2_UM     ,; // 09
                           T_NOTAS->D2_QUANT  ,; // 10
                           T_NOTAS->D2_PRCVEN ,; // 11
                           T_NOTAS->D2_TOTAL  ,; // 12
                           kFrete             ,; // 13
                           kSeguro            ,; // 14
                           kDesconto          ,; // 15
                           kDespesa           ,; // 16
                           kTotal             ,; // 17
                           T_NOTAS->D2_BASEICM,; // 18
                           T_NOTAS->D2_PICM   ,; // 19
                           T_NOTAS->D2_VALICM ,; // 20
                           T_NOTAS->D2_BASEIPI,; // 21
                           T_NOTAS->D2_IPI    ,; // 22
                           T_NOTAS->D2_VALIPI ,; // 23
                           T_NOTAS->D2_CLIENTE,; // 24
                           T_NOTAS->D2_LOJA   }) // 25

          T_NOTAS->( DbSkip() )

       ENDDO

       If Len(aBrowse) == 0
          Loop
       Endif

       // ############################################################################################
       // Atualiza as tabelas ZLC e ZLD  Aviso de embarque com registros Aprovados para Transmissão ##
       // ############################################################################################

       // ###########################################################
       // Conta a quantidade de notas fiscais a serem transmitidas ##
       // ###########################################################
       For nLaco = 1 to Len(aBrowse)
           If aBrowse[nLaco,01] == .T.
              nQuantidade := nQuantidade + 1
           Endif
       Next nLaco

       // ########################################################
       // Pesquisa o próximo código para inclusão da tabela ZLC ##
       // ########################################################
       If Select("T_PROXIMO") > 0
          T_PROXIMO->( dbCloseArea() )
       EndIf

       cSql := ""
       cSql := "SELECT MAX(ZLC_CODI) AS PROXIMO "
       cSql += "  FROM " + RetSqlName("ZLC")
       cSql += " WHERE ZLC_FILIAL = '" + Alltrim(cFilAnt) + "'"
       cSql += "   AND D_E_L_E_T_ = ''"

       cSql := ChangeQuery( cSql )
       dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PROXIMO", .T., .T. )

       nProximo := IIF(T_PROXIMO->( EOF() ), "000001", Strzero((INT(VAL(T_PROXIMO->PROXIMO)) + 1),6))

       // #######################
       // Inclui na tabelq ZLC ##
       // #######################
       DbSelectArea("ZLC")
       Reclock("ZLC",.T.)
       ZLC->ZLC_FILIAL := cFilAnt
       ZLC->ZLC_CODI   := nProximo
       ZLC->ZLC_DATA   := Date()
       ZLC->ZLC_HORA   := Time()
       ZLC->ZLC_USUA   := cUsername
       ZLC->ZLC_STAT   := "6"
       ZLC->ZLC_DAPR   := Date()
       ZLC->ZLC_HAPR   := Time()
       ZLC->ZLC_APRO   := cUsername
       ZLC->ZLC_ARQU   := Space(250)
       ZLC->ZLC_OBSE   := "Aprovado Automaticamente por Scheduler"
       ZLC->ZLC_DTRA   := Ctod("  /  /    ")
       ZLC->ZLC_HTRA   := Space(010)
       ZLC->ZLC_UTRA   := Space(020)
       ZLC->ZLC_QNOT   := nQuantidade
       ZLC->ZLC_CLIE   := cCliente
       ZLC->ZLC_LOJA   := cLoja
       MsUnlock()

       // ##########################################################################################
       // Carrega o Arrau aLista com os documentos que deverão ser enviados os Avisos de Embarque ##
       // ##########################################################################################
       aAdd( aLista, { .T.                ,;
                       "6"                ,;
                       cFilAnt            ,;
                       nProximo           ,;
                       cCliente           ,;
                       cLoja              ,;
                       ""                 ,;
                       Date()             ,;
                       Time()             ,;
                       cUserName          ,;
                       Date()             ,;
                       Time()             ,;
                       cUserName          ,;
                       Date()             ,;
                       Time()             ,;
                       cUserName          })

       // ####################################
       // Inclui o documentos na tabela ZLD ##
       // ####################################
       For nLaco = 1 to Len(aBrowse)

           If aBrowse[nLaco,01] == .F.
              Loop
           Endif

           DbSelectArea("ZLD")
           Reclock("ZLD",.T.)
           ZLD->ZLD_FILIAL := cFilAnt
           ZLD->ZLD_CODI   := nProximo
           ZLD->ZLD_EMIS   := Ctod(Substr(aBrowse[nLaco,3],07,02) + "/" + Substr(aBrowse[nLaco,3],05,02) + "/" + Substr(aBrowse[nLaco,3],01,04))
           ZLD->ZLD_DOC	   := aBrowse[nLaco,04]
           ZLD->ZLD_SERIE  := aBrowse[nLaco,05]
           ZLD->ZLD_ITEM   := aBrowse[nLaco,06]
           ZLD->ZLD_PROD   := aBrowse[nLaco,07]
           ZLD->ZLD_NOME   := aBrowse[nLaco,08]
           ZLD->ZLD_UNID   := aBrowse[nLaco,09]
           ZLD->ZLD_QUAN   := aBrowse[nLaco,10]
           ZLD->ZLD_PREC   := aBrowse[nLaco,11]
           ZLD->ZLD_STOT   := aBrowse[nLaco,12]
           ZLD->ZLD_FRET   := aBrowse[nLaco,13]
           ZLD->ZLD_SEGU   := aBrowse[nLaco,14]
           ZLD->ZLD_DESC   := aBrowse[nLaco,15]
           ZLD->ZLD_DESP   := aBrowse[nLaco,16]
           ZLD->ZLD_TOTA   := aBrowse[nLaco,17]
           ZLD->ZLD_BICM   := aBrowse[nLaco,18]
           ZLD->ZLD_PICM   := aBrowse[nLaco,19]
           ZLD->ZLD_VICM   := aBrowse[nLaco,20]
           ZLD->ZLD_BIPI   := aBrowse[nLaco,21]
           ZLD->ZLD_PIPI   := aBrowse[nLaco,22]
           ZLD->ZLD_VIPI   := aBrowse[nLaco,23]
           ZLD->ZLD_STAT   := "6"
           ZLD->ZLD_CLIE   := aBrowse[nLaco,24]
           ZLD->ZLD_LOJA   := aBrowse[nLaco,25]
           MsUnlock()

           // ####################################################################################################
           // Atualiza a tabela SD2 com o código do aviso de embarque para o produto da nota fiscal selecionada ##
           // ####################################################################################################
           DbSelectArea("SD2")
           DbSetOrder(3)
           If DbSeek(xFilial("SD2") + aBrowse[nLaco,04] + aBrowse[nLaco,05] + aBrowse[nLaco,24] + aBrowse[nLaco,25] + aBrowse[nLaco,07] + aBrowse[nLaco,06])
              Reclock("SD2",.F.)
              SD2->D2_AEMB := nProximo
              MsUnlock()
           Endif

       Next nLaco

   Next nContar

   If Len(aBrowse) == 0
      Return(.T.)
   Else
      kGeraLayout()
   Endif

   RESET ENVIRONMENT

Return(.T.)

// ################################################
// Função que gera o arquvo de aviso de embarque ##
// ################################################
Static Function kGeraLayout()

   Local nContar   := 0
   Local cSql      := ""
   Local SegITP    := ""
   Local SegAE1    := ""
   Local SegNF2    := ""
   Local SegNF3    := ""
   Local SegAE2    := ""
   Local SegAE4    := ""
   Local SegAE3    := ""
   Local SegTE1    := ""
   Local SegFTP    := ""
   Local cLinhaV01 := ""
   Local cLinhaV02 := ""
   Local cLinhaV03 := ""
   Local cLinhaV04 := ""
   Local cLinhaV05 := ""
   Local cLinhaV06 := ""
   Local cDescon01 := 0
   Local cDescon02 := 0
   Local cDescon03 := 0
   Local cDescon04 := 0
   Local cDescon05 := 0
   Local cDescon06 := 0
   Local nPosicao  := 0
   Local nFTP      := 0
   Local lMarcado  := .F.

   Private nHdl

   // ##########################################
   // Prepara os arquivo de aviso de embarque ##
   // ##########################################
   For nContar = 1 to Len(aLista)

       // #####################################################################
       // Inicializa as variáveis que gerarão o arquivo de Aviso de Embarque ##
       // #####################################################################
       SegITP := ""
       SegAE1 := ""
       SegNF2 := ""
       SegNF3 := ""
       SegAE2 := ""
       SegAE4 := ""
       SegAE3 := ""
       SegTE1 := ""
       SegFTP := ""

       // ##########################################################
       // Consulta os documenos para o código interno selecionado ##
       // ##########################################################
       If Select("T_CONSULTA") > 0
          T_CONSULTA->( dbCloseArea() )
       EndIf

       cSql := ""
       cSql := "SELECT SD2.D2_FILIAL ," + CHR(13)
       cSql += "       SD2.D2_DOC    ," + CHR(13)
       cSql += "       SD2.D2_COD    ," + CHR(13)
       cSql += "       SD2.D2_EMISSAO," + CHR(13)
       cSql += "       SD2.D2_QUANT  ," + CHR(13)
       cSql += "       SD2.D2_CLIENTE," + CHR(13)
       cSql += "       SD2.D2_LOJA   ," + CHR(13)
       cSql += "       SD2.D2_CF     ," + CHR(13)
       cSql += "       SF2.F2_VALMERC," + CHR(13)
       cSql += "       SF2.F2_FRETE  ," + CHR(13)
       cSql += "       SF2.F2_DESCONT," + CHR(13)
       cSql += "       SF2.F2_SEGURO ," + CHR(13)
       cSql += "       SF2.F2_DESPESA," + CHR(13)
       cSql += "       SF2.F2_VALICM ," + CHR(13)
       cSql += "       SF2.F2_VALIPI ," + CHR(13)
       cSql += "       SF2.F2_BASEICM," + CHR(13)
       cSql += "       SB1.B1_PESO   ," + CHR(13)
       cSql += "       SB1.B1_POSIPI ," + CHR(13)
       cSql += "       SC5.C5_PBRUTO ," + CHR(13)
       cSql += "       SC5.C5_VOLUME1," + CHR(13)
       cSql += "       SC6.C6_DESCRI ," + CHR(13)
       cSql += "       SC6.C6_ENTREG ," + CHR(13)
       cSql += "       SD2.D2_SERIE  ," + CHR(13)
       cSql += "       SD2.D2_ITEM   ," + CHR(13)
       cSql += "       SD2.D2_TOTAL  ," + CHR(13)
       cSql += "       SD2.D2_TES    ," + CHR(13)
       cSql += "       SD2.D2_VALICM ," + CHR(13)
       cSql += "       SD2.D2_VALIPI ," + CHR(13)
       cSql += "       SD2.D2_UM     ," + CHR(13)
       cSql += "       SD2.D2_IPI    ," + CHR(13)
       cSql += "       SD2.D2_QUANT  ," + CHR(13)
       cSql += "       SD2.D2_PRCVEN ," + CHR(13)
       cSql += "       SD2.D2_PICM   ," + CHR(13)
       cSql += "       SD2.D2_BASEICM," + CHR(13)
       cSql += "       SD2.D2_DESC   ," + CHR(13)
       cSql += "       SD2.D2_DESCON ," + CHR(13)
       cSql += "       SA7.A7_CLIENTE," + CHR(13)
       cSql += "       SA7.A7_LOJA   ," + CHR(13)
       cSql += "       SA7.A7_PRODUTO," + CHR(13)
//     cSql += "       SA7.A7_PCCLI  ," + CHR(13)
       cSql += "       SA7.A7_CODCLI ," + CHR(13)
       cSql += "       SD2.D2_AEMB    " + CHR(13)
       cSql += "  FROM " + RetSqlName("SD2") + " SD2, " + CHR(13)
       cSql += "       " + RetSqlName("SF2") + " SF2, " + CHR(13)
       cSql += "       " + RetSqlName("SC5") + " SC5, " + CHR(13)
       cSql += "       " + RetSqlName("SC6") + " SC6, " + CHR(13)
       cSql += "       " + RetSqlName("SB1") + " SB1, " + CHR(13)
       cSql += "       " + RetSqlName("SA7") + " SA7  " + CHR(13)
       cSql += " WHERE SD2.D2_FILIAL   = '" + Alltrim(aLista[nContar,03]) + "'" + CHR(13)
       cSql += "   AND SD2.D2_AEMB     = '" + Alltrim(aLista[nContar,04]) + "'" + CHR(13)
       cSql += "   AND SD2.D2_CLIENTE  = '" + Alltrim(aLista[nContar,05]) + "'" + CHR(13)
       cSql += "   AND SD2.D2_LOJA     = '" + Alltrim(aLista[nContar,06]) + "'" + CHR(13)
       cSql += "   AND SF2.F2_FILIAL   = SD2.D2_FILIAL  " + CHR(13)
       cSql += "   AND SF2.F2_DOC      = SD2.D2_DOC     " + CHR(13)
       cSql += "   AND SF2.F2_SERIE    = SD2.D2_SERIE   " + CHR(13)
       cSql += "   AND SF2.F2_CLIENTE  = SD2.D2_CLIENTE " + CHR(13)
       cSql += "   AND SF2.F2_LOJA     = SD2.D2_LOJA    " + CHR(13)
       cSql += "   AND SC5.C5_NOTA     = SD2.D2_DOC     " + CHR(13)
       cSql += "   AND SC5.C5_SERIE    = SD2.D2_SERIE   " + CHR(13)
    // cSql += "   AND SD2.D2_TES IN ('613','605')"       + CHR(13)
       cSql += "   AND SC6.C6_NOTA      = SD2.D2_DOC    " + CHR(13)
       cSql += "   AND SC6.C6_SERIE     = SD2.D2_SERIE  " + CHR(13)
       cSql += "   AND SD2.D2_CLIENTE   = SA7.A7_CLIENTE" + CHR(13)
       cSql += "   AND SD2.D2_LOJA      = SA7.A7_LOJA   " + CHR(13)
       cSql += "   AND SB1.B1_COD       = SD2.D2_COD    " + CHR(13)
       cSql += "   AND SA7.A7_PRODUTO   = SD2.D2_COD    " + CHR(13)
       cSql += "   AND SD2. D_E_L_E_T_ <> '*'"            + CHR(13)
       cSql += "   AND SC5. D_E_L_E_T_ <> '*'"            + CHR(13)
       cSql += "   AND SC6. D_E_L_E_T_ <> '*'"            + CHR(13)
       cSql += "   AND SB1. D_E_L_E_T_ <> '*'"            + CHR(13)
       cSql += "   AND SA7. D_E_L_E_T_ <> '*'"            + CHR(13)
       cSql += " ORDER BY SD2.D2_DOC ASC"                 + CHR(13)

       cSql := ChangeQuery( cSql )
       dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CONSULTA", .T., .T. )

       T_CONSULTA->( DbGoTop() )

       If T_CONSULTA->( EOF() )
          Loop
       Endif

       // ###########################################################################
       // Cria o Segmento ITP - SEGMENTO INICIAL MENSAGEM                          ##
       // ------------------------------------------------------------------------ ##
       //  1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3  ##
       //  2  0033  Numero Mensagem Comunicacao     M    A       3    0    4    6  ##
       //  3  0034  Numero da Versao da Mensagem    M    N       2    0    7    8  ##
       //  4  0036  Numero de Controle Movimento    O    N       5    0    9   13  ##
       //  5  0035  Ident. Geracao Movimento        M    N      12    0   14   25  ##
       //  6  0037  Identificacao do Transmissor    M    N      14    0   26   39  ##
       //  7  0038  Identificacao do Receptor       M    N      14    0   40   53  ##
       //  8  0151  Codigo Interno Transmissor      O    A       8    0   54   61  ##
       //  9  0152  Codigo Interno Receptor         O    A       8    0   62   69  ##
       // 10  0243  Nome do Transmissor             O    A      25    0   70   94  ##
       // 11  0244  Nome do Receptor                O    A      25    0   95  119  ##
       // 12  9999  Espaco                          M    A       9    0  120  128  ##
       // ###########################################################################
       SegITP := ""
       SegITP := "ITP"
       SegITP += xZPE_IPRO
       SegITP += xZPE_VERS
       SegITP += xZPE_CTRA
       SegITP += Substr(Dtos(Date()),3,6) + "010101"
       SegITP += SM0->M0_CGC                                                                           // CNPJ do Transmissor (SM0)
       SegITP += POSICIONE("SA1",1,XFILIAL("SA1") + aLista[nContar,05] + aLista[nContar,06], "A1_CGC") // CNPJ do receptor    (SA1)
       SegITP += xZPE_CTMI
       SegITP += xZPE_CREC
       SegITP += xZPE_NTMI
       SegITP += xZPE_NREC
       SegITP += Space(09)
       SegITP += Chr(13) + Chr(10)

       // ######################################
       // Controle de Quantidade de Segmentos ##
       // ######################################
       nFTP += 1

       T_CONSULTA->( DbGoTop() )

       WHILE !T_CONSULTA->( EOF() )

         // ##############################################
         // Pesquisa a quantidade de itens do documento ##
         // ##############################################
         If Select("T_QTDITEM") > 0
            T_QTDITEM->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql := "SELECT COUNT(D2_ITEM) AS QTD_ITEM "
         cSql += "  FROM " + RetSqlName("SD2")
         cSql += " WHERE D2_FILIAL  = '" + Alltrim(T_CONSULTA->D2_FILIAL)  + "'"
         cSql += "   AND D2_DOC     = '" + Alltrim(T_CONSULTA->D2_DOC)     + "'"
         cSql += "   AND D2_SERIE   = '" + Alltrim(T_CONSULTA->D2_SERIE)   + "'"
         cSql += "   AND D2_CLIENTE = '" + Alltrim(T_CONSULTA->D2_CLIENTE) + "'"
         cSql += "   AND D2_LOJA    = '" + Alltrim(T_CONSULTA->D2_LOJA)    + "'"
         cSql += "   AND D_E_L_E_T_ = ''"

         cSql := ChangeQuery( cSql )
         dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_QTDITEM", .T., .T. )

         // #######################################
         // Pesquisa o vencimento da nota fiscal ##
         // #######################################
         If Select("T_VENCIMENTO") > 0
            T_VENCIMENTO->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql := "SELECT E1_FILIAL ,"
         cSql += "       E1_NUM    ,"
 	     cSql += "       E1_CLIENTE,"
 	     cSql += "       E1_LOJA   ,"
 	     cSql += "       E1_VENCTO  "
         cSql += "   FROM " + RetSqlName("SE1")
         cSql += "  WHERE E1_FILIAL  = '" + Alltrim(T_CONSULTA->D2_FILIAL)  + "'"
         cSql += "    AND E1_NUM     = '" + Alltrim(T_CONSULTA->D2_DOC)     + "'"
         cSql += "    AND E1_PREFIXO = '" + Alltrim(T_CONSULTA->D2_SERIE)   + "'"
         cSql += "    AND E1_CLIENTE = '" + Alltrim(T_CONSULTA->D2_CLIENTE) + "'"
         cSql += "    AND E1_LOJA    = '" + Alltrim(T_CONSULTA->D2_LOJA)    + "'"
         cSql += "    AND D_E_L_E_T_ = ''"

         cSql := ChangeQuery( cSql )
         dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_VENCIMENTO", .T., .T. )

         // #############################################
         // Pesquisa descrição da natureza de operação ##
         // #############################################
   	     dbSelectArea("SX5")
	     dbSetOrder(1)
	     If dbSeek(xFilial("SX5") + "13" + T_CONSULTA->D2_CF)
	        cNatOper := AllTrim(SubStr(SX5->X5_DESCRI,1,20))
	     Else
	        cNatOper := Space(20)
	     EndIf

         // ###########################################################################
         // SEGMENTO AE1v2 - DADOS DA NOTA FISCAL                                    ##
         // ------------------------------------------------------------------------ ##
         // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
         // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
         //   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
         //   2  0080  NUMERO DA NF ORIGEM             M    N       6    0    4    9 ##
         //   3  N101  SERIE DA NOTA FISCAL ORIGEM     M    A       4    0   10   13 ##
         //   4  0133  DATA DA NOTA FISCAL             M    D       6    0   14   19 ##
         //   5  0070  QTDE ITENS POR NOTA FISCAL      M    N       3    0   20   22 ##
         //   6  0071  VALOR TOTAL DA NOTA FISCAL      M    N      17    2   23   39 ##
         //   7  0022  QUANTIDADE DE CASAS DECIMAIS    M    N       1    0   40   40 ##
         //   8  0093  CODIGO FISCAL DE OPERACAO       M    N       3    0   41   43 ##
         //   9  0380  VALOR TOTAL DO ICMS APLICADO    M    N      17    2   44   60 ##
         //  10  0085  DATA VENCIMENTO DO DOCUMENTO    M    D       6    0   61   66 ##
         //  11  0193  ESPECIE DA NOTA FISCAL          M    N       2    0   67   68 ##
         //  12  0277  VALOR IPI APLICADO              M    N      17    2   69   85 ##
         //  13  0002  CODIGO DA FABRICA ENTREGA       O    A       3    0   86   88 ##
         //  14  0276  DATA PREVISAO ENTREGA DA NF     O    D       6    0   89   94 ##
         //  15  0023  IDENT. DO PERIODO DE ENTREGA    O    N       4    0   95   98 ##
         //  16  0406  DESCRICAO DA NATUREZA OPERACAO  O    A      20    0   99  118 ##
         //  17  9999  Espaco                          M    A      10    0  119  128 ##
         // ###########################################################################

         SegAe1 += "AE1"
         SegAE1 += Strzero(INT(VAL(T_CONSULTA->D2_DOC)),6)
         SegAE1 += Alltrim(T_CONSULTA->D2_SERIE) + Space( 4 - Len(Alltrim(T_CONSULTA->D2_SERIE)))
         SegAE1 += Substr(T_CONSULTA->D2_EMISSAO,07,02) + Substr(T_CONSULTA->D2_EMISSAO,05,02) + Substr(T_CONSULTA->D2_EMISSAO,03,02)
         SegAE1 += Strzero(T_QTDITEM->QTD_ITEM,3)
         SegAE1 += Strzero(INT((T_CONSULTA->F2_VALMERC + T_CONSULTA->F2_FRETE - T_CONSULTA->F2_DESCONT + T_CONSULTA->F2_SEGURO - T_CONSULTA->F2_DESPESA) * 100),17)
         SegAE1 += "2"
         SegAE1 += SubStr( AllTrim(T_CONSULTA->D2_CF), 2, 3 ) // Ajustado para pegar apenas as 3 últimas posições
         SegAE1 += Strzero(INT(T_CONSULTA->F2_VALICM*100),17)
         SegAE1 += Substr(T_VENCIMENTO->E1_VENCTO,3,2) + Substr(T_VENCIMENTO->E1_VENCTO,5,4) // Verificar com debug
         SegAE1 += "02"
         SegAE1 += Strzero(INT(T_CONSULTA->F2_VALIPI*100),17)
         SegAE1 += "028" // Confirmar
         SegAE1 += Substr(T_CONSULTA->C6_ENTREG,07,02) + Substr(T_CONSULTA->C6_ENTREG,05,02) + Substr(T_CONSULTA->C6_ENTREG,03,02)
         SegAE1 += "1318" // Confirmar
         SegAE1 += cNatOper
         SegAE1 += Space(10)
         SegAe1 += Chr(13) + Chr(10)

         // ######################################
         // Controle de Quantidade de Segmentos ##
         // ######################################
	     nFTP += 1

         // ###########################################################################
         // NF2 - Compemento Dados da Nota Fiscal                                    ##
         // ------------------------------------------------------------------------ ##
         // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
         // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
         //   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
         //   2  0094  VALOR DESPESAS ACESSORIAS       O    N      17    2    4   20 ##
         //   3  0278  VALOR DO FRETE                  O    N      17    2   21   37 ##
         //   4  0279  VALOR DO SEGURO                 O    N      17    2   38   54 ##
         //   5  0280  VALOR DO DESCONTO DA NF         O    N      17    2   55   71 ##
         //   6  9999  Espaco                          M    A      57    0   72  128 ##
         // ###########################################################################
         SegNF2 += "NF2"
         SegNF2 += Strzero(INT(T_CONSULTA->F2_DESPESA*100),17)
         SegNF2 += Strzero(INT(T_CONSULTA->F2_FRETE*100),17)
         SegNF2 += Strzero(INT(T_CONSULTA->F2_SEGURO*100),17)
         SegNF2 += Strzero(INT(T_CONSULTA->F2_DESCONT*100),17)
         SegNF2 += Space(57)
         SegNF2 += Chr(13) + chr(10)

         // ######################################
         // Controle de Quantidade de Segmentos ##
         // ######################################
	     nFTP += 1

         // ###########################################################################
         // NF3 - ALTERNATIVAS VCTO C/ DESC. NF                                      ##
         // ------------------------------------------------------------------------ ##
         // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
         // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
         //  1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3  ##
         //  2  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0    4    9  ##
         //  3  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   10   13  ##
         //  4  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0   14   19  ##
         //  5  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   20   23  ##
         //  6  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0   24   29  ##
         //  7  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   30   33  ##
         //  8  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0   34   39  ##
         //  9  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   40   43  ##
         // 10  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0   44   49  ##
         // 11  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   50   53  ##
         // 12  0085  DATA VENCIMENTO DO DOCUMENTO    O    D       6    0   54   59  ##
         // 13  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2   60   63  ##
         // 14  9999  Espaco                          M    A      65    0   64  128  ##
         // ###########################################################################

         // #######################################
         // Pesquisa o vencimento da nota fiscal ##
         // #######################################
         If Select("T_VENCIMENTO") > 0
            T_VENCIMENTO->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql := "SELECT E1_FILIAL ,"
         cSql += "       E1_NUM    ,"
	     cSql += "       E1_CLIENTE,"
	     cSql += "       E1_LOJA   ,"
	     cSql += "       E1_VENCTO  "
         cSql += "   FROM " + RetSqlName("SE1")
         cSql += "  WHERE E1_FILIAL  = '" + Alltrim(T_CONSULTA->D2_FILIAL)  + "'"
         cSql += "    AND E1_NUM     = '" + Alltrim(T_CONSULTA->D2_DOC)     + "'"
         cSql += "    AND E1_PREFIXO = '" + Alltrim(T_CONSULTA->D2_SERIE)   + "'"
         cSql += "    AND E1_CLIENTE = '" + Alltrim(T_CONSULTA->D2_CLIENTE) + "'"
         cSql += "    AND E1_LOJA    = '" + Alltrim(T_CONSULTA->D2_LOJA)    + "'"
         cSql += "    AND D_E_L_E_T_ = ''"

         cSql := ChangeQuery( cSql )
         dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_VENCIMENTO", .T., .T. )

         T_VENCIMENTO->( DbGoTop() )

         cLinhaV01 := Space(06)
         cLinhaV02 := Space(06)
         cLinhaV03 := Space(06)
         cLinhaV04 := Space(06)
         cLinhaV05 := Space(06)
         cLinhaV06 := Space(06)
         cDescon01 := 0
         cDescon02 := 0
         cDescon03 := 0
         cDescon04 := 0
         cDescon05 := 0
         cDescon06 := 0
         nPosicao  := 1

         WHILE !T_VENCIMENTO->( EOF() )
            nPosicao := nPosicao + 1
            j := StrZero(nPosicao,2)
            cLinhaV&j := Substr(T_VENCIMENTO->E1_VENCTO,3,2) + Substr(T_VENCIMENTO->E1_VENCTO,5,4)
            cDescon&j := 0
            T_VENCIMENTO->( DbSkip() )
         ENDDO

         SegNF3 += "NF3"
         SegNF3 += cLinhaV01 + IIF(cDescon01 == 0, "0000", Strzero((cDescon01 * 100),4,2))
         SegNF3 += cLinhaV02 + IIF(cDescon02 == 0, "0000", Strzero((cDescon02 * 100),4,2))
         SegNF3 += cLinhaV03 + IIF(cDescon03 == 0, "0000", Strzero((cDescon03 * 100),4,2))
         SegNF3 += cLinhaV04 + IIF(cDescon04 == 0, "0000", Strzero((cDescon04 * 100),4,2))
         SegNF3 += cLinhaV05 + IIF(cDescon05 == 0, "0000", Strzero((cDescon05 * 100),4,2))
         SegNF3 += cLinhaV06 + IIF(cDescon06 == 0, "0000", Strzero((cDescon06 * 100),4,2))
         SegNF3 += Space(65)
         SegNF3 += Chr(13) + Chr(10)

         // ######################################
         // Controle de Quantidade de Segmentos ##
         // ######################################
         nFTP += 1

         // ###########################################################################
         // SEGMENTO AE2v1 - DADOS DO ITEM                                           ##
         // ------------------------------------------------------------------------ ##
         // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
         // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
         //   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
         //   2  0073  NUMERO DO ITEM NA NOTA FISCAL   M    N       3    0    4    6 ##
         //   3  0009  NUMERO DO PEDIDO DE COMPRA      M    A      12    0    7   18 ##
         //   4  0354  CODIGO DO ITEM                  O    A      30    0   19   48 ##
         //   5  0122  QTDE ITEM UNIDADE NOTA FISCAL   M    N       9    0   49   57 ##
         //   6  0126  UNIDADE MEDIDA NOTA FISCAL      M    A       2    0   58   59 ##
         //   7  0098  CODIGO DE CLASSIFICACAO FISCAL  M    N      10    0   60   69 ##
         //   8  0099  ALIQUOTA IPI                    M    N       4    2   70   73 ##
         //   9  N100  VALOR DO ITEM                   M    N      12    5   74   85 ##
         //  10  0106  QTDE ITEM UNIDADE ESTOQUE       O    N       9    0   86   94 ##
         //  11  0110  UNIDADE MEDIDA ESTOQUE          O    A       2    0   95   96 ##
         //  12  0118  QTDE UNIDADE DE COMPRA          O    N       9    0   97  105 ##
         //  13  0121  UNIDADE MEDIDA COMPRA           O    A       2    0  106  107 ##
         //  14  0074  CODIGO DO TIPO DE FORNECIMENTO  O    A       1    0  108  108 ##
         //  15  0086  QUANTIDADE PERCENTUAL DESCONTO  O    N       4    2  109  112 ##
         //  16  0283  VALOR TOTAL DESCONTO ITEM       O    N      11    2  113  123 ##
         //  17  9999  Espaco                          M    A       5    0  124  128 ##
         // ###########################################################################

         // ##################################################
         // Pesquisa os produtos da nota fiscal selecionada ##
         // ##################################################
         If Select("T_PRODUTOS") > 0
             T_PRODUTOS->( dbCloseArea() )
          EndIf

         cSql := ""
         cSql := "SELECT SD2.D2_FILIAL ," + CHR(13)
         cSql += "       SD2.D2_DOC    ," + CHR(13)
         cSql += "       SD2.D2_COD    ," + CHR(13)
         cSql += "       SD2.D2_EMISSAO," + CHR(13)
         cSql += "       SD2.D2_QUANT  ," + CHR(13)
         cSql += "       SD2.D2_CLIENTE," + CHR(13)
         cSql += "       SD2.D2_LOJA   ," + CHR(13)
         cSql += "       SD2.D2_CF     ," + CHR(13)
         cSql += "       SF2.F2_VALMERC," + CHR(13)
         cSql += "       SF2.F2_FRETE  ," + CHR(13)
         cSql += "       SF2.F2_DESCONT," + CHR(13)
         cSql += "       SF2.F2_SEGURO ," + CHR(13)
         cSql += "       SF2.F2_DESPESA," + CHR(13)
         cSql += "       SF2.F2_VALICM ," + CHR(13)
         cSql += "       SF2.F2_VALIPI ," + CHR(13)
         cSql += "       SF2.F2_BASEICM," + CHR(13)
         cSql += "       SB1.B1_PESO   ," + CHR(13)
         cSql += "       SB1.B1_POSIPI ," + CHR(13)
         cSql += "       SC5.C5_PBRUTO ," + CHR(13)
         cSql += "       SC5.C5_VOLUME1," + CHR(13)
         cSql += "       SC6.C6_DESCRI ," + CHR(13)
         cSql += "       SC6.C6_ENTREG ," + CHR(13)
         cSql += "       SD2.D2_SERIE  ," + CHR(13)
         cSql += "       SD2.D2_ITEM   ," + CHR(13)
         cSql += "       SD2.D2_TOTAL  ," + CHR(13)
         cSql += "       SD2.D2_TES    ," + CHR(13)
         cSql += "       SD2.D2_VALICM ," + CHR(13)
         cSql += "       SD2.D2_VALIPI ," + CHR(13)
         cSql += "       SD2.D2_UM     ," + CHR(13)
         cSql += "       SD2.D2_IPI    ," + CHR(13)
         cSql += "       SD2.D2_QUANT  ," + CHR(13)
         cSql += "       SD2.D2_PRCVEN ," + CHR(13)
         cSql += "       SD2.D2_PICM   ," + CHR(13)
         cSql += "       SD2.D2_BASEICM," + CHR(13)
         cSql += "       SD2.D2_DESC   ," + CHR(13)
         cSql += "       SD2.D2_DESCON ," + CHR(13)
         cSql += "       SA7.A7_CLIENTE," + CHR(13)
         cSql += "       SA7.A7_LOJA   ," + CHR(13)
         cSql += "       SA7.A7_PRODUTO," + CHR(13)
//       cSql += "       SA7.A7_PCCLI  ," + CHR(13)
         cSql += "       SA7.A7_CODCLI  " + CHR(13)
         cSql += "  FROM " + RetSqlName("SD2") + " SD2, " + CHR(13)
         cSql += "       " + RetSqlName("SF2") + " SF2, " + CHR(13)
         cSql += "       " + RetSqlName("SC5") + " SC5, " + CHR(13)
         cSql += "       " + RetSqlName("SC6") + " SC6, " + CHR(13)
         cSql += "       " + RetSqlName("SB1") + " SB1, " + CHR(13)
         cSql += "       " + RetSqlName("SA7") + " SA7  " + CHR(13)
         cSql += " WHERE SD2.D2_FILIAL   = '" + Alltrim(T_CONSULTA->D2_FILIAL)  + "'"
         cSql += "   AND SD2.D2_AEMB     = '" + Alltrim(T_CONSULTA->D2_AEMB)    + "'"
         cSql += "   AND SD2.D2_CLIENTE  = '" + Alltrim(T_CONSULTA->D2_CLIENTE) + "'"
         cSql += "   AND SD2.D2_LOJA     = '" + Alltrim(T_CONSULTA->D2_LOJA)    + "'"
         cSql += "   AND SD2.D2_DOC      = '" + Alltrim(T_CONSULTA->D2_DOC)     + "'"
         cSql += "   AND SD2.D2_SERIE    = '" + Alltrim(T_CONSULTA->D2_SERIE)   + "'"
         cSql += "   AND SF2.F2_FILIAL   = SD2.D2_FILIAL  " + CHR(13)
         cSql += "   AND SF2.F2_DOC      = SD2.D2_DOC     " + CHR(13)
         cSql += "   AND SF2.F2_SERIE    = SD2.D2_SERIE   " + CHR(13)
         cSql += "   AND SF2.F2_CLIENTE  = SD2.D2_CLIENTE " + CHR(13)
         cSql += "   AND SF2.F2_LOJA     = SD2.D2_LOJA    " + CHR(13)
         cSql += "   AND SC5.C5_NOTA     = SD2.D2_DOC     " + CHR(13)
         cSql += "   AND SC5.C5_SERIE    = SD2.D2_SERIE   " + CHR(13)
         cSql += "   AND SC6.C6_NOTA      = SD2.D2_DOC    " + CHR(13)
         cSql += "   AND SC6.C6_SERIE     = SD2.D2_SERIE  " + CHR(13)
         cSql += "   AND SD2.D2_CLIENTE   = SA7.A7_CLIENTE" + CHR(13)
         cSql += "   AND SD2.D2_LOJA      = SA7.A7_LOJA   " + CHR(13)
         cSql += "   AND SB1.B1_COD       = SD2.D2_COD    " + CHR(13)
         cSql += "   AND SA7.A7_PRODUTO   = SD2.D2_COD    " + CHR(13)
         cSql += "   AND SD2. D_E_L_E_T_ <> '*'"            + CHR(13)
         cSql += "   AND SC5. D_E_L_E_T_ <> '*'"            + CHR(13)
         cSql += "   AND SC6. D_E_L_E_T_ <> '*'"            + CHR(13)
         cSql += "   AND SB1. D_E_L_E_T_ <> '*'"            + CHR(13)
         cSql += "   AND SA7. D_E_L_E_T_ <> '*'"            + CHR(13)
         cSql += " ORDER BY SD2.D2_DOC ASC"                 + CHR(13)

         cSql := ChangeQuery( cSql )
         dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PRODUTOS", .T., .T. )

         T_PRODUTOS->( DbGoTop() )

         WHILE !T_PRODUTOS->( EOF() )

            SegAE2 += "AE2"
            SegAE2 += Strzero(INT(VAL(T_PRODUTOS->D2_ITEM)),3)
            SegAE2 += "000000000123" // Verifica: Nº Pedido de Compra do Fornecedor
            SegAE2 += PadR( T_PRODUTOS->A7_CODCLI, 30 )
            SegAE2 += Strzero(T_PRODUTOS->D2_QUANT,9)
            SegAE2 += T_PRODUTOS->D2_UM
            SegAE2 += T_PRODUTOS->B1_POSIPI
            SegAE2 += Strzero((T_PRODUTOS->D2_IPI*100),4)
            SegAE2 += Strzero(INT(T_PRODUTOS->D2_PRCVEN*100000),12)
            SegAE2 += Strzero(INT(T_PRODUTOS->D2_QUANT),9)
            SegAE2 += T_PRODUTOS->D2_UM
            SegAE2 += Strzero((T_PRODUTOS->D2_QUANT*100),9) // Ver a quantidade do pedido de compra
            SegAE2 += T_PRODUTOS->D2_UM  // Unidade de media co pedido de compras
            SegAE2 += "R" // Ver o tipo correto
            SegAE2 += "0000"
            SegAE2 += "00000000000"
            SegAE2 += Space(05)
            SegAE2 += Chr(13) + Chr(10)

            T_PRODUTOS->( DbSkip() )

            // ######################################
            // Controle de Quantidade de Segmentos ##
            // ######################################
            nFTP += 1

         ENDDO

         // ###########################################################################
         // SEGMENTO AE4v1 - DADOS COMPLEMENTARES DO ITEM                            ##
         // ------------------------------------------------------------------------ ##
         // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
         // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
         //   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
         //   2  0095  ALIQUOTA ICMS                   M    N       4    2    4    7 ##
         //   3  0097  BASE DE CALCULO DO ICMS         M    N      17    2    8   24 ##
         //   4  0096  VALOR DO ICMS APLICADO          M    N      17    2   25   41 ##
         //   5  0369  VALOR DO IPI APLICADO           M    N      17    2   42   58 ##
         //   6  0381  CODIGO DE SITUACAO TRIBUTARIA   M    A       2    0   59   60 ##
         //   7  0124  NUMERO DESENHO DO ITEM          O    A      30    0   61   90 ##
         //   8  0125  DATA DE VALIDADE DESENHO        O    D       6    0   91   96 ##
         //   9  0409  PEDIDO DA REVENDA               O    A      13    0   97  109 ##
         //  10  9999  Espaco                          M    A      19    0  110  128 ##
         // ###########################################################################
         T_PRODUTOS->( DbGoTop() )

         WHILE !T_PRODUTOS->( EOF() )

            SegAE4 += "AE4"
            SegAE4 += Str(T_PRODUTOS->D2_PICM,4)
            SegAE4 += Strzero(INT(T_PRODUTOS->D2_BASEICM*100),17)
            SegAE4 += Strzero(INT(T_PRODUTOS->D2_VALICM*100),17)
            SegAE4 += Strzero(INT(T_PRODUTOS->D2_VALIPI*100),17)
            SegAE4 += "00"      // Verificar
            SegAE4 += Space(30) // Verificar
            SegAE4 += Space(06) // Verificar
            SegAE4 += Space(13) // Verificar
            SegAE4 += Space(19) // Verificar
            SegAE4 += Chr(13) + Chr(10)

            T_PRODUTOS->( DbSkip() )

            // ######################################
            // Controle de Quantidade de Segmentos ##
            // ######################################
    	    nFTP += 1

         ENDDO

         // ###########################################################################
         // SEGMENTO AE3v0 - DADOS ADICIONAIS DE COMERCIAL.                          ##
         // ------------------------------------------------------------------------ ##
         // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
         // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
         //   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
         //   2  0355  IDENT. LOCAL FATURAMENTO        M    N      14    0    4   17 ##
         //   3  0356  IDENT. DO LOCAL DE COBRANCA     M    N      14    0   18   31 ##
         //   4  0357  IDENT. LOCAL DE ENTREGA         M    A      14    0   32   45 ##
         //   5  9999  Espaco                          M    A      83    0   46  128 ##
         // ###########################################################################

         // ############################################################################
         // AE3 - DADOS ADICIONAIS DE COMERCIAL.                                      ##
         // ------------------------------------------------------------------------- ##
         // SEQ. ELEM   NOME DO ELEMENTO                USO  TIPO TAM. DEC. POSICAO   ##
         // ---- ----   ------------------------------  ---  ---- ---  ---  -------   ##
         //    1    1   IDENT. DO TIPO DE REGISTRO       M    A     3    0    1   3   ##
         //             Identificacao de um registro de uma determinada transacao de  ##
         //             comunicacao. Ex.: Registros ITP, PE1, AE2, EF1, etc.          ##
         //    2  355   IDENT. LOCAL FATURAMENTO         M    N    14    0    4  17   ##
         //             Identificacao do local do faturamento do cliente,             ##
         //             representado pelo seu CGC.                                    ##
         //    3  356   IDENT. DO LOCAL DE COBRANCA      M    M    14    0   18  31   ##
         //             Identificacao do local de cobranca do cliente,                ##
         //             representado pelo seu CGC.                                    ##
         //    4  357   IDENT. LOCAL DE ENTREGA          M    A    14    0   32  45   ##
         //             Identificacao do local de entrega.                            ##
         //    5  445   IDENT. TIPO DE TRANSPORTE        O    A     4    0   46  49   ##
         //             Codigo que identifica o tipo de transporte, se embarque MILK  ##
         //             RUN ou entrega pelo fornecedor, conforme dispon¡vel em banco  ##
         //             de dados do sistema ISP.                                      ##
         //    6  9999  ESPACO                           M    A    79    0   50 128   ##
         // ############################################################################

         // Ver a necessidade de envio deste campo

         // ###########################################################################
         // SEGMENTO TE1v0 - TEXTO LIVRE                                             ##
         // ------------------------------------------------------------------------ ##
         // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
         // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
         //   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
         //   2  0029  TEXTO LIVRE INFORMATIVO         M    A      40    0    4   43 ##
         //   3  0029  TEXTO LIVRE INFORMATIVO         O    A      40    0   44   83 ##
         //   4  0029  TEXTO LIVRE INFORMATIVO         O    A      40    0   84  123 ##
         //   5  9999  Espaco                          M    A       5    0  124  128 ##
         // ###########################################################################

         // ############################################################################
         // TE1 - TEXTO LIVRE                                                         ##
         // --------------------------------------------------------------------      ##
         //  SEQ. ELEM   NOME DO ELEMENTO                USO  TIPO TAM. DEC. POSICAO  ##
         // ---- ----   ------------------------------  ---  ---- ---  ---  -------   ##
         //    1    1    IDENT. DO TIPO DE REGISTRO       M    A     3    0    1   3  ##
         //              Identificacao de um registro de uma determinada transacao de ##
         //              comunicacao. Ex.: Registros ITP, PE1, AE2, EF1, etc.         ##
         //    2   29    TEXTO LIVRE INFORMATIVO          M    A    40    0    4  43  ##
         //               Mensagem em formato livre.                                  ##
         //    3   29    TEXTO LIVRE INFORMATIVO          O    A    40    0   44  83  ##
         //               Mensagem em formato livre.                                  ##
         //    4   29    TEXTO LIVRE INFORMATIVO          O    A    40    0   84 123  ##
         //               Mensagem em formato livre.                                  ##
         //    5  9999   ESPACO                           M    A     5    0  124 128  ##
         // ############################################################################

         // Ver a necessidade de envio deste campo

         T_CONSULTA->( DBsKIP() )

      ENDDO

      // ###########################################################################
      // SEGMENTO FTPv0 - Segmento Final Mensagem                                 ##
      // ------------------------------------------------------------------------ ##
      // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
      // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
      //   1  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
      //   2  0036  Numero de Controle Movimento    O    N       5    0    4    8 ##
      //   3  0039  Quantidade de Segmentos         M    N       9    0    9   17 ##
      //   4  0245  Numero Total de Valores         O    N      17    2   18   34 ##
      //   5  0201  Categoria da Operacao           O    A       1    0   35   35 ##
      //   6  9999  Espaco                          M    A      93    0   36  128 ##
      // ###########################################################################

      // ######################################
      // Controle de Quantidade de Segmentos ##
      // ######################################
      nFTP += 1

      // ###########################################
	  // SEGMENTO FTPv0 - Segmento Final Mensagem ##
	  // ###########################################
      SegFTP += "FTP"
      SegFTP += "00000"
      SegFTP += StrZero(nFTP,9)
      SegFTP += "00000000000000000"
      SegFTP += Space(01)  // Verificar d - Debito c - credito
      SegFTP += Space(93)
      SegFTP += Chr(13) + Chr(10)

      // ###################################################################
      // Cria o arquivo para o caminho identificado no parametrizador EDI ##
      // ###################################################################
      cString := ""
      cString := SegITP + ;
                 SegAE1 + ;
                 SegNF2 + ;
                 SegNF3 + ;
                 SegAE2 + ;
                 SegAE4 + ;
                 SegAE3 + ;
                 SegTE1 + ;
                 SegFTP

      // ##########################################################
      // Grava o arquivo no dietório especificado nos parâmetros ##
      // ##########################################################
      kData    := Strzero(Day(date()),2) + Strzero(Month(date()),2) + Strzero(Year(date()),4)
      kHora    := Substr(Time(),01,02) + Substr(Time(),04,02) + Substr(Time(),07,02)
      cArquivo := Alltrim(xZPE_CAVI) + "AvisoEmbarque_" + aLista[nContar,04] + "_" + kData + "_" + kHora + ".TXT"

      Conout("Caminho de gravação: " + cArquivo)
      Conout("Conteúdo: " + cString)

//    MemoWrit( cArquivo, cString )

      nHdl := fCreate(Alltrim(cArquivo))

      Conout("Conteúdo: " + str(nHdl))

      fWrite (nHdl, cString )
      fClose(nHdl)


      // #######################################################
      // Altera o Status dos registros que foram transmitidos ##
      // #######################################################
      dbSelectArea("ZLC")
      dbSetOrder(1)
      If DbSeek(aLista[nContar,03] + aLista[nContar,04])
         RecLock("ZLC",.F.)
         ZLC->ZLC_DTRA := Date()
         ZLC->ZLC_HTRA := Time()
         ZLC->ZLC_UTRA := cUserName
         ZLC->ZLC_STAT := "5"
         MsUnlock()

         // #################################################
         // Atualiza o Status dos documentos da tabela ZLD ##
         // #################################################
         cSql := ""
         cSql := "UPDATE " + RetSqlName("ZLD")
         cSql += "   SET "
         cSql += "   ZLD_STAT = '5'"
         cSql += " WHERE ZLD_FILIAL = '" + Alltrim(aLista[nContar,03]) + "'"
         cSql += "   AND ZLD_CODI   = '" + Alltrim(aLista[nContar,04]) + "'"
         cSql += "   AND D_E_L_E_T_ = ''"

         _nErro := TcSqlExec(cSql)

         If TCSQLExec(cSql) < 0
            alert(TCSQLERROR())
            Return(.T.)
         Endif

      Endif

   Next nContar

   MsgAlert("Transmissão realizada com sucesso.")

Return(.T.)

// #####################################################
// Função que consiste e carrega os parâmetros do EDI ##
// #####################################################
Static Function pCargaParametros()

   Local cSql    := ""
   Local cString := ""
   Local cMemo1	 := ""
   Local cMemo2	 := ""
   Local oMemo1
   Local oMemo2

   Local cErro01 := .F.
   Local cErro02 := .F.
   Local cErro03 := .F.
   Local cErro04 := .F.
   Local cErro05 := .F.
   Local cErro06 := .F.
   Local cErro07 := .F.
   Local cErro08 := .F.
   Local cErro09 := .F.

   Private nHdl
   Private oDlg

   // ##################################################################
   // Verifica se o paraetrizador do EDI está criado e ou configurado ##
   // ##################################################################
   If Select("T_PARAMETROS") > 0
      T_PARAMETROS->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT ZPE_FILIAL,"
   cSql += "       ZPE_IPRO	 ,"
   cSql += "       ZPE_VERS	 ,"
   cSql += "       ZPE_CTRA	 ,"
   cSql += "       ZPE_CTMI	 ,"
   cSql += "       ZPE_NTMI	 ,"
   cSql += "       ZPE_CREC	 ,"
   cSql += "       ZPE_NREC	 ,"
   cSql += "       ZPE_UPEC	 ,"
   cSql += "       ZPE_UPED	 ,"
   cSql += "       ZPE_UGER	 ,"
   cSql += "       ZPE_UAPR	 ,"
   cSql += "       ZPE_UREP	 ,"
   cSql += "       ZPE_UEST	 ,"
   cSql += "       ZPE_UTRA	 ,"
   cSql += "       ZPE_CLIE  ,"
   cSql += "       ZPE_CPEC	 ,"
   cSql += "       ZPE_CAVI	 ,"
   cSql += "       ZPE_LPEC	 ,"
   cSql += "       ZPE_LAVI	 ,"
   cSql += "       ZPE_HPEC	 ,"
   cSql += "       ZPE_HAVI   "
   cSql += "  FROM " + retSqlName("ZPE")
   cSql += " WHERE ZPE_FILIAL = '" + Alltrim(cFilAnt) + "'"
   cSql += "   AND D_E_L_E_T_ = ''"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PARAMETROS", .T., .T. )

   If T_PARAMETROS->( EOF() )

      cString := ""
      cString += "--------------------------------------------------------------------------" + chr(13) + chr(10)
      cString += "LOG DE ERRO DO PARAMETRIZADOR EDI"                                          + chr(13) + chr(10)
      cString += "--------------------------------------------------------------------------" + chr(13) + chr(10)
      cString += "Data do Log.: " + Dtoc(Date())                                              + chr(13) + chr(10)
      cString += "Hora do Log.: " + Time()                                                    + chr(13) + chr(10)
      cString += "Usuário.....: " + cUserName                                                 + chr(13) + chr(10)
      cString += "--------------------------------------------------------------------------" + chr(13) + chr(10)
      cString += "Parâmetros de EDI não configurados."                                        + chr(13) + chr(10)
      cString += "Necessário configurar parâmetros antes de prosseguir."                      + chr(13) + chr(10)
      cString += "--------------------------------------------------------------------------"

      kData    := Strzero(Day(date()),2) + Strzero(Month(date()),2) + Strzero(Year(date()),4)
      kHora    := Substr(Time(),01,02) + Substr(Time(),04,02) + Substr(Time(),07,02)
      cLogEDIPar := "\LOGPARAMEDI\LOGPARAMEDI_" + aLista[nContar,04] + "_" + kData + "_" + kHora + ".TXT"
      nHdl := fCreate(Alltrim(cLogEDIPar))
      fWrite (nHdl, cString )
      fClose(nHdl)

      Return(.F.)

   Endif

   xZPE_IPRO := T_PARAMETROS->ZPE_IPRO // Identificação do prcesso
   xZPE_VERS := T_PARAMETROS->ZPE_VERS // Nº da versão
   xZPE_CTRA := T_PARAMETROS->ZPE_CTRA // Nº controle de transmissão
   xZPE_CTMI := T_PARAMETROS->ZPE_CTMI // Código interno da Transmissão
   xZPE_NTMI := T_PARAMETROS->ZPE_NTMI // Nome do Transmissor
   xZPE_CREC := T_PARAMETROS->ZPE_CREC // Código interno do receptor
   xZPE_NREC := T_PARAMETROS->ZPE_NREC // Nome do receptor
   xZPE_UPEC := T_PARAMETROS->ZPE_UPEC // Usuários autorizados a receber o programa de peçãs/materiais
   xZPE_UPED := T_PARAMETROS->ZPE_UPED // Usuários autorizados a Gerar Pedidos de venda da programação de peças/materiais
   xZPE_UGER := T_PARAMETROS->ZPE_UGER // Usuários autorizados a acessar o Aviso de Embarque
   xZPE_UAPR := T_PARAMETROS->ZPE_UAPR // Usuários autorizados a Aprovar Aviso de Embarque
   xZPE_UREP := T_PARAMETROS->ZPE_UREP // Usuários autorizados a Reprovar Aviso de Embarque
   xZPE_UEST := T_PARAMETROS->ZPE_UEST // Usuários autorizados a Estornar Aviso de Embarque
   xZPE_UTRA := T_PARAMETROS->ZPE_UTRA // Usuários autorizados a Transmitir Aviso de Embarque
   xZPE_CLIE := T_PARAMETROS->ZPE_CLIE // Código e Loja dos Clientes que receberão o Arquivo de Aviso de Embarque
   xZPE_CPEC := T_PARAMETROS->ZPE_CPEC // Caminho de leitura do arquivo de Programação de peças/materiais
   xZPE_CAVI := T_PARAMETROS->ZPE_CAVI // Caminho de geração do arquvo de Aviso de embarque
   xZPE_LPEC := T_PARAMETROS->ZPE_LPEC // Indica se o programa de Programação de Peças/materiais está habilitado a ser utilizado
   xZPE_LAVI := T_PARAMETROS->ZPE_LAVI // Indica se o programa de Aviso de embarque está habilitado a ser utilizado
   xZPE_HPEC := T_PARAMETROS->ZPE_HPEC // Indica se o Scheduler de programação de peças/materiais está habilitado
   xZPE_HAVI := T_PARAMETROS->ZPE_HAVI // Indica se o Scheduler de Aviso de embarque está habilitado

   If Empty(Alltrim(xZPE_IPRO))
      cErro01 := .T.
   Endif

   If Empty(Alltrim(xZPE_VERS))
      cErro02 := .T.
   Endif

   If Empty(Alltrim(xZPE_CTRA))
      cErro03 := .T.
   Endif

   If Empty(Alltrim(xZPE_CTMI))
      cErro04 := .T.
   Endif

   If Empty(Alltrim(xZPE_NTMI))
      cErro05 := .T.
   Endif

   If Empty(Alltrim(xZPE_CREC))
      cErro06 := .T.
   Endif

   If Empty(Alltrim(xZPE_NREC))
      cErro07 := .T.
   Endif

   If Empty(Alltrim(xZPE_CAVI))
      cErro08 := .T.
   Endif

   If Empty(Alltrim(xZPE_CLIE))
      cErro09 := .T.
   Endif

   If cErro01 == .F. .And. ;
      cErro02 == .F. .And. ;
      cErro03 == .F. .And. ;
      cErro04 == .F. .And. ;
      cErro05 == .F. .And. ;
      cErro06 == .F. .And. ;
      cErro07 == .F. .And. ;
      cErro08 == .F. .And. ;
      cErro09 == .F.
      Return(.T.)
   Endif

   // #################################################################
   // Elabora o texto a ser gravado para o log do parametrizador EDI ##
   // #################################################################
   cString := ""
   cString += "-------------------------------------------------------------------------------------------" + chr(13) + chr(10)
   cString += "LOG DE ERRO DO PARAMETRIZADOR EDI"                                                           + chr(13) + chr(10)
   cString += "-------------------------------------------------------------------------------------------" + chr(13) + chr(10)
   cString += "Data do Log.: " + Dtoc(Date())                                                               + chr(13) + chr(10)
   cString += "Hora do Log.: " + Time()                                                                     + chr(13) + chr(10)
   cString += "Usuário.....: " + cUserName                                                                  + chr(13) + chr(10)
   cString += "-------------------------------------------------------------------------------------------" + chr(13) + chr(10)
   cString += "Nº de Identificação do processo....................: " + IIF(cErro01 == .T., "Inconsistente", "Conistente") + chr(13) + chr(10)
   cString += "Nº da Versão da Transação..........................: " + IIF(cErro02 == .T., "Inconsistente", "Conistente") + chr(13) + chr(10)
   cString += "Nº de Controle da Transmissão......................: " + IIF(cErro03 == .T., "Inconsistente", "Conistente") + chr(13) + chr(10)
   cString += "Código Interno do Transmissor......................: " + IIF(cErro04 == .T., "Inconsistente", "Conistente") + chr(13) + chr(10)
   cString += "Nome do Transmissor................................: " + IIF(cErro05 == .T., "Inconsistente", "Conistente") + chr(13) + chr(10)
   cString += "Código Interno do Receptor.........................: " + IIF(cErro06 == .T., "Inconsistente", "Conistente") + chr(13) + chr(10)
   cString += "Nome do Receptor...................................: " + IIF(cErro07 == .T., "Inconsistente", "Conistente") + chr(13) + chr(10)
   cString += "Caminho de geração do arquivo de Aviso de Embarque.: " + IIF(cErro08 == .T., "Inconsistente", "Conistente") + chr(13) + chr(10)
   cString += "Clientes que receberão Aviso de Embarque...........: " + IIF(cErro09 == .T., "Inconsistente", "Conistente") + chr(13) + chr(10)
   cString += "-------------------------------------------------------------------------------------------"

   kData    := Strzero(Day(date()),2) + Strzero(Month(date()),2) + Strzero(Year(date()),4)
   kHora    := Substr(Time(),01,02) + Substr(Time(),04,02) + Substr(Time(),07,02)
   cLogEDIPar := "\LOGPARAMEDI\LOGPARAMEDI_" + kData + "_" + kHora + ".TXT"
   nHdl := fCreate(Alltrim(cLogEDIPar))
   fWrite (nHdl, cString )
   fClose(nHdl)

Return(.F.)
