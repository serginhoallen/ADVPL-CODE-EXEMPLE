//{IX} ================================================================================
//{IX} 000014 = User Function FB114FAT()
//{IX} 000123 = Static Function MenuDef()
//{IX} 000131 = User Function f114aprv(cAliasCota, nRec, nOpc )
//{IX} 000179 = User Function f114can(cAliasCota, nRec, nOpc )
//{IX} 000190 = User Function f114fat(cAliasCota, nRec, nOpc )
//{IX} 000280 = Static Function fValidCPO( nTipo, cAlias, cObj, nOpc )
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TRSINCLUDE.CH"
#INCLUDE "FWMVCDEF.CH"
User Function FB114FAT()   // 21/12/21
   Private oMBrowse := FWMBrowse():New()
   Private cCadastro := "Libera豫o Bloqueio Comercial"
   PRIVATE aHeadC6:= {}
   PRIVATE aHeadD4:= {}
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Variaveis utilizadas na geracao de SCS aglutinadas por data  ?
   //?de necessidade.                                              ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   PRIVATE aDataOPC1 := {}
   PRIVATE aDataOPC7 := {}
   PRIVATE aOPC1     := {}
   PRIVATE aOPC7     := {}
   PRIVATE lEnd      := .F.
   PRIVATE INCLUI    := .T.
   PRIVATE lMTA650I  := (ExistBlock( "MTA650I" ) )
   PRIVATE lMT650C1  := (ExistBlock( "MT650C1" ) )
   PRIVATE lM650EmpT := (ExistTemplate( "EMP650"  ) )
   PRIVATE lM650Emp  := (ExistBlock( "EMP650"  ) )
   PRIVATE cPedido   := ""
   PRIVATE cItemPV   := ""
   PRIVATE aAutoCab  := {}
   PRIVATE aAutoItens:= {}
   PRIVATE aValidGet := {}
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Variaveis utilizadas para integracao com programa MATA650    ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   PRIVATE aSav650 := Array(20)
   PRIVATE lConsTerc
   PRIVATE lConsNPT
   PRIVATE aRotina := MenuDef()
   If ExistBlock("MATA416A")
      ExecBlock("MATA416A",.F.,.F.)
   EndIf
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?mv_par01 Mostra Ordem de Producao   ? Sim/Nao        ?
   //?mv_par02 Mostra Empenho do PV.      ? Sim/Nao        ?
   //?mv_par03 Gera PV s/ Sugest?        ? Sim/Nao        ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Ativa tecla F-10 para parametros                     ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   Pergunte("MTA416",.F.)
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Monta aHeader do SC6                                 ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   aHeadC6 := {}
   dbSelectArea("SX3")
   dbSetOrder(1)
   MsSeek("SC6",.T.)
   While ( !Eof() .And. (SX3->X3_ARQUIVO == "SC6") )
      If (  ((X3Uso(SX3->X3_USADO) .And. ;
         !( Trim(SX3->X3_CAMPO) == "C6_NUM" ) .And.;
         Trim(SX3->X3_CAMPO) != "C6_QTDEMP"  .And.;
         Trim(SX3->X3_CAMPO) != "C6_QTDENT") .And.;
         cNivel >= SX3->X3_NIVEL) .Or.;
         Trim(SX3->X3_CAMPO)=="C6_NUMORC" .Or. ;
         Trim(SX3->X3_CAMPO)=="C6_NUMOP"  .Or. ;
         Trim(SX3->X3_CAMPO)=="C6_ITEMOP" .Or. ;
         Trim(SX3->X3_CAMPO)=="C6_OP" .Or. ;
         Trim(SX3->X3_CAMPO)=="C6_OPC" )
         Aadd(aHeadC6,{TRIM(X3Titulo()),;
         SX3->X3_CAMPO,;
         SX3->X3_PICTURE,;
         SX3->X3_TAMANHO,;
         SX3->X3_DECIMAL,;
         If(Trim(SX3->X3_CAMPO)=="C6_NUMORC",".F.",SX3->X3_VALID),;
         SX3->X3_USADO,;
         SX3->X3_TIPO,;
         SX3->X3_ARQUIVO,;
         SX3->X3_CONTEXT } )
      EndIf
      dbSelectArea("SX3")
      dbSkip()
   EndDo
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Monta aHeader do SD4                                 ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   dbSelectArea("SX3")
   dbSetOrder(1)
   MsSeek("SD4")
   While ( !Eof() .And. SX3->X3_ARQUIVO == "SD4" )
      If ( X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
         Aadd(aHeadD4,{ Trim(X3Titulo()),;
         SX3->X3_CAMPO,;
         SX3->X3_PICTURE,;
         SX3->X3_TAMANHO,;
         SX3->X3_DECIMAL,;
         SX3->X3_VALID,;
         SX3->X3_USADO,;
         SX3->X3_TIPO,;
         SX3->X3_ARQUIVO,;
         SX3->X3_CONTEXT })
      EndIf
      dbSelectArea("SX3")
      dbSkip()
   EndDo
   dbSelectArea("ABI")
   dbSelectArea("SCJ")
   dbSetOrder(1)
   ADD LEGEND DATA "SCJ->CJ_STATUS ='G'" COLOR "BR_LARANJA" TITLE 'Orcamento com Bloqueio Comercial' OF oMBrowse
   ADD LEGEND DATA "SCJ->CJ_STATUS ='T'" COLOR "BR_AZUL"    TITLE 'Orcamento Bionexo Apto' OF oMBrowse
   ADD LEGEND DATA "SCJ->CJ_STATUS ='A'" COLOR "BR_VERDE"    TITLE 'Orcamento Aberto' OF oMBrowse
   oMBrowse:SetAlias('SCJ')
   oMBrowse:SetFilterDefault("SCJ->CJ_STATUS ='G' .OR. SCJ->CJ_STATUS ='T' .OR. SCJ->CJ_STATUS ='A'")
   oMBrowse:SetDescription( cCadastro )
   //oMBrowse:DisableDetails()
   oMBrowse:Activate()
Return Nil
Static Function MenuDef()
   Local aRotina := {}
   ADD OPTION aRotina TITLE "Pesquisar"  ACTION  "AxPesqui"   OPERATION 1 ACCESS 0
   ADD OPTION aRotina TITLE "Visualizar"  ACTION  "u_f114fat"  OPERATION 2 ACCESS 0
   ADD OPTION aRotina TITLE "Aprovar Orc."     ACTION  "u_f114aprv"    OPERATION 4 ACCESS 0
   ADD OPTION aRotina TITLE "Cancelar Orc." ACTION  "u_f114can"  OPERATION 4 ACCESS 0
Return aRotina
// -- funcao de aprovacao de orcamento
User Function f114aprv(cAliasCota, nRec, nOpc )
   Local aTRB  := GetArea()
   Local aItens:= {}
   Local aCabec:= {}
   Local cMsg := 'Voc?deseja efetuar a aprova豫o do orcamento:' + SCJ->CJ_NUM
   Private l415Auto := .F.
   Private l416Auto := .F.
   if msgYesNo(cMsg)
      SCJ->(dbSetOrder(1))
      SCK->(dbSetOrder(1))
      SCK->(dbGoTop())
      SCK->(msSeek(SCJ->(CJ_FILIAL + CJ_NUM)))
      reclock('SCJ',.F.)
      SCJ->CJ_STATUS := 'A'
      msUnlock()
      // -- informacoes do cabecalho do orcamento
      aADD(aCabec,{"CJ_NUM"    , SCJ->CJ_NUM    , Nil})
      aADD(aCabec,{"CJ_CLIENTE", SCJ->CJ_CLIENTE, Nil})
      aADD(aCabec,{"CJ_LOJA"   , SCJ->CJ_LOJA   , Nil})
      aADD(aCabec,{"CJ_LOJAENT", SCJ->CJ_LOJAENT, Nil})
      aADD(aCabec,{"CJ_COTBION", SCJ->CJ_COTBION, Nil})
      aADD(aCabec,{"CJ_CONDPAG", SCJ->CJ_CONDPAG, Nil})
      // -- informacoes dos itens do orcamento
      while SCK->(!EOF() .and. CK_FILIAL + CK_NUM == SCJ->(CJ_FILIAL + CJ_NUM))
         aItem := {}
         //-- monta itens
         aADD(aItem,{"CK_ITEM"   , SCK->CK_ITEM    , Nil})
         aADD(aItem,{"CK_PRODUTO", SCK->CK_PRODUTO , Nil})
         aADD(aItem,{"CK_QTDVEN" , SCK->CK_QTDVEN  , Nil})
         aADD(aItem,{"CK_PRCVEN" , SCK->CK_PRCVEN  , Nil})
         aADD(aItem,{"CK_PRUNIT" , SCK->CK_PRUNIT  , Nil})
         aADD(aItem,{"CK_VALOR"  , SCK->CK_VALOR   , NIl})
         aADD(aItens,aItem)
         SCK->(dbSkip())
      endDo
      // -- abre rotna de baixa
      A415Baixa(cAliasCota, nRec, nOpc)
      ///*
      //if SCJ->CJ_NUM != SC5->C5_ORCRES
      //reclock('SCJ',.F.)
      //SCJ->CJ_STATUS := 'G'
      //msUnlock()
      //endif
      //*/
   endIf
   RestArea(aTRB)
Return Nil
// -- funcao de cancelamento de orcamento
User Function f114can(cAliasCota, nRec, nOpc )
   Local aTRB := GetArea()
   Local cMsg := 'Voc?deseja efetuar o cancelamento do orcamento:' + SCJ->CJ_NUM
   if MsgYesNo(cMsg)
      reclock('SCJ',.F.)
      SCJ->CJ_STATUS := 'C'
      msUnlock()
      msgInfo('Orcamento cancelado com sucesso!')
   endIf
   RestArea(aTRB)
Return Nil
User Function f114fat(cAliasCota, nRec, nOpc )
   Local cTitulo  := cCadastro
   Local bInit  := {|| }
   Local bValid  := {|| }
   Local aCoord  := {}
   Local aBntAdic  := {}
   Private aHeadIt   := {}
   Private aColsit   := {}
   Private _aCpoOk   := {} // -- campos a serem apresentados em tela como enchoice
   Private _aAlterOk := {} // -- campos a serem alterados em tela como enchoice
   Private nStyle   :=  0
   IF nOpc == 3
      INCLUI := .T.
      ALTERA := .F.
   endif
   IF nOpc == 4
      INCLUI := .F.
      ALTERA := .T.
   endif
   INCLUI := .F.
   ALTERA := .T.
   // -- inicia variaveis de memoria
   RegToMemory( 'SCJ', INCLUI  /*lInclui*/, .T. /*lDic*/, /*lInIPad*/ )
   // -- monta acols para geracao de grid
   aHeadIt := aClone( fValidCPO(1,'SCK',"ENCHOICE",2))
   aHeadIt := U_GeraHead( 'SCK', .T., , aHeadIt )
   if ALTERA
      aColsit := U_GeraCols( 'SCK', 1, xFilial( 'SCK' ) + M->CJ_NUM,"SCK->(CK_FILIAL+CK_NUM) == '" + xFilial('SCK') + M->CJ_NUM + "'", aHeadIt, .F., .T., .F.)
   endIf
   // -- calcula dimensoes para tela inteira
   oSize := FwDefSize():New( .T. /*lEnchoiceBar*/, /*lAdvanced*/, /*nMinima*/, /*lProporcao*/, /*lLateralmente*/ )
   oSize:AddObject( "CABECALHO" /*cIdentificador*/, 100 /*nTamX*/, 40 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
   oSize:AddObject( "GETDADOS" /*cIdentificador*/,  100 /*nTamX*/, 60 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
   oSize:lProp := .T.
   oSize:aMargins := { 3, 3, 3, 3 }
   oSize:Process()
   // -- tela principal
   oDlg1 := MsDialog():New( oSize:aWindSize[1] /*[nTop*/, oSize:aWindSize[2] /*nLeft*/, oSize:aWindSize[3] /*[nBottom*/,;
   oSize:aWindSize[4] /*nRight*/, cTitulo /*cCaption*/, /*uParam6*/, /*uParam7*/, /*uParam8*/,/*nOr(WS_VISIBLE,WS_POPUP)uParam9*/,;
   CLR_BLACK/*nClrText*/, CLR_WHITE/*nClrBack*/, /*uParam12*/, /*oWnd*/,;
   .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*[lTransparent*/ )
   // -- tamanho para faixa de enchoice
   aCoord := { oSize:GetDimension( "CABECALHO", "LININI" ) /*nTop*/,;
   oSize:GetDimension( "CABECALHO", "COLINI" ) /*nLeft*/,;
   oSize:GetDimension( "CABECALHO", "LINEND" ) /*nBottom*/,;
   oSize:GetDimension( "CABECALHO", "COLEND" ) /*nRight*/ }
   oEnchBox := Enchoice ( 'SCJ', nRec, nOpc,/* [ aCRA ]*/ ,/*[ cLetras ] */,/*[ cTexto ]*/, /*[ aAcho ]*/ ,aCoord ,/*[ aCpos ]*/, /*[ nModelo ]*/,/* [ nColMens ]*/,;
   ""/*[ cMensagem ]*/ ,/*[ cTudoOk ]*/ ,/*[ oWnd ]*/, /*[ lF3 ]*/, /*[ lMemoria ]*/,/* [ lColumn ]*/,/* [ caTela ]*/,/* [ lNoFolder ]*/ ,/*[ lProperty ]*/ ,/*[ aField ]*/,/* [ aFolder ]*/,/* [ lCreate ]*/,/* [ lNoMDIStrech ]*/ ,/*[ cTela ]*/ )
   aCoord := { oSize:GetDimension( "GETDADOS", "LININI" ) /*nTop*/,;
   oSize:GetDimension( "GETDADOS", "COLINI" ) /*nLeft*/,;
   oSize:GetDimension( "GETDADOS", "LINEND" ) /*nBottom*/,;
   oSize:GetDimension( "GETDADOS", "COLEND" ) /*nRight*/ }
   // -- gera grade de itens de cotacao
   oGridIt := MsNewGetDados():New( aCoord[1] , aCoord[2], aCoord[3], aCoord[4],;
   nStyle /*[ nStyle]*/, "AllWaysTrue" /*[ cLinhaOk]*/, "AllWaysTrue" /*[ cTudoOk]*/, "" /*[ cIniCpos]*/, /*[ aAlter]*/, 0 /*[ nFreeze]*/, 9999 /*[ nMax]*/,/*[ cFieldOk]*/,;
   "AllWaysTrue" /*[ cSuperDel]*/, /*[ cDelOk]*/, oDlg1 /*[ oWnd]*/, aHeadIt /*[ aPartHeader]*/, aColsit /*[ aParCols]*/, /*[ uChange]*/, /*[ cTela]*/ )
   // -- propriedades dos botoes e enchoice bar
   bConfirma := {|| oDlg1:End() } //-- bot? confirma do EnchoiceBar
   bCancela  := {|| oDlg1:End() } //-- bot? cancela do Enchoicebar
   oEnchoice := EnchoiceBar( oDlg1 /*oDlg*/, bConfirma /*bOk*/, bCancela /*bCancel*/, /*lMsgDel */, aBntAdic /*aButtons */,/*nRecno */, /*cAlias */) //-- cria o EnchoiceBar, A寤es Relacionadas
   // -- ativa tela
   bValid := {|| .T.}
   oDlg1:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, bValid /*bValid*/, /*uParam6*/,bInit /*bInit*/, /*uParam8*/, /*uParam9*/ )
Return Nil
// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Template
// Fonte    : CCTRS004
// Fun豫o   : fValidCPO
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 31/08/2014
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descri豫o| Fun豫o para validar os campos dispon?eis para o usuario
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 0 - n? valida e carrega todos os campos da SX3, 1 - Valida e carrega os campos para interface, 2 - Valida e Carrega os campos edit?eis
//    2     | Tabela que buscar?na SX3
//    3     | nome do objeto que o campo ser?inserido
//    4     | op豫o da transa豫o
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descri豫o Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
Static Function fValidCPO( nTipo, cAlias, cObj, nOpc )
   Local aRet := {}
   dbSelectArea( "SX3" )
   SX3->( dbSetOrder(1) )
   dbSeek( cAlias )
   While !SX3->( EoF() ) .AND. ( SX3->X3_ARQUIVO == cAlias )
      If nTipo > 0
         // //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
         //-- para constituir pos campos que poder? ser editados
         //--
         // //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
         If nTipo == 2
            //-- campo n? permite edi豫o
            If cObj == "ENCHOICE"
               If "INCLUI" $ SX3->X3_WHEN
                  SX3->( dbSkip() )
                  Loop
               Endif
            Endif
            If SX3->X3_VISUAL <> "A"
               SX3->( dbSkip() )
               Loop
            Endif
         Endif
      Endif
      If nTipo > 0
         If X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL //.AND. SX3->X3_CONTEXT == "R"
            AADD( aRet, SX3->X3_CAMPO /*nomecampo*/   )
         Endif
      Else
         AADD( aRet, SX3->X3_CAMPO /*nomecampo*/   )
      Endif
      SX3->( dbSkip() )
   End
Return aRet
