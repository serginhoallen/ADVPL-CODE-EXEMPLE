#include "protheus.ch"
#include "dbtree.ch"
#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"
#INCLUDE "jpeg.ch" 
#include "fileio.ch"
#INCLUDE "TbiConn.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "XMLXFUN.CH"

#xtranslate USER PROCEDURE <p> => PROCEDURE U_<p>

#define SW_HIDE             0 // Escondido
#define SW_SHOWNORMAL       1 // Normal
#define SW_NORMAL           1 // Normal
#define SW_SHOWMINIMIZED    2 // Minimizada
#define SW_SHOWMAXIMIZED    3 // Maximizada
#define SW_MAXIMIZE         3 // Maximizada
#define SW_SHOWNOACTIVATE   4 // Na Ativação
#define SW_SHOW             5 // Mostra na posição mais recente da janela
#define SW_MINIMIZE         6 // Minimizada
#define SW_SHOWMINNOACTIVE  7 // Minimizada
#define SW_SHOWNA           8 // Esconde a barra de tarefas
#define SW_RESTORE          9 // Restaura a posição anterior
#define SW_SHOWDEFAULT      10// Posição padrão da aplicação
#define SW_FORCEMINIMIZE    11// Força minimização independente da aplicação executada
#define SW_MAX              11// Maximizada

// ##################################################################################
// SOLUTIO IT SOLUÇÕES CORPORATIVAS                                                ##
// ------------------------------------------------------------------------------- ##
// Referencia: SOLTMANU.PRW                                                        ##
// Parâmetros: Nenhum                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: Harald Hans Löschenkohl                                             ##
// Data......: 22/10/2018                                                          ##
// Objetivo..: Manual de Tela                                                      ##                    
// Parâmetros: Tipo de Utilização onde:                                            ##
//             0 - Cadastramento por chamada de menu (Diversos)                    ##
//             1 - Cadastramento por chamada por via de telas (Botão)              ##
//             Índice -> Nome do Programa/Rotina a ser utilizada                   ##

// ##################################################################################

User Function SOLTMANU(p_Utiliza, p_Indice, p_Titulo)

   MsgRun("Aguarde! Abrindo Manual do Programa ...", "Manual de Programa",{|| xSOLTMANU(p_Utiliza, p_Indice, p_Titulo) })

Return(.T.)

Static Function xSOLTMANU(p_Utiliza, p_Indice, p_Titulo)

   Static oDbTree1

   Local lChumba := .F.
   Local cMemo1	 := ""
   Local cMemo3	 := ""
   Local oMemo1
   Local oMemo3

   Local aRotinas   := {}
   Local cCabecalho := p_Titulo
   Local cProcesso  := p_Indice

   Local cRotinas
   Local oGet1
   Local oGet2

   Local nContar

   Private kUtiliza   := p_Utiliza
   Private kIndice    := p_Indice
   Private kTitulo    := p_Titulo

   Private lChumbaAs := .F.

   Private cAssunto  := ""
   Private oMemo2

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

   Private aManual   := {}
   Private oDbTree

   Private oFont12c  := TFont():New( "Courier New",,18,,.f.,,,,.f.,.f. )

   Private oDlg

   // ########################### 
   // Carrega o array aModulos ##
   // ###########################
   Aadd(aRotinas, "00 - Selecione o Módulo Correspondente" )
   Aadd(aRotinas, "01 - Ativo" )
   Aadd(aRotinas, "02 - Compras" )
   Aadd(aRotinas, "04 - Estoque/Custos" )
   Aadd(aRotinas, "05 - Faturamento" )
   Aadd(aRotinas, "06 - Financeiro" )
   Aadd(aRotinas, "07 - Gestão de Pessoal" )
   Aadd(aRotinas, "09 - Livros fiscais" )
   Aadd(aRotinas, "10 - Planejamento Controle Produção" )
   Aadd(aRotinas, "11 - Veículos" )
   Aadd(aRotinas, "12 - Controle de Loja" )
   Aadd(aRotinas, "13 - Call Center" )
   Aadd(aRotinas, "14 - Oficina" )
   Aadd(aRotinas, "16 - Ponto Eletrônico" )
   Aadd(aRotinas, "17 - Easy Import Control" )
   Aadd(aRotinas, "18 - Terminal de Consulta do Funcionário" )
   Aadd(aRotinas, "19 - Manutenção de Ativos" )
   Aadd(aRotinas, "20 - Recruramento e Seleção de Pessoal" )
   Aadd(aRotinas, "21 - Inspeção de Entradas" )
   Aadd(aRotinas, "22 - Metrologia" )
   Aadd(aRotinas, "23 - Front loja" )
   Aadd(aRotinas, "24 - Controle de Documentos" )
   Aadd(aRotinas, "26 - Treinamento" )
   Aadd(aRotinas, "28 - Gestão de Serviços" )
   Aadd(aRotinas, "29 - Easy Export Control" )
   Aadd(aRotinas, "30 - Easy Financing" )
   Aadd(aRotinas, "31 - Easy Accounting" )
   Aadd(aRotinas, "33 - Plano de Saúde" )
   Aadd(aRotinas, "34 - Contabilidade Gerencial" )
   Aadd(aRotinas, "35 - Medicina e Segurança do Trabalho" )
   Aadd(aRotinas, "36 - Controle de Não-Conformidade" )
   Aadd(aRotinas, "37 - Controle de Auditoria" )
   Aadd(aRotinas, "39 - OMS - Gestão de Distribuição" )
   Aadd(aRotinas, "40 - Cargso e Salários" )
   Aadd(aRotinas, "41 - Auto Peças" )
   Aadd(aRotinas, "42 - WMS - Gestão de Armazenagem" )
   Aadd(aRotinas, "43 - TMS - Gestão de Transporte" )
   Aadd(aRotinas, "44 - Gestão de Projetos" )
   Aadd(aRotinas, "45 - Controle de Direitos Autorais" )
   Aadd(aRotinas, "47 - PPAP" )
   Aadd(aRotinas, "48 - Réplica" )
   Aadd(aRotinas, "50 - Easy Dawback Control" )
   Aadd(aRotinas, "51 - Gestão Hospitalar" )
   Aadd(aRotinas, "53 - Avaliação e Pesquisa de Desempenho" )
   Aadd(aRotinas, "55 - Sistema de Fidelização e Análise de Crédito" )
   Aadd(aRotinas, "56 - Gestão Ambiental" )
   Aadd(aRotinas, "57 - Planejamento e Controle Orçamentário" )
   Aadd(aRotinas, "58 - Gerenciamento  de Pesquisa e Resultados" )
   Aadd(aRotinas, "59 - Gestão de Acervos" )
   Aadd(aRotinas, "64 - Processos Trabalhistas" )
   Aadd(aRotinas, "66 - Gestão de Riscos" )
   Aadd(aRotinas, "67 - Gestão Agrícola" )
   Aadd(aRotinas, "69 - Gestão de Contratos" )
   Aadd(aRotinas, "70 - Arquitetura Organizacional" )
   Aadd(aRotinas, "73 - CRM" )
   Aadd(aRotinas, "76 - Gestão Jurídica" )
   Aadd(aRotinas, "77 - Pré Faturamento de Serviços" )
   Aadd(aRotinas, "78 - Gestão de Frete Embarcador" )
   Aadd(aRotinas, "79 - Chão de Fábrica" )
   Aadd(aRotinas, "80 - Acessibilidade Visual" )
   Aadd(aRotinas, "81 - Monitoramento de Desempenho Logístico" )
   Aadd(aRotinas, "84 - TOTVS Autuomação Fiscal" )
   Aadd(aRotinas, "85 - Easy Suscoserv" )
   Aadd(aRotinas, "89 - Promoção da Saúde" )

   // ##############################################
   // Posiciona o módulo logado no array aModulos ##
   // ##############################################
   For nContar = 1 to len(aRotinas)
       If Strzero(Int(Val(Substr(aRotinas[nContar],01,02))),2) == Strzero(nModulo,2)
          cRotinas := aRotinas[nContar]
          Exit
       Endif
   Next nContar    

   // ########################################
   // Desenha a tela para display dos dados ##
   // ########################################
   DEFINE MSDIALOG oDlg TITLE "MANUAL DO PROGRAMA" FROM C(178),C(181) TO C(601),C(967) PIXEL

   @ C(002),C(002) Jpeg FILE "solutioit.png" Size C(114),C(030) PIXEL OF oDlg

   @ C(039),C(005) Say "Módulo"          Size C(020),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(039),C(149) Say "Título"          Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg
   @ C(039),C(306) Say "Programa/Rotina" Size C(041),C(008) COLOR CLR_BLACK PIXEL OF oDlg

   @ C(047),C(005) ComboBox cRotinas Items aRotinas   Size C(139),C(010)                              PIXEL OF oDlg When lChumba
   @ C(047),C(149) MsGet    oGet1    Var   cCabecalho Size C(150),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba
   @ C(047),C(306) MsGet    oGet2    Var   cProcesso  Size C(085),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg When lChumba

   @ C(036),C(002) GET oMemo1 Var cMemo1   MEMO Size C(386),C(001) PIXEL OF oDlg
   @ C(192),C(002) GET oMemo3 Var cMemo3   MEMO Size C(386),C(001) PIXEL OF oDlg
   @ C(060),C(174) GET oMemo2 Var cAssunto MEMO Size C(217),C(127) PIXEL OF oDlg When lChumbaAS

   @ C(196),C(005) Button "Incluir" Size C(037),C(012) PIXEL OF oDlg ACTION( ManManuais("I") )
   @ C(196),C(043) Button "Alterar" Size C(037),C(012) PIXEL OF oDlg ACTION( ManManuais("A") )
   @ C(196),C(082) Button "Excluir" Size C(037),C(012) PIXEL OF oDlg ACTION( ManManuais("E") )
   @ C(196),C(350) Button "Voltar"  Size C(037),C(012) PIXEL OF oDlg ACTION( oDlg:End() )

   // ###########################
   // Cria o DbTree no diálogo ##
   // ###########################
// DEFINE DBTREE odbTree FROM 51,005 TO 240,220 OF oDlg CARGO

   DEFINE DBTREE odbTree FROM 76,005 TO 240,219 OF oDlg CARGO

   // ###########################################################
   // Envia para a função que carrega o TreeVieew para display ##
   // ###########################################################
   CargaManual(0)

   oDbTree:bLDblClick := {|| ShowNodeTree(@odbTree) }

   ACTIVATE MSDIALOG oDlg CENTERED  ON INIT ShowNodeTree(@odbTree)

Return(.T.)

// ########################################
// Função que carrega a arvore do manual ##
// ########################################
Static Function CargaManual(kTipo)

   Local cSql := ""

   // ##############################################################################################################
   // Verifica se na tabela ZMA já existe algum registro para o kIndice. Se ão existir, incluí as Abas principais ##
   // ##############################################################################################################
   If Select("T_TEMMANUAL") > 0
      T_TEMMANUAL->( dbCloseArea() )
   EndIf
   
   cSql := ""
   cSql := "SELECT ZMA_PROG"
   cSql += "  FROM " + RetSqlName("ZMA") 
   cSql += " WHERE ZMA_PROG = '" + Alltrim(kIndice) + "'"   

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_TEMMANUAL", .T., .T. )

   If T_TEMMANUAL-> ( EOF() )

      // #####################
      // 100 - Apresentação ##
      // #####################
      dbSelectArea("ZMA")
      RecLock("ZMA",.T.)
      ZMA->ZMA_FILIAL := cFilAnt 	
      ZMA->ZMA_PROG	  := kIndice 
      ZMA->ZMA_CPAI	  := "100"
      ZMA->ZMA_NPAI	  := "Apresentação"
      ZMA->ZMA_CFIL	  := "001"
      ZMA->ZMA_NFIL	  := "Apresentação do Programa"
      ZMA->ZMA_ASSU	  := "Dados gerais do programa"
      ZMA->ZMA_EXTR   := Space(250)
      ZMA->ZMA_LINK   := Space(250)
      MsUnLock()
      
      // ###########################
      // 200 - MANUAL SOLUTIOI IT ##
      // ###########################
      dbSelectArea("ZMA")
      RecLock("ZMA",.T.)
      ZMA->ZMA_FILIAL := cFilAnt 	
      ZMA->ZMA_PROG	  := kIndice 
      ZMA->ZMA_CPAI	  := "200"
      ZMA->ZMA_NPAI	  := "Manual Solutio IT"
      ZMA->ZMA_CFIL	  := "001"
      ZMA->ZMA_NFIL	  := "Manual de Responsabilidade da solutio IT"
      ZMA->ZMA_ASSU	  := "Nesta aba estará descrito o manual elaborado pela Solutio IT"
      ZMA->ZMA_EXTR   := Space(250)
      ZMA->ZMA_LINK   := Space(250)
      MsUnLock()

      // ###########################
      // 300 - MANUAL DE USUÁRIOS ##
      // ###########################
      dbSelectArea("ZMA")
      RecLock("ZMA",.T.)
      ZMA->ZMA_FILIAL := cFilAnt 	
      ZMA->ZMA_PROG	  := kIndice 
      ZMA->ZMA_CPAI	  := "300"
      ZMA->ZMA_NPAI	  := "Manual de Usuário"
      ZMA->ZMA_CFIL	  := "001"
      ZMA->ZMA_NFIL	  := "Manual de responsabilidade dos usuários do sistema" 
      ZMA->ZMA_ASSU	  := "Nesta aba, os usuários poderão enriquecer este manual incluíndo os apontamentos de suas necessiades."
      ZMA->ZMA_EXTR   := Space(250)
      ZMA->ZMA_LINK   := Space(250)
      MsUnLock()

      // ############################
      // 400 - DOCUMENTOS EXTERNOS ##
      // ############################
      dbSelectArea("ZMA")
      RecLock("ZMA",.T.)
      ZMA->ZMA_FILIAL := cFilAnt 	
      ZMA->ZMA_PROG	  := kIndice 
      ZMA->ZMA_CPAI	  := "400"
      ZMA->ZMA_NPAI	  := "Documentos Externos"
      ZMA->ZMA_CFIL	  := "001"
      ZMA->ZMA_NFIL	  := "Documentos externos (WORD, EXCEL, TXT, ETC ...)" 
      ZMA->ZMA_ASSU	  := "Nesta aba, poderão ser relacionados diversos documentos externos ao Sistema que poderão serem abertos por aqui."
      ZMA->ZMA_EXTR   := Space(250)
      ZMA->ZMA_LINK   := Space(250)
      MsUnLock()

      // ##########################
      // 500 - LINKS DE INTERNET ##
      // ##########################
      dbSelectArea("ZMA")
      RecLock("ZMA",.T.)
      ZMA->ZMA_FILIAL := cFilAnt 	
      ZMA->ZMA_PROG	  := kIndice 
      ZMA->ZMA_CPAI	  := "500"
      ZMA->ZMA_NPAI	  := "Links de Internet"
      ZMA->ZMA_CFIL	  := "001"
      ZMA->ZMA_NFIL	  := "Links de Internet (Sites Diversos)"
      ZMA->ZMA_ASSU	  := "Nesta aba estrá relacionados vários links que direcionarão ao browse diretamente."
      ZMA->ZMA_EXTR   := Space(250)
      ZMA->ZMA_LINK   := Space(250)
      MsUnLock()
      
      // ##############################
      // 600 - BANCO DE CONHECIMENTO ##
      // ##############################
      dbSelectArea("ZMA")
      RecLock("ZMA",.T.)
      ZMA->ZMA_FILIAL := cFilAnt 	
      ZMA->ZMA_PROG	  := kIndice 
      ZMA->ZMA_CPAI	  := "600"
      ZMA->ZMA_NPAI	  := "Bando de Conhecimentos"
      ZMA->ZMA_CFIL	  := "001"
      ZMA->ZMA_NFIL	  := "Banco de Conhecimentos"
      ZMA->ZMA_ASSU	  := "Esta opção destina-se a registros diversos relacionados a este programa como pro exemplo, formas de executá-lo etc ..."
      ZMA->ZMA_EXTR   := Space(250)
      ZMA->ZMA_LINK   := Space(250)
      MsUnLock()

      // #######################
      // 700 - DADOS TÉCNICOS ##
      // #######################
      dbSelectArea("ZMA")
      RecLock("ZMA",.T.)
      ZMA->ZMA_FILIAL := cFilAnt 	
      ZMA->ZMA_PROG	  := kIndice 
      ZMA->ZMA_CPAI	  := "700"
      ZMA->ZMA_NPAI	  := "Dados Técnicos do Programa"
      ZMA->ZMA_CFIL	  := "001"
      ZMA->ZMA_NFIL	  := "Dadops Técnicos do Programa (Tabelas, Paths, Compatibilizadores, etc ...)"
      ZMA->ZMA_ASSU	  := "Opção destina-se a registros de dados técnicos tais como, tabelas, índices, paths, compatibilizadores a serem executados, menus, etc ..."
      ZMA->ZMA_EXTR   := Space(250)
      ZMA->ZMA_LINK   := Space(250)
      MsUnLock()

   Endif

   If Select("T_MANUAL") > 0
      T_MANUAL->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT ZMA_PROG,"
   cSql += "       ZMA_CPAI,"
   cSql += "       ZMA_NPAI,"
   cSql += "       ZMA_CFIL,"
   cSql += "	   ZMA_NFIL,"
   cSql += "       ZMA_EXTR,"
   cSql += "       ZMA_LINK,"
   
   If TCGETDB() == "MSSQL"
      cSql += "       CONVERT(VARCHAR(8000),CONVERT(BINARY(8000), ZMA_ASSU )) AS ASSUNTO"
   Else
      cSql += "       ZMA_ASSU AS ASSUNTO"
   Endif   
      
   cSql += "  FROM " + RetSqlName("ZMA")
   cSql += " WHERE ZMA_PROG   = '" + Alltrim(kIndice) + "'"
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql += " ORDER BY ZMA_PROG, ZMA_CPAI, ZMA_CFIL"
       
   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_MANUAL", .T., .T. )

   T_MANUAL->( DbGoTop() )

   If kTipo == 0
   Else
      
      aManual := {}
      nCargo  := 0
      
      WHILE !T_MANUAL->( EOF() )   

         nCargo := nCargo + 1
                                                                      
         // ##########################################################
         // Captura o conteúdo do campo memo quando Ba nco = Oracle ##
         // ##########################################################
         Do Case
            Case TCGETDB() == "MSSQL"
                 aAdd( aManual, { T_MANUAL->ZMA_CPAI     ,;
                                  T_MANUAL->ZMA_NPAI     ,;
                                  T_MANUAL->ZMA_CFIL     ,;
                                  T_MANUAL->ZMA_NFIL     ,;
                                  "#" + Strzero(nCargo,4),;
                                  T_MANUAL->ASSUNTO      ,;
                                  T_MANUAL->ZMA_EXTR     ,;
                                  T_MANUAL->ZMA_LINK     })

            Case TCGETDB() == "ORACLE"

                 xxPrograma := Alltrim(kIndice) + Space(25  - Len(Alltrim(kIndice))) 
                 xxCodPai   := Alltrim(T_MANUAL->ZMA_CPAI)  + Space(03 - Len(Alltrim(T_MANUAL->ZMA_CPAI)))
                 xxCodFilho := Alltrim(T_MANUAL->ZMA_CFIL)  + Space(03 - Len(Alltrim(T_MANUAL->ZMA_CFIL)))       

                 DbSelectArea( "ZMA" )
                 DbSetOrder(1)
                 If DbSeek( cFilAnt + xxPrograma + xxCodPai + xxCodFilho)
                    xxAssunto := ZMA->ZMA_ASSU
                    xxExterno := ZMA->ZMA_EXTR
                    xxLink    := ZMA->ZMA_LINK
                 Else
                    xxAssunto := ""
                    xxExterno := Space(250)
                    xxLink    := Space(250)
                 Endif      

                 aAdd( aManual, { T_MANUAL->ZMA_CPAI     ,;
                                  T_MANUAL->ZMA_NPAI     ,;
                                  T_MANUAL->ZMA_CFIL     ,;
                                  T_MANUAL->ZMA_NFIL     ,;
                                  "#" + Strzero(nCargo,4),;
                                  xxAssunto              ,;
                                  xxExterno              ,;
                                  xxLink                 })
         EndCase
                             
         T_MANUAL->( DbSkip() )

      ENDDO
      Return(.T.)
   Endif

   xCodigoPai := T_MANUAL->ZMA_CPAI
   nCargo     := 0
   lPrimeiro  := .T.

   WHILE T_MANUAL->( !EOF() )
   
      nCargo := nCargo + 1
   
      If T_MANUAL->ZMA_CPAI == xCodigoPai

         // ##########################################################
         // Captura o conteúdo do campo memo quando Ba nco = Oracle ##
         // ##########################################################
         Do Case
            Case TCGETDB() == "MSSQL"
                 aAdd( aManual, { T_MANUAL->ZMA_CPAI     ,;
                                  T_MANUAL->ZMA_NPAI     ,;
                                  T_MANUAL->ZMA_CFIL     ,;
                                  T_MANUAL->ZMA_NFIL     ,;
                                  "#" + Strzero(nCargo,4),;
                                  T_MANUAL->ASSUNTO      ,;
                                  T_MANUAL->ZMA_EXTR     ,;
                                  T_MANUAL->ZMA_LINK     })

            Case TCGETDB() == "ORACLE"

                 xxPrograma := Alltrim(kIndice) + Space(25  - Len(Alltrim(kIndice))) 
                 xxCodPai   := Alltrim(T_MANUAL->ZMA_CPAI)  + Space(03 - Len(Alltrim(T_MANUAL->ZMA_CPAI)))
                 xxCodFilho := Alltrim(T_MANUAL->ZMA_CFIL)  + Space(03 - Len(Alltrim(T_MANUAL->ZMA_CFIL)))       

                 DbSelectArea( "ZMA" )
                 DbSetOrder(1)
                 If DbSeek( cFilAnt + xxPrograma + xxCodPai + xxCodFilho)
                    xxAssunto := ZMA->ZMA_ASSU
                    xxExterno := ZMA->ZMA_EXTR
                    xxLink    := ZMA->ZMA_LINK
                 Else
                    xxAssunto := ""
                    xxExterno := Space(250)
                    xxLink    := Space(250)
                 Endif      

                 aAdd( aManual, { T_MANUAL->ZMA_CPAI     ,;
                                  T_MANUAL->ZMA_NPAI     ,;
                                  T_MANUAL->ZMA_CFIL     ,;
                                  T_MANUAL->ZMA_NFIL     ,;
                                  "#" + Strzero(nCargo,4),;
                                  xxAssunto              ,;
                                  xxExterno              ,;
                                  xxLink                 })
         EndCase

         cImagem1 := "br_zaul.png"
         cImagem2 := "br_verde.png"         
         
         If lPrimeiro == .T.
            DBADDTREE odbTree PROMPT Alltrim(T_MANUAL->ZMA_NPAI) + Space(100) RESOURCE "br_azul.png" CARGO "#" + Strzero(nCargo,4)
            lPrimeiro := .F.
         Endif   	      

         If T_MANUAL->ZMA_CFIL == "001"
            DBADDITEM odbTree PROMPT Alltrim(T_MANUAL->ZMA_NFIL) + Space(100) RESOURCE "br_amarelo.png" CARGO "#" + Strzero(nCargo,4)         
         Else
            DBADDITEM odbTree PROMPT Alltrim(T_MANUAL->ZMA_NFIL) + Space(100) RESOURCE cImagem2 CARGO "#" + Strzero(nCargo,4)
         Endif   

      Else
   
         DBENDTREE odbTree         
         
         xCodigoPai := T_MANUAL->ZMA_CPAI
         lPrimeiro  := .T.
         
         Loop
         
      Endif
      
      T_MANUAL->( DbSkip() )
      
   Enddo

Return(.T.)

// ####################################################################
// Função que pesquisa e da display da descrição do item selecionado ##
// ####################################################################
Static Function ShowNodeTree(odbTree)

   Local nLocaliza := 0

   For nLocaliza = 1 To Len(aManual)
       If Alltrim(aManual[nLocaliza,05]) == Alltrim(odbTree:GetCargo()) 
          Do Case
             Case aManual[nLocaliza,01] == "100"
                  cAssunto := aManual[nLocaliza,06]
             Case aManual[nLocaliza,01] == "200"
                  cAssunto := aManual[nLocaliza,06]
             Case aManual[nLocaliza,01] == "300"
                  cAssunto := aManual[nLocaliza,06]
             Case aManual[nLocaliza,01] == "400"
                  cAssunto := aManual[nLocaliza,07]
                  AbreExterno(Alltrim(aManual[nLocaliza,07]))
             Case aManual[nLocaliza,01] == "500"
                  cAssunto := aManual[nLocaliza,08]
                  aBreLink(Alltrim(aManual[nLocaliza,08]))
             Case aManual[nLocaliza,01] == "600"
                  cAssunto := aManual[nLocaliza,06]
             Case aManual[nLocaliza,01] == "700"
                  cAssunto := aManual[nLocaliza,06]
          EndCase
          Exit
       Endif
   Next nLozaliza       

Return(.T.)

// ############################################################
// Função que abre o documento externo selecionado no manual ##
// ############################################################
Static Function AbreLink(kLink)
 
   If Empty(Alltrim(kLink))
      MsgAlert("Atenção! Não existe nenhum link de internet vinculado a esta opção para ser aberto.")
      Return(.T.)
   Endif

   ShellExecute( "Open", Lower(kLink), "", "C:\", 1 )  
  
Return

// ############################################################
// Função que abre o documento externo selecionado no manual ##
// ############################################################
Static Function AbreExterno(kDocumento)

   If Empty(Alltrim(kDocumento))
      MsgAlert("Atenção! Não existe nenhum documento vinculado a esta opção para ser aberto.")
      Return(.T.)
   Endif

   ShellExecute("Open", Alltrim(kDocumento), " /k dir", "C:\", 1 )

Return(.T.)

// #############################################
// Função que inicializa a manutenção do menu ##
// #############################################
Static Function ManManuais(kOperacao, kAba)

   Local lVoltar := .F.
   Local nContar := 0

   Local cMemo1	 := ""
   Local oMemo1

   Local nLocaliza

   Private cPrograma := kIndice
   Private cTitulo   := Alltrim(kTitulo) + Space(60 - Len(Alltrim(kTitulo))) 
   Private aAbasPai  := {}

   Private cAbasPai
   Private cModulos
   Private oGet1
   Private oGet2

   Private aModulos := {}

   Private oDlgINC
 
   If Upper(Alltrim(cUserName)) == "ADMINISTRADOR"
      aAbasPai  := {"000 - Selecione o Nível Menu desejado",;
                    "100 - APresentação"            ,;
                    "200 - Manual Solutio IT"       ,;
                    "300 - Manual Usuários"         ,;
                    "400 - Documentos Externos"     ,;
                    "500 - Links de Sites"          ,;
                    "600 - Banco de Conhecimentos"  ,;
                    "700 - Dados Técnicos"          }
   Else
      aAbasPai  := {"000 - Selecione o Nível Menu desejado",;
                    "300 - Manual Usuários"         ,;
                    "400 - Documentos Externos"     ,;
                    "500 - Links de Sites"          ,;
                    "600 - Banco de Conhecimentos"  ,;
                    "700 - Dados Técnicos"          }
   Endif                       

   // ########################### 
   // Carrega o array aModulos ##
   // ###########################
   Aadd(aModulos, "00 - Selecione o Módulo Correspondente" )
   Aadd(aModulos, "01 - Ativo" )
   Aadd(aModulos, "02 - Compras" )
   Aadd(aModulos, "04 - Estoque/Custos" )
   Aadd(aModulos, "05 - Faturamento" )
   Aadd(aModulos, "06 - Financeiro" )
   Aadd(aModulos, "07 - Gestão de Pessoal" )
   Aadd(aModulos, "09 - Livros fiscais" )
   Aadd(aModulos, "10 - Planejamento Controle Produção" )
   Aadd(aModulos, "11 - Veículos" )
   Aadd(aModulos, "12 - Controle de Loja" )
   Aadd(aModulos, "13 - Call Center" )
   Aadd(aModulos, "14 - Oficina" )
   Aadd(aModulos, "16 - Ponto Eletrônico" )
   Aadd(aModulos, "17 - Easy Import Control" )
   Aadd(aModulos, "18 - Terminal de Consulta do Funcionário" )
   Aadd(aModulos, "19 - Manutenção de Ativos" )
   Aadd(aModulos, "20 - Recruramento e Seleção de Pessoal" )
   Aadd(aModulos, "21 - Inspeção de Entradas" )
   Aadd(aModulos, "22 - Metrologia" )
   Aadd(aModulos, "23 - Front loja" )
   Aadd(aModulos, "24 - Controle de Documentos" )
   Aadd(aModulos, "26 - Treinamento" )
   Aadd(aModulos, "28 - Gestão de Serviços" )
   Aadd(aModulos, "29 - Easy Export Control" )
   Aadd(aModulos, "30 - Easy Financing" )
   Aadd(aModulos, "31 - Easy Accounting" )
   Aadd(aModulos, "33 - Plano de Saúde" )
   Aadd(aModulos, "34 - Contabilidade Gerencial" )
   Aadd(aModulos, "35 - Medicina e Segurança do Trabalho" )
   Aadd(aModulos, "36 - Controle de Não-Conformidade" )
   Aadd(aModulos, "37 - Controle de Auditoria" )
   Aadd(aModulos, "39 - OMS - Gestão de Distribuição" )
   Aadd(aModulos, "40 - Cargso e Salários" )
   Aadd(aModulos, "41 - Auto Peças" )
   Aadd(aModulos, "42 - WMS - Gestão de Armazenagem" )
   Aadd(aModulos, "43 - TMS - Gestão de Transporte" )
   Aadd(aModulos, "44 - Gestão de Projetos" )
   Aadd(aModulos, "45 - Controle de Direitos Autorais" )
   Aadd(aModulos, "47 - PPAP" )
   Aadd(aModulos, "48 - Réplica" )
   Aadd(aModulos, "50 - Easy Dawback Control" )
   Aadd(aModulos, "51 - Gestão Hospitalar" )
   Aadd(aModulos, "53 - Avaliação e Pesquisa de Desempenho" )
   Aadd(aModulos, "55 - Sistema de Fidelização e Análise de Crédito" )
   Aadd(aModulos, "56 - Gestão Ambiental" )
   Aadd(aModulos, "57 - Planejamento e Controle Orçamentário" )
   Aadd(aModulos, "58 - Gerenciamento  de Pesquisa e Resultados" )
   Aadd(aModulos, "59 - Gestão de Acervos" )
   Aadd(aModulos, "64 - Processos Trabalhistas" )
   Aadd(aModulos, "66 - Gestão de Riscos" )
   Aadd(aModulos, "67 - Gestão Agrícola" )
   Aadd(aModulos, "69 - Gestão de Contratos" )
   Aadd(aModulos, "70 - Arquitetura Organizacional" )
   Aadd(aModulos, "73 - CRM" )
   Aadd(aModulos, "76 - Gestão Jurídica" )
   Aadd(aModulos, "77 - Pré Faturamento de Serviços" )
   Aadd(aModulos, "78 - Gestão de Frete Embarcador" )
   Aadd(aModulos, "79 - Chão de Fábrica" )
   Aadd(aModulos, "80 - Acessibilidade Visual" )
   Aadd(aModulos, "81 - Monitoramento de Desempenho Logístico" )
   Aadd(aModulos, "84 - TOTVS Autuomação Fiscal" )
   Aadd(aModulos, "85 - Easy Suscoserv" )
   Aadd(aModulos, "89 - Promoção da Saúde" )

   // ####################################################
   // Desenha a tela conforme opção pssada no parâmetro ##
   // ####################################################
   If kOperacao == "I"
   
      // ##############################################
      // Posiciona o módulo logado no array aModulos ##
      // ##############################################
      For nContar = 1 to len(aModulos)
          If Strzero(Int(Val(Substr(aModulos[nContar],01,02))),2) == Strzero(nModulo,2)
             cModulos := aModulos[nContar]
             Exit
          Endif
      Next nContar    

      // ###############################################################
      // Desenha tela de solicitação de dados para inclusão de manual ##
      // ###############################################################
      DEFINE MSDIALOG oDlgINC TITLE "Manual de Programas" FROM C(178),C(181) TO C(481),C(527) PIXEL

      @ C(002),C(002) Jpeg FILE "SOLUTIOIT.PNG" Size C(118),C(030) PIXEL NOBORDER OF oDlgINC

      @ C(036),C(002) GET oMemo1 Var cMemo1 MEMO Size C(166),C(001) PIXEL OF oDlgINC

      @ C(041),C(005) Say "Módulo"               Size C(019),C(008) COLOR CLR_BLACK PIXEL OF oDlgINC
      @ C(063),C(005) Say "Nome Programa/Rotina" Size C(059),C(008) COLOR CLR_BLACK PIXEL OF oDlgINC
      @ C(085),C(005) Say "Programa / Rotina"    Size C(047),C(008) COLOR CLR_BLACK PIXEL OF oDlgINC
      @ C(107),C(005) Say "Nível Menu"           Size C(031),C(008) COLOR CLR_BLACK PIXEL OF oDlgINC
   
      @ C(049),C(005) ComboBox cModulos Items aModulos  Size C(163),C(010)                              PIXEL OF oDlgINC When IIF(kUtiliza == 0, .T., .F.)
      @ C(072),C(005) MsGet    oGet1    Var   cTitulo   Size C(163),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgINC When IIF(kUtiliza == 0, .T., .F.)
      @ C(094),C(005) MsGet    oGet2    Var   cPrograma Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgINC When IIF(kUtiliza == 0, .T., .F.)
      @ C(117),C(005) ComboBox cAbasPai Items aAbasPai  Size C(163),C(010)                              PIXEL OF oDlgINC

      @ C(132),C(049) Button "Salvar" Size C(037),C(012) PIXEL OF oDlgINC ACTION( lVoltar := .F., oDlgINC:End() )
      @ C(132),C(088) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgINC ACTION( lVoltar := .T., oDlgINC:End() )

      ACTIVATE MSDIALOG oDlgINC CENTERED 

      If lVoltar == .T.
         Return(.T.)
      Else

         If Substr(cAbasPai,01,03) == "000"
            MsgAlert("Atenção!"                                                + chr(13) + chr(10) + chr(13) + chr(10) + ;
                     "Inclusão abortada. Aba a ser utilizada não selecionada." + chr(13) + chr(10) + chr(13) + chr(10) + ;
                     "Verifique!")
            Return(.T.)
         Endif

         cCodPai  := Substr(cAbasPai,01,03)  
         cNomePai := Alltrim(Substr(cAbasPai,07))

      Endif

   Else
   
      kRamo := Alltrim(odbTree:GetCargo()) 

      For nLocaliza = 1 To Len(aManual)
          If Alltrim(aManual[nLocaliza,05]) == kRamo 
             cCodPai  := aManual[nLocaliza,01]
             cNomePai := aManual[nLocaliza,02]
             Exit
          Endif
      Next nLozaliza
      
   Endif          
   
   // ###########################################################
   // Envia para a função de manutenção do cadastro de manuais ##
   // ###########################################################
   xManManuais(kOperacao, cCodPai, cNomePai)   

Return(.T.)

// ####################################################################
// Função que realiza a manutenção do cadastro de manuais do Sistema ##
// ####################################################################
Static Function xManManuais(kOperacao, kCodPai, kNomePai)

   Local lChumba := .F.
   
   Local cMemo1	 := ""
   Local oMemo1

   Local nLocaliza
  
   Private lEdita     := .F.
   Private cPrograma  := kIndice
   Private cCodPai	  := kCodPai
   Private cNomePai	  := kNomePai
   Private cCodFilho  := Space(03)
   Private cNomeFilho := Space(60)
   Private cAssunto   := ""
   Private cExterno   := Space(250)

   Private oGet1
   Private oGet2
   Private oGet3
   Private oGet4
   Private oGet5
   Private oGet6   
   Private oMemo2

   Private oDlgMAN

   If kOperacao == "I"
      VerCodigo(1, kOperacao)
   Else

      kRamo := Alltrim(odbTree:GetCargo()) 

      For nLocaliza = 1 To Len(aManual)
          If Alltrim(aManual[nLocaliza,05]) == kRamo 
             cPrograma  := kIndice
             cCodPai    := aManual[nLocaliza,01]
             cNomePai   := aManual[nLocaliza,02]
             cCodFilho  := aManual[nLocaliza,03]
             cNomeFilho := aManual[nLocaliza,04]
             Do Case
                Case cCodPai == "100"
                     cAssunto   := aManual[nLocaliza,06]
                Case cCodPai == "200"
                     cAssunto   := aManual[nLocaliza,06]
                Case cCodPai == "300"
                     cAssunto   := aManual[nLocaliza,06]
                Case cCodPai == "400"
                     cExterno   := aManual[nLocaliza,07]
                Case cCodPai == "500"
                     cExterno   := aManual[nLocaliza,08]
                Case cCodPai == "600"
                     cAssunto   := aManual[nLocaliza,06]
                Case cCodPai == "700"
                     cAssunto   := aManual[nLocaliza,06]
             EndCase
             Exit
          Endif
      Next nLozaliza
      
   Endif          

   Do Case

      Case cCodPai == "100" 
           DEFINE MSDIALOG oDlgMAN TITLE "Manual de Programas - Apresentação"           FROM C(178),C(181) TO C(622),C(627) PIXEL
      Case cCodPai == "200" 
           DEFINE MSDIALOG oDlgMAN TITLE "Manual de Programas - Solutioi IT"            FROM C(178),C(181) TO C(622),C(627) PIXEL
      Case cCodPai == "300" 
           DEFINE MSDIALOG oDlgMAN TITLE "Manual de Programas - Usuário"                FROM C(178),C(181) TO C(622),C(627) PIXEL
      Case cCodPai == "400" 
           DEFINE MSDIALOG oDlgMAN TITLE "Manual de Programas - Manuais Externos"       FROM C(178),C(181) TO C(430),C(627) PIXEL
      Case cCodPai == "500" 
           DEFINE MSDIALOG oDlgMAN TITLE "Manual de Programas - Links"                  FROM C(178),C(181) TO C(430),C(627) PIXEL
      Case cCodPai == "600" 
           DEFINE MSDIALOG oDlgMAN TITLE "Manual de Programas - Banco de Conhecimentos" FROM C(178),C(181) TO C(622),C(627) PIXEL
      Case cCodPai == "700" 
           DEFINE MSDIALOG oDlgMAN TITLE "Manual de Programas - Dados Técnicos"         FROM C(178),C(181) TO C(622),C(627) PIXEL
   EndCase        
           
   @ C(002),C(002) Jpeg FILE "solutioit.png" Size C(118),C(030) PIXEL NOBORDER OF oDlgMAN

   @ C(036),C(002) GET oMemo1 Var cMemo1 MEMO Size C(216),C(001) PIXEL OF oDlgMAN

   @ C(040),C(005) Say "Programa"                    Size C(026),C(008) COLOR CLR_BLACK PIXEL OF oDlgMAN
   @ C(040),C(071) Say "Código Pai"                  Size C(029),C(008) COLOR CLR_BLACK PIXEL OF oDlgMAN
   @ C(040),C(103) Say "Descrição Código Pai"        Size C(054),C(008) COLOR CLR_BLACK PIXEL OF oDlgMAN
   @ C(062),C(071) Say "Código Filho"                Size C(030),C(008) COLOR CLR_BLACK PIXEL OF oDlgMAN

   Do Case 
      Case cCodPai == "100"
           @ C(088),C(005) Say "Descrição a ser Apresentada"    Size C(071),C(008) COLOR CLR_BLACK PIXEL OF oDlgMAN
      Case cCodPai == "200"
           @ C(088),C(005) Say "Descrição a ser Apresentada"    Size C(071),C(008) COLOR CLR_BLACK PIXEL OF oDlgMAN
      Case cCodPai == "300"
           @ C(088),C(005) Say "Descrição a ser Apresentada"    Size C(071),C(008) COLOR CLR_BLACK PIXEL OF oDlgMAN
      Case cCodPai == "400"
           @ C(083),C(005) Say "Documento externo a ser aberto" Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlgMAN
      Case cCodPai == "500"
           @ C(083),C(005) Say "Link a ser pesquisado"          Size C(080),C(008) COLOR CLR_BLACK PIXEL OF oDlgMAN
      Case cCodPai == "600"
           @ C(088),C(005) Say "Descrição a ser Apresentada"    Size C(071),C(008) COLOR CLR_BLACK PIXEL OF oDlgMAN
      Case cCodPai == "700"
           @ C(088),C(005) Say "Descrição a ser Apresentada"    Size C(071),C(008) COLOR CLR_BLACK PIXEL OF oDlgMAN
   EndCase
   
   Do Case 
      Case kOperacao == "I"
       	   @ C(050),C(005) MsGet oGet1  Var cPrograma       Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
           @ C(050),C(071) MsGet oGet2  Var cCodPai         Size C(020),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba && VALID( VerCodigo(1, kOperacao) )
           @ C(050),C(103) MsGet oGet3  Var cNomePai        Size C(116),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
           @ C(070),C(071) MsGet oGet4  Var cCodFilho       Size C(020),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba && VALID( VerCodigo(2, kOperacao) )
           @ C(070),C(103) MsGet oGet5  Var cNomeFilho      Size C(116),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN 

           Do Case
              Case cCodPai == "100"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102)         PIXEL OF oDlgMAN 
              Case cCodPai == "200"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102)         PIXEL OF oDlgMAN 
              Case cCodPai == "300"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102)         PIXEL OF oDlgMAN 
              Case cCodPai == "400"
	               @ C(092),C(005) MsGet oGet6 Var cExterno Size C(198),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba 
              Case cCodPai == "500"
	               @ C(092),C(005) MsGet oGet6 Var cExterno Size C(214),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN
              Case cCodPai == "600"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102)         PIXEL OF oDlgMAN 
              Case cCodPai == "700"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102)         PIXEL OF oDlgMAN 
           EndCase
        
      Case kOperacao == "A"
           @ C(050),C(005) MsGet oGet1  Var cPrograma       Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
           @ C(050),C(071) MsGet oGet2  Var cCodPai         Size C(020),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
           @ C(050),C(103) MsGet oGet3  Var cNomePai        Size C(116),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
           @ C(070),C(071) MsGet oGet4  Var cCodFilho       Size C(020),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
           @ C(070),C(103) MsGet oGet5  Var cNomeFilho      Size C(116),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN 

           Do Case
              Case cCodPai == "100"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102) PIXEL OF oDlgMAN 
              Case cCodPai == "200"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102) PIXEL OF oDlgMAN 
              Case cCodPai == "300"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102) PIXEL OF oDlgMAN 
              Case cCodPai == "400"
	               @ C(092),C(005) MsGet oGet6 Var cExterno Size C(198),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba 
              Case cCodPai == "500"
	               @ C(092),C(005) MsGet oGet6 Var cExterno Size C(214),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN 
              Case cCodPai == "600"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102) PIXEL OF oDlgMAN 
              Case cCodPai == "700"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102) PIXEL OF oDlgMAN 
           EndCase
      
      Case kOperacao == "E"
           @ C(050),C(005) MsGet oGet1  Var cPrograma       Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
           @ C(050),C(071) MsGet oGet2  Var cCodPai         Size C(020),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
           @ C(050),C(103) MsGet oGet3  Var cNomePai        Size C(116),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
           @ C(070),C(071) MsGet oGet4  Var cCodFilho       Size C(020),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
           @ C(070),C(103) MsGet oGet5  Var cNomeFilho      Size C(116),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba

           Do Case
              Case cCodPai == "100"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102) PIXEL OF oDlgMAN When lChumba 
              Case cCodPai == "200"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102) PIXEL OF oDlgMAN When lChumba
              Case cCodPai == "300"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102) PIXEL OF oDlgMAN When lChumba
              Case cCodPai == "400"
	               @ C(092),C(005) MsGet oGet6 Var cExterno Size C(198),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
              Case cCodPai == "500"
	               @ C(092),C(005) MsGet oGet6 Var cExterno Size C(214),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlgMAN When lChumba
              Case cCodPai == "600"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102) PIXEL OF oDlgMAN When lChumba 
              Case cCodPai == "700"
                   @ C(099),C(005) GET   oMemo2 Var cAssunto   MEMO Size C(214),C(102) PIXEL OF oDlgMAN When lChumba
           EndCase

   EndCase

   Do Case
      Case cCodPai == "100"
           @ C(204),C(143) Button "Salvar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( SlvManual(kOperacao) )
           @ C(204),C(181) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( oDlgMAN:End() )
      Case cCodPai == "200"
           @ C(204),C(143) Button "Salvar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( SlvManual(kOperacao) )
           @ C(204),C(181) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( oDlgMAN:End() )
      Case cCodPai == "300"
           @ C(204),C(143) Button "Salvar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( SlvManual(kOperacao) )
           @ C(204),C(181) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( oDlgMAN:End() )
      Case cCodPai == "400"
	       @ C(092),C(207) Button "..."    Size C(012),C(009) PIXEL OF oDlgMAN ACTION( AbreArquivox() )    
    	   @ C(106),C(143) Button "Salvar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( SlvManual(kOperacao) )
	       @ C(106),C(181) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( oDlgMAN:End() )
      Case cCodPai == "500"
    	   @ C(106),C(143) Button "Salvar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( SlvManual(kOperacao) )
	       @ C(106),C(181) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( oDlgMAN:End() )
      Case cCodPai == "600"
           @ C(204),C(143) Button "Salvar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( SlvManual(kOperacao) )
           @ C(204),C(181) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( oDlgMAN:End() )
      Case cCodPai == "700"
           @ C(204),C(143) Button "Salvar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( SlvManual(kOperacao) )
           @ C(204),C(181) Button "Voltar" Size C(037),C(012) PIXEL OF oDlgMAN ACTION( oDlgMAN:End() )
   EndCase

   ACTIVATE MSDIALOG oDlgMAN CENTERED 

Return(.T.)

// ###########################################################################################
// Função que abre diálogo para usuário selecionar o arquivo externo a ser aberto no manual ##
// ###########################################################################################
Static Function AbreArquivox()

   cExterno := cGetFile('*.*', "Selecione o arquivo a ser aberto",1,"C:\",.F.,16,.F.)
   
Return(.T.)

// ################################################
// Função que verifica os campos a serem abertos ##
// ################################################
Static Function VerCodigo(kTipo, kOperacao)

   Local cSql := ""

   // ##########################################################################
   // Pesquisa o próximo código filho a ser utilizado para inclusão de manual ##
   // ##########################################################################
   If Select("T_CONSULTA") > 0
      T_CONSULTA->( dbCloseArea() )
   EndIf
   
   cSql := ""
   cSql := "SELECT ZMA_PROG,"
   cSql += "       ZMA_CPAI,"
   cSql += "       ZMA_NPAI,"
   cSql += "       ZMA_CFIL,"
   cSql += "       ZMA_NFIL,"
   cSql += "       CONVERT(VARCHAR(8000),CONVERT(BINARY(8000),ZMA_ASSU )) AS ASSUNTO" 
   cSql += "  FROM " + RetSqlName("ZMA") 
   cSql += " WHERE ZMA_PROG = '" + Alltrim(kIndice)   + "'" 
   cSql += "   AND ZMA_CPAI = '" + Alltrim(cCodPai)   + "'"
   cSql += "   AND D_E_L_E_T_ = ''"  
   cSql += " ORDER BY ZMA_PROG, ZMA_CPAI, ZMA_CFIL DESC"

   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_CONSULTA", .T., .T. )
      
   If T_CONSULTA->( EOF() )
      cCodFilho := "001"
   Else
      T_CONSULTA->( DbGoTop() )         
      cCodFilho := Strzero((INT(VAL(T_CONSULTA->ZMA_CFIL)) + 1),3)
   Endif

Return(.T.)      
      
// ######################################
// Função que grava os dados do manual ##
// ######################################
Static Function SlvManual(kOperacao)
       
   If Empty(Alltrim(cNomeFilho))
      MsgAlert("Nome do Código Filho não informado Verifique!")
      Return(.T.)
   Endif

   Do Case
      Case cCodPai$("100#200#300")
           If Empty(Alltrim(cAssunto))
              MsgAlert("Assunto não informado Verifique!")
              Return(.T.)
           Endif
      Case cCodPai$("400#500")
           If Empty(Alltrim(cExterno))
              If cCodPai == "400"
                 MsgAlert("Nome do arquivo externo a ser aberto não selecionado. Verifique!")
              Else
                 MsgAlert("Link a ser aberto não inormado. Verifique!")
              Endif                    
              Return(.T.)
           Endif
   EndCase

   // ########################
   // Inclusão de registros ##
   // ########################   
   If kOperacao == "I"

      aArea := GetArea()
      dbSelectArea("ZMA")
      RecLock("ZMA",.T.)
      ZMA->ZMA_FILIAL := cFilAnt 	
      ZMA->ZMA_PROG	  := cPrograma 
      ZMA->ZMA_CPAI	  := cCodPai
      ZMA->ZMA_NPAI	  := cNomePai
      ZMA->ZMA_CFIL	  := cCodFilho
      ZMA->ZMA_NFIL	  := cNomeFilho
      
      Do Case
         Case cCodPai$("100#200#300#600#700") 
              ZMA->ZMA_ASSU	:= cAssunto
              ZMA->ZMA_EXTR := Space(250)
              ZMA->ZMA_LINK := Space(250)
         Case cCodPai$("400") 
              ZMA->ZMA_ASSU	:= ""
              ZMA->ZMA_EXTR := cExterno
              ZMA->ZMA_LINK := Space(250)
         Case cCodPai$("500") 
              ZMA->ZMA_ASSU	:= ""
              ZMA->ZMA_EXTR := Space(250)
              ZMA->ZMA_LINK := cExterno
      EndCase              
      MsUnLock()
      
   Endif
   
   // ######################
   // Altera de registros ##
   // ######################   
   If kOperacao == "A"

      xxPrograma := Alltrim(cPrograma) + Space(25 - Len(Alltrim(cPrograma))) 
      xxCodPai   := Alltrim(cCodPai)   + Space(03 - Len(Alltrim(cCodPai)))
      xxCodFilho := Alltrim(cCodFilho) + Space(03 - Len(Alltrim(cCodFilho)))       

      DbSelectArea( "ZMA" )
      DbSetOrder(1)
      If DbSeek( cFilAnt + xxPrograma + xxCodPai + xxCodFilho)
         RecLock("ZMA",.F.)
         ZMA->ZMA_NFIL	  := cNomeFilho

         Do Case
            Case cCodPai$("100#200#300#600#700") 
                 ZMA->ZMA_ASSU	:= cAssunto
                 ZMA->ZMA_EXTR := Space(250)
                 ZMA->ZMA_LINK := Space(250)
            Case cCodPai$("400") 
                 ZMA->ZMA_ASSU	:= ""
                 ZMA->ZMA_EXTR := cExterno
                 ZMA->ZMA_LINK := Space(250)
            Case cCodPai$("500") 
                 ZMA->ZMA_ASSU	:= ""
                 ZMA->ZMA_EXTR := Space(250)
                 ZMA->ZMA_LINK := cExterno
         EndCase              
         MsUnLock()
         
      Endif

   Endif

   // #######################
   // Exclusão de Registro ##
   // #######################
   If kOperacao == "E"
      xxPrograma := Alltrim(cPrograma) + Space(25 - Len(Alltrim(cPrograma))) 
      xxCodPai   := Alltrim(cCodPai)   + Space(03 - Len(Alltrim(cCodPai)))
      xxCodFilho := Alltrim(cCodFilho) + Space(03 - Len(Alltrim(cCodFilho)))       

      DbSelectArea( "ZMA" )
      DbSetOrder(1)
      If DbSeek( cFilAnt + xxPrograma + xxCodPai + xxCodFilho)
         RecLock("ZMA",.F.)
         DbDelete()
         MsUnLock()              
      Endif
   Endif

   // ###########################################################
   // Envia para a função que carrega o TreeVieew para display ##
   // ###########################################################
   oDbTree1 := Nil

   CargaManual(0)

   oDlgMan:End()
   ODlg:End()

   If kOperacao == "E"
      ODlg:End()
   Else
      U_SOLTMANU(cPrograma)
   Endif   

Return(.T.)

// ############################################
// Função que carrega o treview para display ##
// ############################################
Static Function CargaTreeView()

   Local cSql     := ""
   Local nContar  := 0
   Local lCargo   := .T.  // Utiliza a opcao CARGO

   If Select("T_MANUAL") > 0
      T_MANUAL->( dbCloseArea() )
   EndIf

   cSql := ""
   cSql := "SELECT ZMA_PROG,"
   cSql += "       ZMA_CPAI,"
   cSql += "       ZMA_NPAI,"
   cSql += "       ZMA_CFIL,"
   cSql += "	   ZMA_NFIL,"
   cSql += "       CONVERT(VARCHAR(8000),CONVERT(BINARY(8000), ZMA_ASSU )) AS ASSUNTO"
   cSql += "  FROM " + RetSqlName("ZMA")
   cSql += " WHERE ZMA_PROG   = '" + Alltrim(kIndice) + "'"
   cSql += "   AND D_E_L_E_T_ = ''"
   cSql += " ORDER BY ZMA_PROG, ZMA_CPAI, ZMA_CFIL"
       
   cSql := ChangeQuery( cSql )
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_MANUAL", .T., .T. )

   T_MANUAL->( DbGoTop() )
   
   oDbTree1 := DbTree():New(C(040),C(005),C(188),C(169),oDlg,,,lCargo,.F.)
   //oTree := DbTree():New(<nTop>, <nLeft>, <nBottom>, <nRight>, <oWnd>,<{uChange}>, <{uRClick}>, <.lCargo.>, <.lDisable.> )

   oDbTree1:Reset()       
   oDbTree1:lShowHint:= .F. 
   oDbTree1:bLDblClick := {|| BuscaAssunto() }
   oDbTree1:bRClicked := {|| BuscaAssunto() }
   oDbTree1:BeginUpdate() 

   xCodigoPai := T_MANUAL->ZMA_CPAI
   lPrimeiro  := .T.

   WHILE !T_MANUAL->( EOF() )
   
      If T_MANUAL->ZMA_CPAI == xCodigoPai

         If lPrimeiro == .T.
            oDbTree1:AddItem(Alltrim(T_MANUAL->ZMA_NPAI), T_MANUAL->ZMA_CPAI, "br_verde.png",,,,1)
            lPrimeiro := .F.
         Endif   	      

         nContar := nContar + 1

         oDbTree1:AddItem("----" + Alltrim(T_MANUAL->ZMA_NFIL),Strzero(nContar+00,3), "" ,,,,1)

      Else
   
         xCodigoPai := T_MANUAL->ZMA_CPAI
         lPrimeiro  := .T.
         nContar    := 0
         
         Loop
         
      Endif
      
      T_MANUAL->( DbSkip() )
      
   Enddo
   
Return(.T.)

// ############################################
// Função que carrega o treview para display ##
// ############################################
Static Function Buscaassunto()

   MsgAlert("teste")
   
Return(.T.)

// ************************

   PUBLIC __TTSINUSE := .T. //(Para uso no IDE RecLock precisa disso)
   PUBLIC __TTSPUSH := Array(0) //(Para uso no IDE RecLock precisa disso)
   PUBLIC __cLogSiga := "" //(Para uso no IDE GravaLog em RecLock precisa disso) 

   // Cria um diálogo 
   DEFINE DIALOG oDlg TITLE "Teste de DBTree" FROM 10,10 TO 400,700 COLOR CLR_BLACK,CLR_WHITE PIXEL

   // Cria o DbTree no diálogo, ocupando o tamanho total do mesmo
   DEFINE DBTREE odbTree FROM 00,00 TO oDlg:nHeight,oDlg:nWidth OF oDlg CARGO

   DBADDTREE odbTree PROMPT "Menu 001" RESOURCE "BMPTABLE" CARGO "#0001"
   DBADDITEM odbTree PROMPT "Item 001" RESOURCE "BMPSXG" CARGO "#0002"
   DBENDTREE odbTree

   DBADDITEM odbTree PROMPT "Item 002" RESOURCE "BMPTRG"   CARGO "#0003"
   DBADDITEM odbTree PROMPT "Item 003" RESOURCE "BMPCONS"  CARGO "#0004" 
   DBADDITEM odbTree PROMPT "Item 004" RESOURCE "BMPPARAM" CARGO "#0005" 
   
   DBADDTREE odbTree PROMPT "Menu 002" OPENED RESOURCE "BMPTABLE" CARGO "#0006"
   DBADDITEM odbTree PROMPT "Item 005" RESOURCE "BMPSXG" CARGO "#0007"
   DBADDTREE odbTree PROMPT "Menu 003" OPENED RESOURCE "BMPTABLE" CARGO "#0008"
   DBADDITEM odbTree PROMPT "Item 006" RESOURCE "BMPSXG" CARGO "#0009"
   DBADDTREE odbTree PROMPT "Menu 004" OPENED RESOURCE "BMPTABLE" CARGO "#0010"
   DBADDITEM odbTree PROMPT "Item 007" RESOURCE "BMPSXG" CARGO "#0011"
   DBENDTREE odbTree
   DBADDITEM odbTree PROMPT "Item 008" RESOURCE "BMPSXG" CARGO "#0012"
   DBENDTREE odbTree
   DBENDTREE odbTree
   DBADDITEM odbTree PROMPT "Item 009" RESOURCE "BMPSXB" CARGO "#0013" 

   ACTIVATE DIALOG oDlg CENTER ON INIT ShowNodeTree(@odbTree)

Return


Static Function TreeSeek( odbTree , cKeySeek , cIndexKey , cCargo )

   Local aIndexes := Array(0)

   Local cAliasTree := odbTree:cArqTree
   Local cKey := ""

   Local lFound := .F.

   Local nOrder

   (cAliasTree)->(aEval(Array(10),{|x,y|cKey:=IndexKey(y),IF(!Empty(cKey),aAdd(aIndexes,{y,cKey}),NIL)}))

   DEFAULT cIndexKey := "T_CARGO"
   cIndexKey := Upper( AllTrim( cIndexKey ) )

   nOrder := aScan( aIndexes , { |aBag| aBag[2] == cIndexKey } )
   IF ( nOrder == 0 )
      cIndexKey := "T_CARGO"
      nOrder := aScan( aIndexes , { |aBag| aBag[2] == cIndexKey } )
   EndIF

   (cAliasTree)->( dbSetOrder( aIndexes[nOrder][1] ) )
   lFound := ( cAliasTree )->( dbSeek( cKeySeek , .F. ) )

   IF ( lFound )
      lFound := odbTree:TreeSeek( ( cAliasTree )->T_CARGO )
      IF ( lFound ) 
         cCargo := odbTree:GetCargo(( cAliasTree )->T_IDCODE) 
      EndIF 
    EndIF

Return( lFound )
