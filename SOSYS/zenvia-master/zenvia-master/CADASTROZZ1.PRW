#INCLUDE 'protheus.ch'
#INCLUDE 'parmtype.ch'
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#include "restful.ch"
#INCLUDE "TBICONN.CH"

// #####################################################################################
// SOSYS                                                                              ##
// ---------------------------------------------------------------------------------- ##
// Referencia: CADASTROZZ1.PRW                                                        ##
// Parâmetros: Nenhum                                                                 ##
// Tipo......: (X) Programa  ( ) Ponto de Entrada ( ) Gatilho                         ##
// ---------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                                ##
// Data......: 08/07/2021                                                             ##
// Objetivo..: Manutenção do Cadastro de Produtos X SKU (ZZ1)                         ## 
// #####################################################################################

User Function CADASTROZZ1()

   Private aBrowse := {}
   
   Private oDlg
   
   aAdd( aBrowse, { "", "", "", "", "", "", "", 0 })
              
   // Envia para a função que carrega o array aBrowse                        
   XCargaGridTipo(0)
   
   DEFINE MSDIALOG oDlg TITLE "Cadastro Produtos X SKU" FROM C(183),C(002) TO C(620),C(1000) PIXEL

   @ C(005),C(005) Say "Produtos X SKU" Size C(180),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(203),C(005) Button "Incluir"    Size C(037),C(012) PIXEL OF oDlg ACTION( XMan_Tipo("I") )
   @ C(203),C(043) Button "Alterar"    Size C(037),C(012) PIXEL OF oDlg ACTION( XMan_Tipo("A") )
   @ C(203),C(081) Button "Excluir"    Size C(037),C(012) PIXEL OF oDlg ACTION( XMan_Tipo("E") )
   @ C(203),C(461) Button "Voltar"     Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

   // Desenha o Browse
   oBrowse := TCBrowse():New( 020 , 005, 633, 230,,{'Código Produto'     ,;
                                                    'Descrição Produtos' ,;
                                                    'SKU'                ,;
                                                    'Natureza'           ,;
                                                    'Descrição Naturezas',;
                                                    'TES'                ,;
                                                    'Descrição TES'      ,;
                                                    'Reg.ZZ1'            },;
                                                    {20,50,50,50},oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )

   // Seta vetor para a browse                            
   oBrowse:SetArray(aBrowse) 
    
   // Monta a linha a ser exibina no Browse
   oBrowse:bLine := {||{ aBrowse[oBrowse:nAt,01],;
                         aBrowse[oBrowse:nAt,02],;
                         aBrowse[oBrowse:nAt,03],;
                         aBrowse[oBrowse:nAt,04],;
                         aBrowse[oBrowse:nAt,05],;
                         aBrowse[oBrowse:nAt,06],;
                         aBrowse[oBrowse:nAt,07],;                         
                         aBrowse[oBrowse:nAt,08]}}

   ACTIVATE MSDIALOG oDlg CENTERED 

Return(.T.)

// Função que carrega o grid inicial
Static Function XCargaGridTipo(kTipo)

   Local cSql := ""

   aBrowse := {}

   If Select("T_ZZ1") > 0
      T_ZZ1->( dbCloseArea() )
   EndIf

   cSql:= ""
   cSql := "SELECT ZZ1.ZZ1_FILIAL,"
   cSql += "       ZZ1.ZZ1_COD   ," 
   cSql += "       ZZ1.ZZ1_DESC  ," 
   cSql += "       ZZ1.ZZ1_SKU   ," 
   cSql += "       ZZ1.ZZ1_NATURE," 
   cSql += "       SED.ED_DESCRIC,"
   cSql += "       ZZ1.ZZ1_TES   ,"   
   cSql += "       SF4.F4_TEXTO  ,"
   cSql += "       ZZ1.R_E_C_N_O_ AS REGZZ1"
   cSql += "  FROM " + RetSqlName("ZZ1") + " ZZ1 "
   cSql += " INNER JOIN " + RetSqlName("SED") + " SED ON SED.ED_CODIGO = ZZ1.ZZ1_NATURE AND SED.D_E_L_E_T_ = ''"
   cSql += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON SF4.F4_CODIGO = ZZ1.ZZ1_TES    AND SF4.D_E_L_E_T_ = ''"
   cSql += " WHERE ZZ1.D_E_L_E_T_ = '' "
   cSql += " GROUP BY  ZZ1.ZZ1_FILIAL, ZZ1.ZZ1_COD, ZZ1.ZZ1_DESC, ZZ1.ZZ1_SKU, ZZ1.ZZ1_NATURE,"
   cSql += "           SED.ED_DESCRIC, ZZ1.ZZ1_TES, SF4.F4_TEXTO, ZZ1.R_E_C_N_O_"
   cSql += " ORDER BY ZZ1_FILIAL, ZZ1_COD, ZZ1_DESC"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_ZZ1", .T., .T. )

   T_ZZ1->( DbGoTop() )

   WHILE !T_ZZ1->( EOF() )
      aAdd( abROWSE,{  T_ZZ1->ZZ1_COD   ,; // 01
                       T_ZZ1->ZZ1_DESC  ,; // 02   
                       T_ZZ1->ZZ1_SKU   ,; // 03
                       T_ZZ1->ZZ1_NATURE,; // 04
                       T_ZZ1->ED_DESCRIC,; // 05
                       T_ZZ1->ZZ1_TES   ,; // 06
                       T_ZZ1->F4_TEXTO  ,; // 07
                       T_ZZ1->REGZZ1    }) // 08
      T_ZZ1->( DbSkip() )
   ENDDO

   If Len(aBrowse) == 0
      aAdd( aBrowse, { "", "", "", "", "", "", "", 0 })
   Endif
                                
   If kTipo == 0
      Return(.T.)
   Endif
                                     
   // Seta vetor para a browse                            
   oBrowse:SetArray(aBrowse) 

   // Monta a linha a ser exibina no Browse
   oBrowse:bLine := {||{ aBrowse[oBrowse:nAt,01],;
                         aBrowse[oBrowse:nAt,02],;                         
                         aBrowse[oBrowse:nAt,03],;                         
                         aBrowse[oBrowse:nAt,04],;                                                                           
                         aBrowse[oBrowse:nAt,05],;                         
                         aBrowse[oBrowse:nAt,06],;                         
                         aBrowse[oBrowse:nAt,07],;                         
                         aBrowse[oBrowse:nAt,08]}}

   oBrowse:Refresh()

Return(.T.)

// Função que realiza a manutenção de Itens de Atendimento de contrato/centro de serviço e tipo de serviço
Static Function XMan_Tipo(kOperacao)
      
   Local lChumba     := .F.
   Local lEditar     := IIF(kOperacao == "I", .T., .F.)

   Private cProduto  := Space(06)
   Private cNomePro  := Space(40)
   Private cSKU      := Space(90)
   Private cNatureza := Space(04)
   Private cNomeNatu := Space(40)
   Private cTES	   := Space(03)
   Private cNomeTES  := Space(40)

   Private oGet2
   Private oGet3
   Private oGet4
   Private oGet5
   Private oGet6
   Private oGet7

   Private oDlgMan

   If kOperacao == "I"
      cProduto  := Space(06)
      cNomePro  := Space(40)
      cSKU      := Space(90)
      cNatureza := Space(04)
      cNomeNatu := Space(40)
      cTES	    := Space(03)
      cNomeTES  := Space(40)
   Else
      cProduto  := aBrowse[oBrowse:nAt,01]
      cNomePro  := aBrowse[oBrowse:nAt,02]
      cSKU      := aBrowse[oBrowse:nAt,03]
      cNatureza := aBrowse[oBrowse:nAt,04]
      cNomeNatu := aBrowse[oBrowse:nAt,05]
      cTES	    := aBrowse[oBrowse:nAt,06]
      cNomeTES  := aBrowse[oBrowse:nAt,07]
   Endif

   DEFINE MSDIALOG oDlgMan TITLE "Produtos X SKU" FROM C(178),C(181) TO C(410),C(575) PIXEL

   @ C(005),C(005) Say "Produto"              Size C(021),C(008) COLOR CLR_BLACK PIXEL OF oDlgMan
   @ C(006),C(050) Say "Descrição do Produto" Size C(058),C(008) COLOR CLR_BLACK PIXEL OF oDlgMan
   @ C(027),C(005) Say "S K U"                Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlgMan
   @ C(048),C(005) Say "Natureza"             Size C(026),C(008) COLOR CLR_BLACK PIXEL OF oDlgMan
   @ C(071),C(005) Say "TES"                  Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlgMan

   @ C(014),C(005) MsGet oGet1 Var cProduto  Size C(044),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMan When lEditar F3("SB1") VALID( cNomePro := Posicione("SB1",1,xFIlial("SB1") + cProduto,"B1_DESC"))
   @ C(014),C(055) MsGet oGet2 Var cNomePro  Size C(138),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMan When lEditar
   @ C(035),C(005) MsGet oGet3 Var cSKU      Size C(188),C(009) COLOR CLR_BLACK Picture "@X" PIXEL OF oDlgMan When lEditar

   If kOperacao == "E"
      @ C(058),C(005) MsGet oGet4 Var cNatureza Size C(036),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMan When lChumba
      @ C(058),C(046) MsGet oGet5 Var cNomeNatu Size C(146),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMan When lChumba
      @ C(080),C(005) MsGet oGet6 Var cTES      Size C(036),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMan When lChumba
      @ C(080),C(046) MsGet oGet7 Var cNomeTES  Size C(146),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMan When lChumba
   Else   
      @ C(058),C(005) MsGet oGet4 Var cNatureza Size C(036),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMan F3("SED") VALID( cNomeNatu := Posicione("SED",1,xFIlial("SED") + cNatureza,"ED_DESCRIC"))
      @ C(058),C(046) MsGet oGet5 Var cNomeNatu Size C(146),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMan When lChumba
      @ C(080),C(005) MsGet oGet6 Var cTES      Size C(036),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMan F3("SF4") VALID( cNomeTES  := Posicione("SF4",1,xFIlial("SF4") + cTES     ,"F4_TEXTO"))
      @ C(080),C(046) MsGet oGet7 Var cNomeTES  Size C(146),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMan When lChumba
   Endif

   @ C(095),C(114) Button IIF(kOperacao == "E", "Excluir", "Salvar") Size C(037),C(012) PIXEL OF oDlgMan ACTION( SlvProSKU(kOperacao) )
   @ C(095),C(155) Button "Voltar"                                   Size C(037),C(012) PIXEL OF oDlgMan ACTION( oDlgMan:End() )

   ACTIVATE MSDIALOG oDlgMan CENTERED 

Return(.T.)

// Função que salva dados da tela do Cadastro de Produtos X SKU
Static Function SlvProSKU(kOperacao)

   If Empty(Alltrim(cProduto))
      MsgAlert("Código do produto não informado. Verifique!", "Atenção!")
      Return(.T.)
   Endif   

   If Empty(Alltrim(cNomePro))
      MsgAlert("Nome do produto não informado. Verifique!", "Atenção!")
      Return(.T.)
   Endif   

   If Empty(Alltrim(cSKU))
      MsgAlert("Descrição SKU não informada. Verifique!", "Atenção!")
      Return(.T.)
   Endif   

   If Empty(Alltrim(cNatureza))
      MsgAlert("Natureza não informada. Verifique!", "Atenção!")
      Return(.T.)
   Endif   

   If Empty(Alltrim(cTES))
      MsgAlert("TES não informado. Verifique!", "Atenção!")
      Return(.T.)
   Endif   

   // Se inclusão, verifica se SKU já existe
   If kOperacao == "I"
      If Select("T_ZZ1") > 0
         T_ZZ1->( dbCloseArea() )
      EndIf

      cSql := ""
      cSql := "SELECT ZZ1_SKU" 
      cSql += "  FROM " + RetSqlName("ZZ1")
      cSql += " WHERE UPPER(ZZ1_SKU) = '" + UPPER(Alltrim(cSKU)) + "'"
      cSql += "   AND D_E_L_E_T_ = ''"

      cSql := ChangeQuery( cSql )
      dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_ZZ1", .T., .T. )

      If !T_ZZ1->( EOF() )
         MsgAlert("SKU já cadastrado. Verifique!", "Atenção!")
         Return(.T.)
      Endif   
   Endif

   // Inclusão
   If kOperacao == "I"
      DbSelectArea("ZZ1")
      dbSetOrder(1)
      RecLock("ZZ1",.T.)
      ZZ1->ZZ1_FILIAL := "" 
      ZZ1->ZZ1_COD    := cProduto
      ZZ1->ZZ1_DESC   := cNomePro
      ZZ1->ZZ1_SKU    := cSKU
      ZZ1->ZZ1_NATURE := cNatureza
      ZZ1->ZZ1_TES    := cTES
      MsUnLock()
   Endif

   // Alteração
   If kOperacao == "A"
      DbSelectArea("ZZ1")
      dbSetOrder(1)
      DbGoTo(aBrowse[oBrowse:nAt,08])
      RecLock("ZZ1",.F.)
      ZZ1->ZZ1_COD    := cProduto
      ZZ1->ZZ1_DESC   := cNomePro
      ZZ1->ZZ1_NATURE := cNatureza
      ZZ1->ZZ1_TES    := cTES
      MsUnLock()
   Endif
       
   // Exclusão
   If kOperacao == "E"
      DbSelectArea("ZZ1")
      dbSetOrder(1)
      DbGoTo(aBrowse[oBrowse:nAt,08])
      RecLock("ZZ1",.F.)
      ZZ1->( DbDelete() )
      MsUnLock()
   Endif

   oDlgMan:End()

   XCargaGridTipo(1)

Return(.T.)   
