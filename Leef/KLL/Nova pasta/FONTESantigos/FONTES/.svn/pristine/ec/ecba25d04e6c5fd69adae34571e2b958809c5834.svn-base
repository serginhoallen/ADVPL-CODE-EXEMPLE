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
// Referencia: SOLTPEDI.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                             ##
// Data......: 19/09/2018                                                          ##
// Objetivo..: Parametrizador do EDI KLL X Scania                                  ##
// Parâmetros: Nenhum                                                              ##
// ##################################################################################

User Function SOLTPEDI()

   Local lChumba := .F.
   
   Local cMemo1	 := ""
   Local cMemo2	 := ""
   Local cMemo3	 := ""
   Local cMemo4	 := ""
   Local cMemo5	 := ""
   Local cMemo6	 := ""
   Local cMemo7	 := ""
   Local cMemo8	 := ""
   Local cMemo9	 := ""

   Local oMemo1
   Local oMemo2
   Local oMemo3
   Local oMemo4
   Local oMemo5
   Local oMemo6
   Local oMemo7
   Local oMemo8
   Local oMemo9

   Private cIPRO	 := Space(003)
   Private cVERS	 := Space(002)
   Private cCTRA	 := Space(005)
   Private cCTMI	 := Space(008)
   Private cNTMI	 := Space(025)
   Private cCREC	 := Space(008)
   Private cNREC	 := Space(025)
   Private cUPEC	 := Space(250)
   Private cUPED	 := Space(250)
   Private cUGER	 := Space(250)
   Private cUAPR	 := Space(250)
   Private cUREP	 := Space(250)
   Private cUEST	 := Space(250)
   Private cUTRA	 := Space(250)
   Private cCLIE   := Space(250)
   Private cCPEC	 := Space(250)
   Private cCAVI	 := PADR(GETMV("ES_EDISAI"),250)//Space(250)
   Private cTabela   := Space(03)
   Private cFirme    := "0"

   Private lPecas	 := .F.
   Private lAviso 	 := .F.
   Private lHpecas	 := .F.
   Private lHAviso	 := .F.

   Private oCheckBox1
   Private oCheckBox2
   Private oCheckBox3
   Private oCheckBox4

   Private oGet1
   Private oGet2
   Private oGet3
   Private oGet4
   Private oGet5
   Private oGet6
   Private oGet7
   Private oGet8
   Private oGet9
   Private oGet10
   Private oGet11
   Private oGet12
   Private oGet13
   Private oGet14
   Private oGet15
   Private oGet16
   Private oGet17
   Private oGet18
   Private oGet19   

   Private oDlg

   dbSelectArea("ZPE")
   dbSetOrder(1)
   If DbSeek(cFilAnt)
      cIPRO   := ZPE->ZPE_IPRO
      cVERS   := ZPE->ZPE_VERS
      cCTRA   := ZPE->ZPE_CTRA
      cCTMI   := ZPE->ZPE_CTMI
      cNTMI   := ZPE->ZPE_NTMI
      cCREC   := ZPE->ZPE_CREC
      cNREC   := ZPE->ZPE_NREC
      cUPEC   := ZPE->ZPE_UPEC
      cUPED   := ZPE->ZPE_UPED
      cUGER   := ZPE->ZPE_UGER
      cUAPR   := ZPE->ZPE_UAPR
      cUREP   := ZPE->ZPE_UREP
      cUEST   := ZPE->ZPE_UEST
      cUTRA   := ZPE->ZPE_UTRA
      cCLIE   := ZPE->ZPE_CLIE
      cCPEC   := ZPE->ZPE_CPEC
      cCAVI   := ZPE->ZPE_CAVI
      cTabela := SubStr( ZPE->ZPE_TABE, 1, TamSX3("DA0_CODTAB")[1] )
      cFirme  := ZPE->ZPE_FIRM
      lPecas  := IIF(ZPE->ZPE_LPEC == "S", .T., .F.)
      lAviso  := IIF(ZPE->ZPE_LAVI == "S", .T., .F.)
      lHpecas := IIF(ZPE->ZPE_HPEC == "S", .T., .F.)
      lHaviso := IIF(ZPE->ZPE_HAVI == "S", .T., .F.)
   Endif

   DEFINE MSDIALOG oDlg TITLE "Parametrizador EDI" FROM C(178),C(181) TO C(629),C(967) PIXEL

   @ C(002),C(002) Jpeg FILE "logocliente.png" Size C(106),C(026) PIXEL OF oDlg

   @ C(032),C(002) GET oMemo1 Var cMemo1 MEMO Size C(386),C(001) PIXEL OF oDlg
   @ C(038),C(148) GET oMemo2 Var cMemo2 MEMO Size C(001),C(162) PIXEL OF oDlg
   @ C(048),C(153) GET oMemo3 Var cMemo3 MEMO Size C(235),C(001) PIXEL OF oDlg
   @ C(100),C(153) GET oMemo4 Var cMemo4 MEMO Size C(235),C(001) PIXEL OF oDlg
   @ C(048),C(005) GET oMemo5 Var cMemo5 MEMO Size C(139),C(001) PIXEL OF oDlg
   @ C(163),C(153) GET oMemo6 Var cMemo6 MEMO Size C(235),C(001) PIXEL OF oDlg
   @ C(203),C(002) GET oMemo7 Var cMemo7 MEMO Size C(386),C(001) PIXEL OF oDlg
   @ C(175),C(153) GET oMemo8 Var cMemo8 MEMO Size C(235),C(001) PIXEL OF oDlg
   @ C(139),C(005) GET oMemo9 Var cMemo9 MEMO Size C(139),C(001) PIXEL OF oDlg

   @ C(038),C(005) Say "PARÂMETROS PARA GERAÇÃO AVISO DE EMBARQUE"                                            Size C(141),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(051),C(005) Say "Ident. Processo"                                                                      Size C(039),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(051),C(076) Say "Nº Versão Transação"                                                                  Size C(052),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(051),C(153) Say "Usuários autorizados a receber a Programação de Peças/Materiais"                      Size C(167),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(071),C(153) Say "Usuários autorizados a gerar Pedidos de Venda da Programação de Peças/Materiais"      Size C(230),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(072),C(005) Say "Nº Controle Transmissão"                                                              Size C(060),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(094),C(005) Say "Cód.Interno Transmissor"                                                              Size C(059),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(094),C(076) Say "Nome do Transmissor"                                                                  Size C(052),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(103),C(153) Say "Geração do Aviso de Embarque"                                                         Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(103),C(272) Say "Aprovar Aviso de Embarque"                                                            Size C(069),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(116),C(005) Say "Cód.Interno Receptor"                                                                 Size C(055),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(116),C(076) Say "Nome do Receptor"                                                                     Size C(047),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(123),C(153) Say "Reprovação Aviso de Embarque"                                                         Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(123),C(272) Say "Estornar Aviso de Embarque"                                                           Size C(070),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(142),C(153) Say "Transmissão Aviso de Embarque"                                                        Size C(082),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(142),C(272) Say "Código e Loja Clientes para Aviso de Embarque"                                        Size C(114),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(144),C(005) Say "Caminho Arquivo Programação de Peças/Materiais"                                       Size C(127),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(165),C(005) Say "Caminho Arquivo Aviso de Embarque"                                                    Size C(091),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(166),C(153) Say "Informar o Login dos usuários separados entre eles por PIPE (|) Exemplo: JOAO|MARIA|" Size C(233),C(008) COLOR CLR_RED   PIXEL OF oDlg
   @ C(189),C(005) Say "Tabela de Preço"                                                                      Size C(040),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(189),C(082) Say "Meses Prog. FIRME"                                                                    Size C(048),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(060),C(005) MsGet oGet1  Var cIPRO   Size C(021),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(060),C(076) MsGet oGet2  Var cVERS   Size C(013),C(009) COLOR CLR_BLACK Picture "@!"  WHEN ( RetCodUsr() == "000000" )  PIXEL OF oDlg
   @ C(081),C(005) MsGet oGet3  Var cCTRA   Size C(026),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(104),C(005) MsGet oGet4  Var cCTMI   Size C(032),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(104),C(076) MsGet oGet5  Var cNTMI   Size C(060),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(125),C(005) MsGet oGet6  Var cCREC   Size C(032),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(125),C(076) MsGet oGet7  Var cNREC   Size C(060),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg

   @ C(153),C(005) MsGet oGet15 Var cCPEC   Size C(126),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg When lChumba
   @ C(174),C(005) MsGet oGet16 Var cCAVI   Size C(126),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg When lChumba

   @ C(188),C(046) MsGet oGet18 Var cTabela Size C(020),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg VALID( ExistCpo( "DA0", cTabela ) )
   @ C(188),C(132) MsGet oGet19 Var cFirme  Size C(012),C(009) COLOR CLR_BLACK Picture "@E 99" PIXEL OF oDlg

   @ C(060),C(153) MsGet oGet8  Var cUPEC   Size C(235),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(080),C(153) MsGet oGet9  Var cUPED   Size C(235),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(112),C(153) MsGet oGet10 Var cUGER   Size C(115),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(112),C(272) MsGet oGet11 Var cUAPR   Size C(115),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(131),C(153) MsGet oGet12 Var cUREP   Size C(115),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(131),C(272) MsGet oGet13 Var cUEST   Size C(115),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(150),C(153) MsGet oGet14 Var cUTRA   Size C(115),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg
   @ C(150),C(272) MsGet oGet17 Var cCLIE   Size C(115),C(009) COLOR CLR_BLACK Picture "@!"    PIXEL OF oDlg

   @ C(038),C(153) CheckBox oCheckBox1 Var lPecas  Prompt "PROGRAMAÇÃO DE PEÇAS/MATERIAIS"                  Size C(115),C(008) PIXEL OF oDlg
   @ C(091),C(153) CheckBox oCheckBox2 Var lAviso  Prompt "AVISO DE EMBARQUE"                               Size C(070),C(008) PIXEL OF oDlg
   @ C(178),C(153) CheckBox oCheckBox3 Var lHpecas Prompt "Habilitar Scheduler Programação Peças/Materiais" Size C(128),C(008) PIXEL OF oDlg
   @ C(188),C(153) CheckBox oCheckBox4 Var lHaviso Prompt "Habilitar Scheduler Aviso de Embarque"           Size C(105),C(008) PIXEL OF oDlg

   @ C(153),C(132) Button "..."    Size C(012),C(009) PIXEL OF oDlg ACTION( CaminhoArq(1) )
   @ C(174),C(132) Button "..."    Size C(012),C(009) PIXEL OF oDlg ACTION( CaminhoArq(2) )
   @ C(207),C(177) Button "Voltar" Size C(037),C(012) PIXEL OF oDlg ACTION( GravaPAREDI() )

   ACTIVATE MSDIALOG oDlg CENTERED 

Return(.T.)

// ##################################################################
// Função que grava os dados do parametrizador do EDI KLL X SCANIA ##
// ##################################################################
Static Function GravaPAREDI()

   dbSelectArea("ZPE")
   dbSetOrder(1)
   If DbSeek(cFilAnt)
      DbSelectArea("ZPE")
      Reclock("ZPE",.F.)	
   Else   
      DbSelectArea("ZPE")
      Reclock("ZPE",.T.)	
   Endif

   // ###################################
   // Atualiza os campos da tabela ZPE ##
   // ###################################
   ZPE->ZPE_FILIAL := cFilAnt
   ZPE->ZPE_IPRO	  := cIPRO
   ZPE->ZPE_VERS	  := cVERS
   ZPE->ZPE_CTRA	  := cCTRA
   ZPE->ZPE_CTMI	  := cCTMI
   ZPE->ZPE_NTMI	  := cNTMI
   ZPE->ZPE_CREC	  := cCREC
   ZPE->ZPE_NREC	  := cNREC
   ZPE->ZPE_UPEC	  := cUPEC
   ZPE->ZPE_UPED	  := cUPED
   ZPE->ZPE_UGER	  := cUGER
   ZPE->ZPE_UAPR	  := cUAPR
   ZPE->ZPE_UREP	  := cUREP
   ZPE->ZPE_UEST	  := cUEST
   ZPE->ZPE_UTRA	  := cUTRA
   ZPE->ZPE_CLIE    := cCLIE 
   ZPE->ZPE_CPEC	  := PADR(GETMV("ES_EDIENT"),250) //GRAVA SEMPRE O PADRAO 
   ZPE->ZPE_CAVI	  := PADR(GETMV("ES_EDISAI"),250) //GRAVA SEMPRE O PADRAO 
   ZPE->ZPE_TABE    := cTabela
   ZPE->ZPE_FIRM    := cFirme
   ZPE->ZPE_LPEC	  := IIF(lPecas  == .T., "S", "N")
   ZPE->ZPE_LAVI	  := IIF(lAviso  == .T., "S", "N")
   ZPE->ZPE_HPEC	  := IIF(lHpecas == .T., "S", "N")
   ZPE->ZPE_HAVI	  := IIF(lHaviso == .T., "S", "N")
   MsUnlock()

   oDlg:End()
   
Return(.T.)

// ##############################################################################
// Função que opção para seleção do caminho de captura e gravação dos arquivos ##
// ##############################################################################
Static Function CaminhoArq(kTipo)

   If kTipo == 1
      cCPEC := cGetFile( ".", "Selecione o Diretório",,, .F., GETF_NETWORKDRIVE + GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_RETDIRECTORY )
   Else
      cCAVI := cGetFile( ".", "Selecione o Diretório",,, .F., GETF_NETWORKDRIVE + GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_RETDIRECTORY )
   Endif

Return(.T.)
