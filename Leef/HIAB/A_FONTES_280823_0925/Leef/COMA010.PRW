//{IX} ================================================================================
//{IX} 000077 = User Function LFCom010(nOpcAuto,xAutoCab,xAutoItens)
//{IX} 000153 = Static Function MenuDef()
//{IX} 000195 = User Function ComTab(cAlias,nReg,nOpc,lConsulta)
//{IX} 000431 = Static Function C010AfterC(aColsX,lCopia,cAliasAIB)
//{IX} 000473 = Static Function ComGrv(nOpcao,aHeader,aCols)
//{IX} 000636 = User Function ComLok()
//{IX} 000687 = User Function ComTok()
//{IX} 000726 = Static Function ComPk()
//{IX} 000782 = user Function ComRej(cAlias,nReg,nOpc)
//{IX} 000859 = Static Function ComProc()
//{IX} 000979 = Static Function MaRejTabCom(cCodFor,cLoja,cCodTab,cCodPro,nFator,nDecimais)
//{IX} 001046 = Static Function MaTabPrCom(cTabPreco,cProduto,nQtde,cFornece,cLoja,nMoeda,dDataVld,nTxMoeda,nValFrete)
//{IX} 001219 = Static Function MaVldTabCom(cCodFor,cLojaFor,cCodTab,cCondPag,cHelp,dDataVld)
//{IX} 001280 = user Function ComLeg()
//{IX} 001312 = Static Function ComData()
//{IX} 001330 = Static Function ComSxb()
//{IX} 001354 = Static Function ReTMemoAIB()
//{IX} 001370 = static Function logalttab(pPant)   // log de alteração da tabela de preco
//{IX} 001388 = static Function logaltped(pAjOk)   // log de alteração do pedido de comrpa
//{IX} 001410 = User Function SelPeds
//{IX} 001475 = static function executa
//{IX} 001481 = static function executa1
//{IX} 001541 = static function busca
//{IX} 001559 = static function criatmp
//{IX} 001625 = Static Function Disp()  //Funcao executada ao Marcar/Desmarcar um registro.
//{IX} 001636 = Static Function SwMark(pp)
//{IX} 001657 = User Function logAIB
//{IX} 001667 = User Function logsc7
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"                    // LEEF TECNOLOGIA - MACHADO - 01/03/2021 - ch 49508
#INCLUDE 'RWMAKE.CH'                      // FONTE BASEADO NO COMA010.PRW DE 15/08/2018
#INCLUDE "TOTVS.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'TOPCONN.CH'
#DEFINE MAXGETDAD 99999
#DEFINE MAXSAVERESULT 999
#define STR0001 "Pesquisar "
#define STR0002 "Visualizar "
#define STR0003 "Incluir "
#define STR0004 "Alterar "
#define STR0005 "Excluir "
#define STR0006 "Copiar "
#define STR0007 "Reajuste "
#define STR0008 "Legenda"
#define STR0009 "Manutenção Da Tabela De Preços-PERSONALIZADO"
#define STR0010 "Reajuste da tabela de preços"
#define STR0011 "Este procedimento  irá efectuar o reajuste das tabelas de preço conforme os parâmetros "
#define STR0012 "Solicitados."
#define STR0013 "A reajustar"
#define STR0014 "Inactiva"
#define STR0015 "Activa"
#define STR0016 "Atenção"
#define STR0017 "A data de emissão do pedido não se encontra dentro da data de validade desta tabela de preços. Alterar a data de validade da tabela ou escolher outra"
#define STR0018 "Ok"
#define STR0019 "Busca produto na tabela"
#define STR0020 "Pesquisa"
#define STR0021 "Status"
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³ COMA010  ³ Autor ³ Eduardo Riera         ³ Data ³ 30/09/2003 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Rotina de Manutencao da Tabela de Preco                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ COMA010(ExpN1,ExpA1,ExpA2)                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ ExpN1 = opcional - Numero da opcao selecionada               ³±±
//±±³          ³ ExpA1 = opcional - array cabec.p/ uso na rotina autom.       ³±±
//±±³          ³ ExpA1 = opcional - array itens p/ uso na rotina autom.       ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
User Function LFCom010(nOpcAuto,xAutoCab,xAutoItens)
   Local aCores     := {}
   Local aRetPE  := {}
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Define Array contendo as Rotinas a executar do programa      ³
   //³ ----------- Elementos contidos por dimensao ------------     ³
   //³ 1. Nome a aparecer no cabecalho                              ³
   //³ 2. Nome da Rotina associada                                  ³
   //³ 3. Usado pela rotina                        ?                 ³
   //³ 4. Tipo de Transa‡„o a ser efetuada                          ³
   //³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
   //³    2 - Simplesmente Mostra os Campos                         ³
   //³    3 - Inclui registros no Bancos de Dados                   ³
   //³    4 - Altera o registro corrente                            ³
   //³    5 - Remove o registro corrente do Banco de Dados          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   PRIVATE aAutoCab
   PRIVATE aAutoItens
   Private aRotina  := MenuDef()
   Private aibidtbpr:="000000"
   Private ENTER    :=CHR(13)+CHR(10)
   cCadastro := STR0009 //"Manutencao da Tabela de Precos"
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Verifica as cores da MBrowse                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Aadd(aCores,{"Dtos(AIA_DATATE) < Dtos(dDataBase).And. !Empty(Dtos(AIA_DATATE))","DISABLE"}) //inativa
   Aadd(aCores,{"(Dtos(AIA_DATATE) >= Dtos(dDataBase) .Or. Empty(Dtos(AIA_DATATE)))","ENABLE"})    //Ativa
   // Validacao para impedir acesso de usuarios que nao possuam acesso a "Tabela de preços" no Configurador
   If !versenha(32) // 32 - "Acesso a Tabela de Preços"
      Help(" ",1,"SEMPERM")
      Return
   Endif
   //Ponto de entrada para manipular as cores
   If ExistBlock("CM010COR")
      aRetPE:= ExecBlock("CM010COR",.F.,.F.,{aCores})
      If ( ValType(aRetPE) == "A" .And. Len(aRetPE) > 0 )
         aCores := aClone(aRetPE)
      EndIf
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Endereca para a funcao MBrowse                                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("AIA")
   dbSetOrder(1)
   DbSeek(xFilial("AIA"))
   If xAutoCab <> Nil
      aAutoCab   := xAutoCab
      aAutoItens := xAutoItens
      DEFAULT nOpcAuto := 3
      MBrowseAuto(nOpcAuto,Aclone(aAutoCab),"AIA")
   Else
      mBrowse(06,01,22,75,"AIA",,,,,,aCores,,,,,,.F.,.F.)
   EndIF
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Restaura a Integridade da Rotina                                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("AIA")
   dbSetOrder(1)
   dbClearFilter()
Return(Nil)
///*/
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ MenuDef  ³ Autor ³ Fernando Amorim       ³ Data ³ 09.02.07 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Definição do aRotina (Menu funcional)                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ MenuDef()                                                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ COMA010                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function MenuDef()
   Local aCM010MNU := {}
   Local aRotina := { { STR0001 ,"AxPesqui"  ,0,1,0,.F.},; //"Pesquisar"
   { STR0002 ,"u_ComTab" ,0,2,,.T.},;  //"Visualizar"
   { STR0003 ,"u_ComTab" ,0,3,,.T.},;  //"Incluir"
   { STR0004 ,"u_ComTab" ,0,4,,.T.},;  //"Alterar"
   { STR0005 ,"u_ComTab" ,0,5,,.T.},;  //"Excluir"
   { STR0006 ,"u_ComTab" ,0,3,,.T.},;  //"Copiar"
   { STR0007 ,"u_ComRej" ,0,5,,.T.},;  //"Reajuste"
   { STR0008 ,"u_ComLeg" ,0,2,,.T.} }  //"Legenda"
   If ExistBlock("CM010MNU")
      If ValType( aCM010MNU:= ExecBlock("CM010MNU",.F.,.F.,{aRotina}) ) == "A"
         aRotina  := aClone(aCM010MNU)
      EndIf
   EndIf
Return(aRotina)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³ComTab ³ Autor ³ Eduardo Riera         ³ Data ³ 30/09/2003 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Rotina de Manutencao da Tabela de Preco                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ComTab()                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ExpC1: Alias do Arquivo                                       ³±±
//±±³          ³ExpN1: Numero do Registro                                     ³±±
//±±³          ³ExpN2: Opcao do aRotina                                       ³±±
//±±³          ³ExpL1: Comanda visualiz.:se por outra rotina atraves do produto±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Materiais                                                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³              ³        ³      ³                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
User Function ComTab(cAlias,nReg,nOpc,lConsulta)
   Local aPosObj   := {}
   Local aObjects  := {}
   Local aSize     := {}
   Local aInfo     := {}
   Local aButtons  := { {"PESQUISA",{|| GdSeek(oGetDad,OemtoAnsi(STR0019),,,.T.) }, OemtoAnsi(STR0019), OemtoAnsi(STR0020) } } //"Busca Produto"
   Local aStruAIB  := {}
   Local nStyle    := 0
   Local nX        := 0
   Local nOpcA     := 0
   Local nCntFor   := 0
   Local nSaveSx8  := GetSx8Len()
   Local cCadastro := STR0009 //"Manutencao da Tabela de Precos"
   Local cQuery    := ""
   Local cQuery1   := ""
   Local cSeek     := ""
   Local cWhile    := ""
   Local cAliasAIB := "AIB"
   Local lCopia    := nOpc==6
   Local lAltera   := nOpc==4              // Somente a Alteracao pode ser feita atraves do F12 por produto
   Local lContinua := .T.
   Local lQuery    := .F.
   Local oDlg
   Local oGetD
   Local aUsButtons:={}
   Local lValMemo := .F.
   //---------------------------------------
   local userlg  := retcodusr()
   LOCAL lPode   := .t.
   local y1alt   := ""
   Private lPode := .T.  // se pode fazer alteracoes - machado - chamado 49508 - 02/02/21
   //---------------------------------------
   Private aTELA[0][0]
   Private aGETS[0]
   Private oGetDad
   Private aHeader := {}
   Private aCols   := {}
   DEFAULT nOpc      := 2
   DEFAULT INCLUI    := .F.
   DEFAULT ALTERA    := .F.
   DEFAULT lConsulta := .F.
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Se outro programa estiver consultando a tabela de precos a visualizacao podera ser feita atraves do produto³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ValType(lConsulta) == "L"
      If lConsulta
         If !lAltera
            lAltera := .T.
         EndIf
      EndIf
   EndIf
   //-------------------------------------
   dbselectarea("SY1")
   if SY1->(fieldpos("Y1_ALT"))>0
      y1alt:=posicione("SY1",3,xFilial("SY1")+userlg, "Y1_ALT")
      lPode:=(y1alt=='1')
   ENDIF
   dbselectarea('AIA')
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Verifica a Operacao                                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Do Case
      Case INCLUI .Or. lCopia
         nStyle := GD_INSERT+GD_UPDATE+GD_DELETE
      Case ALTERA
         nStyle := GD_INSERT+GD_UPDATE+GD_DELETE
         OtherWise
         nStyle := 0
   EndCase
   if !lPode
      nStyle :=0
      nOpc   :=2
      lCopia :=.F.
      lAltera:=.F.
      lInclui:=.F.
   endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Verifica se a tabela AIA esta Eof() quando chamada pela consulta SXB    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   lContinua := If( nOpc == 2 .And. AIA->(Eof()), .F. , .T.)
   If lContinua
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Inicializa as variaveis da Enchoice                                     ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If INCLUI .Or. lCopia
         RegToMemory( "AIA", .T., .F. )
      EndIf
      If !INCLUI .Or. lCopia
         If lCopia .Or. nOpc == 2 .Or. SoftLock("AIA")
            If !lCopia
               RegToMemory( "AIA", .F., .F. )
            EndIf
            dbSelectArea("AIB")
            dbSetOrder(1)
            lValMemo := ReTMemoAIB()
            If !lValMemo
               aStruAIB := AIB->(dbStruct())
               cAliasAIB := "AIB"
               lQuery    := .T.
               cQuery := "SELECT AIB.*,SB1.B1_DESC FROM "
               cQuery += RetSqlName("AIB")+ " AIB ,"+RetSqlName("SB1")+" SB1 "
               cQuery += "WHERE "
               cQuery += "AIB.AIB_FILIAL = '"+xFilial("AIB")+"' AND "
               cQuery += "AIB.AIB_CODFOR = '"+AIA->AIA_CODFOR+"' AND "
               cQuery += "AIB.AIB_LOJFOR = '"+AIA->AIA_LOJFOR+"' AND "
               cQuery += "AIB.AIB_CODTAB = '"+AIA->AIA_CODTAB+"' AND "
               cQuery += "AIB.D_E_L_E_T_ = ' ' AND "
               cQuery += "SB1.B1_FILIAL  = '"+xFilial("SB1")+"' AND "
               cQuery += "SB1.B1_COD     = AIB.AIB_CODPRO AND "
               cQuery += "SB1.D_E_L_E_T_ <> '*' "
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Ponto de Entrada: CM010FIL - Aplicado somente a ambiente TOP ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If ExistBlock("CM010FIL")
                  cQuery1 := ExecBlock("CM010FIL",.F.,.F.,{nOpc})
                  If ValType(cQuery1) == "C"
                     cQuery += cQuery1
                  EndIf
               EndIf
               //cQuery += " ORDER BY "+SqlOrder(AIB->(IndexKey()))
               cQuery += " ORDER BY AIB.AIB_CODPRO ASC"  // machado 03/03/21
               cQuery := ChangeQuery(cQuery)
               AIB->(dbCloseArea())
            Else
               cWhile:="AIB_FILIAL+AIB_CODFOR+AIB_LOJFOR+AIB_CODTAB"
               cSeek:= (xFilial("AIB")+(AIA->(AIA_CODFOR+AIA_LOJFOR+AIA->AIA_CODTAB)))
            EndIf
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Monta aHeader e aCols utilizando a funcao FillGetDados.      ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If !INCLUI .Or. lCopia
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               FillGetDados(nOpc,"AIB",2,cSeek,{|| &cWhile },,,,,cQuery,,,aHeader,aCols, {|aColsX| C010AfterC(aColsX,lCopia,cAliasAIB)} ,,,"AIB")
               If lQuery
                  dbSelectArea(cAliasAIB)
                  dbCloseArea()
                  ChkFile("AIB",.F.)
                  dbSelectArea("AIA")
               EndIf
            EndIf
         Else
            lContinua := .F.
         EndIf
      Else
         If Empty(aCols)
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Sintaxe da FillGetDados(nOpcX,Alias,nOrdem,cSeek,bSeekWhile,uSeekFor,aNoFields,aYesFields,lOnlyYes,cQuery,bMontCols,lEmpty,aHeaderAux,aColsAux,bAfterCols,bBeforeCols,bAfterHeader,cAliasQry |
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            FillGetDados(nOpc,"AIB",2,,,,,,,,,.T.,aHeader,aCols,,,)
            aCols[1][aScan(aHeader,{|x| Trim(x[2])=="AIB_ITEM"})] := StrZero(1,Len(AIB->AIB_ITEM))
         EndIf
      EndIf
   Else
      If nOpc == 2
         Help(" ",1,"REGNOIS")
      EndIf
   EndIf
   If lContinua
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Avalia botoes do usuario                                     ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If ExistBlock( "CM010BUT" )
         If ValType( aUsButtons := ExecBlock( "CM010BUT", .F., .F. ) ) == "A"
            AEval( aUsButtons, { |x| AAdd( aButtons, x ) } )
         EndIf
      EndIf
      dbSelectArea("AIA")
      AIB->(dbGoto(0))
      If Type("aAutoCab")=="U" .Or. aAutoCab == Nil .Or. IsInCallStack("CONPAD1")
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Faz o calculo automatico de dimensoes de objetos     ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         aSize := MsAdvSize()
         AAdd( aObjects, { 100, 100, .T., .T. } )
         AAdd( aObjects, { 200, 200, .T., .T. } )
         aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
         aPosObj  := MsObjSize( aInfo, aObjects,.T.)
         DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 To aSize[6],aSize[5] of oMainWnd PIXEL
         EnChoice( "AIA", nReg, nOpc,,,,,aPosObj[1], , 3, , , , , ,.F. )
         oGetD := MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nStyle,"u_ComLOk","u_ComTok","+AIB_ITEM",/*acpos*/,/*freeze*/,MAXGETDAD,/*fieldok*/,/*superdel*/,/*delok*/,oDlg,@aHeader,@aCols)
         oGetDad := oGetD
         ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||aCols:=oGetD:Acols,nOpcA := 1,If(oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpcA := 0,oDlg:End()),nOpcA := 0)},{||oDlg:End()},,aButtons )
      Else
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ validando dados pela rotina automatica                       ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If EnchAuto(cAlias,aAutoCab,{|| Obrigatorio(aGets,aTela)}) .and. MsGetDAuto(aAutoItens,"u_ComLOk",{||  .T. },aAutoCab,aRotina[nOpc][4])
            nOpcA := 1
         EndIf
      EndIf
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Rotina de Gravacao da Tabela de preco                         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If nOpcA == 1 .And. nOpc <> 2
         ComGrv(nOpc-2,aHeader,aCols)
         While (GetSx8Len() > nSaveSx8 )
            ConfirmSx8()
         EndDo
         EvalTrigger()
      Else
         If nOpc <> 2
            While (GetSx8Len() > nSaveSx8 )
               RollBackSx8()
            EndDo
         EndIf
      EndIf
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Restaura a entrada da Rotina                                  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   MsUnLockAll()
   FreeUsedCode()
Return(nOpcA)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³C010AfterC ³ Autor ³Alexandre Inacio Lemes³Data  ³28/12/2006³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³A funcao trata a excecao na montagem do aCols pela FillGetDa³±±
//±±³          ³dos tratando os campos que deverao ser alterados.           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ExpA1: aCols de Referencia para uso da funcao.              ³±±
//±±³          ³ExpA2: Array contendo as referencias de Impostos da Tabela  ³±±
//±±³          ³ExpL1: Logica indicando a opcao de Alteracao                ³±±
//±±³          ³ExpL2: Logica indicando a opcao de Exclusao                 ³±±
//±±³          ³ExpL3: Logica indicando a opcao de Copia                    ³±±
//±±³          ³ExpL4: Logica condicional para continuar o processo.        ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ExpL1: lContinua .T. ou .F.                               ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function C010AfterC(aColsX,lCopia,cAliasAIB)
   Local nPosRecno := aScan(aHeader,{|x| Trim(x[2]) == "AIB_REC_WT"})
   Local nPosDescr := aScan(aHeader,{|x| Trim(x[2]) == "AIB_DESCRI"})
   Local nPosB1Desc := aScan((cAliasAIB)->(DbStruct()),{|x| Trim(x[1]) == "B1_DESC"})
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Opcao copia nao deve carregar o Recno() da tabela para o aCols ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lCopia
      aColsX[Len(aColsX)][nPosRecno] := 0
      If nPosB1Desc >0
         aColsX[Len(aColsX)][nPosDescr] := (cAliasAIB)->B1_DESC
      EndIf
   EndIf
Return .T.
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³ComGrv ³ Autor ³ Eduardo Riera         ³ Data ³ 30/09/2003 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Rotina de Gravacao da Tabela de Preco                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ComGrv                                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ExpN1: Opcao da Gravacao sendo:                               ³±±
//±±³          ³       [1] Inclusao                                           ³±±
//±±³          ³       [2] Alteracao                                          ³±±
//±±³          ³       [3] Exclusao                                           ³±±
//±±³          ³ExpA1: aHeader                                                ³±±
//±±³          ³ExpA2: aCols                                                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Materiais                                                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³              ³        ³      ³                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function ComGrv(nOpcao,aHeader,aCols)
   Local lGravou   := .F.
   Local lTravou   := .T.
   Local nX        := 0
   Local nY        := 0
   Local nCntfor   := 0
   Local nPosRecNo := Len(aHeader)
   Local bCampo  := {|nCPO| Field(nCPO) }
   Local cItem     := Repl("0",Len(AIB->AIB_ITEM))
   Local nCol      := 0
   Local nPosVal   := aScan(aHeader,{|x| x[02] == "AIB_PRCCOM"})
   Local nPosIdTb  := aScan(aHeader,{|x| x[02] == "AIB_IDTBPR"})
   Local lAlterado :=.f.
   Local precoantes:=0
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Ordena o aCols pela ordem de itens³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aSort(aCols,,,{|x,y|x[1] <= y[1]})
   Do Case
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Atualizacao por Tabela                                       ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Case nOpcao <> 3
         dbSelectArea("AIB")
         dbSetOrder(1)
         For nX := 1 To Len(aCols)
            Begin Transaction
               If nX == 1
                  dbSelectArea("AIA")
                  dbSetOrder(1)
                  If DbSeek(xFilial("AIA")+M->AIA_CODFOR+M->AIA_LOJFOR+M->AIA_CODTAB)
                     RecLock("AIA",.F.)
                  Else
                     RecLock("AIA",.T.)
                  EndIf
                  For nCntFor := 1 TO FCount()
                     FieldPut(nCntFor,M->&(EVAL(bCampo,nCntFor)))
                  Next nCntFor
                  AIA->AIA_FILIAL := xFilial("AIA")
                  MsUnLock()
               EndIf
               lTravou := .F.
               nCol := ASCAN(aHeader, {|x| Alltrim(x[2]) == "AIB_ITEM" })
               dbSelectArea("AIB")
               dbSetOrder(1)
               If DbSeek(xFilial("AIB")+M->AIA_CODFOR+M->AIA_LOJFOR+M->AIA_CODTAB+aCols[nX][nCol])
                  RecLock("AIB",.F.)
                  lTravou := .T.
                  cItem := aCols[nX][nCol]
               Else
                  cItem := Soma1(cItem,Len(AIB->AIB_ITEM))
                  If DbSeek(xFilial("AIB")+M->AIA_CODFOR+M->AIA_LOJFOR+M->AIA_CODTAB+cItem)
                     RecLock("AIB",.F.)
                     lTravou := .T.
                  EndIf
               EndIf
               If !aCols[nX,Len(aCols[nX])]
                  If !lTravou
                     RecLock("AIB",.T.)
                  EndIf
                  precoantes:=aib->AIB_PRCCOM
                  X:=aCols[nX][nPosIdTb]
                  lAlterado :=((aCols[nX][nPosVal]<>aib->AIB_PRCCOM) .or. (aCols[nX][nPosIdTb]=='******'))
                  if lAlterado
                     AIBIDTBPR:=GETSXENUM("AIB", "AIB_IDTBPR")
                     ConfirmSx8()
                  Endif
                  For nY := 1 to Len(aHeader)
                     If aHeader[nY][10] <> "V"
                        AIB->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
                     EndIf
                  Next nY
                  AIB->AIB_FILIAL := xFilial("AIB")
                  AIB->AIB_CODFOR := AIA->AIA_CODFOR
                  AIB->AIB_LOJFOR := AIA->AIA_LOJFOR
                  AIB->AIB_CODTAB := AIA->AIA_CODTAB
                  AIB->AIB_ITEM   := cItem
                  AIB->AIB_INDLOT := StrZero(AIB->AIB_QTDLOT,18,2)
                  if lAlterado
                     AIB->AIB_IDTBPR := AIBIDTBPR     // MACHADO 01/03/21
                     AIB->AIB_DATVIG := dDataBase
                  Endif
                  MsUnLock()
                  IF lAlterado
                     logalttab(precoantes)
                  endif
                  lGravou := .T.
               Else
                  If lTravou
                     RecLock("AIB")
                     AIB->(dbDelete())
                  EndIf
               EndIf
               MsUnLock()
            End Transaction
         Next nX
         If lGravou
            u_SelPeds()
         else
            dbSelectArea("AIA")
            dbSetOrder(1)
            If DbSeek(xFilial("AIA")+M->AIA_CODFOR+M->AIA_LOJFOR+M->AIA_CODTAB)
               RecLock("AIA")
               dbDelete()
               MsUnLock()
            EndIf
         EndIf
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Exclusao por Tabela                                          ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Case  nOpcao == 3
         Begin Transaction
            dbSelectArea("AIB")
            dbSetOrder(1)
            DbSeek(xFilial("AIB")+M->AIA_CODFOR+M->AIA_LOJFOR+M->AIA_CODTAB)
            While ( !Eof() .And. xFilial("AIB") == AIB->AIB_FILIAL .And.;
               M->AIA_CODFOR == AIB->AIB_CODFOR .And.;
               M->AIA_LOJFOR == AIB->AIB_LOJFOR .And.;
               M->AIA_CODTAB == AIB->AIB_CODTAB )
               RecLock("AIB")
               dbDelete()
               MsUnLock()
               dbSelectArea("AIB")
               dbSkip()
            EndDo
            AIB->(FkCommit())
            dbSelectArea("AIA")
            dbSetOrder(1)
            If DbSeek(xFilial("AIA")+M->AIA_CODFOR+M->AIA_LOJFOR+M->AIA_CODTAB)
               RecLock("AIA",.F.)
               dbDelete()
               MsUnLock()
            EndIf
         End Transaction
   EndCase
   If ExistBlock("MT010GRV")
      ExecBlock("MT010GRV",.F.,.F.,{nOpcao,aHeader,aCols})
   EndIf
Return(lGravou)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³ComLOk ³ Autor ³ Eduardo Riera         ³ Data ³ 30/09/2003 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Rotina de Validacao da linha Ok                               ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ComLok())                                                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³Nenhum                                                        ³±±
//±±³          ³                                                              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Materiais                                                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³              ³        ³      ³                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
User Function ComLok()
   Local aArea     := GetArea()
   Local lRetorno  := .T.
   Local nPosProd  := aScan(aHeader,{|x| AllTrim(x[2])=="AIB_CODPRO"})
   Local nPosFaixa := aScan(aHeader,{|x| AllTrim(x[2])=="AIB_QTDLOT"})
   Local nPosDtVig := aScan(aHeader,{|x| AllTrim(x[2])=="AIB_DATVIG"})
   Local nUsado    := Len(aHeader)
   Local nX        := 0
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Verifica os campos obrigatorios                                         ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If CheckCols(n,aCols)
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Verifica se nao ha valores duplicados                                   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If lRetorno .And. !aCols[n][nUsado+1]
         For nX := 1 To Len(aCols)
            If nX <> N .And. !aCols[nX][nUsado+1]
               If ( nPosProd == 0 .Or. aCols[nX][nPosProd] == aCols[N][nPosProd]) .And.;
                  aCols[nX][nPosFaixa] == aCols[N][nPosFaixa] .And.;
                  Iif(nPosDtVig<>0,aCols[nX][nPosDtVig] == aCols[N][nPosDtVig],.F.)
                  lRetorno := .F.
                  Help(" ",1,"JAGRAVADO")
               EndIf
            EndIf
         Next nX
         If (Empty(aCols[n,nPosProd]) .Or. Empty(aCols[n,nPosFaixa])) .Or. Empty(aCols[n,nPosDtVig])
            Help(" ",1,"OBRIGAT")
            lRetorno := .F.
         EndIf
      EndIF
   EndIf
   If lRetorno .And. (ExistBlock("CM010LOK"))
      lRetorno := ExecBlock("CM010LOK",.F.,.F.,{lRetorno})
      If ValType(lRetorno) <> "L"
         lRetorno := .T.
      EndIf
   EndIf
   RestArea(aArea)
Return(lRetorno)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ComTok  ³ Autor ³Alexandre Lemes       ³ Data ³15/07/2005³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Rotina de Validacao da Tudok                                ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
User Function ComTok()
   Local aArea     := GetArea()
   Local lRetorno  := .T.
   If !Empty( M->AIA_DATDE ) .And. !Empty( M->AIA_DATATE ) .And. ( M->AIA_DATDE > M->AIA_DATATE )
      Help(" ",1,"DATA2INVAL")
      lRetorno := .F.
   Endif
   If lRetorno .And. (ExistBlock("CM010TOK"))
      lRetorno := ExecBlock("CM010TOK",.F.,.F.,{lRetorno})
      If ValType(lRetorno) <> "L"
         lRetorno := .T.
      EndIf
   EndIf
   RestArea(aArea)
Return(lRetorno)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³ComPk  ³ Autor ³ Eduardo Riera         ³ Data ³ 03/10/2003 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Rotina de Validacao da chave primaria                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ComPK()                                                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³Nenhum                                                        ³±±
//±±³          ³                                                              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Materiais                                                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³              ³        ³      ³                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function ComPk()
   Local aArea    := GetArea()
   Local lRetorno := .T.
   Local cReadVar := ReadVar()
   Local cChave   := ""
   Local cConteudo:= &(ReadVar())
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Trava a chave informada para não ser utilizada por outro usuario        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If !Empty(cConteudo) .And. !Empty(M->AIA_CODFOR) .And. !Empty(M->AIA_LOJFOR) .And. !Empty(M->AIA_CODTAB)
      Leave1Code( "AIA"+xFilial("AIA")+M->AIA_CODFOR+M->AIA_LOJFOR+M->AIA_CODTAB )
      Do Case
         Case "AIA_CODFOR"$cReadVar
            cChave += cConteudo+M->AIA_LOJFOR+M->AIA_CODTAB
         Case "AIA_LOJFOR"$cReadVar
            cChave += M->AIA_CODFOR+cConteudo+M->AIA_CODTAB
         Case "AIA_CODTAB"$cReadVar
            cChave += M->AIA_CODFOR+M->AIA_LOJFOR+cConteudo
      EndCase
      If !MayIUseCode("AIA"+xFilial("AIA")+cChave)
         Help(" ",1,"JAGRAVADO")
         lRetorno := .F.
      EndIf
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Verifica se a chave esta duplicada                                      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      dbSelectArea("AIA")
      dbSetOrder(1)
      If DbSeek(xFilial("AIA")+cChave)
         Help(" ",1,"JAGRAVADO")
         lRetorno := .F.
      EndIf
   EndIf
   RestArea(aArea)
Return(lRetorno)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ComRej  ³ Autor ³Eduardo Riera          ³ Data ³02.10.03 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Reajuste das tabelas de precos                              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ Nenhum                                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ExpC1: Alias do Arquivo                                     ³±±
//±±³          ³ExpN1: Numero do Registro                                   ³±±
//±±³          ³ExpN2: Opcao do aRotina                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³               ³                                            ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
user Function ComRej(cAlias,nReg,nOpc)
   Local aArea := GetArea()
   Local nOpcA := 0
   Local lRet  := .T.
   //---------------------------------------
   local userlg  := retcodusr()
   LOCAL lPode   := .t.
   local y1alt   := ""
   Private lPode := .T.  // se pode fazer alteracoes - machado - chamado 49508 - 02/02/21
   //---------------------------------------
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Ponto de Entrada para execução do Reajuste da Tabela de Preços ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //-------------------------------------
   dbselectarea("SY1")
   if SY1->(fieldpos("Y1_ALT"))>0
      y1alt:=posicione("SY1",3,xFilial("SY1")+userlg, "Y1_ALT")
      lPode:=(y1alt=='1')
   ENDIF
   dbselectarea('AIA')
   if !lPode
      return
   endif
   //-------------------------------------
   If ExistBlock("CM010RJS")
      lRet := Execblock("CM010RJS",.F.,.F.)
      If ValType(lRet) <> "L"
         lRet := .T.
      EndIf
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Define variaveis de parametrizacao de lancamentos    ³
   //³                                                      ³
   //³ MV_PAR01 Produto inicial?                            ³
   //³ MV_PAR02 Produto final  ?                            ³
   //³ MV_PAR03 Grupo inicial  ?                            ³
   //³ MV_PAR04 Grupo final    ?                            ³
   //³ MV_PAR05 Tipo inicial   ?                            ³
   //³ MV_PAR06 Tipo final     ?                            ³
   //³ MV_PAR07 Tabela inicial ?                            ³
   //³ MV_PAR08 Tabela final   ?                            ³
   //³ MV_PAR09 Fornecedor     ?                            ³
   //³ MV_PAR10 Loja           ?                            ³
   //³ MV_PAR11 Fator          ?                            ³
   //³ MV_PAR12 Numero decimais?                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lRet
      Pergunte("COM010",.F.)
FormBatch(STR0010,{STR0011,STR0012},; //"Reajuste da Tabela de precos"###"Esta rotina efetuara o reajuste das tabelas de preco, conforme os parametros "###"solicitados."
      {{5,.T.,{|o| Pergunte("COM010",.T.) }},;
      {1,.T.,{|o| nOpcA:=1,o:oWnd:End()}  },;
      {2,.T.,{|o| o:oWnd:End() }}})
      If ( nOpcA == 1 )
         Processa({|| ComProc()})
      EndIf
   EndIf
   RestArea(aArea)
Return(.F.)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ComProc ³ Autor ³Eduardo Riera          ³ Data ³03.05.02 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Processamento da tabela de preco                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ Nenhum                                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³Nenhum                                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³               ³                                            ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function ComProc()
   Local aArea     := GetArea()
   Local cQuery    := ""
   Local cArqInd   := ""
   Local cCursor   := "AIB"
   Local cUltProc  := ""
   Local lQuery    := .F.
   Local lContinua := .F.
   Local nIndex    := 0
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Define variaveis de parametrizacao de lancamentos    ³
   //³                                                      ³
   //³ MV_PAR01 Produto inicial?                            ³
   //³ MV_PAR02 Produto final  ?                            ³
   //³ MV_PAR03 Grupo inicial  ?                            ³
   //³ MV_PAR04 Grupo final    ?                            ³
   //³ MV_PAR05 Tipo inicial   ?                            ³
   //³ MV_PAR06 Tipo final     ?                            ³
   //³ MV_PAR07 Tabela inicial ?                            ³
   //³ MV_PAR08 Tabela final   ?                            ³
   //³ MV_PAR09 Fornecedor     ?                            ³
   //³ MV_PAR10 Loja           ?                            ³
   //³ MV_PAR11 Fator          ?                            ³
   //³ MV_PAR12 Numero decimais?                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Processa a atualizacao da tabela de preco             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("AIB")
   dbSetOrder(1)
   cCursor:= "ComRej"
   lQuery := .T.
   cQuery := "SELECT * "
   cQuery += "FROM "+RetSqlName("AIB")+" AIB,"
   cQuery += RetSqlName("SB1")+" SB1 "
   cQuery += "WHERE AIB.AIB_FILIAL='"+xFilial("AIB")+"' AND "
   cQuery += "AIB.AIB_CODPRO>='"+MV_PAR01+"' AND "
   cQuery += "AIB.AIB_CODPRO<='"+MV_PAR02+"' AND "
   cQuery += "AIB.AIB_CODTAB>='"+MV_PAR07+"' AND "
   cQuery += "AIB.AIB_CODTAB<='"+MV_PAR08+"' AND "
   cQuery += "AIB.AIB_CODFOR='"+MV_PAR09+"' AND "
   cQuery += "AIB.AIB_LOJFOR='"+MV_PAR10+"' AND "
   cQuery += "AIB.D_E_L_E_T_=' ' AND "
   cQuery += "SB1.B1_COD=AIB.AIB_CODPRO AND "
   cQuery += "SB1.B1_FILIAL='"+xFilial("SB1")+"' AND "
   cQuery += "SB1.B1_GRUPO>='"+MV_PAR03+"' AND "
   cQuery += "SB1.B1_GRUPO<='"+MV_PAR04+"' AND "
   cQuery += "SB1.B1_TIPO>='"+MV_PAR05+"' AND "
   cQuery += "SB1.B1_TIPO<='"+MV_PAR06+"' AND "
   cQuery += "SB1.D_E_L_E_T_=' ' "
   //  cQuery += "ORDER BY "+SqlOrder(AIB->(IndexKey()))
   cQuery += "ORDER BY AIB.AIB_FILIAL,AIB.AIB_CODFOR,AIB.AIB_LOJFOR,AIB.AIB_CODTAB"
   cQuery := ChangeQuery(cQuery)
   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cCursor,.T.,.T.)
   ProcRegua(AIB->(LastRec()))
   dbSelectArea(cCursor)
   While ( !Eof() )
      lContinua := .F.
      If !lQuery
         dbSelectArea("SB1")
         dbSetOrder(1)
         If DbSeek(xFilial("SB1")+(cCursor)->AIB_CODPRO)
            If  SB1->B1_GRUPO >= MV_PAR03 .And. ;
               SB1->B1_GRUPO <= MV_PAR04 .And. ;
               SB1->B1_TIPO >= MV_PAR05 .And. ;
               SB1->B1_TIPO <= MV_PAR06
               lContinua := .T.
            EndIf
         EndIf
      Else
         lContinua := .T.
      EndIf
      If lContinua
         If (cCursor)->AIB_CODFOR+(cCursor)->AIB_LOJFOR+(cCursor)->AIB_CODTAB+(cCursor)->AIB_CODPRO==cUltProc
            lContinua := .F.
         EndIf
      EndIf
      If lContinua
         MaRejTabCom((cCursor)->AIB_CODFOR,(cCursor)->AIB_LOJFOR,(cCursor)->AIB_CODTAB,(cCursor)->AIB_CODPRO,MV_PAR11,MV_PAR12)
      EndIf
      cUltProc := (cCursor)->AIB_CODFOR+(cCursor)->AIB_LOJFOR+(cCursor)->AIB_CODTAB+(cCursor)->AIB_CODPRO
      dbSelectArea(cCursor)
      dbSkip()
      IncProc(STR0013+" : "+cUltProc) //"Reajustando"
   EndDo
   If lQuery
      dbSelectarea(cCursor)
      dbCloseArea()
      dbSelectArea("AIB")
   Else
      dbSelectArea("AIB")
      RetIndex("AIB")
      Ferase(cArqInd+OrdBagExt())
   EndIf
   RestArea(aArea)
Return(.T.)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³MaRejTabCom³ Autor ³ Eduardo Riera         ³ Data ³03.10.03 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Rotina de reajuste da tabela de preco                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ExpN1: Numerico (Preco de Compra)                           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ExpC1: Fornecedor                                           ³±±
//±±³          ³ExpC2: Loja                                                 ³±±
//±±³          ³ExpC3: Tabela de Preco                                      ³±±
//±±³          ³ExpC4: Codigo do Produto                                    ³±±
//±±³          ³ExpN1: Fator                                                ³±±
//±±³          ³ExpN2: Decimais a serem consideradas                        ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³               ³                                            ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function MaRejTabCom(cCodFor,cLoja,cCodTab,cCodPro,nFator,nDecimais)
   Local aArea    := GetArea()
   Local aAreaAIA := AIA->(GetArea())
   Local aAreaAIB := AIB->(GetArea())
   Local nBase    := 0
   Local lCM010REJ:= ExistBlock("CM010REJ")
   Local precoantes:=0
   DEFAULT nDecimais := TamSx3("AIB_PRCVEN")[2]
   dbSelectArea("AIB")
   dbSetOrder(2)
   If DbSeek(xFilial("AIB")+cCodFor+cLoja+cCodTab+cCodPro)
      While !Eof() .And. AIB->AIB_FILIAL == xFilial("AIB") .And.;
         AIB->AIB_CODFOR == cCodFor .And.;
         AIB->AIB_LOJFOR == cLoja .And.;
         AIB->AIB_CODTAB == cCodTab .And.;
         AIB->AIB_CODPRO == cCodPro
         Begin Transaction
            AIBIDTBPR:=GETSXENUM("AIB", "AIB_IDTBPR")   // machado 01/03/21
            ConfirmSx8()
            RecLock("AIB")
            nBase   := AIB->AIB_PRCCOM
            precoantes:=If(nFator > 0, NoRound(nBase * nFator,nDecimais), nBase )
            AIB->AIB_PRCCOM := precoantes
            AIB->AIB_IDTBPR := AIBIDTBPR
            AIB->AIB_DATVIG := dDataBase
            MsUnLock()
            logalttab(precoantes)
         End Transaction
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³Ponto de entrada para atualizacao de precos           ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If lCM010REJ
            ExecBlock("CM010REJ",.F.,.F.,{nBase, AIB->AIB_PRCCOM})
         Endif
         dbSelectArea("AIB")
         dbSkip()
      EndDo
   EndIf
   RestArea(aAreaAIB)
   RestArea(aAreaAIA)
   RestArea(aArea)
Return(.T.)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³MATABPRCOM ³ Autor ³ Eduardo Riera         ³ Data ³02.10.03 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Funcao para trazer preco de compra de acordo com a qtde     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ExpN1: Numerico (Preco de Compra)                           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ExpC1: Tabela de Preco                                      ³±±
//±±³          ³ExpC2: Codigo do Produto                                    ³±±
//±±³          ³ExpN1: Quantidade                                           ³±±
//±±³          ³ExpC3: Codigo do Fornecedor                                 ³±±
//±±³          ³ExpC4: Loja                                                 ³±±
//±±³          ³ExpN2: Moeda a ser retornada                                ³±±
//±±³          ³ExpD1: Data de Validade                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³               ³                                            ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function MaTabPrCom(cTabPreco,cProduto,nQtde,cFornece,cLoja,nMoeda,dDataVld,nTxMoeda,nValFrete)
   Local aArea     := GetArea()
   Local aUltResult:= {}
   Local cQuery    := ""
   Local cAliasAIB := "AIB"
   Local nPrcCom   := 0
   Local nResult   := 0
   Local nQtdLote  := 0
   Local nMoedaTab := 1
   Local nScan     := 0
   Local nY        := 0
   Local nCM010PCL := 0
   Local lUltResult:= .T.
   Local lQuery    := .F.
   Local lProcessa := .F.
   Local lPrcAIB   := .F.
   Local dDtVig    := CTOD("  /  /  ")
   Local lMoedaAIB := .F.
   DEFAULT nMoeda    := 1
   DEFAULT dDataVld  := dDataBase
   DEFAULT nTxMoeda  := Nil
   DEFAULT nValFrete := 0
   nScan := aScan(aUltResult,{|x| x[1] == cTabPreco .And.;
   x[2] == cProduto .And.;
   x[3] == nQtde .And.;
   x[4] == cFornece .And.;
   x[5] == cLoja .And.;
   x[6] == nMoeda .And.;
   x[7] == cFilAnt.And.;
   x[9] == nTxMoeda })
   If nScan == 0
      dbSelectarea("AIB")
      dbSetOrder(1)
      lQuery    := .T.
      cAliasAIB := "QRYAIB"
      aStruAIB  := AIB->(dbStruct())
      cQuery := "SELECT * "
      cQuery += "FROM "+RetSqlName("AIB")+ " AIB "
      cQuery += "WHERE "
      cQuery += "AIB_FILIAL = '"+xFilial("AIB")+"' AND "
      cQuery += "AIB_CODFOR = '"+cFornece+"' AND "
      cQuery += "AIB_LOJFOR = '"+cLoja+"' AND "
      cQuery += "AIB_CODTAB = '"+cTabPreco+"' AND "
      cQuery += "AIB_CODPRO = '"+cProduto+"' AND "
      cQuery += "AIB_QTDLOT >= "+Str(nQtde,18,8)+" AND "
      cQuery += "AIB.D_E_L_E_T_ = ' ' "
      cQuery += "ORDER BY AIB_QTDLOT, "+SqlOrder(AIB->(IndexKey()))
      cQuery := ChangeQuery(cQuery)
      dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasAIB,.T.,.T.)
      For nY := 1 To Len(aStruAIB)
         If aStruAIB[nY][2]<>"C"
            TcSetField(cAliasAIB,aStruAIB[nY][1],aStruAIB[nY][2],aStruAIB[nY][3],aStruAIB[nY][4])
         EndIf
      Next nY
      If (cAliasAIB)->(!Eof())
         lProcessa := .T.
      EndIf
      If lProcessa
         If nQtde == 0 .And. Empty(cFornece)
            nPrcCom   := (cAliasAIB)->AIB_PRCCOM
            nMoedaTab := (cAliasAIB)->AIB_MOEDA
            nValFrete := (cAliasAIB)->AIB_FRETE
            lPrcAIB   := .T.
         Else
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³Busco o preco e analiso a qtde de acordo com a faixa³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dbSelectArea(cAliasAIB)
            While (cAliasAIB)->(!Eof()) .And. (cAliasAIB)->AIB_FILIAL == xFilial("AIB") .And.;
               (cAliasAIB)->AIB_CODFOR == cFornece  .And.;
               (cAliasAIB)->AIB_LOJFOR == cLoja     .And.;
               (cAliasAIB)->AIB_CODTAB == cTabPreco .And.;
               (cAliasAIB)->AIB_CODPRO ==  cProduto
               If (cAliasAIB)->AIB_MOEDA == nMoeda
                  lMoedaAIB := .T.
               Endif
               (cAliasAIB)->(DbSkip())
            Enddo
            (cAliasAIB)->(DbGotop())
            While (cAliasAIB)->(!Eof()) .And. (cAliasAIB)->AIB_FILIAL == xFilial("AIB") .And.;
               (cAliasAIB)->AIB_CODFOR == cFornece  .And.;
               (cAliasAIB)->AIB_LOJFOR == cLoja     .And.;
               (cAliasAIB)->AIB_CODTAB == cTabPreco .And.;
               (cAliasAIB)->AIB_CODPRO ==  cProduto
               If nQtde <= (cAliasAIB)->AIB_QTDLOT .And. Iif(lMoedaAIB,nMoeda == (cAliasAIB)->AIB_MOEDA,.T.)
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³Verifica a vigencia do item                                   ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  nQtdLote := (cAliasAIB)->AIB_QTDLOT
                  While (cAliasAIB)->(!Eof()) .And. (cAliasAIB)->AIB_FILIAL == xFilial("AIB") .And.;
                     (cAliasAIB)->AIB_CODFOR == cFornece  .And.;
                     (cAliasAIB)->AIB_LOJFOR == cLoja     .And.;
                     (cAliasAIB)->AIB_CODTAB == cTabPreco .And.;
                     (cAliasAIB)->AIB_CODPRO ==  cProduto .And.;
                     (cAliasAIB)->AIB_QTDLOT == nQtdLote .And.;
                     (cAliasAIB)->AIB_DATVIG <= dDataVld
                     If nQtde <= (cAliasAIB)->AIB_QTDLOT .And. (Empty(dDtVig) .Or. (cAliasAIB)->AIB_DATVIG > dDtVig) .And. Iif(lMoedaAIB,nMoeda == (cAliasAIB)->AIB_MOEDA,.T.)
                        nPrcCom   := (cAliasAIB)->AIB_PRCCOM
                        nMoedaTab := (cAliasAIB)->AIB_MOEDA
                        nValFrete := (cAliasAIB)->AIB_FRETE
                        dDtVig    := (cAliasAIB)->AIB_DATVIG
                        lPrcAIB   := .T.
                     EndIf
                     dbSelectArea(cAliasAIB)
                     dbSkip()
                  EndDo
                  If lPrcAIB
                     Exit
                  EndIf
               EndIf
               dbSelectArea(cAliasAIB)
               dbSkip()
            EndDo
         EndIf
      EndIf
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Guarda os ultimos resultados                                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      nResult  := xMoeda(nPrcCom,nMoedaTab,nMoeda,,TamSx3("D1_VUNIT")[2],,nTxMoeda)
      nValFrete:= xMoeda(nValFrete,nMoedaTab,nMoeda,,TamSx3("D1_VUNIT")[2],,nTxMoeda)
      If lUltResult
         aadd(aUltResult,{cTabPreco,cProduto,nQtde,cFornece,cLoja,nMoeda,cFilAnt,nResult,nTxMoeda,nValFrete})
         If Len(aUltResult) > MAXSAVERESULT
            aUltResult := aDel(aUltResult,1)
            aUltResult := aSize(aUltResult,MAXSAVERESULT)
         EndIf
      EndIf
   Else
      nResult := aUltResult[nScan][8]
      If Len(aUltResult[nScan])>9
         nValFrete := aUltResult[nScan][10]
      EndIf
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Ponto de Entrada: CM010PCL  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ExistBlock("CM010PCL")
      nCM010PCL:=ExecBlock("CM010PCL",.T.,.T.,{cFornece,cLoja,cTabPreco,cProduto,cAliasAIB,nResult})
      If ValType(nCM010PCL)=="N"
         nResult:=nCM010PCL
      EndIf
   EndIF
   If lQuery
      dbSelectArea(cAliasAIB)
      dbCloseArea()
      dbSelectArea("AIB")
   EndIf
   RestArea(aArea)
Return(nResult)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³MaVldTabCom³ Autor ³Eduardo Riera          ³ Data ³02.10.03 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Validacao da tabela de precos de Compras                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ExpL1: Tabela valida                                        ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ExpC1: Fornecedor                                           ³±±
//±±³          ³ExpC2: Loja                                                 ³±±
//±±³          ³ExpC3: Tabela de Preco                                      ³±±
//±±³          ³ExpC4: Condicao de Pagamento                                ³±±
//±±³          ³ExpN5: Help                                                 ³±±
//±±³          ³ExpD6: Data de Validade da tabela de preco                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³               ³                                            ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function MaVldTabCom(cCodFor,cLojaFor,cCodTab,cCondPag,cHelp,dDataVld)
   Local aArea   := GetArea()
   Local lValido := .T.
   DEFAULT dDataVld := dDataBase
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Verifica a vigencia da tabela de precos                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("AIA")
   dbSetOrder(1)
   If DbSeek(xFilial("AIA")+cCodFor+cLojaFor+cCodTab)
      If dDataVld < AIA->AIA_DATDE .Or. dDataVld > IIF(!Empty(AIA->AIA_DATATE),AIA->AIA_DATATE,dDataVld )
         If Empty(cHelp)
            Aviso(STR0016,STR0017,{STR0018})//"A data de emissao do pedido nao encontra-se dentro da data de validade desta tabela de precos, altere a data de validade da tabela ou escolha outra"
         Else
            cHelp := "COMTABPRC"
         EndIf
         lValido := .F.
      Else
         If !Empty(cCondPag) .And. !Empty(AIA->AIA_CONDPG) .And. cCondPag <> AIA->AIA_CONDPG
            If Empty(cHelp)
               Help(" ",1,"COMTABPRC")
            Else
               cHelp := "COMTABPRC"
            EndIf
            lValido := .F.
         EndIf
      EndIf
   Else
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se a tabela nao esta em branco e nao e' tabela 1              ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If !Empty(cCodTab) .And. !Empty(cCodFor) .And. !Empty(cLojaFor)
         If Empty(cHelp)
            Help(" ",1,"REGNOIS")
         Else
            cHelp := "REGNOIS"
         EndIf
         lValido := .F.
      EndIf
   EndIf
   RestArea(aArea)
Return(lValido)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ComLeg  ³ Autor ³Henry Fila             ³ Data ³02.10.03 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Legenda das tabelas                                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³Nenhum                                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³Nenhum                                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³               ³                                            ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
user Function ComLeg()
   Local aRetPE  := {}
   Local aLegenda := { { "BR_VERMELHO",STR0014 },;  //"Inativa"
   { "BR_VERDE",STR0015 }}   //"Ativa"
   //Ponto de entrada para manipular a legenda
   If ExistBlock("CM010LEG")
      aRetPE:= ExecBlock("CM010LEG",.F.,.F.,{aLegenda})
      If ( ValType(aRetPE) == "A" .And. Len(aRetPE) > 0 )
         aLegenda := aClone(aRetPE)
      EndIf
   EndIf
   BrwLegenda( cCadastro, STR0021, aLegenda  ) //"Status"
Return(.T.)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³ComData ³ Autor ³Nereu Humberto Junior  ³ Data ³20.08.07 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Validacao das data iniciais e finais da tabela de precos    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³.T. ou .F.                                                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³Nenhum                                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³               ³                                            ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function ComData()
   Local lRet := .T.
   If !Empty( M->AIA_DATDE ) .And. !Empty( M->AIA_DATATE ) .And. ( M->AIA_DATDE > M->AIA_DATATE )
      Help(" ",1,"DATA2INVAL")
      lRet := .F.
   Endif
Return(lRet)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ ComSxb  ³ Autor ³ Nereu Humberto Junior³ Data ³ 06.09.2007 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Funcao generica para filtro tipo 6 via SXB                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function ComSxb()
   Local lRet := .T.
   Local cFunName := UPPER(AllTrim(FunName()))
   If cFunName = "MATA060"
      lRet := AIA->AIA_FILIAL==xFilial("AIA") .AND. AIA->AIA_CODFOR == M->A5_FORNECE .AND. AIA->AIA_LOJFOR == M->A5_LOJA
   ElseIf cFunName = "MATA065"
      lRet := AIA_FILIAL==xFilial("AIA") .AND. AIA_CODFOR == M->AD_FORNECE .AND. AIA_LOJFOR == M->AD_LOJA
   ElseIf cFunName = "MATA121" .Or. cFunName = "MATA122"
      lRet := AIA_FILIAL==xFilial("AIA") .AND. AIA_CODFOR == cA120Forn .AND. AIA_LOJFOR == cA120Loj
   ElseIf cFunName = "MATA150"
      lRet := AIA_FILIAL==xFilial("AIA") .AND. AIA_CODFOR == cA150Forn .AND. AIA_LOJFOR == cA150Loj
   Endif
Return(lRet)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ ReTMemoAIB ³ Autor ³ Suprimentos          ³ Data ³ 13/08/2018 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Verifica se existe um MEMO de Usuario na tabela AIB           ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
Static Function ReTMemoAIB()
   Local aStru := FWFormStruct(3,"AIB")[1]
   Local nX
   Local lRet := .F.
   // Retorno da FWFormStruct = 3
   //[01][03] ExpC:idField
   //[01][04] ExpC:Tipo
   //[01][14] ExpL:Campo virtual?
   For nX := 1 To Len(aStru)
      If aStru[nX][4] == "M" .And. !(aStru[nX][14])
         lRet := .T.
      EndIf
   Next nX
Return lRet
//************************************************
//************************************************
static Function logalttab(pPant)   // log de alteração da tabela de preco
   dbSelectarea("SZ1")
   reclock("SZ1",.t.)
   SZ1->Z1_FILIAL :=XFILIAL("SZ1")
   SZ1->Z1_DATA   :=date()
   SZ1->Z1_HORA   :=time()
   SZ1->Z1_USUARIO:=retcodusr()
   SZ1->Z1_FORNECE:=AIA->AIA_CODFOR
   SZ1->Z1_LOJA   :=AIA->AIA_LOJFOR
   SZ1->Z1_TABELA :=AIA->AIA_CODTAB
   SZ1->Z1_PRODUTO:=AIB->AIB_CODPRO
   SZ1->Z1_PRCANT :=pPant
   SZ1->Z1_PRECO  :=AIB->AIB_PRCCOM
   SZ1->Z1_IDTBPR :=AIB->AIB_IDTBPR
   MsUnLock()
   dbSelectArea("AIB")
return
//************************************************
static Function logaltped(pAjOk)   // log de alteração do pedido de comrpa
   local nx:=0
   for nx:=1 to len(pAjOk)
      dbSelectarea("SZ2")
      reclock("SZ2",.t.)
      SZ2->Z2_FILIAL :=XFILIAL("SZ2")
      SZ2->Z2_PEDIDO :=pAjOk[nx][1]
      SZ2->Z2_DATA   :=date()
      SZ2->Z2_HORA   :=time()
      SZ2->Z2_USUARIO:=retcodusr()
      SZ2->Z2_FORNECE:=AIA->AIA_CODFOR
      SZ2->Z2_LOJA   :=AIA->AIA_LOJFOR
      SZ2->Z2_PRODUTO:=pAjOk[nx][2]
      SZ2->Z2_ITEMPC :=pAjOk[nx][3]
      SZ2->Z2_IDTBPR :=pAjOk[nx][4]
      SZ2->Z2_PRCANT :=pAjOk[nx][5]
      SZ2->Z2_PRECO  :=pAjOk[nx][6]
      MsUnLock()
   Next
   dbSelectArea("PEDS")
return
//************************************************
User Function SelPeds
   local pcarea    := getarea()
   Local cNomeFor  :=""
   Private ENTER   :=CHR(13)+CHR(10)
   Private filaib  := xFilial("AIB")
   Private filsc7  := xFilial("SC7")
   Private filsa2  := xFilial("SA2")
   Private aCoBrw1 := {}
   Private aHoBrw1 := {}
   Private cMark   := GetMark()
   Private cCodProd:= Space(30)
   Private cPedido := space(6)
   Private nMarca
   Private noBrw1  := 0
   cNomeFor:=posicione("SA2", 1, filsa2+aia->aia_codfor+aia->aia_lojfor, "A2_NREDUZ")
   SetPrvt("oDlg1","oGrp1","oBrw1","oBtn1","oBtn2","oGrp2","oSay1","oSay2","oGet1","oBtn3","oGet2","oRMenu1")
   SetPrvt("oSay3","oSay4")
   oDlg1      := MSDialog():New(092,232,683,1115,"Atualização de Preços em Pedidos de Compra",,,.F.,,,,,,.T.,,,.T. )
   oGrp1      := TGroup():New( 004,004,056,096,"Informações",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay3      := TSay():New( 016,008,{||"Fornecedor: "+cNomeFor}   ,oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,084,008)
   oSay4      := TSay():New( 032,008,{||"Tabela: "+aia->aia_codtab},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,084,008)
   //
   oGrp2      := TGroup():New( 004,124,056,220,"Pesquisa",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay1      := TSay():New( 012,132,{||"Produto"}    ,oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,028,008)
   oSay2      := TSay():New( 024,132,{||"Pedido"}     ,oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 012,156,{|u| If(PCount()>0,cCodProd:=u,cCodProd)},oGrp2,044,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","cCodProd",,)
   oGet2      := TGet():New( 024,156,{|u| If(PCount()>0,cPedido:=u,cPedido)  },oGrp2,044,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,""   ,"cPedido" ,,)
   oBtn3      := TButton():New( 036,156,"OK",oGrp2,{||busca()},012,012,,,,.T.,,"",,,,.F. )
   //
   oGrp3      := TGroup():New( 004,244,056,336,"Marcação",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oBtn3a     := TButton():New( 012,275,"Todos"  ,oGrp3,{||SwMark(1)},037,012,,,,.T.,,"",,,,.F. )
   oBtn3b     := TButton():New( 024,275,"Nenhum" ,oGrp3,{||SwMark(2)},037,012,,,,.T.,,"",,,,.F. )
   oBtn3c     := TButton():New( 036,275,"Inverte",oGrp3,{||SwMark(3)},037,012,,,,.T.,,"",,,,.F. )
   //
   atmpfile:=criatmp()
   oGrp4      := TGroup():New( 060,004,268,432,"Itens que serão Atualizados",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   Aadd(aHoBrw1, {"OK"       ,""," X"       ,"@!"           })     //1
   Aadd(aHoBrw1, {"C7EMISSAO","","Data"     ,"@!"           })     //2
   Aadd(aHoBrw1, {"C7NUM"    ,"","Pedido"   ,"@!"           })     //3
   Aadd(aHoBrw1, {"C7ITEM"   ,"","Item"     ,"@!"           })     //4
   Aadd(aHoBrw1, {"C7PRODUTO","","Produto"  ,"@!"           })     //5
   Aadd(aHoBrw1, {"C7PRECO"  ,"","Prc.Atual","@E 999,999.99"})     //6
   Aadd(aHoBrw1, {"C7PRCNOVO","","Prc.Novo" ,"@E 999,999.99"})     //7
   Aadd(aHoBrw1, {"C7DESCRI" ,"","Descricao","@!"           })     //8
   oBrw1:= MsSelect():New( "PEDS","OK","",aHoBrw1,.F.,@cMark,{068,008,264,428},,, oGrp4 )
   oBrw1:bMark := {|| Disp()}
   //
   oBtn1      := TButton():New( 272,096,"Executar",oDlg1,{||Executa()},037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 272,212,"Fechar"  ,oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
   dbselectarea("PEDS")
   dbclosearea()
   // apaga temporarios
   IF File(atmpfile[1] + GetDBExtension())
      FErase(atmpfile[1]+ GetDBExtension())
   endif
   IF File(atmpfile[2] + OrdBagExt())
      Ferase(atmpfile[2]+ OrdBagExt())
   endif
   IF File(atmpfile[3] + OrdBagExt())
      Ferase(atmpfile[3]+ OrdBagExt())
   endif
   restarea(pcarea)
Return
//************************************************
static function executa
   Processa( {|| Executa1() }, "Aguarde...", "Atualizando Pedidos de Compra..",.F.)
   alert("Execucao finalizada !")
   oDlg1:End()
return
//************************************************
static function executa1
   local nopc  :=4
   local c7num :=""
   local acabec:={}
   local alinha:={}
   local aitens:={}
   local ajok  :={}   // itens ajustados
   local totrec:=0
   Private lMsErroAuto:=.f.
   dbselectarea("PEDS")
   dbsetorder(1)   // pedido
   dbgotop()
   totrec:=reccount()
   dbgotop()
   ProcRegua(totrec)
   do while !eof()
      IncProc()
      c7num:=PEDS->c7num
      if !empty(peds->ok)
         acabec:={}
         aitens:={}
         ajok  :={}
         aadd(aCabec,{"C7_NUM"    ,peds->c7num    })
         aadd(aCabec,{"C7_FORNECE",aia->aia_codfor})
         aadd(aCabec,{"C7_LOJA"   ,aia->aia_lojfor})
         aadd(aCabec,{"C7_EMISSAO",PEDS->c7emissao})
         aadd(aCabec,{"C7_COND"   ,PEDS->c7cond  })
         aadd(aCabec,{"C7_CONTATO","AUTO" })
         aadd(aCabec,{"C7_FILENT" ,PEDS->c7filent})
         do while !eof() .and. c7num==PEDS->c7num
            if !empty(peds->ok)
               aLinha := {}
               aadd(aLinha,{"C7_ITEM"   ,PEDS->c7item   ,Nil})
               aadd(aLinha,{"C7_PRODUTO",PEDS->c7produto,Nil})
               aadd(aLinha,{"C7_PRECO"  ,peds->c7prcnovo,Nil})
               aadd(aLinha,{"C7_TOTAL"  ,PEDS->c7quant*peds->c7prcnovo ,Nil})
               aadd(aLinha,{"C7_IDTBPR" ,peds->IDTBPR   ,Nil})
               aAdd(aLinha,{"LINPOS"    ,"C7_ITEM" ,PEDS->c7item})
               aAdd(aLinha,{"AUTDELETA" ,"N" ,Nil})
               aadd(aItens,aLinha)
               aadd(ajok, {peds->c7num,PEDS->c7produto, PEDS->c7item,peds->IDTBPR, peds->c7preco,peds->c7prcnovo})
            endif
            dbskip()
         EndDo
         dbskip(-1)
         if len(aitens)>0
            MSExecAuto({|a,b,c,d,e| MATA120(a,b,c,d,e)},1,aCabec,aItens,nOpc,.F.)
            If lMsErroAuto
               alert("Erro na alteracao!","Pedido "+c7num)
               MostraErro()
            else
               logaltped(ajok)
            EndIf
         endif
      endif
      dbselectarea("PEDS")
      dbskip()
   Enddo
return
//************************************************
static function busca
   dbselectarea("PEDS")
   if !empty(cCodProd)
      dbsetorder(2)
      dbseek(cCodProd)
   elseif !empty(cPedido)
      dbsetorder(1)
      dbseek(cPedido)
   Endif
   if !found()
      alert("Não Localizado !")
      dbgotop()
   endif
   cPedido :=space(6)
   cCodProd:=space(30)
   oBrw1:oBrowse:Refresh()
Return
//************************************************
static function criatmp
   Local aFields := {}
   Local cPEDS
   Local qry := ""
   // area pode ter ficado aberta desde a ultima utilização, testa e fecha para recriar.
   if SELECT("PEDS")>0
      dbselectarea("PEDS")
      dbclosearea()
   endif
   AADD(aFields,{"OK"       ,"C",02,0})
   aadd(aFields,{"C7ITEM"   ,"C",04,0})
   aadd(aFields,{"C7EMISSAO","D",08,0})
   aadd(aFields,{"C7NUM"    ,"C",06,0})
   aadd(aFields,{"C7PRODUTO","C",30,0})
   aadd(aFields,{"C7QUANT"  ,"N",14,4})
   aadd(aFields,{"C7PRECO"  ,"N",16,4})
   aadd(aFields,{"C7PRCNOVO","N",16,4})
   aadd(aFields,{"C7DESCRI" ,"C",30,0})
   aadd(aFields,{"C7COND"   ,"C",03,0})
   aadd(aFields,{"C7FILENT" ,"C",06,0})
   aadd(aFields,{"IDTBPR"   ,"C",06,0})
   cPEDS:= CriaTrab( aFields, .T. )
   Use (cPEDS) Alias "PEDS" New Exclusive
   cIndex := CriaTrab(Nil, .F.)
   cIndex2:= CriaTrab(Nil, .F.)
   IndRegua("PEDS", cIndex , "C7NUM"    , , , "Selecionando Registros...")
   IndRegua("PEDS", cIndex2, "C7PRODUTO", , , "Selecionando Registros...")
   dbClearind()
   dbSetIndex( cIndex)
   dbSetIndex( cIndex2)
   dbsetorder(1)
   //
   qry:="SELECT '  ',CAST(C7_EMISSAO AS DATETIME) AS EMISSAO, C7_NUM, C7_ITEM, C7_EMISSAO, C7_COND, C7_PRODUTO, C7_QUANT, C7_FILENT, C7_PRECO, AIB_PRCCOM, C7_DESCRI, AIB_IDTBPR"+enter
   qry+=" FROM "+RETSQLNAME("SC7")+" C7"+enter
   qry+=" INNER JOIN "+RETSQLNAME("AIB")+" AIB ON (AIB_FILIAL='"+filaib+"' AND C7_PRODUTO=AIB_CODPRO AND C7_CODTAB=AIB_CODTAB AND C7_FORNECE=AIB_CODFOR AND C7_LOJA=AIB_LOJFOR AND C7_IDTBPR<>AIB_IDTBPR AND AIB.D_E_L_E_T_=' ')"+enter
   qry+=" WHERE C7_FILIAL='"+FILSC7+"' AND C7_FORNECE='"+aia->aia_codfor+"' AND C7_LOJA='"+aia->aia_lojfor+"'"+enter
   //qry+=" AND C7_CONAPRO<>'L' AND C7_ENCER=' ' AND C7_QUJE=0 AND C7.D_E_L_E_T_=' ' AND C7_RESIDUO<>'S'"+enter
   qry+=" AND C7_ENCER=' ' AND C7_QUJE=0 AND C7.D_E_L_E_T_=' ' AND C7_RESIDUO<>'S' AND C7_QTDACLA=0"+enter
   qry+=" AND C7_CODTAB='"+aia->aia_codtab+"'"+enter
   //MEMOWRITE("C:\TEMP\PEDS.TXT", QRY)
   TCQUERY qry NEW ALIAS "SQL"
   DBGOTOP()
   do while !eof()
      dbselectarea("PEDS")
      reclock("PEDS",.t.)
      PEDS->C7ITEM   :=SQL->C7_ITEM
      PEDS->C7FILENT :=SQL->C7_FILENT
      PEDS->C7QUANT  :=SQL->C7_QUANT
      PEDS->C7COND   :=SQL->C7_COND
      peds->C7EMISSAO:=sql->EMISSAO
      PEDS->C7NUM    :=SQL->C7_NUM
      PEDS->C7PRODUTO:=SQL->C7_PRODUTO
      PEDS->C7PRECO  :=SQL->C7_PRECO
      PEDS->C7PRCNOVO:=SQL->AIB_PRCCOM
      PEDS->C7DESCRI :=SQL->C7_DESCRI
      PEDS->IDTBPR   :=SQL->AIB_IDTBPR
      msunlock()
      dbselectarea("SQL")
      dbskip()
   Enddo
   dbselectarea("SQL")
   dbclosearea()
   dbselectarea("PEDS")
   dbgotop()
return {cPEDS, cIndex, cIndex2}
//****************************************************
Static Function Disp()  //Funcao executada ao Marcar/Desmarcar um registro.
   RecLock("PEDS",.F.)
   If Marked("OK")
      PEDS->OK := cMark
   Else
      PEDS->OK := ""
   Endif
   MSUNLOCK()
   oBrw1:oBrowse:Refresh()
Return()
//*********************************************
Static Function SwMark(pp)
   //nmarca 1=todos  2=nenhum  3=inverte
   dbSelectArea("PEDS")
   dbGoTop()
   do While !EOF()
      Reclock("PEDS",.F.)
      if pp==1
         PEDS->OK := cMark
      elseif pp==2
         PEDS->OK := ""
      else
         PEDS->OK:=if(empty(PEDS->OK), cMark, "  ")
      endif
      MsUnlock()
      dbSkip()
   EndDo
   dbgotop()
   oBrw1:oBrowse:Refresh()
   oBrw1:oBrowse:GoBottom()
Return .t.
//*****************************************
User Function logAIB
   Private cCadastro := "Alteracoes na Tabela de Precos de Compras"
   Private aRotina := { {"Pesquisar" ,"AxPesqui",0,1} ,{"Visualizar","AxVisual",0,2} }
   Private cDelFunc := ".F."
   Private cString := "SZ1"
   dbSelectArea("SZ1")
   dbSetOrder(1)
   mBrowse( 6,1,22,75,cString,,,,,,,,,,,,,,,)
Return
//*****************************************
User Function logsc7
   Private cCadastro := "Precos Alterados Nos PC Pela Tabela de Preco de Compra"
   Private aRotina := { {"Pesquisar" ,"AxPesqui",0,1} ,{"Visualizar","AxVisual",0,2} }
   Private cDelFunc := ".F."
   Private cString := "SZ2"
   dbSelectArea("SZ2")
   dbSetOrder(1)
   mBrowse( 6,1,22,75,cString,,,,,,,,,,,,,,,)
Return
//*****************************************
