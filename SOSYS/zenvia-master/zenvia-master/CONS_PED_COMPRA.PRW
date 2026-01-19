#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH' 
#INCLUDE 'fileio.ch'
#INCLUDE "jpeg.ch"    

// -------------------------------------------------------------------------------------- //
// Sosys Business Insight                                                                 //
// -------------------------------------------------------------------------------------- //
// Fonte.....: CONS_PED_COMPRA.PRW                                                        //
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                        //
// -------------------------------------------------------------------------------------- //
// Autor.....: Harald Hans Löschenkohl                                                    //
// Data......: 05/05/2021                                                                 //
//                                                                                        //
// Objetivo..: Programa que realiza a consulta de pedidos de compra conforme filtro       //
//             Permite reenviar workflow                                                  //
// -------------------------------------------------------------------------------------- //

USER FUNCTION CONS_PED_COMPRA()

   Local lChumba     := .F.

   Private aFiliais	:= {}
   Private aStatus   := {}

   Private cComboBx1
   Private cComboBx2

   Private cPedido    := Space(06)
   Private cFornece   := Space(06)
   Private cLojaFor   := "01"
   Private cNomeFor   := Space(40)
   Private dtEmissao  := Ctod("  /  /    ")
   Private dtLibera   := Ctod("  /  /    ")
   Private cContrato  := Space(15)
   Private cAprovador := Space(06)
   Private cNomeAprov := Space(40)
   Private cCentro    := Space(14)
   Private cNomeCC    := Space(40)

   Private oGet1
   Private oGet2
   Private oGet3
   Private oGet5
   Private oGet6
   Private oGet7
   Private oGet8
   Private oGet9
   Private oGet10
   Private oGet11
   Private oGet12   

   Private oOk       := LoadBitmap( GetResources(), "LBOK" )
   Private oNo       := LoadBitmap( GetResources(), "LBNO" )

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

   Private aListaPed := {}
   Private oListaPed

   Private oDlg

   // Envia para a função que carrega o combo de Filiais
   Pesq_Fil_Combo()

   // Carrega o combo de Status
   aStatus := {"00 - Todos status"             ,;
               "01 - Aguardando nivel anterior",; 
               "02 - Pendente"                 ,;
               "03 - Liberado"                 ,;
               "04 - Bloqueado"                ,;
               "05 - Liberado outro usuário"   ,;
               "06 - Rejeitado"                 }

   // Inicializa o Array aListaPed
   aAdd( aListaPed, { .F., "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })

   DEFINE MSDIALOG oDlg TITLE "Consulta Pedidos de Compra" FROM C(183),C(002) TO C(620),C(1000) PIXEL

   @ C(005),C(005) Say "Filial"                    Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(062) Say "Pedido Compra"             Size C(039),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(109) Say "Fornecedor"                Size C(032),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(143) Say "Loja"                      Size C(032),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(171) Say "Nome do Fornecedor"        Size C(050),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(321) Say "Dt Emissão Ped"            Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(367) Say "Data Liberação"            Size C(039),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(005),C(413) Say "Contrato"                  Size C(021),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(025),C(005) Say "C.Custo"                   Size C(031),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(025),C(062) Say "Descrição Centro de Custo" Size C(066),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(025),C(143) Say "Aprovador"                 Size C(028),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(025),C(171) Say "Nome Aprovador"            Size C(053),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(025),C(233) Say "Status"                    Size C(017),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(013),C(004) ComboBox cComboBx1  Items aFiliais   Size C(053),C(010)                              PIXEL OF oDlg
   @ C(013),C(062) MsGet    oGet1      Var   cPedido    Size C(040),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(013),C(109) MsGet    oGet2      Var   cFornece   Size C(028),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg F3("SA2")  VALID( Pesq_Nome_Forne() )
   @ C(013),C(143) MsGet    oGet3      Var   cLojaFor   Size C(021),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba
   @ C(013),C(171) MsGet    oGet5      Var   cNomeFor   Size C(144),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba
   @ C(013),C(321) MsGet    oGet6      Var   dtEmissao  Size C(040),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(013),C(367) MsGet    oGet7      Var   dtlibera   Size C(040),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(013),C(413) MsGet    oGet8      Var   cContrato  Size C(056),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(033),C(005) MsGet    oGet11     Var   cCentro    Size C(036),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg VALID( CargaCCusto(cCentro) )
   @ C(033),C(062) MsGet    oGet12     Var   cNomeCC    Size C(075),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba
   @ C(033),C(143) MsGet    oGet9      Var   cAprovador Size C(025),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg F3("SAK") VALID( Pesq_Aprova_Nome() )
   @ C(033),C(171) MsGet    oGet10     Var   cNomeAprov Size C(056),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba
	@ C(033),C(233) ComboBox cComboBx2  Items aStatus    Size C(082),C(010)                              PIXEL OF oDlg

   @ C(013),C(472) Button "..."            Size C(017),C(009) PIXEL OF oDlg ACTION( xPesq_Contratos() )
   @ C(033),C(045) Button "..."            Size C(011),C(009) PIXEL OF oDlg ACTION( CargaCCusto(cCentro) )
	@ C(029),C(328) Button "Pesquisar"      Size C(050),C(012) PIXEL OF oDlg ACTION( Pesq_Ped_Compras() )
	@ C(029),C(384) Button "Limpa Filtro"   Size C(050),C(012) PIXEL OF oDlg ACTION( LmpFiltro() )
   @ C(029),C(440) Button "Re-Envio WF"    Size C(050),C(012) PIXEL OF oDlg ACTION( EnviaPCWF() )
   @ C(204),C(005) Button "Marca Todos"    Size C(051),C(012) PIXEL OF oDlg ACTION( Mrc_Tod_Reg(1) )
   @ C(204),C(059) Button "Desmarca Todos" Size C(051),C(012) PIXEL OF oDlg ACTION( Mrc_Tod_Reg(2) )
   @ C(204),C(461) Button "Voltar"         Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

   @ 060,005 LISTBOX oListaped FIELDS HEADER 'Mrc'            ,; // 01
                                             'Leg'            ,; // 02
                                             'Filial'         ,; // 03
                                             'Nº Pedido'      ,; // 04
                                             'Item'           ,; // 05
                                             'Nível'          ,; // 06
                                             'Cod.Aprov.'     ,; // 07
                                             'Aprov. Resp.'   ,; // 08
                                             'Avaliado por'   ,; // 09
                                             'Status'         ,; // 10
                                             'Data Emissão'   ,; // 11
                                             'Data liberação' ,; // 12
                                             'Quantidade'     ,; // 13
                                             'Qtd Entregue'   ,; // 14
                                             'Contrato'       ,; // 15
                                             'Rev. Cnt'       ,; // 16
                                             'Centro Custo'   ,; // 17
                                             'Fornecedor'     ,; // 18
                                             'Loja'           ,; // 19
                                             'Nome Fornecedor',; // 20
                                             'CNPJ'           ,; // 21
                                             'Observações'     ; // 22
                               PIXEL SIZE 633,195 OF oDlg ON dblClick(aListaPed[oListaPed:nAt,1] := !aListaPed[oListaPed:nAt,1],oListaPed:Refresh())     

   // Seta vetor para a browse
   oListaPed:SetArray( aListaPed )

   // Monta a linha a ser exibina no Browse
   oListaPed:bLine := {||{Iif(aListaPed[oListaPed:nAt,01],oOk,oNo),;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "1", oBranco  ,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "2", oVerde   ,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "3", oPink    ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "4", oAmarelo ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "5", oAzul    ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "6", oLaranja ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "7", oPreto   ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "8", oVermelho,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "X", oCancel  ,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "9", oEncerra, "")))))))))),;                         
                          aListaPed[oListaPed:nAt,03],;
                          aListaPed[oListaPed:nAt,04],;
                          aListaPed[oListaPed:nAt,05],;
                          aListaPed[oListaPed:nAt,06],;
                          aListaPed[oListaPed:nAt,07],;
                          aListaPed[oListaPed:nAt,08],;
                          aListaPed[oListaPed:nAt,09],;
                          aListaPed[oListaPed:nAt,10],;
                          aListaPed[oListaPed:nAt,11],;
                          aListaPed[oListaPed:nAt,12],;
                          aListaPed[oListaPed:nAt,13],;
                          aListaPed[oListaPed:nAt,14],;
                          aListaPed[oListaPed:nAt,15],;
                          aListaPed[oListaPed:nAt,16],;
                          aListaPed[oListaPed:nAt,17],;
                          aListaPed[oListaPed:nAt,18],;
                          aListaPed[oListaPed:nAt,19],;
                          aListaPed[oListaPed:nAt,20],;
                          aListaPed[oListaPed:nAt,21],;
                          aListaPed[oListaPed:nAt,22]}}

   ACTIVATE MSDIALOG oDlg CENTERED 

Return(.T.)

// Função que lizmpa o filtro e o grid agilizando para nova pesquisa
Static Function LmpFiltro()

   IF !MsgYesNo("Confirma a limpeza dos filtros e resultado?", "ATENÇÃO!")	
		Return	
	EndIf

   cPedido    := Space(06)
   cFornece   := Space(06)
   cLojaFor   := Space(02)
   cNomeFor   := Space(40)
   dtEmissao  := Ctod("  /  /    ")
   dtLibera   := Ctod("  /  /    ")
   cContrato  := Space(15)
   cAprovador := Space(06)
   cNomeAprov := Space(40)
   cCentro    := Space(14)
   cNomeCC    := Space(40)

   aListaPed := {}

   aAdd( aListaPed, { .F., "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })      

   // Seta vetor para a browse
   oListaPed:SetArray( aListaPed )

   // Monta a linha a ser exibina no Browse
   oListaPed:bLine := {||{Iif(aListaPed[oListaPed:nAt,01],oOk,oNo),;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "1", oBranco  ,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "2", oVerde   ,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "3", oPink    ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "4", oAmarelo ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "5", oAzul    ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "6", oLaranja ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "7", oPreto   ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "8", oVermelho,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "X", oCancel  ,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "9", oEncerra, "")))))))))),;                         
                          aListaPed[oListaPed:nAt,03],;
                          aListaPed[oListaPed:nAt,04],;
                          aListaPed[oListaPed:nAt,05],;
                          aListaPed[oListaPed:nAt,06],;
                          aListaPed[oListaPed:nAt,07],;
                          aListaPed[oListaPed:nAt,08],;
                          aListaPed[oListaPed:nAt,09],;
                          aListaPed[oListaPed:nAt,10],;
                          aListaPed[oListaPed:nAt,11],;
                          aListaPed[oListaPed:nAt,12],;
                          aListaPed[oListaPed:nAt,13],;
                          aListaPed[oListaPed:nAt,14],;
                          aListaPed[oListaPed:nAt,15],;
                          aListaPed[oListaPed:nAt,16],;
                          aListaPed[oListaPed:nAt,17],;
                          aListaPed[oListaPed:nAt,18],;
                          aListaPed[oListaPed:nAt,19],;
                          aListaPed[oListaPed:nAt,20],;
                          aListaPed[oListaPed:nAt,21],;
                          aListaPed[oListaPed:nAt,22]}}

Return(.T.)

// Função que marca/desmarca os registros da aListaPed
Static Function Mrc_Tod_Reg(pTipo)

   Local nContar := 0

   For nContar = 1 to Len(aListaPed)
       aListaPed[nContar,01] := IIF(pTipo == 1, .T., .F.)
   Next nContar

Return(.T.)       

// Função que pesquisa o nome do fornecedor informado
Static Function Pesq_Nome_Forne()

   cNomeFor := Posicione("SA2",1,xFilial("SA2") + cFornece + cLojaFor, "A2_NOME") 

   If Empty(Alltrim(cNomeFor))
      cFornece := Space(06)
      cLojaFor := Space(02)
      cNomeFor := Space(40)
   Endif

Return(.T.)   

// Função que pesquisa o nome do Aprovador informado
Static Function Pesq_Aprova_Nome()

   cNomeAprov := Posicione("SAK",1,xFilial("SAK") + cAprovador, "AK_NOME") 

   If Empty(Alltrim(cNomeAprov))
      cAprovador := Space(06)
      cNomeAprov := Space(40)
   Endif

Return(.T.)   

// Função que carrega o combo de Filiais conforme Empresa logada
Static Function Pesq_Fil_Combo()

   Local nRegSM0 := 0

   nRegSM0     := SM0->(RECNO())
   cEmpAtu     := SM0->M0_CODIGO
   cCnpj       := SM0->M0_CGC

   aFiliais := {}

   nQtdFil  := 0

   dbselectArea ("SM0")
   dbGoTop()
   
   While !Eof() 
   
      If Alltrim(SM0->M0_CODIGO) == Alltrim(cEmpAtu)
         If Alltrim(SM0->M0_CODFIL) == "99"
         Else
            aAdd( aFiliais, Alltrim(SM0->M0_CODFIL) + " - " + Alltrim(SM0->M0_FILIAL))   
         Endif   
      Endif   
      
      dbSkip()
      
   Enddo			

   SM0->(dbGoto(nRegSM0))
            
Return(.T.)

// Função que pesquisa pedido de compra conforme informação dos parâmetros de filtro
Static Function Pesq_Ped_Compras()

   MsgRun("Aguarde! Pesquisando Pedidos de Compra ...", "Pedidos de Compra",{|| xPesq_Ped_Compras() })

Return(.T.)

// Função que pesquisa pedido de compra conforme informação dos parâmetros de filtro
Static Function xPesq_Ped_Compras()

   Local cSql := ""

   aListaPed := {}

   If Select("T_SC7") > 0
      T_SC7->( dbCloseArea() )
   EndIf

   cSql += "SELECT SC7.C7_FILIAL AS FILIAL   ,"
   cSql += "       SC7.C7_NUM    AS PEDIDO   ,"
   cSql += "       SC7.C7_ITEM   AS ITEM     ,"
   cSql += "       SCR.CR_NIVEL  AS NIVEL    ,"
	cSql += "       SAK.AK_COD    AS COD_APROV,"
   cSql += "       SAK.AK_NOME   AS APROVADOR_RESPONSAVEL,"
	cSql += "       CASE	WHEN AK_USER    = SCR.CR_USERLIB THEN SAK.AK_NOME"
	cSql += "	    ELSE ''"
	cSql += "       END AS AVALIADO_POR,"
   cSql += "       CASE WHEN SCR.CR_STATUS = '01' THEN 'Aguardando nivel anterior'"
   cSql += "            WHEN SCR.CR_STATUS = '02' THEN 'Pendente'"
   cSql += "            WHEN SCR.CR_STATUS = '03' THEN 'Liberado'"
   cSql += "            WHEN SCR.CR_STATUS = '04' THEN 'Bloqueado'"
   cSql += "            WHEN SCR.CR_STATUS = '05' THEN 'Liberado outro usuário'"
   cSql += "            WHEN SCR.CR_STATUS = '06' THEN 'Rejeitado'"
   cSql += "       END AS STATUS,"
   cSql += "       SCR.CR_DATALIB AS DATA_LIBERACAO     ,"
   cSql += "       SC7.C7_EMISSAO AS DATA_EMISSAO       ,"
   cSql += "       SC7.C7_QUANT   AS QUANTIDADE         ,"
   cSql += "       SC7.C7_QUJE    AS QTD_ENTREGUE       ,"
   cSql += "       SC7.C7_CONTRA  AS CONTRATO           ,"
   cSql += "       SC7.C7_CONTREV AS REV_CONTRATO       ,"
   cSql += "       SC7.C7_CC      AS CENTRO_CUSTO       ,"
   cSql += "       SC7.C7_FORNECE AS FORNECEDOR         ,"
   cSql += "       SC7.C7_LOJA    AS LOJA               ,"
   cSql += "       SC7.C7_QUJE                          ," + chr(13) + chr(10)
   cSql += "       SC7.C7_QTDACLA                       ," + chr(13) + chr(10)
   cSql += "       SC7.C7_RESIDUO                       ," + chr(13) + chr(10)
   cSql += "       SC7.C7_CONTRA                        ," + chr(13) + chr(10)
   cSql += "       SC7.C7_CONAPRO                       ," + chr(13) + chr(10)
   cSql += "       SC7.C7_QUANT                         ," + chr(13) + chr(10)
   cSql += "       SC7.C7_QTDACLA                       ," + chr(13) + chr(10)
   cSql += "       SC7.C7_ACCPROC                       ," + chr(13) + chr(10)
   cSql += "       SA2.A2_NOME    AS NOME_FORNECEDOR    ,"
   cSql += "       SA2.A2_CGC     AS CNPJ				     ,"
	cSql += "       SC7.C7_OBS	    AS OBSERVACAO          "
   cSql += "  FROM " + RetSqlName("SC7") + " SC7 "        
   cSql += "     INNER JOIN " + RetSqlName("SCR") + " SCR ON CR_FILIAL  = SC7.C7_FILIAL "
   cSql += "                          AND CR_NUM     = SC7.C7_NUM    "
   cSql += "     INNER JOIN " + RetSqlName("SAK") + " SAK ON AK_FILIAL  = SCR.CR_FILIAL "
   cSql += "                          AND AK_COD     = SCR.CR_APROV  "
   cSql += "     INNER JOIN SA2010 SA2 ON A2_COD     = SC7.C7_FORNECE"
   cSql += "                          AND A2_LOJA    = SC7.C7_LOJA   "
   cSql += " WHERE SC7.D_E_L_E_T_ = ''"
   cSql += "   AND SCR.D_E_L_E_T_ = ''"
// cSql += "   AND SC7.C7_FILIAL = '01'"
// cSql += "   AND SC7.C7_FILIAL NOT IN ('02','03','05')"

   // Filtra a Filial
   cSql += "   AND SC7.C7_FILIAL = '" + Substr(cComboBx1,01,02) + "'" + chr(13) + chr(10)

   // Filtra pelo nº do Pedido
   If !Empty(Alltrim(cPedido))
      cSql += "   AND SC7.C7_NUM = '" + Alltrim(cPedido) + "'" + chr(13) + chr(10)
   Endif

   // Filtra pelo código do fornecedor
   If !Empty(Alltrim(cFornece))
      cSql += " AND SC7.C7_FORNECE = '" + Alltrim(cFornece) + "'" + chr(13) + chr(10)
      cSql += " AND SC7.C7_LOJA    = '" + Alltrim(cLojaFor) + "'" + chr(13) + chr(10)
   Endif

   // Filtra pela data de Emissão do pedido de compra
   If !Empty(dtEmissao)
      cSql += " AND SC7.C7_EMISSAO = '" + DTOS(dtEmissao) + "'" + chr(13) + chr(10)
   Endif

   // Filtra pela data de liberação do pedido de compra
   If !Empty(dtLibera)
      cSql += " AND SCR.CR_DATALIB = '" + DTOS(dtLibera) + "'" + chr(13) + chr(10)
   Endif

   // Filtra pelo nº do contrato do pedido de compra
   If !Empty(Alltrim(cContrato))
      cSql += " AND SC7.C7_CONTRA = '" + Alltrim(cContrato) + "'" + chr(13) + chr(10)
   Endif

   // Filtra pelo Aprovador
   If !Empty(Alltrim(cAprovador))
      cSql += " AND SAK.AK_COD = '" + Alltrim(cAprovador) + "'" + chr(13) + chr(10)
   Endif

   // Filtra pelo Status do pedido de compra
   If Substr(cComboBx2,01,02) <> "00"
      cSql += " AND SCR.CR_STATUS = '" + Substr(cComboBx2,01,02) + "'" + chr(13) + chr(10)
   Endif

   // Filtra pelo Centro de Custo selecionado
   If !Empty(Alltrim(cCentro))
      cSql += " AND SC7.c7_cc = '" + Alltrim(cCentro) + "'" + chr(13) + chr(10)
   Endif

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SC7", .T., .T. )

   T_SC7->( DbGoTop() )

   WHILE !T_SC7->( EOF() )

      // Trata a legenda o pedido de compra 
      Do Case

         // Para pedidos Pendentes(VERDE), tente:
         Case T_SC7->C7_QUJE == 0 .AND. T_SC7->C7_QTDACLA == 0 .AND. Empty(T_SC7->C7_RESIDUO) .AND. Empty(T_SC7->C7_CONTRA).AND. T_SC7->C7_CONAPRO <> "B"      
              __Legenda := "2"

         // Para pedidos parcialmente atendidos(AMARELO), tente:
         Case T_SC7->C7_QUJE <> 0 .AND. T_SC7->C7_QUJE < T_SC7->C7_QUANT .AND. Empty(T_SC7->C7_RESIDUO) .AND. Empty(T_SC7->C7_CONTRA) .AND. T_SC7->C7_CONAPRO <> "B"      
              __Legenda := "4"      

         // Para pedidos atendidos(VERMELHO), tente:
         Case T_SC7->C7_QUJE >= T_SC7->C7_QUANT .AND. Empty(T_SC7->C7_RESIDUO) .AND. Empty(T_SC7->C7_CONTRA) .AND. T_SC7->C7_CONAPRO <> "B"
              __Legenda := "8"      

         // Para pedidos utilizados em Pré Documento de Entrada(LARANJA), tente:
         Case T_SC7->C7_QTDACLA >0 .AND. Empty(T_SC7->C7_RESIDUO) .AND. Empty(T_SC7->C7_CONTRA) .AND. T_SC7->C7_CONAPRO <> "B"
              __Legenda := "6"      

         // Para pedidos bloqueados(AZUL), Devolvidos(Marrom) e Reprovados( X ), tente:
         Case T_SC7->C7_ACCPROC <> "1" .AND. T_SC7->C7_CONAPRO == "B" .AND. T_SC7->C7_QUJE < T_SC7->C7_QUANT.AND. Empty(T_SC7->C7_RESIDUO)
              __Legenda := "5"      

         // Para pedidos gerados do GCT(BRANCO) ou aptos para enviar aprovação (Bola Azul), tente:
         Case !Empty(T_SC7->C7_CONTRA) .AND. Empty(T_SC7->C7_RESIDUO)
              __Legenda := "1"      

         // Para pedidos com Eliminação de Resíduo(CINZA), tente:
         Case !Empty(T_SC7->C7_RESIDUO)
              __Legenda := "9"      

         // Pedidos Cancelados/Bloqueados (X)
         Case T_SC7->C7_ACCPROC <> "1" .AND. T_SC7->C7_CONAPRO == "R" .AND. T_SC7->C7_QUJE < T_SC7->C7_QUANT --//-- CANCEL --//-- Bloqueado
              __Legenda := "X"      

         OtherWise
              __Legenda := "3"               

      EndCase

      // Para Autorização de Entrega
      // T-SC7->C7_TIPO != nTipoPed --//-- PRETO --//-- Autorizacao de Entrega ou Pedido
      // C7_QUJE==0 .And. C7_QTDACLA==0 --//-- ‘ENABLE --//-- Pendente
      // C7_QUJE<>0.And.C7_QUJEC7_QUJE>=C7_QUANT --//-- DISABLE --//-- Pedido Atendido
      
      __DtEmissao   := Substr(T_SC7->DATA_EMISSAO,07,02) + "/" + ;
                       Substr(T_SC7->DATA_EMISSAO,05,02) + "/" + ;
                       Substr(T_SC7->DATA_EMISSAO,01,04)

      __DtLiberacao := Substr(T_SC7->DATA_LIBERACAO,07,02) + "/" + ;
                       Substr(T_SC7->DATA_LIBERACAO,05,02) + "/" + ;
                       Substr(T_SC7->DATA_LIBERACAO,01,04)

      aAdd( aListaPed, { .F.                          ,; // 01
                         __Legenda                    ,; // 02
                         T_SC7->FILIAL                ,; // 03
                         T_SC7->PEDIDO                ,; // 04
                         T_SC7->ITEM                  ,; // 05 
                         T_SC7->NIVEL                 ,; // 06
                         T_SC7->COD_APROV             ,; // 07
                         T_SC7->APROVADOR_RESPONSAVEL ,; // 08
                         T_SC7->AVALIADO_POR          ,; // 09
                         T_SC7->STATUS                ,; // 10
                         __DtEmissao                  ,; // 11
                         __DtLiberacao                ,; // 12
                         T_SC7->QUANTIDADE            ,; // 13
                         T_SC7->QTD_ENTREGUE          ,; // 14
                         T_SC7->CONTRATO              ,; // 15
                         T_SC7->REV_CONTRATO          ,; // 16
                         T_SC7->CENTRO_CUSTO          ,; // 17
                         T_SC7->FORNECEDOR            ,; // 18
                         T_SC7->LOJA                  ,; // 19
                         T_SC7->NOME_FORNECEDOR       ,; // 20
                         T_SC7->CNPJ                  ,; // 21
                         T_SC7->OBSERVACAO            }) // 22

      T_SC7->( DbSkip() )

   EndDo

   If Len(aListaPed) == 0
      MsgAlert("Não existem dados a serem visualizados para esse filtro. Verifique!", "ATENÇÃO!")                   
      aAdd( aListaPed, { .F., "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })      
   Endif

   // Seta vetor para a browse
   oListaPed:SetArray( aListaPed )

   // Monta a linha a ser exibina no Browse
   oListaPed:bLine := {||{Iif(aListaPed[oListaPed:nAt,01],oOk,oNo),;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "1", oBranco  ,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "2", oVerde   ,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "3", oPink    ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "4", oAmarelo ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "5", oAzul    ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "6", oLaranja ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "7", oPreto   ,;                         
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "8", oVermelho,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "X", oCancel  ,;
                          If(Alltrim(aListaPed[oListaPed:nAt,02]) == "9", oEncerra, "")))))))))),;                         
                          aListaPed[oListaPed:nAt,03],;
                          aListaPed[oListaPed:nAt,04],;
                          aListaPed[oListaPed:nAt,05],;
                          aListaPed[oListaPed:nAt,06],;
                          aListaPed[oListaPed:nAt,07],;
                          aListaPed[oListaPed:nAt,08],;
                          aListaPed[oListaPed:nAt,09],;
                          aListaPed[oListaPed:nAt,10],;
                          aListaPed[oListaPed:nAt,11],;
                          aListaPed[oListaPed:nAt,12],;
                          aListaPed[oListaPed:nAt,13],;
                          aListaPed[oListaPed:nAt,14],;
                          aListaPed[oListaPed:nAt,15],;
                          aListaPed[oListaPed:nAt,16],;
                          aListaPed[oListaPed:nAt,17],;
                          aListaPed[oListaPed:nAt,18],;
                          aListaPed[oListaPed:nAt,19],;
                          aListaPed[oListaPed:nAt,20],;
                          aListaPed[oListaPed:nAt,21],;
                          aListaPed[oListaPed:nAt,22]}}

Return(.T.)

// Função que pesquisa contratos conforme informado no filtro
Static Function xPesq_Contratos()

   MsgRun("Aguarde! Pesquisando Contratos ... ", "Consulta Contratos",{|| xxPesq_Contratos()  })

Return(.T.)

// Função que pesquisa contratos conforme informado no filtro
Static Function xxPesq_Contratos()

   Local   cSql       := ""
   
   Private aContratos := {}
   Private oContratos 

   Private oDlgCN9

   If Select("T_CONTRATO") > 0
      T_CONTRATO->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT SC7.C7_FILIAL ,"
   cSql += "       SC7.C7_CONTRA ,"
   cSql += "       SC7.C7_FORNECE,"
   cSql += "       SC7.C7_LOJA   ,"
   cSql += "       SA2.A2_NOME    "
   cSql += "  FROM " + RetSqlName("SC7") + " SC7, "
   cSql += "       " + RetSqlName("SA2") + " SA2  "
   cSql += " WHERE SC7.C7_FILIAL  = '" + Substr(cComboBx1,01,02) + "'"
   cSql += "   AND SC7.C7_CONTRA <> ''"
   cSql += "   AND SC7.D_E_L_E_T_ = ''"

   If !Empty(Alltrim(cFornece))
      cSql += " AND SC7.C7_FORNECE = '" + Alltrim(cFornece) + "'"
      cSql += " AND SC7.C7_LOJA    = '" + Alltrim(cLojaFor) + "'"
   Endif

   cSql += "   AND SA2.A2_COD     = SC7.C7_FORNECE
   cSql += "   AND SA2.A2_LOJA    = SC7.C7_LOJA
   cSql += "   AND SA2.D_E_L_E_T_ = ''
   cSql += " GROUP BY SC7.C7_FILIAL, SC7.C7_CONTRA, SC7.C7_FORNECE, SC7.C7_LOJA  , SA2.A2_NOME
   cSql += " ORDER BY SA2.A2_NOME

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CONTRATO", .T., .T. )

   T_CONTRATO->( DbGoTop() )

   WHILE !T_CONTRATO->( eof() )

      aAdd( aContratos, { .F.                    ,; // 01
                          T_CONTRATO->C7_FILIAL  ,; // 02
	                       T_CONTRATO->C7_CONTRA  ,; // 03
	                       T_CONTRATO->C7_FORNECE ,; // 04
	                       T_CONTRATO->C7_LOJA    ,; // 05
	                       T_CONTRATO->A2_NOME    }) // 06
      
      T_CONTRATO->( DbSkip() )

   Enddo   

   If len(aContratos) == 0
      aAdd( aContratos, { .F., "", "", "", "", "" })
   Endif

   DEFINE MSDIALOG oDlgCN9 TITLE "Consulta de Contratos" FROM C(178),C(181) TO C(559),C(967) PIXEL

   @ C(003),C(005) Say "Selecione o contrato a ser considetado para o filtro" Size C(125),C(008) COLOR CLR_BLACK PIXEL OF oDlgCN9

   @ C(173),C(309) Button "Confirmar" Size C(037),C(012) PIXEL OF oDlgCN9 ACTION( FechaPesqContrato() )
   @ C(173),C(351) Button "Voltar"    Size C(037),C(012) PIXEL OF oDlgCN9 ACTION( oDlgCN9:End() )

   @ 015,005 LISTBOX oContratos FIELDS HEADER 'Mrc'                    ,; // 01
                                              'Filial'                 ,; // 02
                                              'Nº Contrato'            ,; // 03
                                              'Fornecedor'             ,; // 04
                                              'Loja'                   ,; // 05
                                              'Nomes dos Fornecedores'  ; // 06
                                PIXEL SIZE 495,200 OF oDlgCN9 ON dblClick(aContratos[oContratos:nAt,1] := !aContratos[oContratos:nAt,1],oContratos:Refresh())     
   
   // Seta vetor para a browse
   oContratos:SetArray( aContratos )

   // Monta a linha a ser exibina no Browse
   oContratos:bLine := {||{Iif(aContratos[oContratos:nAt,01],oOk,oNo),;
                               aContratos[oContratos:nAt,02],;
                               aContratos[oContratos:nAt,03],;
                               aContratos[oContratos:nAt,04],;
                               aContratos[oContratos:nAt,05],;
                               aContratos[oContratos:nAt,06]}}

   ACTIVATE MSDIALOG oDlgCN9 CENTERED 

Return(.T.)   

// Função que consiste contrato selecionado e fecha a janela
Static Function FechaPesqContrato()

   Local nContar      := 0
   Local nQuantos     := 0
   Local cSelecionado := ""

   // Verifica se hove a marcação de um contrato
   For nContar = 1 to len(aContratos)
       If aContratos[nContar,01] == .T.
          cSelecionado := aContratos[nContar,03]
          nQuantos := nQuantos + 1
       Endif
   Next nContar

   If nQuantos == 0
      MsgAlert("Não foi indicado nenhum contrato a ser considerado para pequisa. Verifique!","ATENÇÃO!")
      Return(.T.)
   Endif

   If nQuantos > 1
      MsgAlert("Permitido a indicação de um contrato apenas. Verifique!","ATENÇÃO!")
      Return(.T.)
   Endif

   cContrato := cSelecionao

   oDlgCN9:End()

Return(.T.)

// Função que re-envia o wf dos pedidos selecionados
Static Function EnviaPCWF()

   MsgRun("Aguarde! Reenviando Work Flow de Pedidos ...", "Work Flow",{|| xEnviaPCWF() })

Return(.T.)

// Função que re-envia o wf dos pedidos selecionados
Static Function xEnviaPCWF()

   Local nContar      := 0
   Local lExisteMarca := .F.
   
   // Verifica se existem pelo menos um registro marcado
   lExisteMarca := .F.
   For nContar = 1 to Len(aListaPed)
       If aListaPed[nContar,01] == .T.
          lExisteMarca := .T.
          Exit
       Endif
   Next nContar

   If lExisteMarca == .F.
      MsgAlert("Não foi indicado nenhum pedido para ser reenviado. Verfique!", "ATENÇÃO!")         
      Return(.T.)
   Endif

   For nContar = 1 to Len(aListaPed)   

       If aListaPed[nContar,01] == .T.
          // Posiciona o pedido selecionado
	    	 dbSelectArea("SC7")
		    SC7->( dbSeek( xFilial("SC7") + aListaped[nContar,04]) )
		    //Funcao que envia o e-mail de Workflow do Pedido de Compra
          U_ZENA040()
       Endif   

   Next nContar

Return(.T.)       

// Função que carrega os centros de custos cadastrados no Cadastro de Pedidos de Compra
Static Function CargaCCusto(pCentro)

   Local cSql    := ""
   Local aBrowse := {}
   Local oBrowse

   Private oDlgLog

   If Empty(Alltrim(pCentro))
      aAdd( aBrowse, { "", "Todos os Centros de Custo"})
   Endif   

   If Select("T_CUSTO") > 0
      T_CUSTO->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql += "SELECT SC7.C7_CC     ,"
   cSql += "       CTT.CTT_DESC01 "
   cSql += "  FROM " + RetSqlName("SC7") + " SC7, "
   cSql += "       " + RetSqlName("CTT") + " CTT  "
   cSql += " WHERE CTT_CUSTO      = SC7.C7_CC"
   cSql += "   AND CTT.D_E_L_E_T_ = ''"
   cSql += "   AND SC7.D_E_L_E_T_ = ''"

   If !Empty(Alltrim(pCentro))
      cSql += " AND SC7.C7_CC = '" + Alltrim(pCentro) + "'"
   Endif   

   cSql += " GROUP BY SC7.C7_CC, CTT.CTT_DESC01"
   cSql += " ORDER BY SC7.C7_CC, CTT.CTT_DESC01"

   cSql := ChangeQuery( cSql )
   DBUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CUSTO", .T., .T. )

   T_CUSTO->( DbGoTop() )

   If !Empty(Alltrim(pCentro))
      If T_CUSTO->( EOF() )
         MsgAlert("Centro de Custo informado não localizado. Verifique!","ATENÇÃO!")
         cCentro := Space(14)
         cNomeCC := Space(40)
         Return(.T.)
      Else
         cCentro := T_CUSTO->C7_CC
         cNomeCC := T_CUSTO->CTT_DESC01
         Return(.T.)
      Endif
   Else       

      WHILE !T_CUSTO->( EOF() )
         aAdd( aBrowse, { Alltrim(T_CUSTO->C7_CC), Alltrim(T_CUSTO->CTT_DESC01) })
         T_CUSTO->( DbSkip() )
      Enddo

   Endif

   // Desenha a tela para visualização
   DEFINE MSDIALOG oDlgLog TITLE "Centros de Custo Pedido de Compra" FROM C(178),C(181) TO C(548),C(703) PIXEL

   @ C(171),C(181) Button "Confirmar" Size C(037),C(012) PIXEL OF oDlgLog  ACTION(cCentro := aBrowse[oBrowse:nAt, 01], cNomeCC := IIF( Empty(Alltrim(aBrowse[oBrowse:nAt, 01])), "", aBrowse[oBrowse:nAt, 02]), oDlgLog:End() )
   @ C(171),C(219) Button "Voltar"    Size C(037),C(012) PIXEL OF oDlgLog ACTION( oDlgLog:End() )

   oBrowse := TCBrowse():New( 010 , 005, 325, 205,,{'Centro de Custo'            ,; // 01 - Código Centro de Custo
	                                                 'Descrição Centro de Custo' },; // 02 - Descrição Centro de Custo
													{20,50,50,50},oDlgLog,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
   
   // Seta vetor para a browse
   oBrowse:SetArray(aBrowse) 
    
   // Monta a linha a ser exibina no Browse ##
   oBrowse:bLine := {||{ aBrowse[oBrowse:nAt,01],;
                         aBrowse[oBrowse:nAt,02]}}

   ACTIVATE MSDIALOG oDlgLog CENTERED 

Return(.T.)      
