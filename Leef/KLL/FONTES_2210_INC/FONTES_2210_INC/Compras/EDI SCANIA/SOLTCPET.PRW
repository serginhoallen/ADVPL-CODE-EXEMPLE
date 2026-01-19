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
// Referencia: SOLTCPET.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                             ##
// Data......: 12/09/2018                                                          ##
// Objetivo..: Programa que realiza a carga da Programação de Entrega da SCANIA    ##
//             via EDI.                                                            ##
// Parâmetros: Nenhum                                                              ##
// ##################################################################################

User Function SOLTCPET()

   Local lChumba  := .T.
   Local cMemo1	  := ""
   Local oMemo1
      
   Private lAbreBtnD  := .F.   
   Private lAbreBtnS  := .F.      

   Private aUsuarios := {"Todos os Usuários"}

   Private aStatus   := {"0 - Todos os Status"           ,;
                         "1 - Importações SEM Restrições",;
                         "2 - Importações COM Restrições",;
                         "3 - Pedidos de Venda Gerados"   }

   Private aSegmento := {"0-Selecione", "1-Diário", "2-Semanal"}

   Private cComboBx1
   Private cComboBx2
   Private cComboBx3

   Private cInicial   := Ctod("01/" + Strzero(Month(Date()),2) + "/" + Strzero(Year(Date()),4))
   Private cFinal     := Date()
   Private cControle1 := Space(006)
   Private cControle2 := Space(006)
   Private cPedido1   := Space(006)
   Private cPedido2   := Space(006)

   Private oGet1
   Private oGet2
   Private oGet3
   Private oGet4
   Private oGet5
   Private oGet6

   Private oDlg

   Private aLista  := {}
   Private oLista
   
   Private aBrowse := {}
   Private oBrowse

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
                                                                                                      
   cComboBx3 := "2-Semanal"

   // #################################################################
   // Função que carrega o comboBox de usuários para a filial logada ##
   // #################################################################
   CargaUsuZIT()

   DEFINE MSDIALOG oDlg TITLE "EDI - Carga Programação de Peças/Materiais" FROM C(183),C(002) TO C(618),C(1000) PIXEL

   @ C(001),C(002) Jpeg FILE "logocliente.png" Size C(114),C(033) PIXEL NOBORDER OF oDlg
   @ C(205),C(124) Jpeg FILE "br_verde.png"    Size C(009),C(009) PIXEL NOBORDER OF oDlg
   @ C(205),C(180) Jpeg FILE "br_vermelho.png" Size C(009),C(009) PIXEL NOBORDER OF oDlg
   @ C(205),C(236) Jpeg FILE "br_azul.png"     Size C(009),C(009) PIXEL NOBORDER OF oDlg

   @ C(032),C(002) GET oMemo1 Var cMemo1 MEMO Size C(495),C(001) PIXEL OF oDlg

   @ C(039),C(005) Say "Data Inicial"                                     Size C(029),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(039),C(043) Say "Data Final"                                       Size C(026),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(039),C(082) Say "Nº Controle Interno"                              Size C(047),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(039),C(173) Say "Usuário"                                          Size C(020),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(039),C(239) Say "Nº Pedido de Venda"                               Size C(054),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(039),C(325) Say "Status"                                           Size C(021),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(049),C(082) Say "De"                                               Size C(008),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(049),C(127) Say "Até"                                              Size C(009),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(049),C(239) Say "De"                                               Size C(008),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(049),C(280) Say "Até"                                              Size C(009),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(034),C(420) Say "Segmento"                                         Size C(026),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(205),C(135) Say "Sem Restrições"                                   Size C(038),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(205),C(191) Say "Com Restrições"                                   Size C(042),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(205),C(247) Say "Pedidos de Venda Gerados"                         Size C(060),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   
   @ C(048),C(005) MsGet    oGet1     Var   cInicial   Size C(035),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(048),C(043) MsGet    oGet2     Var   cFinal     Size C(035),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(048),C(092) MsGet    oGet3     Var   cControle1 Size C(031),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(048),C(138) MsGet    oGet4     Var   cControle2 Size C(031),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(048),C(173) ComboBox cComboBx1 Items aUsuarios  Size C(061),C(010)                              PIXEL OF oDlg
   @ C(048),C(248) MsGet    oGet5     Var   cPedido1   Size C(028),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(048),C(291) MsGet    oGet6     Var   cPedido2   Size C(028),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
   @ C(048),C(325) ComboBox cComboBx2 Items aStatus    Size C(092),C(010)                              PIXEL OF oDlg
   @ C(048),C(420) ComboBox cComboBx3 Items aSegmento  Size C(037),C(010)                              PIXEL OF oDlg When lChumba

   @ C(046),C(461) Button "Pesquisar"      Size C(037),C(012) PIXEL OF oDlg ACTION( PsqdadosEDI() )
   @ C(203),C(005) Button "Importar"       Size C(037),C(012) PIXEL OF oDlg ACTION( ImportaProgramacao() )
   @ C(203),C(043) Button "Visualizar"     Size C(037),C(012) PIXEL OF oDlg ACTION( PsqSegmento() ) When lAbreBtnS
   @ C(203),C(461) Button "Voltar"         Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

   aAdd( aLista, { "1", "", "", "", "", "", "" })
   aAdd( aBrowse, { "", "", "", "", "", "", "", "", "", "", "", "" })

   // #########################
   // Desenha o array aLista ##
   // #########################  && 110
   oLista := TCBrowse():New( 078 , 005, 630, 176,,{'Leg'          ,;
                                                   'Filial'       ,;
                                                   'Cnt.Interno'  ,;
                                                   'Data'         ,;
                                                   'Hora'         ,;
                                                   'Usuário'      ,;
                                                   'Arquivo Importado'},{20,50,50,50},oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
   oLista:SetArray(aLista) 

   oLista:bLine := {||{ If(aLista[oLista:nAt,01] == "1", oBranco   ,;
                        If(aLista[oLista:nAt,01] == "2", oVerde    ,;
                        If(aLista[oLista:nAt,01] == "3", oPink     ,;                         
                        If(aLista[oLista:nAt,01] == "4", oAmarelo  ,;                         
                        If(aLista[oLista:nAt,01] == "5", oAzul     ,;                         
                        If(aLista[oLista:nAt,01] == "6", oLaranja  ,;                         
                        If(aLista[oLista:nAt,01] == "7", oPreto    ,;                         
                        If(aLista[oLista:nAt,01] == "8", oVermelho ,;
                        If(aLista[oLista:nAt,01] == "9", oEncerra, ""))))))))),;                         
                           aLista[oLista:nAt,02] ,;
                           aLista[oLista:nAt,03] ,;
                           aLista[oLista:nAt,04] ,;
                           aLista[oLista:nAt,05] ,;
                           aLista[oLista:nAt,06] ,;
                           aLista[oLista:nAt,07] }}

   ACTIVATE MSDIALOG oDlg CENTERED 

Return(.T.)


// ###############################################
// Função que abre as opções do segmento Diário ##
// ###############################################
// Static Function SegmentoD()

//    Local cMemo1	 := ""
//    Local oMemo1

//    Private oDlgSD
   
//    DEFINE MSDIALOG oDlgD TITLE "Prog. Peças/Materiais - DIÁRIO" FROM C(178),C(181) TO C(579),C(413) PIXEL

//    @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(110),C(026) PIXEL OF oDlgD

//    @ C(032),C(002) GET oMemo1 Var cMemo1 MEMO Size C(110),C(001) PIXEL OF oDlgD

//    @ C(036),C(005) Button "ITP - Inicial Mensagem"              Size C(107),C(015) PIXEL OF oDlgD ACTION( PsqDiario(1) ) When lAbreBtnD
//    @ C(052),C(005) Button "PD1 - Prog. Peças/Materiais"         Size C(107),C(015) PIXEL OF oDlgD ACTION( PsqDiario(2) ) When lAbreBtnD
//    @ C(068),C(005) Button "EP1 - Especificação Programação"     Size C(107),C(015) PIXEL OF oDlgD ACTION( PsqDiario(3) ) When lAbreBtnD
//    @ C(084),C(005) Button "PD2 - Cronograma Entrega/Embarque"   Size C(107),C(015) PIXEL OF oDlgD ACTION( PsqDiario(4) ) When lAbreBtnD
//    @ C(100),C(005) Button "PD3 - Especificação p/Entrega Peças" Size C(107),C(015) PIXEL OF oDlgD ACTION( PsqDiario(5) ) When lAbreBtnD
//    @ C(116),C(005) Button "PD4 - Compisição Peças/Materiais"    Size C(107),C(015) PIXEL OF oDlgD ACTION( PsqDiario(6) ) When lAbreBtnD
//    @ C(132),C(005) Button "PD5 - Dados Chamada Kanban"          Size C(107),C(015) PIXEL OF oDlgD ACTION( PsqDiario(7) ) When lAbreBtnD
//    @ C(148),C(005) Button "TE1 - Texto Livre"                   Size C(107),C(015) PIXEL OF oDlgD ACTION( PsqDiario(8) ) When lAbreBtnD
//    @ C(164),C(005) Button "FTP - Final Mensagem"                Size C(107),C(015) PIXEL OF oDlgD ACTION( PsqDiario(9) ) When lAbreBtnD
//    @ C(179),C(005) Button "Voltar"                              Size C(107),C(015) PIXEL OF oDlgD ACTION( oDlgD:End() )

//    ACTIVATE MSDIALOG oDlgD CENTERED 

// Return(.T.)

// // ################################################
// // Função que abre as opções do segmento Semanal ##
// // ################################################
// Static Function SegmentoS()

//    Local cMemo1	 := ""
//    Local oMemo1

//    Private oDlgS

//    DEFINE MSDIALOG oDlgS TITLE "Prog. Peças/Materiais - SEMANAL" FROM C(178),C(181) TO C(547),C(413) PIXEL

//    @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(110),C(026) PIXEL OF oDlgS

//    @ C(032),C(002) GET oMemo1 Var cMemo1 MEMO Size C(101),C(001) PIXEL OF oDlgS

//    @ C(036),C(005) Button "ITP - Inicial Mensagem"   Size C(107),C(015) PIXEL OF oDlgS ACTION( PsqSegmento(1) ) When lAbreBtnS
//    @ C(052),C(005) Button "PE1 - Dados do Item"      Size C(107),C(015) PIXEL OF oDlgS ACTION( PsqSegmento(2) ) When lAbreBtnS
//    @ C(068),C(005) Button "PE2 - Inform.Entrega"     Size C(107),C(015) PIXEL OF oDlgS ACTION( PsqSegmento(3) ) When lAbreBtnS
//    @ C(084),C(005) Button "PE3 - Cronograma Entrega" Size C(107),C(015) PIXEL OF oDlgS ACTION( PsqSegmento(4) ) When lAbreBtnS
//    @ C(100),C(005) Button "PE4 - Dados Embalagem"    Size C(107),C(015) PIXEL OF oDlgS ACTION( PsqSegmento(5) ) When lAbreBtnS
//    @ C(116),C(005) Button "PE5 - Comp.Prog.Entrega"  Size C(107),C(015) PIXEL OF oDlgS ACTION( PsqSegmento(6) ) When lAbreBtnS
//    @ C(132),C(005) Button "TE1 - Texto Livre"        Size C(107),C(015) PIXEL OF oDlgS ACTION( PsqSegmento(7) ) When lAbreBtnS
//    @ C(148),C(005) Button "FTP - Final Mensagem"     Size C(107),C(015) PIXEL OF oDlgS ACTION( PsqSegmento(8) ) When lAbreBtnS
//    @ C(164),C(005) Button "Voltar "                  Size C(107),C(015) PIXEL OF oDlgS ACTION( FechaTelaS() )

//    ACTIVATE MSDIALOG oDlgS CENTERED 

// Return(.T.)

// #################################################################
// Função que carrega o comboBox de usuários para a filial logada ##
// #################################################################
Static Function FechaTelaS()

   oDlgS:End()
   PsqdadosEDI()

Return(.T.)
   
// #################################################################
// Função que carrega o comboBox de usuários para a filial logada ##
// #################################################################
Static Function CargaUsuZIT()

   Local cSql := ""

   If Select("T_USUARIOS") > 0
      T_USUARIOS->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT ZIT_USUA"
   cSql += "  FROM " + RetSqlName("ZIT")
   cSql += " WHERE ZIT_FILIAL = '" + Alltrim(cFilAnt) + "'"
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql += " GROUP BY ZIT_USUA"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_USUARIOS", .T., .T. )

   T_USUARIOS->( DbGoTop() )
   
   WHILE !T_USUARIOS->( EOF() )
      aAdd( aUsuarios, T_USUARIOS->ZIT_USUA )
      T_USUARIOS->( DbSkip() )
   ENDDO
   
Return(.T.)      

// #####################################################
// Função que realiza a pesquisa para popular o grids ##
// #####################################################
Static Function PsqdadosEDI()

   MsgRun("Aguarde! Pesquisando registros para visualização ...", "Programação Peças/Materiais",{|| xPsqdadosEDI() })

Return(.T.)

// #####################################################
// Função que realiza a pesquisa para popular o grids ##
// #####################################################
Static Function xPsqdadosEDI()

   Local cSql       := ""
   Local lAtuStatus := .F.
   Local kLegenda   := "0"
   Local nCheca

   If cInicial == cTod("  /  /    ")
      MsgAlert("Atenção!"                                  + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Data inicial para pesquisa não informada." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif      

   If cFinal == cTod("  /  /    ")
      MsgAlert("Atenção!"                                + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Data final para pesquisa não informada." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif      

   If Substr(cComboBx3,01,01) == "0"
      MsgAlert("Atenção!"                                           + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Tipo de segmento a ser pesquisado não selecionado." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif      

   aLista := {}

   If Select("T_CONSULTA") > 0
      T_CONSULTA->( dbCloseArea() )
   EndIf

   cSql := "SELECT ZIT_FILIAL,"
   cSql += "       ZIT_CODI	 ,"
   cSql += "       ZIT_DATA	 ,"
   cSql += "       ZIT_HORA	 ,"
   cSql += "       ZIT_USUA	 ,"
   cSql += "	   ZIT_ARQU  ,"
   cSql += "       ZIT_STAT   "
   cSql += "  FROM " + RetSqlName("ZIT")
   cSql += " WHERE ZIT_FILIAL = '" + Alltrim(cFilAnt) + "'"
   cSql += "   AND ZIT_DATA  >= '" + Dtos(cInicial)   + "'"
   cSql += "   AND ZIT_DATA  <= '" + Dtos(cFinal)     + "'"
   cSql += "   AND D_E_L_E_T_ = ''"
                   
   If Upper(Alltrim(cComboBx1)) == "TODOS OS USUÁRIOS"
   Else
      cSql += " AND LTRIM(UPPER(ZIT_USUA)) = '" + Upper(Alltrim(cComboBx1)) + "'"
   Endif

   If Empty(Alltrim(cControle1) + Alltrim(cControle2))
   Else
      cSql += " AND ZIT_CODI >= '" + Alltrim(cControle1) + "'"
      cSql += " AND ZIT_CODI <= '" + Alltrim(cControle2) + "'"
   Endif

   If Substr(cCombobx2,01,01) == "0"
   Else
      Do Case
         Case Substr(cCOmboBx2,01,01) == "1"
              cSql += " AND ZIT_STAT = '02'"
         Case Substr(cCOmboBx2,01,01) == "2"
              cSql += " AND ZIT_STAT = '08'"
         Case Substr(cCOmboBx2,01,01) == "3"
              cSql += " AND ZIT_STAT = '05'"
      EndCase            
   Endif

   If Substr(cCombobx3,01,01) == "0"
   Else
      If Substr(cCombobx3,01,01) == "1"
         cSql += " AND ZIT_TIPO = 'D'"
      Else
         cSql += " AND ZIT_TIPO = 'S'"
      Endif
   Endif

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CONSULTA", .T., .T. )
   TcSetField( "T_CONSULTA", "ZIT_DATA" ,"D", 8, 0 )   

   T_CONSULTA->( DbGoTop() )
   
   WHILE !T_CONSULTA->( EOF() )

      kLegenda := "0"
      
      Do Case
         Case T_CONSULTA->ZIT_STAT == "02" && Verde    - Sem Restrição
              kLegenda := "2"
         Case T_CONSULTA->ZIT_STAT == "08" && Vermelho - Com Restrição
              kLegenda := "8"
         Case T_CONSULTA->ZIT_STAT == "05" && Azul     - Pedidos de Venda Gerados
              kLegenda := "5"
      EndCase                              

      aAdd( aLista, { kLegenda              ,;
                      T_CONSULTA->ZIT_FILIAL,;
                      T_CONSULTA->ZIT_CODI  ,;
                      Dtoc(T_CONSULTA->ZIT_DATA),;
                      T_CONSULTA->ZIT_HORA  ,;
                      T_CONSULTA->ZIT_USUA  ,;
                      T_CONSULTA->ZIT_ARQU})
                      
      T_CONSULTA->( DbSkip() )
      
   ENDDO
   
   If len(aLista) == 0
      lAtuStatus := .F.      
      lAbreBtnD  := .F.
      lAbreBtnS  := .F.      
      aAdd( aLista, { "1", "", "", "", "", "", "" })
      MsgAlert("Não existem dados a serem visualizados para estes parâmetros.")
   Else
      lAtuStatus := .T.
      If SUBSTR(cCombobx3,01,01) == "1"
         lAbreBtnD := .T.   
         lAbreBtnS := .F.
      Else
         lAbreBtnD := .F.   
         lAbreBtnS := .T.
      Endif         
   Endif
      
   oLista:SetArray(aLista) 

   oLista:bLine := {||{ If(aLista[oLista:nAt,01] == "1", oBranco   ,;
                        If(aLista[oLista:nAt,01] == "2", oVerde    ,;
                        If(aLista[oLista:nAt,01] == "3", oPink     ,;                         
                        If(aLista[oLista:nAt,01] == "4", oAmarelo  ,;                         
                        If(aLista[oLista:nAt,01] == "5", oAzul     ,;                         
                        If(aLista[oLista:nAt,01] == "6", oLaranja  ,;                         
                        If(aLista[oLista:nAt,01] == "7", oPreto    ,;                         
                        If(aLista[oLista:nAt,01] == "8", oVermelho ,;
                        If(aLista[oLista:nAt,01] == "9", oEncerra, ""))))))))),;                         
                           aLista[oLista:nAt,02] ,;
                           aLista[oLista:nAt,03] ,;
                           aLista[oLista:nAt,04] ,;
                           aLista[oLista:nAt,05] ,;
                           aLista[oLista:nAt,06] ,;
                           aLista[oLista:nAt,07] }}

   // ################################################################################################################
   // Atualiza os status dos registros pesquisados. Isso se faz necessário pois pode haver alterações nos registros ##
   // ################################################################################################################
   If lAtuStatus := .T.  
      
      For nCheca = 1 to Len(aLista)

          GStatusZITZ1P(aLista[nCheca,03])
          
          // ###################################################################
          // Pesquisa novamente o Status do registro para atualização em tela ##
          // ###################################################################
          DbSelectArea("ZIT")
          DbSetorder(1)
          If DbSeek(cFilAnt + aLista[nCheca,03])
             aLista[nCheca,01] := Alltrim(STR(INT(VAL(ZIT->ZIT_STAT)))) 
          Endif
      
          // ##########################################################
          // Verifica se o registro já possui pedido de venda gerado ##
          // ########################################################## 
          If Select("T_VEPEDIDO") > 0
             T_VEPEDIDO->( dbCloseArea() )
          EndIf

         cSql := "SELECT Z1P_FILIAL,"
         cSql += "       Z1P_CODI  ,"
		   cSql += "       Z1P_CLIE  ,"
		   cSql += "       Z1P_LOJA  ,"
		   cSql += "       Z1P_STAT  ,"
		   cSql += "       Z1P_PVEN   "
         cSql += "  FROM " + RetSqlName("Z1P") 
         cSql += " WHERE Z1P_FILIAL = '" + Alltrim(aLista[nCheca,02]) + "'" 
	      cSql += "   AND Z1P_CODI   = '" + Alltrim(aLista[nCheca,03]) + "'"
	      cSql += "   AND D_E_L_E_T_ = ''" 

          cSql := ChangeQuery( cSql )
          dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_VEPEDIDO", .T., .T. )

          T_VEPEDIDO->( DbGoTop() )
          
          lSimPedido := 0
          lNaoPedido := 0
          lTotPedido := 0
          
          WHILE !T_VEPEDIDO->( EOF() )

             lTotPedido := lTotPedido + 1
             
             If Empty(Alltrim(T_VEPEDIDO->Z1P_PVEN))
                lNaoPedido := lNaoPedido + 1
             Else
                lSimPedido := lSimPedido + 1
             Endif
             
             T_VEPEDIDO->( DbSkip() )
             
          ENDDO
          
          If lSimPedido == lTotPedido
             aLista[nCheca,01] := "5"
          Endif
             
      Next nCheca
      
      oLista:SetArray(aLista) 

      oLista:bLine := {||{ If(aLista[oLista:nAt,01] == "1", oBranco   ,;
                           If(aLista[oLista:nAt,01] == "2", oVerde    ,;
                           If(aLista[oLista:nAt,01] == "3", oPink     ,;                         
                           If(aLista[oLista:nAt,01] == "4", oAmarelo  ,;                         
                           If(aLista[oLista:nAt,01] == "5", oAzul     ,;                         
                           If(aLista[oLista:nAt,01] == "6", oLaranja  ,;                         
                           If(aLista[oLista:nAt,01] == "7", oPreto    ,;                         
                           If(aLista[oLista:nAt,01] == "8", oVermelho ,;
                           If(aLista[oLista:nAt,01] == "9", oEncerra, ""))))))))),;                         
                              aLista[oLista:nAt,02] ,;
                              aLista[oLista:nAt,03] ,;
                              aLista[oLista:nAt,04] ,;
                              aLista[oLista:nAt,05] ,;
                              aLista[oLista:nAt,06] ,;
                              aLista[oLista:nAt,07] }}
   Endif       

Return(.T.)                               

// ##############################################
// Função que pesquisa os segemento importados ##
// ##############################################
Static Function PsqSegmento()

   Local cSql      := ""
   Local lchumba   := .T.
   Local cSegmento := Space(250)
   Local cMemo1	   := ""
   Local oGet1
   Local oMemo1

   Private aProdutos    := {}
   Private oProdutos
   
   Private oDlgDD
                                                                           
   // #####################################################################
   // Envia para o processo que verifica os status antes da visualização ##
   // #####################################################################
   GStatusZITZ1P(aLista[oLista:nAt,03])
                             
   // #######################
   // Limpa o grid aBrowse ##
   // #######################
   aBrowse := {}

   cSegmento := "Controle: " + Alltrim(aLista[oLista:nAt,03]) + "   " + ;
                "Data: "     + aLista[oLista:nAt,04]          + "   " + ;   
                "Hora: "     + aLista[oLista:nAt,05]          + "   " + ;
                "Usuário: "  + Alltrim(aLista[oLista:nAt,06]) + "   " + ;
                "Arquivo: "  + Alltrim(aLista[oLista:nAt,07])
           
   If Select("T_SEGMENTO") > 0
      T_SEGMENTO->( dbCloseArea() )
   EndIf

   cSql := "SELECT Z1P_FILIAL,"	
   cSql += "       Z1P_DATA	 ,"
   cSql += "       Z1P_HORA	 ,"
   cSql += "       Z1P_USUA	 ,"
   cSql += "       Z1P_CODI	 ,"
   cSql += "       Z1P_PVEN  ,"
   cSql += "       Z1P_TREG	 ,"
   cSql += "       Z1P_CFAB	 ,"
   cSql += "       Z1P_IPRO	 ,"
   cSql += "       Z1P_DPRO	 ,"
   cSql += "       Z1P_IPAN	 ,"
   cSql += "       Z1P_DPAN	 ,"
   cSql += "       Z1P_CITE	 ,"
   cSql += "       Z1P_CFOR	 ,"
   cSql += "       Z1P_PCOM	 ,"
   cSql += "       Z1P_CLOC	 ,"
   cSql += "       Z1P_CONT	 ,"
   cSql += "       Z1P_UNID	 ,"
   cSql += "       Z1P_DECI	 ,"
   cSql += "       Z1P_TFOR	 ,"
   cSql += "       Z1P_CLIE	 ,"
   cSql += "       Z1P_LOJA  ,"
   cSql += "       Z1P_STAT  ,"
   cSql += "       Z1P_TEXT   " 
   cSql += "  FROM " + RetSqlName("Z1P")
   cSql += " WHERE Z1P_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
   cSql += "   AND Z1P_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
   cSql += "   AND D_E_L_E_T_ = ''"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

   T_SEGMENTO->( DbGoTop() )
           
   WHILE !T_SEGMENTO->( EOF() )
           
      Do Case
         Case T_SEGMENTO->Z1P_STAT == "02"
              klegenda := "2"
         Case T_SEGMENTO->Z1P_STAT == "08"
              klegenda := "8"
         Case T_SEGMENTO->Z1P_STAT == "07"
              klegenda := "7"
         Case T_SEGMENTO->Z1P_STAT == "05"
              klegenda := "5"
         oTherwise
              kLegenda := "9"               
      EndCase
              
      aAdd( aBrowse, { kLegenda              ,; // 01
                       T_SEGMENTO->Z1P_CODI  ,; // 02
                       T_SEGMENTO->Z1P_TREG  ,; // 03
                       T_SEGMENTO->Z1P_PVEN  ,; // 04 
  	                   T_SEGMENTO->Z1P_CFAB  ,; // 05
  	                   T_SEGMENTO->Z1P_IPRO  ,; // 06
                       Substr(T_SEGMENTO->Z1P_DPRO,01,02) + "/" + Substr(T_SEGMENTO->Z1P_DPRO,03,02) + "/" + Strzero((2000 + INT(VAL(Substr(T_SEGMENTO->Z1P_DPRO,05,02)))),4) ,; // 07
  	                   T_SEGMENTO->Z1P_IPAN  ,; // 08
  	                   T_SEGMENTO->Z1P_DPAN  ,; // 09
  	                   T_SEGMENTO->Z1P_CITE  ,; // 10
  	                   T_SEGMENTO->Z1P_CFOR  ,; // 11
  	                   T_SEGMENTO->Z1P_PCOM  ,; // 12
  	                   T_SEGMENTO->Z1P_CLOC  ,; // 13
  	                   T_SEGMENTO->Z1P_CONT  ,; // 14
  	                   T_SEGMENTO->Z1P_UNID  ,; // 15
  	                   T_SEGMENTO->Z1P_DECI  ,; // 16
  	                   T_SEGMENTO->Z1P_TFOR  ,; // 17
  	                   T_SEGMENTO->Z1P_CLIE  ,; // 18
  	                   T_SEGMENTO->Z1P_LOJA  ,; // 19
  	                   T_SEGMENTO->Z1P_TEXT  }) // 20

      T_SEGMENTO->( DbSkip() )
              
   ENDDO   
           
   If Len(aBrowse) == 0
      aAdd( aBrowse, { "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
   Endif

   DEFINE MSDIALOG oDlgDD TITLE "EDI - Carga Programação de Peças/Materiais" FROM C(183),C(002) TO C(618),C(1000) PIXEL

   @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(150),C(026)  PIXEL OF oDlgDD

   @ C(032),C(002) GET oMemo1 Var cMemo1 MEMO Size C(495),C(001) PIXEL OF oDlgDD

   @ C(036),C(005) MsGet oGet1 Var cSegmento  Size C(495),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgDD When lChumba

   @ C(049),C(005) Button "ITP-Inicial Mensagem"   Size C(060),C(012) PIXEL OF oDlgDD ACTION( PSegmento(1) ) When lAbreBtnS
   @ C(049),C(069) Button "PE2-Inform.Entrega"     Size C(060),C(012) PIXEL OF oDlgDD ACTION( PSegmento(3) ) When lAbreBtnS
   @ C(049),C(133) Button "PE3-Cronograma Entrega" Size C(060),C(012) PIXEL OF oDlgDD ACTION( PSegmento(4) ) When lAbreBtnS
   @ C(049),C(197) Button "PE4-Dados Embalagem"    Size C(060),C(012) PIXEL OF oDlgDD ACTION( PSegmento(5) ) When lAbreBtnS
   @ C(049),C(261) Button "PE5-Comp.Prog.Entrega"  Size C(060),C(012) PIXEL OF oDlgDD ACTION( PSegmento(6) ) When lAbreBtnS
   @ C(049),C(325) Button "TE1-Texto Livre"        Size C(060),C(012) PIXEL OF oDlgDD ACTION( PSegmento(7) ) When lAbreBtnS
   @ C(049),C(389) Button "FTP-Final Mensagem"     Size C(060),C(012) PIXEL OF oDlgDD ACTION( PSegmento(8) ) When lAbreBtnS

   @ C(201),C(344) Button "Legendas"               Size C(037),C(012) PIXEL OF oDlgDD ACTION( xxLegendas() )
   @ C(201),C(383) Button "Restrições"             Size C(037),C(012) PIXEL OF oDlgDD ACTION( xxRestricoes() )
   @ C(201),C(422) Button "Ped.Venda"              Size C(037),C(012) PIXEL OF oDlgDD ACTION( xAbrePVSF() )
 
   If aLista[oLista:nAt,01] == "8"
                                                                                   
      // ##########################################################################
      // Pesquisa dados para chamada da função de vínculo de produtos x clientes ##
      // ##########################################################################
      If Select("T_CLIENTES") > 0
         T_CLIENTES->( dbCloseArea() )
      EndIf

      cSql := ""
      cSql := "SELECT ZIT.ZIT_FILIAL,       "
      cSql += "       ZIT.ZIT_CODI  ,       "
      cSql += "       Z1P.Z1P_CLIE  ,       "
	  cSql += "       Z1P.Z1P_LOJA  ,       "
	  cSql += "       SA1.A1_NOME           "
      cSql += "  FROM " + RetSqlName("ZIT") + " ZIT, "
      cSql += "       " + RetSqlName("Z1P") + " Z1P, "
	  cSql += "       " + RetSqlName("SA1") + " SA1  "
      cSql += " WHERE ZIT.ZIT_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
      cSql += "   AND ZIT.ZIT_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
      cSql += "   AND ZIT.D_E_L_E_T_ = ''"
      cSql += "   AND Z1P.Z1P_FILIAL = ZIT.ZIT_FILIAL"
      cSql += "   AND Z1P.Z1P_CODI   = ZIT.ZIT_CODI  "
      cSql += "   AND Z1P.D_E_L_E_T_ = ''            "
      cSql += "   AND SA1.A1_COD     = Z1P.Z1P_CLIE  "
      cSql += "   AND SA1.A1_LOJA    = Z1P.Z1P_LOJA  "
      cSql += "   AND SA1.D_E_L_E_T_ = ''            "

      cSql := ChangeQuery( cSql )
      dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CLIENTES", .T., .T. )

      IF T_CLIENTES->( EOF() )
         __Controle := ""
         __Cliente  := ""
         __Loja     := ""
         __Nome     := ""
      Else   
         __Controle := T_CLIENTES->ZIT_CODI
         __Cliente  := T_CLIENTES->Z1P_CLIE
         __Loja     := T_CLIENTES->Z1P_LOJA
         __Nome     := __Cliente + "." + __Loja + " - " + Alltrim(T_CLIENTES->A1_NOME)
      Endif   

      @ C(201),C(005) Button "Vincular Produto"            Size C(052),C(012) PIXEL OF oDlgDD ACTION( RealizaVinculo(__Controle, __Nome, 0) )
      
   Endif

   If aLista[oLista:nAt,01] == "2"
      @ C(201),C(005) Button "Gerar Pedidos de Venda" Size C(071),C(012) PIXEL OF oDlgDD ACTION( IncluiPVendas() )
   Endif   

   If Substr(cComboBx3,01,01) == "1"
      @ C(201),C(461) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgDD ACTION( oDlgDD:End() )
   Else   
      @ C(201),C(461) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgDD ACTION( FechaSegmentos(aLista[oLista:nAt,03]) )
   Endif   
              
   oBrowse := TCBrowse():New( 080 , 005, 631, 173,,{"Leg"                      ,; // 01
                                                    "Código Interno"           ,; // 02
                                                    "Ident.Tipo Seg."          ,; // 03
                                                    "Nº Pedido Venda"          ,; // 04
                                                    "Código Fábrica Entrega"   ,; // 05
                                                    "Ident.Programa Atual"     ,; // 06
                                                    "Data Programa Atual"      ,; // 07
                                                    "Ident. Programa Anterior" ,; // 08
                                                    "Data Programa Anterior"   ,; // 09
                                                    "Código do Item"           ,; // 10
                                                    "Código Item do Fornecedor",; // 11
                                                    "Nº Pedido de Compra"      ,; // 12
                                                    "Código Local Entrega"     ,; // 13
                                                    "Contato do Cliente"       ,; // 14
                                                    "Código Unidade Medida"    ,; // 15
                                                    "Qtd Casas Decimais"       ,; // 16
                                                    "Código Tipo Fornecedor"   ,; // 17
                                                    "Cliente"                  ,; // 18
                                                    "Loja"                     ,; // 19
                                                    "Restições"                ,},{20,50,50,50},oDlgDD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

   oBrowse:SetArray(aBrowse) 

   oBrowse:bLine := {||{ If(aBrowse[oBrowse:nAt,01] == "1", oBranco   ,;
                         If(aBrowse[oBrowse:nAt,01] == "2", oVerde    ,;
                         If(aBrowse[oBrowse:nAt,01] == "3", oPink     ,;                         
                         If(aBrowse[oBrowse:nAt,01] == "4", oAmarelo  ,;                         
                         If(aBrowse[oBrowse:nAt,01] == "5", oAzul     ,;                         
                         If(aBrowse[oBrowse:nAt,01] == "6", oLaranja  ,;                         
                         If(aBrowse[oBrowse:nAt,01] == "7", oPreto    ,;                         
                         If(aBrowse[oBrowse:nAt,01] == "8", oVermelho ,;
                         If(aBrowse[oBrowse:nAt,01] == "9", oEncerra, ""))))))))),;                         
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

   ACTIVATE MSDIALOG oDlgDD CENTERED 

Return(.T.)

// #################################################
// Função que abre o pedido de venda para análise ##
// #################################################
Static Function xAbrePVSF()

   MsgRun("Aguarde! Abrindo Pedido de Venda ...", "Pedido de Venda",{|| xxAbrePVSF() })

Return(.T.)

// #################################################
// Função que abre o pedido de venda para análise ##
// #################################################
Static Function xxAbrePVSF()

   Private Inclui
   
   If Empty(Alltrim(aBrowse[oBrowse:nAt,04]))
      MsgAlert("Atenção!"                                                 + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Pedido de Venda ainda não foi gerado para este registro." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif   

   DbSelectArea("SC5")
   DbSetorder(1)
   If DbSeek(cFilAnt + aBrowse[oBrowse:nAt,04])
  	  MatA410(Nil, Nil, Nil, Nil, "A410Visual")
   Endif

Return(.T.)

// ##############################################
// Função que pesquisa os segemento importados ##
// ##############################################
Static Function PSegmento(kTipo) 

   Local cSql      := ""
   Local lchumba   := .T.
   Local cSegmento := Space(250)
   Local cMemo1	   := ""
   Local oGet1
   Local oMemo1
   Local nBaixo

   Private aProdutos    := {}
   Private oProdutos
   
   Private axBrowse := {}
   Private oxBrowse
   
   Private oDlgD

   axBrowse := {}

   Do Case

      // #########################
      // ZIT - Segmento Inicial ##
      // #########################
      Case kTipo == 1

           cSegmento := "ITP - Segmento Inicial da Mensagem"

           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT ZIT_FILIAL,"	
           cSql += "       ZIT_CODI	 ,"
	       cSql += "       ZIT_DATA	 ,"
	       cSql += "       ZIT_HORA	 ,"
	       cSql += "       ZIT_USUA	 ,"
	       cSql += "       ZIT_TREG	 ,"
	       cSql += "       ZIT_PROC	 ,"
	       cSql += "       ZIT_VERS	 ,"
	       cSql += "       ZIT_CONT	 ,"
	       cSql += "       ZIT_GMOV	 ,"
	       cSql += "       ZIT_TCOM	 ,"
	       cSql += "       ZIT_CREC	 ,"
	       cSql += "       ZIT_ITRA	 ,"
	       cSql += "       ZIT_IREC	 ,"
	       cSql += "       ZIT_NTRA	 ,"
	       cSql += "       ZIT_NREC	 ,"
	       cSql += "       ZIT_ESPA	 ,"
	       cSql += "       ZIT_ARQU   "
	       cSql += "  FROM " + RetSqlName("ZIT")
	       cSql += " WHERE ZIT_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
	       cSql += "   AND ZIT_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
	       cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( axBrowse, { T_SEGMENTO->ZIT_CODI  ,; // 01
	                            T_SEGMENTO->ZIT_TREG  ,; // 02
	                            T_SEGMENTO->ZIT_PROC  ,; // 03
	                            T_SEGMENTO->ZIT_VERS  ,; // 04
	                            T_SEGMENTO->ZIT_CONT  ,; // 05
	                            T_SEGMENTO->ZIT_GMOV  ,; // 06
	                            T_SEGMENTO->ZIT_TCOM  ,; // 07
	                            T_SEGMENTO->ZIT_CREC  ,; // 08
	                            T_SEGMENTO->ZIT_ITRA  ,; // 09
	                            T_SEGMENTO->ZIT_IREC  ,; // 10
	                            T_SEGMENTO->ZIT_NTRA  ,; // 11
	                            T_SEGMENTO->ZIT_NREC  }) // 12

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(axBrowse) == 0
              aAdd( axBrowse, { "", "", "", "", "", "", "", "", "", "", "", "" })
           Endif

      // #######################################
      // PE1 - SEGMENTO PE1v0 - DADOS DO ITEM ##
      // #######################################
      Case kTipo == 2

           cSegmento := "PE1 - SEGMENTO PE1v0 - DADOS DO ITEM"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT Z1P_FILIAL,"	
           cSql += "       Z1P_DATA	 ,"
           cSql += "       Z1P_HORA	 ,"
           cSql += "       Z1P_USUA	 ,"
           cSql += "       Z1P_CODI	 ,"
           cSql += "       Z1P_PVEN  ,"
           cSql += "       Z1P_TREG	 ,"
           cSql += "       Z1P_CFAB	 ,"
           cSql += "       Z1P_IPRO	 ,"
           cSql += "       Z1P_DPRO	 ,"
           cSql += "       Z1P_IPAN	 ,"
           cSql += "       Z1P_DPAN	 ,"
           cSql += "       Z1P_CITE	 ,"
           cSql += "       Z1P_CFOR	 ,"
           cSql += "       Z1P_PCOM	 ,"
           cSql += "       Z1P_CLOC	 ,"
           cSql += "       Z1P_CONT	 ,"
           cSql += "       Z1P_UNID	 ,"
           cSql += "       Z1P_DECI	 ,"
           cSql += "       Z1P_TFOR	 ,"
           cSql += "       Z1P_CLIE	 ,"
           cSql += "       Z1P_LOJA  ,"
           cSql += "       Z1P_STAT   " 
	       cSql += "  FROM " + RetSqlName("Z1P")
	       cSql += " WHERE Z1P_FILIAL = '" + Alltrim(aLista[oLista:nAt,02])   + "'"
	       cSql += "   AND Z1P_CODI   = '" + Alltrim(aLista[oLista:nAt,03])   + "'"
          // cSql += "   AND Z1P_PROD   = '" + Alltrim(aBrowse[oBrowse:nAt,10]) + "'"
	       cSql += "   AND D_E_L_E_T_ = ''"


           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              Do Case
                 Case T_SEGMENTO->Z1P_STAT == "02"
                      klegenda := "2"
                 Case T_SEGMENTO->Z1P_STAT == "08"
                      klegenda := "8"
                 Case T_SEGMENTO->Z1P_STAT == "07"
                      klegenda := "7"
                 Case T_SEGMENTO->Z1P_STAT == "05"
                      klegenda := "5"
              EndCase
              
              aAdd( axBrowse, { kLegenda              ,; // 01
                                T_SEGMENTO->Z1P_CODI  ,; // 02
                                T_SEGMENTO->Z1P_TREG  ,; // 03
                                T_SEGMENTO->Z1P_PVEN  ,; // 04 
  	                            T_SEGMENTO->Z1P_CFAB  ,; // 05
  	                            T_SEGMENTO->Z1P_IPRO  ,; // 06
  	                            T_SEGMENTO->Z1P_DPRO  ,; // 07
  	                            T_SEGMENTO->Z1P_IPAN  ,; // 08
  	                            T_SEGMENTO->Z1P_DPAN  ,; // 09
  	                            T_SEGMENTO->Z1P_CITE  ,; // 10
  	                            T_SEGMENTO->Z1P_CFOR  ,; // 11
  	                            T_SEGMENTO->Z1P_PCOM  ,; // 12
  	                            T_SEGMENTO->Z1P_CLOC  ,; // 13
  	                            T_SEGMENTO->Z1P_CONT  ,; // 14
  	                            T_SEGMENTO->Z1P_UNID  ,; // 15
  	                            T_SEGMENTO->Z1P_DECI  ,; // 16
  	                            T_SEGMENTO->Z1P_TFOR  ,; // 17
  	                            T_SEGMENTO->Z1P_CLIE  ,; // 18
  	                            T_SEGMENTO->Z1P_LOJA  }) // 19

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(axBrowse) == 0
              aAdd( axBrowse, { "1", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
           Endif

      // #################################################
      // PE2 - SEGMENTO PE2v4 - INFORMACOES DE ENTREGAS ##
      // #################################################
      Case kTipo == 3

           cSegmento := "PE2 - SEGMENTO PE2v4 - INFORMACOES DE ENTREGAS"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := "" 
           cSql := "SELECT Z2P_FILIAL,"
           cSql += "       Z2P_DATA	 ,"
           cSql += "       Z2P_HORA	 ,"
           cSql += "       Z2P_USUA	 ,"
           cSql += "       Z2P_CODI	 ,"
           cSql += "       Z2P_TREG	 ,"
           cSql += "       Z2P_UENT	 ,"
           cSql += "       Z2P_UNOT	 ,"
           cSql += "       Z2P_USER	 ,"
           cSql += "       Z2P_DUNF	 ,"
           cSql += "       Z2P_QUNF	 ,"
           cSql += "       Z2P_QUET	 ,"
           cSql += "       Z2P_QNEC	 ,"
           cSql += "       Z2P_QLOM	 ,"
           cSql += "       Z2P_FFOR	 ,"
           cSql += "       Z2P_DLBP	 ,"
           cSql += "       Z2P_DLBM	 ,"
           cSql += "       Z2P_CLOC	 ,"
           cSql += "       Z2P_IPET	 ,"
           cSql += "       Z2P_CSIT	 ,"
           cSql += "       Z2P_ITPG	 ,"
           cSql += "       Z2P_PREV	 ,"
           cSql += "       Z2P_QUAL	 ,"
           cSql += "       Z2P_ESPA	  "
           cSql += "  FROM " + RetSqlName("Z2P")
           cSql += " WHERE Z2P_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND Z2P_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           //cSql += "   AND Z2P_PROD   = '" + Alltrim(aBrowse[oBrowse:nAt,10]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( axBrowse, { T_SEGMENTO->Z2P_CODI	 ,; // 01
                                T_SEGMENTO->Z2P_TREG	 ,; // 02
                                Substr(T_SEGMENTO->Z2P_UENT,01,02) + "/" + Substr(T_SEGMENTO->Z2P_UENT,03,02) + "/" + Strzero((2000 + INT(VAL(Substr(T_SEGMENTO->Z2P_UENT,05,02)))),4) ,; // 03
                                T_SEGMENTO->Z2P_UNOT	 ,; // 04
                                T_SEGMENTO->Z2P_USER	 ,; // 05
                                T_SEGMENTO->Z2P_DUNF	 ,; // 06
                                T_SEGMENTO->Z2P_QUNF	 ,; // 07
                                T_SEGMENTO->Z2P_QUET	 ,; // 08
                                T_SEGMENTO->Z2P_QNEC	 ,; // 09
                                T_SEGMENTO->Z2P_QLOM	 ,; // 10
                                T_SEGMENTO->Z2P_FFOR	 ,; // 11
                                T_SEGMENTO->Z2P_DLBP	 ,; // 12
                                T_SEGMENTO->Z2P_DLBM	 ,; // 13
                                T_SEGMENTO->Z2P_CLOC	 ,; // 14
                                T_SEGMENTO->Z2P_IPET	 ,; // 15
                                T_SEGMENTO->Z2P_CSIT	 ,; // 16
                                T_SEGMENTO->Z2P_ITPG	 ,; // 17
                                T_SEGMENTO->Z2P_PREV	 ,; // 18
                                T_SEGMENTO->Z2P_QUAL	 ,; // 19
                                T_SEGMENTO->Z2P_ESPA	 }) // 20

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(axBrowse) == 0
              aAdd( axBrowse, { "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
           Endif

      // ###############################################
      // PE3 - SEGMENTO PE3v0 - CRONOGRAMA DE ENTREGA ##
      // ###############################################
      Case kTipo == 4

           cSegmento := "PE3 - SEGMENTO PE3v0 - CRONOGRAMA DE ENTREGA "
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT Z3P_FILIAL,"	
           cSql += "       Z3P_DATA	 ,"	
           cSql += "       Z3P_HORA	 ,"	
           cSql += "       Z3P_USUA	 ,"	
           cSql += "       Z3P_CODI	 ,"	
           cSql += "       Z3P_TREG	 ,"	
           cSql += "       Z3P_DENT1 ,"	
           cSql += "       Z3P_HENT1 ,"	
           cSql += "       Z3P_QENT1 ,"	
           cSql += "       Z3P_DENT2 ,"	
           cSql += "       Z3P_HENT2 ,"	
           cSql += "       Z3P_QENT2 ,"	
           cSql += "       Z3P_DENT3 ,"	
           cSql += "       Z3P_HENT3 ,"	
           cSql += "       Z3P_QENT3 ,"	
           cSql += "       Z3P_DENT4 ,"	
           cSql += "       Z3P_HENT4 ,"	
           cSql += "       Z3P_QENT4 ,"	
           cSql += "       Z3P_DENT5 ,"	
           cSql += "       Z3P_HENT5 ,"	
           cSql += "       Z3P_QENT5 ,"	
           cSql += "       Z3P_DENT6 ,"	
           cSql += "       Z3P_HENT6 ,"	
           cSql += "       Z3P_QENT6 ,"	
           cSql += "       Z3P_DENT7 ,"	
           cSql += "       Z3P_HENT7 ,"	
           cSql += "       Z3P_QENT7 ,"	
           cSql += "       Z3P_ESPA	  "	
           cSql += "  FROM " + RetSqlName("Z3P")
           cSql += " WHERE Z3P_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
            cSql += "   AND Z3P_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           //cSql += "   AND Z3P_PROD   = '" + Alltrim(aBrowse[oBrowse:nAt,10]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              For nBaixo = 1 to 7
                  j := Str(nBaixo,1)

                  y_Data := T_SEGMENTO->(Z3P_DENT&J)
                  y_Hora := T_SEGMENTO->(Z3P_HENT&J)
                  y_Quan := AllTrim(Str(Val(T_SEGMENTO->(Z3P_QENT&J))))

                  Do Case
                     Case Substr(y_Data,03,02) == "00"
                          y_Mes := ""
                     Case Substr(y_Data,03,02) == "01"
                          y_Mes := "JANEIRO"
                     Case Substr(y_Data,03,02) == "02"
                          y_Mes := "FEVEREIRO"
                     Case Substr(y_Data,03,02) == "03"
                          y_Mes := "MARÇO"
                     Case Substr(y_Data,03,02) == "04"
                          y_Mes := "ABRIL"
                     Case Substr(y_Data,03,02) == "05"
                          y_Mes := "MAIO"
                     Case Substr(y_Data,03,02) == "06"
                          y_Mes := "JUNHO"
                     Case Substr(y_Data,03,02) == "07"
                          y_Mes := "JULHO"
                     Case Substr(y_Data,03,02) == "08"
                          y_Mes := "AGOSTO"
                     Case Substr(y_Data,03,02) == "09"
                          y_Mes := "SETEMBRO"
                     Case Substr(y_Data,03,02) == "10"
                          y_Mes := "OUTUBRO"
                     Case Substr(y_Data,03,02) == "11"
                          y_Mes := "NOVEMBRO"
                     Case Substr(y_Data,03,02) == "12"
                          y_Mes := "DEZEMBRO"
                  EndCase

                  If !Empty( y_Data ) .And. y_Data <> "000000"
                     y_Data := Right( y_Data, 2 ) + "/" + Substr(y_Data,03,02) + "/" + ;
                     Strzero( ( 2000 + Int( Val( Left( y_Data, 02 ) ) ) ), 4 )
                  Else
                     y_Data := "  /  /    "
                  EndIf
                  y_Data := CtoD( y_Data )
                  aAdd( axBrowse, { T_SEGMENTO->Z3P_CODI	          ,; // 01
                                    T_SEGMENTO->Z3P_TREG	          ,; // 02
                                    y_Mes                          ,; // 03
                                    y_Data                         ,; // 04
                                    y_Hora                         ,; // 05
                                    y_Quan                         ,; // 06
                                    " "                            }) // 07
                                    
              Next nBaixo
              
              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
              
           If Len(axBrowse) == 0
              aAdd( axBrowse, { "", "", "", "", "", "", "" })
           Endif

           // ######################################
           // Ordena o Array pela data de entrega ##
           // ######################################
           ASORT(axBrowse,,,{ | x,y | x[4] < y[4] } )

      // #############################################
      // PE4 - SEGMENTO PE4v0 - DADOS DA EMBALAGEM  ##
      // #############################################
      Case kTipo == 5

           cSegmento := "PE4 - SEGMENTO PE4v0 - DADOS DA EMBALAGEM"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""

           cSql := "SELECT Z4P_FILIAL,"	
           cSql += "       Z4P_DATA	 ,"	
           cSql += "       Z4P_HORA	 ,"	
           cSql += "       Z4P_USUA	 ,"	
           cSql += "       Z4P_CODI	 ,"	
           cSql += "       Z4P_TREG	 ,"	
           cSql += "       Z4P_IEMC	 ,"	
           cSql += "       Z4P_IEMF	 ,"	
           cSql += "       Z4P_CEMB	 ,"	
           cSql += "       Z4P_IEPR	 ,"	
           cSql += "       Z4P_CEPR	 ,"	
           cSql += "       Z4P_CREM	 ,"	
           cSql += "       Z4P_ESPA	  "	
           cSql += "  FROM " + RetSqlName("Z4P")
           cSql += " WHERE Z4P_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND Z4P_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
          // cSql += "   AND Z4P_PROD   = '" + Alltrim(aBrowse[oBrowse:nAt,10]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( axBrowse, { T_SEGMENTO->Z4P_CODI	 ,; // 01
                                T_SEGMENTO->Z4P_TREG	 ,; // 02
                                T_SEGMENTO->Z4P_IEMC	 ,; // 03
                                T_SEGMENTO->Z4P_IEMF	 ,; // 04
                                T_SEGMENTO->Z4P_CEMB	 ,; // 05
                                T_SEGMENTO->Z4P_IEPR	 ,; // 06
                                T_SEGMENTO->Z4P_CEPR	 ,; // 07
                                T_SEGMENTO->Z4P_CREM	 ,; // 08
                                T_SEGMENTO->Z4P_ESPA	 }) // 09
                               
              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(axBrowse) == 0
              aAdd( axBrowse, { "", "", "", "", "", "", "", "", "" })
           Endif

      // ######################################################
      // PE5 - SEGMENTO PE5v1 - COMPLEMENTO PROGRAMA ENTREGA ##
      // ######################################################
      Case kTipo == 6

           cSegmento := "PE5 - SEGMENTO PE5v1 - COMPLEMENTO PROGRAMA ENTREGA"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""

           cSql := "SELECT Z5P_FILIAL,"
           cSql += "       Z5P_DATA	 ,"
           cSql += "       Z5P_HORA	 ,"
           cSql += "       Z5P_USUA	 ,"
           cSql += "       Z5P_CODI	 ,"
           cSql += "       Z5P_TREG	 ,"
           cSql += "       Z5P_DC01	 ,"
           cSql += "       Z5P_IP01	 ,"
           cSql += "       Z5P_IA01	 ,"
           cSql += "       Z5P_DC02	 ,"
           cSql += "       Z5P_IP02	 ,"
           cSql += "       Z5P_IA02	 ,"
           cSql += "       Z5P_DC03	 ,"
           cSql += "       Z5P_IP03	 ,"
           cSql += "       Z5P_IA03	 ,"
           cSql += "       Z5P_DC04	 ,"
           cSql += "       Z5P_IP04	 ,"
           cSql += "       Z5P_IA04	 ,"
           cSql += "       Z5P_DC05	 ,"
           cSql += "       Z5P_IP05	 ,"
           cSql += "       Z5P_IA05	 ,"
           cSql += "       Z5P_DC06	 ,"
           cSql += "       Z5P_IP06	 ,"
           cSql += "       Z5P_IA06	 ,"
           cSql += "       Z5P_DC07	 ,"
           cSql += "       Z5P_IP07	 ,"
           cSql += "       Z5P_IA07	 ,"
           cSql += "       Z5P_ESPA	  "
           cSql += "  FROM " + RetSqlName("Z5P")
           cSql += " WHERE Z5P_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND Z5P_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           //cSql += "   AND Z5P_PROD   = '" + Alltrim(aBrowse[oBrowse:nAt,10]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( axBrowse, { T_SEGMENTO->Z5P_CODI	 ,; // 01
                                T_SEGMENTO->Z5P_TREG	 ,; // 02
                                T_SEGMENTO->Z5P_DC01	 ,; // 03
                                T_SEGMENTO->Z5P_IP01	 ,; // 04
                                T_SEGMENTO->Z5P_IA01	 ,; // 05
                                T_SEGMENTO->Z5P_DC02	 ,; // 06
                                T_SEGMENTO->Z5P_IP02	 ,; // 07
                                T_SEGMENTO->Z5P_IA02	 ,; // 08
                                T_SEGMENTO->Z5P_DC03	 ,; // 09
                                T_SEGMENTO->Z5P_IP03	 ,; // 10
                                T_SEGMENTO->Z5P_IA03	 ,; // 11
                                T_SEGMENTO->Z5P_DC04	 ,; // 12
                                T_SEGMENTO->Z5P_IP04	 ,; // 13
                                T_SEGMENTO->Z5P_IA04	 ,; // 14
                                T_SEGMENTO->Z5P_DC05	 ,; // 15
                                T_SEGMENTO->Z5P_IP05	 ,; // 16
                                T_SEGMENTO->Z5P_IA05	 ,; // 17
                                T_SEGMENTO->Z5P_DC06	 ,; // 18
                                T_SEGMENTO->Z5P_IP06	 ,; // 19
                                T_SEGMENTO->Z5P_IA06	 ,; // 20
                                T_SEGMENTO->Z5P_DC07	 ,; // 21
                                T_SEGMENTO->Z5P_IP07	 ,; // 22
                                T_SEGMENTO->Z5P_IA07	 ,; // 23
                                T_SEGMENTO->Z5P_ESPA	 }) // 24

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(axBrowse) == 0
              aAdd( axBrowse, { "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
           Endif

      // #####################################
      // TE1 - SEGMENTO TE1v0 - TEXTO LIVRE ##
      // #####################################
      Case kTipo == 7

           cSegmento := "TE1 - SEGMENTO TE1v0 - TEXTO LIVRE"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""

           cSql := "SELECT ZTE_FILIAL,"
           cSql += "       ZTE_DATA	 , "
           cSql += "       ZTE_HORA	 , "   
           cSql += "       ZTE_USUA	 , "
           cSql += "       ZTE_CODI	 , "
           cSql += "       ZTE_TREG	 , "
           cSql += "       ZTE_LIV1	 , "
           cSql += "       ZTE_LIV2	 , "
           cSql += "       ZTE_LIV3	 , "
           cSql += "       ZTE_ESPA	   "
           cSql += "  FROM " + RetSqlName("ZTE")
           cSql += " WHERE ZTE_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND ZTE_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           //cSql += "   AND ZTE_PROD   = '" + Alltrim(aBrowse[oBrowse:nAt,10]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( axBrowse, { T_SEGMENTO->ZTE_CODI	 ,; // 01
                                T_SEGMENTO->ZTE_TREG	 ,; // 02
                                T_SEGMENTO->ZTE_LIV1	 ,; // 03
                                T_SEGMENTO->ZTE_LIV2	 ,; // 04
                                T_SEGMENTO->ZTE_LIV3	 ,; // 05
                                T_SEGMENTO->ZTE_ESPA	 }) // 06

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(axBrowse) == 0
              aAdd( axBrowse, { "", "", "", "", "", "" })
           Endif

      // #################################################
      // FTP - SEGMENTO FTPv0 - Segmento Final Mensagem ##
      // #################################################
      Case kTipo == 8

           cSegmento := "FTP - SEGMENTO FTPv0 - Segmento Final Mensagem"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT ZFT_FILIAL,"
           cSql += "       ZFT_DATA  ,"
           cSql += "       ZFT_HORA	 ,"
           cSql += "       ZFT_USUA	 ,"
           cSql += "       ZFT_CODI	 ,"
           cSql += "       ZFT_TREG	 ,"
           cSql += "       ZFT_CTRA	 ,"
           cSql += "       ZFT_QREG	 ,"
           cSql += "       ZFT_NVAL	 ,"
           cSql += "       ZFT_CATE	 ,"
           cSql += "       ZFT_ESPA	  "
           cSql += "  FROM " + RetSqlName("ZFT")
           cSql += " WHERE ZFT_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND ZFT_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( axBrowse, { T_SEGMENTO->ZFT_CODI	 ,; // 01
                                T_SEGMENTO->ZFT_TREG	 ,; // 02
                                T_SEGMENTO->ZFT_CTRA	 ,; // 03
                                T_SEGMENTO->ZFT_QREG	 ,; // 04
                                T_SEGMENTO->ZFT_NVAL	 ,; // 05
                                T_SEGMENTO->ZFT_CATE	 ,; // 06
                                T_SEGMENTO->ZFT_ESPA	 }) // 07

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(axBrowse) == 0
              aAdd( axBrowse, { "", "", "", "", "", "", "" })
           Endif

   EndCase        

   DEFINE MSDIALOG oDlgD TITLE "EDI - Carga Programação de Peças/Materiais" FROM C(183),C(002) TO C(618),C(1000) PIXEL

   @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(150),C(026)  PIXEL OF oDlgD

   @ C(032),C(002) GET oMemo1 Var cMemo1 MEMO Size C(495),C(001) PIXEL OF oDlgD

   @ C(036),C(005) MsGet oGet1 Var cSegmento  Size C(495),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgD When lChumba


   @ C(201),C(005) Button "Gerar Planilha" Size C(052),C(012) PIXEL OF oDlgD ACTION( GeraXLS(cSegmento,oxBrowse,axBrowse,cSql) )

   @ C(201),C(461) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgD ACTION( oDlgD:End() )
              
   // ##########################
   // Desenha o array aBrowse ##
   // ##########################
   Do Case

      Case kTipo == 1

           oxBrowse := TCBrowse():New( 065 , 005, 631, 188,,{'Cnt.Interno'      ,;
                                                             'Tipo Reg'         ,;
                                                             'Processo'         ,;
                                                             'Versão'           ,;
                                                             'Cnt.Transmissão'  ,;
                                                             'Geração Mvto'     ,;
                                                             'Transmissor'      ,;
                                                             'Receptor'         ,;
                                                             'Cod.Int.Transm.'  ,;
                                                             'Cod.Int.Receptor' ,;
                                                             'Nome Transmissor' ,;
                                                             'Nome Receptor'    ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

           oxBrowse:SetArray(axBrowse) 

           oxBrowse:bLine := {||{ axBrowse[oxBrowse:nAt,01] ,;
                                  axBrowse[oxBrowse:nAt,02] ,;
                                  axBrowse[oxBrowse:nAt,03] ,;
                                  axBrowse[oxBrowse:nAt,04] ,;
                                  axBrowse[oxBrowse:nAt,05] ,;
                                  axBrowse[oxBrowse:nAt,06] ,;
                                  axBrowse[oxBrowse:nAt,07] ,;
                                  axBrowse[oxBrowse:nAt,08] ,;
                                  axBrowse[oxBrowse:nAt,09] ,;
                                  axBrowse[oxBrowse:nAt,10] ,;
                                  axBrowse[oxBrowse:nAt,11] ,;
                                  axBrowse[oxBrowse:nAt,12] }}

      Case kTipo == 2

           oxBrowse := TCBrowse():New( 065 , 005, 631, 188,,{"Leg"                      ,;
                                                             "Código Interno"           ,;
                                                             "Ident.Tipo Seg."          ,;
                                                             "Nº Pedido Venda"          ,;
                                                             "Código Fábrica Entrega"   ,;
                                                             "Ident.Programa Atual"     ,;
                                                             "Data Programa Atual"      ,;
                                                             "Ident. Programa Anterior" ,;
                                                             "Data Programa Anterior"   ,;
                                                             "Código do Item"           ,;
                                                             "Código Item do Fornecedor",;
                                                             "Nº Pedido de Compra"      ,;
                                                             "Código Local Entrega"     ,;
                                                             "Contato do Cliente"       ,;
                                                             "Código Unidade Medida"    ,;
                                                             "Qtd Casas Decimais"       ,;
                                                             "Código Tipo Fornecedor"   ,;
                                                             "Cliente"                  ,;
                                                             "Loja"                     ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

           oxBrowse:SetArray(axBrowse) 

           oxBrowse:bLine := {||{ If(axBrowse[oxBrowse:nAt,01] == "1", oBranco   ,;
                                  If(axBrowse[oxBrowse:nAt,01] == "2", oVerde    ,;
                                  If(axBrowse[oxBrowse:nAt,01] == "3", oPink     ,;                         
                                  If(axBrowse[oxBrowse:nAt,01] == "4", oAmarelo  ,;                         
                                  If(axBrowse[oxBrowse:nAt,01] == "5", oAzul     ,;                         
                                  If(axBrowse[oxBrowse:nAt,01] == "6", oLaranja  ,;                         
                                  If(axBrowse[oxBrowse:nAt,01] == "7", oPreto    ,;                         
                                  If(axBrowse[oxBrowse:nAt,01] == "8", oVermelho ,;
                                  If(axBrowse[oxBrowse:nAt,01] == "9", oEncerra, ""))))))))),;                         
                                     axBrowse[oxBrowse:nAt,02] ,;
                                     axBrowse[oxBrowse:nAt,03] ,;
                                     axBrowse[oxBrowse:nAt,04] ,;
                                     axBrowse[oxBrowse:nAt,05] ,;
                                     axBrowse[oxBrowse:nAt,06] ,;
                                     axBrowse[oxBrowse:nAt,07] ,;
                                     axBrowse[oxBrowse:nAt,08] ,;
                                     axBrowse[oxBrowse:nAt,09] ,;
                                     axBrowse[oxBrowse:nAt,10] ,;
                                     axBrowse[oxBrowse:nAt,11] ,;
                                     axBrowse[oxBrowse:nAt,12] ,;
                                     axBrowse[oxBrowse:nAt,13] ,;
                                     axBrowse[oxBrowse:nAt,14] ,;
                                     axBrowse[oxBrowse:nAt,15] ,;
                                     axBrowse[oxBrowse:nAt,16] ,;
                                     axBrowse[oxBrowse:nAt,17] ,;
                                     axBrowse[oxBrowse:nAt,18] ,;
                                     axBrowse[oxBrowse:nAt,19] }}
              
      Case kTipo == 3

           oxBrowse := TCBrowse():New( 065 , 005, 631, 188,,{"Cnt.Interno"                   ,;
                                                             "Ident.Tipo Seg."               ,;
                                                             "Data Última Entrega"           ,;
                                                             "Nº Última NF"                  ,;
                                                             "Série Última NF"               ,;
                                                             "Data Última NF"                ,;
                                                             "Qtd Última Entrega"            ,;
                                                             "Qtd Entrega Acumulada"         ,;
                                                             "Qtd Necessária Acumulada"      ,;
                                                             "Qtd Lote Mínimo"               ,;
                                                             "Código Frequencia Fornecimento",;
                                                             "Data Liberação Produção"       ,;
                                                             "Data Liberaçãomatéria Prima"   ,;
                                                             "Código Local Descarga"         ,;
                                                             "Ident. Período Entrega"        ,;
                                                             "Código Situação do Item"       ,;
                                                             "Ident. Tipo Programação"       ,;
                                                             "Pedido da Revenda"             ,;
                                                             "Qualificação Programação"      ,;
                                                             "Espaços"                       ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

           oxBrowse:SetArray(axBrowse) 

           oxBrowse:bLine := {||{ axBrowse[oxBrowse:nAt,01] ,;
                                  axBrowse[oxBrowse:nAt,02] ,;
                                  axBrowse[oxBrowse:nAt,03] ,;
                                  axBrowse[oxBrowse:nAt,04] ,;
                                  axBrowse[oxBrowse:nAt,05] ,;
                                  axBrowse[oxBrowse:nAt,06] ,;
                                  axBrowse[oxBrowse:nAt,07] ,;
                                  axBrowse[oxBrowse:nAt,08] ,;
                                  axBrowse[oxBrowse:nAt,09] ,;
                                  axBrowse[oxBrowse:nAt,10] ,;
                                  axBrowse[oxBrowse:nAt,11] ,;
                                  axBrowse[oxBrowse:nAt,12] ,;
                                  axBrowse[oxBrowse:nAt,13] ,;
                                  axBrowse[oxBrowse:nAt,14] ,;
                                  axBrowse[oxBrowse:nAt,15] ,;
                                  axBrowse[oxBrowse:nAt,16] ,;
                                  axBrowse[oxBrowse:nAt,17] ,;
                                  axBrowse[oxBrowse:nAt,18] ,;
                                  axBrowse[oxBrowse:nAt,19] ,;
                                  axBrowse[oxBrowse:nAt,20] }}

      Case kTipo == 4

           oxBrowse := TCBrowse():New( 065 , 005, 631, 188,,{"Cnt.Interno"    ,;
                                                             "Iden.Tipo Seg." ,;
                                                             "Meses"          ,;
                                                             "Data Entrega"   ,;
                                                             "Hora Entrega"   ,;
                                                             "Qtd Entrega"    ,;
                                                             "Ped.Venda"      ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
           oxBrowse:SetArray(axBrowse) 

           oxBrowse:bLine := {||{ axBrowse[oxBrowse:nAt,01] ,;
                                  axBrowse[oxBrowse:nAt,02] ,;
                                  axBrowse[oxBrowse:nAt,03] ,;
                                  axBrowse[oxBrowse:nAt,04] ,;
                                  axBrowse[oxBrowse:nAt,05] ,;
                                  axBrowse[oxBrowse:nAt,06] ,;
                                  axBrowse[oxBrowse:nAt,07] }}

      Case kTipo == 5

           oxBrowse := TCBrowse():New( 065 , 005, 631, 188,,{"Cnt.Interno"                   ,;
                                                             "Identificacao Tipo de Segmento",;
                                                             "IDENT. EMBALAGEM SEC. CLIENTE ",;
                                                             "IDENT. EMBALAGEM SEC. FORNEC. ",;
                                                             "CAPACIDADE EMBALAGEM SECUND.  ",;
                                                             "IDENT. EMBALAGEM PRIMARIA FOR.",;
                                                             "CAPACIDADE EMB. PRIMARIA FORN.",;
                                                             "CODIGO RESPONSAVEL EMBALAGEM  ",;
                                                             "Espaços                       ",},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
           oxBrowse:SetArray(axBrowse) 

           oxBrowse:bLine := {||{ axBrowse[oxBrowse:nAt,01] ,;
                                  axBrowse[oxBrowse:nAt,02] ,;
                                  axBrowse[oxBrowse:nAt,03] ,;
                                  axBrowse[oxBrowse:nAt,04] ,;
                                  axBrowse[oxBrowse:nAt,05] ,;
                                  axBrowse[oxBrowse:nAt,06] ,;
                                  axBrowse[oxBrowse:nAt,07] ,;
                                  axBrowse[oxBrowse:nAt,08] ,;
                                  axBrowse[oxBrowse:nAt,09] }}

      Case kTipo == 6

           oxBrowse := TCBrowse():New( 065 , 005, 631, 188,,{"Cnt.Interno"                  ,;
                                                             "Ident.Tipo Seg."              ,;
                                                             "Data Início Entrega Item 01"  ,;
                                                             "Ident. da Programação Item 01",;
                                                             "Ident. Programa Atual Item 01",;
                                                             "Data Início Entrega Item 02"  ,;
                                                             "Ident. da Programação Item 02",;
                                                             "Ident. Programa Atual Item 02",;
                                                             "Data Início Entrega Item 03"  ,;
                                                             "Ident. da Programação Item 03",;
                                                             "Ident. Programa Atual Item 03",;
                                                             "Data Início Entrega Item 04"  ,;
                                                             "Ident. da Programação Item 04",;
                                                             "Ident. Programa Atual Item 04",;
                                                             "Data Início Entrega Item 05"  ,;
                                                             "Ident. da Programação Item 05",;
                                                             "Ident. Programa Atual Item 05",;
                                                             "Data Início Entrega Item 06"  ,;
                                                             "Ident. da Programação Item 06",;
                                                             "Ident. Programa Atual Item 06",;
                                                             "Data Início Entrega Item 07"  ,;
                                                             "Ident. da Programação Item 07",;
                                                             "Ident. Programa Atual Item 07",;
                                                             "Espaços"                      ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

           oxBrowse:SetArray(axBrowse) 

           oxBrowse:bLine := {||{ axBrowse[oxBrowse:nAt,01] ,;
                                  axBrowse[oxBrowse:nAt,02] ,;
                                  axBrowse[oxBrowse:nAt,03] ,;
                                  axBrowse[oxBrowse:nAt,04] ,;
                                  axBrowse[oxBrowse:nAt,05] ,;
                                  axBrowse[oxBrowse:nAt,06] ,;
                                  axBrowse[oxBrowse:nAt,07] ,;
                                  axBrowse[oxBrowse:nAt,08] ,;
                                  axBrowse[oxBrowse:nAt,09] ,;
                                  axBrowse[oxBrowse:nAt,10] ,;
                                  axBrowse[oxBrowse:nAt,11] ,;
                                  axBrowse[oxBrowse:nAt,12] ,;
                                  axBrowse[oxBrowse:nAt,13] ,;
                                  axBrowse[oxBrowse:nAt,14] ,;
                                  axBrowse[oxBrowse:nAt,15] ,;
                                  axBrowse[oxBrowse:nAt,16] ,;
                                  axBrowse[oxBrowse:nAt,17] ,;
                                  axBrowse[oxBrowse:nAt,18] ,;
                                  axBrowse[oxBrowse:nAt,19] ,;
                                  axBrowse[oxBrowse:nAt,20] ,;
                                  axBrowse[oxBrowse:nAt,21] ,;
                                  axBrowse[oxBrowse:nAt,22] ,;
                                  axBrowse[oxBrowse:nAt,23] ,;
                                  axBrowse[oxBrowse:nAt,24] }}

      Case kTipo == 7

           oxBrowse := TCBrowse():New( 065 , 005, 631, 188,,{'Cnt.Interno'                 ,;
                                                             'Tipo Reg'                    ,;
                                                             'Texto Livre 1'               ,;
                                                             'Texto Livre 2'               ,;
                                                             'Texto Livre 3'               ,;
                                                             'Espaços'                     ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

           oxBrowse:SetArray(axBrowse) 

           oxBrowse:bLine := {||{ axBrowse[oxBrowse:nAt,01] ,;
                                  axBrowse[oxBrowse:nAt,02] ,;
                                  axBrowse[oxBrowse:nAt,03] ,;
                                  axBrowse[oxBrowse:nAt,04] ,;
                                  axBrowse[oxBrowse:nAt,05] ,;
                                  axBrowse[oxBrowse:nAt,06] }}

      Case kTipo == 8

           oxBrowse := TCBrowse():New( 065 , 005, 631, 188,,{'Cnt.Interno'                  ,;
                                                             'Tipo Reg'                     ,;
                                                             'Nº Controle Transmissão'      ,;
                                                             'Qtd. Registros na Transmissão',;
                                                             'Nº Total de Valores'          ,;
                                                             'Categoria da Operação'        ,;
                                                             'Espaços'                      ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

           oxBrowse:SetArray(axBrowse) 

           oxBrowse:bLine := {||{ axBrowse[oxBrowse:nAt,01] ,;
                                  axBrowse[oxBrowse:nAt,02] ,;
                                  axBrowse[oxBrowse:nAt,03] ,;
                                  axBrowse[oxBrowse:nAt,04] ,;
                                  axBrowse[oxBrowse:nAt,05] ,;
                                  axBrowse[oxBrowse:nAt,06] ,;
                                  axBrowse[oxBrowse:nAt,07] }}

   EndCase

   ACTIVATE MSDIALOG oDlgD CENTERED 

Return(.T.)



Static Function GeraXLS(cSegmento,oxBrowse,axBrowse,cSql)


    Local nX, nY
    Local nHdr     := 0
    Local nModo //Modo do Tipo do Campo| 1 = Modo Texto ou data | 2 = Valor sem R$ | 3 = Valor com R$
    Local aHeader  := {}
    Local aCols    := {}
    Local aLinha
    Local aArea    := {}
    Local cAba01
    Local cTitTabela01
    Local cAba02
    Local cTmp     := ""
    Local cTitTabela02
    //Local X_TIPO   := 8
    //Local X_TITULO := 1
    Local oFWMsExcel
    Local oExcel
    Local cTime    := ""
    Local cArquivo := ""
    Local lExcel   := ApOleClient("MSExcel")
   

    If Empty( axBrowse )
        MsgInfo( "Sem dados para serem exportados !")
        Return
    EndIf

    aHeader  := oxBrowse:aHeaders
    aCols    := oxBrowse:aArray
    aArea    := GetArea()
    cTime    := time()
    cArquivo := GetTempPath()+'(SOLTCPET)-' + cSegmento+ '-' + SUBSTR(cTime,1,2) + "h" + SUBSTR(cTime,4,2) + "s"+ SUBSTR(cTime,7,2) + '.xml'

    If lExcel

        //Criando o objeto que irá gerar o conteúdo do Excel
        oFWMsExcel := FWMsExcel():New()
        oFWMsExcel:SetTitleBold(.T.) //Título Negrito

        //Aba 01 - Dados
        cAba01 := "Dados"
        cTitTabela01 := cSegmento + 'Dt.Geração: ' + DTOC(Date()) + ' - ' + SUBSTR(cTime,1,2) + "h" + SUBSTR(cTime,4,2) + "s"+ SUBSTR(cTime,7,2) 
        oFWMsExcel:AddworkSheet(cAba01) //Não utilizar número junto com sinal de menos. Ex.: 1-
        //Criando a Tabela
        oFWMsExcel:AddTable(cAba01,cTitTabela01)
        //Criando Colunas
        //nModo :=
        For nX := 1 to Len(aCols[1])
            DO CASE
            CASE  TAMSX3(T_SEGMENTO->(FIELDNAME(nX)))[3]  $ 'C' // aHeader[nx,X_TIPO] $ 'C'
                nModo := 1 //1 = Modo Texto

            CASE TAMSX3(T_SEGMENTO->(FIELDNAME(nX)))[3]  $ 'D' //aHeader[nx,X_TIPO] $ 'D'
                nModo := 1
            CASE  TAMSX3(T_SEGMENTO->(FIELDNAME(nX)))[3]  $ 'N' // aHeader[nx,X_TIPO] $ 'N'
                nModo := 2 //2 = Valor sem R$ | 3 = Valor com R$
            OTHERWISE
                nModo := 1
            END CASE

            oFWMsExcel:AddColumn(cAba01,cTitTabela01,cValToChar(aHeader[nX]),nModo) //oFWMsExcel:AddColumn(cAba01,cTitTabela01,aHeader[nx,X_TITULO],nModo)


        Next nX
        //Criando as Linhas


        For nX := 1 to Len(aCols)
            aLinha := {}
            For nY := 1 to LEN(aCols[nX])

                cConteudo := aCols[nX][nY]
                AADD(aLinha, cConteudo )

            Next nY
            oFWMsExcel:AddRow(cAba01,cTitTabela01,aLinha)


        Next nX

        //Aba 02 - Sql
        cAba02 := "SQL-Dado Técnico"
        cTitTabela02 := 'Consulta SQL'

        oFWMsExcel:AddworkSheet(cAba02)
        //Criando a Tabela
        oFWMsExcel:AddTable(cAba02,cTitTabela02)
        oFWMsExcel:AddColumn(cAba02,cTitTabela02,"Consulta",1)

        //Criando as Linhas... Enquanto não for fim da query
        oFWMsExcel:AddRow(cAba02,cTitTabela02,{cSql})

        //Ativando o arquivo e gerando o xml
        oFWMsExcel:Activate()
        oFWMsExcel:GetXMLFile(cArquivo)
        oFWMsExcel:DeActivate()

        //Abrindo o excel e abrindo o arquivo xml
        oExcel := MsExcel():New()       //Abre uma nova conexão com Excel
		oExcel:WorkBooks:Open(cArquivo) //Abre uma planilha
		oExcel:SetVisible(.T.)          //Visualiza a planilha
		oExcel:Destroy()                //Encerra o processo do gerenciador de tarefas

		//--------------------------
		Sleep(2000) //espera 2 segundos para abrir arquivo
		IF IW_MSGBOX("Se o arquivo não abriu automaticamente, deseja tentar Reabrir?","Arquivo", "RETRYCANCEL")
			If !File(cArquivo)
				IW_MsgBox("Não foi possível localizar o arquivo: " + cArquivo,OemToAnsi("Arquivo..."),"INFO" )
			Else
				ShellExecute("open", cArquivo, "", GetTempPath(), 1)
			Endif
		Endif

    Else// Não tem Excel instalado

        // Pega o nome do arquivo, mas sem a extensão XML para usar o CSV
        cArquivo := Left( cArquivo, Len(cArquivo)-3 ) + "csv"

        nHdr := FCreate( cArquivo )
        If nHdr <= 0
            MsgInfo( 'Não foi possível criar o arquivo "' + cArquivo + '"'+CRLF+'Verifique se o arquivo está em uso.')
        Else
            // Carrega o Cabeçalho das colunas
            For nX := 1 to Len(aHeader)
                cTmp += cValToChar( aHeader[ nX] ) + ";"//cValToChar( aHeader[ nX, 1 ] ) + ";"
            Next nX
            FWrite( nHdr, cTmp + CRLF )

            // Carrega os dados para gerar cada Linha
            For nX := 1 to Len(aCols)

                cTmp := ""
                For nY := 1 to LEN(aCols[nX])
                    cTmp += cValToChar( aCols[ nX, nY ] ) + ";"
                Next nY
                FWrite( nHdr, cTmp + CRLF )

            Next nX

            // No final gera uma linha com o SQL executado
            fWrite( nHdr, strtran(cSql,CRLF," ") + CRLF)

            FClose( nHdr )
            ShellExecute("open", cArquivo, "", GetTempPath(), 1)
        EndIf
    EndIf

    RestArea(aArea)
Return 
// #########################################################
// Função que realiza o fechamento dos segmentos Semanais ##
// #########################################################
Static Function FechaSegmentos(kControle) 

   GStatusZITZ1P(kControle)
   
   oDlgDD:End() 
   
Return(.T.)      

// #############################################################
// Função que pesquisa os registros para os Segmentos Diários ##
// #############################################################
Static Function PsqDiario(kTipo) 

   Local cSql      := ""
   Local lchumba   := .T.
   Local cSegmento := Space(250)
   Local cMemo1	   := ""
   Local oGet1
   Local oMemo1

   Private oDlgD

   aBrowse := {}

   Do Case

      // #########################
      // ZIT - Segmento Inicial ##
      // #########################
      Case kTipo == 1

           cSegmento := "ITP - Segmento Inicial da Mensagem"

           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT ZIT_FILIAL, ZIT_CODI	 ,ZIT_DATA	 ,ZIT_HORA	 ,ZIT_USUA	 ,ZIT_TREG	 ,"
	       cSql += "       ZIT_PROC	 , ZIT_VERS	 ,ZIT_CONT	 ,ZIT_GMOV	 ,ZIT_TCOM	 ,ZIT_CREC	 ,"
	       cSql += "       ZIT_ITRA	 , ZIT_IREC	 ,ZIT_NTRA	 ,ZIT_NREC	 ,ZIT_ESPA	 ,ZIT_ARQU    "
	       cSql += "  FROM " + RetSqlName("ZIT")
	       cSql += " WHERE ZIT_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
	       cSql += "   AND ZIT_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
	       cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( aBrowse, { T_SEGMENTO->ZIT_CODI  ,; // 01
	                           T_SEGMENTO->ZIT_TREG  ,; // 02
	                           T_SEGMENTO->ZIT_PROC  ,; // 03
	                           T_SEGMENTO->ZIT_VERS  ,; // 04
	                           T_SEGMENTO->ZIT_CONT  ,; // 05
	                           T_SEGMENTO->ZIT_GMOV  ,; // 06
	                           T_SEGMENTO->ZIT_TCOM  ,; // 07
	                           T_SEGMENTO->ZIT_CREC  ,; // 08
	                           T_SEGMENTO->ZIT_ITRA  ,; // 09
	                           T_SEGMENTO->ZIT_IREC  ,; // 10
	                           T_SEGMENTO->ZIT_NTRA  ,; // 11
	                           T_SEGMENTO->ZIT_NREC  }) // 12

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(aBrowse) == 0
              aAdd( aBrowse, { "", "", "", "", "", "", "", "", "", "", "", "" })
           Endif

      // #######################################
      // PE1 - SEGMENTO PE1v0 - DADOS DO ITEM ##
      // #######################################
      Case kTipo == 2

           cSegmento := "PD1 - SEGMENTO PD1v2 - PROG. DE PECA/MATERIAL"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT ZP1_FILIAL , ZP1_CODI	  , ZP1_DATA	  , ZP1_HORA	  , ZP1_USUA	  , ZP1_TREG	  ,"
           cSql += "       ZP1_ICLI	  , ZP1_REMB	  , ZP1_IFOR	  , ZP1_LDES	  , ZP1_UNOT	  , ZP1_USER	  ,"
           cSql += "       ZP1_UDAT	  , ZP1_QENT	  , ZP1_DUEM	  , ZP1_QDEC	  , ZP1_ONEC	  , ZP1_TPRO	  ,"
           cSql += "       ZP1_PTRA	  , ZP1_UMED	  , ZP1_TFOR	  , ZP1_ESPA      "
	       cSql += "  FROM " + RetSqlName("ZP1")
	       cSql += " WHERE ZP1_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
	       cSql += "   AND ZP1_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
	       cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( aBrowse, { T_SEGMENTO->ZP1_CODI	  ,; // 01
                               T_SEGMENTO->ZP1_TREG	  ,; // 02
                               T_SEGMENTO->ZP1_ICLI	  ,; // 03
                               T_SEGMENTO->ZP1_REMB	  ,; // 04
                               T_SEGMENTO->ZP1_IFOR	  ,; // 05
                               T_SEGMENTO->ZP1_LDES	  ,; // 06
                               T_SEGMENTO->ZP1_UNOT	  ,; // 07
                               T_SEGMENTO->ZP1_USER	  ,; // 08
                               T_SEGMENTO->ZP1_UDAT	  ,; // 09
                               T_SEGMENTO->ZP1_QENT	  ,; // 10
                               T_SEGMENTO->ZP1_DUEM	  ,; // 11
                               T_SEGMENTO->ZP1_QDEC	  ,; // 12
                               T_SEGMENTO->ZP1_ONEC	  ,; // 13
                               T_SEGMENTO->ZP1_TPRO	  ,; // 14
                               T_SEGMENTO->ZP1_PTRA	  ,; // 15
                               T_SEGMENTO->ZP1_UMED	  ,; // 16
                               T_SEGMENTO->ZP1_TFOR	  ,; // 17
                               T_SEGMENTO->ZP1_ESPA	  }) // 18

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(aBrowse) == 0
              aAdd( aBrowse, { "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
           Endif

      // ######################################################
      // EP1 - SEGMENTO EP1v0 - ESPECIFICACAO DA PROGRAMACAO ##
      // ######################################################
      Case kTipo == 3

           cSegmento := "EP1 - SEGMENTO EP1v0 - ESPECIFICACAO DA PROGRAMACAO"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT ZEP_CODI, ZEP_TREG, ZEP_CFAB, ZEP_IPRO, ZEP_DPRO,"
           cSql += "       ZEP_OPAN, ZEP_DPAN, ZEP_QNEC, ZEP_FFOR, ZEP_ESPA "
           cSql += "  FROM " + RetSqlName("ZEP")
           cSql += " WHERE ZEP_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND ZEP_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( aBrowse, { T_SEGMENTO->ZEP_CODI,; // 01
                               T_SEGMENTO->ZEP_TREG,; // 02
                               T_SEGMENTO->ZEP_CFAB,; // 03
                               T_SEGMENTO->ZEP_IPRO,; // 04
                               T_SEGMENTO->ZEP_DPRO,; // 05
                               T_SEGMENTO->ZEP_OPAN,; // 06
                               T_SEGMENTO->ZEP_DPAN,; // 07
                               T_SEGMENTO->ZEP_QNEC,; // 08
                               T_SEGMENTO->ZEP_FFOR,; // 09
                               T_SEGMENTO->ZEP_ESPA}) // 10

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(aBrowse) == 0
              aAdd( aBrowse, { "", "", "", "", "", "", "", "", "", "" })
           Endif

      // ########################################################
      // PD2 - SEGMENTO PD2v0 - CRONOGRAMA DE ENTREGA/EMBARQUE ##
      // ########################################################
      Case kTipo == 4

           cSegmento := "PD2 - SEGMENTO PD2v0 - CRONOGRAMA DE ENTREGA/EMBARQUE"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT ZP2_CODI ,"
           cSql += "       ZP2_TREG ,"
           cSql += "       ZP2_DENT1,"
           cSql += "       ZP2_HENT1,"
           cSql += "       ZP2_QENT1,"
           cSql += "       ZP2_DENT2,"
           cSql += "       ZP2_HENT2,"
           cSql += "       ZP2_QENT2,"
           cSql += "       ZP2_DENT3,"
           cSql += "       ZP2_HENT3,"
           cSql += "       ZP2_QENT3,"
           cSql += "       ZP2_DENT4,"
           cSql += "       ZP2_HENT4,"
           cSql += "       ZP2_QENT4,"
           cSql += "       ZP2_DENT5,"
           cSql += "       ZP2_HENT5,"
           cSql += "       ZP2_QENT5,"
           cSql += "       ZP2_DENT6,"
           cSql += "       ZP2_HENT6,"
           cSql += "       ZP2_QENT6,"
           cSql += "       ZP2_ESPA  "
           cSql += "  FROM " + RetSqlName("ZP2")
           cSql += " WHERE ZP2_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND ZP2_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( aBrowse, {T_SEGMENTO->ZP2_CODI ,; // 01
                              T_SEGMENTO->ZP2_TREG ,; // 02
                              T_SEGMENTO->ZP2_DENT1,; // 03
                              T_SEGMENTO->ZP2_HENT1,; // 04
                              T_SEGMENTO->ZP2_QENT1,; // 05
                              T_SEGMENTO->ZP2_DENT2,; // 06
                              T_SEGMENTO->ZP2_HENT2,; // 07
                              T_SEGMENTO->ZP2_QENT2,; // 08
                              T_SEGMENTO->ZP2_DENT3,; // 09
                              T_SEGMENTO->ZP2_HENT3,; // 10
                              T_SEGMENTO->ZP2_QENT3,; // 11
                              T_SEGMENTO->ZP2_DENT4,; // 12
                              T_SEGMENTO->ZP2_HENT4,; // 13
                              T_SEGMENTO->ZP2_QENT4,; // 14
                              T_SEGMENTO->ZP2_DENT5,; // 15
                              T_SEGMENTO->ZP2_HENT5,; // 16
                              T_SEGMENTO->ZP2_QENT5,; // 17
                              T_SEGMENTO->ZP2_DENT6,; // 18
                              T_SEGMENTO->ZP2_HENT6,; // 19
                              T_SEGMENTO->ZP2_QENT6,; // 20
                              T_SEGMENTO->ZP2_ESPA }) // 21

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(aBrowse) == 0
              aAdd( aBrowse, { "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
           Endif

      // #######################################################
      // PD3 - SEGMENTO PD3v2 - ESPECIFICACAO P/ ENTREGA PECA ##
      // #######################################################
      Case kTipo == 5

           cSegmento := "PD3 - SEGMENTO PD3v2 - ESPECIFICACAO P/ ENTREGA PECA"

           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT ZP3_CODI,"
           cSql += "       ZP3_TREG,"
           cSql += "       ZP3_NCHA,"
           cSql += "       ZP3_PCLI,"
           cSql += "       ZP3_PFOR,"
           cSql += "       ZP3_DITE,"
           cSql += "       ZP3_CLDE,"
           cSql += "       ZP3_NSMO,"
           cSql += "       ZP3_ETEC,"
           cSql += "       ZP3_ESPA	"
           cSql += "  FROM " + RetSqlName("ZP3")
           cSql += " WHERE ZP3_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND ZP3_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( aBrowse, {T_SEGMENTO->ZP3_CODI,; // 01
                              T_SEGMENTO->ZP3_TREG,; // 02
                              T_SEGMENTO->ZP3_NCHA,; // 03
                              T_SEGMENTO->ZP3_PCLI,; // 04
                              T_SEGMENTO->ZP3_PFOR,; // 05
                              T_SEGMENTO->ZP3_DITE,; // 06
                              T_SEGMENTO->ZP3_CLDE,; // 07
                              T_SEGMENTO->ZP3_NSMO,; // 08
                              T_SEGMENTO->ZP3_ETEC,; // 09
                              T_SEGMENTO->ZP3_ESPA}) // 10

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(aBrowse) == 0
              aAdd( aBrowse, { "", "", "", "", "", "", "", "", "", "" })
           Endif

      // #####################################################
      // PD4 - SEGMENTO PD4v0 - COMPOSICAO DA PECA/MATERIAL ##
      // #####################################################
      Case kTipo == 6

           cSegmento := "PD4 - SEGMENTO PD4v0 - COMPOSICAO DA PECA/MATERIAL"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT ZP4_CODI,"
           cSql += "       ZP4_TREG,"
           cSql += "       ZP4_ICLI,"
           cSql += "       ZP4_NITE,"
           cSql += "       ZP4_UNID,"
           cSql += "       ZP4_QUAN,"
           cSql += "       ZP4_ESPA	"
           cSql += "  FROM " + RetSqlName("ZP4")
           cSql += " WHERE ZP4_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND ZP4_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( aBrowse, {T_SEGMENTO->ZP4_CODI,; // 01
                              T_SEGMENTO->ZP4_TREG,; // 02
                              T_SEGMENTO->ZP4_ICLI,; // 03
                              T_SEGMENTO->ZP4_NITE,; // 04
                              T_SEGMENTO->ZP4_UNID,; // 05
                              T_SEGMENTO->ZP4_QUAN,; // 06
                              T_SEGMENTO->ZP4_ESPA}) // 07

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(aBrowse) == 0
              aAdd( aBrowse, { "", "", "", "", "", "", "" })
           Endif

      // ######################################################
      // PD5 - SEGMENTO PD5v0 - DADOS PARA CHAMADA DO KANBAN ##
      // ######################################################
      Case kTipo == 7

           cSegmento := "PD5 - SEGMENTO PD5v0 - DADOS PARA CHAMADA DO KANBAN"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT ZP5_CODI,"
           cSql += "       ZP5_TREG,"
           cSql += "       ZP5_CNPJ,"
           cSql += "       ZP5_NKAN,"
           cSql += "       ZP5_DKAN,"
           cSql += "       ZP5_TCAR,"
           cSql += "       ZP5_NCAR,"
           cSql += "       ZP5_DENT,"
           cSql += "       ZP5_HENT,"
           cSql += "       ZP5_QEMB,"
           cSql += "       ZP5_QENT,"
           cSql += "       ZP5_CEMB,"
           cSql += "       ZP5_CENT,"
           cSql += "       ZP5_PDES,"
           cSql += "       ZP5_AKAN,"
           cSql += "       ZP5_ESPA	"
           cSql += "  FROM " + RetSqlName("ZP5")
           cSql += " WHERE ZP5_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND ZP5_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( aBrowse, {T_SEGMENTO->ZP5_CODI,; // 01
                              T_SEGMENTO->ZP5_TREG,; // 02
                              T_SEGMENTO->ZP5_CNPJ,; // 03
                              T_SEGMENTO->ZP5_NKAN,; // 04
                              T_SEGMENTO->ZP5_DKAN,; // 05
                              T_SEGMENTO->ZP5_TCAR,; // 06
                              T_SEGMENTO->ZP5_NCAR,; // 07
                              T_SEGMENTO->ZP5_DENT,; // 08
                              T_SEGMENTO->ZP5_HENT,; // 09
                              T_SEGMENTO->ZP5_QEMB,; // 10
                              T_SEGMENTO->ZP5_QENT,; // 11
                              T_SEGMENTO->ZP5_CEMB,; // 12
                              T_SEGMENTO->ZP5_CENT,; // 13
                              T_SEGMENTO->ZP5_PDES,; // 14
                              T_SEGMENTO->ZP5_AKAN,; // 15
                              T_SEGMENTO->ZP5_ESPA}) // 16

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(aBrowse) == 0
              aAdd( aBrowse, { "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" })
           Endif

      // #####################################
      // TE1 - SEGMENTO TE1v0 - TEXTO LIVRE ##
      // #####################################
      Case kTipo == 8

           cSegmento := "TE1 - SEGMENTO TE1v0 - TEXTO LIVRE"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""

           cSql := "SELECT ZTE_FILIAL,"
           cSql += "       ZTE_DATA	 , "
           cSql += "       ZTE_HORA	 , "   
           cSql += "       ZTE_USUA	 , "
           cSql += "       ZTE_CODI	 , "
           cSql += "       ZTE_TREG	 , "
           cSql += "       ZTE_LIV1	 , "
           cSql += "       ZTE_LIV2	 , "
           cSql += "       ZTE_LIV3	 , "
           cSql += "       ZTE_ESPA	   "
           cSql += "  FROM " + RetSqlName("ZTE")
           cSql += " WHERE ZTE_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND ZTE_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( aBrowse, { T_SEGMENTO->ZTE_CODI	 ,; // 01
                               T_SEGMENTO->ZTE_TREG	 ,; // 02
                               T_SEGMENTO->ZTE_LIV1	 ,; // 03
                               T_SEGMENTO->ZTE_LIV2	 ,; // 04
                               T_SEGMENTO->ZTE_LIV3	 ,; // 05
                               T_SEGMENTO->ZTE_ESPA	 }) // 06

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(aBrowse) == 0
              aAdd( aBrowse, { "", "", "", "", "", "" })
           Endif

      // #################################################
      // FTP - SEGMENTO FTPv0 - Segmento Final Mensagem ##
      // #################################################
      Case kTipo == 9

           cSegmento := "FTP - SEGMENTO FTPv0 - Segmento Final Mensagem"
           
           If Select("T_SEGMENTO") > 0
              T_SEGMENTO->( dbCloseArea() )
           EndIf

           cSql := ""
           cSql := "SELECT ZFT_FILIAL,"
           cSql += "       ZFT_DATA  ,"
           cSql += "       ZFT_HORA	 ,"
           cSql += "       ZFT_USUA	 ,"
           cSql += "       ZFT_CODI	 ,"
           cSql += "       ZFT_TREG	 ,"
           cSql += "       ZFT_CTRA	 ,"
           cSql += "       ZFT_QREG	 ,"
           cSql += "       ZFT_NVAL	 ,"
           cSql += "       ZFT_CATE	 ,"
           cSql += "       ZFT_ESPA	  "
           cSql += "  FROM " + RetSqlName("ZFT")
           cSql += " WHERE ZFT_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
           cSql += "   AND ZFT_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
           cSql += "   AND D_E_L_E_T_ = ''"

           cSql := ChangeQuery( cSql )
           dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_SEGMENTO", .T., .T. )

           T_SEGMENTO->( DbGoTop() )
           
           WHILE !T_SEGMENTO->( EOF() )
           
              aAdd( aBrowse, { T_SEGMENTO->ZFT_CODI	 ,; // 01
                               T_SEGMENTO->ZFT_TREG	 ,; // 02
                               T_SEGMENTO->ZFT_CTRA	 ,; // 03
                               T_SEGMENTO->ZFT_QREG	 ,; // 04
                               T_SEGMENTO->ZFT_NVAL	 ,; // 05
                               T_SEGMENTO->ZFT_CATE	 ,; // 06
                               T_SEGMENTO->ZFT_ESPA	 }) // 07

              T_SEGMENTO->( DbSkip() )
              
           ENDDO   
           
           If Len(aBrowse) == 0
              aAdd( aBrowse, { "", "", "", "", "", "", "" })
           Endif

   EndCase        

   DEFINE MSDIALOG oDlgD TITLE "EDI - Carga Programação de Peças/Materiais - DIÁRIA" FROM C(183),C(002) TO C(618),C(1000) PIXEL

   @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(150),C(026) PIXEL NOBORDER OF oDlgD

   @ C(032),C(002) GET oMemo1 Var cMemo1 MEMO Size C(495),C(001) PIXEL OF oDlgD

   @ C(036),C(005) MsGet oGet1 Var cSegmento Size C(495),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgD When lChumba
 
//   If aLista[oLista:nAt,01] == "8"
//      @ C(201),C(005) Button "Vincular Produto"            Size C(052),C(012) PIXEL OF oDlgD ACTION( RealizaVinculo("000001", "000005.01 - Harald") )
//   Endif

//   If aLista[oLista:nAt,01] == "2"
//    @ C(201),C(005) Button "Marca Todos"            Size C(052),C(012) PIXEL OF oDlgD ACTION( McCpImp(1) )
//    @ C(201),C(058) Button "Desmarca Todos"         Size C(052),C(012) PIXEL OF oDlgD ACTION( McCpImp(2) )
//    @ C(201),C(005) Button "Gerar Pedidos de Venda" Size C(071),C(012) PIXEL OF oDlgD ACTION( IncluiPVendas() )
//   Endif   

   @ C(201),C(461) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgD ACTION( oDlgD:End() )
              
   // ##########################
   // Desenha o array aBrowse ##
   // ##########################
   Do Case

      Case kTipo == 1

           oBrowse := TCBrowse():New( 065 , 005, 631, 188,,{'Cnt.Interno'      ,;
                                                            'Tipo Reg'         ,;
                                                            'Processo'         ,;
                                                            'Versão'           ,;
                                                            'Cnt.Transmissão'  ,;
                                                            'Geração Mvto'     ,;
                                                            'Transmissor'      ,;
                                                            'Receptor'         ,;
                                                            'Cod.Int.Transm.'  ,;
                                                            'Cod.Int.Receptor' ,;
                                                            'Nome Transmissor' ,;
                                                            'Nome Receptor'    ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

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
                                 aBrowse[oBrowse:nAt,12] }}

      Case kTipo == 2

           oBrowse := TCBrowse():New( 065 , 005, 631, 188,,{"Código Interno"                 ,;
                                                            "Identificacao Tipo de Segmento" ,;
                                                            "Código ITEM DO Cliente"         ,;
                                                            "Código Responsável Embalagem"   ,;
                                                            "Código Item Fornecedor"         ,;
                                                            "Código Local Entrega"           ,;
                                                            "Nº Última Nota Fiscal"          ,;
                                                            "Série Última Nota Fiscal"       ,;
                                                            "Data Última Nota Fiscal"        ,;
                                                            "Qtd. Entrega Acumulada"         ,;
                                                            "Data Última Entrega"            ,;
                                                            "Qtd Casas Decimais"             ,;
                                                            "Outras Necessidades"            ,;
                                                            "Ident. Tipo Programação"        ,;
                                                            "Proposta da Transação"          ,;
                                                            "Unidade Medida Compra"          ,;
                                                            "Código Tipo Fornecimento"       ,;
                                                            "Espaços"                        ,,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )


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
                                 aBrowse[oBrowse:nAt,18] }}

      Case kTipo == 3

           oBrowse := TCBrowse():New( 065 , 005, 631, 188,,{"Código Interno"           ,;
                                                            "Ident.Tipo Segmento"      ,;
                                                            "Código Fabrica Entrega"   ,;
                                                            "Ident. Programa Atual"    ,;
                                                            "Data Programa Atual"      ,;
                                                            "Ident. Programa Anterior" ,;
                                                            "Data Programa Anterior"   ,;
                                                            "Qtd. Necessária Acumulada",;
                                                            "Código Freq. Fornecimento",;
                                                            "Espaços"                  ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )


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
                                 aBrowse[oBrowse:nAt,10] }}

      Case kTipo == 4

           oBrowse := TCBrowse():New( 065 , 005, 631, 188,,{"Controle Interno"    ,;
                                                            "Ident. Tipo Segmento",;
                                                            "Data Entrega Item"   ,;
                                                            "Hora/Min.p/Ent./Emb.",;
                                                            "Qtd. Entrega Item"   ,;
                                                            "Data Entrega Item"   ,;
                                                            "Hora/Min.p/Ent./Emb.",;
                                                            "Qtd. Entrega Item"   ,;
                                                            "Data Entrega Item"   ,;
                                                            "Hora/Min.p/Ent./Emb.",;
                                                            "Qtd. Entrega Item"   ,;
                                                            "Data Entrega Item"   ,;
                                                            "Hora/Min.p/Ent./Emb.",;
                                                            "Qtd. Entrega Item"   ,;
                                                            "Data Entrega Item"   ,;
                                                            "Hora/Min.p/Ent./Emb.",;
                                                            "Qtd. Entrega Item"   ,;
                                                            "Data Entrega Item"   ,;
                                                            "Hora/Min.p/Ent./Emb.",;
                                                            "Qtd. Entrega Item"   ,;
                                                            "Espaços"             ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )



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
                                 aBrowse[oBrowse:nAt,19] ,;
                                 aBrowse[oBrowse:nAt,20] ,;
                                 aBrowse[oBrowse:nAt,21] }}

      Case kTipo == 5

           oBrowse := TCBrowse():New( 065 , 005, 631, 188,,{"Ident. Tipo Segmento"          ,;
                                                            "Nº Chassi Veículo"             ,;
                                                            "Nº Pedido Cliente"             ,;
                                                            "Nº pedido fornecedor"          ,;
                                                            "Descrição do Item na Transação",;
                                                            "Código Local Descarga"         ,;
                                                            "Nº Sequencia Montagem"         ,;
                                                            "Especif. Técnica Modelo"       ,;
                                                            "Espaços"                       ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

           oBrowse:SetArray(aBrowse) 

           oBrowse:bLine := {||{ aBrowse[oBrowse:nAt,01] ,;
                                 aBrowse[oBrowse:nAt,02] ,;
                                 aBrowse[oBrowse:nAt,03] ,;
                                 aBrowse[oBrowse:nAt,04] ,;
                                 aBrowse[oBrowse:nAt,05] ,;
                                 aBrowse[oBrowse:nAt,06] ,;
                                 aBrowse[oBrowse:nAt,07] ,;
                                 aBrowse[oBrowse:nAt,08] ,;
                                 aBrowse[oBrowse:nAt,09] }}

      Case kTipo == 6

           oBrowse := TCBrowse():New( 065 , 005, 631, 188,,{"Código Interno"                ,;
                                                            "Ident. Tipo Segmento"          ,;
                                                            "Código Item Cliente"           ,;
                                                            "Descrição do Item na Transação",;
                                                            "Unidade Medida Compra"         ,;
                                                            "Qtd. Entrega Item"             ,;
                                                            "Espaços"                       ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

           oBrowse:SetArray(aBrowse) 

           oBrowse:bLine := {||{ aBrowse[oBrowse:nAt,01] ,;
                                 aBrowse[oBrowse:nAt,02] ,;
                                 aBrowse[oBrowse:nAt,03] ,;
                                 aBrowse[oBrowse:nAt,04] ,;
                                 aBrowse[oBrowse:nAt,05] ,;
                                 aBrowse[oBrowse:nAt,06] ,;
                                 aBrowse[oBrowse:nAt,07] }}

      Case kTipo == 7

           oBrowse := TCBrowse():New( 065 , 005, 631, 188,,{"Código Interno"            ,;
                                                            "Ident. Tipo Segmento"      ,;
                                                            "CNPJ Operador logístico"   ,;
                                                            "Nº Chamada Kanban"         ,;
                                                            "Data Chamada Kanban"       ,;
                                                            "Tipo Cartão KBE"           ,;
                                                            "Nº Cartão KBE"             ,;
                                                            "Data Entrega Item"         ,;
                                                            "Hora/Min.p/Ent./Embarq."   ,;
                                                            "Qtd Embalagens da Chamada" ,;
                                                            "Qtd Entrega do Item"       ,;
                                                            "Código da Embalagem"       ,;
                                                            "Ciclo de Entrega"          ,;
                                                            "Codigo Ponto Descarga"     ,;
                                                            "Código Almoxarifado Kanban",;
                                                            "Espaços"                   ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )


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
                                 aBrowse[oBrowse:nAt,16] }}


      Case kTipo == 8

           oBrowse := TCBrowse():New( 065 , 005, 631, 188,,{'Cnt.Interno'                 ,;
                                                            'Tipo Reg'                    ,;
                                                            'Texto Livre 1'               ,;
                                                            'Texto Livre 2'               ,;
                                                            'Texto Livre 3'               ,;
                                                            'Espaços'                     ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

           oBrowse:SetArray(aBrowse) 

           oBrowse:bLine := {||{ aBrowse[oBrowse:nAt,01] ,;
                                 aBrowse[oBrowse:nAt,02] ,;
                                 aBrowse[oBrowse:nAt,03] ,;
                                 aBrowse[oBrowse:nAt,04] ,;
                                 aBrowse[oBrowse:nAt,05] ,;
                                 aBrowse[oBrowse:nAt,06] }}

      Case kTipo == 9

           oBrowse := TCBrowse():New( 065 , 005, 631, 188,,{'Cnt.Interno'                  ,;
                                                            'Tipo Reg'                     ,;
                                                            'Nº Controle Transmissão'      ,;
                                                            'Qtd. Registros na Transmissão',;
                                                            'Nº Total de Valores'          ,;
                                                            'Categoria da Operação'        ,;
                                                            'Espaços'                      ,},{20,50,50,50},oDlgD,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

           oBrowse:SetArray(aBrowse) 

           oBrowse:bLine := {||{ aBrowse[oBrowse:nAt,01] ,;
                                 aBrowse[oBrowse:nAt,02] ,;
                                 aBrowse[oBrowse:nAt,03] ,;
                                 aBrowse[oBrowse:nAt,04] ,;
                                 aBrowse[oBrowse:nAt,05] ,;
                                 aBrowse[oBrowse:nAt,06] ,;
                                 aBrowse[oBrowse:nAt,07] }}

   EndCase

   ACTIVATE MSDIALOG oDlgD CENTERED 

Return(.T.)

// #############################################################################
// Função que marca/desmarca todos os campos a serem gerados pedidos de venda ##
// #############################################################################
Static Function McCpImp(kTipo) 

   Local nContar := 0

   For nContar = 1 to Len(aBrowse)
       aBrowse[nContar,01] := IIF(kTipo == 1, .T., .F.)
   Next nContar    
   
Return(.T.)

// #########################################################
// Função que mostra a janela com as legendas do programa ##
// #########################################################
Static Function MostraLegenda()

   Local cMemo1	 := ""
   Local cMemo2	 := ""
   Local oMemo1
   Local oMemo2

   Private oDlgL

   DEFINE MSDIALOG oDlgL TITLE "EDI - Carga Programação de Peças/Materiais" FROM C(178),C(181) TO C(439),C(493) PIXEL

   @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(122),C(030) PIXEL OF oDlgL

   @ C(036),C(002) GET oMemo1 Var cMemo1 MEMO Size C(150),C(001) PIXEL OF oDlgL
   @ C(108),C(002) GET oMemo2 Var cMemo2 MEMO Size C(150),C(001) PIXEL OF oDlgL
   
   @ C(042),C(005) Jpeg FILE "BR_VERDE.PNG"    Size C(009),C(009) PIXEL OF oDlgL

   @ C(055),C(005) Jpeg FILE "BR_AMARELO.PNG"  Size C(009),C(009) PIXEL OF oDlgL
   @ C(068),C(005) Jpeg FILE "BR_PRETO.PNG"    Size C(009),C(009) PIXEL OF oDlgL
   @ C(081),C(005) Jpeg FILE "BR_VERMELHO.PNG" Size C(009),C(009) PIXEL OF oDlgL
   @ C(094),C(005) Jpeg FILE "BR_PINK.PNG"     Size C(009),C(009) PIXEL OF oDlgL

   @ C(042),C(020) Say "Importações realizadas com sucesso"                   Size C(087),C(008) COLOR CLR_BLACK PIXEL OF oDlgL
   @ C(056),C(020) Say "Arquivos já importados anteriormente"                 Size C(088),C(008) COLOR CLR_BLACK PIXEL OF oDlgL
   @ C(069),C(020) Say "Layout de arquivos incorretos"                        Size C(077),C(008) COLOR CLR_BLACK PIXEL OF oDlgL
   @ C(082),C(020) Say "Vínculo de produtos Scania X KLL não cadastrados"     Size C(124),C(008) COLOR CLR_BLACK PIXEL OF oDlgL
   @ C(095),C(020) Say "Tentativas de alterações de itens com OPs já geradas" Size C(128),C(008) COLOR CLR_BLACK PIXEL OF oDlgL

   @ C(112),C(058) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgL ACTION( oDlgl:End() )

   ACTIVATE MSDIALOG oDlgL CENTERED 

Return(.T.)

// #####################################################################################################
// Função que realiza a importação dos dados da planilha de programação de entrega de Peças/materiais ##
// #####################################################################################################
Static Function ImportaProgramacao()

   Local lChumba := .T.
   Local cMemo1	 := ""
   Local oMemo1

   Private cCaminho  := Space(250)
   Private aTipoImpo := {"0 - Selecione o tipo de importação a ser realizada"   ,;
                         "1 - Importação Programação de Peças/Materiais DIÁRIA" ,;
                         "2 - Importação Programação de Peças/Materiais SEMANAL"}
   
   Private oGet1
   Private cComboBx150
   
   Private oDlgI	

   Private nMeter1	 := 0
   Private oMeter1

   cComboBx150 := "2 - Importação Programação de Peças/Materiais SEMANAL"

   DEFINE MSDIALOG oDlgI TITLE "EDI - Carga Programação de Peças/Materiais" FROM C(178),C(181) TO C(424),C(586) PIXEL

   @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(094),C(026) PIXEL OF oDlgI

   @ C(032),C(003) GET oMemo1 Var cMemo1 MEMO Size C(196),C(001) PIXEL OF oDlgI

   @ C(035),C(005) Say "Selecione arquivo a ser importado"   Size C(082),C(008) COLOR CLR_BLACK PIXEL OF oDlgI
   @ C(057),C(005) Say "Tipo de Programação a ser Importada" Size C(093),C(008) COLOR CLR_BLACK PIXEL OF oDlgI
   @ C(079),C(005) Say "Andamento da Importação"             Size C(190),C(008) COLOR CLR_BLACK PIXEL OF oDlgI
	   
   @ C(044),C(005) MsGet    oGet1       Var   cCaminho  Size C(174),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgI When lChumba
   @ C(066),C(005) ComboBox cComboBx150 Items aTipoImpo Size C(191),C(010)                              PIXEL OF oDlgI When lChumba

   @ C(091),C(005) METER oMeter1 VAR nMeter1 Size C(191),C(008) NOPERCENTAGE PIXEL OF oDlgI

   @ C(044),C(182) Button "..."      Size C(014),C(009) PIXEL OF oDlgI ACTION( AbreArquivo() )
   @ C(104),C(062) Button "Importar" Size C(037),C(012) PIXEL OF oDlgI ACTION( ImportaDados() )
   @ C(104),C(101) Button "Voltar"   Size C(037),C(012) PIXEL OF oDlgI ACTION( oDlgI:End() )

   oMeter1:Refresh()
   oMeter1:Set(0)
   oMeter1:SetTotal(100)
   
	ACTIVATE MSDIALOG oDlgI CENTERED 

Return(.T.)

// ############################################################################################
// Função que abre diálogo para usuário selecionar o arquivo a ser utilizado pasra importação ##
// ############################################################################################
Static Function AbreArquivo()

local cTmp := GETMV("ES_EDIENT")

   cCaminho := tFileDialog( "All files (*.*) | All Text files (*.txt) ", 'Selecao de Arquivos',, cTmp, .F., GETF_MULTISELECT )
   
Return(.T.)

// ###################################################################
// Função que realiza a importação dos dados do arquivo selecionado ##
// ###################################################################
Static Function ImportaDados()

   Local cSql          := ""
   Local nContar       := 0
   Local cString       := ""

   Local xCliente       := Space(250)

   Local lTamanholinha  := .T.
   Local lIdentificador := .T.

   Private nControle    := ""
   Private aProdutos    := {}
   Private oDlgVIN

   If MsgYesNo("Confirma a importação dos dados para o arquivo selecionado?")
   Else
      Return(.T.)
   Endif

   If Empty(Alltrim(cCaminho))
      MsgAlert("Atenção!"                                                     + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Arquivo a ser utilizado para importação não foi selecionado." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif

   If Substr(cComboBx150,01,01) == "0"
      MsgAlert("Atenção!"                                         + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Tipo de arquivo a ser importado não selecionado." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif

   // ##############################################################
   // Pesquisa o próximo código de controle interno para inclusão ##
   // ##############################################################
   If Select("T_PROXIMO") > 0
      T_PROXIMO->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT MAX(ZIT_CODI) AS PROXIMO"
   cSql += "  FROM " + RetSqlName("ZIT")
   cSql += " WHERE D_E_L_E_T_ = ''"
   cSql += "   AND ZIT_FILIAL = '" + Alltrim(cFilAnt) + "'"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PROXIMO", .T., .T. )

   If T_PROXIMO->( EOF() )
      nControle := "000001"
   Else
      nControle := Strzero(int(val(T_PROXIMO->PROXIMO)) + 1,6)
   Endif   

   // #####################################################
   // Abre o arquivo selecionado no caminho especificado ##
   // #####################################################
   nHandle := FT_FUse(cCaminho)

   // ####################################################
   // Se houver erro de abertura abandona processamento ##
   // ####################################################
   If nHandle = -1
      MsgAlert("1-Atenção!"                                       + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Houve erro na abertura do arquivo selecionado." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Tente novamente!")
      Return(.T.)
   Endif

   // ##############################
   // Posiciona na primeria linha ##        
   // ##############################
   FT_FGoTop()
 
   // ######################################################
   // Realiza consistência no arquivo antes da importação ##
   // ######################################################
   nLast := FT_FLastRec()

   oMeter1:Refresh()
   oMeter1:Set(0)

   nContar := 0

   While !FT_FEOF()
                              
      nContar := nContar + 1

      oMeter1:Refresh()
      oMeter1:Set(nContar)

      // #####################
      // Lê linha por linha ##
      // #####################
      cBuffer := FT_FReadLn()
                                                     
      // ###############################################
      // Verifica o layout do arquivo se está correto ##
      // ###############################################

      // #########
      // Diária ##
      // #########
      If Substr(cComboBx150,01,01) == "1"

         If Substr(cBuffer,01,03)$("ITP#TE1#FTP#PD1#EP1#PD2#PD3#PD4#PD5")
            If Len(cBuffer) > 128
               lTamanholinha := .F.
               Exit
            Endif
         Else
            lIdentificador := .F.
            Exit
         Endif

      Else
         
         If Substr(cBuffer,01,03)$("ITP#TE1#FTP#PE1#PE2#PE3#PE4#PE5")
            If Len(cBuffer) > 128
               lTamanholinha := .F.
               Exit
            Endif
         Else
            lIdentificador := .F.
            Exit
         Endif
         
      Endif   

      FT_FSKIP()

   Enddo         

   // #######################################################
   // Envia para a função que grava o status da importação ##
   // #######################################################
   If lTamanhoLinha == .F.
      //gravastatusEDI("03")
      MsgAlert("Atenção!"                                                    + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Layout do arquivo selecionado incorreto (Tamanho de linha)." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif   

   If lIdentificador == .F.
      //gravastatusEDI("03")
      If Substr(cComboBx150,01,01) == "1"
         MsgAlert("Atenção!"                                               + chr(13) + chr(10) + chr(13) + chr(10) + ;
                  "Layout do arquivo não é um layout de importação DIÁRIO" + chr(13) + chr(10) + chr(13) + chr(10) + ;
                  "Verifique!")
      Else
         MsgAlert("Atenção!"                                                 + chr(13) + chr(10) + chr(13) + chr(10) + ;
                  "Layout do arquivo não é um layout de importação SEMANAL." + chr(13) + chr(10) + chr(13) + chr(10) + ;
                  "Verifique!")
      Endif       

      Return(.T.)

   Endif   

   // ####################################################
   // Laço que trata o conteúdo do arquivo linha alinha ##
   // ####################################################

   // ##############################
   // Posiciona na primeria linha ##
   // ##############################
   FT_FGoTop()
 
   // ########################################
   // Retorna o número de linhas do arquivo ##
   // ########################################
   nLast := FT_FLastRec()

   oMeter1:Refresh()
   oMeter1:Set(0)

   nContar := 0
   cString := ""
   KLEVAPRODUTO := Space(30)

   While !FT_FEOF()

       nContar := nContar + 1
       
       oMeter1:Refresh()
       oMeter1:Set(nContar)
 
       // #####################
       // Lê linha por linha ##
       // #####################
       cLinha := FT_FReadLn()

       cString := cString + cLinha + chr(13)

       oMeter1:Refresh()
   	   oMeter1:Set(nContar)

       _ident := Substr( cLinha, 01,03 )
                                     
       If Empty(Alltrim(_ident))
          Loop
       Endif
                                                 
       // #####################################
       // ITP - Segmento Inicial da Mensagem ##
       // #####################################
       If _ident == 'ITP'
	  
          // ###########################################################################
          // SEGMENTO ITPv0 - Segmento Inicial Mensagem                               ##
          // ------------------------------------------------------------------------ ##
          // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
          // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
          //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
          //  02  0033  Numero Mensagem Comunicacao     M    A       3    0    4    6 ##
          //  03  0034  Numero da Versao da Mensagem    M    N       2    0    7    8 ##
          //  04  0036  Numero de Controle Movimento    O    N       5    0    9   13 ##
          //  05  0035  Ident. Geracao Movimento        M    N      12    0   14   25 ##
          //  06  0037  Identificacao do Transmissor    M    N      14    0   26   39 ##
          //  07  0038  Identificacao do Receptor       M    N      14    0   40   53 ##
          //  08  0151  Codigo Interno Transmissor      O    A       8    0   54   61 ##
          //  09  0152  Codigo Interno Receptor         O    A       8    0   62   69 ##
          //  10  0243  Nome do Transmissor             O    A      25    0   70   94 ##
          //  11  0244  Nome do Receptor                O    A      25    0   95  119 ##
          //  12  9999  Espaco                          M    A       9    0  120  128 ##
          // ###########################################################################

 	      // ##########################################
 	      // Recolhe informações do segmento inicial ##
 	      // ##########################################
          RecLock("ZIT",.T.)
          ZIT->ZIT_FILIAL := cFilAnt
          ZIT->ZIT_DATA   := DATE()
          ZIT->ZIT_HORA   := TIME()
          ZIT->ZIT_USUA   := CUSERNAME
          ZIT->ZIT_CODI   := nControle
          ZIT->ZIT_TIPO   := IIF(Substr(cComboBx150,01,01) == "1",  "D", "S")
	      ZIT->ZIT_Treg   := Substr(cLinha,001,03)
	      ZIT->ZIT_Proc   := Substr(cLinha,004,03)
	      ZIT->ZIT_Vers   := Substr(cLinha,007,02)
	      ZIT->ZIT_Cont   := Substr(cLinha,009,05)
	      ZIT->ZIT_Gmov   := Substr(cLinha,014,12)
	      ZIT->ZIT_TCom   := Substr(cLinha,026,14)
	      ZIT->ZIT_CRec   := Substr(cLinha,040,14)
	      ZIT->ZIT_ITra   := Substr(cLinha,054,08)
	      ZIT->ZIT_IRec   := Substr(cLinha,062,08)
	      ZIT->ZIT_Ntra   := Substr(cLinha,070,25)
	      ZIT->ZIT_Nrec   := Substr(cLinha,095,25)	  
 	      ZIT->ZIT_Espa   := Substr(cLinha,120,09)	  
          ZIT->ZIT_STAT   := "01"
          ZIT->ZIT_ARQU   := Alltrim(cCaminho)
          MsUnlock()
                                                                                     
          // ########################################################################
          // Pesquisa o código do cliente pela leitura do CNPJ recebido no arquivo ##
          // ########################################################################
          If Select("T_CLIENTE") > 0
             T_CLIENTE->( dbCloseArea() )
          EndIf

          cSql := ""
          cSql := "SELECT A1_COD ,"
          cSql += "       A1_LOJA "
          cSql += "  FROM " + RetSqlName("SA1")
          cSql += " WHERE A1_CGC = '" + Alltrim(Substr(cLinha,26,14)) + "'"
          cSql += "   AND D_E_L_E_T_ = ''"
        
          cSql := ChangeQuery( cSql )
          dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CLIENTE", .T., .T. )
          
          kkk_cliente := IIF(T_CLIENTE->( EOF() ), Space(06), T_CLIENTE->A1_COD )
          kkk_loja    := IIF(T_CLIENTE->( EOF() ), Space(02), T_CLIENTE->A1_LOJA)

       Endif


       // ######################
       // PE1 - DADOS DO ITEM ##
       // ######################
       
       If _ident == 'PE1'

          // ###########################################################################
          // SEGMENTO PE1v0 - DADOS DO ITEM                                           ##
          // ------------------------------------------------------------------------ ##
          // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
          // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
          //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
          //  02  0002  CODIGO DA FABRICA ENTREGA       M    A       3    0    4    6 ##
          //  03  0003  IDENTIFICACAO PROGRAMA ATUAL    M    A       9    0    7   15 ##
          //  04  0004  DATA DO PROGRAMA ATUAL          M    D       6    0   16   21 ##
          //  05  0005  IDENT. DO PROGRAMA ANTERIOR     O    A       9    0   22   30 ##
          //  06  0006  DATA DO PROGRAMA ANTERIOR       O    D       6    0   31   36 ##
          //  07  0007  CODIGO DO ITEM DA KLL           M    A      30    0   37   66 ##
          //  08  0008  CODIGO DO ITEM DO FORNECEDOR    O    A      30    0   67   96 ##
          //  09  0009  NUMERO DO PEDIDO DE COMPRA      M    A      12    0   97  108 ##
          //  10  0010  CODIGO DO LOCAL DE ENTREGA      O    A       5    0  109  113 ##
          //  11  0011  CONTATO NO CLIENTE              O    A      11    0  114  124 ##
          //  12  0019  CODIGO DA UNIDADE DE MEDIDA     M    A       2    0  125  126 ##
          //  13  0022  QUANTIDADE DE CASAS DECIMAIS    O    N       1    0  127  127 ##
          //  14  0074  CODIGO DO TIPO DE FORNECIMENTO  M    A       1    0  128  128 ##
          // ###########################################################################
 	      RecLock("Z1P",.T.)
          Z1P->Z1P_FILIAL := cFilAnt
          Z1P->Z1P_DATA   := DATE()
          Z1P->Z1P_HORA   := TIME()
          Z1P->Z1P_USUA   := CUSERNAME
          Z1P->Z1P_CODI   := nControle
          Z1P->Z1P_Treg   := Substr(cLinha,001,003)	  
  	      Z1P->Z1P_cFab   := Substr(cLinha,004,003)	  
 	      Z1P->Z1P_Ipro   := Substr(cLinha,007,009)	  
 	      Z1P->Z1P_Dpro   := Substr(cLinha,016,006)	  
 	      Z1P->Z1P_Ipan   := Substr(cLinha,022,009)	  
 	      Z1P->Z1P_Dpan   := Substr(cLinha,031,006)	  
 	      Z1P->Z1P_Cite   := Substr(cLinha,037,030)	  
 	      Z1P->Z1P_CFor   := Substr(cLinha,067,030)	  
 	      Z1P->Z1P_Pcom   := Substr(cLinha,097,012)	  
 	      Z1P->Z1P_Cloc   := Substr(cLinha,109,005)	  
 	      Z1P->Z1P_Cont   := Substr(cLinha,114,011)	  
 	      Z1P->Z1P_Unid   := Substr(cLinha,125,002)	  
 	      Z1P->Z1P_Deci   := Substr(cLinha,127,001)	  
 	      Z1P->Z1P_Tfor   := Substr(cLinha,128,001)	  
          Z1P->Z1P_CLIE   := kkk_cliente
          Z1P->Z1P_LOJA   := kkk_loja
          MsUnlock()

          kLevaProduto := Substr(cLinha,037,030)

       Endif
  	     
       // ################################
 	   // PE2 - INFORMAÇÕES DE ENTREGAS ##
 	   // ################################
 	   If _ident == 'PE2'

          // ###########################################################################
          // SEGMENTO PE2v4 - INFORMACOES DE ENTREGAS                                 ##
          // ------------------------------------------------------------------------ ##
          // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
          // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
          //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
          //  02  0012  DATA DA ULTIMA ENTREGA          O    D       6    0    4    9 ##
          //  03  0013  NUMERO DA ULTIMA NOTA FISCAL    O    N       6    0   10   15 ##
          //  04  N154  SERIE ULTIMA NOTA FISCAL        O    A       4    0   16   19 ##
          //  05  0014  DATA DA ULTIMA NOTA FISCAL      O    D       6    0   20   25 ##
          //  06  0015  QUANTIDADE DA ULTIMA ENTREGA    O    N      12    3   26   37 ##
          //  07  0016  QUANTIDADE ENTREGA ACUMULADA    O    N      14    3   38   51 ##
          //  08  0017  QTDE NECESSARIA ACUMULADA       O    N      14    3   52   65 ##
          //  09  0018  QTDE LOTE MINIMO                O    N      12    3   66   77 ##
          //  10  0020  CODIGO FREQUENCIA FORNECIMENTO  O    A       3    0   78   80 ##
          //  11  0030  DATA DA LIBERACAO DA PRODUCAO   O    N       4    0   81   84 ##
          //  12  0031  DATA LIBERACAO MATERIA PRIMA    O    N       4    0   85   88 ##
          //  13  0021  CODIGO DO LOCAL DE DESCARGA     O    A       7    0   89   95 ##
          //  14  0023  IDENT. DO PERIODO DE ENTREGA    O    N       4    0   96   99 ##
          //  15  0153  CODIGO DE SITUACAO DO ITEM      O    A       2    0  100  101 ##
          //  16  0391  IDENT. DO TIPO DE PROGRAMACAO   M    A       1    0  102  102 ##
          //  17  0409  PEDIDO DA REVENDA               O    A      13    0  103  115 ##
          //  18  0433  QUALIFICACAO DA PROGRAMACAO     O    A       1    0  116  116 ##
          //  19  9999  Espaco                          M    A      12    0  117  128 ##
          // ###########################################################################
 	      RecLock("Z2P",.T.)
          Z2P->Z2P_FILIAL := cFilAnt
          Z2P->Z2P_DATA   := DATE()
          Z2P->Z2P_HORA   := TIME()
          Z2P->Z2P_USUA   := CUSERNAME
          Z2P->Z2P_CODI   := nControle
          Z2P->Z2P_PROD   := kLevaProduto
  	      Z2P->Z2P_Treg   := Substr(cLinha,001,003)
  	      Z2P->Z2P_Uent   := Substr(cLinha,004,006)
  	      Z2P->Z2P_Unot   := Substr(cLinha,010,006)
  	      Z2P->Z2P_User   := Substr(cLinha,016,004)
  	      Z2P->Z2P_Dunf   := Substr(cLinha,020,006)
  	      Z2P->Z2P_Qunf   := Substr(cLinha,026,012)
  	      Z2P->Z2P_Quet   := Substr(cLinha,038,014)
  	      Z2P->Z2P_Qnec   := Substr(cLinha,052,014)
  	      Z2P->Z2P_Qlom   := Substr(cLinha,066,012)
  	      Z2P->Z2P_Ffor   := Substr(cLinha,078,003)
  	      Z2P->Z2P_Dlbp   := Substr(cLinha,081,004)
  	      Z2P->Z2P_Dlbm   := Substr(cLinha,085,004)
  	      Z2P->Z2P_Cloc   := Substr(cLinha,089,007)
  	      Z2P->Z2P_Ipet   := Substr(cLinha,096,004)  	        	        	      
  	      Z2P->Z2P_Csit   := Substr(cLinha,100,002)  	        	        	      
  	      Z2P->Z2P_Itpg   := Substr(cLinha,102,001)  	        	        	      
  	      Z2P->Z2P_Prev   := Substr(cLinha,103,013)  	        	        	      
  	      Z2P->Z2P_Qual   := Substr(cLinha,116,001)  	        	        	      
  	      Z2P->Z2P_Espa   := Substr(cLinha,117,012)  	        	        	      
	      MsUnlock()

       Endif   
 
       // ##############################
 	   // PE3 - CRONOGRAMA DE ENTREGA ##
 	   // ##############################
 	   If _ident == 'PE3'

          // ###########################################################################
          // SEGMENTO PE3v0 - CRONOGRAMA DE ENTREGA                                   ##
          // ------------------------------------------------------------------------ ##
          // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
          // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
          //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
          //  02  0024  DATA DE ENTREGA DO ITEM         M    D       6    0    4    9 ##
          //  03  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   10   11 ##
          //  04  0025  QUANTIDADE DE ENTREGA DO ITEM   M    N       9    0   12   20 ##
          //  05  0024  DATA DE ENTREGA DO ITEM         O    D       6    0   21   26 ##
          //  06  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   27   28 ##
          //  07  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0   29   37 ##
          //  08  0024  DATA DE ENTREGA DO ITEM         O    D       6    0   38   43 ##
          //  09  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   44   45 ##
          //  10  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0   46   54 ##
          //  11  0024  DATA DE ENTREGA DO ITEM         O    D       6    0   55   60 ##
          //  12  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   61   62 ##
          //  13  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0   63   71 ##
          //  14  0024  DATA DE ENTREGA DO ITEM         O    D       6    0   72   77 ##
          //  15  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   78   79 ##
          //  16  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0   80   88 ##
          //  17  0024  DATA DE ENTREGA DO ITEM         O    D       6    0   89   94 ##
          //  18  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   95   96 ##
          //  19  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0   97  105 ##
          //  20  0024  DATA DE ENTREGA DO ITEM         O    D       6    0  106  111 ##
          //  21  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0  112  113 ##
          //  22  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0  114  122 ##
          //  23  9999  Espaco                          M    A       6    0  123  128 ##
          // ###########################################################################
 	      RecLock("Z3P",.T.)
          Z3P->Z3P_FILIAL := cFilAnt
          Z3P->Z3P_DATA   := DATE()
          Z3P->Z3P_HORA   := TIME()
          Z3P->Z3P_USUA   := CUSERNAME
          Z3P->Z3P_CODI   := nControle
          Z3P->Z3P_PROD   := kLevaProduto
  	      Z3P->Z3P_Treg   := Substr(cLinha,001,003)
  	      Z3P->Z3P_Dent1  := Substr(cLinha,004,006)
  	      Z3P->Z3P_Hent1  := Substr(cLinha,010,002)
  	      Z3P->Z3P_Qent1  := Substr(cLinha,012,009)
  	      Z3P->Z3P_Dent2  := Substr(cLinha,021,006)
  	      Z3P->Z3P_Hent2  := Substr(cLinha,027,002)
  	      Z3P->Z3P_Qent2  := Substr(cLinha,029,009)
  	      Z3P->Z3P_Dent3  := Substr(cLinha,038,006)
  	      Z3P->Z3P_Hent3  := Substr(cLinha,044,002)
  	      Z3P->Z3P_Qent3  := Substr(cLinha,046,009)
  	      Z3P->Z3P_Dent4  := Substr(cLinha,055,006)
  	      Z3P->Z3P_Hent4  := Substr(cLinha,061,002)
  	      Z3P->Z3P_Qent4  := Substr(cLinha,063,009)
  	      Z3P->Z3P_Dent5  := Substr(cLinha,072,006)
  	      Z3P->Z3P_Hent5  := Substr(cLinha,078,002)
  	      Z3P->Z3P_Qent5  := Substr(cLinha,080,009)
  	      Z3P->Z3P_Dent6  := Substr(cLinha,089,006)
  	      Z3P->Z3P_Hent6  := Substr(cLinha,095,002)
  	      Z3P->Z3P_Qent6  := Substr(cLinha,097,009)
  	      Z3P->Z3P_Dent7  := Substr(cLinha,106,006)
  	      Z3P->Z3P_Hent7  := Substr(cLinha,112,002)
  	      Z3P->Z3P_Qent7  := Substr(cLinha,114,009)
  	      Z3P->Z3P_Espa   := Substr(cLinha,123,006)
	      MsUnlock()
  	     
  	   Endif   
  	       	     
       // #####################################
 	   // PE5 - COMPLEMENTO PROGRAMA ENTREGA ##
 	   // #####################################
 	   If _ident == 'PE5'

          // ###########################################################################
          // SEGMENTO PE5v1 - COMPLEMENTO PROGRAMA ENTREGA                            ##
          // ------------------------------------------------------------------------ ##
          // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
          // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
          //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
          //  02  0368  DATA INICIO ENTREGA ITEM        O    D       6    0    4    9 ##
          //  03  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   10   10 ##
          //  04  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   11   19 ##
          //  05  0368  DATA INICIO ENTREGA ITEM        O    D       6    0   20   25 ##
          //  06  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   26   26 ##
          //  07  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   27   35 ##
          //  08  0368  DATA INICIO ENTREGA ITEM        O    D       6    0   36   41 ##
          //  09  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   42   42 ##
          //  10  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   43   51 ##
          //  11  0368  DATA INICIO ENTREGA ITEM        O    D       6    0   52   57 ##
          //  12  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   58   58 ##
          //  13  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   59   67 ##
          //  14  0368  DATA INICIO ENTREGA ITEM        O    D       6    0   68   73 ##
          //  15  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   74   74 ##
          //  16  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   75   83 ##
          //  17  0368  DATA INICIO ENTREGA ITEM        O    D       6    0   84   89 ##
          //  18  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   90   90 ##
          //  19  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   91   99 ##
          //  20  0368  DATA INICIO ENTREGA ITEM        O    D       6    0  100  105 ##
          //  21  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0  106  106 ##
          //  22  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0  107  115 ##
          //  23  9999  Espaco                          M    A      13    0  116  128 ##
          // ###########################################################################                                                                                   
 	      RecLock("Z5P",.T.)
          Z5P->Z5P_FILIAL := cFilAnt
          Z5P->Z5P_DATA   := DATE()
          Z5P->Z5P_HORA   := TIME()
          Z5P->Z5P_USUA   := CUSERNAME
          Z5P->Z5P_CODI   := nControle
          Z5P->Z5P_PROD   := kLevaProduto
  	      Z5P->Z5P_Treg   := Substr(cLinha,001,003)
  	      Z5P->Z5P_Dc01   := Substr(cLinha,004,006)
  	      Z5P->Z5P_Ip01   := Substr(cLinha,010,001)
  	      Z5P->Z5P_Ia01   := Substr(cLinha,011,009)
  	      Z5P->Z5P_Dc02   := Substr(cLinha,020,006)
  	      Z5P->Z5P_Ip02   := Substr(cLinha,026,001)
  	      Z5P->Z5P_Ia02   := Substr(cLinha,027,009)
  	      Z5P->Z5P_Dc03   := Substr(cLinha,036,006)
  	      Z5P->Z5P_Ip03   := Substr(cLinha,042,001)
  	      Z5P->Z5P_Ia03   := Substr(cLinha,043,009)
  	      Z5P->Z5P_Dc04   := Substr(cLinha,052,006)
  	      Z5P->Z5P_Ip04   := Substr(cLinha,058,001)
  	      Z5P->Z5P_Ia04   := Substr(cLinha,059,009)
  	      Z5P->Z5P_Dc05   := Substr(cLinha,068,006)   
  	      Z5P->Z5P_Ip05   := Substr(cLinha,074,001)
  	      Z5P->Z5P_Ia05   := Substr(cLinha,075,009)
  	      Z5P->Z5P_Dc06   := Substr(cLinha,084,006)
  	      Z5P->Z5P_Ip06   := Substr(cLinha,090,001)
  	      Z5P->Z5P_Ia06   := Substr(cLinha,091,009)
  	      Z5P->Z5P_Dc07   := Substr(cLinha,100,006)
  	      Z5P->Z5P_Ip07   := Substr(cLinha,106,001)
  	      Z5P->Z5P_Ia07   := Substr(cLinha,107,009)
  	      Z5P->Z5P_Espa   := Substr(cLinha,116,013)
	      MsUnlock()
  	     
  	   Endif   

       // ###########################
 	   // PE4 - DADOS DA EMBALAGEM ##
 	   // ###########################
 	   If _ident == 'PE4'

          // ###########################################################################
          // SEGMENTO PE4v0 - DADOS DA EMBALAGEM                                      ##
          // ------------------------------------------------------------------------ ##
          // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
          // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
          //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
          //  02  0026  IDENT. EMBALAGEM SEC. CLIENTE   M    A      30    0    4   33 ##
          //  03  0027  IDENT. EMBALAGEM SEC. FORNEC.   O    A      30    0   34   63 ##
          //  04  0028  CAPACIDADE EMBALAGEM SECUND.    O    N      12    3   64   75 ##
          //  05  0041  IDENT. EMBALAGEM PRIMARIA FOR.  O    A      30    0   76  105 ##
          //  06  0072  CAPACIDADE EMB. PRIMARIA FORN.  O    N      12    3  106  117 ##
          //  07  0069  CODIGO RESPONSAVEL EMBALAGEM    O    A       1    0  118  118 ##
          //  08  9999  Espaco                          M    A      10    0  119  128 ##
          // ###########################################################################
 	      RecLock("Z4P",.T.)
          Z4P->Z4P_FILIAL := cFilAnt
          Z4P->Z4P_DATA   := DATE()
          Z4P->Z4P_HORA   := TIME()
          Z4P->Z4P_USUA   := CUSERNAME
          Z4P->Z4P_CODI   := nControle
          Z4P->Z4P_PROD   := kLevaProduto
  	      Z4P->Z4P_Treg   := Substr(cLinha,001,003)
  	      Z4P->Z4P_Iemc   := Substr(cLinha,004,030)
  	      Z4P->Z4P_Iemf   := Substr(cLinha,034,030)
  	      Z4P->Z4P_Cemb   := Substr(cLinha,064,012)
  	      Z4P->Z4P_Iepr   := Substr(cLinha,076,030)
  	      Z4P->Z4P_Cepr   := Substr(cLinha,106,012)
  	      Z4P->Z4P_Crem   := Substr(cLinha,118,001)
  	      Z4P->Z4P_Espa   := Substr(cLinha,119,010)
	      MsUnlock()

  	   Endif   
  	      
       // ####################
 	   // TE1 - Texto Livre ##
 	   // ####################
 	   If _ident == 'TE1'

          // ###########################################################################
          // SEGMENTO TE1v0 - TEXTO LIVRE                                             ##
          // ------------------------------------------------------------------------ ##
          // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
          // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
          //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
          //  02  0029  TEXTO LIVRE INFORMATIVO         M    A      40    0    4   43 ##
          //  03  0029  TEXTO LIVRE INFORMATIVO         O    A      40    0   44   83 ##
          //  04  0029  TEXTO LIVRE INFORMATIVO         O    A      40    0   84  123 ##
          //  05  9999  Espaco                          M    A       5    0  124  128 ##
          // ###########################################################################
 	      RecLock("ZTE",.T.)
          ZTE->ZTE_FILIAL := cFilAnt
          ZTE->ZTE_DATA   := DATE()
          ZTE->ZTE_HORA   := TIME()
          ZTE->ZTE_USUA   := CUSERNAME
          ZTE->ZTE_CODI   := nControle
          ZTE->ZTE_PROD   := kLevaProduto
  	      ZTE->ZTE_Treg   := Substr(cLinha,001,003)
  	      ZTE->ZTE_Liv1   := Substr(cLinha,004,040)
  	      ZTE->ZTE_Liv2   := Substr(cLinha,044,040)
  	      ZTE->ZTE_Liv3   := Substr(cLinha,084,040)
  	      ZTE->ZTE_Espa   := Substr(cLinha,124,005)
	      MsUnlock()
  	     
  	   Endif
  	  
       // #####################################
 	   // FTP - Término Transmissão Processo ##
 	   // #####################################
 	   If _ident == 'FTP'

          // ###########################################################################
          // SEGMENTO FTPv0 - Segmento Final Mensagem                                 ##
          // ------------------------------------------------------------------------ ##
          // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
          // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
          //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
          //  02  0036  Numero de Controle Movimento    O    N       5    0    4    8 ##
          //  03  0039  Quantidade de Segmentos         M    N       9    0    9   17 ##
          //  04  0245  Numero Total de Valores         O    N      17    2   18   34 ##
          //  05  0201  Categoria da Operacao           O    A       1    0   35   35 ##
          //  06  9999  Espaco                          M    A      93    0   36  128 ##
          // ###########################################################################
 	      RecLock("ZFT",.T.)
          ZFT->ZFT_FILIAL := cFilAnt
          ZFT->ZFT_DATA   := DATE()
          ZFT->ZFT_HORA   := TIME()
          ZFT->ZFT_USUA   := CUSERNAME
          ZFT->ZFT_CODI   := nControle
  	      ZFT->ZFT_TREG   := Substr(cLinha,001,003)
  	      ZFT->ZFT_CTRA   := Substr(cLinha,004,005)
  	      ZFT->ZFT_QREG   := Substr(cLinha,009,009)
  	      ZFT->ZFT_NVAL   := Substr(cLinha,018,017)
  	      ZFT->ZFT_CATE   := Substr(cLinha,035,001)
  	      ZFT->ZFT_ESPA   := Substr(cLinha,036,093)
	      MsUnlock()

        Endif   

        // ###################################
        // Lê o próximo registro do arquivo ##
        // ###################################
        FT_FSKIP()

   Enddo

   // ##########################################################################################
   // Verifica se os produtos do fornecedor está cadastrados na tebale de Produtos X Clientes ##
   // ##########################################################################################
   If Substr(cComboBx3,01,01) == "2"

      If Select("T_PRODUTOS") > 0
         T_PRODUTOS->( dbCloseArea() )
      EndIf

      cSql := ""
      cSql := "SELECT Z1P.Z1P_FILIAL,"
      cSql += "       Z1P.Z1P_CODI	,"
      cSql += "       Z1P.Z1P_CITE	,"
      cSql += "       Z1P.Z1P_CFOR	,"
      cSql += "	      Z1P.Z1P_CLIE  ,"
      cSql += "	      Z1P.Z1P_LOJA  ,"  
      cSql += "       SA1.A1_NOME    "
      cSql += "  FROM " + RetSqlName("Z1P") + " Z1P, "
      cSql += "       " + RetSqlName("SA1") + " SA1  "
      cSql += " WHERE Z1P.Z1P_FILIAL = '" + Alltrim(cFilAnt)   + "'"
      cSql += "   AND Z1P.Z1P_CODI   = '" + Alltrim(nControle) + "'"
      cSql += "   AND Z1P.D_E_L_E_T_ = ''"          
      cSql += "   AND SA1.A1_COD     = Z1P.Z1P_CLIE"
      cSql += "   AND SA1.A1_LOJA    = Z1P.Z1P_LOJA"
      cSql += "   AND SA1.D_E_L_E_T_ = ''"

      cSql := ChangeQuery( cSql )
      dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PRODUTOS", .T., .T. )

      aProdutos := {}

      T_PRODUTOS->( DbGoTop() )
   
      WHILE !T_PRODUTOS->( EOF() )
 
         If Select("T_RELACAO") > 0
            T_RELACAO->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql := "SELECT A7_FILIAL ,"
         cSql += "       A7_CLIENTE,"	
         cSql += "       A7_LOJA   ,"	
         cSql += "       A7_PRODUTO,"
         cSql += "       A7_CODCLI ,"	
         cSql += "       A7_DESCCLI,"	
         cSql += "       A7_UMNFE	 "
         cSql += "  FROM " + RetSqlName("SA7")
         cSql += " WHERE A7_CODCLI  = '" + Alltrim(T_PRODUTOS->Z1P_CITE) + "'"
         cSql += "   AND A7_CLIENTE = '" + Alltrim(T_PRODUTOS->Z1P_CLIE) + "'"
         cSql += "   AND A7_LOJA    = '" + Alltrim(T_PRODUTOS->Z1P_LOJA) + "'"
         cSql += "   AND A7_CODCLI  = '" + Alltrim(T_PRODUTOS->Z1P_CITE) + "'"
         cSql += "   AND D_E_L_E_T_ = ''"      

         cSql := ChangeQuery( cSql )
         dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_RELACAO", .T., .T. )

         If T_RELACAO->( EOF() )
            xCliente   := Alltrim(T_PRODUTOS->Z1P_CLIE) + "." + Alltrim(T_PRODUTOS->Z1P_LOJA) + " - " + Alltrim(T_PRODUTOS->A1_NOME)
            xCProtheus := IIF(Empty(Alltrim(T_PRODUTOS->Z1P_CITE)), "", T_PRODUTOS->Z1P_CITE)
            xNProtheus := IIF(Empty(Alltrim(T_PRODUTOS->Z1P_CITE)), "", Posicione( "SB1", 1, xFilial("SB1") + xCProtheus, "B1_DESC"))
            aAdd( aProdutos, { xCProtheus ,; // 01 - Código do produto do fornecedor
                               xNProtheus ,; // 02 - Descrição do produto do fornecedor
                               ""         ,; // 03 - Código do produto no Protheus
                               ""         ,; // 04 - Descrição do produto no Protheus
                               "N"        }) // 05 - Indica se o produto foi vinculado na tabela SA7
         Endif
      
         T_PRODUTOS->( DbSkip() )
      
      ENDDO
                                                                                                                           
      // #####################################################################################################################      
      // Se array aProdutos vazio significa que não existe produtos com falta de vínculo na tabela SA7 (Produtos X Cliente) ##
      // #####################################################################################################################
      If Len(aProdutos) == 0
      Else
         // ##################################################################################
         // Envia para a função que vicnula produtos do Protheus com produtos do fornecedor ##
         // ##################################################################################
         RealizaVinculo(nControle, xCLiente, 1)
      Endif
                                                
      // ##########################################
      // Envia para a função que grava os status ##
      // ##########################################
      GStatusZITZ1P(nControle)
   Endif   

   oDlgI:End()

   // ####################################################################################
   // Dispara a pesquisa novamente para atualizar a tela depois da importação dos dados ##
   // ####################################################################################
   PsqdadosEDI()

Return(.T.)  	     

// ###################################################################
// Função que realiza a importação dos dados do arquivo selecionado ##
// ###################################################################
Static Function xxxxxxImportaDados()

   Local cSql          := ""
   Local nContar       := 0
   Local cString       := ""

   Local xCliente       := Space(250)

   Local lTamanholinha  := .T.
   Local lIdentificador := .T.

   Private nControle    := ""
   Private aProdutos    := {}
   Private oDlgVIN

   If MsgYesNo("Confirma a geração de pedidos de venda para os itens pesquisados?")
   Else
      Return(.T.)
   Endif

   If Empty(Alltrim(cCaminho))
      MsgAlert("Atenção!"                                                     + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Arquivo a ser utilizado para importação não foi selecionado." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif

   If Substr(cComboBx150,01,01) == "0"
      MsgAlert("Atenção!"                                         + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Tipo de arquivo a ser importado não selecionado." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif

   // ##############################################################
   // Pesquisa o próximo código de controle interno para inclusão ##
   // ##############################################################
   If Select("T_PROXIMO") > 0
      T_PROXIMO->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT MAX(ZIT_CODI) AS PROXIMO"
   cSql += "  FROM " + RetSqlName("ZIT")
   cSql += " WHERE D_E_L_E_T_ = ''"
   cSql += "   AND ZIT_FILIAL = '" + Alltrim(cFilAnt) + "'"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PROXIMO", .T., .T. )

   If T_PROXIMO->( EOF() )
      nControle := "000001"
   Else
      nControle := Strzero(int(val(T_PROXIMO->PROXIMO)) + 1,6)
   Endif   

   // #####################################################
   // Abre o arquivo selecionado no caminho especificado ##
   // #####################################################
   nHandle := FT_FUse(cCaminho)

   // ####################################################
   // Se houver erro de abertura abandona processamento ##
   // ####################################################
   If nHandle = -1
      MsgAlert("2-Atenção!"                                       + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Houve erro na abertura do arquivo selecionado." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Tente novamente!")
      Return(.T.)
   Endif

   // ##############################
   // Posiciona na primeria linha ##        
   // ##############################
   FT_FGoTop()
 
   // ######################################################
   // Realiza consistência no arquivo antes da importação ##
   // ######################################################
   nLast := FT_FLastRec()

   oMeter1:Refresh()
   oMeter1:Set(0)

   nContar := 0

   While !FT_FEOF()
                              
      nContar := nContar + 1

      oMeter1:Refresh()
      oMeter1:Set(nContar)

      // #####################
      // Lê linha por linha ##
      // #####################
      cBuffer := FT_FReadLn()
                                                     
      // ###############################################
      // Verifica o layout do arquivo se está correto ##
      // ###############################################

      // #########
      // Diária ##
      // #########
      If Substr(cComboBx150,01,01) == "1"

         If Substr(cBuffer,01,03)$("ITP#TE1#FTP#PD1#EP1#PD2#PD3#PD4#PD5")
            If Len(cBuffer) > 128
               lTamanholinha := .F.
               Exit
            Endif
         Else
            lIdentificador := .F.
            Exit
         Endif

      Else
         
         If Substr(cBuffer,01,03)$("ITP#TE1#FTP#PE1#PE2#PE3#PE4#PE5")
            If Len(cBuffer) > 128
               lTamanholinha := .F.
               Exit
            Endif
         Else
            lIdentificador := .F.
            Exit
         Endif
         
      Endif   

      FT_FSKIP()

   Enddo         

   // #######################################################
   // Envia para a função que grava o status da importação ##
   // #######################################################
   If lTamanhoLinha == .F.
      //gravastatusEDI("03")
      MsgAlert("Atenção!"                                                    + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Layout do arquivo selecionado incorreto (Tamanho de linha)." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif   

   If lIdentificador == .F.
      //gravastatusEDI("03")
      If Substr(cComboBx150,01,01) == "1"
         MsgAlert("Atenção!"                                               + chr(13) + chr(10) + chr(13) + chr(10) + ;
                  "Layout do arquivo não é um layout de importação DIÁRIO" + chr(13) + chr(10) + chr(13) + chr(10) + ;
                  "Verifique!")
      Else
         MsgAlert("Atenção!"                                                 + chr(13) + chr(10) + chr(13) + chr(10) + ;
                  "Layout do arquivo não é um layout de importação SEMANAL." + chr(13) + chr(10) + chr(13) + chr(10) + ;
                  "Verifique!")
      Endif       

      Return(.T.)

   Endif   

   // ####################################################
   // Laço que trata o conteúdo do arquivo linha alinha ##
   // ####################################################

   // ##############################
   // Posiciona na primeria linha ##
   // ##############################
   FT_FGoTop()
 
   // ########################################
   // Retorna o número de linhas do arquivo ##
   // ########################################
   nLast := FT_FLastRec()

   oMeter1:Refresh()
   oMeter1:Set(0)

   nContar := 0
   cString := ""

   While !FT_FEOF()

       nContar := nContar + 1
       
       oMeter1:Refresh()
       oMeter1:Set(nContar)
 
       // #####################
       // Lê linha por linha ##
       // #####################
       cLinha := FT_FReadLn()

       cString := cString + cLinha + chr(13)

       oMeter1:Refresh()
   	   oMeter1:Set(nContar)

       _ident := Substr( cLinha, 01,03 )
                                     
       If Empty(Alltrim(_ident))
          Loop
       Endif
                                                 
       // #####################################
       // ITP - Segmento Inicial da Mensagem ##
       // #####################################
       If _ident == 'ITP'
	  
          // ###########################################################################
          // SEGMENTO ITPv0 - Segmento Inicial Mensagem                               ##
          // ------------------------------------------------------------------------ ##
          // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
          // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
          //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
          //  02  0033  Numero Mensagem Comunicacao     M    A       3    0    4    6 ##
          //  03  0034  Numero da Versao da Mensagem    M    N       2    0    7    8 ##
          //  04  0036  Numero de Controle Movimento    O    N       5    0    9   13 ##
          //  05  0035  Ident. Geracao Movimento        M    N      12    0   14   25 ##
          //  06  0037  Identificacao do Transmissor    M    N      14    0   26   39 ##
          //  07  0038  Identificacao do Receptor       M    N      14    0   40   53 ##
          //  08  0151  Codigo Interno Transmissor      O    A       8    0   54   61 ##
          //  09  0152  Codigo Interno Receptor         O    A       8    0   62   69 ##
          //  10  0243  Nome do Transmissor             O    A      25    0   70   94 ##
          //  11  0244  Nome do Receptor                O    A      25    0   95  119 ##
          //  12  9999  Espaco                          M    A       9    0  120  128 ##
          // ###########################################################################

 	      // ##########################################
 	      // Recolhe informações do segmento inicial ##
 	      // ##########################################
          RecLock("ZIT",.T.)
          ZIT->ZIT_FILIAL := cFilAnt
          ZIT->ZIT_DATA   := DATE()
          ZIT->ZIT_HORA   := TIME()
          ZIT->ZIT_USUA   := CUSERNAME
          ZIT->ZIT_CODI   := nControle
          ZIT->ZIT_TIPO   := IIF(Substr(cComboBx150,01,01) == "1",  "D", "S")
	      ZIT->ZIT_Treg   := Substr(cLinha,001,03)
	      ZIT->ZIT_Proc   := Substr(cLinha,004,03)
	      ZIT->ZIT_Vers   := Substr(cLinha,007,02)
	      ZIT->ZIT_Cont   := Substr(cLinha,009,05)
	      ZIT->ZIT_Gmov   := Substr(cLinha,014,12)
	      ZIT->ZIT_TCom   := Substr(cLinha,026,14)
	      ZIT->ZIT_CRec   := Substr(cLinha,040,14)
	      ZIT->ZIT_ITra   := Substr(cLinha,054,08)
	      ZIT->ZIT_IRec   := Substr(cLinha,062,08)
	      ZIT->ZIT_Ntra   := Substr(cLinha,070,25)
	      ZIT->ZIT_Nrec   := Substr(cLinha,095,25)	  
 	      ZIT->ZIT_Espa   := Substr(cLinha,120,09)	  
          ZIT->ZIT_STAT   := "01"
          ZIT->ZIT_ARQU   := Alltrim(cCaminho)
          MsUnlock()
                                                                                     
          // ########################################################################
          // Pesquisa o código do cliente pela leitura do CNPJ recebido no arquivo ##
          // ########################################################################
          If Select("T_CLIENTE") > 0
             T_CLIENTE->( dbCloseArea() )
          EndIf

          cSql := ""
          cSql := "SELECT A1_COD ,"
          cSql += "       A1_LOJA "
          cSql += "  FROM " + RetSqlName("SA1")
          cSql += " WHERE A1_CGC = '" + Alltrim(Substr(cLinha,26,14)) + "'"
          cSql += "   AND D_E_L_E_T_ = ''"
        
          cSql := ChangeQuery( cSql )
          dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CLIENTE", .T., .T. )
          
          kkk_cliente := IIF(T_CLIENTE->( EOF() ), Space(06), T_CLIENTE->A1_COD )
          kkk_loja    := IIF(T_CLIENTE->( EOF() ), Space(02), T_CLIENTE->A1_LOJA)
          
       Endif

       If Substr(cComboBx150,01,01) == "1"
       
          // ################################################
          // PD1 - SEGMENTO PD1v2 - PROG. DE PECA/MATERIAL ##
          // ################################################
          If _ident == 'PD1'

             // ###########################################################################
             // SEGMENTO PD1v2 - PROG. DE PECA/MATERIAL                                  ##
             // ------------------------------------------------------------------------ ##
             // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
             // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
             //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
             //  02  0007  CODIGO DO ITEM DO CLIENTE       M    A      30    0    4   33 ##
             //  03  0069  CODIGO RESPONSAVEL EMBALAGEM    O    A       1    0   34   34 ##
             //  04  0008  CODIGO DO ITEM DO FORNECEDOR    O    A      30    0   35   64 ##
             //  05  0010  CODIGO DO LOCAL DE ENTREGA      M    A       5    0   65   69 ##
             //  06  0013  NUMERO DA ULTIMA NOTA FISCAL    O    N       6    0   70   75 ##
             //  07  N154  SERIE ULTIMA NOTA FISCAL        O    A       4    0   76   79 ##
             //  08  0014  DATA DA ULTIMA NOTA FISCAL      O    D       6    0   80   85 ##
             //  09  0016  QUANTIDADE ENTREGA ACUMULADA    O    N      14    3   86   99 ##
             //  10  0012  DATA DA ULTIMA ENTREGA          O    D       6    0  100  105 ##
             //  11  0022  QUANTIDADE DE CASAS DECIMAIS    M    N       1    0  106  106 ##
             //  12  0185  OUTRAS NECESSIDADES             O    N       9    0  107  115 ##
             //  13  0391  IDENT. DO TIPO DE PROGRAMACAO   M    A       1    0  116  116 ##
             //  14  0398  PROPOSITO DA TRANSACAO          O    A       2    0  117  118 ##
             //  15  0121  UNIDADE MEDIDA COMPRA           O    A       2    0  119  120 ##
             //  16  0074  CODIGO DO TIPO DE FORNECIMENTO  M    A       1    0  121  121 ##
             //  17  9999  Espaco                          M    A       7    0  122  128 ##
             // ###########################################################################
             RecLock("ZP1",.T.)
             ZP1->ZP1_FILIAL := cFilAnt	
             ZP1->ZP1_CODI	 := nControle 
             ZP1->ZP1_DATA	 := Date()
             ZP1->ZP1_HORA	 := Time()
             ZP1->ZP1_USUA	 := cUserName
             ZP1->ZP1_TREG	 := Substr(cLinha,001,03)
             ZP1->ZP1_ICLI	 := Substr(cLinha,004,30)
             ZP1->ZP1_REMB	 := Substr(cLinha,034,01)
             ZP1->ZP1_IFOR	 := Substr(cLinha,035,30)
             ZP1->ZP1_LDES	 := Substr(cLinha,065,05)
             ZP1->ZP1_UNOT	 := Substr(cLinha,070,06)
             ZP1->ZP1_USER	 := Substr(cLinha,076,04)
             ZP1->ZP1_UDAT	 := Substr(cLinha,080,06)
             ZP1->ZP1_QENT	 := Substr(cLinha,086,14)
             ZP1->ZP1_DUEM	 := Substr(cLinha,100,06)
             ZP1->ZP1_QDEC	 := Substr(cLinha,106,01)
             ZP1->ZP1_ONEC	 := Substr(cLinha,107,09)
             ZP1->ZP1_TPRO	 := Substr(cLinha,116,01)
             ZP1->ZP1_PTRA	 := Substr(cLinha,117,02)
             ZP1->ZP1_UMED	 := Substr(cLinha,119,02)
             ZP1->ZP1_TFOR	 := Substr(cLinha,121,01)
             ZP1->ZP1_ESPA	 := Substr(cLinha,122,07)
             MsUnlock()
             
          Endif
             
          // ########################################################
          // PD2 - SEGMENTO PD2v0 - CRONOGRAMA DE ENTREGA/EMBARQUE ##
          // ########################################################
          If _ident == 'PD2'

             RecLock("ZP2",.T.)
             ZP2->ZP2_FILIAL := cFilAnt
             ZP2->ZP2_DATA	 := Date()
             ZP2->ZP2_HORA	 := Time()
             ZP2->ZP2_CODI	 := nControle
             ZP2->ZP2_USUA	 := cUserName
             ZP2->ZP2_TREG	:= Substr(cLinha,001,03)
             ZP2->ZP2_DENT1	:= Substr(cLinha,004,06)
             ZP2->ZP2_HENT1	:= Substr(cLinha,010,04)
             ZP2->ZP2_QENT1	:= Substr(cLinha,014,09)
             ZP2->ZP2_DENT2	:= Substr(cLinha,023,06)
             ZP2->ZP2_HENT2	:= Substr(cLinha,029,04)
             ZP2->ZP2_QENT2	:= Substr(cLinha,033,09)
             ZP2->ZP2_DENT3	:= Substr(cLinha,042,06)
             ZP2->ZP2_HENT3	:= Substr(cLinha,048,04)
             ZP2->ZP2_QENT3	:= Substr(cLinha,052,09)
             ZP2->ZP2_DENT4	:= Substr(cLinha,061,06)
             ZP2->ZP2_HENT4	:= Substr(cLinha,067,04)
             ZP2->ZP2_QENT4	:= Substr(cLinha,071,09)
             ZP2->ZP2_DENT5	:= Substr(cLinha,080,06)
             ZP2->ZP2_HENT5	:= Substr(cLinha,086,04)
             ZP2->ZP2_QENT5	:= Substr(cLinha,090,09)
             ZP2->ZP2_DENT6	:= Substr(cLinha,099,06)
             ZP2->ZP2_HENT6	:= Substr(cLinha,105,04)
             ZP2->ZP2_QENT6	:= Substr(cLinha,109,09)
             ZP2->ZP2_ESPA	:= Substr(cLinha,118,11)
             MsUnlock()

          Endif

          // #######################################################
          // PD3 - SEGMENTO PD3v2 - ESPECIFICACAO P/ ENTREGA PECA ##
          // #######################################################
          If _ident == 'PD3'

             RecLock("ZP3",.T.)
             ZP3->ZP3_FILIAL := cFilAnt	
             ZP3->ZP3_DATA	 := Date()
             ZP3->ZP3_HORA	 := Time()
             ZP3->ZP3_USUA	 := cUserName
             ZP3->ZP3_CODI	 := nControle
             ZP3->ZP3_TREG	 := Substr(cLinha,001,03)
             ZP3->ZP3_NCHA	 := Substr(cLinha,004,21)
             ZP3->ZP3_PCLI	 := Substr(cLinha,025,12)
             ZP3->ZP3_PFOR	 := Substr(cLinha,037,15)
             ZP3->ZP3_DITE	 := Substr(cLinha,052,25)
             ZP3->ZP3_CLDE	 := Substr(cLinha,077,07)
             ZP3->ZP3_NSMO	 := Substr(cLinha,084,10)
             ZP3->ZP3_ETEC	 := Substr(cLinha,094,25)
             ZP3->ZP3_ESPA	 := Substr(cLinha,119,10)
             MsUnlock()
             
          Endif
             
          // #####################################################
          // PD4 - SEGMENTO PD4v0 - COMPOSICAO DA PECA/MATERIAL ##
          // #####################################################
          If _ident == 'PD4'

             RecLock("ZP4",.T.)
             ZP4->ZP4_FILIAL := cFilAnt	
             ZP4->ZP4_DATA	 := Date()
             ZP4->ZP4_HORA	 := Time()
             ZP4->ZP4_USUA   := cUserName
             ZP4->ZP4_CODI	 := nControle
             ZP4->ZP4_TREG	 := Substr(cLinha,001,03) 
             ZP4->ZP4_ICLI	 := Substr(cLinha,004,30)
             ZP4->ZP4_NITE	 := Substr(cLinha,034,25)
             ZP4->ZP4_UNID	 := Substr(cLinha,059,02)
             ZP4->ZP4_QUAN	 := Substr(cLinha,061,09)
             ZP4->ZP4_ESPA	 := Substr(cLinha,070,59)
             MsUnlock()
             
          Endif   

          // ######################################################
          // PD5 - SEGMENTO PD5v0 - DADOS PARA CHAMADA DO KANBAN ##
          // ######################################################
          If _ident == 'PD5'

             RecLock("ZP5",.T.)
             ZP5->ZP5_FILIAL := cFilAnt 	
             ZP5->ZP5_DATA	 := Date()
             ZP5->ZP5_HORA	 := Time()
             ZP5->ZP5_USUA	 := cUserName
             ZP5->ZP5_CODI	 := nControle
             ZP5->ZP5_TREG	 := Substr(cLinha,001,03) 
             ZP5->ZP5_CNPJ	 := Substr(cLinha,004,14) 
             ZP5->ZP5_NKAN	 := Substr(cLinha,018,12) 
             ZP5->ZP5_DKAN	 := Substr(cLinha,030,06) 
             ZP5->ZP5_TCAR	 := Substr(cLinha,036,01) 
             ZP5->ZP5_NCAR	 := Substr(cLinha,037,03) 
             ZP5->ZP5_DENT	 := Substr(cLinha,040,06) 
             ZP5->ZP5_HENT	 := Substr(cLinha,046,04) 
             ZP5->ZP5_QEMB	 := Substr(cLinha,050,09) 
             ZP5->ZP5_QENT	 := Substr(cLinha,059,09) 
             ZP5->ZP5_CEMB	 := Substr(cLinha,068,30) 
             ZP5->ZP5_CENT	 := Substr(cLinha,098,03) 
             ZP5->ZP5_PDES	 := Substr(cLinha,101,12) 
             ZP5->ZP5_AKAN	 := Substr(cLinha,113,06) 
             ZP5->ZP5_ESPA	 := Substr(cLinha,119,10) 
             MsUnlock()
             
          Endif

          // ######################################################
          // EP1 - SEGMENTO EP1v0 - ESPECIFICACAO DA PROGRAMACAO ##
          // ######################################################
          If _ident == 'EP1'

             RecLock("ZEP",.T.)
             ZEP->ZEP_FILIAL := cFilAnt	
             ZEP->ZEP_DATA	 := Date()
             ZEP->ZEP_HORA	 := Time()
             ZEP->ZEP_USUA   := cUserName
             ZEP->ZEP_CODI	 := nControle
             ZEP->ZEP_TREG	 := Substr(cLinha,001,03) 
             ZEP->ZEP_CFAB	 := Substr(cLinha,004,03) 
             ZEP->ZEP_IPRO	 := Substr(cLinha,007,09) 
             ZEP->ZEP_DPRO	 := Substr(cLinha,016,06) 
             ZEP->ZEP_OPAN	 := Substr(cLinha,022,09) 
             ZEP->ZEP_DPAN	 := Substr(cLinha,031,06) 
             ZEP->ZEP_QNEC	 := Substr(cLinha,037,14) 
             ZEP->ZEP_FFOR	 := Substr(cLinha,051,03) 
             ZEP->ZEP_ESPA	 := Substr(cLinha,054,75) 
             MsUnlock()
          
          Endif   

       Else
       
          // ######################
          // PE1 - DADOS DO ITEM ##
   	      // ######################
 	      If _ident == 'PE1'

             // ###########################################################################
             // SEGMENTO PE1v0 - DADOS DO ITEM                                           ##
             // ------------------------------------------------------------------------ ##
             // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
             // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
             //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
             //  02  0002  CODIGO DA FABRICA ENTREGA       M    A       3    0    4    6 ##
             //  03  0003  IDENTIFICACAO PROGRAMA ATUAL    M    A       9    0    7   15 ##
             //  04  0004  DATA DO PROGRAMA ATUAL          M    D       6    0   16   21 ##
             //  05  0005  IDENT. DO PROGRAMA ANTERIOR     O    A       9    0   22   30 ##
             //  06  0006  DATA DO PROGRAMA ANTERIOR       O    D       6    0   31   36 ##
             //  07  0007  CODIGO DO ITEM DA KLL           M    A      30    0   37   66 ##
             //  08  0008  CODIGO DO ITEM DO FORNECEDOR    O    A      30    0   67   96 ##
             //  09  0009  NUMERO DO PEDIDO DE COMPRA      M    A      12    0   97  108 ##
             //  10  0010  CODIGO DO LOCAL DE ENTREGA      O    A       5    0  109  113 ##
             //  11  0011  CONTATO NO CLIENTE              O    A      11    0  114  124 ##
             //  12  0019  CODIGO DA UNIDADE DE MEDIDA     M    A       2    0  125  126 ##
             //  13  0022  QUANTIDADE DE CASAS DECIMAIS    O    N       1    0  127  127 ##
             //  14  0074  CODIGO DO TIPO DE FORNECIMENTO  M    A       1    0  128  128 ##
             // ###########################################################################
 	         RecLock("Z1P",.T.)
             Z1P->Z1P_FILIAL := cFilAnt
             Z1P->Z1P_DATA   := DATE()
             Z1P->Z1P_HORA   := TIME()
             Z1P->Z1P_USUA   := CUSERNAME
             Z1P->Z1P_CODI   := nControle
             Z1P->Z1P_Treg   := Substr(cLinha,001,003)	  
  	         Z1P->Z1P_cFab   := Substr(cLinha,004,003)	  
  	         Z1P->Z1P_Ipro   := Substr(cLinha,007,009)	  
  	         Z1P->Z1P_Dpro   := Substr(cLinha,016,006)	  
  	         Z1P->Z1P_Ipan   := Substr(cLinha,022,009)	  
  	         Z1P->Z1P_Dpan   := Substr(cLinha,031,006)	  
  	         Z1P->Z1P_Cite   := Substr(cLinha,037,030)	  
  	         Z1P->Z1P_CFor   := Substr(cLinha,067,030)	  
  	         Z1P->Z1P_Pcom   := Substr(cLinha,097,012)	  
  	         Z1P->Z1P_Cloc   := Substr(cLinha,109,005)	  
  	         Z1P->Z1P_Cont   := Substr(cLinha,114,011)	  
  	         Z1P->Z1P_Unid   := Substr(cLinha,125,002)	  
  	         Z1P->Z1P_Deci   := Substr(cLinha,127,001)	  
  	         Z1P->Z1P_Tfor   := Substr(cLinha,128,001)	  
             Z1P->Z1P_CLIE   := kkk_cliente
             Z1P->Z1P_LOJA   := kkk_loja
	         MsUnlock()
  	      Endif
  	     
          // ################################
 	      // PE2 - INFORMAÇÕES DE ENTREGAS ##
 	      // ################################
 	      If _ident == 'PE2'

             // ###########################################################################
             // SEGMENTO PE2v4 - INFORMACOES DE ENTREGAS                                 ##
             // ------------------------------------------------------------------------ ##
             // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
             // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
             //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
             //  02  0012  DATA DA ULTIMA ENTREGA          O    D       6    0    4    9 ##
             //  03  0013  NUMERO DA ULTIMA NOTA FISCAL    O    N       6    0   10   15 ##
             //  04  N154  SERIE ULTIMA NOTA FISCAL        O    A       4    0   16   19 ##
             //  05  0014  DATA DA ULTIMA NOTA FISCAL      O    D       6    0   20   25 ##
             //  06  0015  QUANTIDADE DA ULTIMA ENTREGA    O    N      12    3   26   37 ##
             //  07  0016  QUANTIDADE ENTREGA ACUMULADA    O    N      14    3   38   51 ##
             //  08  0017  QTDE NECESSARIA ACUMULADA       O    N      14    3   52   65 ##
             //  09  0018  QTDE LOTE MINIMO                O    N      12    3   66   77 ##
             //  10  0020  CODIGO FREQUENCIA FORNECIMENTO  O    A       3    0   78   80 ##
             //  11  0030  DATA DA LIBERACAO DA PRODUCAO   O    N       4    0   81   84 ##
             //  12  0031  DATA LIBERACAO MATERIA PRIMA    O    N       4    0   85   88 ##
             //  13  0021  CODIGO DO LOCAL DE DESCARGA     O    A       7    0   89   95 ##
             //  14  0023  IDENT. DO PERIODO DE ENTREGA    O    N       4    0   96   99 ##
             //  15  0153  CODIGO DE SITUACAO DO ITEM      O    A       2    0  100  101 ##
             //  16  0391  IDENT. DO TIPO DE PROGRAMACAO   M    A       1    0  102  102 ##
             //  17  0409  PEDIDO DA REVENDA               O    A      13    0  103  115 ##
             //  18  0433  QUALIFICACAO DA PROGRAMACAO     O    A       1    0  116  116 ##
             //  19  9999  Espaco                          M    A      12    0  117  128 ##
             // ###########################################################################
 	         RecLock("Z2P",.T.)
             Z2P->Z2P_FILIAL := cFilAnt
             Z2P->Z2P_DATA   := DATE()
             Z2P->Z2P_HORA   := TIME()
             Z2P->Z2P_USUA   := CUSERNAME
             Z2P->Z2P_CODI   := nControle
  	         Z2P->Z2P_Treg   := Substr(cLinha,001,003)
  	         Z2P->Z2P_Uent   := Substr(cLinha,004,006)
  	         Z2P->Z2P_Unot   := Substr(cLinha,010,006)
  	         Z2P->Z2P_User   := Substr(cLinha,016,004)
  	         Z2P->Z2P_Dunf   := Substr(cLinha,020,006)
  	         Z2P->Z2P_Qunf   := Substr(cLinha,026,012)
  	         Z2P->Z2P_Quet   := Substr(cLinha,038,014)
  	         Z2P->Z2P_Qnec   := Substr(cLinha,052,014)
  	         Z2P->Z2P_Qlom   := Substr(cLinha,066,012)
  	         Z2P->Z2P_Ffor   := Substr(cLinha,078,003)
  	         Z2P->Z2P_Dlbp   := Substr(cLinha,081,004)
  	         Z2P->Z2P_Dlbm   := Substr(cLinha,085,004)
  	         Z2P->Z2P_Cloc   := Substr(cLinha,089,007)
  	         Z2P->Z2P_Ipet   := Substr(cLinha,096,004)  	        	        	      
  	         Z2P->Z2P_Csit   := Substr(cLinha,100,002)  	        	        	      
  	         Z2P->Z2P_Itpg   := Substr(cLinha,102,001)  	        	        	      
  	         Z2P->Z2P_Prev   := Substr(cLinha,103,013)  	        	        	      
  	         Z2P->Z2P_Qual   := Substr(cLinha,116,001)  	        	        	      
  	         Z2P->Z2P_Espa   := Substr(cLinha,117,012)  	        	        	      
	         MsUnlock()

    	  Endif   
 
          // ##############################
 	      // PE3 - CRONOGRAMA DE ENTREGA ##
 	      // ##############################
 	      If _ident == 'PE3'

             // ###########################################################################
             // SEGMENTO PE3v0 - CRONOGRAMA DE ENTREGA                                   ##
             // ------------------------------------------------------------------------ ##
             // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
             // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
             //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
             //  02  0024  DATA DE ENTREGA DO ITEM         M    D       6    0    4    9 ##
             //  03  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   10   11 ##
             //  04  0025  QUANTIDADE DE ENTREGA DO ITEM   M    N       9    0   12   20 ##
             //  05  0024  DATA DE ENTREGA DO ITEM         O    D       6    0   21   26 ##
             //  06  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   27   28 ##
             //  07  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0   29   37 ##
             //  08  0024  DATA DE ENTREGA DO ITEM         O    D       6    0   38   43 ##
             //  09  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   44   45 ##
             //  10  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0   46   54 ##
             //  11  0024  DATA DE ENTREGA DO ITEM         O    D       6    0   55   60 ##
             //  12  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   61   62 ##
             //  13  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0   63   71 ##
             //  14  0024  DATA DE ENTREGA DO ITEM         O    D       6    0   72   77 ##
             //  15  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   78   79 ##
             //  16  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0   80   88 ##
             //  17  0024  DATA DE ENTREGA DO ITEM         O    D       6    0   89   94 ##
             //  18  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0   95   96 ##
             //  19  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0   97  105 ##
             //  20  0024  DATA DE ENTREGA DO ITEM         O    D       6    0  106  111 ##
             //  21  0040  HORA PARA ENTREGA DO ITEM       O    N       2    0  112  113 ##
             //  22  0025  QUANTIDADE DE ENTREGA DO ITEM   O    N       9    0  114  122 ##
             //  23  9999  Espaco                          M    A       6    0  123  128 ##
             // ###########################################################################
 	         RecLock("Z3P",.T.)
             Z3P->Z3P_FILIAL := cFilAnt
             Z3P->Z3P_DATA   := DATE()
             Z3P->Z3P_HORA   := TIME()
             Z3P->Z3P_USUA   := CUSERNAME
             Z3P->Z3P_CODI   := nControle
  	         Z3P->Z3P_Treg   := Substr(cLinha,001,003)
  	         Z3P->Z3P_Dent1  := Substr(cLinha,004,006)
  	         Z3P->Z3P_Hent1  := Substr(cLinha,010,002)
  	         Z3P->Z3P_Qent1  := Substr(cLinha,012,009)
  	         Z3P->Z3P_Dent2  := Substr(cLinha,021,006)
  	         Z3P->Z3P_Hent2  := Substr(cLinha,027,002)
  	         Z3P->Z3P_Qent2  := Substr(cLinha,029,009)
  	         Z3P->Z3P_Dent3  := Substr(cLinha,038,006)
  	         Z3P->Z3P_Hent3  := Substr(cLinha,044,002)
  	         Z3P->Z3P_Qent3  := Substr(cLinha,046,009)
  	         Z3P->Z3P_Dent4  := Substr(cLinha,055,006)
  	         Z3P->Z3P_Hent4  := Substr(cLinha,061,002)
  	         Z3P->Z3P_Qent4  := Substr(cLinha,063,009)
  	         Z3P->Z3P_Dent5  := Substr(cLinha,072,006)
  	         Z3P->Z3P_Hent5  := Substr(cLinha,078,002)
  	         Z3P->Z3P_Qent5  := Substr(cLinha,080,009)
  	         Z3P->Z3P_Dent6  := Substr(cLinha,089,006)
  	         Z3P->Z3P_Hent6  := Substr(cLinha,095,002)
  	         Z3P->Z3P_Qent6  := Substr(cLinha,097,009)
  	         Z3P->Z3P_Dent7  := Substr(cLinha,106,006)
  	         Z3P->Z3P_Hent7  := Substr(cLinha,112,002)
  	         Z3P->Z3P_Qent7  := Substr(cLinha,114,009)
  	         Z3P->Z3P_Espa   := Substr(cLinha,123,006)
	         MsUnlock()
  	     
  	      Endif   
  	       	     
          // #####################################
 	      // PE5 - COMPLEMENTO PROGRAMA ENTREGA ##
 	      // #####################################
 	      If _ident == 'PE5'

             // ###########################################################################
             // SEGMENTO PE5v1 - COMPLEMENTO PROGRAMA ENTREGA                            ##
             // ------------------------------------------------------------------------ ##
             // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
             // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
             //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
             //  02  0368  DATA INICIO ENTREGA ITEM        O    D       6    0    4    9 ##
             //  03  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   10   10 ##
             //  04  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   11   19 ##
             //  05  0368  DATA INICIO ENTREGA ITEM        O    D       6    0   20   25 ##
             //  06  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   26   26 ##
             //  07  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   27   35 ##
             //  08  0368  DATA INICIO ENTREGA ITEM        O    D       6    0   36   41 ##
             //  09  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   42   42 ##
             //  10  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   43   51 ##
             //  11  0368  DATA INICIO ENTREGA ITEM        O    D       6    0   52   57 ##
             //  12  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   58   58 ##
             //  13  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   59   67 ##
             //  14  0368  DATA INICIO ENTREGA ITEM        O    D       6    0   68   73 ##
             //  15  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   74   74 ##
             //  16  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   75   83 ##
             //  17  0368  DATA INICIO ENTREGA ITEM        O    D       6    0   84   89 ##
             //  18  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0   90   90 ##
             //  19  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0   91   99 ##
             //  20  0368  DATA INICIO ENTREGA ITEM        O    D       6    0  100  105 ##
             //  21  0434  IDENTIFICACAO DA PROGRAMACAO    O    A       1    0  106  106 ##
             //  22  0003  IDENTIFICACAO PROGRAMA ATUAL    O    A       9    0  107  115 ##
             //  23  9999  Espaco                          M    A      13    0  116  128 ##
             // ###########################################################################                                                                                   
 	         RecLock("Z5P",.T.)
             Z5P->Z5P_FILIAL := cFilAnt
             Z5P->Z5P_DATA   := DATE()
             Z5P->Z5P_HORA   := TIME()
             Z5P->Z5P_USUA   := CUSERNAME
             Z5P->Z5P_CODI   := nControle
  	         Z5P->Z5P_Treg   := Substr(cLinha,001,003)
  	         Z5P->Z5P_Dc01   := Substr(cLinha,004,006)
  	         Z5P->Z5P_Ip01   := Substr(cLinha,010,001)
  	         Z5P->Z5P_Ia01   := Substr(cLinha,011,009)
  	         Z5P->Z5P_Dc02   := Substr(cLinha,020,006)
  	         Z5P->Z5P_Ip02   := Substr(cLinha,026,001)
  	         Z5P->Z5P_Ia02   := Substr(cLinha,027,009)
  	         Z5P->Z5P_Dc03   := Substr(cLinha,036,006)
  	         Z5P->Z5P_Ip03   := Substr(cLinha,042,001)
  	         Z5P->Z5P_Ia03   := Substr(cLinha,043,009)
  	         Z5P->Z5P_Dc04   := Substr(cLinha,052,006)
  	         Z5P->Z5P_Ip04   := Substr(cLinha,058,001)
  	         Z5P->Z5P_Ia04   := Substr(cLinha,059,009)
  	         Z5P->Z5P_Dc05   := Substr(cLinha,068,006)   
  	         Z5P->Z5P_Ip05   := Substr(cLinha,074,001)
  	         Z5P->Z5P_Ia05   := Substr(cLinha,075,009)
  	         Z5P->Z5P_Dc06   := Substr(cLinha,084,006)
  	         Z5P->Z5P_Ip06   := Substr(cLinha,090,001)
  	         Z5P->Z5P_Ia06   := Substr(cLinha,091,009)
  	         Z5P->Z5P_Dc07   := Substr(cLinha,100,006)
  	         Z5P->Z5P_Ip07   := Substr(cLinha,106,001)
  	         Z5P->Z5P_Ia07   := Substr(cLinha,107,009)
  	         Z5P->Z5P_Espa   := Substr(cLinha,116,013)
	         MsUnlock()
  	     
  	      Endif   

          // ###########################
 	      // PE4 - DADOS DA EMBALAGEM ##
 	      // ###########################
 	      If _ident == 'PE4'

             // ###########################################################################
             // SEGMENTO PE4v0 - DADOS DA EMBALAGEM                                      ##
             // ------------------------------------------------------------------------ ##
             // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
             // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
             //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
             //  02  0026  IDENT. EMBALAGEM SEC. CLIENTE   M    A      30    0    4   33 ##
             //  03  0027  IDENT. EMBALAGEM SEC. FORNEC.   O    A      30    0   34   63 ##
             //  04  0028  CAPACIDADE EMBALAGEM SECUND.    O    N      12    3   64   75 ##
             //  05  0041  IDENT. EMBALAGEM PRIMARIA FOR.  O    A      30    0   76  105 ##
             //  06  0072  CAPACIDADE EMB. PRIMARIA FORN.  O    N      12    3  106  117 ##
             //  07  0069  CODIGO RESPONSAVEL EMBALAGEM    O    A       1    0  118  118 ##
             //  08  9999  Espaco                          M    A      10    0  119  128 ##
             // ###########################################################################
 	         RecLock("Z4P",.T.)
             Z4P->Z4P_FILIAL := cFilAnt
             Z4P->Z4P_DATA   := DATE()
             Z4P->Z4P_HORA   := TIME()
             Z4P->Z4P_USUA   := CUSERNAME
             Z4P->Z4P_CODI   := nControle
  	         Z4P->Z4P_Treg   := Substr(cLinha,001,003)
  	         Z4P->Z4P_Iemc   := Substr(cLinha,004,030)
  	         Z4P->Z4P_Iemf   := Substr(cLinha,034,030)
  	         Z4P->Z4P_Cemb   := Substr(cLinha,064,012)
  	         Z4P->Z4P_Iepr   := Substr(cLinha,076,030)
  	         Z4P->Z4P_Cepr   := Substr(cLinha,106,012)
  	         Z4P->Z4P_Crem   := Substr(cLinha,118,001)
  	         Z4P->Z4P_Espa   := Substr(cLinha,119,010)
	         MsUnlock()

  	      Endif   
  	      
  	   Endif

       // ####################
 	   // TE1 - Texto Livre ##
 	   // ####################
 	   If _ident == 'TE1'

          // ###########################################################################
          // SEGMENTO TE1v0 - TEXTO LIVRE                                             ##
          // ------------------------------------------------------------------------ ##
          // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
          // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
          //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
          //  02  0029  TEXTO LIVRE INFORMATIVO         M    A      40    0    4   43 ##
          //  03  0029  TEXTO LIVRE INFORMATIVO         O    A      40    0   44   83 ##
          //  04  0029  TEXTO LIVRE INFORMATIVO         O    A      40    0   84  123 ##
          //  05  9999  Espaco                          M    A       5    0  124  128 ##
          // ###########################################################################

 	      RecLock("ZTE",.T.)
          ZTE->ZTE_FILIAL := cFilAnt
          ZTE->ZTE_DATA   := DATE()
          ZTE->ZTE_HORA   := TIME()
          ZTE->ZTE_USUA   := CUSERNAME
          ZTE->ZTE_CODI   := nControle
  	      ZTE->ZTE_Treg   := Substr(cLinha,001,003)
  	      ZTE->ZTE_Liv1   := Substr(cLinha,004,040)
  	      ZTE->ZTE_Liv2   := Substr(cLinha,044,040)
  	      ZTE->ZTE_Liv3   := Substr(cLinha,084,040)
  	      ZTE->ZTE_Espa   := Substr(cLinha,124,005)
	      MsUnlock()
  	     
  	   Endif
  	  
       // #####################################
 	   // FTP - Término Transmissão Processo ##
 	   // #####################################
 	   If _ident == 'FTP'

          // ###########################################################################
          // SEGMENTO FTPv0 - Segmento Final Mensagem                                 ##
          // ------------------------------------------------------------------------ ##
          // Seq  Elem  Nome                            Uso  Tipo  Tam  Dec  Posicao  ##
          // ---  ----  ------------------------------  ---  ----  ---  ---  -------- ##
          //  01  0001  Identificacao Tipo de Segmento  M    A       3    0    1    3 ##
          //  02  0036  Numero de Controle Movimento    O    N       5    0    4    8 ##
          //  03  0039  Quantidade de Segmentos         M    N       9    0    9   17 ##
          //  04  0245  Numero Total de Valores         O    N      17    2   18   34 ##
          //  05  0201  Categoria da Operacao           O    A       1    0   35   35 ##
          //  06  9999  Espaco                          M    A      93    0   36  128 ##
          // ###########################################################################
 	      RecLock("ZFT",.T.)
          ZFT->ZFT_FILIAL := cFilAnt
          ZFT->ZFT_DATA   := DATE()
          ZFT->ZFT_HORA   := TIME()
          ZFT->ZFT_USUA   := CUSERNAME
          ZFT->ZFT_CODI   := nControle
  	      ZFT->ZFT_TREG   := Substr(cLinha,001,003)
  	      ZFT->ZFT_CTRA   := Substr(cLinha,004,005)
  	      ZFT->ZFT_QREG   := Substr(cLinha,009,009)
  	      ZFT->ZFT_NVAL   := Substr(cLinha,018,017)
  	      ZFT->ZFT_CATE   := Substr(cLinha,035,001)
  	      ZFT->ZFT_ESPA   := Substr(cLinha,036,093)
	      MsUnlock()

        Endif   

        // ###################################
        // Lê o próximo registro do arquivo ##
        // ###################################
        FT_FSKIP()

   Enddo

   // ##########################################################################################
   // Verifica se os produtos do fornecedor está cadastrados na tebale de Produtos X Clientes ##
   // ##########################################################################################
   If Substr(cComboBx3,01,01) == "2"

      If Select("T_PRODUTOS") > 0
         T_PRODUTOS->( dbCloseArea() )
      EndIf

      cSql := ""
      cSql := "SELECT Z1P.Z1P_FILIAL,"
      cSql += "       Z1P.Z1P_CODI	 ,"
      cSql += "       Z1P.Z1P_CITE	 ,"
      cSql += "       Z1P.Z1P_CFOR	 ,"
      cSql += "	   Z1P.Z1P_CLIE  ,"
      cSql += "	   Z1P.Z1P_LOJA  ,"  
      cSql += "       SA1.A1_NOME    "
      cSql += "  FROM " + RetSqlName("Z1P") + " Z1P, "
      cSql += "       " + RetSqlName("SA1") + " SA1  "
      cSql += " WHERE Z1P.Z1P_FILIAL = '" + Alltrim(cFilAnt)   + "'"
      cSql += "   AND Z1P.Z1P_CODI   = '" + Alltrim(nControle) + "'"
      cSql += "   AND Z1P.D_E_L_E_T_ = ''"          
      cSql += "   AND SA1.A1_COD     = Z1P.Z1P_CLIE"
      cSql += "   AND SA1.A1_LOJA    = Z1P.Z1P_LOJA"
      cSql += "   AND SA1.D_E_L_E_T_ = ''"

      cSql := ChangeQuery( cSql )
      dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PRODUTOS", .T., .T. )

      aProdutos := {}

      T_PRODUTOS->( DbGoTop() )
   
      WHILE !T_PRODUTOS->( EOF() )
 
         If Select("T_RELACAO") > 0
            T_RELACAO->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql := "SELECT A7_FILIAL ,"
         cSql += "       A7_CLIENTE,"	
         cSql += "       A7_LOJA   ,"	
         cSql += "       A7_PRODUTO,"
         cSql += "       A7_CODCLI ,"	
         cSql += "       A7_DESCCLI,"	
         cSql += "       A7_UMNFE	 "
         cSql += "  FROM " + RetSqlName("SA7")
         cSql += " WHERE A7_CODCLI  = '" + Alltrim(T_PRODUTOS->Z1P_CFOR) + "'"
         cSql += "   AND A7_CLIENTE = '" + Alltrim(T_PRODUTOS->Z1P_CLIE) + "'"
         cSql += "   AND A7_LOJA    = '" + Alltrim(T_PRODUTOS->Z1P_LOJA) + "'"
         cSql += "   AND A7_CODCLI  = '" + Alltrim(T_PRODUTOS->Z1P_CITE) + "'"
         cSql += "   AND D_E_L_E_T_ = ''"      

         cSql := ChangeQuery( cSql )
         dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_RELACAO", .T., .T. )

         If T_RELACAO->( EOF() )
            xCliente   := Alltrim(T_PRODUTOS->Z1P_CLIE) + "." + Alltrim(T_PRODUTOS->Z1P_LOJA) + " - " + Alltrim(T_PRODUTOS->A1_NOME)
            xCProtheus := IIF(Empty(Alltrim(T_PRODUTOS->Z1P_CITE)), "", T_PRODUTOS->Z1P_CITE)
            xNProtheus := IIF(Empty(Alltrim(T_PRODUTOS->Z1P_CITE)), "", Posicione( "SB1", 1, xFilial("SB1") + xCProtheus, "B1_DESC"))
            aAdd( aProdutos, { xCProtheus ,; // 01 - Código do produto do fornecedor
                               xNProtheus ,; // 02 - Descrição do produto do fornecedor
                               ""         ,; // 03 - Código do produto no Protheus
                               ""         ,; // 04 - Descrição do produto no Protheus
                               "N"        }) // 05 - Indica se o produto foi vinculado na tabela SA7
         Endif
      
         T_PRODUTOS->( DbSkip() )
      
      ENDDO
                                                                                                                           
      // #####################################################################################################################      
      // Se array aProdutos vazio significa que não existe produtos com falta de vínculo na tabela SA7 (Produtos X Cliente) ##
      // #####################################################################################################################
      If Len(aProdutos) == 0
      Else
         // ##################################################################################
         // Envia para a função que vicnula produtos do Protheus com produtos do fornecedor ##
         // ##################################################################################
         RealizaVinculo(nControle, xCLiente, 1)
      Endif
                                                
      // ##########################################
      // Envia para a função que grava os status ##
      // ##########################################
      GStatusZITZ1P(nControle)
   Endif   

   oDlgI:End()

Return(.T.)  	     

// ################################################################################################
// Função que abre tela mostrando produtos do fornecedor que não estão vinculados com o Protheus ##
// ################################################################################################
Static Function RealizaVinculo(_xInterno, _xCLiente, kCarrega)

   Local lChumba  := .F.
   Local cMemo1	  := ""
   Local oMemo1
   Local xInterno := Space(006)
   Local xCliente := Space(250)
   Local oGet1
   Local oGet2

   Private oDlgVIN

   xInterno := _xInterno
   xCliente := _xCliente

   If kCarrega == 0
   
      aProdutos := {}

      // ##########################################################################################
      // Verifica se os produtos do fornecedor está cadastrados na tebale de Produtos X Clientes ##
      // ##########################################################################################
      If Select("T_PRODUTOS") > 0
         T_PRODUTOS->( dbCloseArea() )
      EndIf

      cSql := ""
      cSql := "SELECT Z1P.Z1P_FILIAL,"
      cSql += "       Z1P.Z1P_CODI	,"
      cSql += "       Z1P.Z1P_CITE	,"
      cSql += "       Z1P.Z1P_CFOR	,"
      cSql += "	      Z1P.Z1P_CLIE  ,"
      cSql += "	      Z1P.Z1P_LOJA  ,"  
      cSql += "       SA1.A1_NOME    "
      cSql += "  FROM " + RetSqlName("Z1P") + " Z1P, "
      cSql += "       " + RetSqlName("SA1") + " SA1  "
      cSql += " WHERE Z1P.Z1P_FILIAL = '" + Alltrim(cFilAnt)  + "'"
      cSql += "   AND Z1P.Z1P_CODI   = '" + Alltrim(xInterno) + "'"
      cSql += "   AND Z1P.D_E_L_E_T_ = ''"          
      cSql += "   AND SA1.A1_COD     = Z1P.Z1P_CLIE"
      cSql += "   AND SA1.A1_LOJA    = Z1P.Z1P_LOJA"
      cSql += "   AND SA1.D_E_L_E_T_ = ''"

      cSql := ChangeQuery( cSql )
      dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PRODUTOS", .T., .T. )

      T_PRODUTOS->( DbGoTop() )
   
      WHILE !T_PRODUTOS->( EOF() )
 
         If Select("T_RELACAO") > 0
            T_RELACAO->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql := "SELECT A7_FILIAL ,"
         cSql += "       A7_CLIENTE,"	
         cSql += "       A7_LOJA   ,"	
         cSql += "       A7_PRODUTO,"
         cSql += "       A7_CODCLI ,"	
         cSql += "       A7_DESCCLI,"	
         cSql += "       A7_UMNFE	 "
         cSql += "  FROM " + RetSqlName("SA7")
         cSql += " WHERE A7_CLIENTE = '" + Alltrim(T_PRODUTOS->Z1P_CLIE) + "'"
         cSql += "   AND A7_LOJA    = '" + Alltrim(T_PRODUTOS->Z1P_LOJA) + "'"
         cSql += "   AND A7_CODCLI  = '" + Alltrim(T_PRODUTOS->Z1P_CITE) + "'"
         cSql += "   AND D_E_L_E_T_ = ''"      

         cSql := ChangeQuery( cSql )
         dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_RELACAO", .T., .T. )

         If T_RELACAO->( EOF() )
            xCliente   := Alltrim(T_PRODUTOS->Z1P_CLIE) + "." + Alltrim(T_PRODUTOS->Z1P_LOJA) + " - " + Alltrim(T_PRODUTOS->A1_NOME)
            xCProtheus := IIF(Empty(Alltrim(T_PRODUTOS->Z1P_CITE)), "", T_PRODUTOS->Z1P_CITE)
            xNProtheus := IIF(Empty(Alltrim(T_PRODUTOS->Z1P_CITE)), "", Posicione( "SB1", 1, xFilial("SB1") + xCProtheus, "B1_DESC"))
            aAdd( aProdutos, { xCProtheus ,; // 01 - Código do produto do fornecedor
                               xNProtheus ,; // 02 - Descrição do produto do fornecedor
                               ""         ,; // 03 - Código do produto no Protheus
                               ""         ,; // 04 - Descrição do produto no Protheus
                               "N"        }) // 05 - Indica se o produto foi vinculado na tabela SA7
         Endif           
       
         T_PRODUTOS->( DbSkip() )
      
      ENDDO
                                                                                                                           
   Endif   

   If Len(aProdutos) == 0
      aAdd( aProdutos, { "", "", "", "", "" })
   Endif

   DEFINE MSDIALOG oDlgVIN TITLE "EDI - Carga Programação de Peças/Materiais" FROM C(178),C(181) TO C(491),C(839) PIXEL

   @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(114),C(030) PIXEL NOBORDER OF oDlgVIN

   @ C(036),C(002) GET oMemo1 Var cMemo1 MEMO Size C(322),C(001) PIXEL OF oDlgVIN

   @ C(039),C(005) Say "Contole Interno"                                                        Size C(038),C(008) COLOR CLR_BLACK PIXEL OF oDlgVIN
   @ C(039),C(047) Say "Cliente"                                                                Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlgVIN
   @ C(060),C(005) Say "Relação de produtos do Fornecedor sem vínuclo com produtos do Protheus" Size C(186),C(008) COLOR CLR_BLACK PIXEL OF oDlgVIN
   
   @ C(049),C(005) MsGet oGet1 Var xInterno Size C(036),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgVIN When lChumba
   @ C(049),C(047) MsGet oGet2 Var xCliente Size C(277),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgVIN When lChumba

   @ C(140),C(005) Button "Vincular Produto" Size C(051),C(012) PIXEL OF oDlgVIN ACTION( AbreVinculo( xCliente, aProdutos[oProdutos:nAt,01], aProdutos[oProdutos:nAt,02], aProdutos[oProdutos:nAt,03], aProdutos[oProdutos:nAt,04]) )
   @ C(140),C(287) Button "Continuar"        Size C(037),C(012) PIXEL OF oDlgVIN ACTION( VeSeFecha( xCliente, xInterno, kCarrega ) )

   oProdutos := TCBrowse():New( 085 , 005, 410, 090,,{"Produto Fornecedor"          ,;
                                                      "Descrição Produto Fornecedor",;
                                                      "Produto Protheus"            ,;
                                                      "Descrição Produto Protheus"  ,;
                                                      "Vinculado"                   ,},{20,50,50,50},oDlgVIN,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

   oProdutos:SetArray(aProdutos) 

   oProdutos:bLine := {||{ aProdutos[oProdutos:nAt,01] ,;
                           aProdutos[oProdutos:nAt,02] ,;
                           aProdutos[oProdutos:nAt,03] ,;
                           aProdutos[oProdutos:nAt,04] ,;
                           aProdutos[oProdutos:nAt,05] }}

   ACTIVATE MSDIALOG oDlgVIN CENTERED 

Return(.T.)

// #################################################################################################
// Função que fercha a tela de vínculo verificando primeiro se todos os produtos foram vinculados ##
// #################################################################################################
Static Function VeSeFecha(xCliente, xInterno, kCarrega)

   Local nContar    := 0
   Local nMudar
   
   // ###############################################################################
   // Verifica se os dados já estão cadastrados pela chave principal na tabela SA7 ##
   // ###############################################################################
   For nContar = 1 to Len(aProdutos)

      If Select("T_VPRODUTO") > 0
         T_VPRODUTO->( dbCloseArea() )
      EndIf

      cSql := ""
      cSql := "SELECT A7_FILIAL ,"
      cSql += "       A7_CLIENTE,"
	  cSql += "       A7_LOJA   ,"
	  cSql += "       A7_PRODUTO,"
	  cSql += "       A7_CODCLI  "
      cSql += "  FROM " + RetSqlName("SA7")
      cSql += " WHERE A7_CLIENTE = '" + Alltrim(Substr(xCliente,01,06)) + "'"
      cSql += "   AND A7_LOJA    = '" + Alltrim(Substr(xCliente,08,02)) + "'"
      cSql += "   AND A7_CODCLI  = '" + Alltrim(aProdutos[nContar,01])  + "'"
      cSql += "   AND D_E_L_E_T_ = ''"

      cSql := ChangeQuery( cSql )
      dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_VPRODUTO", .T., .T. )

      If T_VPRODUTO->( EOF() )
          aProdutos[nContar,05] := "N"
       Else
          aProdutos[nContar,05] := "S"        
       Endif

   Next nContar    

//   If lCompletos == .F.
//   
//      If MsgYesNo("Atenção!"                                                                                            + chr(13) + chr(10) + chr(13) + Chr(10) + ;
//                  "Existe(em) produto(s) que não foi(ram) viculados com o cadastro de produtos do Protheus."            + chr(13) + chr(10) + chr(13) + Chr(10) + ;
//                  "Se não houver este vínculo, não serão gerados pedidos de venda até que este vínculo seja realizado." + chr(13) + chr(10) + chr(13) + Chr(10) + ;
//                  "Deseja continuar sem vincular?")
//         oDlgVIN:End()
//      Else
//         Return(.T.)
//      Endif
//   Else
      oDlgVIN:End()   
//   Endif
                                                                                                             
   // ###############################################################################################################
   // Se a chamada foi pela tela de geração de pedidos de venda, altera o status dos produtos que foram vinculados ##
   // ###############################################################################################################
   If kCarrega == 0
     
      For nContar = 1 to Len(aProdutos)

          If aProdutos[nContar,05] == "S"        

//             cSql := ""
//             cSql := "UPDATE " + RetSqlName("Z1P")
//             cSql += "   SET "
//             cSql += "   Z1P_STAT = '02'"
//             cSql += " WHERE Z1P_FILIAL = '" + Alltrim(cFilAnt)               + "'"
//             cSql += "   AND Z1P_CODI   = '" + Alltrim(xInterno)              + "'"
//             cSql += "   AND Z1P_CITE   = '" + Alltrim(aProdutos[nContar,01]) + "'"
//             cSql += "   AND D_E_L_E_T_ = ''
//
//             _nErro := TcSqlExec(cSql) 

             DbSelectArea("Z1P")
             DbSetorder(2)
             If DbSeek(cFilAnt + xInterno + aProdutos[nContar,01])
                RecLock("Z1P",.F.)
                Z1P->Z1P_STAT := "02"
                MsUnlock()
             Endif   
             
             For nMudar = 1 to Len(aBrowse)
                 If Alltrim(aBrowse[nMudar,10]) == Alltrim(aProdutos[nContar,01])
                    aBrowse[nMudar,01] := "2"
                    Exit
                 Endif
             Next nMudar       
           
          Endif   

      Next nContar
      
   Endif

Return(.T.)                              

// #####################################################################################
// Função que abre tela para vincular produto do fornecedor com o produto do Protheus ##
// #####################################################################################
Static Function AbreVinculo( xCliente, _ProForne, _DesForne, _ProProth, _DesProth)

   Local lChumba := .F.
   Local cMemo1	 := ""
   Local oMemo1
      
   Private yProForne := Alltrim(_ProForne) + Space(30 - Len(Alltrim(_ProForne)))
   Private yDesForne := Alltrim(_DesForne) + Space(60 - Len(Alltrim(_DesForne)))
   Private yProProth := Alltrim(_ProProth) + Space(30 - Len(Alltrim(_ProProth)))
   Private yDesProth := Alltrim(_DesProth) + Space(60 - Len(Alltrim(_DesProth)))

   Private oGet1
   Private oGet2
   Private oGet3
   Private oGet4

   Private oDlgVinculo

   DEFINE MSDIALOG oDlgVinculo TITLE "Novo Formulário" FROM C(178),C(181) TO C(392),C(614) PIXEL

   @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(110),C(030) PIXEL NOBORDER OF oDlgVinculo

   @ C(036),C(002) GET oMemo1 Var cMemo1 MEMO Size C(211),C(001) PIXEL OF oDlgVinculo

   @ C(041),C(005) Say "Código produto fornecedor"    Size C(063),C(008) COLOR CLR_BLACK PIXEL OF oDlgVinculo
   @ C(041),C(071) Say "Descrição produto fornecedor" Size C(077),C(008) COLOR CLR_BLACK PIXEL OF oDlgVinculo
   @ C(063),C(005) Say "Código produto Protheus"      Size C(061),C(008) COLOR CLR_BLACK PIXEL OF oDlgVinculo
   @ C(063),C(071) Say "Descrição do produto"         Size C(054),C(008) COLOR CLR_BLACK PIXEL OF oDlgVinculo

   @ C(051),C(005) MsGet oGet1 Var yProForne Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgVinculo When lChumba
   @ C(051),C(071) MsGet oGet4 Var yDesForne Size C(141),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgVinculo 
   @ C(073),C(005) MsGet oGet2 Var yProProth Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgVinculo F3("SB1") VALID( tratraprod() )
   @ C(073),C(071) MsGet oGet3 Var yDesProth Size C(141),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgVinculo When lChumba

   @ C(088),C(070) Button "Gravar" Size C(037),C(012) PIXEL OF oDlgVinculo ACTION( GrvVinculo( xCliente ) )
   @ C(088),C(108) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgVinculo ACTION( oDlgVinculo:End() )

   ACTIVATE MSDIALOG oDlgVinculo CENTERED 

Return(.T.)

// #####################################################################################
// Função que pesquisa o produto informado/selecionado na tela de vínculo de produtos ##
// #####################################################################################
Static Function tratraprod()

   yDesProth := Posicione( "SB1", 1, xFilial("SB1") + yProProth, "B1_DESC" )
   
   If Empty(Alltrim(yDesProth))
      MsgAlert("Produto informado não cadastrado. Verifique!")
      yProProth := Space(30) 
      yDesProth := Space(60)
      oGet2:Refresh()
      oGet3:Refresh()
   Endif
   
Return(.T.)   

// #################################################################################
// Função que grava o vpicnulo do produto do fornecedor com o produto do Protheus ##
// #################################################################################
Static Function GrvVinculo(xCliente)

   // #####################################
   // Consite os dados antes da gravação ##
   // #####################################
   If Empty(Alltrim(yProProth))
      MsgAlert("Código Protheus de produto não informado. Verifique!")
      Return(.T.)
   Endif

   // #################################################################
   // Verifica se os dados já estão cadastrados pela chave principal ##
   // #################################################################
   DbSelectArea( "SA7" )
   DbSetOrder(1)
   If DbSeek( xFilial("SA7") + Substr(xCliente,01,06) + Substr(xCliente,08,02) + yProProth)
      MsgAlert("Atenção!"                                                               + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Produto Protheus já cadastrado para o produto do fornecedor:"           + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Produto Fornecedor: " + Alltrim(yProForne) + " - " + Alltrim(yDesForne) + chr(13) + chr(10)                     + ;
               "Produto Protheus..: " + Alltrim(yProProth) + " - " + Alltrim(yDesProth) + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif   
   
   // #####################################################
   // Grava o vínculo na tabela SA7 -> Produto X Cliente ##
   // #####################################################
   DbSelectArea( "SA7" )
   DbSetOrder(3)
   If DbSeek( xFilial("SA7") + Substr(xCliente,01,06) + Substr(xCliente,08,02) + yProForne)
      RecLock("SA7",.F.)
      SA7->A7_PRODUTO := yProProth
      SA7->A7_DESCCLI := yDesForne
      MsUnlock()
   Else
      DbSelectArea("SA7")
      RecLock("SA7",.T.)   
      SA7->A7_FILIAL  := xFilial("SA7")
      SA7->A7_CLIENTE := Substr(xCliente,01,06) 
      SA7->A7_LOJA    := Substr(xCliente,08,02) 
      SA7->A7_PRODUTO := yProProth
      SA7->A7_CODCLI  := yProForne
      SA7->A7_DESCCLI := yDesForne
      SA7->A7_UMNFE   := "1"
      MsUnlock()
   Endif
                                            
   // ######################################
   // Carrega os dados no array aProdutos ##
   // ######################################
   aProdutos[oProdutos:nAt,01] := yProForne
   aProdutos[oProdutos:nAt,02] := yDesForne
   aProdutos[oProdutos:nAt,03] := yProProth
   aProdutos[oProdutos:nAt,04] := yDesProth

   oDlgVinculo:End()

Return(.T.)

// ####################################################################################
// Função que realiza a inclusão dos pedidos de venda para os registros selecionados ##
// ####################################################################################
Static Function IncluiPVendas()

   MsgRun("Aguarde! Gerando Pedido(s) de Venda ...", "Pedido(s) de Venda",{|| xIncluiPVendas() })

Return(.T.)

// ####################################################################################
// Função que realiza a inclusão dos pedidos de venda para os registros selecionados ##
// ####################################################################################
Static Function xIncluiPVendas()

   Local cSql       := ""
   Local nContar    := 0
   Local nVenda     := 0

   Local cDoc       := "" 
   Local nSeqItem   := "1"
   Local lTemaGerar := .F.
   Local aGeracao   := {}
   Local aAbrePro   := {}
   Local nBaixo

   Private lMsErroAuto := .F. 
                                                                                                                    
   If MsgYesNo("Confirma a geração de pedidos de venda?")
   Else
      Return(.T.)
   Endif

   // ##############################################################################################################                                                             
   // Verifica se existem registros disponíveis para gerar pedido de venda. Se não existir, dá mensagem e retorna ##
   // Coluna do Pedido de Venda: aBrowse[nContar,04]                                                              ##
   // ##############################################################################################################
   For nContar = 1 to Len(aBrowse)
       If Empty(Alltrim(aBrowse[nContar,04]))
          lTemaGerar := .T.
          Exit
       Endif
   Next nContar       

   If lTemaGerar == .F.
      MsgAlert("Atenção!"                                                                     + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Não existe(m) registro(s) disponível(is) para geração de Pedido(s) de Venda." + chr(13) + chr(10) + chr(13) + chr(10) + ;
               "Verifique!")
      Return(.T.)
   Endif

   // #######################################################################################################
   // Calcula quanto pedidos de venda deverão ser abertos levando em concideração o nº do Pedido de Compra ##
   // #######################################################################################################
   If Select("T_PEDIDOSCOMPRA") > 0
      T_PEDIDOSCOMPRA->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql += "SELECT Z1P_FILIAL,"
   cSql += "       Z1P_CODI  ,"
   cSql += "       Z1P_CLIE  ,"
   cSql += "       Z1P_LOJA  ,"
   cSql += "       Z1P_PCOM   "
   cSql += "  FROM " + RetSqlName("Z1P")
   cSql += " WHERE Z1P_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
   cSql += "   AND Z1P_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
   cSql += "   AND Z1P_PVEN   = ''"
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql += " GROUP BY Z1P_FILIAL, Z1P_CODI, Z1P_CLIE, Z1P_LOJA, Z1P_PCOM"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PEDIDOSCOMPRA", .T., .T. )

   T_PEDIDOSCOMPRA->( DbGoTop() )
   
   // ###############################################################################################################
   // Cria o array com os pedidos de compra que poderão ser gerados pedidos de venda, ou seja, somente status = 02 ##
   // ###############################################################################################################
   WHILE !T_PEDIDOSCOMPRA->( EOF() )
      aAdd( aGeracao, { T_PEDIDOSCOMPRA->Z1P_PCOM  ,; // 01
                        "S"                        ,; // 02
                        T_PEDIDOSCOMPRA->Z1P_FILIAL,; // 03
                        T_PEDIDOSCOMPRA->Z1P_CLIE  ,; // 04
                        T_PEDIDOSCOMPRA->Z1P_LOJA  ,; // 05
                        T_PEDIDOSCOMPRA->Z1P_CODI  }) // 06                                             
      T_PEDIDOSCOMPRA->( DbSkip() )
   ENDDO
                              
   // #####################################################################################################
   // Indica com N os pedidos de compra que não poderão ser gerados em função de restrição na importação ##
   // #####################################################################################################
   If Select("T_CONSULTA") > 0
      T_CONSULTA->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT Z1P_FILIAL,"
   cSql += "       Z1P_CODI  ,"
   cSql += "       Z1P_CLIE  ,"
   cSql += "       Z1P_LOJA  ,"
   cSql += "       Z1P_PCOM  ,"
   cSql += "       Z1P_STAT   "
   cSql += "     FROM " + RetSqlName("Z1P")
   cSql += " WHERE Z1P_FILIAL   = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
   cSql += "   AND Z1P_CODI     = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
   cSql += "      AND Z1P_PVEN  = ''"
   cSql += "      AND Z1P_STAT  <> '02'"
   cSql += "      AND D_E_L_E_T_ = ''"
   
   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CONSULTA", .T., .T. )
   
   T_CONSULTA->( DbGoTop() )
   
   WHILE !T_CONSULTA->( EOF() )
   
      For nContar = 1 to Len(aGeracao)
          If Allrim(aGeracao[nContar,01]) == Alltrim(T_CONSULTA->Z1P_PCOM)
             aGeracao[nContar,02] := "N"
          Endif
      Next nContar
      
      T_CONSULTA->( DbSkip() )
      
   ENDDO
             
   // #############################################################             
   // Inclui os pedidos de venda conforme pedidos sem restrições ##
   // #############################################################                
   BEGIN TRANSACTION

      For nContar = 1 to Len(aGeracao)

          // ###############################################
          // Despreza os pedidos de compra com restrições ##
          // ###############################################      
          If aGeracao[nContar,02] == "N"
             Loop
          Endif   

          // ########################################################################
          // Verifica se já existe pedido de venda incluído para a ordem de compra ##
          // ########################################################################
          If Select("T_JAEXISTE") > 0
             T_PRODUTOS->( dbCloseArea() )
          EndIf

          cSql := "SELECT C6_FILIAL ," 
          cSql += "       C6_NUM    ,"
	      cSql += "       C6_CLI    ,"
	      cSql += "       C6_LOJA   ,"
	      cSql += "       C6_NUMPCOM "
          cSql += "  FROM " + RetSqlName("SC6")
          cSql += " WHERE C6_FILIAL  = '" + Alltrim(aGeracao[nContar,03]) + "'"
          cSql += "   AND C6_CLI     = '" + Alltrim(aGeracao[nContar,04]) + "'"
          cSql += "   AND C6_LOJA    = '" + Alltrim(aGeracao[nContar,05]) + "'"
          cSql += "   AND C6_NUMPCOM = '" + Alltrim(aGeracao[nContar,01]) + "'"
          cSql += "   AND D_E_L_E_T_ = ''" 

          cSql := ChangeQuery( cSql )
          dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_JAEXISTE", .T., .T. )

          If T_JAEXISTE->( EOF() )

             // ############################################################# 
             // Pesquisa o próximo código de pedido de venda para inclusão ##
             // #############################################################
             cDoc := GetSX8Num("SC5","C5_NUM")
             ConfirmSx8()

             // ########################################
             // Inclui o cabeçalho do Pedido de Venda ##
             // ########################################
             DbSelectArea( "SC5" )
             DbSetOrder(1)
             RecLock("SC5",.T.)
             SC5->C5_FILIAL  := aGeracao[nContar,03]
             SC5->C5_NUM     := cDoc
             SC5->C5_TIPO    := "N"
             SC5->C5_CLIENTE := aGeracao[nContar,04]
             SC5->C5_LOJACLI := aGeracao[nContar,05]
             SC5->C5_CLIENT  := aGeracao[nContar,04]
             SC5->C5_LOJAENT := aGeracao[nContar,05]
             SC5->C5_TIPOCLI := "F"
             SC5->C5_EMISSAO := Date()
             SC5->C5_MOEDA   := 1
             SC5->C5_VEND1   := Posicione( "SA1", 1, xFilial("SA1") + aGeracao[nContar,04] + aGeracao[nContar,05], "A1_VEND"  )
             SC5->C5_CONDPAG := Posicione( "SA1", 1, xFilial("SA1") + aGeracao[nContar,04] + aGeracao[nContar,05], "A1_COND"  )
             SC5->C5_TABELA  := Posicione( "SA1", 1, xFilial("SA1") + aGeracao[nContar,04] + aGeracao[nContar,05], "A1_TABELA")
             SC5->C5_TRANSP  := Posicione( "SA1", 1, xFilial("SA1") + aGeracao[nContar,04] + aGeracao[nContar,05], "A1_TRANSP")                  
             SC5->C5_TPFRETE := "C"
             MsUnlock()
             
          Else

             cDoc := T_JAEXISTE->C6_NUM
             
          Endif
                                                 
          // ########################################
          // Pesquisa a tabela de preço do cliente ##
          // ########################################
          xx_Tab_Preco := Posicione( "SA1", 1, xFilial("SA1") + aGeracao[nContar,04] + aGeracao[nContar,05], "A1_TABELA")

          // #########################################
          // Limpa o array para receber os produtos ##
          // #########################################
          aAbrePro := {}

          // ###################################################################################                                            
          // Seleciona os produtos pelo cronograma para inclusão dos itens do pedido de venda ##
          // ###################################################################################
          If Select("T_PRODUTOS") > 0
             T_PRODUTOS->( dbCloseArea() )
          EndIf

          cSql := ""
          cSql := "SELECT Z3P.Z3P_FILIAL,"
          cSql += "       Z3P.Z3P_DATA  ,"	
          cSql += "       Z3P.Z3P_HORA  ,"	
          cSql += "       Z3P.Z3P_USUA  ,"	
          cSql += "       Z3P.Z3P_CODI  ,"	
          cSql += "       Z3P.Z3P_TREG  ,"	
          cSql += "       Z3P.Z3P_DENT1 ,"
	      cSql += "       Z3P.Z3P_HENT1 ,"
	      cSql += "       Z3P.Z3P_QENT1 ,"
          cSql += "       Z3P.Z3P_DENT2 ,"
	      cSql += "       Z3P.Z3P_HENT2 ,"
	      cSql += "       Z3P.Z3P_QENT2 ,"
          cSql += "       Z3P.Z3P_DENT3 ,"
	      cSql += "       Z3P.Z3P_HENT3 ,"
	      cSql += "       Z3P.Z3P_QENT3 ,"
          cSql += "       Z3P.Z3P_DENT4 ,"
	      cSql += "       Z3P.Z3P_HENT4 ,"
	      cSql += "       Z3P.Z3P_QENT4 ,"
          cSql += "       Z3P.Z3P_DENT5 ,"
	      cSql += "       Z3P.Z3P_HENT5 ,"
	      cSql += "       Z3P.Z3P_QENT5 ,"
          cSql += "       Z3P.Z3P_DENT6 ,"
	      cSql += "       Z3P.Z3P_HENT6 ,"
	      cSql += "       Z3P.Z3P_QENT6 ,"
          cSql += "       Z3P.Z3P_DENT7 ,"
	      cSql += "       Z3P.Z3P_HENT7 ,"
	      cSql += "       Z3P.Z3P_QENT7 ,"
          cSql += "       Z3P.Z3P_ESPA  ,"
          cSql += "       Z3P.Z3P_PROD  ,"
	      cSql += "       SA7.A7_PRODUTO,"
	      cSql += "       SB1.B1_DESC   ,"
	      cSql += "       SB1.B1_TS     ,"
	      cSql += "       SB1.B1_UM     ,"
	      cSql += "       DA1.DA1_PRCVEN "
          cSql += "  FROM " + RetSqlName("Z3P") + " Z3P, "
          cSql += "       " + RetSqlName("SA7") + " SA7, "
          cSql += "       " + RetSqlName("SB1") + " SB1, "
	      cSql += "       " + RetSqlName("DA1") + " DA1  "
          cSql += " WHERE Z3P.Z3P_FILIAL = '" + Alltrim(aGeracao[nContar,03]) + "'"
          cSql += "   AND Z3P.Z3P_CODI   = '" + Alltrim(aGeracao[nContar,06]) + "'"
          cSql += "   AND Z3P.D_E_L_E_T_ = ''"
          cSql += "   AND SA7.A7_CODCLI  = Z3P.Z3P_PROD"
          cSql += "   AND SA7.A7_CLIENTE = '" + Alltrim(aGeracao[nContar,04]) + "'"
          cSql += "   AND SA7.A7_LOJA    = '" + Alltrim(aGeracao[nContar,05]) + "'"
          cSql += "   AND SA7.D_E_L_E_T_ = ''"
          cSql += "   AND SB1.B1_COD     = SA7.A7_PRODUTO"
          cSql += "   AND SB1.D_E_L_E_T_ = ''"
          cSql += "   AND DA1.DA1_CODTAB = '" + Alltrim(xx_Tab_Preco) + "'"
          cSql += "   AND DA1.DA1_CODPRO = SA7.A7_PRODUTO"
          cSql += "   AND DA1.D_E_L_E_T_ = ''"

          cSql := ChangeQuery( cSql )
          dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PRODUTOS", .T., .T. )





          T_PRODUTOS->( DbGoTop() )
           
          WHILE !T_PRODUTOS->( EOF() )
           
              For nBaixo = 1 to 7
              
                  j := Str(nBaixo,1)

                  y_Data := Ctod(Substr(T_PRODUTOS->(Z3P_DENT&J),01,02) + "/" + ;
                                 Substr(T_PRODUTOS->(Z3P_DENT&J),03,02) + "/" + ;
                                 Strzero((2000 + INT(VAL(Substr(T_PRODUTOS->(Z3P_DENT&J),05,02)))),4))

                  y_Quan := VAL(T_PRODUTOS->(Z3P_QENT&J))

                  If y_Data == Ctod("  /  /    ")
                     Loop
                  Endif

                  aAdd( aAbrePro, { T_PRODUTOS->A7_PRODUTO	        ,; // 01 - Código do Produto do Protheus
                                    T_PRODUTOS->B1_UM 	            ,; // 02 - Unidade de Medida do Produto
                                    y_Data                          ,; // 03 - Data de Entrega
                                    y_Quan                          ,; // 04 - Quantidade do Produto
                                    T_PRODUTOS->DA1_PRCVEN          ,; // 05 - Valor Unitário                        
                                    y_Quan * T_PRODUTOS->DA1_PRCVEN ,; // 06 - Valor Total do Produto
                                    T_PRODUTOS->B1_TS               ,; // 07 - TES de Saída do Produto
                                    aGeracao[nContar,01]            }) // 08 - Nº do Pedido de Compra

              Next nBaixo

              T_PRODUTOS->( DbSkip() )
              
          ENDDO   

          // ############################################################
          // Ordena o array aAbrePro pela data de entrega dos produtos ##
          // ############################################################
           ASORT(aAbrePro,,,{ | x,y | x[3] < y[3] } )

          // #####################################
          // Inicialização da Variável nSeqItem ##
          // #####################################
          nSeqItem := "00"
          
          // ######################################################
          // Laço de inclusão, aletração ou exclusão de produtos ##
          // ######################################################
          For nVenda = 1 to Len(aAbrePro)

              // ##########################################################################
              // Prepara a data para pesquisar na tabela SC6 - Itens de Pedidos de Venda ##
              // ##########################################################################
              y_Entrega := Substr(Dtoc(aAbrePro[nVenda,03]),07,04) + ;
                           Substr(Dtoc(aAbrePro[nVenda,03]),04,02) + ;
                           Substr(Dtoc(aAbrePro[nVenda,03]),01,02)
          
              // #####################################################################################
              // Verifica se o registro deve ser incluído, alteerado ou excluído do pedido de venda ##
              // #####################################################################################
              If Select("T_CADASTRO") > 0
                 T_CADASTRO->( dbCloseArea() )
              EndIf

              cSql := "" 
              cSql := "SELECT C6_FILIAL ,"
              cSql += "       C6_NUM    ,"
              cSql += "       C6_ITEM   ,"
	          cSql += "       C6_PRODUTO,"
	          cSql += "       C6_QTDVEN ,"
	          cSql += "       C6_ENTREG ,"
	          cSql += "       C6_NUMPCOM "
              cSql += "  FROM " + RetSqlName("SC6")
              cSql += " WHERE C6_FILIAL  = '" + Alltrim(aGeracao[nContar,03]) + "'"
              cSql += "   AND C6_CLI     = '" + Alltrim(aGeracao[nContar,04]) + "'"
              cSql += "   AND C6_LOJA    = '" + Alltrim(aGeracao[nContar,05]) + "'"
              cSql += "   AND C6_PRODUTO = '" + Alltrim(aAbrePro[nVenda,01])  + "'"
              cSql += "   AND C6_ENTREG  = '" + Dtos(aAbrePro[nVenda,03])     + "'"
              cSql += "   AND C6_NUMPCOM = '" + Alltrim(aAbrePro[nVenda,08])  + "'"
              cSql += "   AND D_E_L_E_T_ = ''"

              cSql := ChangeQuery( cSql )
              dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CADASTRO", .T., .T. )
              TcSetField( "T_CADASTRO", "C6_ENTREG" ,"D", 8, 0 )

              If T_CADASTRO->( EOF() )

                 // ##########################################
                 // Se quantidade = 0, não inclui o produto ##
                 // ##########################################
                 If aAbrePro[nVenda,04] == 0
                    Loop
                 Endif

                 // ###############################
                 // Incrementa a vaiável C6_ITEM ##
                 // ###############################              
                 nSeqItem := Soma1(nSeqItem, Len(nSeqItem))              

                 // ##################################
                 // Incluir o produto na tabela SC6 ##
                 // ##################################
                 DbSelectArea( "SC6" )
                 DbSetOrder(1)
                 RecLock("SC6",.T.)
                 SC6->C6_FILIAL  := aGeracao[nContar,03]
                 SC6->C6_NUM     := cDoc
                 SC6->C6_CLI     := aGeracao[nContar,04]
                 SC6->C6_LOJA    := aGeracao[nContar,05]
                 SC6->C6_ITEM    := nSeqItem 
                 SC6->C6_PRODUTO := aAbrePro[nVenda,01]
   	             SC6->C6_UM      := aAbrePro[nVenda,02]
                 SC6->C6_QTDVEN  := aAbrePro[nVenda,04]
                 SC6->C6_PRCVEN  := aAbrePro[nVenda,05]
                 SC6->C6_PRUNIT  := aAbrePro[nVenda,05]
                 SC6->C6_VALOR   := aAbrePro[nVenda,06]
                 SC6->C6_TES     := aAbrePro[nVenda,07]
                 SC6->C6_NUMPCOM := aAbrePro[nVenda,08]
                 SC6->C6_ENTREG  := aAbrePro[nVenda,03]
                 MsUnlock()

              Else
              
                 // #############################################################################
                 // Se quantidade que veio for = a ZERO, elimina o registro do pedido de venda ##
                 // #############################################################################
                 If aAbrePro[nVenda,04] == 0
                    DbSelectArea("SC6")
                    DbSetOrder(1)
                    If dbSeek(aGeracao[nContar,03] + T_CADASTRO->C6_NUM + T_CADASTRO->C6_ITEM + T_CADASTRO->C6_PRODUTO)
                       RecLock("SC6",.F.)
                       DbDelete()
                       MsUnLock()              
                    Endif
                 Else
                    
                    // ######################################################################################################################
                    // Se quantidade que veio for diferente da quantidade que existe, altera a quantidade e o valor total do produto no PV ##
                    // ######################################################################################################################
                    If aAbrePro[nVenda,04] <> T_CADASTRO->C6_QTDVEN    
                       DbSelectArea("SC6")
                       DbSetOrder(1)
                       If dbSeek(aGeracao[nContar,03] + T_CADASTRO->C6_NUM + T_CADASTRO->C6_ITEM + T_CADASTRO->C6_PRODUTO)
                          RecLock("SC6",.F.)
                          SC6->C6_QTDVEN  := aAbrePro[nVenda,04]
                          SC6->C6_VALOR   := aAbrePro[nVenda,06]
                          MsUnLock()              
                       Endif
                    Endif
                 Endif
                    
              Endif
              
         Next nVenda

         // ##############################################################
         // Grava o número do pedido de venda no registro da tabela Z1P ##
         // ##############################################################
//         cSql := ""         
//         cSql := "UPDATE " + RetSqlName("Z1P")
//         cSql += "   SET "
//         cSql += "   Z1P_PVEN = '"   + Alltrim(cDoc) + "',"
//         cSql += "   Z1P_STAT = '05'" // Legenda Azul - Indica pedido de venda gerado
//         cSql += " WHERE Z1P_FILIAL = '" + Alltrim(aGeracao[nContar,03]) + "'"
//         cSql += "   AND Z1P_CODI   = '" + Alltrim(aGeracao[nContar,06]) + "'"
//         cSql += "   AND Z1P_PCOM   = '" + Alltrim(aGeracao[nContar,01]) + "'"
//         cSql += "   AND D_E_L_E_T_ = ''"
//
//         _nErro := TcSqlExec(cSql) 

         DbSelectArea("Z1P")
         DbSetorder(3)
         If DbSeek(aGeracao[nContar,03] + aGeracao[nContar,06] + aGeracao[nContar,01])
            RecLock("Z1P",.F.)  
            Z1P->Z1P_PVEN := cDoc
            Z1P->Z1P_STAT := "05"
            MsUnlock()
         Endif   

      Next nContar
         
   END TRANSACTION      

   // ##########################################################################
   // Verifica se todos os produto do controle foram gerados pedidos de venda ##
   // ##########################################################################      
   If Select("T_GERADOS") > 0
      T_GERADOS->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT Z1P_FILIAL,"
   cSql += "       Z1P_CODI  ,"
   cSql += "   	   Z1P_STAT  ,"
   cSql += "       Z1P_PVEN   "
   cSql += "  FROM " + RetSqlName("Z1P")
   cSql += " WHERE Z1P_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
   cSql += "   AND Z1P_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
   cSql += "   AND D_E_L_E_T_ = ''
  
   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_GERADOS", .T., .T. )

   T_GERADOS->( DbGoTop() )

   lGerados := .T.
   
   WHILE !T_GERADOS->( EOF() )
   
      If T_GERADOS->Z1P_STAT == "05" .And. !Empty(Alltrim(T_GERADOS->Z1P_PVEN))
      Else
         lGerados := .F.
         Exit
      Endif
      
      T_GERADOS->( DbSkip() )
      
   ENDDO
                                                                                       
   // #################################################################################
   // Grava Status 05 - Azul em caso de todos os pedidos de venda terem sido gerados ##
   // #################################################################################
   If lGerados == .T.

//      cSql := ""
//      cSql := "UPDATE " + RetSqlName("ZIT")
//      cSql += "   SET "
//      cSql += "   ZIT_STAT = '05'" 
//      cSql += " WHERE ZIT_FILIAL = '" + Alltrim(aLista[oLista:nAt,02]) + "'"
//      cSql += "   AND ZIT_CODI   = '" + Alltrim(aLista[oLista:nAt,03]) + "'"
//      cSql += "   AND D_E_L_E_T_ = ''
//
//      _nErro := TcSqlExec(cSql) 

      DbSelectArea("ZIT")
      DbSetorder(1)
      If DbSeek(aLista[oLista:nAt,02] + aLista[oLista:nAt,03])
         RecLock("ZIT",.F.)  
         ZIT->ZIT_STAT := "05"
         MsUnlock()
      Endif   
      
    Endif

    oDlgDD:End()

    PsqdadosEDI()

Return(.T.)

// ##########################################
// Função que grava o status da importação ##
// ##########################################
Static Function GravastatusEDI(kStatus)

   // ##########################################
   // Recolhe informações do segmento inicial ##
   // ##########################################
   RecLock("ZIT",.T.)
   ZIT->ZIT_FILIAL := cFilAnt
   ZIT->ZIT_DATA   := DATE()
   ZIT->ZIT_HORA   := TIME()
   ZIT->ZIT_USUA   := CUSERNAME
   ZIT->ZIT_CODI   := nControle
   ZIT->ZIT_STAT   := kStatus
   ZIT->ZIT_ARQU   := Alltrim(cCaminho)
   MsUnlock()
   
Return(.T.)

// ###########################################################################################
// Função que grava o status da tabela ZIT e Z1P (Na Importação e na alteração de produtos) ##
// ###########################################################################################
Static Function GStatusZITZ1P(kControle)

   Local cSql           := ""
   Local lVinculo       := .F.
   Local lProdutoNovo   := .F.
   Local cTextoStatus   := ""

   // #####################################       
   // Grava o Status na tabela ZIT e Z1P ##
   // #####################################
   If Select("T_CONSISTE") > 0
      T_CONSISTE->( dbCloseArea() )
   EndIf
   
   cSql := ""
   cSql := "SELECT Z1P.Z1P_FILIAL,"	
   cSql += "       Z1P.Z1P_DATA	 ,"
   cSql += "       Z1P.Z1P_HORA	 ,"
   cSql += "       Z1P.Z1P_USUA	 ,"
   cSql += "       Z1P.Z1P_CODI	 ,"
   cSql += "       Z1P.Z1P_TREG	 ,"
   cSql += "       Z1P.Z1P_CFAB	 ,"
   cSql += "       Z1P.Z1P_IPRO	 ,"
   cSql += "       Z1P.Z1P_DPRO	 ,"
   cSql += "       Z1P.Z1P_IPAN	 ,"
   cSql += "       Z1P.Z1P_DPAN	 ,"
   cSql += "       Z1P.Z1P_CITE	 ,"
   cSql += "       Z1P.Z1P_CFOR	 ,"
   cSql += "       Z1P.Z1P_PCOM	 ,"
   cSql += "       Z1P.Z1P_CLOC	 ,"
   cSql += "       Z1P.Z1P_CONT	 ,"
   cSql += "       Z1P.Z1P_DECI	 ,"
   cSql += "       Z1P.Z1P_TFOR	 ,"
   cSql += "       Z1P.Z1P_CLIE	 ,"
   cSql += "       Z1P.Z1P_LOJA	 ,"
   cSql += "       Z1P.Z1P_UNID	 ,"
   cSql += "       Z1P.Z1P_STAT  ,"
   cSql += "       Z1P.Z1P_PVEN   "
   cSql += "  FROM " + RetSqlName("Z1P") + " Z1P "
   cSql += " WHERE Z1P.Z1P_FILIAL = '" + Alltrim(cFilAnt)   + "'"
   cSql += "   AND Z1P.Z1P_CODI   = '" + Alltrim(kControle) + "'"
   cSql += "   AND Z1P.D_E_L_E_T_ = ''"
   
   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CONSISTE", .T., .T. )

   T_CONSISTE->( DbGoTop() )
   
   WHILE !T_CONSISTE->( EOF() )
                                            
      // ###################################
      // Inicializa os controle de Status ##
      // ###################################
      lVinculo     := .F. // Validação de vínculo de Produtos X Clientes
      lProdutoNovo := .F. // Validação de novo produto
      lTemOP       := .F. // Validação de Produto já tem OP vinculada
      lTES         := .F. // Validação de TES de Saída 
      lPreco       := .F. // Validação se produto está contido em tabela de preço
      lVendedor    := .F. // Validação de vendedor
      lCondicao    := .F. // Validação de Condição de Pagamento
      lTabela      := .F. // Validação de Tabela de Preço
      lTranspo     := .F. // Validação de Transportadora
      lSemTabela   := .F. // Valida de Produto está contido na tabela de preço 
      lAtiva       := .F. // Valida de tabela de preço está ativa
      lvencida     := .F. // Valida se tabela de preço está vencida

      // ########################################################################
      // Verifica se o produto tem vínculo na Tabela SA7 (Produtos X Clientes) ##
      // ########################################################################
      If Select("T_VINCULO") > 0
         T_VINCULO->( dbCloseArea() )
      EndIf

      cSql := ""
      cSql := "SELECT SA7.A7_CLIENTE,"
      cSql += "       SA7.A7_LOJA   ,"
	  cSql += "       SA7.A7_PRODUTO,"
   	  cSql += "	      SA7.A7_CODCLI ,"
   	  cSql += "       SB1.B1_TS      "
      cSql += "  FROM " + RetSqlName("SA7") + " SA7, "
      cSql += "       " + RetSqlName("SB1") + " SB1  "
      cSql += " WHERE SA7.A7_CLIENTE = '" + Alltrim(T_CONSISTE->Z1P_CLIE) + "'"
	  cSql += "   AND SA7.A7_LOJA    = '" + Alltrim(T_CONSISTE->Z1P_LOJA) + "'"
	  cSql += "   AND SA7.A7_CODCLI  = '" + Alltrim(T_CONSISTE->Z1P_CITE) + "'"
	  cSql += "   AND SA7.D_E_L_E_T_ = ''"
	  cSql += "   AND SB1.B1_COD     = SA7.A7_PRODUTO"
	  cSql += "   AND SB1.D_E_L_E_T_ = ''"
   
      cSql := ChangeQuery( cSql )
      dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_VINCULO", .T., .T. )
   
      // ####################################################################
      // Carrega as variáveis lVinculo e lTES conforme retorno da pesquisa ##
      // ####################################################################
      If T_VINCULO->( EOF() )
         lVinculo  := .F.
         lTES      := .T.
         _Cadastro := ""
      Else
         lVinculo  := .T.         
         lTES      := IIF(Empty(Alltrim(T_VINCULO->B1_TS)), .F., .T.)
         _Cadastro := T_VINCULO->A7_PRODUTO  
      Endif
     
      // ############################################## 
      // Verifica se o registro já tem pedido gerado ##
      // ##############################################
      If lVinculo == .T.
        
         If Select("T_PEDIDO") > 0
            T_PEDIDO->( dbCloseArea() )
         EndIf

         cSql := ""
         cSql := "SELECT C6_FILIAL ,"
         cSql += "       C6_ITEM   ,"
         cSql += "	     C6_PRODUTO,"
 	     cSql += "       C6_QTDVEN ,"
 	     cSql += "       C6_PRCVEN ,"
 	     cSql += "       C6_NUMPCOM,"
 	     cSql += "       C6_NUMOP   "
         cSql += "  FROM " + RetSqlName("SC6")
         cSql += " WHERE C6_FILIAL  = '" + Alltrim(cFilAnt)               + "'"
         cSql += "   AND C6_NUMPCOM = '" + Alltrim(T_CONSISTE->Z1P_PCOM)  + "'"
         cSql += "   AND C6_PRODUTO = '" + Alltrim(T_VINCULO->A7_PRODUTO) + "'"
         cSql += "   AND D_E_L_E_T_ = ''"
                    
         cSql := ChangeQuery( cSql )
         dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PEDIDO", .T., .T. )

         If T_PEDIDO->( EOF() )
            lProdutoNovo := .T.
            lTemOP       := .F.
         Else

            lProdutoNovo := .F.
            
            If Empty(alltrim(T_PEDIDO->C6_NUMOP))
               lTemOP := .F.
            Else
               lTemOP := .T.
            Endif      
         Endif
         
      Else
         
         lProdutoNovo := .T.
         lTemOp       := .F.
         
      Endif
                                      
      // ############################################################################################################################## 
      // Verifica se cliente possui as configurações de vendedor, transportadora, tabela de preço, condição de pagamento no cadastro ##
      // ############################################################################################################################## 
      lVendedor := IIF(Empty(Alltrim(Posicione( "SA1", 1, xFilial("SA1") + T_CONSISTE->Z1P_CLIE + T_CONSISTE->Z1P_LOJA, "A1_VEND")))  , .F., .T.)
      lCondicao := IIF(Empty(Alltrim(Posicione( "SA1", 1, xFilial("SA1") + T_CONSISTE->Z1P_CLIE + T_CONSISTE->Z1P_LOJA, "A1_COND")))  , .F., .T.)
      lTabela   := IIF(Empty(Alltrim(Posicione( "SA1", 1, xFilial("SA1") + T_CONSISTE->Z1P_CLIE + T_CONSISTE->Z1P_LOJA, "A1_TABELA"))), .F., .T.)
      lTranspo  := IIF(Empty(Alltrim(Posicione( "SA1", 1, xFilial("SA1") + T_CONSISTE->Z1P_CLIE + T_CONSISTE->Z1P_LOJA, "A1_TRANSP"))), .F., .T.)                  

      // #################################################################################################
      // Se exite tabela de preço vinculada ao cliente, verifica se o produto está contido nesta tabela ##
      // #################################################################################################
      If lTabela == .T.
      
         If lVinculo == .T.
       
            If Select("T_TABELAPRECO") > 0
               T_TABELAPRECO->( dbCloseArea() )
            EndIf

            cSql := ""
            cSql := "SELECT DA0_CODTAB,"
            cSql += "       DA0_ATIVO ,"
            cSql += "       DA0_DATDE ,"
            cSql += "       DA0_DATATE "
            cSql += "  FROM " + RetSqlName("DA0")
            cSql += " WHERE DA0_CODTAB = '" + Alltrim(Posicione( "SA1", 1, xFilial("SA1") + T_CONSISTE->Z1P_CLIE + T_CONSISTE->Z1P_LOJA, "A1_TABELA")) + "'" 
            cSql += "   AND D_E_L_E_T_ = ''"

            cSql := ChangeQuery( cSql )
            dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_TABELAPRECO", .T., .T. )

            If T_TABELAPRECO->( EOF() )
               lSemTabela := .F. // .F. indica que não tem tabela de preço
               lAtiva     := .T. // .T. indica que está ativa
               lVencida   := .F. // .F. indica que não está vencida 
               lSemPreco  := .T. // .T. indica que produto está contido na tabela de preço  
            Else
               lSemTabela := .T.             
               lAtiva     := IIF(T_TABELAPRECO->DA0_ATIVO == "1", .T., .F.)

               _DataDe    := Ctod(Substr(T_TABELAPRECO->DA0_DATDE,07,02) + "/" + ;
                                  Substr(T_TABELAPRECO->DA0_DATDE,05,02) + "/" + ;
                                  Substr(T_TABELAPRECO->DA0_DATDE,01,04))

               _DataAte   := Ctod(Substr(T_TABELAPRECO->DA0_DATATE,07,02) + "/" + ;
                                  Substr(T_TABELAPRECO->DA0_DATATE,05,02) + "/" + ;
                                  Substr(T_TABELAPRECO->DA0_DATATE,01,04))

               lVencida := IIF((Date() >= _DataDe .And. Date() <= _DataAte), .F. ,.T.)

               // ######################################################
               // Verifica se produto está contida na tabela de preço ##
               // ######################################################
               If Select("T_PRECOPRODUTO") > 0
                  T_PRECOPRODUTO->( dbCloseArea() )
               EndIf

               cSql := ""
               cSql := "SELECT DA1_PRCVEN""
               cSql += "  FROM " + RetSqlName("DA1")
               cSql += " WHERE DA1_CODTAB = '" + Alltrim(T_TABELAPRECO->DA0_CODTAB) + "'"
               cSql += "   AND DA1_CODPRO = '" + Alltrim(_Cadastro) + "'"
               cSql += "   AND D_E_L_E_T_ = ''"                  
                  
               cSql := ChangeQuery( cSql )
               dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PRECOPRODUTO", .T., .T. )
      
               lSemPreco  := IIF(T_PRECOPRODUTO->( EOF() ), .F., .T.)
            
            Endif
      
         Endif
      
      Endif

      // #############################     
      // Grava o Status do registro ##
      // #############################

      // ##########################################
      // Inicializa o Status com Verde - Tudo Ok ##
      // ##########################################
//      cSql := ""
//      cSql := "UPDATE " + RetSqlName("Z1P")
//      cSql += "   SET "
//      cSql += "   Z1P_STAT = '02'"
//      cSql += " WHERE Z1P_FILIAL = '" + Alltrim(cFilAnt)              + "'"
//      cSql += "   AND Z1P_CODI   = '" + Alltrim(kControle)            + "'"
//      cSql += "   AND Z1P_CITE   = '" + Alltrim(T_CONSISTE->Z1P_CITE) + "'"
//      cSql += "   AND D_E_L_E_T_ = ''
//      cSql += "   AND Z1P_PVEN   = ''"
//
//      _nErro := TcSqlExec(cSql) 

      DbSelectArea("Z1P")
      DbSetorder(2)
      If DbSeek(cFilAnt + kControle + T_CONSISTE->Z1P_CITE)
         RecLock("Z1P",.F.)  
         Z1P->Z1P_STAT := "02"
         MsUnlock()
      Endif   

      // ##############################################################################
      // Se não existir o vínculo de produtos X cliente (SA7) Status = 02 (Vermelho) ##
      // ##############################################################################
      If lVinculo == .F.

//         cSql := ""
//         cSql := "UPDATE " + RetSqlName("Z1P")
//         cSql += "   SET "
//         cSql += "   Z1P_STAT = '08'"
//         cSql += " WHERE Z1P_FILIAL = '" + Alltrim(cFilAnt)              + "'"
//         cSql += "   AND Z1P_CODI   = '" + Alltrim(kControle)            + "'"
//         cSql += "   AND Z1P_CITE   = '" + Alltrim(T_CONSISTE->Z1P_CITE) + "'"
//         cSql += "   AND D_E_L_E_T_ = ''
//
//         _nErro := TcSqlExec(cSql) 

         DbSelectArea("Z1P")
         DbSetorder(2)
         If DbSeek(cFilAnt + kControle + T_CONSISTE->Z1P_CITE)
            RecLock("Z1P",.F.)  
            Z1P->Z1P_STAT := "02"
            MsUnlock()
         Endif   
         
      Endif
                                                   
      // ##########################################
      // Se registro já posui OP erada, bloqueia ##
      // ##########################################
      If lTemOP == .T.
      
//         cSql := ""
//         cSql := "UPDATE " + RetSqlName("Z1P")
//         cSql += "   SET "
//         cSql += "   Z1P_STAT = '07'"
//         cSql += " WHERE Z1P_FILIAL = '" + Alltrim(cFilAnt)              + "'"
//         cSql += "   AND Z1P_CODI   = '" + Alltrim(kControle)            + "'"
//         cSql += "   AND Z1P_CITE   = '" + Alltrim(T_CONSISTE->Z1P_CITE) + "'"
//         cSql += "   AND D_E_L_E_T_ = ''
//
//         _nErro := TcSqlExec(cSql) 

         DbSelectArea("Z1P")
         DbSetorder(2)
         If DbSeek(cFilAnt + kControle + T_CONSISTE->Z1P_CITE)
            RecLock("Z1P",.F.)  
            Z1P->Z1P_STAT := "07"
            MsUnlock()
         Endif   

      Endif

      // ##########################################
      // Prepara o texto do Status para gravação ##
      // ##########################################
      cTextoStatus := "" 

      // ####################################################################      
      // 01 - Produto(s) sem vínculo com o Cadastro de Produtos X Clientes ##
      // ####################################################################      
      If lVinculo == .F.
         cTextoStatus := cTextoStatus + "01|" 
      Endif
      
      // ###################################################
      // 02 - Produto(s) já possui(em) OP(s) vínculada(s) ##
      // ###################################################      
      If lTemOP == .T.
         cTextoStatus := cTextoStatus + "02|"
      Endif
      
      // ############################################################
      // 03 - Cliente sem tabela de preço indicada em seu cadastro ##
      // ############################################################      
      If lTabela == .F.
         cTextoStatus := cTextoStatus + "03|"
      Endif
        
      // #####################################################         
      // 04 - Cliente sem vendedor indicado em seu cadastro ##
      // #####################################################      
      If lVendedor == .F.
         cTextoStatus := cTextoStatus + "04|"
      Endif
         
      // ###########################################################      
      // 05 - Cliente sem transportadora indicada em seu cadastro ##
      // ###########################################################      
      If lTranspo == .F.
         cTextoStatus := cTextoStatus + "05|"
      Endif
            
      // ##################################################################
      // 06 - Cliente sem condição de pagamento indicado em seu cadastro ##
      // ##################################################################      
      If lCondicao == .F.
         cTextoStatus := cTextoStatus + "06|"
      Endif

      // ###############################################################
      // 07 - Produto(s) em indicação de TES de Saída em seu cadastro ##
      // ###############################################################      
      If lTES == .F.
         cTextoStatus := cTextoStatus + "07|"
      Endif

      // ###################################
      // 08 - Tabela de preço inexistente ##
      // ###################################
      If lSemTabela == .F.
         cTextoStatus := cTextoStatus + "08|"
      Endif         

      // #####################################
      // 09 - Tabela de preço Ativa/Inativa ##
      // #####################################
      If lAtiva == .F.
         cTextoStatus := cTextoStatus + "09|"
      Endif         
       
      // ############################################## 
      // 10 - Indica se tabela de preço está vencida ##
      // ##############################################
      If lvencida == .T.
         cTextoStatus := cTextoStatus + "10|"
      Endif         

      // ############################################################## 
      // 11 - Indica que produto não está contido na tabela de preço ##
      // ##############################################################
      If lSemPreco  := .F.  
         cTextoStatus := cTextoStatus + "11|"
      Endif         

      If Empty(Alltrim(cTextoStatus))

//         cSql := ""
//         cSql := "UPDATE " + RetSqlName("Z1P")
//         cSql += "   SET "
//         cSql += "   Z1P_TEXT = '' ,"
//   
//         If Empty(Alltrim(T_CONSISTE->Z1P_PVEN)) 
//            cSql += "   Z1P_STAT = '02'"
//         Else
//            cSql += "   Z1P_STAT = '05'"
//         Endif   
//            
//         cSql += " WHERE Z1P_FILIAL = '" + Alltrim(cFilAnt)              + "'"
//         cSql += "   AND Z1P_CODI   = '" + Alltrim(kControle)            + "'"
//         cSql += "   AND Z1P_CITE   = '" + Alltrim(T_CONSISTE->Z1P_CITE) + "'"
//         cSql += "   AND D_E_L_E_T_ = ''
//
//         _nErro := TcSqlExec(cSql)

         DbSelectArea("Z1P")
         DbSetorder(2)
         If DbSeek(cFilAnt + kControle + T_CONSISTE->Z1P_CITE)
            RecLock("Z1P",.F.)  
            Z1P->Z1P_TEXT := ""
            If Empty(Alltrim(T_CONSISTE->Z1P_PVEN)) 
               Z1P->Z1P_STAT := "02"
            Else
               Z1P->Z1P_STAT := "05"
            Endif                  
            MsUnlock()
         Endif   

      Else

//         cSql := ""
//         cSql := "UPDATE " + RetSqlName("Z1P")
//         cSql += "   SET "
//         cSql += "   Z1P_TEXT = '" + Alltrim(cTextoStatus) + "',"
//         cSql += "   Z1P_STAT = '08'"
//         cSql += " WHERE Z1P_FILIAL = '" + Alltrim(cFilAnt)              + "'"
//         cSql += "   AND Z1P_CODI   = '" + Alltrim(kControle)            + "'"
//         cSql += "   AND Z1P_CITE   = '" + Alltrim(T_CONSISTE->Z1P_CITE) + "'"
//         cSql += "   AND D_E_L_E_T_ = ''
//
//         _nErro := TcSqlExec(cSql)
         
         DbSelectArea("Z1P")
         DbSetorder(2)
         If DbSeek(cFilAnt + kControle + T_CONSISTE->Z1P_CITE)
            RecLock("Z1P",.F.)  
            Z1P->Z1P_TEXT := Alltrim(cTextoStatus)
            Z1P->Z1P_STAT := "08"
            MsUnlock()
         Endif   

      Endif

      T_CONSISTE->( DbSkip() )
      
   ENDDO
                                                                                                   
   // ##############################################################################################
   // Verifica o Status dos produtos. Se todos = 02 Importação sem restrição, senão com restrição ##
   // ##############################################################################################
   If Select("T_STATUS") > 0
      T_STATUS->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT Z1P_STAT,"
   cSql += "       Z1P_PVEN "
   cSql += "  FROM " + RetSqlName("Z1P")
   cSql += " WHERE Z1P_FILIAL = '" + Alltrim(cFilAnt)   + "'"
   cSql += "   AND Z1P_CODI   = '" + Alltrim(kControle) + "'"
   cSql += "   AND D_E_L_E_T_ = ''"
       
   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_STATUS", .T., .T. )
   
   T_STATUS->( dBgOtOP() )
   
   lRestricao := .F.

   WHILE !T_STATUS->( EOF() )

      If T_STATUS->Z1P_STAT == "02"
      Else
         lRestricao := .T.
         Exit
      Endif
      
      T_STATUS->( DbSkip() )
      
   ENDDO
                                                                                                                         
   // ###################################################################################################################
   // Verifica se todos os pedidos de venda foram gerados. Neste caso, troca o status para 05 - Azul - Pedidos gerados ##
   // ###################################################################################################################
   T_STATUS->( dBgOtOP() )
   
   lPVGeRados := .T.

   WHILE !T_STATUS->( EOF() )

      If T_STATUS->Z1P_STAT == "05" .And. !Empty(Alltrim(T_STATUS->Z1P_PVEN))
      Else
         lPVGerados := .F.
         Exit
      Endif
      
      T_STATUS->( DbSkip() )
      
   ENDDO

   // #####################################################################################
   // Atualiza o Status da tabela ZIT Onde Verde Sem restrições, Vermelho Com Restrições ##
   // #####################################################################################
   DbSelectArea( "ZIT" )
   DbSetOrder(1)
   If DbSeek( cFilAnt + kControle)
      RecLock("ZIT",.F.)
      If lPVGerados == .T.    
         ZIT->ZIT_STAT := "05"      
      Else   
         If lRestricao == .F.
            ZIT->ZIT_STAT := "02"
         Else
            ZIT->ZIT_STAT := "08"
         Endif                  
      Endif   
      MsUnlock()
   Endif

Return(.T.)

// #####################################################
// Função que mostra as legendas dos pedidos de venda ##
// #####################################################
Static Function xxLegendas()

   Local cMemo1	 := ""
   Local cMemo2	 := ""
   Local oMemo1
   Local oMemo2

   Private oDlgXX

   DEFINE MSDIALOG oDlgXX TITLE "Programação Peças/Materiais - LEGENDA" FROM C(178),C(181) TO C(444),C(531) PIXEL

   @ C(003),C(002) Jpeg FILE "logocliente.png" Size C(114),C(030) PIXEL NOBORDER OF oDlgXX
   @ C(041),C(005) Jpeg FILE "br_verde.png"    Size C(009),C(009) PIXEL NOBORDER OF oDlgXX
   @ C(054),C(005) Jpeg FILE "br_vermelho.png" Size C(009),C(009) PIXEL NOBORDER OF oDlgXX
   @ C(067),C(005) Jpeg FILE "br_preto.png"    Size C(009),C(009) PIXEL NOBORDER OF oDlgXX
   @ C(080),C(005) Jpeg FILE "br_azul.png"     Size C(009),C(009) PIXEL NOBORDER OF oDlgXX
   @ C(093),C(005) Jpeg FILE "br_marrom.png"   Size C(009),C(009) PIXEL NOBORDER OF oDlgXX

   @ C(041),C(020) Say "Registros liberados para geração de pedidos de venda"       Size C(132),C(008) COLOR CLR_BLACK PIXEL OF oDlgXX
   @ C(055),C(020) Say "Registros sem vínculo no Cadastro de Produtos X Clientes"   Size C(139),C(008) COLOR CLR_BLACK PIXEL OF oDlgXX
   @ C(067),C(020) Say "Registros bloqueados (OP já Geradas para Pedido de Venda)"  Size C(148),C(008) COLOR CLR_BLACK PIXEL OF oDlgXX 
   @ C(081),C(020) Say "Pedidos de Venda gerados para os registros"                 Size C(106),C(008) COLOR CLR_BLACK PIXEL OF oDlgXX
   @ C(094),C(020) Say "Registro com erro de Importação"                            Size C(106),C(008) COLOR CLR_BLACK PIXEL OF oDlgXX

   @ C(036),C(002) GET oMemo1 Var cMemo1 MEMO Size C(168),C(001) PIXEL OF oDlgXX
   @ C(108),C(002) GET oMemo2 Var cMemo2 MEMO Size C(168),C(001) PIXEL OF oDlgXX

   @ C(113),C(069) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgXX ACTION( oDlgxx:End() )

   ACTIVATE MSDIALOG oDlgXX CENTERED 

Return(.T.)

// ########################################################################
// Função que abre as restrições encontradas para o registro selecionado ##
// ########################################################################
Static Function xxRestricoes()

   Local cMemo1	 := ""
   Local oMemo1
   
   Local aRestricao := {}
   Local oRestricao 

   aAdd( aRestricao, { IIF(U_P_OCCURS(aBrowse[oBrowse:nAt,20], "01", 1) == 0, "2", "8"), "01 - Produto sem vículo no Cadastro de Produtos X Clientes" } )
   aAdd( aRestricao, { IIF(U_P_OCCURS(aBrowse[oBrowse:nAt,20], "02", 1) == 0, "2", "8"), "02 - Produto já possui OP vinculada ao pedido de venda" })
   aAdd( aRestricao, { IIF(U_P_OCCURS(aBrowse[oBrowse:nAt,20], "03", 1) == 0, "2", "8"), "03 - Cliente sem tabela de preço indicado em seu cadastro" })
   aAdd( aRestricao, { IIF(U_P_OCCURS(aBrowse[oBrowse:nAt,20], "04", 1) == 0, "2", "8"), "04 - Cliente sem vendedor indicado em seu cadastro" })
   aAdd( aRestricao, { IIF(U_P_OCCURS(aBrowse[oBrowse:nAt,20], "05", 1) == 0, "2", "8"), "05 - Cliente sem transportadora indicada em seu cadastro" })
   aAdd( aRestricao, { IIF(U_P_OCCURS(aBrowse[oBrowse:nAt,20], "06", 1) == 0, "2", "8"), "06 - Cliente sem condição de pagamento indicado em seu cadastro" })
   aAdd( aRestricao, { IIF(U_P_OCCURS(aBrowse[oBrowse:nAt,20], "07", 1) == 0, "2", "8"), "07 - Produto sem indicação de TES de saída em seu cadastro" })       
   aAdd( aRestricao, { IIF(U_P_OCCURS(aBrowse[oBrowse:nAt,20], "08", 1) == 0, "2", "8"), "08 - Tabela de preços inexistente" })
   aAdd( aRestricao, { IIF(U_P_OCCURS(aBrowse[oBrowse:nAt,20], "08", 1) == 0, "2", "8"), "09 - Tabela de preços inativa" })
   aAdd( aRestricao, { IIF(U_P_OCCURS(aBrowse[oBrowse:nAt,20], "08", 1) == 0, "2", "8"), "10 - Tabela de preços vencida" })
   aAdd( aRestricao, { IIF(U_P_OCCURS(aBrowse[oBrowse:nAt,20], "08", 1) == 0, "2", "8"), "11 - Produto(s) não está(ão) contido(s) na tabela de preços" })
   
   Private oDlgRES

   DEFINE MSDIALOG oDlgRES TITLE "Programação de Peças/Materiais - RESTRIÇÕES DE IMPORTAÇÃO" FROM C(178),C(181) TO C(510),C(598) PIXEL

   @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(106),C(030) PIXEL NOBORDER OF oDlgRES
   
   @ C(036),C(002) GET oMemo1 Var cMemo1 MEMO Size C(202),C(001) PIXEL OF oDlgRES
   
   @ C(147),C(086) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgRES ACTION( oDlgRes:End() )

   oRestricao := TCBrowse():New( 050 , 005, 260, 135,,{"Leg"                      ,;
                                                       "Descrição das Restrições" ,},{20,50,50,50},oDlgRES,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

   oRestricao:SetArray(aRestricao) 

   oRestricao:bLine := {||{ If(aRestricao[oRestricao:nAt,01] == "1", oBranco   ,;
                            If(aRestricao[oRestricao:nAt,01] == "2", oVerde    ,;
                            If(aRestricao[oRestricao:nAt,01] == "3", oPink     ,;                         
                            If(aRestricao[oRestricao:nAt,01] == "4", oAmarelo  ,;                         
                            If(aRestricao[oRestricao:nAt,01] == "5", oAzul     ,;                         
                            If(aRestricao[oRestricao:nAt,01] == "6", oLaranja  ,;                         
                            If(aRestricao[oRestricao:nAt,01] == "7", oPreto    ,;                         
                            If(aRestricao[oRestricao:nAt,01] == "8", oVermelho ,;
                            If(aRestricao[oRestricao:nAt,01] == "9", oEncerra, ""))))))))),;                         
                            aRestricao[oRestricao:nAt,02] }}

   ACTIVATE MSDIALOG oDlgRES CENTERED 

Return(.T.)
