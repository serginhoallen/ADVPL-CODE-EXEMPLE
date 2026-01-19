#include "Protheus.ch"
#Include "topconn.ch"
#INCLUDE "ap5mail.ch"
#INCLUDE "Fileio.ch"
#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"

#define cENTER CHR(13)+CHR(10)

// --------------------------------------------------------------------------------- ##
// Sosys Business Insight                                                            ##
// Fonte: ArqCntPag.PRW                                                              ##
// Tipo.: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                         ##
// --------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                           					       ##
// Data......: 27/01/2021                                                            ##
// Objetivo..: Esse programa tem por finalidade de pesquisar os pedidos de venda     ##
//			   que estão liberados porém que ainda não foram faturados.                 ##
//             A condição para esses pedidos são:                                    ##
//             C5_NOTA = ''                                                          ##
//             Será gerado o Json dos pedidos e enviados ao Web Service ZENWS030POST ##
//             http://172.22.128.38:15406/rest/ZENPEDVENDA                           ##
//             Após a execução desse Web Service, será executado o processo de ex-   ##
//             clusão de pedidos de venda para os pedidos de origem.                 ##
// --------------------------------------------------------------------------------- ##

User Function DUPPVLIBE()

   Local lChumba       := .F.

   Private dDataIni := Ctod("  /  /    ")
   Private dDataFim := Ctod("  /  /    ")

   Private aBrowse    := {}
   Private oBrowse

   Private nTotRegistros := 0

   Private oGet1
   Private oGet2
   Private oGet3

   Private oOk := LoadBitmap( GetResources(), "LBOK" )
   Private oNo := LoadBitmap( GetResources(), "LBNO" )


   Private oDlgLog

   aAdd( aBrowse, {.F., "", "", "", "", "", ""})

   // Envia para a função que pesquisa os pedidos liberados pendentes de faturamento
   PsqPVLibe(0)

   DEFINE MSDIALOG oDlgLog TITLE "Resumo Baixa de Títulos Total Voice" FROM C(183),C(002) TO C(620),C(1000) PIXEL

   @ C(002),C(005) Say "Pedidos liberados pendentes de faturamento" Size C(100),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(005) Say "Total Pedidos Venda"                        Size C(064),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(053) Say "Emissão De"                                 Size C(036),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog
   @ C(193),C(096) Say "Emissão Até"                                Size C(034),C(008) COLOR CLR_BLACK PIXEL OF oDlgLog

   @ C(203),C(006) MsGet oGet1 Var Transform(nTotRegistros, "@E 999999") Size C(040),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog When lChumba
   @ C(203),C(053) MsGet oGet2 Var dDataIni Size C(037),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog
   @ C(203),C(096) MsGet oGet3 Var dDataFim Size C(037),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgLog

   @ C(203),C(139) Button "Pesquisar"   Size C(037),C(012) PIXEL OF oDlgLog ACTION( PsqPVLibe(1) )
   @ C(203),C(341) Button "Mrc. Todos"  Size C(037),C(012) PIXEL OF oDlgLog ACTION( MdmReg(1) )   
   @ C(203),C(381) Button "Desm. Todos" Size C(037),C(012) PIXEL OF oDlgLog ACTION( MdmReg(0) )   
   @ C(203),C(421) Button "Gerar PVs"   Size C(037),C(012) PIXEL OF oDlgLog ACTION( GeraPVLib() )   
   @ C(203),C(461) Button "Voltar"      Size C(037),C(012) PIXEL OF oDlgLog ACTION( oDlgLog:End() )

   @ 015,005 LISTBOX oBrowse FIELDS HEADER "M"                 ,; // 01
                                           "Filial"            ,; // 02
                                           "Nº Pedido"         ,; // 03
                                           "Emissao"           ,; // 04
                                           "Cliente"           ,; // 05
                                           "Loja"              ,; // 06
                                           "Nome dos Clientes" ,; // 07
                                           "Nº Conztrato"       ; // 08
                             PIXEL SIZE 633,225 OF oDlgLog ON dblClick(aBrowse[oBrowse:nAt,1] := !aBrowse[oBrowse:nAt,1],oBrowse:Refresh())     

   oBrowse:SetArray( aBrowse )
   
   oBrowse:bLine := {||{Iif(aBrowse[oBrowse:nAt,01],oOk,oNo),;
                        aBrowse[oBrowse:nAt,02]             ,;
                        aBrowse[oBrowse:nAt,03]             ,;
                        aBrowse[oBrowse:nAt,04]             ,;
                        aBrowse[oBrowse:nAt,05]             ,;
                        aBrowse[oBrowse:nAt,06]             ,;
                        aBrowse[oBrowse:nAt,07]             }}

   ACTIVATE MSDIALOG oDlgLog CENTERED 

Return(.T.)

// Função que marca/desmarca os registros do Grid
Static Function MdmReg(kTipo)

   Local nContar := 0

   For nContar = 1 to Len(aBrowse)
       aBrowse[nContar,01] := IIF(kTipo == 1, .T., .F.)
   Next nContar    

Return(.T.)   

// Função que pesquisa os pedidos liberados e pendentes de faturamento
Static Function PsqPVLibe(kTipo)

   Local cSql := ""
   
   aBrowse       := {}
   nTotRegistros := 0

   // Elabora SCL para pesquisa os pedidos liberados e pendentes de faturamento
   If Select("T_SC5") > 0
      T_SC5->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT SC5.C5_FILIAL ,"
   cSql += "       SC5.C5_NUM    ,"
   cSql += "       SC5.C5_EMISSAO,"
   cSql += "       SC5.C5_CLIENTE,"
   cSql += "       SC5.C5_LOJACLI,"
   cSql += "       SA1.A1_NOME   ,"
   cSql += "       SC5.C5_ZENCTRO "
   cSql += "  FROM " + RetSqlName("SC5") + " SC5, "
   cSql += "       " + RetSqlName("SA1") + " SA1  "
   cSql += " WHERE SC5.C5_FILIAL  = '" + Alltrim(xFilial("SC5")) + "'"
// cSql += "   AND SC5.C5_LIBEROK = 'S'"
   cSql += "   AND SC5.C5_NOTA    = ''"
   cSql += "   AND SC5.D_E_L_E_T_ = ''"
   cSql += "   AND SA1.A1_COD     = SC5.C5_CLIENTE"
   cSql += "   AND SA1.A1_LOJA    = SC5.C5_LOJACLI"
   cSql += "   AND SA1.D_E_L_E_T_ = ''"

   If !Empty(dDataIni)
      cSql += " AND SC5.C5_EMISSAO >= '" + Dtos(dDataIni) + "'"
      cSql += " AND SC5.C5_EMISSAO <= '" + Dtos(dDatafIM) + "'"
   Endif

   cSql += " ORDER BY SC5.C5_EMISSAO, SC5.C5_NUM"

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SC5", .T., .T. )
 
   T_SC5->( DbGoTop() )

   WHILE !T_SC5->( EOF() )
      nTotRegistros += 1

      __Emissao := Substr(T_SC5->C5_EMISSAO,07,02) + "/" + ;
                   Substr(T_SC5->C5_EMISSAO,05,02) + "/" + ;
                   Substr(T_SC5->C5_EMISSAO,01,04)

      aAdd( aBrowse, { .F.               ,; // 01 - Marcação
                       T_SC5->C5_FILIAL  ,; // 02 - Filial
                       T_SC5->C5_NUM     ,; // 03 - Nº do Pedido de Venda
                       __Emissao         ,; // 04 - Data de Emissão do Pedido de Venda
                       T_SC5->C5_CLIENTE ,; // 05 - Cliente
                       T_SC5->C5_LOJACLI ,; // 06 - Loja do Cliente
                       T_SC5->A1_NOME    ,; // 07 - Nome do Cliente
                       T_SC5->C5_ZENCTRO }) // 08 - Nº do Contrato CRM
      T_SC5->( DbSkip() )
   Enddo

   If Len(aBrowse) == 0
      aAdd( aBrowse, { .F., "", "", "", "", "", "", "" })
   Endif

   If kTipo == 0
      Return(.T.)
   Endif   

   oBrowse:SetArray( aBrowse )
   
   oBrowse:bLine := {||{Iif(aBrowse[oBrowse:nAt,01],oOk,oNo),;
                        aBrowse[oBrowse:nAt,02]             ,;
                        aBrowse[oBrowse:nAt,03]             ,;
                        aBrowse[oBrowse:nAt,04]             ,;
                        aBrowse[oBrowse:nAt,05]             ,;
                        aBrowse[oBrowse:nAt,06]             ,;
                        aBrowse[oBrowse:nAt,07]             }}

Return(.T.)

// Função que gera novos pedidos conforme marcação dos pedidos no grid aBrowse
Static Function GeraPVLib()

   MsgRun("Aguarde! Gerando novos pedidos ...", "Atenção!",{|| xGeraPVLib() })		

Return(.T.)   

// Função que gera novos pedidos conforme marcação dos pedidos no grid aBrowse
Static Function xGeraPVLib()

   Local nContar          := 0
   Local lMarcados        := .F.
   Local cStringJson      := "" 
   Local lPrimeiro        := .T.
   Local aHeadOut         := {}
   Local cHeadRet         := ""   
   Local nTimeOut         := 120
   Local cURL             := "172.22.129.106:15408/rest/ZENPEDVENDA"
 	
   Private lMsErroAuto    := .F.    
	Private lAutoErrNoFile := .T.

   // Verifica se existe pelo menos um pedido selecionado no grid aBrowse
   lMarcados := .F.
   For nContar = 1 to Len(aBrowse)
       If aBrowse[nContar,01] == .T.
          lMarcados := .T.
          Exit
       Endif
   Next nContar       

   If lMarcados == .F.
      MsgAlert("Nenhum pedido foi marcado para ser utilizado. Verifique", "Atenção!")
      Return(.T.)
   Endif

   // Processa os pedidos selecionado no grid aBrowse
   For nContar = 1 to Len(aBrowse)

       If aBrowse[nContar,01] == .F.
          Loop
       Endif

       // Pesquisa os dados do pedido selecionado a ser incluído
       If Select("T_SC5") > 0
          T_SC5->( dbCloseArea() )
       EndIf

       cSql := ""
       cSql := "SELECT SC5.C5_FILIAL ,"
       cSql += "       SC5.C5_NUM    ,"
       cSql += "       SC5.C5_NOTA   ,"
       cSql += "       SC5.C5_SERIE  ,"
       cSql += "       SC5.C5_NFSUBST,"
       cSql += "       SC5.C5_SERSUBS,"
       cSql += "       SC5.C5_TIPO   ,"
       cSql += "       SC5.C5_CLIENTE,"
       cSql += "       SC5.C5_LOJACLI,"
       cSql += "       SC5.C5_TIPOCLI,"
       cSql += "       SC5.C5_CONDPAG,"
       cSql += "       COALESCE(CAST(CAST(SC5.C5_OBSNFSE AS VARBINARY(8000)) AS VARCHAR(8000)),' ') AS C5_OBSNFSE,"
       cSql += "       SC5.C5_MOEDA  ,"
       cSql += "       SC5.C5_MOEDTIT,"
       cSql += "       SC5.C5_BANCO  ,"
       cSql += "       SC5.C5_EMISSAO,"
       cSql += "       SC5.C5_ZENDTCM,"
       cSql += "       SC5.C5_ZENIMP ,"
       cSql += "       SC5.C5_ZENINTE,"
       cSql += "       SC5.C5_ZENCTRO,"
       cSql += "       SC5.C5_ZENCHVU,"
       cSql += "       SC5.C5_ZENINCL,"
       cSql += "       SC5.C5_ZENFPGT,"
       cSql += "       SC5.C5_ZENDTHR,"
       cSql += "       SC5.R_E_C_N_O_ AS REGSC5,"
       cSql += "       SC6.C6_FILIAL ,"
       cSql += "       SC6.C6_ITEM   ,"
       cSql += "       SC6.C6_PRODUTO,"
       cSql += "       SC6.C6_QTDVEN ,"
       cSql += "       SC6.C6_QTDLIB ,"
       cSql += "       SC6.C6_PRCVEN ,"
       cSql += "       SC6.C6_VALOR  ,"
       cSql += "       SC6.C6_VALDESC,"
       cSql += "       SC6.C6_DATFAT ,"
       cSql += "       SC6.R_E_C_N_O_ AS REGSC6"       
       cSql += "  FROM " + RetSqlName("SC5") + " SC5 "
       cSql += "  LEFT JOIN " + RetSqlName("SC6") + " SC6 "
       cSql += "         ON SC6.C6_FILIAL  = SC5.C5_FILIAL"
       cSql += "        AND SC6.C6_NUM     = SC5.C5_NUM"
       cSql += "        AND SC6.D_E_L_E_T_ = ''"
       cSql += " WHERE SC5.C5_FILIAL  = '" + Alltrim(aBrowse[nContar,02]) + "'"
       cSql += "   AND SC5.C5_NUM     = '" + ALLTRIM(aBrowse[nContar,03]) + "'"
       cSql += "   AND SC5.D_E_L_E_T_ = ''"

       cSql := ChangeQuery( cSql )
       DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SC5", .T., .T. )

       If T_SC5->( EOF() )
          Loop
       Endif

       lPrimeiro   := .T.

       cStringJson := ""   
       cStringJson += '{'         + chr(13) + chr(10)
       cStringJson += '"itens":[' + chr(13) + chr(10)

       // Guarda o conteúdos dos campos para serem utilizado no Json abaixo
       _C5_FILIAL  := T_SC5->C5_FILIAL 
       _C5_NUM     := T_SC5->C5_NUM
       _C5_TIPO    := T_SC5->C5_TIPO   
       _C5_CLIENTE := T_SC5->C5_CLIENTE
       _C5_LOJACLI := T_SC5->C5_LOJACLI
       _C5_TIPOCLI := T_SC5->C5_TIPOCLI
       _C5_CONDPAG := T_SC5->C5_CONDPAG
       _C5_OBSNFSE := Alltrim(T_SC5->C5_OBSNFSE)
       _C5_MOEDA   := Alltrim(Str(T_SC5->C5_MOEDA))  
       _C5_MOEDTIT := Alltrim(Str(T_SC5->C5_MOEDTIT))
       _C5_BANCO   := T_SC5->C5_BANCO  
       _C5_EMISSAO := T_SC5->C5_EMISSAO
       _C5_ZENDTCM := T_SC5->C5_ZENDTCM
       _C5_ZENIMP  := T_SC5->C5_ZENIMP 
       _C5_ZENINTE := Alltrim(Str(T_SC5->C5_ZENINTE))
       _C5_ZENCTRO := T_SC5->C5_ZENCTRO
       _C5_ZENCHVU := Alltrim(Str(T_SC5->C5_ZENCHVU))
       _C5_ZENINCL := T_SC5->C5_ZENINCL
       _C5_ZENFPGT := T_SC5->C5_ZENFPGT

       // Início da Inclusão dos Pedidos
       T_SC5->( DbGoTop() )

       WHILE !T_SC5->( EOF() )

          If lPrimeiro == .T.
             lPrimeiro := .F.
          Else
             cStringJson += ',' + chr(13) + chr(10)   
          Endif 

          cStringJson += '{'                                                      + chr(13) + chr(10)
          cStringJson += '"C6_FILIAL":"'  + Alltrim(T_SC5->C6_FILIAL)      + '",' + chr(13) + chr(10)
          cStringJson += '"C6_ITEM":"'    + Alltrim(T_SC5->C6_ITEM)        + '",' + chr(13) + chr(10)
          cStringJson += '"C6_PRODUTO":"' + Alltrim(T_SC5->C6_PRODUTO)     + '",' + chr(13) + chr(10)
          cStringJson += '"C6_QTDVEN":'   + Alltrim(Str(T_SC5->C6_QTDVEN)) + ', ' + chr(13) + chr(10)
          cStringJson += '"C6_QTDLIB":0,'                                         + chr(13) + chr(10)
          cStringJson += '"C6_PRCVEN":'   + Alltrim(Str(T_SC5->C6_PRCVEN,10,05))  + ', ' + chr(13) + chr(10)
          cStringJson += '"C6_VALOR":'    + Alltrim(Str(T_SC5->C6_VALOR,10,02))   + ', ' + chr(13) + chr(10)
          cStringJson += '"C6_VALDESC":'  + Alltrim(Str(T_SC5->C6_VALDESC,10,02)) + ', ' + chr(13) + chr(10)
          cStringJson += '"C6_DATAFAT":null'                                      + chr(13) + chr(10)
          cStringJson += '}'                                                      + chr(13) + chr(10)
          
          T_SC5->( DbSkip() )

      EndDO    

      dEmissao := Substr(_C5_EMISSAO,07,02) + "/" + ;
                  Substr(_C5_EMISSAO,05,02) + "/" + ;
                  Substr(_C5_EMISSAO,01,04)

      cStringJson += '],'                                    + chr(13) + chr(10)
      cStringJson += '"C5_FILIAL":"' + _C5_FILIAL     + '",' + chr(13) + chr(10)
      cStringJson += '"C5_NUM":"NULL",'                      + chr(13) + chr(10)
      cStringJson += '"C5_NOTA":"NULL",'                     + chr(13) + chr(10)
      cStringJson += '"C5_SERIE":"NULL",'                    + chr(13) + chr(10)
      cStringJson += '"C5_NFSUBST":"NULL",'                  + chr(13) + chr(10)
      cStringJson += '"C5_SERSUBS":"NULL",'                  + chr(13) + chr(10)
      cStringJson += '"C5_TIPO":"'    + _C5_TIPO      + '",' + chr(13) + chr(10)
      cStringJson += '"C5_CLIENTE":"' + _C5_CLIENTE   + '",' + chr(13) + chr(10)
      cStringJson += '"C5_LOJACLI":"' + _C5_LOJACLI   + '",' + chr(13) + chr(10)
      cStringJson += '"C5_TIPOCLI":"' + _C5_TIPOCLI   + '",' + chr(13) + chr(10)
      cStringJson += '"C5_CONDPAG":"' + _C5_CONDPAG   + '",' + chr(13) + chr(10)
      cStringJson += '"C5_OBSNFSE":"' + _C5_OBSNFSE   + '",' + chr(13) + chr(10)
      cStringJson += '"C5_MOEDA":"'   + _C5_MOEDA     + '",' + chr(13) + chr(10)
      cStringJson += '"C5_MOEDTIT":"' + _C5_MOEDTIT   + '",' + chr(13) + chr(10)
      cStringJson += '"C5_BANCO":"'   + _C5_BANCO     + '",' + chr(13) + chr(10)
      cStringJson += '"C5_EMISSAO":"' + dEmissao      + '",' + chr(13) + chr(10)
      cStringJson += '"C5_ZENDTCM":"' + _C5_ZENDTCM   + '",' + chr(13) + chr(10)
      cStringJson += '"C5_ZENIMP":"'  + _C5_ZENIMP    + '",' + chr(13) + chr(10)
      cStringJson += '"C5_ZENINTE":'  + _C5_ZENINTE   +  ',' + chr(13) + chr(10)
      cStringJson += '"C5_ZENCTRO":"' + _C5_ZENCTRO   + '",' + chr(13) + chr(10)
      cStringJson += '"C5_ZENCHVU":'  + _C5_ZENCHVU   + ', ' + chr(13) + chr(10)
      cStringJson += '"C5_ZENINCL":"' + _C5_ZENINCL   + '",' + chr(13) + chr(10)
      cStringJson += '"C5_ZENFPGT":"' + _C5_ZENFPGT   + '",' + chr(13) + chr(10)
      cStringJson += '"C5_ZENDTHR":null'                     + chr(13) + chr(10)
      cStringJson += '}'

      // Realiza 
      aadd(aHeadOut,'Content-Type: application/json')

      cRetorno := HttpPost(cURL,,cStringJson,nTimeOut,aHeadOut,@cHeadRet)

      // Testa o retorno
      If !Empty(Alltrim(cRetorno))

         // Pesquisa o registro do cabeçalho do pedido para exclusão
         If Select("T_PEDIDO") > 0
            T_PEDIDO->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql := "SELECT SC5.C5_FILIAL ,"
         cSql += "       SC5.C5_NUM    ,"
         cSql += "       SC5.C5_TIPO   ,"
         cSql += "       SC5.C5_CLIENTE,"
         cSql += "       SC5.C5_LOJACLI,"
         cSql += "       SC5.C5_CONDPAG,"
         cSql += "       SC5.R_E_C_N_O_ AS REGSC5"
         cSql += "  FROM " + RetSqlName("SC5") + " SC5 "
         cSql += " WHERE SC5.C5_FILIAL  = '" + Alltrim(_C5_FILIAL) + "'"
         cSql += "   AND SC5.C5_NUM     = '" + ALLTRIM(_C5_NUM)    + "'"
         cSql += "   AND SC5.D_E_L_E_T_ = ''"

         cSql := ChangeQuery( cSql )
         DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PEDIDO", .T., .T. )

         If !T_PEDIDO->( EOF() )
   			DbSelectArea("SC5")
			   DbSetOrder(1)
			   DbGoTo( T_PEDIDO->REGSC5 )
				RecLock("SC5",.F.)
            SC5->( DbDelete() )
				SC5->( MsUnLock() )
         Endif

         // Pesquisa os registro dos itens do pedido para serem excluídos
         If Select("T_PRODUTOS") > 0
            T_PRODUTOS->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql := "SELECT SC6.C6_FILIAL ,"
         cSql += "       SC6.C6_NUM    ,"
         cSql += "       SC6.R_E_C_N_O_ AS REGSC6"
         cSql += "  FROM " + RetSqlName("SC6") + " SC6 "
         cSql += " WHERE SC6.C6_FILIAL  = '" + Alltrim(_C5_FILIAL) + "'"
         cSql += "   AND SC6.C6_NUM     = '" + ALLTRIM(_C5_NUM)    + "'"
         cSql += "   AND SC6.D_E_L_E_T_ = ''"

         cSql := ChangeQuery( cSql )
         DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PRODUTOS", .T., .T. )

         T_PRODUTOS->( DbGoTop() )
         
         While !T_PRODUTOS->( EOF() )
   			DbSelectArea("SC6")
			   DbSetOrder(1)
			   DbGoTo( T_PRODUTOS->REGSC6 )
				RecLock("SC6",.F.)
            SC6->( DbDelete() )
				SC6->( MsUnLock() )
            T_PRODUTOS->( DbSkip() )
         Enddo

         // Elimina os registros do pedido na tabela SC9
         If Select("T_SC9") > 0
            T_SC9->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql += "SELECT C9_FILIAL,"
         cSql += "       C9_PEDIDO   ,"
         cSql += "       C9_CLIENTE  ,"
         cSql += "       C9_LOJA     ,"
         cSql += "       R_E_C_N_O_ AS REGSC9"
         cSql += "  FROM " + RetSqlName("SC9")
         cSql += " WHERE C9_FILIAL  = '" + Alltrim(_C5_FILIAL)  + "'"
         cSql += "   AND C9_PEDIDO  = '" + Alltrim(_C5_NUM)     + "'"
         cSql += "   AND C9_CLIENTE = '" + Alltrim(_C5_CLIENTE) + "'"
         cSql += "   AND C9_LOJA    = '" + Alltrim(_C5_LOJACLI) + "'"
         cSql += "   AND D_E_L_E_T_ = ''"

         cSql := ChangeQuery( cSql )
         DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SC9", .T., .T. )

         T_SC9->( DbGoTop() )
         
         While !T_SC9->( EOF() )
   			DbSelectArea("SC9")
			   DbSetOrder(1)
			   DbGoTo( T_SC9->REGSC9 )
				RecLock("SC9",.F.)
            SC9->( DbDelete() )
				SC9->( MsUnLock() )
            T_SC9->( DbSkip() )
         Enddo

   	Else
      
         MsgAlert(cRetorno)

      Endif   

   Next nContar   

   // Reatualiza o grid após a execução do processo de abertura de novos pedidos de venda
   PsqPVLibe(1)

Return(.T.)      













/*
   Local cSql    := ""
   Local cString := ""
   // Elabora o Select que pesquisa os pedidos liberados e não faturados para a filial logada
   If Select("T_SE5") > 0
      T_SE5->( dbCloseArea() )
   EndIf
   cSql := ""
   cSql := ""
   cSql += "SELECT * "
   cSql += "  FROM " + RetSqlName("SC5") 
   cSql += " WHERE C5_FILIAL  = '" + Alltrim(xFilial("SC5")) + "'"
   cSql += "   AND C5_LIBEROK = 'S'"
   cSql += "   AND C5_NOTA    = ''"
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SE5", .T., .T. )
   If T_SE5->( EOF() )
      MsgAlert("Não existem pedidos de venda pendente a serem faturados.", "Atenção!")
      Return(.T.)
   Endif   
   // Início do processo de duplicação de pedidos
   WHILE !T_SC5->( EOF() )
      // Pesquisa os produtos do pedido de venda lido
      If Select("T_SC6") > 0
         T_SC6->( dbCloseArea() )
      EndIf
      cSql := ""
      cSql := "SELECT C6_FILIAL ,"
      cSql += "       C6_ITEM   ,"
      cSql += "       C6_PRODUTO,"
      cSql += "       C6_QTDVEN ,"
      cSql += "       C6_QTDLIB ,"
      cSql += "       C6_PRCVEN ,"
      cSql += "       C6_VALOR  ,"
      cSql += "       C6_VALDESC,"
      cSql += "       C6_DATFAT ,"
      cSql += "       C6_CLI    ,"
      cSql += "       C6_LOJA    "
      cSql += "  FROM " + RetSqlName("SC6")
      cSql += " WHERE C6_FILIAL  = '" + Alltrim(T_SC5->C5_FILIAL)  + "'"
      cSql += "   AND C6_NUM     = '" + Alltrim(T_SC5->C5_NUM)     + "'"
      cSql += "   AND C6_CLI     = '" + Alltrim(T_SC5->C5_CLIENTE) + "'"
      cSql += "   AND C6_LOJA    = '" + Alltrim(T_SC5->C5_LOJACLI) + "'"
      cSql += "   AND D_E_L_E_T_ = ''"
      cSql := ChangeQuery( cSql )
      DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SC6", .T., .T. )
      cString := ""
{
   "itens":[
      {
         "C6_FILIAL":"0101",
         "C6_ITEM":"1",
         "C6_PRODUTO":"000618",
         "C6_QTDVEN":5000,
         "C6_QTDLIB":5000,
         "C6_PRCVEN":0.08,
         "C6_VALOR":400.00,
         "C6_VALDESC":0,
         "C6_DATAFAT":null
      },
      {
         "C6_FILIAL":"0101",
         "C6_ITEM":"2",
         "C6_PRODUTO":"000621",
         "C6_QTDVEN":1,
         "C6_QTDLIB":1,
         "C6_PRCVEN":6000,
         "C6_VALOR":6000.00,
         "C6_VALDESC":0,
         "C6_DATAFAT":null
      }
   ],
   "C5_FILIAL":"0101",
   "C5_NUM":"NULL",
   "C5_NOTA":"NULL",
   "C5_SERIE":"NULL",
   "C5_NFSUBST":"NULL",
   "C5_SERSUBS":"NULL",
   "C5_TIPO":"N",
   "C5_CLIENTE":"024636",
   "C5_LOJACLI":"01",
   "C5_TIPOCLI":"F",
   "C5_CONDPAG":"519",
   "C5_OBSNFSE":"EXIG. SUSPENSA POR DEC. JUD. - PROC. N 0069705-04.2015.8.21.0001\nMENSALIDADE  VALOR UNITARIO: R$ 6,000.00000  TOTAL: R$ 6,000.00\nFRANQUIA MINIMA DE 5000 MENSAGENS  VALOR UNITARIO: R$ 0.08000  TOTAL: R$ 400.00\n\n\nREF.: 01/12/20 A 31/12/20\nSERVICOS DE VALOR ADICIONADO - SVA",
   "C5_MOEDA":"1",
   "C5_MOEDTIT":"1",
   "C5_BANCO":"033",
   "C5_EMISSAO":"26/01/2021",
   "C5_ZENDTCM":"12/2020",
   "C5_ZENIMP":"S",
   "C5_ZENINTE":578267,
   "C5_ZENCTRO":"ZN-019311-002-20",
   "C5_ZENCHVU":578267,
   "C5_ZENINCL":"C",
   "C5_ZENFPGT":"BOL",
   "C5_ZENDTHR":null
}
*/
