//{IX} ================================================================================
//{IX} 000044 = User Function FB101TMK(cDscProCt)
//{IX} 000214 = Static Function MarkCod ()
//{IX} 000340 = static function conf101
//{IX} 000354 = Static Function CriaBrowse()
//{IX} 000404 = Static Function _VerPreco()
//{IX} 000423 = Static Function _MudaOrd(oObj,lRepos)
//{IX} 000458 = Static Function _buscProd(oObj)
//{IX} 000485 = Static Function _Visual(_cProd)
//{IX} 000506 = Static Function _FiltProd(oObj)
//{IX} 000534 = Static Function FBRESETA(oObj)
//{IX} 000548 = Static Function Filtpromo ()
//{IX} 000593 = Static Function FiltDados(cProduto)
//{IX} 000632 = Static Function BrowsePromo()
//{IX} 000651 = User function GeraPreco()
//{IX} 000656 = User Function AtlMarg(cRotina)
//{IX} 000701 = User Function AtlMPerc(cRotina)
//{IX} 000746 = Static Function ValidPrec()
//{IX} 000753 = Static Function SlctPromo()
//{IX} ================================================================================
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"                              //  revisao machado 13/07/20
#INCLUDE "set.ch"
Static __nValorPro  := 0
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ FB103TMK ³ Autor ³Claudio Henrique Ferreira   ³ Data ³ 07/07/13   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ³ TRS              ³Contato ³ claudio.henrique@totvs.com.br         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Rotina para seleção de produto <<F3>>                 ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico para cliente TRS - Medilar                             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³                                                                  '³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
// MACHADO 05/05/21
User Function FB101TMK(cDscProCt)
   Local _lRet   := .F.
   Local cPergOld  := ""
   Local aHeadOld  := IF(Type("aHeader") != "U",aHeader,nil)
   Local aColsOld  := IF(Type("aCols") != "U"  ,aCols  ,nil)
   Local cProg   := FunName()
   local fb101area:=getarea()
   Default cDscProCt := ''
   Private cDscItCot := cDscProCt
   Private _cCliPrc := ""
   Private _cLojPrc := ""
   Private _cTpPrc  := ""
   Private _lProspect := .F.
   Private _nQtde  := 1
   Private _nPrcUnit := 10
   Private _cOper  := ""
   Private _cTes  := ""
   Private _lPrc  := .T.
   Private _cTGet1     := Space(60)
   Private  _nTGet2    := 0
   Private lSldVirtual := .F.
   Private _cNumPed := ""
   Private _cNumItem := ""
   Private _nTamImp1 := 0
   Private _nTamMarg1 := 0
   Private _nTamImp2 := 0
   Private _nTamMarg2 := 0
   Private n108qtd   :=0
   Private _cReduz := ""//para levar a alíquota original para a tela de F3, quando houver redução ICMS.
   Private lPrivado:=.T.  // ch 53897
   IF Type("aCols") == "U"
      Private aCols       := {}
   endif
   Public _cRetProd  := &(ReadVar())
   Public _nRetPrc  := 0
   SX1->(DbSkip(-1))
   cPergOld := SX1->X1_GRUPO
   SX1->(DbSkip())
   //
   n108qtd:=GdFieldGet("Z8_QUANT")
   //
   do Case
      Case cProg == "FB108FAT" .or. cProg=="T1" .or. cProg=="FA108FAT" .or. cProg=="FS108FAT"  //  assis 060423-1613 - inclui a fs108FAT (rever com machado esta função )     ////Cotação de Vendas Bionexo ou via callcenter  --
         _lProspect := M->Z7_TPCLIEN == "P"
         _cCliPrc := M->Z7_CLIENTE
         _cLojPrc := M->Z7_LOJA
         _cOper  := "01"
         // -- Adicionado por alisson teles
         RegToMemory( 'SZ8', .T. /*lInclui*/, .T. /*lDic*/, /*lInIPad*/ )
         IF !_lProspect
            dbselectarea("SA1")
            DbSetOrder(1)
            dbSeek(xFilial("SA1") + _cCliPrc + _cLojPrc)
            _cTpPrc := SA1->A1_TIPO
            lPrivado:= (SA1->A1_SATIV1=='000002')  // CH 53897
         else
            dbselectarea("SUS")
            DbSetOrder(1)
            dbSeek(xFilial("SUS") + _cCliPrc + _cLojPrc)
            _cTpPrc := SUS->US_TIPO
         endif
      Case cProg == "MATA415"  // Orçamento de Venda
         _lProspect := !Empty(M->CJ_CLIENTE)
         _cOper  := GdFieldGet("CK_OPER")
         _cTes  := GdFieldGet("CK_TES")
         IF !_lProspect
            _cCliPrc := M->CJ_CLIENTE
            _cLojPrc := M->CJ_LOJA
            dbselectarea("SA1")
            DbSetOrder(1)
            dbSeek(xFilial("SA1") + _cCliPrc + _cLojPrc)
            _cTpPrc := SA1->A1_TIPO
            lPrivado:= (SA1->A1_SATIV1=='000002')  // CH 53897
         else
            _cCliPrc := M->CJ_PROSPE
            _cLojPrc := M->CJ_LOJPRO
            dbselectarea("SUS")
            DbSetOrder(1)
            dbSeek(xFilial("SUS") + _cCliPrc + _cLojPrc)
            _cTpPrc := SUS->US_TIPO
         endif
      Case cProg == "MATA410"  // Pedido de Venda
         _lProspect := .F.
         _cCliPrc := M->C5_CLIENTE
         _cLojPrc := M->C5_LOJACLI
         _cOper  := GdFieldGet("C6_OPER")
         _cTes  := GdFieldGet("C6_TES")
         dbselectarea("SA1")
         DbSetOrder(1)
         dbSeek(xFilial("SA1") + _cCliPrc + _cLojPrc)
         _cTpPrc := SA1->A1_TIPO
         _lPrc := !(M->C5_TIPO $ "D/B")
         lPrivado:= (SA1->A1_SATIV1=='000002')  // CH 53897
      Case cProg == "TMKA271"  // Callcenter de Venda
         lSldVirtual := .T.
         _cNumPed := M->UA_NUM
         _cNumItem:= GdFieldGet("UB_ITEM")
         _lProspect := .F.
         _cOper  := GdFieldGet("UB_OPER")
         _cTes  := GdFieldGet("UB_TES")
         IF !_lProspect
            _cCliPrc := M->UA_CLIENTE
            _cLojPrc := M->UA_LOJA
            dbselectarea("SA1")
            DbSetOrder(1)
            dbSeek(xFilial("SA1") + _cCliPrc + _cLojPrc)
            _cTpPrc := SA1->A1_TIPO
            lPrivado:= (SA1->A1_SATIV1=='000002')  // CH 53897
         else
            _cCliPrc := M->UA_PROSPE
            _cLojPrc := M->UA_LOJPRO
            dbselectarea("SUS")
            DbSetOrder(1)
            dbSeek(xFilial("SUS") + _cCliPrc + _cLojPrc)
            _cTpPrc := SUS->US_TIPO
         endif
      Case cProg == "CNTA100"  // Manutencao de Contratos
         _lProspect := .F.
         _cOper  := GdFieldGet("CNB_OPER")
         _cTes  := GdFieldGet("CNB_TS")
         _cCliPrc := M->CNA_CLIENT
         _cLojPrc := M->CNA_LOJACL
         dbselectarea("SA1")
         DbSetOrder(1)
         dbSeek(xFilial("SA1") + _cCliPrc + _cLojPrc)
         _cTpPrc := SA1->A1_TIPO
         lPrivado:= (SA1->A1_SATIV1=='000002')  // CH 53897
      Case cProg == "FB501TMK"//ORÇAMENTO RÁPIDO
         nLinha := _oGdSUB:nAT
         _lProspect := .F.
         _cCliPrc := _oCodCli:cText
         _cLojPrc := _oLojaCli:cText
         dbselectarea("SA1")
         DbSetOrder(1)
         dbSeek(xFilial("SA1") + _cCliPrc + _cLojPrc)
         _cTpPrc := SA1->A1_TIPO
         lPrivado:= (SA1->A1_SATIV1=='000002')  // CH 53897
         Otherwise
         _lPrc := .F.
   End case
   IF Empty(_cOper)
      _cOper := "01"
   endif
   _lRet := MarkCod()
   Pergunte(cPergOld,.F.)
   IF ValType(aHeadOld) == "A"
      aHeader := aHeadOld
      aCols   := aColsOld
   Endif
   restarea(fb101area)
Return _lRet
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ MarkCod  ³Autor ³Claudio Henrique Ferreira³ Data ³ 07/07/13³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Abre tela com as Estruturas para seleção                   ³±±
//±±³          ³ retornadas pelo filtro                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ Retorna um array                                           ³±±
//±±³          ³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
//±±³Utilizacao³ TRS - CAXIAS DO SUL -> Medilar                              ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³               ³                                            ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MarkCod ()
   // Assis em 15/05/2023 incluindo o Z8_descbio (descrição do produto na cotação) na barra superior da janela
   local cAlias   := Alias()
   Local cCad     := "Seleção de Produtos-15/05/2023 "
   Local _lRet  := .t.
   // ###################################################################################
   // Ajuste para mostrar a Descrição do produto para FAcilitar a /bsuca no filro.
   // Para não ficar movendo a janela  para o Lado.
   cDscItCot := iif(valtype(cDscItCot) ==  "U" , '',' PRODUTO :  ' + UPPER(cDscItCot))
   cCad  += cDscItCot
   // ###################################################################################
   private nOpc101 := 0
   Private _oBrowse
   Private _aSizeAut  := MsAdvSize()
   Private oDlgF3
   //Private _bConfirma := { || nOpc := 2, _cRetProd :=  SB1->B1_COD, _nRetPrc := __nValorPro , SlctPromo(), oDlgF3:End() }
   Private _bConfirma := { || conf101()}
   Private oPanel1
   Private oPanel2
   Private oPanel3
   Private oPanel4
   Private oTFont
   Private _nTamTela := _aSizeAut[5]
   Private aProd   := {}
   //Private _cTGet1 := Space(60)
   Private oQual
   Private oTButton1
   Private oTGet1
   Private oTGet2 := nil
   Private _nPosOrd := 2
   Private _cCodTab1:= ""
   Private _cCodTab2:= ""
   Private _cCodTab3:= ""
   Private _cCodTab4:= ""
   Private _cCodTab5:= ""
   Private _cCodTab6:= ""
   Private _cCodTab7:= ""
   Private _cCodTab8:= ""
   Private _cImposto:= ""
   Private _cImposto2:=""
   Private _cPreco := ""
   Private _cPreco1:= ""
   Private _cPreco2:= ""
   Private cRadio := ""
   Private cRadio2 := ""
   Private aTab := {{},{}}
   Private aTab2 := {{},{}}
   Private aItems := {}
   Private oRadPrd
   Private oSayPrd
   Private oRadPrd2
   Private oSayPrd2
   Private _oFont14N := TFont():New( "Arial",,14,,.T.,,,,,.f. )
   Private oSayPrc1
   Private oSayPrc2
   Private _oFotPrec := TFont():New( "Arial",,18,,.T.,,,,,.f. )
   Private _oFontpro := TFont():New( "Arial",,20,,.T.,,,,,.f. )
   Private _lbtpro := .T. //Adicionado Por Tiago Spadetto
   Private _oPromo
   Private _lcham  := .T.
   Private _aDados :={}
   DbSelectarea("DA0")
   DA0->(DbGoTop())
   DbSelectarea("DA1")
   DbSelectArea("SB2")
   DbSetOrder(1)
   DbSelectarea("SB1")
   SB1->(DbGoTop())
   IF !Empty(_cRetProd)
      dbselectarea("SB1")
      DbSetOrder(1)
      dbSeek(xFilial("SB1") + _cRetProd )
   Endif
   Define MsDialog oDlgF3 TITLE cCad From _aSizeAut[7],0 To _aSizeAut[6],_aSizeaut[5] OF oMainWnd PIXEL
   oTFont := TFont():New('Courier new',,16,.T.)
   //---------------------------------------Painel 1-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   oPanel1:= tPanel():New(01,01,"",oDlgF3,oTFont,.T.,,CLR_YELLOW,CLR_WHITE,_aSizeAut[5],((_aSizeaut[6]* 0.075)-1))
   oTButton1 := TButton():New((_aSizeAut[6]* 0.006),(_aSizeAut[5]* 0.123), "Buscar"   ,oPanel1, {|| _buscProd(@_oBrowse)}            ,(_aSizeAut[5]* 0.046019),(_aSizeAut[6]* 0.0214),,,.F.,.T.,.F.,,.F.,,,.F. )
   aItems:= {"Código","Descrição"}
   cCombo := aItems[_nPosOrd]
   oCombo := TComboBox():New((_aSizeAut[6]* 0.006),(_aSizeAut[5]* 0.00384),{|u|if(PCount()>0,cCombo:=u,cCombo)},aItems,(_aSizeAut[5]* 0.115),(_aSizeAut[6]* 0.026),oPanel1,,{|| _MudaOrd(@_oBrowse) },,,,.T.,,,,,,,,,'cCombo')
   // Campo com a chave de busca
   oTGet1 := TGet():New((_aSizeAut[6]* 0.0355),(_aSizeAut[5]* 0.00384),{|u|if(Pcount()>0,_cTGet1:=u,_cTGet1)},oPanel1,(_aSizeAut[5]* 0.115),(_aSizeAut[6]* 0.018),"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,{|| _buscProd(@_oBrowse)},.F.,.F.,,"_cTGet1",,,, )
   // Botão de Pesquisa
   oTButton2 := TButton():New( (_aSizeAut[6]* 0.006), (_aSizeAut[5]* 0.169), "Filtrar"   ,oPanel1,{ || _FiltProd(@_oBrowse)}             ,(_aSizeAut[5]* 0.046019),(_aSizeAut[6]* 0.0214),,,.F.,.T.,.F.,,.F.,,,.F. )
   oTButton3 := TButton():New( (_aSizeAut[6]* 0.0355),(_aSizeAut[5]* 0.123), "Limpa Filtro" ,oPanel1,{ || FBRESETA(@_oBrowse) }             ,(_aSizeAut[5]* 0.046019),(_aSizeAut[6]* 0.0214),,,,.T. )
   oTButton4 := TButton():New( (_aSizeAut[6]* 0.0355),(_aSizeAut[5]* 0.2500), "Ver Cadastro" ,oPanel1,{ || Processa( {||_Visual(SB1->B1_COD)}) }         ,(_aSizeAut[5]* 0.046019),(_aSizeAut[6]* 0.0214),,,,.T. )
   oTButton5 := TButton():New( (_aSizeAut[6]* 0.0355),(_aSizeAut[5]* 0.2956), "Ver Lotes"  ,oPanel1,{ || F4Lote(,,,"",SB1->B1_COD,SB1->B1_LOCPAD),_MudaOrd(@_oBrowse,.F.) } ,(_aSizeAut[5]* 0.046019),(_aSizeAut[6]* 0.0214),,,,.T. )
   oTButton6 := TButton():New( (_aSizeAut[6]* 0.0355),(_aSizeAut[5]* 0.3412), "Ver Preços"  ,oPanel1,{ || _VerPreco(), _MudaOrd(@_oBrowse,.F.) }        ,(_aSizeAut[5]* 0.046019),(_aSizeAut[6]* 0.0214),,,,.T. )
   oTButton7 := TButton():New( (_aSizeAut[6]* 0.0355),(_aSizeAut[5]* 0.4235), "Prod.Promo"  ,oPanel1,{ ||  Filtpromo(), FiltDados(SB1->B1_COD)}            ,(_aSizeAut[5]* 0.046019),(_aSizeAut[6]* 0.0214),,,,.T. )
   IF !_lPrc
      oTButton6:Disable()
      oTButton6:cCaption := FunName()
   endif
   //-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   //-----------------------------------------Painel 2----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   oPanel2:= tPanel():New(((_aSizeaut[6]* 0.075)+ 1),01,"",oDlgF3,oTFont,.T.,,CLR_YELLOW,CLR_WHITE,_aSizeAut[5], ((_aSizeaut[6]* 0.38)- 1))
   CriaBrowse()
   //-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   //-------------------------------------------Painel 4--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   oPanel3:= tPanel():New(((_aSizeaut[6]* 0.38)+ (_aSizeaut[6]* 0.076)),01,"",oDlgF3,oTFont,.T.,,CLR_YELLOW,CLR_WHITE,_aSizeAut[5],(_aSizeaut[6]* 0.04))
   oSayPrd := TSay():New(00       ,(_aSizeAut[5]* 0.23),{|| _cImposto },oPanel3,,,,,,.T.,,,(_aSizeAut[5]* 0.1534),(_aSizeaut[6]* 0.0266))
   oSayPrd2:= TSay():New((_aSizeaut[6]* 0.0266),(_aSizeAut[5]* 0.23),{|| _cImposto2},oPanel3,, _oFont14N,,,,.T., CLR_RED,,(_aSizeAut[5]* 0.1534),(_aSizeaut[6]* 0.0266))
   oSayPrc1:= TSay():New(00        ,00,{|| _cPreco1 },oPanel3,, _oFotPrec,,,,.T.,,,(_aSizeAut[5]* 0.23),(_aSizeaut[6]* 0.0355))
   oSayPrc2:= TSay():New((_aSizeaut[6]* 0.0266),00,{|| _cPreco2 },oPanel3,, _oFotPrec,,,,.T., CLR_RED,,(_aSizeAut[5]* 0.23),(_aSizeaut[6]* 0.0355))
   oTGet2 := TGet():New( (_aSizeaut[6]* 0.020),(_aSizeAut[5]* 0.36),{|u|if(Pcount()>0,_nTGet2:=u,_nTGet2)},oPanel3,(_aSizeAut[5]* 0.03838),(_aSizeaut[6]* 0.016),"@E 99,999,999.99999",{||ValidPrec()},0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"_nTGet2",,,, )
   oTGet2:Hide()
   oButton := TButton():New((_aSizeAut[6]* 0.018),(_aSizeAut[5]* 0.445019),'OK'   ,oPanel3,_bConfirma,(_aSizeAut[5]* 0.046019),(_aSizeAut[6]* 0.0214),,,,.T. )
   oButton := TButton():New((_aSizeAut[6]* 0.018),(_aSizeAut[5]* 0.399   ),'Cancelar' ,oPanel3,{ || nOpc101 := 0,oDlgF3:End() } ,(_aSizeAut[5]* 0.046019),(_aSizeAut[6]* 0.0214),,,,.T. )
   //-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   _MudaOrd(@_oBrowse,.F.)
   oTGet1:SetFocus()
   ACTIVATE MSDIALOG oDlgF3
   DbSelectArea("SB1")
   SET FILTER TO
   DBGOTOP()
   //DBSETORDER(1)
   //DBSEEK(XFILIAL("SB1")+_cRetProd)
   DbSelectArea(cAlias)
   If nOpc101 == 2
      if FWIsInCallStack('U_FB108FAT') .OR. FWIsInCallStack('U_FA108FAT')    .or. FWIsInCallStack('U_FS108FAT')   //  assis 060423-1613 - inclui a fs108FAT (rever com machado esta função )
         u_vz8prod(_cRetProd)   // MACHADO - LEEF - 13/09/19       mostra avisos quando chamado da cotação bionexo/apoio.
      endif
      Return _lRet
   EndIf
Return .F.
static function conf101
   if lPrivado
      //Incluida validação B1_MTISS (fhelfer - 27/05/2021)
      if "P"$SB1->B1_COD .And. SB1->B1_MTISS == "N"
         alert("Segmento Privado Não Cota Itens 'P'")
         return .f.
      endif
   endif
   nOpc101 := 2
   _cRetProd :=  SB1->B1_COD
   _nRetPrc := __nValorPro
   SlctPromo()
   oDlgF3:End()
return
Static Function CriaBrowse()
   // Cria browse
   _oBrowse := TCBrowse():New( 0,0,(_aSizeAut[5]*0.502),((_aSizeaut[6]* 0.20)- 1),,{},{},oPanel2,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
   // -----------------------------------
   // Cria parametros do filtro - chamado 46965 - machado
   cCpofil := "B1_FILIAL"
   cTopFun := "xFilial('SB1')"
   cBotFun := cTopFun
   // Define o filtro
   _oBrowse:SetFilter(cCpoFil, &cTopFun, &cBotFun)
   // -----------------------------------
   _oBrowse:bLDblClick  := _bConfirma
   //_oBrowse:bChange  := {|| }
   // Adiciona colunas
   dbselectarea("SB2")
   _oBrowse:AddColumn(TCColumn():New("Código"    ,{||SB1->B1_COD }                ,"@S10",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oBrowse:AddColumn(TCColumn():New("Descrição"     ,{||SB1->B1_DESC}                ,"@!",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oBrowse:AddColumn(TCColumn():New("Classe"     ,{|| FBuscaCPO("SZ4",1,xFilial("SZ4") + SB1->B1_MCLASSE,"Z4_DESC") }   ,"@S30",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oBrowse:AddColumn(TCColumn():New("SubClasse"     ,{|| FBuscaCPO("SZ5",1,xFilial("SZ5") + SB1->B1_MSUBCLA,"Z5_DESC") }   ,"@S20",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oBrowse:AddColumn(TCColumn():New("Disponível"    ,{|| (SB2->(DbSeek(xFilial("SB2") + SB1->(B1_COD+B1_LOCPAD))), SaldoSB2() ) } ,"@e 999,999,999.99 ",,,"RIGHT",,.F.,.F.,,,,.F.,))
   DA0->(MsSeek(xFilial("DA0")))
   While !DA0->(Eof()) .and. DA0->DA0_FILIAL == xFilial("DA0")
      IF DA0->DA0_MF3 == "S"
         If DA0->DA0_CODTAB == "004"
            bListPrc := &('{| | FBuscaCPO("DA1",1,xFilial("DA1") + "' + DA0->DA0_CODTAB + '" + SB1->B1_COD,"DA1_PRCVEN") }')
            _oBrowse:AddColumn(TCColumn():New("Tabela "+DA0->DA0_CODTAB + " - "+Alltrim(DA0->DA0_MDESF3), bListPrc ,"@e 999,999.99999",,,"RIGHT",,.F.,.F.,,,,.F.,))
         Endif
      Endif
      DA0->(DbSkip())
   End
   _oBrowse:AddColumn(TCColumn():New("Fabricante"     ,{||SB1->B1_CODFAB }                  ,"@!",,,"LEFT",,.F.,.F.,,,,.F.,))
   DA0->(DbGoTop())
   While !DA0->(Eof()) .and. DA0->DA0_FILIAL == xFilial("DA0")
      IF DA0->DA0_MF3 == "S"
         If DA0->DA0_CODTAB <> "004"
            bListPrc := &('{| | FBuscaCPO("DA1",1,xFilial("DA1") + "' + DA0->DA0_CODTAB + '" + SB1->B1_COD,"DA1_PRCVEN") }')
            _oBrowse:AddColumn(TCColumn():New("Tabela "+DA0->DA0_CODTAB + " - "+Alltrim(DA0->DA0_MDESF3), bListPrc ,"@e 999,999.99999",,,"RIGHT",,.F.,.F.,,,,.F.,))
         Endif
      Endif
      DA0->(DbSkip())
   End
   _oBrowse:AddColumn(TCColumn():New("UM"       ,{||SB1->B1_UM}   ,,,,"LEFT",,.F.,.F.,,,,.F.,))
   _oBrowse:AddColumn(TCColumn():New("Fator"      ,{||SB1->B1_CONV}  ,,,,"RIGHT",,.F.,.F.,,,,.F.,))
   _oBrowse:AddColumn(TCColumn():New("2ª UM"      ,{||SB1->B1_SEGUM}  ,,,,"LEFT",,.F.,.F.,,,,.F.,))
   _oBrowse:bChange := {||FiltDados(SB1->B1_COD)}
   if !empty(_cRetProd)
      dbselectarea("SB1")
      dbseek(xFilial("SB1")+_cRetProd)
   endif
Return
Static Function _VerPreco()
   local vparea:=getarea()
   Private n5ValCur:=0       // variavel utilizada pelo T11.
   Private c5TpVndn:='01'    // variavel utilizada pelo T11.
   aFxPrecos:=u_t11('BIO', '00', sb1->b1_cod,m->z7_cliente,m->z7_loja, M->Z7_TPCLIEN, m->z7_UFCLI, n108qtd )
   restarea(vparea)
Return aFxPrecos
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ _MudaOrd   ³ Autor ³ Felipe S. Raota            ³ Data ³ 18/04/13 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Muda ordem da lista.                                              ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB103TMK                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function _MudaOrd(oObj,lRepos)
   Default lRepos := .T.
   Do Case
      Case cCombo == "Código"
         dbselectarea("SB1")
         DbSetOrder(1)
         _nPosOrd := 1
      Case cCombo == "Descrição"
         dbselectarea("SB1")
         DbSetOrder(3)
         _nPosOrd := 2
      Case cCombo == "Descrição Genérica"
         SB1->(DbOrderNickName("DESCGEN"))
         _nPosOrd := 3
   Endcase
   _cTGet1 := Space(60)
   IF lRepos
      SB1->(DbGoTop())
   endif
   oObj:DrawSelect()
   oObj:Refresh()
Return
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ _buscProd ³ Autor³      Claudio Henrique Ferreira³ Data ³ 07/07/13³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Busca o produto informado no campo chave                          ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ |FB101EST                                                         ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function _buscProd(oObj)
   Do Case
      Case _nPosOrd == 1
         dbselectarea("SB1")
         DbSetOrder(1)
      Case _nPosOrd == 2
         SB1->(DbSetOrder(3))
         //Case _nPosOrd == 3
         //SB1->(DbOrderNickName("DESCGEN"))
   Endcase
   dbselectarea("SB1")
   dbSeek(xFilial("SB1") + Alltrim(_cTGet1) )
   oObj:DrawSelect()
   oObj:Refresh()
Return
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ _Visual    ³ Autor ³ Felipe S. Raota            ³ Data ³ 18/04/13 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Busca o cliente informado no campo chave                          ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB104FAT                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function _Visual(_cProd)
   dbselectarea("SB1")
   DbSetOrder(1)
   If dbSeek( xFilial("SB1") + _cProd )
      AxVisual("SB1",SB1->(RecNo()),2)
   Endif
   _MudaOrd(@_oBrowse,.F.)
Return
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ _FiltProd ³ Autor ³ Claudio Henrique Ferreira³ Data ³ 07/07/13³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Busca o produto informado no campo chave                          ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ |FB103PCP                                                         ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function _FiltProd(oObj)
   dbSelectArea( "SB1" )
   Do Case
         // leef - machado - ch 65325 - 17/04/23 - inclusao da filial na query.
      Case _nPosOrd == 1
         SET FILTER TO &("@B1_COD LIKE '%"+Alltrim(_cTGet1)+"%' AND B1_FILIAL='"+XFILIAL("SB1")+"'")
      Case _nPosOrd == 2
         SET FILTER TO &("@B1_DESC LIKE '%"+Alltrim(_cTGet1)+"%' AND B1_FILIAL='"+XFILIAL("SB1")+"'")
         // Case _nPosOrd == 3
         // SET FILTER TO &("@B1_MDESCGE LIKE '%"+Alltrim(_cTGet1)+"%'")
   Endcase
   SB1->(DbGoTop())
   oObj:DrawSelect()
   oObj:Refresh()
Return
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ FBRESETA() ³ Autor ³ ³Claudio Henrique Ferreira³ Data ³ 07/07/13³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Busca o produto informado no campo chave                          ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ |FB103PCP                                                         ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FBRESETA(oObj)
   dbSelectArea( "SB1" )
   SET FILTER TO
   SB1->(DbGoTop())
   oObj:DrawSelect()
   oObj:Refresh()
Return
///*/{Protheus.doc} Filtpromo
//(Função Respinsável por fazer o Filtro/restaurar o browse quando o botão "prod.promo" é apertado)
//@type function
//@author Tiago Spadetto dos Santos
//@since 01/02/2017
//@version 1.0
///*/
Static Function Filtpromo ()
   Local nI
   Local aProdPromo := {}
   Local cFiltro := ""
   Local cTeste := ""
   dbSelectArea('SB1')
   cQuery := " SELECT SZJ.ZJ_PRODUTO " + CRLF
   cQuery += " FROM " + RetSqlName( 'SB1' ) + " SB1" +CRLF
   cQuery += " INNER JOIN " + RetSqlName( 'SZJ' ) + " SZJ" + CRLF
   cQuery += "  ON SZJ.ZJ_PRODUTO = SB1.B1_COD " +CRLF
   cQuery += "  AND SZJ.ZJ_FILIAL = '" + xFilial( "SZJ" ) + "' " + CRLF
   cQuery += " WHERE SZJ.D_E_L_E_T_ = '' " + CRLF
   cQuery += "  AND SB1.D_E_L_E_T_ = '' " + CRLF
   cQuery += "  AND SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' " + CRLF
   cQuery += "  AND SZJ.ZJ_DTINI <= '" + DTOS( MsDate() ) + "' " + CRLF
   cQuery += "  AND SZJ.ZJ_DTFIM >= '" + DTOS( MsDate() ) + "' " + CRLF
   //MemoWrite( "C:\Temp\query_pRODpROMO.TXT", cQuery )
   aProdPromo := U_QRY2ARRAY( cQuery )
   For nI := 1 to len(aProdPromo)
      cTeste := "B1_COD = '" +  Alltrim(aProdPromo[nI,1]) + "' "
      if nI == len(aProdPromo)
         cFiltro += cTeste
      Else
         cFiltro += cTeste +".Or. "
      EndIF
   Next nI
   If _lbtpro
      SET FILTER TO  &(cFiltro)
   Else
      SET FILTER TO
   EndIf
   _lbtpro := !_lbtpro
   SB1->(DbGoTop())
   _oBrowse:DrawSelect()
   _oBrowse:Refresh()
Return
///*/{Protheus.doc} FiltDados
//(Função Responsável por fazer o filtro da Dados que vão atualizar o Browse de Datalhes da Promoção)
//@type function
//@author Tiago Spadetto dos Santos
//@since 01/02/2017
//@version 1.0
//@param cProduto, character, (Produto em foco no Browse principal atualmente )
//@return ${return}, ${return_description}
///*/
Static Function FiltDados(cProduto)
   Local cQuery := ""
   cQuery := " SELECT " +CRLF
   cQuery += "  SZJ.ZJ_PROMO," +CRLF
   cQuery += "  SZI.ZI_DESC," +CRLF
   cQuery += "  SZJ.ZJ_ITEM," +CRLF
   cQuery += "  SZJ.ZJ_LOTECTL," +CRLF
   cQuery += "  SZJ.ZJ_DTVALID," +CRLF
   cQuery += "   SZJ.ZJ_QUANT," +CRLF
   cQuery += "  SZJ.ZJ_PRECO," +CRLF
   cQuery += "  SZJ.ZJ_DESCONT," +CRLF
   cQuery += "  SZJ.ZJ_DTINI," +CRLF
   cQuery += "  SZJ.ZJ_DTFIM," +CRLF
   cQuery += "  SZJ.ZJ_OBS" +CRLF
   cQuery += " FROM " + RetSqlName('SZJ') + " SZJ" +CRLF
   cQuery += "  INNER JOIN " + RetSqlName('SZI') + " SZI" +CRLF
   cQuery += "  ON SZI.ZI_FILIAL = '" + xFilial( "SZI" ) + "'" + CRLF
   cQuery += "  AND SZI.ZI_CODIGO = SZJ.ZJ_PROMO" + CRLF
   cQuery += " WHERE SZJ.ZJ_PRODUTO = '" + Alltrim(cProduto) + "' "+ CRLF
   cQuery += "  AND SZJ.ZJ_FILIAL = '" + xFilial( "SZJ" ) + "'" + CRLF
   cQuery += "  AND SZJ.D_E_L_E_T_ = '' " + CRLF
   cQuery += "  AND SZI.D_E_L_E_T_ = '' " + CRLF
   cQuery += "  AND SZI.D_E_L_E_T_ = '' " + CRLF
   cQuery += "  AND SZJ.ZJ_DTINI <= '" + DTOS( MsDate() ) + "' " + CRLF
   cQuery += "  AND SZJ.ZJ_DTFIM >= '" + DTOS( MsDate() ) + "' " + CRLF
   //MemoWrite( "C:\Temp\query_Promo.TXT", cQuery )
   _aDados := aClone(U_QRY2ARRAY( cQuery ))
   IF Empty(_aDados)
      AADD(_aDados,{"","","","","","","","","","",""})
   EndIf
   If _lcham
      BrowsePromo()
   Else
      _oPromo:SetArray(_aDados)
      _oPromo:DrawSelect()
      _oPromo:Refresh()
   EndIf
   _lCham := .F.
Return
Static Function BrowsePromo()
   oPanel3:= TPanel():New(((_aSizeaut[6]* 0.275)+ 1),01,"",oDlgF3,oTFont,.T.,,CLR_YELLOW,CLR_WHITE,_aSizeAut[5], ((_aSizeaut[6]* 0.179)- 1))
   _oSayPromo:= TSay():New(00,(_aSizeAut[5]* 0.15),{||"PROMOÇÕES ATIVAS"},oPanel3,,_oFontPro,,,,.T.,,,(_aSizeAut[5]* 0.20),(_aSizeaut[6]* 0.0266))
   _oPromo  := TCBrowse():New( (_aSizeaut[6]* 0.029),0,(_aSizeAut[5]*0.502),(_aSizeaut[6]* 0.15),,{},{},oPanel3,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
   //_oPromo:bLDblClick  := _bConfirma
   _oPromo:AddColumn(TCColumn():New("Promoção"  , {|| _aDados[_oPromo:nAt,01] },"@!",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oPromo:AddColumn(TCColumn():New("Descrição" , {|| _aDados[_oPromo:nAt,02] },"@!",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oPromo:AddColumn(TCColumn():New("Item"   , {|| _aDados[_oPromo:nAt,03] },"@!",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oPromo:AddColumn(TCColumn():New("Lote"   , {|| _aDados[_oPromo:nAt,04] },"@!",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oPromo:AddColumn(TCColumn():New("Data Valid"  , {|| _aDados[_oPromo:nAt,05] },"@!",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oPromo:AddColumn(TCColumn():New("Quantidade" , {|| _aDados[_oPromo:nAt,06] },"@R 999,999,999",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oPromo:AddColumn(TCColumn():New("Preço"  , {|| _aDados[_oPromo:nAt,07] },"@R 999,999,999.9999",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oPromo:AddColumn(TCColumn():New("Desconto"  , {|| _aDados[_oPromo:nAt,08] },"@R 999,999,999.9999",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oPromo:AddColumn(TCColumn():New("Data Inicio" , {|| _aDados[_oPromo:nAt,09] },"@!",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oPromo:AddColumn(TCColumn():New("Data Fim"  , {|| _aDados[_oPromo:nAt,10] },"@!",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oPromo:AddColumn(TCColumn():New("OBS"   , {|| _aDados[_oPromo:nAt,11] },"@!",,,"LEFT",,.F.,.F.,,,,.F.,))
   _oPromo:SetArray(_aDados)
   _oPromo:Refresh()
Return
User function GeraPreco()
   if valtype(__nValorPro)=="U"
      __nValorPro:=0
   endif
Return __nValorPro
User Function AtlMarg(cRotina)
   Local nRet :=0
   If __nValorPro <> 0
      Do Case
         Case cRotina== "TMKA271"
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK('TMKA271','1')
            Else
               nRet:= 0
            EndIf
         Case cRotina == 'MATA410'
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK('MATA410','1')
            Else
               nRet:= 0
            EndIf
         Case cRotina == "CNTA120"
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK('CNTA121','1') // machado 18/02/22 ch 59527 mudou de cnta120 para cnta121
            Else
               nRet:= 0
            EndIf
         Case cRotina == "CNTA100"
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK('CNTA100','1')
            Else
               nRet:= 0
            EndIf
         Case cRotina == 'FB108FAT'
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK('FB108FAT','1')
            Else
               nRet:= 0
            EndIf
         Case cRotina == 'FS108FAT'
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK('FS108FAT','1')   // Assis 060423 Sintese
            Else
               nRet:= 0
            EndIf
      EndCase
   Else
      nRet:= 0
   EndIf
Return nRet
User Function AtlMPerc(cRotina)
   Local nRet
   If __nValorPro <> 0
      Do Case
         Case cRotina== "TMKA271"
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK(  , , , 'UB_MPERCS' )
            Else
               nRet:= 0
            EndIf
         Case cRotina == "MATA410"
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK('MATA410','2')
            Else
               nRet:= 0
            EndIf
         Case cRotina == "CNTA120"
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK('CNTA121','2') // machado 18/02/22 ch 59527 mudou de cnta120 para cnta121
            Else
               nRet:= 0
            EndIf
         Case cRotina == "CNTA100"
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK('CNTA100','2')
            Else
               nRet:= 0
            EndIf
         Case cRotina == 'FB108FAT'
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK('FB108FAT','2')
            Else
               nRet:= 0
            EndIf
         Case cRotina == 'FS108FAT'
            If EXISTBLOCK('FB904TMK')
               nRet:= U_FB904TMK('FS108FAT','1')   // Assis 060423 Sintese
            Else
               nRet:= 0
            EndIf
      EndCase
   Else
      nRet:= 0
   EndIf
Return nRet
Static Function ValidPrec()
   If _nTGet2 != 0
      __nValorPro:= _nTGet2
   Else
      __nValorPro:= 0
   EndIf
Return
Static Function SlctPromo()
   Local  cPromo   := ""
   Local  cItem       := ""
   Local   cLote    := _aDados[_oPromo:nAt,4]
   Local  cProduto := ""
   Local   cRotina  := FunName()
   Local  nValorTotal := 0
   Local   lPromo := .F.
   dbselectarea("SZJ")
   DbSetorder(1)
   cProduto:= SB1->B1_COD
   cPromo := _oPromo:aArray[_oPromo:nAt,1]
   cItem  := _oPromo:aArray[_oPromo:nAt,3]
   If  cPromo == ""
      oDlgF3:End()
   Else
      If MsgYesNo("Deseja Selecionar os Dados da Promoção " + _aDados[_oPromo:nAt,01] + " ?","Atenção" )
         lPromo := .T.
      Else
         lPromo := .F.
      Endif
   EndIf
   If lPromo
      dbselectarea("SZJ")
      dbSeek( xFilial( "SZJ" ) + cPromo + cItem + cProduto + cLote)
      Do Case
         Case cRotina == "TMKA271"
            GDFieldPut ("UB_DTVALID",SZJ->ZJ_DTVALID,n)
            GDFieldPut ("UB_LOTE" ,SZJ->ZJ_LOTECTL,n)
            GDFieldPut ("UB_DESC" ,SZJ->ZJ_DESCONT,n)
            GDFieldPut ("UB_PROMO" ,SZJ->ZJ_PROMO,n)
            __nValorPro := SZJ->ZJ_PRECO
            GetDRefresh()
         Case cRotina == 'MATA410'
            GDFieldPut ("C6_LOTECTL" ,SZJ->ZJ_LOTECTL,n)
            GDFieldPut ("C6_DTVALID ",SZJ->ZJ_DTVALID,n)
            GDFieldPut ("C6_DESCONT" ,SZJ->ZJ_DESCONT,n)
            GDFieldPut ("C6_VALOR"   ,nValorTotal,n)
            GDFieldPut ("C6_PROMO" ,SZJ->ZJ_PROMO,n)
            __nValorPro := SZJ->ZJ_PRECO
            GetDRefresh()
            Otherwise
            __nValorPro := SZJ->ZJ_PRECO
      EndCase
   Else
      Do Case
         Case cRotina == "TMKA271"
            GDFieldPut( "UB_DTVALID", CTOD( "" ),   n )
            GDFieldPut( "UB_LOTE" , "",    n )
            GDFieldPut( "UB_DESC" , 0,    n )
            GDFieldPut( "UB_PROMO" , "",    n )
            __nValorPro := 0
            GetDRefresh()
         Case cRotina == 'MATA410'
            GDFieldPut( "C6_LOTECTL" , "", n)
            GDFieldPut( "C6_DTVALID" , CTOD( "" ), n)
            GDFieldPut( "C6_DESCONT" , 0, n)
            GDFieldPut( "C6_VALOR"   , 0,  n)
            GDFieldPut( "C6_PROMO"  , "",  n)
            __nValorPro := 0
            GetDRefresh()
         Case cRotina == 'FB501TMK'
            //FAZ NADA
            Otherwise
            __nValorPro := _nTGet2
      EndCase
      oDlgF3:End()
      If empty(__nValorPro)
         __nValorPro := _nTGet2
      EndIf
   EndIf
Return
