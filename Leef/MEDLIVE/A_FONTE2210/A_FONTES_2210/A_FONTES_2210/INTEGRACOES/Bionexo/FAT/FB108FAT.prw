//{IX} ================================================================================
//{IX} 000051 = User Function FB108FAT   // 21/12/21
//{IX} 000115 = Static Function MenuDef()
//{IX} 000141 = User Function f108fat(cAliasCota, nRec, nOpc )
//{IX} 000378 = Static Function AlterObj()
//{IX} 000389 = Static Function getProgP()
//{IX} 000415 = Static Function valid108(nOpc, cLiber)
//{IX} 000441 = Static Function LocProd(aHead,aColsIt,nIt)
//{IX} 000635 = Static Function grava108(nOpc, cLiber)
//{IX} 000765 = User Function _VldPrCl()
//{IX} 000799 = Static Function fValidCPO( nTipo, cAlias, cObj, nOpc )
//{IX} 000836 = User Function f108conf()
//{IX} 000885 = User Function f108atua()
//{IX} 000899 = User Function f108resp()
//{IX} 000913 = User Function f108Mass()
//{IX} 001034 = Static Function Disp()
//{IX} 001045 = Static Function _criaCPO(aCPO)
//{IX} 001059 = Static Function _criaArq()
//{IX} 001126 = Static Function grvMassa()
//{IX} 001176 = User Function lfAviso(pTxt)  // apresenta tela com aviso (MEMO)
//{IX} 001187 = user function vz8prod(cprod)  // apresenta validações para o codigo do produto
//{IX} 001230 = static function FaixaOk  // valida a faixa de preco do cliente
//{IX} 001283 = User Function ToCCN(pCodBion)
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"                                         //  FONTE COM CALCVALS - 10/07/20
//#INCLUDE "TRSINCLUDE.CH"
#INCLUDE "FWMVCDEF.CH"
#define ln chr(13)+chr(10)
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  aFB108FAT aAutor aLucas A. Maffazioli         aData a29/05/15  ³±a
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   aTRS              ³Contato alucas.maffazioli@totvs.com.br         ³±a
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao aTela de manutenção de Cotação de Vendas                           ³±a
//±±a         a                                                                  ³±a
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       aEspecifico para cliente Medilar                                   ³±a
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  a Data  aManutencao Efetuada                                      ³±a
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±a         a /  /  a                                                         ³±a
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FB108FAT
   Local nRefreTela := 60 // Tempo de Refres em segundos
   Private lEnd   := .F.
   Private oMBrowse  := FWMBrowse():New()
   Private cCadastro := "Cotação de Vendas Bionexo - 20/09/2022"
   //
   Private PATH_XML   := GETMV("FB_FDXML")
   Private PROX_DIA   := 3
   Private TRB_EXP    := "B1_MEXPORT"
   Private COTA_COD   := "Z7_COD"
   Private CSTR001    := "Cotacao Pendente de Verificacao"
   Private CSTR002    := "Cotacao Aguardando Aprovacao"
   Private CSTR003    := "Cotacao Aguardando Confirmacao"
   Private CSTR004    := "Cotacao Respondida"
   Private CSTR005    := "Cotacao Expirada"
   Private ERRORP     := "logs\"
   //-----------------------------------------
   // variaveis utilizadas pelo T11 e CalcVals
   Private n5ValCur  := 0
   Private c5TpVndn  := '01'
   Private nbPrMinCad:= 0
   Private nbTotal   := 0
   Private cAvisos   := ""
   Private lPrivado  := .T.       // CH 53897
   //-----------------------------------------
   //IF RETCODUSR()=='000427'  // MACHADO usado apenas na transição de formato de retorno de confirmação.
   //   IF MsgNoYes ( "Executar ?", "Carga ub_cotcli")
   //      cquery:="UPDATE SUB010 SET UB_COTCLI=UA_CODBION, UB_PRDCLI=Z8_PRODBIO"
   //      cquery+=" FROM SUB010 UB"
   //      cquery+=" INNER JOIN SUA010 UA ON (UB_FILIAL=UA_FILIAL AND UB_NUM=UA_NUM AND UA.D_E_L_E_T_<>'*')"
   //      cquery+=" INNER JOIN SZ8010 Z8 ON (UB_FILIAL=Z8_FILIAL AND UB_CODBIO=Z8_COD AND UB_PRODUTO=Z8_PROD AND UB_SEQBIO=Z8_SEQ AND Z8.D_E_L_E_T_<>'*')"
   //      cquery+=" WHERE UB_CODBIO<>'' AND UB_COTCLI=''"
   //      cquery+=" AND UB.D_E_L_E_T_<>'*'"
   //      TCSQLExec(cquery)
   //      alert('terminou')
   //   endif   
   //endif
   //
   INCLUI := .F.
   ALTERA := .F.
   //-----------------
   ADD LEGEND DATA "(SZ7->Z7_STATUS $ '1,2,3' .and. MSDATE() > SZ7->Z7_DTVENC) .or. (SZ7->Z7_STATUS $ '1,2,3' .and. MSDATE() == SZ7->Z7_DTVENC .and. Left(Time(),5) > SZ7->Z7_HRVENC)" ;
   COLOR "BR_PRETO"    TITLE CSTR005 OF oMBrowse // "Cotacao Expirada"
   //-----------------
   ADD LEGEND DATA "SZ7->Z7_STATUS == '1' .and. (MSDATE() < SZ7->Z7_DTVENC .or. (MSDATE() == SZ7->Z7_DTVENC .and. Left(Time(),5) < SZ7->Z7_HRVENC))" ;
   COLOR "BR_AMARELO"  TITLE CSTR001 OF oMBrowse // "Cotacao Pendente de Verificacao"
   //-----------------
   ADD LEGEND DATA "SZ7->Z7_STATUS == '2' .and. (MSDATE() < SZ7->Z7_DTVENC .or. (MSDATE() == SZ7->Z7_DTVENC .and. Left(Time(),5) < SZ7->Z7_HRVENC))" ;
   COLOR "BR_AZUL"     TITLE CSTR002 OF oMBrowse // "Cotacao Aguardando Aprovacao"
   //-----------------
   ADD LEGEND DATA "SZ7->Z7_STATUS == '3' .and. (MSDATE() < SZ7->Z7_DTVENC .or. (MSDATE() == SZ7->Z7_DTVENC .and. Left(Time(),5) < SZ7->Z7_HRVENC))" ;
   COLOR "BR_VERDE"    TITLE CSTR003 OF oMBrowse // "Cotacao Aguardando Confirmacao"
   //-----------------
   ADD LEGEND DATA "SZ7->Z7_STATUS == '4' ";
   COLOR "BR_VERMELHO" TITLE CSTR004 OF oMBrowse // "Cotacao Respondida"
   //-----------------
   oMBrowse:SetMenuDef("FB108FAT")
   oMBrowse:SetAlias("SZ7")
   oMBrowse:SetDescription( cCadastro )
   oMBrowse:SetFilterDefault("SZ7->Z7_ORIGEM = 'B'")
   oMBrowse:DisableDetails()
   oMBrowse:SetTimer( {|| oMBrowse:Refresh() }, nRefreTela * 1000 )
   oMBrowse:Activate()
Return
Static Function MenuDef()
   Local aRotina := {}
   ADD OPTION aRotina TITLE "Pesquisar"          ACTION  "AxPesqui"   OPERATION 1 ACCESS 0
   ADD OPTION aRotina TITLE "Visualizar"         ACTION  "u_f108fat"  OPERATION 2 ACCESS 0
   ADD OPTION aRotina TITLE "Incluir"            ACTION  "u_f108fat"  OPERATION 3 ACCESS 0
   ADD OPTION aRotina TITLE "Alterar"            ACTION  "u_f108fat"  OPERATION 4 ACCESS 0
   ADD OPTION aRotina TITLE "Excluir"            ACTION  "u_f108fat"  OPERATION 5 ACCESS 0
   ADD OPTION aRotina TITLE "Confirma Cotação"   ACTION  "u_f108conf" OPERATION 4 ACCESS 0
   ADD OPTION aRotina TITLE "Enviar Resposta"    ACTION  "u_f108resp" OPERATION 4 ACCESS 0
   ADD OPTION aRotina TITLE "Atualiza Cotação"   ACTION  "u_f108atua" OPERATION 3 ACCESS 0
   ADD OPTION aRotina TITLE "Aprova em Massa"    ACTION  "u_f108Mass" OPERATION 4 ACCESS 0
   ADD OPTION aRotina TITLE "Gera/Atualiza CCN"  ACTION  'u_TOCCN("SZ7","",.f.)'    OPERATION 2 ACCESS 0
Return aRotina
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    af108fat(nOpc)  aAutor aLucas A. Maffazioli    aData a28/05/15 ³±a
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição aTela de modificação. Composta de Cabeçalho e grid.                ³±a
//±±a         anOpc = 4 (Altera e inclui itens)                                  ³±a
//±±a         a                                                                  ³±a
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       aFB108FAT                                                          ³±a
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function f108fat(cAliasCota, nRec, nOpc )
   Local cTitulo  := cCadastro
   Local bInit  := {|| }
   Local bValid  := {|| }
   Local aCoord  := {}
   Local aBntAdic  := {}
   //Local aPrompts  := {"Itens da Cotação"}
   Local cDescBio := ""
   Local oOK   := LoadBitmap( GetResources(), "BR_VERDE" )
   Local oNO   := LoadBitmap( GetResources(), "BR_VERMELHO" )
   Local oSemV := LoadBitmap( GetResources(), "BR_AZUL" )
   Local oVenc := LoadBitmap( GetResources(), "BR_AMARELO" )
   Local lLiber := .F.
   Local lContinua   := .T.
   LOCAL _X:=0
   Private oSize    := nil
   Private oDlg1    := nil
   Private oEnchBox  := nil
   Private oGetDados1:= nil
   Private oEnchoice := nil
   Private oFolder1  := nil
   Private oGridIt   := nil
   Private oGridProg := nil
   Private oTMltget1 := nil
   Private aHeadIt   := {}
   Private aColsit   := {}
   Private aHeadProg := {}
   Private aColsProg := {}
   Private aHeader   := {}
   Private aCols   := {}
   Private aTrocaF3  := {}
   Private _aCpoOk   := {} // -- campos a serem apresentados em tela como enchoice
   Private _aAlterOk := {} // -- campos a serem alterados em tela como enchoice
   Private nStyle    :=  0
   Private AvisoFx   := {}   // memoria pra dar aviso apenas uma vez (pedido por Cleiton 25/10/19)
   Private filsz8    :=xfilial("SZ8")
   SZF->(dbGoTop())
   dbSetorder(1)
   IF nOpc == 3
      INCLUI := .T.
      ALTERA := .F.
   endif
   IF nOpc == 4
      INCLUI := .F.
      ALTERA := .T.
   endif
   if INCLUI .OR. ALTERA
      lContinua := rlock()
   endif
   //-- semaforo para alteracao de registro
   If !lContinua
      MsgStop('Cotação sendo alterada por outro usuário aguarde!')
      Return
   EndIf
   IF nOpc == 5  .AND. SZ7->Z7_IMPORT!= 'N'
      MsgStop("Cotações importadas BIONexo não podem ser excluidas.")
      Return
   ENDIF
   IF ALTERA .and. ((MSDATE() > SZ7->Z7_DTVENC) .or. (MSDATE() == SZ7->Z7_DTVENC .and. Left(Time(),5) > SZ7->Z7_HRVENC))
      MsgStop("Cotações vencidas não podem ser alteradas.")
      Return
   Endif
   // -- inicia variaveis de memoria
   RegToMemory( "SZ7", INCLUI  /*lInclui*/, .T. /*lDic*/, /*lInIPad*/ )
   IF M->Z7_STATUS == "3"
      lLiber := .T.
   Endif
   IF M->Z7_TPCLIEN == 'P'
      aTrocaF3 := {{"Z7_CLIENTE","SUS"}}
      lPrivado:=.T.
   else
      aTrocaF3 := {{"Z7_CLIENTE","SA1"}}
      lPrivado := (posicione("SA1",1,xFilial("SA1")+m->z7_cliente+m->z7_loja, "A1_SATIV1" )=='000002')  // CH 53897
      //alert(if(lPrivado,"Privado","Outros"))
   endif
   // -- validacoes de grid
   if nOpc == 3 .or. nOpc == 4
      nStyle := GD_INSERT+GD_UPDATE+GD_DELETE
   endIf
   IF nOpc == 4 .and. M->Z7_IMPORT == "S"
      nStyle := GD_UPDATE
   endif
   // -- monta acols para geracao de grid
   aHeadIt   := aClone( fValidCPO(1,"SZ8","ENCHOICE",nOpc))
   aHeadProg := {"ZF_SEQ","ZF_DTENTR","ZF_QUANT"}
   aHeadIt   := U_GeraHead( "SZ8", .T., , aHeadIt )
   aHeadProg := U_GeraHead( "SZF", .T., , aHeadProg )
   nposst:=0
   IF INCLUI
      aColsit := U_GeraCols( "SZ8", 1, xFilial( "SZ8" )+M->Z7_COD, ".F." , aHeadIt, .F., .T., .F.)
   else
      aColsit := U_GeraCols( "SZ8", 1, xFilial( "SZ8" )+M->Z7_COD,;
      "SZ8->(Z8_FILIAL+ Z8_COD) = '"+xFilial("SZ8")+M->Z7_COD+"'", aHeadIt, .F., .T., .F.)
      nPosSt  := aScan(aHeadIt,{|x| x[02] == "Z8_LEG    "})
      nPosPrd := aScan(aHeadIt,{|x| x[02] == "Z8_PROD   "})
      nPosBio := aScan(aHeadIt,{|x| x[02] == "Z8_PRODBIO"})
      nPosDes := aScan(aHeadIt,{|x| x[02] == "Z8_DESC   "})
      nPosQtd := aScan(aHeadIt,{|x| x[02] == "Z8_QUANT  "})
      nPosPrc := aScan(aHeadIt,{|x| x[02] == "Z8_PRCUNIT"})
      nPosTot := aScan(aHeadIt,{|x| x[02] == "Z8_TOTAL  "})
      nPosMrg := aScan(aHeadIt,{|x| x[02] == "Z8_MPLUCRO"})
      nPosPsP := aScan(aHeadIt,{|x| x[02] == "Z8_PRCESP "})
      nPosUV  := aScan(aHeadIt,{|x| x[02] == "Z8_UVLCOT "})
      nPosSeq := aScan(aHeadIt,{|x| x[02] == "Z8_SEQ    "})
      nPosCod := aScan(aHeadIt,{|x| x[02] == "Z8_COD    "})
      //
      DbSelectArea("SZ6")
      DbSetOrder(2)
      For _x := 1 to Len(aColsit)
         aColsit[_x,nPosSt] := oOK
         IF Empty(aColsit[_x,nPosPrd])
            dbselectarea("SZ6")
            DbSetOrder(2)  // filial+cgc+prodcli+origem
            IF u_getClScl(M->Z7_HOSCNPJ,aColsit[_x,nPosBio],"B")
               cClasse    := SZ6->Z6_CLASSE
               cSubClas   := SZ6->Z6_SUBCLAS
               aRetMP     := U_FB107FAT(cClasse, cSubClas, aColsit[_x,nPosQtd], M->Z7_HOSCNPJ, "B" )
               IF Len(aRetMP) > 0
                  //================================
                  // Leef - Machado - 30/09/19 - chamado 43228
                  // ver tambem fb103ws
                  // o fb107fat ja retorna o valor mais baixo dentre os itens da mesma classe do cotado
                  z8mplucro:=aColsit[_x,nPosMrg]
                  z8prcesp :=aColsit[_x,nPosPsp]
                  if !empty(aRetMp[01])
                     //                    1       2      3     4  5  6  7  8      9          10     11      12      13       14    15          16
                     //array de retorno sugerido,minimo,maximo, A ,B ,C ,D ,E , FAIXACLI  , INIFX, anvisa, cforcaa, margem, prcesp, b1_mprcmin, b1_cod
                     //                    n       n      n     n  n  n  n  n   A1_CLASVEN    n     n        C       n         n    n           c
                     // o calcval() me retorna o preço sugerido para a faixa do cliente.
                     aFxPrecos:=u_calcvals(.t., .f., aRetMp[01],m->z7_cliente,m->z7_loja, m->z7_tpclien, m->z7_ufcli)    // ver t11.prw
                     aRetMP[04]:=afxprecos[1]
                     z8mplucro :=afxprecos[13]
                     z8prcesp  :=afxprecos[14]
                  endif
                  //================================
                  aColsit[_x,nPosPrd] := aRetMP[01]
                  aColsit[_x,nPosDes] := aRetMP[02]
                  aColsit[_x,nPosPrc] := aRetMP[04]
                  aColsit[_x,nPosTot] := Round(aColsit[_x,nPosQtd]*aColsit[_x,nPosPrc],2)
                  aColsit[_x,nPosMrg] := z8mplucro
                  aColsit[_x,nPosPsp] := z8prcesp
                  aColsit[_x,nPosSt] := oOK  // machado 170920
               else
                  aColsit[_x,nPosSt] := oNO
               Endif
            else
               //     lLiber     := .F.
               aColsit[_x,nPosSt] := oSemV
            Endif
         Endif
         if left(aColsit[_x,nPosUV],2)=="PD"
            aColsit[_x,nPosSt] := oVenc
         endif
      Next
   endif
   //
   if !empty(sz7->Z7_OBSBIO)
      msgalert(sz7->Z7_OBSBIO,"OBSERV DA COTACAO")
   ENDIF
   //
   a108leg:={}
   aAdd(a108Leg,{"BR_AZUL"    , "Sem Vinculo"})
   aAdd(a108Leg,{"BR_VERMELHO", "Com vinculo ZERADO"})
   aAdd(a108Leg,{"BR_VERDE"   , "Normal"})
   aAdd(a108Leg,{"BR_AMARELO" , "VENCEU !"})
   //
   aADD(aBntAdic,{'POSCLI',{|| U_FB912FAT( "COT", "N" ) },'#SimFrete'})
   aADD(aBntAdic,{'POSCLI',{|| BrwLegenda("Legenda", "Status Item", a108Leg) },'#Legenda'})
   // -- calcula dimensoes para tela inteira
   oSize := FwDefSize():New( .T. /*lEnchoiceBar*/ , /*lAdvanced*/, /*nMinima*/, /*lProporcao*/, /*lLateralmente*/ )
   oSize:AddObject( "CABECALHO" /*cIdentificador*/, 100 /*nTamX*/, 30 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
   oSize:AddObject( "GETDADOS" /*cIdentificador*/ , 100 /*nTamX*/, 50 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
   oSize:AddObject( "RODAPE" /*cIdentificador*/   , 100 /*nTamX*/, 20 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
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
   //aCoord := {aCoord[1] , aCoord[2], aCoord[3]-aCoord[1], aCoord[4]-aCoord[2]}
   oEnchBox := Enchoice ( "SZ7", nRec, nOpc,/* [ aCRA ]*/ ,/*[ cLetras ] */,/*[ cTexto ]*/, /*[ aAcho ]*/ ,;
   aCoord ,/*[ aCpos ]*/, /*[ nModelo ]*/,/* [ nColMens ]*/, /*[ cMensagem ]*/ ,/*[ cTudoOk ]*/ ,/*[ oWnd ]*/, /*[ lF3 ]*/, /*[ lMemoria ]*/,/* [ lColumn ]*/,/* [ caTela ]*/,/* [ lNoFolder ]*/ ,/*[ lProperty ]*/ ,/*[ aField ]*/, /* [ aFolder ]*/,/* [ lCreate ]*/,/* [ lNoMDIStrech ]*/ ,/*[ cTela ]*/ )
   aCoord := { oSize:GetDimension( "GETDADOS", "LININI" ) /*nTop*/,;
   oSize:GetDimension( "GETDADOS", "COLINI" ) /*nLeft*/,;
   oSize:GetDimension( "GETDADOS", "LINEND" ) /*nBottom*/,;
   oSize:GetDimension( "GETDADOS", "COLEND" ) /*nRight*/ }
   // -- monta folder para guardar as abas da rotina
   //oFolder1 := TFolder():New( aCoord[ 1 ] /*nTop]*/, aCoord[ 2 ] /* nLeft]*/, aPrompts /*aPrompts]*/, /* aDialogs]*/, oDlg1 /* oWnd]*/,;
   //1 /*nOption]*/, /*nClrFore]*/, CLR_BLUE /* nClrBack]*/, .T./*lPixel]*/, /*uParam10]*/, aCoord[ 4 ]-aCoord[ 2 ] /*nWidth]*/,;
   //aCoord[ 3 ]-aCoord[ 1 ] /*nHeight]*/, /*cMsg]*/, /*uParam14]*/ )
   // -- gera grade de itens de cotacao
   oGridIt := MsNewGetDados():New( aCoord[1] , aCoord[2], aCoord[3], aCoord[4],;
   nStyle /*[ nStyle]*/, "AllWaysTrue" /*[ cLinhaOk]*/, "AllWaysTrue" /*[ cTudoOk]*/, "" /*[ cIniCpos]*/, /*[ aAlter]*/, 0 /*[ nFreeze]*/, 9999 /*[ nMax]*/,/*cFieldOk*/, "AllWaysTrue" /*[ cSuperDel]*/, /*[ cDelOk]*/,;
   oDlg1 /*[ oWnd]*/, aHeadIt /*[ aPartHeader]*/, aColsit /*[ aParCols]*/,/*[ uChange]*/, /*[ cTela]*/ )
   oGridIt:bChange := {|| ( cDescBio:=AlterObj(), oGridProg:aCols := getProgP(),oGridProg:Refresh(), oTMltget1:Refresh() )  }
   oGridIt:bLinhaOk:= {||FaixaOk()}
   aCoord := { oSize:GetDimension( "RODAPE", "LININI" ) /*nTop*/,;
   oSize:GetDimension( "RODAPE", "COLINI" ) /*nLeft*/,;
   oSize:GetDimension( "RODAPE", "LINEND" ) /*nBottom*/,;
   oSize:GetDimension( "RODAPE", "COLEND" ) /*nRight*/ }
   oTMltget1 := TMultiget():New(aCoord[01],aCoord[02],{|u|if(Pcount()>0,cDescBio:=u,cDescBio)},oDlg1,(aCoord[04]-aCoord[02])/2,aCoord[03]-aCoord[01]-5,,,,,,.T.,,,,,,,,,,,,"Descrição Bionexo",1)
   oTMltget1:lWordWrap := .T.
   oTMltget1:lReadOnly := .T.
   aItems:= {'S=Sim','N=Não'}
   cCombo1:= IIF(lLiber,"S","N")
   oCombo1 := TComboBox():New(aCoord[01],((aCoord[04]-aCoord[02])/2)+10,{|u|if(PCount()>0,cCombo1:=u,cCombo1)},aItems,50,20,oDlg1,,{|| },,,,.T.,,,,,,,,,'cCombo1',"Liberada a",1)
   TSay():New(aCoord[1],((aCoord[04]-aCoord[02])/2)+65,{||"Itens Programados" },oDlg1,,,,,,.T.,,CLR_WHITE,200,10)
   // -- grade com itens programados
   oGridProg := MsNewGetDados():New( aCoord[1]+10 , ((aCoord[04]-aCoord[02])/2)+65, aCoord[3], aCoord[4],;
   0 /*[ nStyle]*/, "AllWaysTrue" /*[ cLinhaOk]*/, "AllWaysTrue" /*[ cTudoOk]*/, "" /*[ cIniCpos]*/, /*[ aAlter]*/, 0 /*[ nFreeze]*/,;
   9999 /*[ nMax]*/,/*[ cFieldOk]*/, "AllWaysTrue" /*[ cSuperDel]*/, /*[ cDelOk]*/, oDlg1 /*[ oWnd]*/, aHeadProg /*[ aPartHeader]*/,;
   getProgP() /*[ aParCols]*/, /*[ uChange]*/, /*[ cTela]*/ )
   // -- propriedades dos botoes e enchoice bar
   bConfirma := {|| Iif( valid108(nOpc, cCombo1), ( grava108( nOpc, cCombo1 ), oDlg1:End() ), nil ) } //-- botão confirma do EnchoiceBar
   bCancela := {|| oDlg1:End() } //-- botão cancela do Enchoicebar
   oEnchoice := EnchoiceBar( oDlg1 /*oDlg*/, bConfirma /*bOk*/, bCancela /*bCancel*/, /*lMsgDel */, ;
   aBntAdic /*aButtons */, /*nRecno */, /*cAlias */) //-- cria o EnchoiceBar, Ações Relacionadas
   // Seta as teclas de atalho
   SetKey( VK_F5, { || Processa ( { || LocProd()},"Selecionando Produtos...") } )
   // -- atalho para ultimo preco
   //SetKey( VK_F9, {|| u_FB001TMK("" ,SZ7->Z7_CLIENTE ,SZ7->Z7_LOJA ,"" ,"") } )
   // -- ativa tela
   bValid := {|| .T.}
   oDlg1:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, bValid /*bValid*/, /*uParam6*/,;
   bInit /*bInit*/, /*uParam8*/, /*uParam9*/ )
   // Seta as teclas de atalho
   SetKey( VK_F5, nil )
   SetKey( VK_F9, nil )
   // -- desbloqueia registro com semaforo
   if lContinua
      MsUnLockAll()
   endIf
Return nil
Static Function AlterObj()
   Local cRet := ""
   aHeader := oGridIt:aHeader
   aCols := oGridIt:aCols
   N := oGridIt:oBrowse:nAt
   dbselectarea("SZ8")
   DbSetOrder(1)
   IF DBSeek(xFilial("SZ8")+M->Z7_COD+GdFieldGet(("Z8_SEQ")))
      cRet := SZ8->Z8_DESCBIO
   Endif
Return cRet
Static Function getProgP()
   Local aColuna := {}
   Local cCota   := ''
   Local cItem   := ''
   Local cProd   := ''
   // -- posiciona no topo dos itens programados
   SZF->(dbGoTop())
   // -- define propriedades de aCols principal
   aHeader := oGridIt:aHeader
   aCols  := oGridIt:aCols
   N   := oGridIt:oBrowse:nAt
   cCota   := M->Z7_COD
   cItem   := GdFieldGet(('Z8_SEQ'))
   cProd   := GdFieldGet(('Z8_PRODBIO'))
   cExpr   := xFilial("SZF")+cCota+cItem+cProd
   dbselectarea("SZF")
   lRet := DBSeek( cExpr )
   // -- monta o aCols para gerar grade de programadas
   if lRet
      while !eof()  .and.  SZF->(ZF_FILIAL+ZF_COD+ZF_SEQ+ZF_PRODBIO) == cExpr
         SZF->(aAdd(aColuna,{ZF_SEQ,ZF_DTENTR,ZF_QUANT,.F.}))
         SZF->(dbSkip())
      endDo
   endif
Return aColuna
// -- funcao de validacao de dados antes de gravacao dos dados
Static Function valid108(nOpc, cLiber)
   Local lRet   := .T.
   Local cMsgRet := "Para liberar a Cotação, "
   IF cLiber == "S"
      IF lRet .and. Empty(M->Z7_COND)
         cMsgRet += "a Condição de Pagamento deve ser informada."
         lRet := .F.
      endif
      IF lRet .and. Empty(M->Z7_VALIDAD)
         cMsgRet += "os Dias de Validade devem ser informados."
         lRet := .F.
      endif
      IF lRet .and. Empty(M->Z7_FRETE)
         cMsgRet += "o Tipo de Frete deve ser informado."
         lRet := .F.
      endif
      IF lRet .and. Empty(M->Z7_FATMIN)
         cMsgRet += "o Faturamento Mínimo deve ser informada."
         lRet := .F.
      endif
   endif
   IF !lRet
      MsgStop(cMsgRet)
   Endif
Return lRet
// -- Funcao que retorna o produto do Protheus
Static Function LocProd(aHead,aColsIt,nIt)
   Local aArea    // := GetArea()
   Local cProd    := ""
   Local cDescProd:= ""
   Local cProdBio := ""
   Local cDescBio := ""
   Local cCGC     := M->Z7_HOSCNPJ
   Local cTipoCli := M->Z7_HOSCNPJ
   Local nQuant   := ""
   Local cClasse  := ""
   Local cSubClas := ""
   Local aRetMP   := {}
   Local nPrc     := 0
   Local oOK   := LoadBitmap( GetResources(), "BR_VERDE" )
   Local oNO   := LoadBitmap( GetResources(), "BR_VERMELHO" )
   Local oSemV := LoadBitmap( GetResources(), "BR_AZUL" )
   Local oVenc := LoadBitmap( GetResources(), "BR_AMARELO" )
   Local filsb1:=xfilial("SB1")
   //
   dbselectarea("SZ8")
   aArea:=getarea()
   //
   meuHeader := oGridIt:aHeader
   meuCols   := oGridIt:aCols
   meuN      := oGridIt:oBrowse:nAt
   N:=meuN
   //
   ProcRegua(5)
   cProd    := GdFieldGet("Z8_PROD")
   cDescProd:= GdFieldGet("Z8_DESC")
   cProdBio := GdFieldGet("Z8_PRODBIO")
   cDescBio := GdFieldGet("Z8_DESCBIO")
   nQuant   := GdFieldGet("Z8_QUANT")
   nPrc     := GdFieldGet("Z8_PRCUNIT")
   z8mplucro:= GdFieldGet("Z8_MPLUCRO")
   // Assis em 15/05/23
   if empty(cDescbio)
      cDescbio:=SZ8->Z8_DESCBIO
   endif
   //
   vcProd    := cProd
   vcDescProd:= cDescprod
   vcProdBio := cProdBio
   vcDescBio := cDescbio
   vnQuant   := nQuant
   vnPrc     := nPrc
   vz8mplucro:= z8MpLucro
   //
   IncProc()
   IF Empty(cCGC)
      MsgStop("CGC do Hospital deve ser informado.")
      Return
   endif
   IncProc()
   IF Empty(cProdBio)
      MsgStop("Produto Bionexo deve ser informado.")
      Return
   endif
   IncProc()
   IF Empty(nQuant)
      MsgStop("Quantidade deve ser informada.")
      Return
   endif
   IncProc()
   DbSelectArea("SZ6")
   DbSetOrder(2)
   avsfb107:=.f.
   While .T.
      z8mplucro :=0
      z8prcesp  :=0
      dbselectarea("SZ6")
      dbsetorder(2)
      IF u_getClScl(cCGC,cProdBio,"B")
         cClasse  := SZ6->Z6_CLASSE
         cSubClas := SZ6->Z6_SUBCLAS
         aRetMP   := U_FB107FAT(cClasse, cSubClas, nQuant, cCGC, "B")
         //-----------------------------------------------------
         // aretMp:={SB1->B1_COD, SB1->B1_DESC, SB1->B1_UM, preco}
         IF Len(aRetMP) > 0
            //================================
            // Leef - Machado - 30/09/19 - chamado 43228
            // ver tambem fb103ws
            // o fb107fat ja retorna o valor mais baixo dentre os itens da mesma classe do cotado
            //================================
            //                    1       2      3     4  5  6  7  8      9          10     11      12      13       14    15          16
            //array de retorno sugerido,minimo,maximo, A ,B ,C ,D ,E , FAIXACLI  , INIFX, anvisa, cforcaa, margem, prcesp, b1_mprcmin, b1_cod
            //                    n       n      n     n  n  n  n  n   A1_CLASVEN    n     n        C       n         n    n           c
            aFxPrecos:=u_t11('BIO', '', aRetMp[01],m->z7_cliente,m->z7_loja, M->Z7_TPCLIEN, m->z7_UFCLI, nQuant, nPrc )
            //-----------------------------------------------------
            if afxprecos[1]==0
               // foi cancelada restaura variaveis
               cProd    := vcProd
               cDescProd:= vcDescprod
               cProdBio := vcProdBio
               cDescBio := vcDescbio
               nQuant   := vnQuant
               nPrc     := vnPrc
               z8mplucro:= vz8MpLucro
            elseif afxprecos[1]==-1
               // preço zerado em T11 retorna -1 indicando que não é pra cotar, limpa tudo.
               cProd    := SPACE(15)
               cDescProd:= ""
               cProdBio := ""
               cDescBio := ""
               nQuant   := 0
               nPrc     := 0
               z8mplucro:= 0
            else
               aRetMP[01]:=afxprecos[16]
               aRetMP[02]:=posicione('SB1',1,FILSB1+aRetMP[01],"B1_DESC")
               aRetMP[04]:=afxprecos[1]
               z8mplucro :=afxprecos[13]
               z8prcesp  :=afxprecos[14]
               //================================
               cProd    := aRetMP[01]
               cDescProd:= aRetMP[02]
               nPrc     := aRetMP[04]
            endif
         else
            cProd    := SPACE(15)
            cDescProd:="SALDO INSUFICIENTE"
            cProdBio := ""
            cDescBio := ""
            nQuant   := 0
            nPrc     := 0
            z8mplucro:= 0
            if avsfb107
               alert("Nenhum Item Disponivel na Classe/Subclasse Associada")
               avsfb107:=.f.
            endif
         endif
         Exit
      else
         IF MsgYesNo("Não existe relacionamento Classe/SubClasse x Produto Cliente. Deseja efetuar o relacionamento a")
            IF !U_FB101TMK(vcDescbio)  // Assis em 15/05/23 - adicionado o parametro com a descricao 
               Exit
            else
               cClasse := SB1->B1_MCLASSE
               cSubClas:= SB1->B1_MSUBCLA
               IF !Empty(cClasse) .and. !Empty(cSubClas)
                  DbSelectArea("SZ6")
                  RecLock("SZ6",.T.)
                  SZ6->Z6_FILIAL  := xFilial("SZ6")
                  SZ6->Z6_CLASSE  := cClasse
                  SZ6->Z6_SUBCLAS := cSubClas
                  SZ6->Z6_PRODCLI := cProdBio
                  SZ6->Z6_DESCPRO := cDescBio
                  SZ6->Z6_CGC     := cCGC
                  SZ6->Z6_TIPOCLI := cTipoCli
                  SZ6->Z6_ORIGEM  := "B"
                  SZ6->Z6_TIMBRE  := dtos(date())+time()
                  MsUnLock()
                  avsfb107:=.t.
                  loop
               else
                  MsgStop("Produto sem Classe e/ou Subclasse.")
               endif
            endif
         else
            Exit
         endif
      Endif
   Enddo
   IncProc()
   dbselectarea("SZ8")
   //aHeader:=aHeadIt  // restaura originais
   oGridIt:aHeader    :=meuHeader
   oGridIt:aCols      :=meuCols
   oGridIt:oBrowse:nAt:=meuN
   acols              :=meucols
   aheader            :=meuHeader
   n                  :=meuN
   GdFieldPut("Z8_PROD"    ,cProd)
   GdFieldPut("Z8_DESC"    ,cDescProd)
   GdFieldPut("Z8_PRCUNIT" ,nPrc)
   GdFieldPut("Z8_TOTAL"   ,Round(nQuant*nPrc,2))
   GdFieldPut("Z8_MPLUCRO" ,z8mplucro)
   GdFieldPut("Z8_PRCESP"  ,z8prcesp)
   // -- atualiza campo de legenda caso tenha produto amarrado
   if nposst>0
      IF !empty(cProd)
         if left(aCols[n,nPosUV],2)=="PD"
            aCols[n,nPosSt] := oVenc
         else
            aCols[n,nPosSt] := oOK
         endif
      else
         if alltrim(cDescProd)=="SALDO INSUFICIENTE"
            aCols[n,nPosSt] := oNo
         else
            aCols[n,nPosSt] := oSemV
         endif
      endif
   endif
   oGridIt:Refresh()
   RestArea(aArea)
Return
// -- funcao de gravacao de dados
Static Function grava108(nOpc, cLiber)
   Local aArea     := GetArea()
   Local aRegIT    := {}
   Local nCntFor   := 0
   Local nCntFor2  := 0
   Local aColsIT := aClone(oGridIt:aCols)
   Local aHeadIT  := aClone(oGridIt:aHeader)
   Local nUsadoIt := Len(aHeadIT)
   //Local nLoop     := 0
   Local lProdOK := .T.
   //Alert('SimFrete - Bionexo')
   // Guarda os registros em um array para atualizacao do arquivo
   dbSelectArea("SZ8")
   dbSetOrder(1)
   dbSeek(xFilial("SZ8")+M->Z7_COD )
   While ( !Eof() .And.  xFilial(("SZ8")) == SZ8->Z8_FILIAL .And.;
      M->Z7_COD  == SZ8->Z8_COD)
      aadd(aRegIT,SZ8->(RecNo()))
      SZ8->(dbSkip())
   EndDo
   Do Case
      Case nOpc != 5
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³Inclusao / Alteracao                                          a
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         // Gravacao dos Itens da Cotacao
         For nCntFor := 1 To Len(aColsIT)
            If ( nCntFor > Len(aRegIT) )
               If ( !aColsIT[nCntFor][nUsadoIT+1] )
                  RecLock(("SZ8"),.T.)
               EndIf
            Else
               SZ8->(dbGoto(aRegIT[nCntFor]))
               RecLock(("SZ8"))
            EndIf
            If ( !aColsIT[nCntFor][nUsadoIT+1] )
               For nCntFor2 := 1 To nUsadoIT
                  If ( aHeadIT[nCntFor2][10] != "V" )
                     FieldPut(FieldPos(aHeadIT[nCntFor2][2]),aColsIT[nCntFor][nCntFor2])
                  EndIf
               Next nCntFor2
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³Grava os campos obrigatorios                                  a
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               SZ8->Z8_FILIAL:= xFilial(("SZ8"))
               SZ8->Z8_COD   := M->Z7_COD
               IF Empty(SZ8->Z8_PROD)
                  lProdOK := .F.
               Endif
            Else
               If ( nCntFor <= Len(aRegIT) )
                  dbDelete()
               EndIf
            EndIf
            MsUnLock()
         Next nCntFor
         // Grava o Cabeçalho da Cotação
         dbSelectArea("SZ7")
         dbSetOrder(2)
         If ( DBSeek(xFilial("SZ7")+M->Z7_COD) )
            RecLock("SZ7")
         Else
            RecLock("SZ7",.T.)
         EndIf
         m->z7_filial:=xFilial("SZ7")
         For nCntFor := 1 To SZ7->(FCount())
            FieldPut(nCntFor,M->&(FieldName(nCntFor)))  // MACHADO 07/06/21 06:46 HS
         Next nCntFor
         IF Empty(SZ7->Z7_USUARIO)
            cCodUser  := ''
            aRetUser  := {}
            nOrder    := 2   // pesquisar pelo nome do usuário
            cUsuario  := cUserName
            PswOrder(nOrder)
            If PswSeek( cUsuario, .T. )
               aRetUser := PswRet()
            endif
            if len(aRetUser) > 0
               cCodUser := aRetUser[1,1]
            endif
            // -- pega codigo de vendedor
            dbselectarea("SU7")
            dbSetOrder(4)
            DBSeek( xFilial('SU7')+cCodUser)
            //alert(cCodUser)
            //alert( SU7->U7_CODVEN)
            SZ7->Z7_USUARIO := Upper(cUserName)
            SZ7->Z7_VEND1   := SU7->U7_CODVEN
         endif
         IF cLiber == "S"
            SZ7->Z7_STATUS:= "3"
         else
            SZ7->Z7_STATUS:= "2"
         endif
         IF nOpc == 3
            SZ7->Z7_IMPORT:= "N"
         endif
         MsUnLock()
         // Adicionado por Rhyan Macedo da Silva 21/09/2016
         //
         // atualiza CCN
         U_TOCCN(sz7->z7_codBION,,.f.)
         // ------------
         OtherWise
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³Exclusao                                                      a
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         // Deleta os registros dos Itens da Cotacao
         For nCntFor := 1 To Len(aRegIT)
            SZ8->(dbGoto(aRegIT[nCntFor]))
            RecLock("SZ8")
            dbDelete()
            MsUnLock()
         Next nCntFor
         // Deleta o registro da Cotacao
         dbSelectArea("SZ7")
         RecLock("SZ7")
         dbDelete()
         MsUnLock()
   EndCase
   RestArea(aArea)
Return
// -- F3 dinamico para consulta padrao
User Function _VldPrCl()
   Local cVar := &(ReadVar())
   if cVar == 'P'
      aTrocaF3 := {{"Z7_CLIENTE","SUS"}}
   else
      aTrocaF3 := {{"Z7_CLIENTE","SA1"}}
   endif
Return .T.
// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Template
// Fonte    : CCTRS004
// Função   : fValidCPO
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 31/08/2014
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Função para validar os campos disponíveis para o usuario
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     | 0 - não valida e carrega todos os campos da SX3, 1 - Valida e carrega os campos para interface, 2 - Valida e Carrega os campos editáveis
//    2     | Tabela que buscarana SX3
//    3     | nome do objeto que o campo serainserido
//    4     | opção da transação
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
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
         //-- para constituir pos campos que poderão ser editados
         //--
         // //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
         If nTipo == 2
            //-- campo não permite edição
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
            if !(alltrim(SX3->X3_CAMPO)$"Z8_MPERCS/Z8_MPERCS2")
               AADD( aRet, SX3->X3_CAMPO /*nomecampo*/   )
            ENDIF
         Endif
      Else
         AADD( aRet, SX3->X3_CAMPO /*nomecampo*/   )
      Endif
      SX3->( dbSkip() )
   End
Return aRet
User Function f108conf()
   Local lConf := .T.
   IF lConf .and. SZ7->Z7_STATUS $ '1,2,3' .and. MSDATE() >= SZ7->Z7_DTVENC .and. Left(Time(),5) > SZ7->Z7_HRVENC
      MsgStop("Cotaçao com status 'Vencida' não pode ser confirmada.")
      lConf := .F.
   endif
   IF lConf .and. SZ7->Z7_STATUS == '1'
      MsgStop("Cotaçao com status 'Pendente de Verificação' não pode ser confirmada.")
      lConf := .F.
   endif
   IF lConf .and. SZ7->Z7_STATUS == '3'
      MsgStop("Cotaçao jaConfirmada.")
      lConf := .F.
   endif
   IF lConf .and. SZ7->Z7_STATUS == '1'
      MsgStop("Cotaçao jaRespondida.")
      lConf := .F.
   endif
   IF lConf .and. Empty(SZ7->Z7_COND)
      MsgStop("Condição de Pagamento deve ser informada.")
      lConf := .F.
   endif
   IF lConf .and. Empty(SZ7->Z7_VALIDAD)
      MsgStop("Dias de Validade deve ser informada.")
      lConf := .F.
   endif
   IF lConf .and. Empty(SZ7->Z7_FRETE)
      MsgStop("Tipo de Frete deve ser informado.")
      lConf := .F.
   endif
   IF lConf .and. Empty(SZ7->Z7_FATMIN)
      MsgStop("Faturamento Mínimo deve ser informada.")
      lConf := .F.
   endif
   IF lConf
      IF MsgYesNo("Deseja realmente confirmar a cotação "+SZ7->Z7_COD+" ?")
         RecLock(SZ7,.F.)
         SZ7->Z7_STATUS := '3'
         MsUnLock()
      Endif
   Endif
   SysRefresh()
Return
User Function f108atua
   Local aPergs := {}
   Local cParam := 'Atualiza Cotação'
   Local aParam := {}
   // -- configura parametros em tela
   aAdd( aPergs ,{1,"Id. Bionexo:"         ,SZ7->Z7_CODBION , x3Picture('Z7_CODBION'),'.T.',"" ,'.T.', 50, .T.})
   // -- abre o parambox
   If ParamBox(aPergs ,cParam,aParam,,,,,,,,.F.,)
      Processa({|| U_FB102WS(nil,aParam[1]) },"Atualizando cotação..." )
      SysRefresh()
      SZ7->(DbSetOrder(1))
      SZ7->(DbGoTop())
   endif
Return nil
User Function f108resp()
   Local lConf := .T.
   IF lConf .and. SZ7->Z7_STATUS != '3'
      MsgStop("Somente Cotações com status 'Aguardando Envio da Resposta' podem ser respondidas.")
      lConf := .F.
   endif
   IF lConf
      IF MsgYesNo("Deseja realmente responder a cotação "+SZ7->Z7_COD+" ?")
         Processa({|| U_FB105WS(SZ7->Z7_COD) },"Respondendo cotação..." )
      Endif
   Endif
   SysRefresh()
Return
User Function f108Mass()
   Local cTitulo    := cCadastro
   Local aTRB        := GetArea()
   Local bInit    := {|| }
   Local bValid    := {|| }
   Local bConfirma   := {|| }
   Local bCancela    := {|| }
   Local aCoord    := {}
   Local aBntAdic    := {}
   Local aPergs := {}
   Local cParam := cTitulo
   Private oDlg    := Nil
   Private oSize   := Nil
   Private oEnchoice:= Nil
   Private aParam := {}
   Private aCPO        := {}
   Private _cTRB      := GetNextAlias()
   Private lInverte   := .F.
   Private cMark      := GetMark()
   Private cNomeArq   := ""
   Private cIndOrdPag := ""
   Private cTime      := strtran(strZero(somahoras(time(),'00:30:00'),5,2),'.','')
   Private oMark    := nil   //Cria um arquivo de Apoio
   Private oCondPag   := nil
   Private oDias      := nil
   Private oFatMin    := nil
   Private _aYesCPO := {} // -- campos a serem apresentados em enchoice
   //
   dbselectarea("SZ9")
   DbSetOrder(2)
   DBSEEK(XFILIAL("SZ9")+"B")
   restarea(aTRB)
   //
   aAdd(_aYesCPO,'Z7_COND')
   aAdd(_aYesCPO,'Z7_DESCOND')
   aAdd(_aYesCPO,'Z7_VALIDAD')
   aAdd(_aYesCPO,'Z7_FRETE')
   aAdd(_aYesCPO,'Z7_FATMIN')
   aAdd(_aYesCPO,'NOUSER')
   // -- configura parametros em tela
   aAdd( aPergs ,{1,"AtaVencimento"       , dDataBase, x3Picture('Z7_DTVENC'),'.T.',"" ,'.T.', 50, .T.})
   aadd( aPergs ,{1,"AtaHora"    ,cTime,"@R 99:99 ",".T.","",".T.",50 ,.T.})
   aadd( aPergs ,{1,"UF"        ,space(TamSX3('Z7_UFCLI')[1]),x3Picture('Z7_UFCLI'),".T.","12",".T.",50 ,.F.})
   aadd( aPergs ,{1,"Contém Nome"   ,space(TamSX3('Z7_HOSPNOM')[1]),"@",".T.","",".T.",100 ,.F.})
   // -- abre o parambox
   If ParamBox(aPergs ,cParam,aParam,,,,,,,,.F.,)
      // -- inicia variaveis de memoria
      RegToMemory( SZ7, .T.  /*lInclui*/, .T. /*lDic*/, /*lInIPad*/ )
      // -- prepara arquivo de trabalho para o msSelect
      _criaCPO(@aCPO)
      _criaArq()
      // -- preenche o s campos memo da enchoice
      M->Z7_VALIDAD:= SZ9->Z9_DVALID
      _nFatMin := 0
      _cTpFrete:= ""
      if !empty(aParam[3])
         // -- rotina de faturamento minimo
         dbselectarea("SZ3")
         if DBSeek(xFilial("SZ3")+aParam[3])
            _nFatMin  := SZ3->Z3_VLRMIN
            _cTpFrete:= SZ3->Z3_TPFRETE
         endIf
      endIf
      M->Z7_FATMIN:= _nFatMin
      M->Z7_FRETE := _cTpFrete
      aCores := {}
      aAdd(aCores,{_cTRB+"->LEG == '2'","BR_VERMELHO" })
      aAdd(aCores,{_cTrb+"->LEG == '1'","BR_AMARELO" })
      // -- calcula dimensoes para tela inteira
      oSize := FwDefSize():New( .T. /*lEnchoiceBar*/, /*lAdvanced*/, /*nMinima*/, /*lProporcao*/, /*lLateralmente*/ )
      oSize:AddObject( "CABECALHO" /*cIdentificador*/, 100 /*nTamX*/, 40 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
      oSize:AddObject( "GETDADOS" /*cIdentificador*/,  100 /*nTamX*/, 60 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
      //oSize:AddObject( "RODAPE" /*cIdentificador*/,  100 /*nTamX*/, 05 /*nTamY*/, .T. /*lDimensionaX*/, .T. /*lDimensionaY*/ )
      oSize:lProp := .T.
      oSize:aMargins := { 3, 3, 3, 3 }
      oSize:Process()
      // -- construcao de tela principal
      oDlg := MsDialog():New( oSize:aWindSize[1]*0.7 /*[nTop*/, oSize:aWindSize[2]*0.7 /*nLeft*/, oSize:aWindSize[3]*0.7 /*[nBottom*/,;
      oSize:aWindSize[4]*0.7 /*nRight*/, cTitulo /*cCaption*/, /*uParam6*/, /*uParam7*/, /*uParam8`*/,/*nOr(WS_VISIBLE,WS_POPUP)uParam9*/, CLR_BLACK/*nClrText*/, CLR_WHITE/*nClrBack*/, /*uParam12*/, /*oWnd*/,;
      .T. /*lPixel*/, /*uParam15*/, /*uParam16*/, /*uParam17*/, /*[lTransparent*/ )
      // -- constroi entrada de dados via enchoice
      // -- tamanho para faixa de enchoice
      aCoord := { oSize:GetDimension( "CABECALHO", "LININI" )*0.7 ,;
      oSize:GetDimension( "CABECALHO", "COLINI" )*0.7 ,;
      oSize:GetDimension( "CABECALHO", "LINEND" )*0.7 ,;
      oSize:GetDimension( "CABECALHO", "COLEND" )*0.7  }
      oEnchBox := Enchoice ( SZ7,, 4,/* [ aCRA ]*/ ,/*[ cLetras ] */,/*[ cTexto ]*/,_aYesCPO ,aCoord ,, /*[ nModelo ]*/,/* [ nColMens ]*/, /*[ cMensagem ]*/ ,/*[ cTudoOk ]*/ ,/*[ oWnd ]*/, /*[ lF3 ]*/, /*[ lMemoria ]*/,/* [ lColumn ]*/,/* [ caTela ]*/,/* [ lNoFolder ]*/ ,/*[ lProperty ]*/ ,/*[ aField ]*/,/* [ aFolder ]*/,/* [ lCreate ]*/,/* [ lNoMDIStrech ]*/ ,/*[ cTela ]*/ )
      dbSelectArea(_cTrb)
      dbGoTop()
      // -- constroi tabela de marcacao
      aCoord := { oSize:GetDimension( "GETDADOS", "LININI" )*0.7 /*nTop*/,;
      oSize:GetDimension( "GETDADOS", "COLINI" )*0.7 /*nLeft*/,;
      oSize:GetDimension( "GETDADOS", "LINEND" )*0.68 ,;
      oSize:GetDimension( "GETDADOS", "COLEND" )*0.7 /*nRight*/ }
      oMark := MsSelect():New(_cTRB,"OK","",aCpo,@lInverte,@cMark,aCoord,,,,,aCores)
      oMark:bMark := {|| Disp()}
      // -- propriedades dos botoes e enchoice bar
      bConfirma := {|| (grvMassa(),oDlg:End()) } //-- botão confirma do EnchoiceBar
      bCancela  := {|| oDlg:End() } //-- botão cancela do Enchoicebar
      oEnchoice := EnchoiceBar( oDlg /*oDlg*/, bConfirma /*bOk*/, bCancela /*bCancel*/, /*lMsgDel */, aBntAdic /*aButtons */,/*nRecno */, /*cAlias */) //-- cria o EnchoiceBar, Ações Relacionadas
      // -- ativa tela
      bValid := {|| .T.}
      // -- ativacoes de tela
      oDlg:Activate( /*uParam1*/, /*uParam2*/, /*uParam3*/, .T. /*lCentered*/, bValid /*bValid*/, /*uParam6*/,;
      bInit /*bInit*/, /*uParam8*/, /*uParam9*/ )
      //Elimina arquivo de trabalho
      (_cTRB)->(dbCloseArea())
      If File(cNomeArq+GetDBExtension())
         Ferase(cNomeArq+GetDBExtension())
         Ferase(cNomeArq+OrdBagExt())
         Ferase(cIndOrdPag+OrdBagExt())
      EndIf
      SET FILTER TO
   EndIf
   RestArea(aTRB)
Return Nil
//Funcao executada ao Marcar/Desmarcar um registro.
Static Function Disp()
   RecLock(_cTrb,.F.)
   If Marked("OK")
      (_cTrb)->OK := cMark
   Else
      (_cTrb)->OK := ""
   Endif
   MSUNLOCK()
   oMark:oBrowse:Refresh()
Return Nil
// -- seleciona os campos a serem mostrados em MSSelect
Static Function _criaCPO(aCPO)
   dbselectarea("SX3")
   dbSetOrder(1)
   dbseek("SZ7")
   AADD(aCPO,{"OK",,"","@!"})
   While SX3->( !EOF() .and. X3_ARQUIVO == SZ7)
      If X3USO( SX3->X3_USADO ).and. SX3->X3_BROWSE == 'S' .and. (SX3->X3_CAMPO != "Z7_DESCOND" .and. SX3->X3_CAMPO != "Z7_TABPR" .and. SX3->X3_CAMPO != "Z7_OBSBIO";
         .and. SX3->X3_CAMPO != "Z7_OBS" .and. SX3->X3_CAMPO != "Z7_TERMO")
         SX3->(AADD( aCPO,{X3_CAMPO,"",X3Titulo(),SX3->X3_PICTURE}))
      Endif
      SX3->(dbSkip())
   EndDo
   AADD(aCPO,{"LEG",,"","@!"})
Return Nil
Static Function _criaArq()
   Local aCampos := {}
   Local cQuery  := ""
   lOCAL NX:=0
   LOCAL _NX:=0
   AADD(aCampos,{"OK" , "C", 02, 0}) // CAMPO DE SELEÇÃO
   AADD(aCampos,{"LEG", "C", 01, 0}) // CAMPO DE SELEÇÃO
   for nX := 2 to len(aCPO)- 1
      aTam:=TamSX3 (aCPO[nX,1])
      AADD(aCampos,{aCPO[nX,1],         aTam[3],aTam[1],aTam[2]})
   next
   cNomeArq   := CriaTrab(aCampos)
   cIndOrdPag := CriaTrab(Nil,.F.)
   If Select(_cTRB) <> 0
      DbSelectArea(_cTrb)
      (_cTrb)->(DbCloseArea())
   EndIf
   // -- gera arquivo a ser usado na msSelect
   dbUseArea( .T., __cRDDNTTS, cNomeArq,_cTrb, .T., .F. )
   IndRegua(_cTrb,cNomeArq,"Z7_COD" ,,,OemToAnsi("Selecionando Registros...")) // Índice
   // -- filtro com cotacoes dentro da faixa 1 e 2
   cQuery += "SELECT *"+ ln
   cQuery += "FROM "+retSQLTab("SZ7")+ ln
   cQuery += "WHERE"+ ln
   cQuery += RetSqlCond("SZ7")+ ln
   // -- validacao de status 2 e 1
   cQuery += "AND ("+ ln
   cQuery += "Z7_STATUS='1'"+ ln
   cQuery += "OR  "+"Z7_STATUS='2')"+ ln
   // -- validacao de data
   cQuery += "AND "+"Z7_DTVENC BETWEEN "+"'"+dtos(date())+"'"+" AND '"+dtos(aParam[1])+"'"+ ln
   // -- validacao de hora faixa
   cQuery += "AND "+"Z7_HRVENC BETWEEN "+"'"+ time() +"'"+" AND '"+transform(aParam[2],x3Picture("Z7_HRVENC"))+"'"+ ln
   // -- filtra por uf do cliente
   if !Empty(aParam[3])
      cQuery += "AND "+"Z7_UFCLI='"+ aParam[3] +"'"+ ln
   endif
   // -- filtra por nome do usuario
   if !Empty(aParam[4])
      cQuery += "AND "+"Z7_HOSPNOM LIKE '"+ allTrim(aParam[4]) +"'"+ ln
   endif
   cQuery += "AND Z7_ORIGEM = 'B'"
   // -- cria arquivo fisico da tabela de cotacoes
   TCQUERY cQuery NEW ALIAS "COT"
   dbSelectArea(_cTRB)
   dbGoTop()
   // -- preenhe tabela do msSelect
   COT->(dbGoTop())
   while COT->(! eof())
      recLock(_cTRB,.T.)
      (_cTRB)->OK := ""
      // -- VALIDACAO CORES DA LEGENDA
      (_cTRB)->LEG := COT -> Z7_STATUS
      for _nX := 2 to len (aCPO)-1
         nPos := Ascan(aCampos,{|x| x[1] == aCPO[_nX,1]} )
         if aCampos[nPos,2] == "C" .or. aCampos[nPos,2] == "N"
            (_cTRB)->&(aCPO[_nX,1]) := COT->&(aCPO[_nX,1])
         elseif aCampos[nPos,2] == "D"
            (_cTRB)->&(aCPO[_nX,1]) := stod(COT->&(aCPO[_nX,1]))
         endIf
      next
      (_cTrb)->(msUnlock())
      COT->(dbSkip())
   endDo
   COT->(dbCloseArea())
Return NIl
// -- responsavel por fazer atualizacao em massa
Static Function grvMassa()
   LOCAL _NZ:=0
   dbselectarea(_CTRB)
   dbGoTop()
   dbselectarea("SZ7")
   dbSetOrder(2)  // FILIAL+COD
   while (_cTrb)->( !EOF())
      if !EMPTY((_cTrb)->OK)
         // -- validacoes do status
         dbselectarea("SZ7")
         dbSetOrder(2)  // FILIAL+COD
         DBSeek(xFilial("SZ7")+(_cTRB)->Z7_COD)
         reclock( SZ7, .F. )
         // -- atualiza dados de cabec do orcamento
         for _nZ := 1 to len (_aYesCPO)
            if _aYesCPO[_nZ] != 'NOUSER'
               SZ7->&(_aYesCPO[_nZ]) := M->&(_aYesCPO[_nZ])
            endif
         next _nZ
         // -- valida usuario
         IF Empty(SZ7->Z7_USUARIO)
            cCodUser  := ''
            aRetUser  := {}
            nOrder    := 2   // pesquisar pelo nome do usuário
            cUsuario  := cUserName
            PswOrder(nOrder)
            If PswSeek( cUsuario, .T. )
               aRetUser := PswRet()
            endif
            //u_showArray(aRetUser)
            if len(aRetUser) > 0
               cCodUser := aRetUser[1,1]
            endif
            // -- pega codigo de vendedor
            dbselectarea("SU7")
            dbSetOrder(4)
            DBSeek( xFilial('SU7')+cCodUser)
            SZ7->Z7_USUARIO := Upper(cUserName)
            SZ7->Z7_VEND1   := SU7->U7_CODVEN
         endif
         // -- atualiza o status
         SZ7->Z7_STATUS:= "3"
         SZ7->(msUnlock())
         // -- envia resposta para cotacao corrente
         U_FB105WS((_cTrb)->Z7_COD,.F.)
      endIf
      dbselectarea(_CTRB)
      dbSkip()
   endDo
Return Nil
//***********************************************
user function vz8prod(cprod)  // apresenta validações para o codigo do produto
   // machado - leef - 13/09/19
   // chamado 43228 - apresentar validações de produto = CCN
   // chamado do valid do campo Z8_PROD
   //------------------------------------
   local az8Area := getarea()
   local cbcodcli:= M->z7_cliente
   local cbloja  := M->z7_loja
   Local ENTER   := chr(13)+chr(10)
   Private filsb1:= xfilial("SB1")
   Private cAvisos := ""
   DBSELECTAREA("SB1")
   DBSETORDER(1)
   DBSEEK(FILSB1+cprod)
   // validade do registro ANVISA
   If !Empty(SB1->B1_MVALIDA)
      If ! Empty(SB1->B1_REGMS)
         If msDate() > SB1->B1_MVALIDA
            Alert("Produto com problema no Registro!")
            if empty(cAvisos)
               cAvisos:="Produto com problema no Registro!"+ENTER
            else
               cAvisos:=cAvisos+"Produto com problema no Registro!"+ENTER
            endif
         EndIf
      endif
   endif
   // observacoes do cadastro de produto
   cMsg := AllTrim( SB1->B1_MAVISO )
   If !Empty( cMsg )
      MsgInfo( cMsg, "Atenção!! (fb108fat)" )
      if empty(cAvisos)
         cAvisos:=cMsg+ENTER
      else
         cAvisos:=cAvisos+cMsg+ENTER
      endif
   Endif
   if !empty(cprod)
      // StaticCall(FB902TMK,VALDCOM,"TMK",cbcodcli, cbloja, cprod) // VALIDAÇÕES COMERCIAIS - 27/03/19
      u_VALDCOM('',cbcodcli,if( sua->ua_prospec,"P",  cbloja), cprod)   /// Alterado por assis, identifiquei que falta um parametro.
   endif
   restarea(az8area)
Return .t.
//************************************
static function FaixaOk  // valida a faixa de preco do cliente
   //  Machado - Leef - 02/10/19
   local aHeader:=oGridIt:aHeader
   local aCols  :=oGridIt:aCols
   local N      :=oGridIt:oBrowse:nAt
   local nPosCod:=aScan(aHeader,{|x| ALLTRIM(x[02]) == "Z8_PROD"})
   local nPosMp :=aScan(aHeader,{|x| ALLTRIM(x[02]) == "Z8_MPLUCRO"})
   local nPosPe :=aScan(aHeader,{|x| ALLTRIM(x[02]) == "Z8_PRCESP"})
   local z8prod   :=ACOLS[N][NPOSCod]
   local z8mplucro:=ACOLS[N][NPOSMP]
   local z8prcesp :=ACOLS[N][NPOSPE]
   local filsa1   :=xfilial("SA1")
   local filsz8   :=xfilial("SZ8")
   local c5classi :=posicione("SA1",1,filsa1+m->z7_cliente+m->z7_loja,"A1_CLASVEN")
   local mgmin    :=2
   local lRet     :=.t.
   Local i        :=0
   if empty(ACOLS[N][NPOSCOD])
      return .t.
   endif
   if C5CLASSI=="A"
      mgmin:=-2
   elseif C5CLASSI=="B"
      mgmin:=0
   endif
   if ascan(avisofx, z8prod)==0
      if z8mplucro<mgmin .and. z8prcesp==0
         if ascan(avisofx, z8prod)==0
            aadd(avisofx, z8prod)
         endif
      endif
   endif
   //------------------------------------------
   // força gravacao na tabela fisica
   nPosSeq := aScan(aHeader,{|x| alltrim(x[02]) == "Z8_SEQ"})
   dbselectarea("SZ8")
   dbsetorder(1)  // filial+cod+seq
   dbseek(filsz8+sz7->z7_cod+ACOLS[N][nPosSeq])
   if found()
      reclock("SZ8",.f.)
      for i:=1 to len(aHeader)
         xcampo:="SZ8->"+alltrim(aHeader[i,2])
         if xCampo<>"SZ8->Z8_LEG"
            xcont :=ACOLS[N][i]
            &(xcampo):=xcont
         Endif
      Next
      msunlock()
   else
      alert("falha na sincronização fisica")
   endif
return lRet
//************************************
User Function ToCCN(pCodBion, pCodVend, lRoboBio)
   // leef - machado - 13/07/20
   // gera ou atualiza contações do SZ7 -> CCN
   // SZ7->SUA  SZ8->SUB
   // use apenas no FB108FAT
   //-------------------------------------------
   local filsua :=xfilial("SUA")
   local filsuB :=xfilial("SUB")
   local filsZ7 :=xfilial("SZ7")
   local filsZ8 :=xfilial("SZ8")
   local filsA1 :=xfilial("SA1")
   local filsUS :=xfilial("SUS")
   local filsB1 :=xfilial("SB1")
   local filSA3 :=xfilial("SA3")
   local uanum  :=""
   local uavend :=""
   local ultitem:="00"
   local cqry   :=""
   local itemtot:=0
   local itemres:=0
   local ccnarea:=getarea()
   local lFound :=.f.
   local jafat  :=""
   DEFAULT pCodBion:=sz7->z7_codBION
   Default pCodVend:=""  // só terá conteudo quando chamado pelo schedule.
   DEFAULT lRoboBio:=.f.
   if pCodBion=="SZ7"
      pCodBion:=sz7->z7_codBION
   endif
   //posiciona na cotação bio
   dbselectarea("SZ7")
   dbsetorder(3)  // filial+codbion+origem
   dbseek(filsz7+pCodBion+"B")
   if !found()
      msgalert(pCodBion, 'Cotação não localizada !')
      restarea(ccnarea)
      return .f.
   endif
   //verifica se tem itens para integrar
   dbselectarea("SZ8")
   dbsetorder(1)  // filial+cod+seq
   dbseek(filsz8+sz7->z7_cod)
   itemtot:=0
   itemres:=0
   do while !eof() .and. sz7->z7_cod==sz8->z8_cod .and. sz7->z7_filial=sz8->z8_filial
      if !empty(sz8->z8_prod)
         itemres:=itemres+1
      endif
      dbselectarea("SZ8")
      dbskip()
   enddo
   if itemres==0
      //msgalert("Responda a cotação antes de integrar com CCN !","Cotação não respondida")
      restarea(ccnarea)
      return
   endif
   //acha vendedor
   dbSelectArea("SA3")
   if empty(pCodVend)
      dbSetOrder(7)  // filial+codusr
      dbSeek(filsa3+RetCodUsr())
   else
      dbSetOrder(1)  // filial+cod
      dbSeek(filsa3+pCodVend)
   endif
   uavend:= SA3->A3_COD
   //
   IF EMPTY(SA3->A3_COD)
      msgalert("Usuario logado não tem codigo de vendedor !","Usuario Invalido")
      restarea(ccnarea)
      return ""
   ENDIF
   if empty(sz7->z7_vend1) .OR. sz7->z7_vend1=='000204'   // ROBOCOM
      if empty(pCodVend)
         if !MsgNoYes( "Deseja Apropriar-se dela ?", "Cotação Sem Vendedor Definido" )
            restarea(ccnarea)
            return ""
         endif
      endif
      dbselectarea("SZ7")
      reclock("SZ7",.f.)
      sz7->z7_vend1  :=SA3->A3_COD
      sz7->z7_usuario:=sa3->a3_NREDUZ
      MSUNLOCK()
      // verifica se a cotação ja está no CCN, se estivr, apaga
      DbSelectArea("SUA")
      dbsetorder(14)  // filial+codbio
      dbseek(xFilial("SUA")+sz7->z7_codBION)
      if found() .and. sua->UA_VEND=='000204'
         DbSelectArea("SUB") 
         dbsetorder(1)  // filial+num
         dbseek(sua->ua_filial+sua->ua_num)
         do while !eof() .and. sua->ua_filial+sua->ua_num==sub->ub_filial+sub->UB_NUM
            reclock("SUB", .f.)
            dbdelete()
            msunlock()
            dbskip()
         ENDDO
         DbSelectArea("SUA")
         RecLock("SUA", .f.)
         sua->ua_errint:="Passou para "+SA3->A3_COD+" "+dtoc(date())+" "+time()
         dbdelete()
         MsUnlock()
      endif
      dbselectarea("SZ7")
      //-------------------------------------------------------
      lRoboBio:=.f.  // tira da fila do robo de resposta automatica.
   ELSE
      IF SA3->A3_COD<> sz7->z7_vend1
         if empty(pCodVend)
            msgalert("Cotação já associada ao vendedor "+sz7->z7_vend1, "Vendedor já associado !")
         else
            //u_lfconout("Cotacao ja com vendedor "+sz7->z7_vend1+" Nao pode associar ao "+pCodVend)
         endif
         restarea(ccnarea)
         return ""
      endif
   endif
   //posioiona no cliente
   dbselectarea("SA1")
   dbsetorder(1)
   dbseek(filsa1+sz7->z7_cliente+sz7->z7_loja)
   //posiciona nos prospects
   dbselectarea("SUS")
   dbsetorder(1)
   dbseek(filsus+sz7->z7_cliente+sz7->z7_loja)
   // posiciona na cotação no ccn
   dbselectarea("SUA")
   dbsetorder(14)  // filia+codbion
   dbseek(filsua+pCodBion)
   LFOUND:=found()
   if lfound
      // verifica se o vendedor é o mesmo
      if sua->ua_vend<>sz7->z7_vend1
         msgalert("Cotação já no CCN com o vendedor "+sua->ua_vend, "Vendedor já associado !")
         restarea(ccnarea)
         return ""
      endif
      uanum:=SUA->UA_NUM
      //obtem ultimo item da cotação na sub (caso exista)
      cqry:="SELECT MAX(UB_ITEM) AS UBITEM FROM "+RETSQLNAME("SUB")+" WHERE UB_NUM='"+UANUM+"' AND D_E_L_E_T_=' ' AND UB_FILIAL='"+FILSUB+"'"
      TCQUERY cQry NEW ALIAS "XSUB"
      dbgotop()
      ultitem:=if(eof(),'00',xsub->ubitem)
      dbclosearea()
   endif
   BEGIN TRANSACTION
      IF !lfound
         ultitem:='00'
         // nao achou, cria uma com dados basicos
         uanum:=GetSXENum("SUA", "UA_NUM")
         ConfirmSx8()
         reclock("SUA",.t.)
         SUA->UA_FILIAL :=filSUA
         SUA->UA_NUM    :=uanum
         sua->ua_codbion:=pCodBion
         SUA->UA_EMISSAO:=dDatabase
         SUA->UA_VEND   :=uavend
         SUA->UA_MVEND  :=posicione("SA3",1,xFilial("SA3")+uavend,"A3_NOME")
         SUA->UA_CLIENTE:=sz7->z7_cliente
         SUA->UA_LOJA   :=sz7->z7_loja
         SUA->UA_MORIGEM:='06'  // bionexo ver SX5 1Z
         SUA->UA_PROSPEC:=(SZ7->Z7_TPCLIEN=='P')
         SUA->UA_DTLIM  :=SZ7->Z7_DTVENC+2  // cleiton 061020
         SUA->UA_VEND2  :=if(SZ7->Z7_TPCLIEN=='P' .or. empty(SA1->A1_VEND2),"000127",SA1->A1_VEND2)
         SUA->UA_VOPE   :=uavend
         if (SZ7->Z7_TPCLIEN=='C')
            SUA->UA_MVLCURT:=SA1->A1_MDIAVLT
         ENDIF
         SUA->UA_PRTINT :='BIO'
         SUA->UA_LABINT :='BIO'
         SUA->UA_STATINT:='001'
         MSUNLOCK()
      endif
      //atualiza/inclui itens
      dbselectarea("SZ8")
      dbsetorder(1)  // filial+cod+seq
      dbseek(filsz8+sz7->z7_cod)
      itemtot:=0
      itemres:=0
      do while !eof() .and. sz7->z7_cod==sz8->z8_cod .and. sz7->z7_filial=sz8->z8_filial
         itemtot:=itemtot+1
         if !empty(sz8->z8_prod)
            if lRoboBio .and. sz8->z8_robo<>"SIM"
               // neste ponto, o item ainda está sob dominio do robo (ver RoboBio.Prw)
               // entao itens que não sao controlados pelo robo nao devem ir pro CCN.
               dbselectarea("SZ8")
               dbskip()
               loop
            endif
            itemres:=itemres+1
            //-------------------
            DBselectarea("SB1")
            dbsetorder(1)
            dbseek(filSB1+sz8->z8_prod)
            //-------------------
            dbselectarea("SUB")
            dbsetorder(4)  // filial+codbio+seqbio
            dbseek(filsub+sz8->z8_COD+sz8->z8_seq)
            if !found()
               novoitem:=soma1(ultitem)
               ultitem :=novoitem
               reclock("SUB",.t.)
               SUB->UB_FILIAL:=filSUB
               SUB->UB_ITEM  :=novoitem
               SUB->UB_NUM   :=uanum
               SUB->UB_CODBIO:=sz8->z8_COD
               SUB->UB_SEQBIO:=sz8->z8_seq
               SUB->UB_COTCLI:=SZ7->Z7_CODBION
               SUB->UB_PRDCLI:=SZ8->Z8_PRODBIO
               SUB->UB_PRTINT :='BIO'
               SUB->UB_LABINT :='BIO'
               SUB->UB_STATINT:='001'
            else
               if !empty(sub->ub_numpv)
                  // ja tem pedido, nao pode ser alterado !
                  jafat:=jafat+sz8->z8_seq+';'
                  dbselectarea("SZ8")
                  dbskip()
                  loop
               endif
               reclock("SUB",.f.)
            endif
            IF sz8->z8_prcunit<=0
               DBDELETE()
            ELSE
               SUB->UB_ITEMPC :=PADL(ALLTRIM(sz8->z8_seq),6,'0')
               SUB->UB_PRODUTO:=sz8->z8_prod
               SUB->UB_DTVALID:=SB1->B1_MVALIDA
               SUB->UB_UM     :=SB1->B1_UM
               SUB->UB_QUANT  :=sz8->z8_quant
               SUB->UB_VRUNIT :=sz8->z8_prcunit
               SUB->UB_VLRITEM:=sz8->z8_quant*sz8->z8_prcunit
               SUB->UB_MPLUCRO:=sz8->z8_mplucro
               SUB->UB_PRESP  :=if(sz8->z8_prcunit==sz8->z8_prcesp,"S","N")
            ENDIF
            msunlock()
         endif
         dbselectarea("SZ8")
         if !lRoboBio
            // na apropriacao manual desabilita o robo para que nao seja executado.
            reclock("SZ8",.f.)
            SZ8->Z8_ROBO:=""
            MsUnlock()
         endif
         dbskip()
      enddo
      reclock("SUA",.f.)
      SUA->UA_MNITECL:=itemtot
      msunlock()
   END TRANSACTION
   if !empty(jafat)
      if isblind()
         //u_lfconout("Alguns itens já foram faturados e não foram atualizados: "+jafat)
      else
         msgalert(jafat, 'Alguns itens já foram faturados e não foram atualizados:')
      endif
   endif
   restarea(ccnarea)
Return uanum
//************************************
