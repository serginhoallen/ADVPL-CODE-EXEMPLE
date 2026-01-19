//{IX} ================================================================================
//{IX} 000045 = User Function TstPCP() // Rotina para PickList por UGB da HIAB
//{IX} 000148 = Static Function Imprime(lEnd,wnRel,titulo)  // Função que gera a impressão
//{IX} 000387 = Static Function CabecOp(nPagOp)  // Função que imprime o cabeçalho
//{IX} 000440 = static Function CABECPAI  // Função que imprime O item Pai quando é trocado.
//{IX} 000461 = static function CABECUGB  // Função que imprime o Cabeçalho do UGB (Pula Página)
//{IX} 000519 = static Function Printa_ITEM  // Função que imprime o Item.
//{IX} 000566 = Static Function AccDatOP
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "ap5mail.ch"
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ ARGR040  ³ Autor ³ Katieli               ³ Data ³    09/2019 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Este programa tera o objetivo de imprimir a Ordem de Producao³±±
//±±³          ³ Por UGB    .                                                 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Parametro³ Nenhum                                               ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Retorno  ³ Nenhum                                                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Argos                                              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Assis        ³ 151019 ³      ³                                          ³±±
//±±³ Assis        ³ 100120 ³      ³                                          ³±±
//±±³ Assis        ³ 100320 ³      ³                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function TstPCP() // Rotina para PickList por UGB da HIAB ARGR040 TstPCP()
   Local nn  := 0
   Local wnrel := "ARGR040D"
   Local titulo := "Picking List de OP X UGB"
   // *** Implementação Excel - LEef 10/03/2020 - Assis. 47385
   Private oFWMsExcel
   Private oExcel
   Private cArquivo    := GetTempPath()+'PickUGB.xml'
   Private cNomeAba    := "Hiab_Pick_UGB"
   Private cNomeTab    := "Picking List de OP X UGB"
   // ***  Assis. 47385
   Private aSays     := { }
   Private aButtons  := { }
   Private cCadastro := OemToAnsi('Picking List de OP X UGB')
   Private nOpca     := 0
   Private aPerg     := {}
   Private cPerg     := Pad("ARGR040D",Len(SX1->X1_GRUPO))
   Private UGBIni    :=""
   Private SGBIni    :=""
   Private XD4_SALDO  := 0
   Private nQtcod     := 0
   Private nQttd      := 0
   
   //                           1        2                                         3       4     5   6       7       8    9     10    11    12    13    14     15
   //.. Perguntas-- Grupo    Ordem    Perguntas                                Variavel  Tipo  Tam Dec   Variavel  GSC   F3   Def01 Def02 Def03 Def04 Def05  Valid
   aAdd(   aPerg , {   "01", "Da Ordem de Produção?"            , "mv_ch1", "C",  13 , 0 ,"MV_PAR01","G" ,"SC2", "  ","  "," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "02", "Até Ordem de Produção?"           , "mv_ch2", "C",  13 , 0 ,"MV_PAR02","G" ,"SC2", "  ","  "," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "03", "Da Data?"               , "mv_ch3", "D",  08 , 0 ,"MV_PAR03","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "04", "Até Data?"              , "mv_ch4", "D",  08 , 0 ,"MV_PAR04","G" ,"   ", "  ","  "," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "05", "Imprime OP Encerrada?"          , "mv_ch5", "N",  01 , 0 ,"MV_PAR05","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "06", "Imprime Código de Barras?"                 , "mv_ch6", "N",  01 , 0 ,"MV_PAR06","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "07", "Imprime Fantasma?"                   , "mv_ch7", "N",  01 , 0 ,"MV_PAR07","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "08", "Da UGB ?"                          , "mv_ch8", "C",  01 , 0 ,"MV_PAR08","G" ,"   ", "",""," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "09", "Até UGB ?"                     , "mv_ch9", "C",  01 , 0 ,"MV_PAR09","G" ,"   ", "",""," ","   ","    "  ,  "",""      })
   aAdd(   aPerg , {   "10", "Aglutinas OPs ?"               , "mv_chA", "C",  01 , 0 ,"MV_PAR10","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      })
   aAdd(   aPerg , {   "11", "De Codigo Item Apropriacao ?  "             , "mv_chB", "C",  30 , 0 ,"MV_PAR11","G" ,"   ", "",""," ","   ","    "  ,  "",""      })
   aAdd(   aPerg , {   "12", "Ate Codigo Item Apropriacao ? "             , "mv_chC", "C",  30 , 0 ,"MV_PAR12","G" ,"   ", "",""," ","   ","    "  ,  "",""      })
   aAdd(   aPerg , {   "13", "Produto com descricao Longa ?"            , "mv_chD", "C",  01 , 0 ,"MV_PAR13","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      })
   aAdd(   aPerg , {   "14", "Listar o Arm '99'?"                     , "mv_chE", "C",  01 , 0 ,"MV_PAR14","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      })
   aAdd(   aPerg , {   "15", "Itens Tipo?(';' MD;BN)"                        , "mv_chF", "C",  30 , 0 ,"MV_PAR15","G" ,"   ", "",""," ","   ","    "  ,  "",""      })
   aAdd(   aPerg , {   "16", "Mostrar itens com saldo zero?"                     , "mv_chG", "C",  01 , 0 ,"MV_PAR16","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      })
   aAdd(   aPerg , {   "17", "Gera Excel(xml)?"                       , "mv_chH", "C",  01 , 0 ,"MV_PAR17","C" ,"   ", "Sim","Nao"," ","   ","    "  ,  "",""      })
   //JP incluindo subgrupo
   aAdd(   aPerg , {   "18", "Da SUBUGB ?"                          , "mv_chi", "C",  01 , 0 ,"MV_PAR18","G" ,"   ", "",""," ","   ","    "  ,  "",""      } )
   aAdd(   aPerg , {   "19", "Até SUBUGB ?"                     , "mv_chj", "C",  01 , 0 ,"MV_PAR19","G" ,"   ", "",""," ","   ","    "  ,  "",""      })
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.T.)
         Replace ;
         X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
         X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
         X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
         X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15],;
         X1_Picture   With aPerg[nn,16]
         MsUnlock()
      End
   Next
   Pergunte(cPerg,.F.)
   AADD(aSays,OemToAnsi(' Este programa tem o objetivo de imprimir a Picking List de OP X UGB.' ) )
   AADD(aButtons, { 1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
   AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
   AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
   FormBatch( cCadastro, aSays, aButtons )
   If nOpca == 1
      //Alert("Indo RPTSTATUS")
      RptStatus({|lEnd| Imprime(@lEnd,wnRel,titulo) ,"Imprimindo Picking List de OP X UGB..."})
   EndIf
Return Nil
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³IMPRIME   ³ Autor ³ Joao Mattos           ³ Data ³ 10-04-2013 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Este programa tera o objetivo de imprimir a OP.              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Parametro³ Nenhum                                               ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Retorno  ³ Nenhum                                                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ ARGR040                                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³              ³        ³      ³                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Imprime(lEnd,wnRel,titulo)  // Função que gera a impressão
   Local aArea      := GetArea()
   Local cQuery     := ""
   Local cOPDe      := ""
   Local cOPAte     := ""
   Local dDataDe    := Ctod('')
   Local dDataAt    := Ctod('')
   Local lRoteiro   := .f. // define se imprime roteiro de operacao
   Local lOPEncer   := .f. // define se imprime ordem de producao encerrada
   Local cRoteiro   := ""
   Local cSeekWhile := ""
   Local nAuxUGB    := 0
   Local lSH8       := .F.
   Local nQuant     := 1
   Local nNumUGB    := 0
   Local i          := 0
   Local nBegin     := 0
   Local lAvisaUsu  := .t.
   Local _nQtD3  := 0
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Tipos de Fontes                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //                                 Nome Fonte     tam bold  underl italic
   Private oFont10    := TFont():New("Courier New" ,,10,,.F.,,,,,.F.,.F.)
   Private oFont08    := TFont():New("Courier New" ,,08,,.F.,,,,,.F.,.F.)
   Private oFont10n   := TFont():New("Courier New" ,,10,,.T.,,,,,.F.,.F.)
   Private oFont12n   := TFont():New("Courier New" ,,12,,.T.,,,,,.F.,.F.)
   Private oFont16n   := TFont():New("Courier New" ,,16,,.T.,,,,,.F.,.F.)
   Private oPrint     := Nil
   Private nLinha     := 280
   Private nLinhaAnt  := 0
   Private nLinhaAtu  := 0
   Private aArray     := {}
   //Private lItemNeg   := .F.
   Private li         := 80
   Private cLogo      := FisxLogo("1")
   Private cLogoD     := ""
   Private lMv_Logod  := If(GetNewPar("MV_LOGOD", "N" ) == "S", .T., .F.   )
   Private cTitulo := "Picking List de OP X UGB"
   Private cCabec1 := "Empresa: " + RTrim(SM0->M0_NOME) + " / " + "Filial: " + Alltrim(SM0->M0_FILIAL)
   Private nPagina := 1
   Private cCBOP   := ""
   Private lImpCodBar := .f.
   Private cDiretImag := "" // diretorio onde estao as imagens
   Private lFirstUGB := .T.
   Private lFirstSGB := .T.
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa Objeto TMSPrinter               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   oPrint := TMSPrinter():New(OemToAnsi("Picking List de OP X UGB"))
   //oPrint :SetPortrait() //-- Retrato ===== SetLandScape() //-- Paisagem
   oPrint :SetLandScape() //-- Paisagem
   oPrint :Setup()    //-- Configurar Impressao
   //*************  Excel - Assis 47385 **************************
   if MV_PAR17=1
        // Criando o objeto que irá gerar o conteúdo do Excel
        oFWMsExcel := FWMSExcel():New()
    endif
   //****************** Leef - Assi 47385 - FIM **************
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Logotipo                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lMv_Logod
      cLogoD := GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + cFilAnt + ".BMP"
      If !File(cLogoD)
         cLogoD := GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + ".BMP"
         If !File(cLogoD)
            lMv_Logod := .F.
         EndIf
      EndIf
   EndIf
   //alert ("3 ---   MVPAR_11 = " + valtype(MV_PAR11) + ", MVPAR_12 = " + valtype(MV_PAR12)+ " cPERG com tam "+str(len(cperg))+ " = "+cperg)
   Pergunte(cPerg,.F.)
   //alert ("4 ---   MVPAR_11 = " + valtype(MV_PAR11) + ", MVPAR_12 = " + valtype(MV_PAR12)+ " cPERG com tam "+str(len(cperg))+ " = "+cperg)
   cOPDe    := MV_PAR01
   cOPAte   := MV_PAR02
   dDataDe  := MV_PAR03
   dDataAt  := MV_PAR04
   lRoteiro := Iif(MV_PAR05 == 1,.t.,.f.)
   lOPEncer := Iif(MV_PAR05 == 1,.t.,.f.)
   lImpCodBar := Iif(MV_PAR06 == 1,.t.,.f.)
   cDiretImag := SuperGetMV( 'ES_DJPGOP', .f., '\dirdoc\co01\shared' )
   cDiretImag := Iif( Right( Trim( cDiretImag ), 1 ) <> "\", Trim( cDiretImag ) + "\", Trim( cDiretImag ) )
   DbSelectArea("SB1") // Cadastro de Produtos
   DbSetOrder(1) // B1_FILIAL + B1_COD
   cQuery := "  SELECT SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN,SC2.C2_DATPRF, SC2.C2_ITEMGRD,SC2.C2_PRODUTO, "+CRLF
   cQuery += "  (SELECT B1_UGB FROM SB1020 (NOLOCK) WHERE B1_COD=SC2.C2_PRODUTO AND D_E_L_E_T_ = ' ' ) AS C2_UGBPAI, "+CRLF
   //JP alteração para incluir SUBGRUPO/UGB
   cQuery += "   (SELECT B1_SUBGRU FROM " + RetSQLName("SB1") + " (NOLOCK) WHERE B1_COD=SD4.D4_COD AND D_E_L_E_T_ = ' ' ) AS C2_SUBUGB, "    + CRLF
   cQuery += "  (SELECT B1_TIPO FROM SB1020 (NOLOCK) WHERE B1_COD=SD4.D4_COD AND D_E_L_E_T_ = ' ' ) AS D4_TIPO,"+CRLF
   cQuery += "  (SELECT B1_LOCPAD FROM SB1020 (NOLOCK) WHERE B1_COD=SD4.D4_COD AND D_E_L_E_T_ = ' ' ) AS B1_LOCPAD,"+CRLF
   cQuery += "  (SELECT B1_TIPO FROM SB1020 (NOLOCK) WHERE B1_COD=SC2.C2_PRODUTO AND D_E_L_E_T_ = ' ' ) AS C2_TIPOPAI,SD4.D4_COD,SB1.B1_TIPO,SD4.D4_LOCAL,SD4.D4_OP,SD4.D4_QUANT,SD4.D4_QTDEORI,SB1.B1_UGB,SC2.R_E_C_N_O_ "+CRLF
   cQuery += "  FROM " + RetSqlName("SC2") + " SC2  (NOLOCK) INNER JOIN "+CRLF
   cQuery += "       " + RetSqlName("SD4") + " SD4 (NOLOCK) ON (SD4.D4_FILIAL+SD4.D4_OP = SC2.C2_FILIAL+SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN+SC2.C2_ITEMGRD) INNER JOIN "+CRLF
   cQuery += "      " + RetSqlName("SB1") + " SB1 (NOLOCK) ON SB1.B1_COD=SD4.D4_COD AND SB1.B1_FILIAL = '" + xFilial("SB1") + "' "+CRLF
   cQuery += "  WHERE SC2.C2_FILIAL = '" + xFilial("SC2") + "' "+CRLF
   cQuery += "    AND SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN+SC2.C2_ITEMGRD BETWEEN ('" + AllTrim(cOPDe) + "') AND ('" + AllTrim(cOPAte) + "') " + CRLF
   cQuery += "    AND SC2.C2_DATPRF BETWEEN ('" + Dtos(dDataDe) + "') AND ('" + Dtos(dDataAt) + "') " + CRLF
   if MV_PAR16<>1
      If !lOPEncer
         cQuery += "   AND SC2.C2_DATRF = ' ' " + CRLF
      EndIf
      cQuery += "   AND SD4.D4_QUANT > 0 "
   endif
   cQuery += "    AND SC2.D_E_L_E_T_ = ' ' " +CRLF
   //JP alteração UGBXSUB order by
    //cQuery += "  ORDER BY C2_UGBPAI,C2_PRODUTO,SC2.C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD "
   cQuery += "  ORDER BY C2_UGBPAI,C2_SUBUGB,C2_PRODUTO,SC2.C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD "
   MEMOWRITE( "c:\leef\ARGR040_ORDEM_PRODUCAO.SQL" ,cQuery ) // Grava query na pasta cprova
   //cQuery := ChangeQuery(cQuery)
   dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "OP", .F., .T.) // executa query dos orcamentos
   TcSetField("OP", "C2_DATPRF", "D",  8, 0)
   /////////////////////**********************************
   // Carrega a TRB
   AccDatOP()         // funcao que cria tabela Temp TRB
   /////////////////////**********************************
   UGBIni:=""
   SGBIni:=""
   OPIni:=""
   CPAI:=""
   nPagina := 0
   dbSelectArea("TRB")
   TRB->(DbGoTop())
   Count to nRegistros
   //alert("nRegistrado "+str(nRegistros))
   SetRegua(nRegistros)
   dbSelectArea("TRB")
   TRB->(DbSetOrder(1))
   TRB->(DbGoTop())
   //nLinhaAtu:=nLinha
   lPrintaPai:=.F.
   cCBOP   := ""
   //-----Leef - Douglas - CH62253 ------------

   Do While !(TRB->(Eof()))
      SD3JAEMP:=U_SD3PCK(TRB->C2_NUM + TRB->C2_ITEM + TRB->C2_SEQUEN, TRB->(C2_PRODUTO))
      XD4_SALDO:=(TRB->D4_QUANT-SD3JAEMP)
      if MV_PAR16<>1  // Inlcuido a verificação de saldo zerado 16/04/20 - 18:45
        if XD4_SALDO<=0
            dbSelectArea("TRB")
            dbSkip()
            Loop
         Endif
      endif 
      nqtcod += 1
      nqttd  += TRB->D4_QTDEORI
      dbSelectArea("TRB")
      dbskip()
   ENDDO
   dbSelectArea("TRB")
   TRB->(DbSetOrder(1))
   TRB->(DbGoTop())
   //------------------------------------------
   Do While !(TRB->(Eof()))
      IncRegua()
      // Função que esta no PE_M241BUT  - Assis Leef 
      SD3JAEMP:=U_SD3PCK(TRB->C2_NUM + TRB->C2_ITEM + TRB->C2_SEQUEN, TRB->(C2_PRODUTO))
      XD4_SALDO:=(TRB->D4_QUANT-SD3JAEMP)
      if MV_PAR16<>1  // Inlcuido a verificação de saldo zerado 16/04/20 - 18:45
        if XD4_SALDO<=0
            dbSelectArea("TRB")
            dbSkip()
            Loop
         Endif
      endif 
      SC2->( DbGoTo( TRB->R_E_C_N_O_ ))
      if nPagina=0
         cTitulo := "Picking List de OP X UGB"
         nLinha := 280
         Li := 0
         nPagina++
         cabecOp(nPagina)
      endif
      if UGBIni<>TRB->C2_UGBPAI .or. SGBIni<>TRB->C2_SUBUGB
         SGBIni:=TRB->C2_SUBUGB
         UGBIni:=TRB->C2_UGBPAI
         OPIni:=TRB->(C2_NUM+C2_ITEM+C2_SEQUEN)
         if !lFirstUGB
            Li := 0
            nPagina ++
            oPrint:EndPage()
            nLinha := 280
            CabecOp(nPagina)  // imprime cabecalho da OP
         else
            lFirstUGB:=.F.
         endif
         CABECUGB()
         lPrintaPai:=.T.
         LI:=5
      endif
      if CPAI<>TRB->C2_PAI .or. lPrintaPai
         CPAI   :=TRB->C2_PAI
         DESCHIA:=iif(MV_PAR13=1,TRB->B1_DESCHIA,left(TRB->B1_DESCHIA,33))
         QTPAI  :=TRB->C2_QTPAI
         UMPAI  :=TRB->C2_UMPAI
         lPrintaPai:=.F.
         CABECPAI()
      endif
      Printa_ITEM()
      IF nLinha > 2325
         Li := 0
         nPagina ++
         oPrint:EndPage()
         nLinha := 280
         CabecOp(nPagina)  // imprime cabecalho da OP
         CABECUGB()              // imprime cabecalho da UGB
         lPrintaPai:=.T.
      EndIF
      DbSelectArea("TRB")
      TRB->(DbSkip())
   EndDo
   DbSelectArea("OP")
   OP->(DbCloseArea())
   TRB->(DbCloseArea())
   oPrint:EndPage()
   oPrint:Preview() // Visualiza impressao grafica antes de imprimir
   MS_FLUSH()
   //**************** Leef - Assis 47385 ********************************
   if MV_PAR17=1
   Alert("XML para Excel gerado na Pasta -> "+cArquivo)
   oFWMsExcel:Activate()
   oFWMsExcel:GetXMLFile(cArquivo)
   oExcel := MsExcel():New()            //Abre uma nova conexão com Excel
   oExcel:WorkBooks:Open(cArquivo)      //Abre uma planilha
   oExcel:SetVisible(.T.)               //Visualiza a planilha
   oExcel:Destroy()                     //Encerra o processo do gerenciador de tarefas
   endif
   //****************** Leef - Assi 47385 - FIM **************
   RestArea(aArea)
Return Nil
///*
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³ Função   ³  CabecOP
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//*/
Static Function CabecOp(nPagOp)  // Função que imprime o cabeçalho
   Local cCabec2 := "C  O  M  P  O  N  E  N  T  E  S"
   Local nBegin
   Local cCode
   oPrint:StartPage() // Inicia uma nova pagina
   oPrint:say (0005 ,0005 ,"ARGUGB.PRW", oFont10 )
   oPrint:say (0005 ,2120 ,PadL("Folha: " + Str(nPagOp,6),40), oFont10 )
   oPrint:say (0055 ,2320 ,PadL("Dt.Ref: " + AllTrim(Dtoc(dDataBase)) + " " + AllTrim(Time()),40), oFont10 )
   oPrint:say (0105 ,1600 ,cTitulo, oFont10n )
   oPrint:say (0105 ,2320 ,PadL("Emissão: " + AllTrim(Dtoc(dDataBase)),40), oFont10 )
   //oPrint:say (0155 ,1320 ,PadL("Controle de cópias: " + AllTrim(Str(SC2->C2_AROPIMP)) + "ª impressão",40) , oFont10)
   If lMv_Logod
      oPrint:SayBitmap(070,005,cLogoD,200,100) //Linha, Coluna, Largura, Altura
   Else
      oPrint:SayBitmap(070,002,cLogo,200,100) //Linha, Coluna, Largura, Altura
   EndIf
   oPrint:say (0180 ,0005 ,cCabec1, oFont10 )
   oPrint:line(0230 ,0002 ,0230 ,3500) //Linha Horizontal
   li := 5
   nLinha += 50
   Li++
   // oPrint:say (nLinha ,0500 ,cCabec2, oFont10 )
   nLinha += 50
   Li++
   oPrint:line(nLinha ,0002 ,nLinha ,3500) //Linha Horizontal
   //******************  Leef - Assis 47385 *****************
   if MV_PAR17=1
   if nPagOP=1
      //******************  Excel - Assis 47385 *****************
      // Aba
      oFWMsExcel:AddworkSheet(cNomeAba)
      //Criando a Tabela
      oFWMsExcel:AddTable(cNomeAba,cNomeTab)
      //Criando Colunas
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"COD_ITEM."   ,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"DESCRICAO."  ,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"QUANTIDADE"  ,2,2)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"UM"          ,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"AR"       ,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"SLD"   ,2,2)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"LOCALIZAÇÃO" ,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"OP APROP."   ,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"SALDO"       ,2,2)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"CODIGO_PAI"  ,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"DESCRI_PAI"  ,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"QUANTI_PAI"  ,2,2)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"UN"    ,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"UGB"      ,1,1)
      oFWMsExcel:AddColumn(cNomeAba,cNomeTab,"SubGrupo"      ,1,1)
   endif
   endif
   //****************** Leef - Assi 47385 - FIM **************
Return Nil
static Function CABECPAI  // Função que imprime O item Pai quando é trocado.
   Local nBegin:=0
   oPrint:say (nLinha ,1980 ,CPAI, iif(len(alltrim(cPAI))>15,oFont08,oFont08))  // 2240
   nLinhaAnt := nLinha
   For nBegin := 1 To Len(Alltrim(DESCHIA)) Step 30
      oPrint:say (nLinha ,(1980+300) ,Substr(DESCHIA,nBegin,30), oFont08 ) // descricao step (33(181119))
      nLinha += 50
   Next nBegin
   li++
   nLinha := nLinhaAnt
   oPrint:say (nLinha ,(1915+300+515),Transform(QTPAI, "@E 9,999" ), oFont08 ) // QUANTIDADE 436
   oPrint:say (nLinha ,(1915+300+436+190) ,UMPAI, oFont08 ) // UNIDADE DE MEDIDA
return
///*
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³ Função   ³  CABECUGB
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//*/
static function CABECUGB  // Função que imprime o Cabeçalho do UGB (Pula Página)
   // Cabeçalho do Printa_ITEM
   // oPrint:line(nLinha ,0002 ,nLinha ,3500)
   Local POS_TRB:= GetArea("TRB")
   Local _OPIni := "99999999999"
   Local _OPFim := "00000000000"
   Local TRBREC := TRB->(Recno())
   TRB->(DbSetOrder(1))
   TRB->(DbGotop())
   While TRB->(!eof())
      if val(TRB->C2_UGBPAI)=val(UGBIni)
         if TRB->(C2_NUM+C2_ITEM+C2_SEQUEN) < _OPIni
            _OPIni := TRB->(C2_NUM+C2_ITEM+C2_SEQUEN)
         endif
         if TRB->(C2_NUM+C2_ITEM+C2_SEQUEN) > _OPFim
            _OPFim := TRB->(C2_NUM+C2_ITEM+C2_SEQUEN)
         endif
      endif
      TRB->(DbSkip())
   enddo
   RestArea(POS_TRB)
   TRB->(DbGoto(TRBREC))
   cCode := trim(_OPIni)
   MSBAR3("CODE128",2,0.5,Trim(cCode),@oPrint,Nil,Nil,Nil,Nil ,1 ,Nil,Nil,Nil,.F.)
   cCode := trim(_OPFim)
   MSBAR3("CODE128",2,19,Trim(cCode),@oPrint,Nil,Nil,Nil,Nil ,1 ,Nil,Nil,Nil,.F.)
   oPrint:say ((nLinha-80) ,760 ,"UGB : " + UGBIni  +  "    -    SubUGB : " + SGBIni, oFont16n)

//--------Leef - Douglas - CH62253---------------

    oPrint:say ((nLinha-120) ,(1915+300+436+100) ,"Qtd C�d.: "+alltrim(STR(nQtcod)), oFont16n)
    oPrint:say ((nLinha-60) ,(1915+300+436+100) ,"Qtd Itens: "+alltrim(STR(nQttd)), oFont16n)

//-----------------------------------------------

   //  cCode := UGBIni
   //  cCode := trim(_OPIni)
   //  MSBAR3("CODE128",2,12,Trim(cCode),@oPrint,Nil,Nil,Nil,Nil ,1 ,Nil,Nil,Nil,.F.)
   oPrint:say (nLinha ,0060 ,"OP. Inicial                                ->                                                                    OP Final  " , oFont10N)
   //  nLinha += 150
   Li += 5
   nLinha += 60
   //oPrint:say (nLinha ,1450 ,"G1", oFont08 )
   //nLinha += 50
   oPrint:say (nLinha ,0007 ,"COD_ITEM.", oFont08 )
   oPrint:say (nLinha ,0500 ,"DESCRICAO.", oFont08 )
   oPrint:say (nLinha ,1180 ,"QUANTIDADE", oFont08 )  // 1250
   oPrint:say (nLinha ,1380 ,"UM", oFont08 )  // 1500
   oPrint:say (nLinha ,1430 ,"AR", oFont08 )  // 1550
   oPrint:say (nLinha ,1500 ,"SLD", oFont08 )  // 1622
   oPrint:say (nLinha ,1560 ,"LOCALIZAÇÃO", oFont08 )
   oPrint:say (nLinha ,1780 ,"OP APROP.", oFont08 )
   // Cabeçalho do CABECPAI
   oPrint:say (nLinha ,1980 ,"CODIGO", oFont08 )  //2240
   oPrint:say (nLinha ,(1980+300) ,"DESCRICAO", oFont08 ) //2540   + 300
   oPrint:say (nLinha ,(1915+300+436) ,"QUANTIDADE", oFont08 ) // 2976 +436
   oPrint:say (nLinha ,(1915+300+436+190) ,"UM", oFont08 ) //3230 ?254
   nLinha += 50
   oPrint:line(nLinha ,0002 ,nLinha ,3500)
   nLinha += 50
return



static Function Printa_ITEM  // Função que imprime o Item.
   oPrint:say (nLinha ,0007 ,alltrim(TRB->C2_PRODUTO)+'('+TRB->D4_TIPO+')' /*+str(li,4) + " " + str(nLINHA,5)*/ , oFont08 )
   oPrint:say (nLinha ,0500 ,TRB->B1_DESC, oFont08 )
   oPrint:say (nLinha ,1200 ,Transform(TRB->D4_QTDEORI, "@E 99,999.99" ), oFont08 ) // QUANTIDADE 1210
   oPrint:say (nLinha ,1380 ,TRB->B1_UM, oFont08 ) // UNIDADE DE MEDIDA  1500
   oPrint:say (nLinha ,1430 ,TRB->B1_LOCPAD, oFont08 ) // ALMOXARIFADO 1550
   //oPrint:say (nLinha ,1430 ,TRB->D4_LOCAL, oFont08 ) // ALMOXARIFADO 1550
   //  oPrint:say (nLinha ,1580 ,Transform(TRB->D4_QUANT, "@E 999.99" ), oFont08 ) // ALMOXARIFADO  //610
   oPrint:say (nLinha ,1440 ,iif(XD4_SALDO>0,Transform(XD4_SALDO,"@E 999.99"),'' ), oFont08 ) // ALMOXARIFADO  //610 1640
   oPrint:say (nLinha ,1560 ,Substr(TRB->NNR_DESCRI,1,12), oFont08 ) // LOCALIZACAO  // 1610
   cCode := TRB->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD)
   oPrint:say (nLinha ,1780,cCode, oFont08 )
   /// aqui o Cod.Barras
   if cCBOP <> cCode
      ColCb:=(((1912+300+436+254)+12)/118)
      //MSBAR3("CODE128",((nLinha/118)-0.1),ColCb    ,Trim(cCode),@oPrint    ,.F.    ,Nil  ,.T.     ,0.029      ,0.25    ,Nil      ,Nil  ,Nil     ,.F. )
      //         1          2                3         4           5           6       7     8        9           10      11        12    13       14
      //         Tipo CB ,Linha(cm)         ,Col(cm)  ,Conteudo   ,ObjPRint   ,calc.Dig, Cor,SeImpHoz,Largura(cm),Alt(cm),LinEmbCod,Fonte,cmode   ,imprime indLArg,IndAlt,
      cCBOP:=cCode
   endif
   nLinha += 70   // estava 50 - Assis 18/10/2019-16:55
   Li++
   //**************** Leef - Assis 47385 ********************************
   if MV_PAR17=1
   oFWMsExcel:AddRow(cNomeAba,cNomeTab,{;
   alltrim(TRB->C2_PRODUTO),;
   TRB->B1_DESC,;
   Transform(TRB->D4_QTDEORI, "@E 99,999.99" ),;
   TRB->B1_UM,;
   TRB->D4_LOCAL,;
   iif(XD4_SALDO>0,Transform(XD4_SALDO,"@E 999.99"),'' ),;
   Substr(TRB->NNR_DESCRI,1,12),;
   cCode,;
   iif(XD4_SALDO>0,Transform(XD4_SALDO,"@E 999.99"),'' ),;
   CPAI,;
   Alltrim(DESCHIA),;
   Transform(QTPAI, "@E 9,999" ),;
   UMPAI,;
   UGBIni,;
   TRB->C2_SUBUGB;
   })
   endif
   //**************** Leef - Assis 47385 FIM ****************************
return
Static Function AccDatOP
   Local aSTRU    := {}   // Arquivo de Trabalho TRB Pedidos de Compra
   Local aCores   :={}
   Local lItemOK  := .F.
   AADD( aSTRU, { "FILIAL"    , "C", 2, 0 })
   AADD( aSTRU, { "C2_NUM"    , TamSX3("C2_NUM"    )[3],TamSX3("C2_NUM"    )[1],TamSX3("C2_NUM"    )[2]})
   AADD( aSTRU, { "C2_ITEM"   , TamSX3("C2_ITEM"   )[3],TamSX3("C2_ITEM"   )[1],TamSX3("C2_ITEM"   )[2]})
   AADD( aSTRU, { "C2_SEQUEN" , TamSX3("C2_SEQUEN" )[3],TamSX3("C2_SEQUEN" )[1],TamSX3("C2_SEQUEN" )[2]})
   AADD( aSTRU, { "C2_DATPRF" , TamSX3("C2_DATPRF" )[3],TamSX3("C2_DATPRF" )[1],TamSX3("C2_DATPRF" )[2]})
   AADD( aSTRU, { "C2_ITEMGRD", TamSX3("C2_ITEMGRD")[3],TamSX3("C2_ITEMGRD")[1],TamSX3("C2_ITEMGRD")[2]})
   AADD( aSTRU, { "C2_UGB"    , TamSX3("C2_UGB"    )[3],TamSX3("C2_UGB"    )[1],TamSX3("C2_UGB"    )[2]})
   AADD( aSTRU, { "C2_PAI"    , TamSX3("C2_PRODUTO")[3],TamSX3("C2_PRODUTO")[1],TamSX3("C2_PRODUTO")[2]})
   AADD( aSTRU, { "C2_UMPAI"  , TamSX3("B1_UM"     )[3],TamSX3("B1_UM"     )[1],TamSX3("B1_UM"     )[2]})
   AADD( aSTRU, { "C2_QTPAI"  , TamSX3("D4_QUANT"  )[3],TamSX3("D4_QUANT"  )[1],TamSX3("D4_QUANT"  )[2]})
   AADD( aSTRU, { "C2_UGBPAI" , TamSX3("C2_UGB"    )[3],TamSX3("C2_UGB"    )[1],TamSX3("C2_UGB"    )[2]})
   AADD( aSTRU, { "C2_SUBUGB" , TamSX3("C2_UGB"    )[3],TamSX3("C2_UGB"    )[1],TamSX3("C2_UGB"    )[2]})
   AADD( aSTRU, { "C2_PRODUTO", TamSX3("C2_PRODUTO")[3],TamSX3("C2_PRODUTO")[1],TamSX3("C2_PRODUTO")[2]})
   AADD( aSTRU, { "C2_ROTEIRO", TamSX3("C2_ROTEIRO")[3],TamSX3("C2_ROTEIRO")[1],TamSX3("C2_ROTEIRO")[2]})
   AADD( aSTRU, { "D4_QUANT"  , TamSX3("D4_QUANT"  )[3],TamSX3("D4_QUANT"  )[1],TamSX3("D4_QUANT"  )[2]})
   AADD( aSTRU, { "D4_QTDEORI", TamSX3("D4_QTDEORI")[3],TamSX3("D4_QTDEORI")[1],TamSX3("D4_QTDEORI")[2]})
   AADD( aSTRU, { "B1_TIPO"   , TamSX3("B1_TIPO"   )[3],TamSX3("B1_TIPO"   )[1],TamSX3("B1_TIPO"   )[2]})
   AADD( aSTRU, { "B1_LOCPAD"   , TamSX3("B1_LOCPAD"   )[3],TamSX3("B1_LOCPAD"   )[1],TamSX3("B1_LOCPAD"   )[2]})
   AADD( aSTRU, { "B1_UM"     , TamSX3("B1_UM"     )[3],TamSX3("B1_UM"     )[1],TamSX3("B1_UM"     )[2]})
   AADD( aSTRU, { "D4_LOCAL"  , TamSX3("D4_LOCAL"  )[3],TamSX3("D4_LOCAL"  )[1],TamSX3("D4_LOCAL"  )[2]})
   AADD( aSTRU, { "D4_TIPO"   , TamSX3("B1_TIPO"   )[3],TamSX3("B1_TIPO"   )[1],TamSX3("B1_TIPO"   )[2]})
   AADD( aSTRU, { "D4_OP"   , TamSX3("D4_OP"   )[3],TamSX3("D4_OP"   )[1],TamSX3("D4_OP"   )[2]})
   AADD( aSTRU, { "NNR_DESCRI", TamSX3("NNR_DESCRI")[3],TamSX3("NNR_DESCRI")[1],TamSX3("NNR_DESCRI")[2]})
   AADD( aSTRU, { "D4_TRT"    , TamSX3("D4_TRT"    )[3],TamSX3("D4_TRT"    )[1],TamSX3("D4_TRT"    )[2]})
   AADD( aSTRU, { "B1_DESCHIA", TamSX3("B1_DESCHIA")[3],TamSX3("B1_DESCHIA")[1],TamSX3("B1_DESCHIA")[2]})   // Descricao Pai
   AADD( aSTRU, { "B1_DESC"   , TamSX3("B1_DESC"   )[3],TamSX3("B1_DESC"   )[1],TamSX3("B1_DESC"   )[2]})  // Descricao Item
   AADD( aSTRU, { "R_E_C_N_O_", "N",9,0})
   cARQ := CRIATRAB(aSTRU,.T.)
   cArq1 := CriaTrab( nil, .f. )
   DBUSEAREA(.T.,,cARQ,"TRB",.F.)
   TRB->(DBCREATEINDEX("TRB_ID" ,"C2_UGB+C2_SUBUGB+C2_NUM+C2_ITEM+C2_SEQUEN",{ || C2_UGB+C2_SUBUGB+C2_NUM+C2_ITEM+C2_SEQUEN}))
   TRB->(dbSetIndex("TRB_ID"))
   TRB->(DbSetOrder(1))
//   Alert("While OP")
//   Alert("MV_PAR14 = " + STR(MV_PAR14))
   DbSelectArea("OP")
   OP->(DbGoTop())
   a_OP:={}
   b_Item:={}
   While OP->(!Eof())
      SB1->(dbSeek(xFilial("SB1")+OP->C2_PRODUTO))
      cDESCHIA :=iif(empty(SB1->B1_DESCHIA),SB1->B1_DESC,SB1->B1_DESCHIA)
      cCODPAI  :=OP->C2_PRODUTO
      cPAIUM   :=SB1->B1_UM
      SC2->( DbGoTo( OP->R_E_C_N_O_ ))
      if OP->C2_UGBPAI< MV_PAR08 .or. OP->C2_UGBPAI> MV_PAR09
         //Alert("Skip no item "+OP->D4_COD+" C2_UGB")
         OP->(DbSkip())
         loop
      endif      
      
	  if OP->C2_SUBUGB< MV_PAR18 .or. OP->C2_SUBUGB > MV_PAR19
         OP->(DbSkip())
         loop
      endif

      nQuant   :=(SC2->C2_QUANT - SC2->C2_QUJE)
      if cCODPAI >= MV_PAR11 .and. cCODPAI <= MV_PAR12
         lItemOK:=.T.
      Endif
      SG1->(DbSetOrder(1))
      if (SG1->(DbSeek(xFilial("SG1")+OP->C2_PRODUTO+OP->D4_COD)))
         _cALMO:=SG1->G1_NIVINV
      else
         _cAlmo:="XX"
      endif
      //  SD3->(DbSetOrder(1))
      //  SD3->(DbGotop())
      //  SD3->(Dbseek(xfilial("SD3")+OP->(D4_OP+C2_PRODUTO)))
      //  Do while (SD3->D3_OP+SD3->D3_COD)=(OP->D4_OP+OP->C2_PRODUTO) .AND. !(SD3->(eof()))
      //     AADD(a_OP,{OP->D4_OP,OP->C2_PRODUTO,OP->D4_LOCAL,SD3->D3_LOCAL})
      //     if SD3->D3_CF="RE2"
      //        _cALMO:=SD3->D3_LOCAL
      //        SD3->(DbGobottom())
      //     endif
      //     SD3->(DbSkip())
      //  enddo
      //alert(OP->B1_LOCPAD)
      if OP->B1_LOCPAD<>'01'
         If OP->B1_LOCPAD<>'02'
            if MV_PAR14=1 
               if  OP->B1_LOCPAD<>'99'
                  // Alert("Skip no item "+OP->D4_COD+" BI_LOCPAD <> 01 e <> 99    1")
                   OP->(DbSkip())
                   Loop
               endif
            else       
                //Alert("Skip no item "+OP->D4_COD+" MV_PAR14 <> 1 e BI_LOCPAD <> 01   2")
               OP->(DbSkip())
               Loop
            endif
         endif
      endif
      //if MV_PAR14<>1   Leef - Douglas - CH64361
        // if _cAlmo='99'
            //Alert("Skip no item "+OP->D4_COD+" MV_PAR14 = n�o   3"+_cAlmo)
          //  OP->(DbSkip())
            //Loop
         //endif
      //endif
      if alltrim(MV_PAR15)<>''
      //Alert("Skip no item "+OP->D4_COD+" MV_PAR15 ")
         if !(OP->D4_TIPO$MV_PAR15)
            OP->(DbSkip())
            loop
         endif
      endif
      if  lItemOK
         NNR->(DbSetOrder(1))
         NNR->(dbSeek(xFilial()+OP->D4_LOCAL))
         SB1->(DbSetOrder(1))
         SB1->(DbSeek(xFilial("SB1")+OP->D4_COD))
         DbSelectArea("TRB")
         RecLock("TRB",.T.)
         TRB->C2_NUM       := OP->C2_NUM
         TRB->C2_ITEM      := OP->C2_ITEM
         TRB->C2_SEQUEN    := OP->C2_SEQUEN
         TRB->C2_DATPRF    := OP->C2_DATPRF
         TRB->C2_ITEMGRD   := OP->C2_ITEMGRD
         TRB->C2_UGB       := OP->C2_UGBPAI
         TRB->C2_PAI       := cCODPAI
         TRB->C2_UMPAI     := cPAIUM
         TRB->C2_QTPAI     := nQuant
         TRB->C2_UGBPAI    := OP->C2_UGBPAI
         TRB->C2_SUBUGB    := OP->C2_SUBUGB
         TRB->B1_DESCHIA   := cDESCHIA
         TRB->C2_PRODUTO   := OP->D4_COD
         TRB->B1_LOCPAD    := OP->B1_LOCPAD
         TRB->D4_QUANT     := OP->D4_QUANT
         TRB->D4_QTDEORI   := OP->D4_QTDEORI
         TRB->D4_QTDEORI   := OP->D4_QTDEORI
         TRB->B1_TIPO      := OP->B1_TIPO
         TRB->D4_TIPO      := OP->D4_TIPO
         TRB->D4_OP        := OP->D4_OP
         TRB->B1_UM        := SB1->B1_UM
         TRB->D4_LOCAL     := _cAlmo
         TRB->NNR_DESCRI   := NNR->NNR_DESCRI
         TRB->B1_DESC      := SB1->B1_DESC
         TRB->R_E_C_N_O_   := OP->R_E_C_N_O_
         ///*
         //
         //TRB->C2_NUM       := replicate('X', len(OP->C2_NUM))
         //TRB->C2_ITEM      := replicate('X', len(OP->C2_ITEM ))
         //TRB->C2_SEQUEN    := replicate('X', len(OP->C2_SEQUEN))
         //TRB->C2_DATPRF    := ctod('27/01/1971')
         //TRB->C2_ITEMGRD   := replicate('X', len(OP->C2_ITEMGRD))
         //TRB->C2_UGB       := replicate('X', len(OP->C2_UGBPAI))
         //TRB->C2_PAI       := replicate('X', len(cCODPAI ))
         //TRB->C2_UMPAI     := replicate('X', len(cPAIUM))
         //TRB->C2_QTPAI     := 9999999.99
         //TRB->C2_UGBPAI    := replicate('X', len(OP->C2_UGBPAI))
         //TRB->B1_DESCHIA   := replicate('X', len(cDESCHIA))
         //TRB->C2_PRODUTO   := replicate('X', len(OP->D4_COD))
         //TRB->B1_LOCPAD    := replicate('X', len(OP->B1_LOCPAD))
         //TRB->D4_QUANT     := 9999999.99
         //TRB->D4_QTDEORI   := 9999999.99
         //TRB->B1_TIPO      := replicate('X', len(OP->B1_TIPO))
         //TRB->D4_TIPO      := replicate('X', len(OP->D4_TIPO))
         //TRB->D4_OP        := replicate('X', len(OP->D4_OP))
         //TRB->B1_UM        := replicate('X', len(SB1->B1_UM))
         //TRB->D4_LOCAL     := replicate('X', len(_cAlmo))
         //TRB->NNR_DESCRI   := replicate('X', len(NNR->NNR_DESCRI))
         //TRB->B1_DESC      := replicate('X', len(SB1->B1_DESC))
         //TRB->R_E_C_N_O_   := OP->R_E_C_N_O_
         //
         //*/
         msunlock()
      else
            //Alert("Skip no item "+OP->D4_COD+" nao entrou litemok MV_PAR15 ")
      endif
      DbSelectArea("OP")
      OP->(DbSkip())
   EndDo
   //memowrite("c:\leef\varinfoUGB.TXT",VarInfo("Achou ",a_OP,,.F.))
   DbSelectArea("OP")
return Nil
///*
//
//SELECT SC2.C2_NUM, SC2.C2_ITEM, SC2.C2_SEQUEN,SC2.C2_DATPRF, SC2.C2_ITEMGRD,SC2.C2_PRODUTO,(SELECT B1_UGB FROM SB1020 WHERE B1_COD=SC2.C2_PRODUTO AND D_E_L_E_T_ = ' ' ) AS C2_UGBPAI,(SELECT B1_TIPO FROM SB1020 WHERE B1_COD=SC2.C2_PRODUTO AND D_E_L_E_T_ = ' ' ) AS C2_TIPOPAI,SD4.D4_COD,SB1.B1_TIPO,SD4.D4_QUANT,SD4.D4_QTDEORI,SB1.B1_UGB
//FROM SC2020 SC2 INNER JOIN SD4020 SD4 ON (SD4.D4_FILIAL+SD4.D4_OP = SC2.C2_FILIAL+SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN+SC2.C2_ITEMGRD)
//INNER JOIN SB1020 SB1 ON SB1.B1_COD=SD4.D4_COD
//WHERE SC2.C2_FILIAL = '010001'
//AND SC2.C2_NUM+SC2.C2_ITEM+SC2.C2_SEQUEN+SC2.C2_ITEMGRD BETWEEN ('01587601001') AND ('01587604135')
//AND SC2.C2_DATPRF BETWEEN ('20170101') AND ('20251231')
//AND SC2.D_E_L_E_T_ = ' '
//ORDER BY C2_UGBPAI,SC2.C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD
//
//
//
//*/
