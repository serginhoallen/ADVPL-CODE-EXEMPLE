//{IX} ================================================================================31/08/20
//{IX} 000042 = user function FB101COM                             
//{IX} 000061 = Static Function MenuDef  //Adicionando opções
//{IX} 000066 = STATIC function TelaCot
//{IX} 000203 = User Function FB101PRC
//{IX} 000209 = Static Function Analisa(cNumCot)
//{IX} 000265 = Static Function FamCot()   //Retorna array com os codigos das familias existentes na cotação.
//{IX} 000280 = Static Function _CriaTRB(aFams)   // Cria arquivo de trabalho
//{IX} 000361 = Static Function CarregaTrb()   // Carrega arquivo de trabalho TTRB para a MarkBrow.
//{IX} 000452 = User Function TotForn(pFim)   // -- Tela com os totais por fornecedor
//{IX} 000534 = user function l101ok   // valida linha de abatimento
//{IX} 000539 = Static Function JustifCot(cCodFam)  // Tela que exibe e grava as justificativas da cotação
//{IX} 000587 = Static Function TotalPed(cNumPed)   // Função que retorno o valor total do Pedido de compra
//{IX} 000601 = Static Function MHosTot()
//{IX} 000611 = Static Function FamAnt   // Volta para a familia anterior
//{IX} 000620 = Static Function FamPrx(pPonto)   // Avança para a próxima familia
//{IX} 000647 = static function SelFam(pfam)
//{IX} 000652 = STATIC FUNCTION ATUTELA
//{IX} 000671 = static function SubTot
//{IX} 000723 = static function SaiDaCot
//{IX} 000729 = static function finaliza  // atualiza aNDFAut e finaliza totais
//{IX} 000741 = user function incanx(pc7filial, pc7num)   // inclui anexo no banco de conhecimento
//{IX} 000807 = User Function MA120BUT()
//{IX} 000812 = static function geraped
//{IX} 001181 = static function sts(pval)   // barra de status
//{IX} 001197 = Static Function GrvJusEnd(aPedidos)   // tela para o preenchimento do Endereço de entrega e grava as Justivicativas na cotação e pedido de compra
//{IX} 001293 = user function teste1
//{IX} 001296 = user function teste2
//{IX} ================================================================================
#include 'totvs.ch'
#INCLUDE "FWBROWSE.CH"
#Include 'FWMVCDef.ch'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'                                            //  COM NDF A PARTIR DE 19/05/20
#INCLUDE 'COLORS.CH'                                          //  GRAVANDO OBS NO PEDIDO
#INCLUDE "TBICONN.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#Include "TopConn.ch"
//**************************************
user function FB101COM
   Local oBrowse
   local mvblqcot:=getmv("MV_BLQCOT")
   if mvblqcot==.t.
      alert("Para o correto funcionamento MV_BLQCOT deve ser .F.")
   endif
   oBrowse := FWMBrowse():New()  // Instanciamento da Classe de Browse
   oBrowse:SetAlias('SC8')   // Definição da tabela do Browse
   oBrowse:SetDescription('Cotações - 31/08/20') // Titulo da Browse
   // legendas conforme mata161
   oBrowse:AddLegend("Empty(C8_NUMPED).And.C8_PRECO<>0.And.!Empty(C8_COND)"                                      , "GREEN" ,"Em Analise")
   oBrowse:AddLegend("!Empty(C8_NUMPED)"                                                                         , "RED"  ,"Analisada")
   oBrowse:AddLegend("C8_PRECO==0.And.Empty(C8_NUMPED)"                                                          , "YELLOW" ,"Em Aberto - Não Cotada")
   oBrowse:AddLegend("(SC8->(FieldPos('C8_ACCNUM'))>0 .And. !Empty(SC8->C8_ACCNUM) .And. !Empty(SC8->C8_NUMPED))", "BLUE"  ,"Cotação do MarketPlace")
   //
   //oBrowse:DisableDetails()   // Opcionalmente pode ser desligado a exibição dos detalhes
   oBrowse:Activate()     // Ativação da Classe
return
//**************************************
Static Function MenuDef  //Adicionando opções
   Local aRot := {}
   ADD OPTION aRot TITLE 'Analise Por Familia' ACTION 'u_FB101PRC'  OPERATION 6  ACCESS 0 //OPERATION X
Return aRot
//**************************************
STATIC function TelaCot
   Local nOpc         := GD_INSERT+GD_DELETE+GD_UPDATE
   Local Ni
   Local nmarcas      :=0
   Private lbFam      :={}
   Private aCoFam     := {}
   Private aCosTot    := {}
   Private aHoFam     := {}
   Private aHosTot    := {}
   Private cPagina    := Space(10)
   Private nFiltroVal := 0
   Private noFam  := 0
   SetPrvt("oDlg1","oBrwItens","oGrp1","oSay1","oSay3","oSay4","oGet1","oGet3","oGet4","oBtn7","oBtn1","oBtn2")
   SetPrvt("oBtn4","oBtn5","oBtn6","oBtn8","oGrp2","oFam","osTot","oGrp3","oLbox1","oGet4")
   for nI:=1 to len(aFams)
      aadd(lbfam," |"+aFams[nI,1] + " " + Alltrim(aFams[nI,2]))
   next
   // carga inicial do aCosTot caso seja uma continuação
   dbselectarea("TTRB")
   dbsetorder(1)
   dbgotop()
   cMark:=getMark()  // marca padrão
   do while !eof()
      if !Empty(ttrb->OK)
         cMark:=ttrb->OK  // marca em uso
         // marca familia como já avaliada
         poslbfam:=ascan(lbfam,{|x| TTRB->B1_ZCODFAM$x})
         nmarcas:=val(left(lbfam[poslbfam],1))
         if nmarcas==0
            lbfam[poslbfam]:="1"+substr(lbfam[poslbfam],2,200)
         else
            nmarcas:=nmarcas+1
            lbfam[poslbfam]:=str(nmarcas,1,0)+substr(lbfam[poslbfam],2,200)
         endif
         //
         postot:=ascan(aCosTot,{|x| x[6]==TTRB->C8_FORNECE .and. x[7]==TTRB->C8_LOJA})
         if postot==0
            emhaver:=U_AVISANDF(TTRB->C8_FORNECE,TTRB->C8_LOJA,1)
            legcor:=if(emhaver>0,oVermelho, oBranco)
            //            1      2                      3 4       5 6                7              8
            aadd(aCosTot,{legcor,left(TTRB->A2_NOME,15),0,emhaver,0,TTRB->C8_FORNECE,TTRB->C8_LOJA,.F.})
            postot:=ascan(aCosTot,{|x| x[6]==TTRB->C8_FORNECE .and. x[7]==TTRB->C8_LOJA})
         endif
         aCosTot[postot][3]:=aCosTot[postot][3]+(TTRB->C8_QUANT * TTRB->C8_PRECO)
      endif
      dbskip()
   enddo
   //***************************************
   //aPergs   := {}
   //aParamBox := {}
   //aRet    := {}
   //aAdd(aParamBox,{1,"LARGURA"       ,1,"9999","","","",20,.F.}) // Tipo numérico
   //aAdd(aParamBox,{1,"ALTURA"        ,1,"9999","","","",20,.F.}) // Tipo numérico
   //aAdd(aParamBox,{1,"FAMILIA"       ,70,"999","","","",20,.F.}) // Tipo numérico
   //aAdd(aParamBox,{1,"ITENS"         ,20,"999","","","",20,.F.}) // Tipo numérico
   //aAdd(aParamBox,{1,"BOTOES"        ,10,"999","","","",20,.F.}) // Tipo numérico
   //aAdd(aParamBox,{1,"DIMINUIR"      ,800,"9999","","","",20,.F.}) // Tipo numérico
   //ParamBox(aParamBox,"PROPORÇÕES",@aRet)
   ////***************************************
   //IF ARET[6]==0
   //   EXIT
   //ENDIF
   dbselectarea("TTRB")
   dbsetorder(1)
   dbgotop()
   oFont1:= TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
   oSize := FwDefSize():New( .F.)
   oSize:AddObject( "FAMILIAS" , 100, 70, .F., .F.  )
   oSize:AddObject( "ITENS"    , 100, 20, .F., .T.  )
   oSize:AddObject( "BOTOES"   , 100, 15, .F., .F.  )
   oSize:Process()
   //==================================
   oDlg1:= MSDialog():New( oSize:aWindSize[1],oSize:aWindSize[2],oSize:aWindSize[3],oSize:aWindSize[4],"Analise de Cotações Por Familia - 31/08/2020",,,.F.,,,,,,.T.,,,.T. )
   //==================================
   PLININI:=oSize:GetDimension("FAMILIAS","LININI")
   PCOLINI:=oSize:GetDimension("FAMILIAS","COLINI")
   PLINEND:=oSize:GetDimension("FAMILIAS","LINEND")
   PCOLEND:=oSize:aWindSize[4]-if(RetCodUsr()$'000039/000040',680,800)  // daniel e rafael 680
   oGrp1      := TGroup():New(  PLININI,PCOLINI,PLINEND,132,"Informações",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay1      := TSay():New(    PLININI+012,012,{||"Cotação"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3      := TSay():New(    PLININI+024,012,{||"Pagina"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay4      := TSay():New(    PLININI+036,012,{||"Filtrar Valor >="},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
   oGet1      := TGet():New(    PLININI+012,060,{|u| If(PCount()>0,cNumCota:=u,cNumCota)}    ,oGrp1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNumCota",,)
   oGet2      := TGet():New(    PLININI+024,060,{|u| If(PCount()>0,cPagina:=u,cPagina)}      ,oGrp1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cPagina",,)
   oGet3      := TGet():New(    PLININI+036,060,{|u| If(PCount()>0,nFiltroVal:=u,nFiltroVal)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nFiltroVal",,)
   oBtn1      := TButton():New( PLININI+048,060,"Aplica",oGrp1,{||AtuTela()},024,012,,,,.T.,,"",,,,.F. )
   //==================================
   oGrp2      := TGroup():New(  PLININI,140,PLINEND,408,"Familias",ogrp1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oLBox1     := TListBox():New(PLININI+008,144,,lbFam,256,060,,oGrp2,,CLR_BLACK,CLR_WHITE,.T.,,{||SelFam(oLbox1:nAt)},oFont1,"",,,,,,, )
   //==================================
   oGrp3      := TGroup():New(  PLININI,416,PLINEND,PCOLEND,"Totais",ogrp1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   MHosTot()
   osTot      := MsNewGetDados():New(PLININI+008,420,068,PCOLEND-5,nOpc,'AllwaysTrue()','AllwaysTrue()','',{},0,99,'AllwaysTrue()','','AllwaysTrue()',oGrp3,aHosTot,aCosTot )
   //==================================
   DbSelectArea("TTRB")
   dbsetorder(1)
   PLININI:=oSize:GetDimension("ITENS","LININI")
   PCOLINI:=oSize:GetDimension("ITENS","COLINI")
   PLINEND:=oSize:GetDimension("ITENS","LINEND")
   oBrwItens  := MsSelect():New( "TTRB","OK","",{{"C8_ITEM"   ,"","Item",""},;
   {"C8_PRODUTO","","Produto",""},;
   {"B1_DESC"   ,"","Descricao",""},;
   {"C8_QUANT"  ,"","Quantidade","@E 9,999,999.9999"},;
   {"C8_PRECO"  ,"","Preco Unit","@E 999,999,999.99999"},;
   {"C8_TOTAL"  ,"","Total Item",""},;
   {"OK","","OK",""},;
   {"A2_NOME"   ,"","Razao Social",""},;
   {"C8_SPRDFOR","","Cod Prd Forn",""},;
   {"C8_SMARCAF","","Marca Fabric",""},;
   {"C8_SCODIGF","","Cod Fabrican",""},;
   {"C8_PRAZO"  ,"","Prazo Entreg.",""},;
   {"C8_SOBSWF" ,"","Obs Workflow",""},;
   {"C8_OBS"    ,"","Observacoes",""},;
   {"C8_DATPRF" ,"","Necessidade",""},;
   {"C8_FORNECE","","Fornecedor",""},;
   {"C8_LOJA"   ,"","Loja",""},;
   {"C8_MAILCOT","","eMAIL",""}},.F.,cMark,{PLININI,PCOLINI,PLINEND,PCOLEND},,, oDlg1 )
   oBrwItens:bMark:={||SubTot()}
   //==================================
   PLININI:=oSize:GetDimension("BOTOES","LININI")
   PCOLINI:=oSize:GetDimension("BOTOES","COLINI")
   PLINEND:=oSize:GetDimension("BOTOES","LINEND")
   PCOLEND:=oSize:GetDimension("BOTOES","COLEND")
   oGetSts    := TGet():New( PLININI,004,{|u| If(PCount()>0,cStatus:=u,cStatus)},oDlg1,176,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cStatus",,)
   oBtn4      := TButton():New( PLININI,456,"Finaliza"  ,oDlg1,{||FamPrx(2)},037,012,,,,.T.,,"",,,,.F. )
   oBtn5      := TButton():New( PLININI,356,"Sai"       ,oDlg1,{||SaiDaCot()},037,012,,,,.T.,,"",,,,.F. )
   oBtn6      := TButton():New( PLININI,408,"Totais"    ,oDlg1,{||U_TotForn(.f.)},037,012,,,,.T.,,"",,,,.F. )
   oBtn7      := TButton():New( PLININI,608,"Próxima"   ,oDlg1,{||FamPrx(1)},037,012,,,,.T.,,"",,,,.F. )
   oBtn8      := TButton():New( PLININI,552,"Anterior"  ,oDlg1,{||FamAnt()},037,012,,,,.T.,,"",,,,.F. )
   //==================================
   AtuTela()
   osTot:oBrowse:SetArray( aCosTot )
   osTot:aCols := aCosTot
   osTot:oBrowse:Refresh(.t.)
   oDlg1:Activate(,,,.T.)
Return
//**************************************
User Function FB101PRC
   Private CNUMCOT:=SC8->C8_NUM
   //TCSqlExec("UPDATE "+RetSQLName("SC8")+" SET C8_NUMPRO='01' WHERE C8_NUMPRO=''")
   Processa( {|| Analisa(cNumCot) }, "Aguarde...", "Criando Paginas Por Familia " + cNumCot ,.F.)
Return
//**************************************
Static Function Analisa(cNumCot)
   // variaveis para o restante do codigo
   Private aFams    := {}
   Private nFamAtu  := 1
   Private cCRLF    := CHR(13) + CHR(10)
   Private cTitulo  := "Analise de Cotação"
   Private _cNumCot := cNumCot
   Private aCotCabec:= {}
   Private aCotItens:= {}
   Private nIndItem := 1
   Private lSelFam
   Private cFiltro  :=""
   Private cNumCota := cNumCot
   Private cStatus  := Space(50)
   Private filsa2:=xFilial("SA2")
   Private filSc8:=xFilial("SC8")
   Private FILSC1:=xFilial("SC1")
   Private filSB1:=xFilial("SB1")
   Private filZB0:=xFilial("ZB0")
   Private filSC7:=xFilial("SC7")
   Private filSE2:=xFilial("SE2")
   Private ctmp101  :=""
   Private oVerde   := LoadBitmap( GetResources(), "BR_VERDE" )
   Private oVermelho:= LoadBitmap( GetResources(), "BR_VERMELHO" )
   Private oAmarelo := LoadBitmap( GetResources(), "BR_AMARELO" )
   Private oPreto   := LoadBitmap( GetResources(), "BR_PRETO" )
   Private oAzul    := LoadBitmap( GetResources(), "BR_AZUL" )
   Private oCinza   := LoadBitmap( GetResources(), "BR_CINZA" )
   Private oBranco  := LoadBitmap( GetResources(), "BR_BRANCO" )
   Private aNdfAut  := {}  // NDFs autorizados  - machado 12/11/19
   If SC8->C8_PRECO == 0
      MsgAlert("Esta Cotação não foi respondida pelo fornecedor.", cNumCota)
      Return
   EndIf
   //
   // Funcao que retorna as familias existentes na cotação
   aFams := FamCot()
   // Crio TTRB utilizado no MsSelect
   _CriaTrb(aFams)
   // Cria os registros do arquivo de trabalho
   // Adicionei todos os itens da familia no mesmo TTRB, a cada etapa vou atualizando o filtro
   If ! CarregaTrb()
      MsgAlert("Esta cotação já está encerrada.",cTitulo)
      Return
   EndIf
   TelaCot()
   if !empty(ctmp101)
      IF File(ctmp101 + GetDBExtension())
         FErase(ctmp101+ GetDBExtension())
      ENDIF
      IF File(ctmp101 + OrdBagExt())
         Ferase(ctmp101+ OrdBagExt())
      ENDIF
   endif
Return
//*****************************************************
Static Function FamCot()   //Retorna array com os codigos das familias existentes na cotação.
   Local _aFams := {}
   Local cQry := ""
   cQry := "SELECT Distinct(B1_ZCODFAM), ZB0_DESCRI "
   cQry += " FROM " + RetSQLName("SC8") + " SC8"
   cQry += " INNER JOIN "+RetSQLName("SB1") + " SB1 ON (C8_PRODUTO=B1_COD     AND SB1.D_E_L_E_T_ = '')"
   cQry += " INNER JOIN "+RetSQLName("ZB0") + " ZB0 ON (B1_ZCODFAM=ZB0_CODIGO AND ZB0.D_E_L_E_T_ = '')"
   cQry += " WHERE SC8.D_E_L_E_T_ = ''  "
   cQry += " AND C8_FILIAL = '" + filSc8 + "' "
   cQry += " AND C8_NUM = '" + _cNumCot + "' "
   cQry += " AND C8_NUMPED=''"
   //MemoWrite("C:\temp\fb101Com-FamCot.txt", cQry)
   _aFams := U_Qry2Array(cQry)
Return _aFams
//*****************************************************
Static Function _CriaTRB(aFams)   // Cria arquivo de trabalho
   Local aCampos  := {}
   AADD(aCampos,{"OK", "C", 02, 0}) // CAMPO DE SELEÇÃO
   aTam:=TamSX3 ("C8_ITEM")
   AADD(aCampos,{"C8_ITEM", aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_PRODUTO")
   AADD(aCampos,{"C8_PRODUTO", aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("B1_DESC")
   AADD(aCampos,{"B1_DESC", aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_QUANT")
   aADD(aCampos,{"C8_QUANT",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_PRECO")
   aADD(aCampos,{"C8_PRECO",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_TOTAL")
   aADD(aCampos,{"C8_TOTAL",  "C",17,0})
   aTam:=TamSX3 ("B1_ZCODFAM")
   aADD(aCampos,{"B1_ZCODFAM",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_DATPRF")
   aADD(aCampos,{"C8_DATPRF",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_PRAZO")
   aADD(aCampos,{"C8_PRAZO",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_FORNECE")
   aADD(aCampos,{"C8_FORNECE",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_LOJA")
   aADD(aCampos,{"C8_LOJA",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("A2_NOME")
   aADD(aCampos,{"A2_NOME",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("A2_CGC")
   aADD(aCampos,{"A2_CGC",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_OBS")
   aADD(aCampos,{"C8_OBS",  'C',100,0})
   aTam:=TamSX3 ("C8_SPRDFOR")
   aADD(aCampos,{"C8_SPRDFOR",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_SMARCAF")
   aADD(aCampos,{"C8_SMARCAF",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_SCODIGF")
   aADD(aCampos,{"C8_SCODIGF",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_SOBSWF")
   aADD(aCampos,{"C8_SOBSWF",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_SJUSTIF")
   aADD(aCampos,{"C8_SJUSTIF",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_SENTREG")
   aADD(aCampos,{"C8_SENTREG",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C7_OBS")
   aADD(aCampos,{"C7_OBS",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("B1_GRUPO")
   AADD(aCampos,{"B1_GRUPO", aTam[3],aTam[1],aTam[2]}) // DEFINE SE EH PRODUTO PAI '0000'
   aTam:=TamSX3 ("C8_NUM")
   aADD(aCampos,{"C8_NUM",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_FILIAL")
   aADD(aCampos,{"C8_FILIAL",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_MAILCOT")
   aADD(aCampos,{"C8_MAILCOT",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C1_CC")
   aADD(aCampos,{"C1_CC",  aTam[3],aTam[1],aTam[2]})  // PATRIQUE
   aTam:=TamSX3 ("C8_NUMSC")
   aADD(aCampos,{"C8_NUMSC",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C8_ITEMSC")
   aADD(aCampos,{"C8_ITEMSC",  aTam[3],aTam[1],aTam[2]})
   aTam:=TamSX3 ("C1_LOCAL")
   aADD(aCampos,{"C1_LOCAL",  aTam[3],aTam[1],aTam[2]})
   If Select("TTRB") <> 0
      dbSelectArea("TTRB")
      TTRB->(dbCloseArea())
   EndIf
   cIdxKey1:= "C8_TOTAL+C8_ITEM+C8_PRODUTO+C8_FORNECE+C8_LOJA"
   cIdxKey2:= "C8_PRODUTO+C8_FORNECE+C8_LOJA"
   cArqTrab:= CriaTrab( aCampos, .T. )
   cIndex  := CriaTrab(Nil, .F.)
   cIndex2 := CriaTrab(Nil, .F.)
   ctmp101 := cArqTrab  // compatibilidade
   dbUseArea(.T.,,cArqTrab,"TTRB",.F.,.F.)
   IndRegua( "TTRB", cindex , cIdxKey1 )
   IndRegua( "TTRB", cindex2, cIdxKey2 )
   dbclearindex()
   dbsetindex(cindex)
   dbsetindex(cindex2)
   dbsetorder(1)
   dbgotop()
Return
//**************************************
Static Function CarregaTrb()   // Carrega arquivo de trabalho TTRB para a MarkBrow.
   Local lContinua := .F.
   Local cQuery
   Local cAliasTmp
   cAliasTmp := GetNextAlias()
   cQuery := " SELECT * " + cCRLF
   cQuery += " FROM " + RetSQLName("SC8") + " SC8 " + cCRLF
   cQuery += " WHERE SC8.D_E_L_E_T_ = '' " + cCRLF
   cQuery += " AND C8_FILIAL = '"+ filSc8 +"' " + cCRLF
   cQuery += " AND C8_NUM = '" + _cNumCot + "' "  + cCRLF
   cQuery += " AND C8_NUMPED = '' "  + cCRLF
   cQuery += " AND C8_ITEMPED = '' "  + cCRLF
   cQuery += " ORDER BY C8_PRECO"  + cCRLF      // LEEF
   dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTmp, .F., .T. )
   dbSelectArea(cAliasTmp)
   Do While !(cAliasTmp)->(EoF())
      DBSELECTAREA("SB1")
      DBSETORDER(1)
      DBSEEK(FilSB1 + (cAliasTmp)->C8_PRODUTO)
      DBSELECTAREA("SA2")
      DBSETORDER(1)
      DBSEEK(FilSa2 + (cAliasTmp)->(C8_FORNECE+C8_LOJA))
      DBSELECTAREA("SC1")
      DBSETORDER(5)
      DBSEEK(FILSC1+(cAliasTmp)->C8_NUM+(cAliasTmp)->C8_PRODUTO+(cAliasTmp)->C8_IDENT)
      DBSELECTAREA("SC8")
      DBSETORDER(1)
      DBSEEK((cAliasTmp)->C8_FILIAL+(cAliasTmp)->C8_NUM+(cAliasTmp)->C8_FORNECE+(cAliasTmp)->C8_LOJA+(cAliasTmp)->C8_ITEM)
      //----------------
      dbSelectArea("TTRB")
      lContinua := .T.
      RecLock("TTRB",.T.)
      TTRB->OK           :=  ""
      TTRB->C8_ITEM      := (cAliasTmp)->C8_ITEM
      TTRB->C8_PRODUTO   := (cAliasTmp)->C8_PRODUTO
      TTRB->B1_DESC      := SB1->B1_DESC
      TTRB->C8_QUANT     := (cAliasTmp)->C8_QUANT
      TTRB->C8_PRECO     := (cAliasTmp)->C8_PRECO
      TTRB->C8_TOTAL     := PadL(Transform((cAliasTmp)->C8_TOTAL,"@E 999,999,999.99"),17)
      TTRB->B1_ZCODFAM   := SB1->B1_ZCODFAM
      TTRB->C8_DATPRF    := CTOD((cAliasTmp)->C8_DATPRF)
      TTRB->C8_PRAZO     := (cAliasTmp)->C8_PRAZO
      TTRB->C8_FORNECE   := (cAliasTmp)->C8_FORNECE
      TTRB->C8_LOJA      := (cAliasTmp)->C8_LOJA
      TTRB->A2_NOME      := SA2->A2_NOME
      TTRB->A2_CGC       := SA2->A2_CGC
      TTRB->C8_SPRDFOR   := (cAliasTmp)->C8_SPRDFOR
      TTRB->C8_SMARCAF   := (cAliasTmp)->C8_SMARCAF
      TTRB->C8_SCODIGF   := (cAliasTmp)->C8_SCODIGF
      //////////////////////////////////////////////////////////////////////////////////////////
      // Alterado em 26/04/2018 por Dario Jr. Motivo: Incompatibilidade com Protheus 12, linha comentada para posterior ajuste
      TTRB->C8_OBS       := SC8->C8_OBS
      // Fim de: Alterado em 26/04/2018 por Dario Jr. Motivo: Incompatibilidade com Protheus 12
      //////////////////////////////////////////////////////////////////////////////////////////
      TTRB->C8_SOBSWF    := (cAliasTmp)->C8_SOBSWF
      TTRB->C8_SJUSTIF   := (cAliasTmp)->C8_SJUSTIF
      TTRB->C7_OBS       := Space(TamSX3("C7_OBS")[01])
      TTRB->B1_GRUPO     := SB1->B1_GRUPO
      TTRB->C8_NUM       := (cAliasTmp)->C8_NUM
      TTRB->C8_FILIAL    := (cAliasTmp)->C8_FILIAL
      TTRB->C8_MAILCOT   := ALLTRIM((cAliasTmp)->C8_MAILCOT)
      TTRB->C1_CC        := SC1->C1_CC
      TTRB->C1_LOCAL     := SC1->C1_LOCAL
      TTRB->C8_NUMSC     := (cAliasTmp)->C8_NUMSC
      TTRB->C8_ITEMSC    := (cAliasTmp)->C8_ITEMSC
      MsUnLock()
      (cAliasTmp)->(dbSkip())
   EndDo
   (cAliasTmp)->(dbCloseArea())
   dbSelectArea("TTRB")
   dbsetorder(1)
   dbGotop()
   do while !eof()
      dbselectarea("SZB")
      dbsetorder(1) // filia+num+item+produto+fornece
      dbseek(TTRB->C8_FILIAL+TTRB->C8_NUM+TTRB->C8_ITEM+TTRB->C8_PRODUTO+TTRB->C8_FORNECE)
      IF FOUND()
         IF TTRB->OK<>SZB->ZB_OK
            dbSelectArea("TTRB")
            reclock("TTRB",.f.)
            TTRB->OK:=SZB->ZB_OK
            msunlock()
         endif
      endif
      dbSelectArea("TTRB")
      dbskip()
   enddo
   dbSelectArea("TTRB")
   dbGotop()
Return lContinua
//***********************************************
User Function TotForn(pFim)   // -- Tela com os totais por fornecedor
   Local nOpc := 3 // 1 = Confirmou, 2 = Cancelou e volta para o inicio, 3 = Cancelou e volta para a ultima
   Local aTotFor := {}
   local vazio   :=.t.
   Local nI
   Local aHeader := {}
   Local vRec
   PRIVATE _oDlg
   Private cNDFs
   SetPrvt("_oDlg","oSay1","oSay2","oBrw1","oBtn1","oBtn2","oBtn3","oMGet1")
   // parametro pFim indica se a chamada é de subtotal (.f.) ou final de total (.t.)
   // Monta array com os totais
   dbselectarea("TTRB")
   vRec:=RECNO()
   dbsetorder(1)
   SET FILTER TO
   TTRB->(DbGotop())
   //aTotFor[1]=codforn
   //aTotFor[2]=lojforn
   //aTotFor[3]=nomforn
   //aTotFor[4]=totalpedido
   //aTotFor[5]=emhaver
   //aTotFor[6]=valor a ser abatido
   //aTotFor[7]=deletado
   While ! TTRB->(Eof())
      If ! Empty(TTRB->OK)
         VTTOTAL:=TTRB->C8_QUANT * TTRB->C8_PRECO
         emhaver:=0
         if vazio
            aAdd(aTotFor,{ TTRB->C8_FORNECE,TTRB->C8_LOJA,left(TTRB->A2_NOME,15), VTTOTAL, emhaver, emhaver, .F. } )
            vazio:=.f.
         else
            ni:=ascan(aTotFor,{|x| x[1]+x[2]==TTRB->C8_FORNECE+TTRB->C8_LOJA})
            if ni==0
               aAdd(aTotFor,{ TTRB->C8_FORNECE,TTRB->C8_LOJA,left(TTRB->A2_NOME,15), VTTOTAL, emhaver, emhaver, .F. } )
            else
               aTotFor[nI,4]+= TTRB->C8_QUANT * TTRB->C8_PRECO
            endif
         endif
      EndIf
      TTRB->(dbSkip())
   Enddo
   // popula o campo emhaver e abater
   for ni:=1 to len(aTotFor)
      emhaver:=U_AVISANDF(atotfor[ni,1], atotfor[ni,2],1)
      if emhaver>0
         atotfor[ni,5]:=emhaver
         atotfor[ni,6]:=min(emhaver, atotfor[ni,4])
      EndIf
   next
   //
   _oDlg      := MSDialog():New( 092,232,502,1201,"Totais da Cotação: "+ Alltrim(_cNumCot),,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 004,008,{||"Totais da Cotação Por Fornecedor"},_oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,096,008)
   //aHeader do grid
   aAdd(aHeader,{"Fornecedor"  ,"C8_FORNECE","@!"                      ,TamSX3("C8_FORNECE")[1],0                     ,"AllwaysTrue()" ,"","C","SC8","" }) //1
   aAdd(aHeader,{"Loja"        ,"C8_LOJA"   ,"@!"                      ,TamSX3("C8_LOJA")[1]   ,0                     ,"AllwaysTrue()" ,"","C","SC8","" }) //2
   aAdd(aHeader,{"Razao Social","A2_NOME"   ,"@!S45"                   ,TamSX3("A2_NOME")[1]   ,0                     ,"AllwaysTrue()" ,"","C","SA2","" }) //3
   aAdd(aHeader,{"Total"       ,"C8_TOTAL"  ,"@E 9,999,999.99",TamSX3("C8_TOTAL")[1]  ,TamSX3("C8_TOTAL")[2] ,"AllwaysTrue()" ,"","N","" ,"" })   //4
   aAdd(aHeader,{"Em Haver"    ,"E2_SALDO"  ,"@E 9,999,999.99",TamSX3("E2_SALDO")[1]  ,TamSX3("E2_SALDO")[2] ,"AllwaysTrue()" ,"","N","" ,"" })   //5
   aAdd(aHeader,{"Abater"      ,"E2_VALOR"  ,"@E 9,999,999.99",TamSX3("E2_VALOR")[1]  ,TamSX3("E2_VALOR")[2] ,"AllwaysTrue()" ,"","N","" ,"" })   //6
   //
   oBrwTt  := MsNewGetDados():New(017,009,172,472,GD_UPDATE,'u_l101ok()','AllwaysTrue()','',{'E2_VALOR'},0,99,'AllwaysTrue()','','AllwaysTrue()',_oDlg,aHeader,aTotFor )
   if pFim
      oBtn1:= TButton():New( 180,024,"Reiniciar Analise",_oDlg,{|| nOpc := 2 , _oDlg:End()},053,012,,,,.T.,,"",,,,.F. )
      oBtn2:= TButton():New( 180,088,"Voltar"           ,_oDlg,{|| nOpc := 3 , _oDlg:End()},056,012,,,,.T.,,"",,,,.F. )
      oBtn3:= TButton():New( 180,152,"Finalizar"        ,_oDlg,{|| nOpc := 1 , finaliza()},060,012,,,,.T.,,"",,,,.F. )
   else
      oBtn2:= TButton():New( 180,088,"Continuar"        ,_oDlg,{|| nOpc := 0 , _oDlg:End()} ,056,012,,,,.T.,,"",,,,.F. )
   endif
   //oBtn4:= TButton():New( 180,376,"Ver NDFs",_oDlg,,068,012,,,,.T.,,"",,,,.F. )
   _oDlg:Activate(,,,.T.)
   // RESTAURA O FILTRO
   dbselectarea("TTRB")
   SET FILTER TO &(CFILTRO)
   dbsetorder(1)
   DBGOTOP()
   if !pfim
      oBrwItens:oBrowse:Refresh()
      dbgoto(vRec)
   endif
Return nOpc
//******************************************
user function l101ok   // valida linha de abatimento
   local lRet:=.t.
   // sem criterio ate 19/05/20
return lRet
//******************************************
Static Function JustifCot(cCodFam)  // Tela que exibe e grava as justificativas da cotação
   Local nLin
   Local cJustfic
   Local cDescFam
   Local cCodPro
   Local cDescPro
   // Neste ponto o TTRB estará filtrado pela familia
   TTRB->(DbGotop())
   While ! TTRB->(Eof())
      If ! Empty(TTRB->OK) .and. TTRB->B1_ZCODFAM == cCodFam
         _oDlg     :=  Nil
         cJustfic  := PADR(TTRB->C8_SJUSTIF,TamSX3("C8_SJUSTIF")[01])// Space(TamSX3("C8_SJUSTIF")[01])
         cCodFam   := TTRB->B1_ZCODFAM
         cDescFam  := Alltrim(Posicione("ZB0",1, filZB0 + cCodFam, "ZB0_DESCRI" ))
         cCodPro   := TTRB->C8_PRODUTO
         cDescPro  := Alltrim(TTRB->B1_DESC)
         cObsPed   := TTRB->C7_OBS
         if empty(cObsPed)
            cObsPed:=padr(Alltrim(cCodPro)+" ", len(TTRB->C7_OBS))
         endif
         DEFINE MSDIALOG _oDlg TITLE "Justificativas - Cotação: "+ Alltrim(_cNumCot) STYLE DS_MODALFRAME FROM 000,000 TO 280,630 PIXEL
         nLin := 8
         @ nLin,010 Say "Informe abaixo a justificativa pela escolha. " Size 280,008 PIXEL OF _oDlg
         nLin += 18
         @ nlin,010 Say "- Família: "+ Alltrim(cCodFam) + " - " + cDescFam  Size 280,008 PIXEL OF _oDlg
         nLin += 11
         @ nlin,010 Say "- Produto: "+ Alltrim(cCodPro) + " - " + cDescPro  Size 280,008 PIXEL OF _oDlg
         nLin += 18
         @ nlin,010 Say "Justificativa: " Size 280,008 PIXEL OF _oDlg
         nLin += 11
         @ nlin,010 MSGET oJustfic VAR cJustfic     Size 300,010 PIXEL OF _oDlg //F3 "SA4" VALID ExistCpo("SA4",cTransp)
         nLin += 18
         @ nlin,010 Say "Observações: " Size 280,008 PIXEL OF _oDlg
         nLin += 11
         @ nlin,010 MSGET oObsPed VAR cObsPed     Size 300,010 PIXEL OF _oDlg
         nLin += 25
         @ nlin,225 Button "Confirmar"              Size 047,012 PIXEL OF _oDlg Action ( lOk := .T. , _oDlg:End() )
         ACTIVATE MSDIALOG _oDlg CENTERED
         // Grava no TTRB
         RecLock("TTRB",.F.)
         TTRB->C8_SJUSTIF := Alltrim(cJustfic)
         TTRB->C7_OBS     := cObsPed
         MsUnlock()
      EndIf
      TTRB->(dbSkip())
   Enddo
Return
//*********************************************************
Static Function TotalPed(cNumPed)   // Função que retorno o valor total do Pedido de compra
   Local cQry
   Local aPed
   Local cTotPed := "0"
   cQry := " SELECT SUM(C7_TOTAL) FROM " + RetSQLName("SC7") + " SC7 "
   cQry += " WHERE SC7.D_E_L_E_T_ = '' "
   cQry += " AND C7_FILIAL = '"+ filSC7 +"' "
   cQry += " AND C7_NUM = '" + cNumPed + "' "
   aPed := U_Qry2Array(cQry)
   If Len(aPed) > 0
      cTotPed := Transform(aPed[1,1], "@E 999,999,999.99")
   EndIf
Return cTotPed
//**************************************
Static Function MHosTot()
   Aadd(aHostot,{" "            ,"Imagem"     , "@BMP"                   , 2                     ,0 , ".F."          ,"","C",""  ,"V" ,"" , "","","V"})
   aAdd(aHosTot,{"Razao Social" ,"A2_NOME"    ,"@!S15"         ,15                     ,0 ,"AllwaysTrue()" ,"","C","SA2","" })
   aAdd(aHosTot,{"Total"        ,"C8_TOTAL"   ,"@E 9999,999.99",TamSX3("C8_TOTAL")[1]  ,TamSX3("C8_TOTAL")[2] ,"AllwaysTrue()" ,"","N","" ,"" })
   aAdd(aHosTot,{"Em Haver(NDF)","E2_SALDO"   ,"@E 9999,999.99",TamSX3("E2_SALDO")[1]  ,TamSX3("E2_SALDO")[2] ,"AllwaysTrue()" ,"","N","" ,"" })
   aAdd(aHosTot,{"Abater"       ,"E2_SALDO"   ,"@E 9999,999.99",TamSX3("E2_SALDO")[1]  ,TamSX3("E2_SALDO")[2] ,"AllwaysTrue()" ,"","N","" ,"" })
   aAdd(aHosTot,{"Fornecedor"   ,"C8_FORNECE" ,"@!"            ,TamSX3("C8_FORNECE")[1],0 ,"AllwaysTrue()" ,"","C","SC8","" })
   aAdd(aHosTot,{"Loja"         ,"C8_LOJA"    ,"@!"            ,TamSX3("C8_LOJA")[1]   ,0 ,"AllwaysTrue()" ,"","C","SC8","" })
Return
//******************************************************************************
Static Function FamAnt   // Volta para a familia anterior
   nFamAtu--
   // Para não deixar voltar quando houver apenas uma familia
   If nFamAtu <= 0
      nFamAtu := 1
   EndIf
   ATUTELA()
Return
//******************************************************************************
Static Function FamPrx(pPonto)   // Avança para a próxima familia
   Local nOpcFin
   //-------------
   // Chama tela de Justificativa
   JustifCot(aFams[nFamAtu,1])
   nFamAtu++
   // Se chegou na última familia, chama funcao para gerar arrays do execauto
   If nFamAtu > Len(aFams) .or. pPonto>1
      // Chama tela dos totais, se confirmar continuar
      nOpcFin := U_TotForn(.t.)
      If nOpcFin == 1 // Confirmou
         geraped()
         DBSELECTAREA("TTRB")
         dbclosearea()
         oDlg1:End()
      ElseIf nOpcFin == 2 // Não confirmou, voltou para o inicio
         nFamAtu := 1
         ATUTELA()
      ElseIf nOpcFin == 3 // Não confirmou, voltou para a ultima
         nFamAtu --
         ATUTELA()
      EndIf
   ELSE
      ATUTELA()
   ENDIF
Return
//******************************************************************************
static function SelFam(pfam)
   nFamAtu:=pFam
   atutela()
return .t.
//******************************************************************************
STATIC FUNCTION ATUTELA
   cFamilia:= aFams[nFamAtu,1] + " " + Alltrim(aFams[nFamAtu,2])
   cPagina := cValToChar(nFamAtu)+ " de " + cValToChar(Len(aFams))
   If nFamAtu<=Len(aFams)
      cFiltro := "B1_ZCODFAM = '"+ aFams[nFamAtu,1] +"'"
      if nFiltroVal>0
         cFiltro:=cFiltro+' .AND. C8_PRECO>='+STR(NfILTROVAL,12,4)
      ENDIF
      dbSelectArea("TTRB")
      dbsetorder(1)
      //SET FILTER TO &(cFiltro)
      DbSetFilter({|| &(cFiltro) }, cfiltro)
      dbgotop()
      oLbox1:Select(nFamAtu)
   endif
   oBrwItens:oBrowse:Refresh()
   osTot:oBrowse:Refresh(.t.)
RETURN
//******************************************************************************
static function SubTot
   local postot:=ascan(osTot:aCols,{|x| x[6]==TTRB->C8_FORNECE .and. x[7]==TTRB->C8_LOJA})
   local nmarcas:=val(left(lbFam[nFamAtu],1))
   if empty(TTRB->OK)  // desmarcou
      if nmarcas>0
         nmarcas:=nmarcas-1
      endif
   else                // marcou
      nmarcas:=nmarcas+1
   endif
   oLBox1:Modify(if(nmarcas==0," ",str(nmarcas,1,0))+substr(lbFam[nFamAtu],2,200), nFamAtu)
   if postot==0
      emhaver:=U_AVISANDF(TTRB->C8_FORNECE,TTRB->C8_LOJA,1)
      legcor:=if(emhaver>0,oVermelho, oBranco)
      if len(osTot:aCols)==1 .and. empty(osTot:aCols[1][6])
         osTot:SetArray({{legcor,left(TTRB->A2_NOME,15),0,emhaver,0,TTRB->C8_FORNECE,TTRB->C8_LOJA,.F.}})
      else
         //              1           2               3                4             5    6     7
         aadd(osTot:aCols,{legcor,left(TTRB->A2_NOME,15),0,emhaver,0,TTRB->C8_FORNECE,TTRB->C8_LOJA,.F.})
      endif
      postot:=ascan(osTot:aCols,{|x| x[6]==TTRB->C8_FORNECE .and. x[7]==TTRB->C8_LOJA})
   endif
   If Empty(TTRB->OK)
      osTot:aCols[postot][3]:=osTot:aCols[postot][3]-(TTRB->C8_QUANT * TTRB->C8_PRECO)
   else
      osTot:aCols[postot][3]:=osTot:aCols[postot][3]+(TTRB->C8_QUANT * TTRB->C8_PRECO)
   endif
   // ATUALIZA TABELA ESPELHO
   dbselectarea("SZB")
   dbsetorder(1) // filia+num+item+produto+fornece
   dbseek(TTRB->C8_FILIAL+TTRB->C8_NUM+TTRB->C8_ITEM+TTRB->C8_PRODUTO+TTRB->C8_FORNECE)
   IF FOUND()
      IF TTRB->OK<>SZB->ZB_OK
         reclock("SZB",.f.)
         SZB->ZB_OK:=TTRB->OK
         msunlock()
      endif
   else
      reclock("SZB",.t.)
      szb->zb_filial :=ttrb->c8_filial
      szb->zb_ok     :=ttrb->ok
      szb->zb_num    :=ttrb->c8_num
      szb->zb_item   :=ttrb->c8_item
      szb->zb_produto:=ttrb->c8_produto
      szb->zb_fornece:=ttrb->c8_fornece
      szb->zb_loja   :=ttrb->c8_loja
      msunlock()
   endif
   dbSelectArea("TTRB")
   osTot:oBrowse:Refresh()
return
//******************************************************************************
static function SaiDaCot
   dbSelectArea("TTRB")
   dbclosearea()
   oDlg1:End()
return
//******************************************************************************
static function finaliza  // atualiza aNDFAut e finaliza totais
   // machado - 12/11/19
   local ni
   aNDFAut:={}
   for ni:=1 to len(oBrwTt:aCols)
      if oBrwTt:aCols[ni][6]>0
         aadd(aNDFAut, {oBrwTt:aCols[ni][1],oBrwTt:aCols[ni][2],oBrwTt:aCols[ni][6]})
      endif
   next
   _oDlg:End()
return
//**********************************************
user function incanx(pc7filial, pc7num)   // inclui anexo no banco de conhecimento
   // leef - machado - 31/03/20
   Local anxarea :=getarea()
   Local cMascara:= "Todos os arquivos|*.*"
   Local cTitulo := "Incluir Anexo"
   Local nMascpad:= 0
   Local cDirini := "c:\"
   Local lSalvar := .F. /*.T. = Salva || .F. = Abre*/
   Local nOpcoes := GETF_LOCALHARD+GETF_NETWORKDRIVE
   Local lArvore := .F. /*.T. = apresenta o árvore do servidor || .F. = não apresenta*/
   Local origem  := ""
   local destino := MsDocPath()
   local filacb  :=xfilial("ACB")
   local filac9  :=xfilial("AC9")
   local cDrv, cPst, cArq, cExt
   Local cqry
   //
   origem := cGetFile( cMascara, cTitulo, nMascpad, cDirIni, lSalvar, nOpcoes, lArvore)
   if !file(origem)
      return .t.
   endif
   SplitPath(origem, @cDrv, @cPst, @cArq, @cExt)
   //  VERIFICA SE JA NAO FOI INCLUIDO
   cqry:="SELECT ACB_CODOBJ FROM "+retsqlname("ACB")+" ACB"
   cqry+=" INNER JOIN "+retsqlname("AC9")+" AC9"
   cqry+=" ON (ACB_CODOBJ=ACB_CODOBJ AND AC9_FILIAL=ACB_FILIAL AND AC9_CODENT LIKE '"+pc7filial+pc7num+"%' AND AC9.D_E_L_E_T_=' ')"
   cqry+=" WHERE ACB_OBJETO='"+cArq+cExt+"'"
   cqry+=" AND ACB.D_E_L_E_T_=' '"
   TCQUERY cQry NEW ALIAS 'XACB'
   dbgotop()
   if !empty(xacb->acb_codobj)
      msgalert("Este arquivo já se encontra associado ao pedido "+pc7num,cArq+cExt )
      dbselectarea("XACB")
      dbclosearea()
      restarea(anxarea)
      return .t.
   endif
   //
   dbselectarea("XACB")
   dbclosearea()
   sucess:= CpyT2S(origem, destino)
   If (sucess)
      Alert("Arquivo ''" + origem + "' copiado com sucesso para '" + destino + "'!")
      // associa ao pedido
      acbcodobj:=GetSxeNum("ACB","ACB_CODOBJ")
      ConfirmSX8()
      dbselectarea("ACB")
      reclock("ACB",.t.)
      acb->acb_filial:=filacb
      acb->acb_codobj:=acbcodobj
      acb->acb_objeto:=cArq+cExt
      acb->acb_descri:=cArq
      msunlock()
      reclock("AC9",.t.)
      ac9->ac9_filial:=filac9
      ac9->ac9_filent:=pc7filial
      ac9->ac9_entida:="SC7"
      ac9->ac9_codent:=pc7filial+pc7num+"0001"
      ac9->ac9_codobj:=acbcodobj
      msunlock()
   Else
      Alert("Erro ao copiar o arquivo ''" + origem + "'!")
   Endif
   restarea(anxarea)
return
//******************************************************************************
User Function MA120BUT()
   Local aButtons := {} // Botoes a adicionar
   aadd(aButtons,{'BUDGETY',{|| U_IncAnx(sc7->c7_filial, sc7->c7_num)},'Inclui Anexo','Inclui Anexo'})
Return (aButtons )
//******************************************************************************
static function geraped
   /// rotina que substitui o execauto do analise de cotação - machado 13/08/20
   //-------------
   Local cCodEmp  := FWCodEmp()
   Local alistacc := {}  // centro de custo
   Local alistaGa := {}  // codigo do crupo de aprovacao
   Local alistaLC := {}  // armazens
   local cquery   := ""
   local alccustos:= ""
   local cPeds    := ""  // pedidos gerados com sucesso
   local npos     := 0
   local nposp    := 0
   Local nValPed  := 0
   local aPeds    := {}
   Local aPedidos := {}
   local crlf     := chr(13)+chr(10)
   local filsa2   := xfilial("SA2")
   local filsb1   := xfilial("SB1")
   local filsc1   := xfilial("SC1")
   local filsce   := xfilial("SCE")
   local filsc8   := xfilial("SC8")
   local filscr   := xfilial("SCR")
   local filsy1   := xfilial("SY1")
   local filsc7   := xfilial("SC7")
   local filsal   := xfilial("SAL")
   local na, nb, nz
   local alista    :={}
   local apos      :=0
   Local nSaveSX8  := GetSX8Len()
   sts(0)
   //-----------------------------
   // carrega as listas de cc por grupo
   cQuery := "SELECT AL_COD, AL_CCUSTOS, AL_ARMAZ From " + RetSqlname("SAL")
   cQuery += "WHERE AL_FILIAL = '" + filsal + "' "
   cQuery += "   AND D_E_L_E_T_ = ' ' "
   cQuery := ChangeQuery(cQuery)
   dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "XSAL", .F., .T. )
   DBGOTOP()
   DO WHILE !EOF()
      IF !empty(xsal->AL_CCUSTOS)
         alccustos:=alltrim(xsal->AL_CCUSTOS)
         alarmaz  :=alltrim(xsal->AL_ARMAZ)
         if ascan(alistacc, alccustos)==0
            aadd(alistacc, alccustos)
            aadd(alistaLC, alARMAZ)
            aadd(alistaga, xsal->al_cod)
         endif
      EndIf
      DBSKIP()
   ENDDO
   dbclosearea()
   sts(1)
   //-----------------------------
   //grupo de compra e aprovacao PADRAO
   dbselectarea("SY1")
   dbSetOrder(3)
   dbseek(filsy1+RetCodUsr())
   cGrupo    := If(!Empty(SY1->Y1_GRAPROV),SY1->Y1_GRAPROV,SuperGetMv("MV_PCAPROV",.F.,""))
   cGrComPad := If(!Empty(SY1->Y1_GRUPCOM),SY1->Y1_GRUPCOM,CriaVar("C7_GRUPCOM",.F.))
   //-----------------------------
   dbselectarea("TTRB")
   cFiltro   := ""
   SET FILTER TO
   DbGotop()
   avence    := {}
   While ! TTRB->(Eof())
      If ! Empty(TTRB->OK)
         if cCodEmp=='02'
            npos:=0
            if !empty(TTRB->C1_CC)
               npos:=ascan(alistacc, {|x| left(TTRB->C1_CC,4)$x})
            elseif !empty(TTRB->C1_LOCAL)    
               npos:=ascan(alistaLC, {|x| TTRB->C1_LOCAL$x})
            endif   
            If npos>0
               cGrupo:=alistaga[npos]
               aadd(avence, {TTRB->C8_FORNECE,TTRB->C8_LOJA,cGrupo,TTRB->C8_ITEM})
            else
               msgalert("C1_CC     : "+TTRB->C1_CC+CRLF+;
               "C1_LOCAL  : "+TTRB->C1_LOCAL+CRLF+;
               "NUM SOL: "+TTRB->C8_NUMSC+"/"+TTRB->C8_ITEMSC+CRLF+;
               "CODPROD: "+TTRB->C8_PRODUTO, 'INFORME/CORRIJA O CENTRO DE CUSTO')
            endif
         else
            aadd(avence, {TTRB->C8_FORNECE,TTRB->C8_LOJA,cGrupo,TTRB->C8_ITEM})
         endif
      EndIf
      TTRB->(dbSkip())
   Enddo
   sts(1)
   DbGotop()
   // separa os pedidos por grupo de aprovação em função dos centro de custo.
   for npos:=1 to len(avence)
      //aPeds:={  {FORNECE,LOJA, grpapv, {ITEM, ITEM, ...}  }  }
      nposp:=ascan(aPeds, {|x| x[1]==avence[npos][1] .and. x[2]==avence[npos][2] .and. x[3]==avence[npos][3]})
      if nposp==0
         aadd(aPeds, {avence[npos][1],avence[npos][2],avence[npos][3],{}})
         nposp:=ascan(aPeds, {|x| x[1]==avence[npos][1] .and. x[2]==avence[npos][2] .and. x[3]==avence[npos][3]})
      endif
      aadd(aPeds[nposp][4], avence[npos][4])
   next
   sts(1)
   If len(aPeds)==0 .or. !MsgYesNo("Deseja confirmar a analise da cotação?","Confirmação")
      return .f.
   endif
   Begin Transaction
      for npos:=1 to len(aPeds)  // pedidos
         cNumPed   := CriaVar("C7_NUM",.T.)
         do While ( GetSX8Len() > nSaveSX8 )
            ConfirmSx8()
         EndDo
         cItemPC   := StrZero(1,Len(SC7->C7_ITEM))
         If ( Empty(cNumPed) )
            cNumPed := GetNumSC7(.F.)
         EndIf
         nValPed:=0
         nNdfAut:=0
         if len(aNDFAut)>0
            if (np:=ascan(aNDFAut,{|x| x[1]==sc7->c7_fornece .and. x[2]==sc7->c7_loja}))>0
               nNdfAut:=aNdfAut[np][3]
            endif
         endif
         for nposp:=1 to len(apeds[npos][4])  // itens dos pedidos
            DBSELECTAREA("SC8")
            dbsetorder(1)  // filial+num+fornece+loja+item
            dbseek(filsc8+_cNumCot+aPeds[npos][1]+aPeds[npos][2]+aPeds[npos][4][nposp])
            dbSelectArea("SB1")
            dbSetOrder(1)
            dbseek(filSB1+sc8->c8_produto)
            dbSelectArea("SC1")
            dbSetOrder(5)  // filial+cotacao+produto+ident
            dbseek(filSC1+SC8->C8_NUM+SC8->C8_PRODUTO+SC8->C8_IDENT)
            dbSelectArea("SA2")
            dbSetOrder(1)
            dbseek(filSA2+sc8->c8_fornece+sc8->c8_loja)
            cGrupo:=aPeds[npos][3]
            //--------------------
            //Incluo o item do Pedido de Compra
            //--------------------
            RecLock("SC7",.T.)
            dbSelectArea("SC7")
            For nA := 1 to SC7->(FCount())
               nB := SC8->(FieldPos("C8"+SubStr(SC7->(FieldName(nA)),3)))
               If ( nB <> 0 )
                  FieldPut(nA,SC8->(FieldGet(nB)))
               EndIf
            Next nA
            SC7->C7_APROV  := cGrupo
            SC7->C7_CC     := SC1->C1_CC
            SC7->C7_CLVL   := SC1->C1_CLVL
            SC7->C7_COND   := SC8->C8_COND
            SC7->C7_CONTA  := SC1->C1_CONTA
            SC7->C7_CONTATO:= SC8->C8_CONTATO
            SC7->C7_DATPRF := dDataBase+SC8->C8_PRAZO
            SC7->C7_DESC1  := SC8->C8_DESC1
            SC7->C7_DESC2  := SC8->C8_DESC2
            SC7->C7_DESC3  := SC8->C8_DESC3
            SC7->C7_DESCRI := SC1->C1_DESCRI
            SC7->C7_EMISSAO:= dDataBase
            SC7->C7_FILENT := SC8->C8_FILENT
            SC7->C7_FILIAL := filsc7
            SC7->C7_FISCORI:= SC8->C8_FILIAL
            SC7->C7_FLUXO  := "S"
            SC7->C7_FORNECE:= SC8->C8_FORNECE
            SC7->C7_FRETE  := SC8->C8_TOTFRE
            SC7->C7_GRADE  := "N"
            SC7->C7_GRUPCOM:= cGrComPad
            SC7->C7_ICMSRET:= SC8->C8_VALSOL
            SC7->C7_IPI    := SC8->C8_ALIIPI
            SC7->C7_IPIBRUT:= "B"
            SC7->C7_ITEM   := cItemPc
            SC7->C7_ITEMCTA:= SC1->C1_ITEMCTA
            SC7->C7_ITEMGRD:= SC8->C8_ITEMGRD
            SC7->C7_ITEMSC := SC8->C8_ITEMSC
            SC7->C7_LOCAL  := SC1->C1_LOCAL
            SC7->C7_LOJA   := SC8->C8_LOJA
            SC7->C7_NDFSLDD:= nNDFAut
            SC7->C7_NUM    := cNumPed
            SC7->C7_NUMCOT := SC8->C8_NUM
            SC7->C7_NUMSC  := SC8->C8_NUMSC
            SC7->C7_OBS    := SC8->C8_OBS
            SC7->C7_OBSM   := SC8->C8_OBS
            SC7->C7_OP     := SC1->C1_OP
            SC7->C7_ORIGEM := SC1->C1_ORIGEM
            SC7->C7_PRECO  := SC8->C8_PRECO
            SC7->C7_QTDSOL := 0
            SC7->C7_QTSEGUM:= IIf(SB1->B1_CONV==0,SC1->C1_QTSEGUM,ConvUm(SC8->C8_PRODUTO,SC8->C8_QUANT,0,2))
            SC7->C7_QUANT  := SC8->C8_QUANT
            SC7->C7_RATEIO := CriaVar('C7_RATEIO',.T.)
            SC7->C7_REAJUST:= SC8->C8_REAJUST
            SC7->C7_SEGUM  := SC1->C1_SEGUM
            SC7->C7_SSOLICI:= SC1->C1_SOLICIT
            SC7->C7_TIPO   := 1
            SC7->C7_TPFRETE:= SC8->C8_TPFRETE
            SC7->C7_TOTAL  := SC7->C7_QUANT*SC7->C7_PRECO
            SC7->C7_UM     := SC1->C1_UM
            SC7->C7_VALEMB := SC8->C8_VALEMB
            SC7->C7_VLDESC := ((SC7->C7_TOTAL*SC8->C8_VLDESC)/SC8->C8_TOTAL)
            SC7->C7_USER   := RetCodUsr()
            If SC8->C8_ALIIPI == 0 .And. SC8->C8_VALIPI <> 0
               SC7->C7_VALIPI  := SC8->C8_VALIPI
            EndIf
            MSUNLOCK()
            nvalped:=nvalped+sc7->c7_total
            //========================================
            DBSELECTAREA("SC8")
            RECLOCK("SC8",.F.)
            SC8->C8_NUMPED := cNumPed
            SC8->C8_ITEMPED:= cItemPc
            SC8->C8_DATPRF := dDataBase+SC8->C8_PRAZO
            SC8->C8_PRAZO  := SC8->C8_DATPRF - dDataBase
            MSUNLOCK()
            //========================================
            RecLock("SCE",.T.)
            SCE->CE_FILIAL := FILSCE
            SCE->CE_NUMCOT := SC8->C8_NUM
            SCE->CE_ITEMCOT:= SC8->C8_ITEM
            SCE->CE_NUMPRO := SC8->C8_NUMPRO
            SCE->CE_PRODUTO:= SC8->C8_PRODUTO
            SCE->CE_FORNECE:= SC8->C8_FORNECE
            SCE->CE_LOJA   := SC8->C8_LOJA
            SCE->CE_ITEMGRD:= SC8->C8_ITEMGRD
            SCE->CE_QUANT  := SC8->C8_QUANT
            SCE->CE_DESCFOR:= SC8->C8_FORNOME
            SCE->CE_ENTREGA:= dDataBase+SC8->C8_PRAZO
            MSUNLOCK()
            //========================================
            cItemPc := Soma1(cItemPc)
            //========================================
            dbSelectArea("SC1")
            dbSetOrder(5)  // FILIAL+COTACAO+PRODUTO+IDENT
            dbSeek(filsc1+SC8->C8_NUM+SC8->C8_PRODUTO+SC8->C8_IDENT)
            RecLock("SC1",.F.)
            SC1->C1_PEDIDO  := SC7->C7_NUM
            SC1->C1_ITEMPED := SC7->C7_ITEM
            //Se o fornecedor estiver vazio, grava o fornecedor do pedido, caso contrário, preserva o da solicitacao
            If Empty(SC1->C1_FORNECE)
               SC1->C1_FORNECE := SC7->C7_FORNECE
               SC1->C1_LOJA    := SC7->C7_LOJA
            EndIf
            If Empty(SC1->C1_COTACAO)
               SC1->C1_COTACAO := Replicate("X",Len(SC1->C1_COTACAO))
            ENDIF
            SC1->C1_QUJE :=SC7->C7_QUANT
            SC1->C1_QUJE2:=SC7->C7_QTSEGUM
            MsUnLock()
            //========================================
         next   // itens dos pedidos
         EvalTrigger()
         aadd(aPedidos, {cNumPed, nvalPed} )  // lista dos pedidos gerados
         sts(1)
      next  // pedidos
   End Transaction
   if len(aPedidos)==0
      msgalert("Tabelas alteradas até aqui: SC1, SC7, SC8 e SCE","Erro na geração dos pedidos")
      // caso nenhum pedido seja gerado, pára o processo para permitir que seja feito novamente depois
   else
      // tratamento das alçadas
      For nZ := 1 To Len(aPedidos)
         dbselectarea("SC7")
         dbSetOrder(1)
         dbSeek(filsc7+aPedidos[nZ][1])
         cNumPed  := SC7->C7_NUM
         nMoedaPed:= SC7->C7_MOEDA
         nTxMoeda := SC7->C7_TXMOEDA
         cSolicit := SC7->C7_SSOLICI
         lLiberou := MaAlcDoc({SC7->C7_NUM,"PC",aPedidos[nZ][2],/*codapv*/,/*codusu*/,SC7->C7_APROV,/*apvsup*/,SC7->C7_MOEDA,SC7->C7_TXMOEDA,SC7->C7_EMISSAO},dDataBase,1)
         //Onde:
         //Function MaAlcDoc(aDocto,dDataRef,nOper,cDocSF1,lResiduo,cItGrp,aItens,lEstCred,aItensDBM,cChaveRej)
         //[1] Numero do documento=SC7->C7_NUM
         //[2] Tipo de Documento="PC"
         //[3] Valor do Documento
         //[4] Codigo do Aprovador
         //[5] Codigo do Usuario
         //[6] Grupo do Aprovador=SC7->C7_APROV
         //[7] Aprovador Superior
         //[8] Moeda do Documento=SC7->C7_MOEDA
         //[9] Taxa da Moeda=SC7->C7_TXMOEDA
         //[10] Data de Emissao do Documento=SC7->C7_EMISSAO
         //[11] Grupo de Compras=opcional
         //[12] Aprovador Original=opcional
         dbselectarea("SC7")
         dbCommit()
         cQuery := "UPDATE "
         cQuery += RetSqlName("SC7")+" "
         cQuery += "SET C7_CONAPRO = '"+ IIf( !lLiberou , "B" , "L" ) + "' "
         cQuery += "WHERE C7_FILIAL='"+filsc7+"' AND "
         cQuery += "C7_NUM='"+cNumPed+"' AND "
         cQuery += "D_E_L_E_T_=' ' "
         TcSqlExec(cQuery)
         cQuery := "UPDATE "
         cQuery += RetSqlName("SCR")+" "
         cQuery += "SET CR_SSOLICI = '"+ cSolicit + "' "
         cQuery += "WHERE CR_FILIAL='"+filscr+"' AND "
         cQuery += "CR_NUM='"+cNumPed+"' AND "
         cQuery += "D_E_L_E_T_=' ' "
         TcSqlExec(cQuery)
      Next nZ
      sts(1)
      //===========================================================
      // Tratamento das cotacoes perdedoras que foram analisadas
      dbselectarea("SC8")
      dbsetorder(3)  // FILIAL+NUM+PRODUTO+FORNECE
      DBSEEK(filsc8+ _cNumCot)
      // percorro verificando quais familias tiveram item comprado e qual item
      do while !eof() .and. _cNumCot==sc8->c8_num
         apos:=ascan(alista,{|x| x[1]==left(sc8->C8_PRODUTO,9)})
         if apos==0
            aadd(alista, {left(sc8->C8_PRODUTO,9), "","",""})
            apos:=ascan(alista,{|x| x[1]==left(sc8->C8_PRODUTO,9)})
         endif
         if !empty(sc8->c8_numped)
            if empty(aLista[apos][2])
               aLista[apos][2]:=sc8->C8_PRODUTO
               aLista[apos][3]:=SC8->C8_NUMSC
               aLista[apos][4]:=SC8->C8_ITEMSC
            endif
         endif
         dbskip()
      enddo
      sts(1)
      // percorro novamente, agora fechando a cotação de quem teve item comprado
      dbselectarea("SC8")
      dbsetorder(3)  // FILIAL+NUM+PRODUTO+FORNECE
      DBSEEK(filsc8+ _cNumCot)
      do while !eof() .and. _cNumCot==sc8->c8_num
         apos:=ascan(alista,{|x| x[1]==left(sc8->C8_PRODUTO,9)})
         if empty(aLista[apos][2])
            //nenhum item desta familia foi comprado
            //mantem como está
         else
            //fecha todos demais itens da familia
            if empty(sc8->c8_NUMPED)
               RecLock("SC8",.f.)
               SC8->C8_NUMPED  := Repl("X",Len(SC8->C8_NUMPED))
               SC8->C8_ITEMPED := Repl("X",Len(SC8->C8_ITEMPED))
               MsUnlock()
            endif
         endif
         dbskip()
      enddo
      sts(1)
      // agora apaga todos itens da familia COMPRADA nas solicitações
      for apos:=1 to len(aLista)
         if !empty(aLista[apos][2])  // um item da familia foi comprado. remove os demais
            cQuery := "UPDATE "+RetSQLName("SC1")+" SET D_E_L_E_T_='*' WHERE C1_COTACAO='"+_cNumCot+"' AND C1_FILIAL='"+filsc1+"' AND C1_PRODUTO LIKE '"+aLista[apos][1]+"%' AND C1_PRODUTO<>'"+aLista[apos][2]+"'"
            nStatus := TCSqlExec(cQuery)
            if (nStatus < 0)
               alert('Erro na remoção de itens nao comprados das SC')
            endif
         endif
      next
      sts(1)
      // Grava Endereço de entrega e Justivicativas na cotação e pedido de compra baseado em SC8 !!!!!
      GrvJusEnd(aPedidos)
      // ----------------------------------
      // SOLICITA APROVAÇÃO
      For apos := 1 To Len(aPedidos)
         cPeds:=cpeds+aPedidos[apos][1]+crlf
         dBselectArea('SC7')
         dbSetOrder(1)
         dbSeek(filsc7+aPedidos[apos][1])
         U_WfPedApr()
         // ----------------------------------
      Next
      if empty(cPeds)
         alert("Erro na geração dos pedidos no FIM do GERAPED")
      else
         msgalert(cPeds,"Pedidos de compra gerados:")
      endif
   endif
   sts(0)
return .t.
//******************************************************************************
static function sts(pval)   // barra de status
   static passo
   default pval:=1
   if passo==NIL
      passo:=0
   endif
   if pval>0
      passo:=passo+pval
      oGetSts:cText:=replicate("*",passo)
   else
      passo:=0
      oGetSts:cText:=""
   endif
   oGetSts:CtrlRefresh()
return
//******************************************************************************
Static Function GrvJusEnd(aPedidos)   // tela para o preenchimento do Endereço de entrega e grava as Justivicativas na cotação e pedido de compra
   // Mostra tela para preenchimento do endereço de entregra C8_SENTREG
   //Local cCepPict := PesqPict("SA2","A2_CEP")
   Local cEndEntr
   Local nLin
   Local lOk
   Local cTransp
   Local aItems:= {'   ','CIF','FOB'}
   local aPeds :={}
   local ePeds :=0
   local filsc7:=xFilial("SC7")
   //**** Alterado por Dario Jr em 09/03/2022 - Motivo: Local de entrega diferente da SM0 para Stadtbus Matriz e Conesul Sta. Cruz do Sul
   // De:
   // cEndEntr    := AllTrim(SM0->M0_ENDENT) + " - " + AllTrim(SM0->M0_CIDENT) + " - " + Alltrim(SM0->M0_ESTENT) + " - CEP: " + Trans(Alltrim(SM0->M0_CEPENT),cCepPict)
   // Para:
   If filsc7 = "010100" .Or. filsc7 = "020101"
      cEndEntr    := "RUA CARLOS SWAROWSKY,450 " + " - " + AllTrim(SM0->M0_CIDENT) + " - " + Alltrim(SM0->M0_ESTENT) + " - CEP: " + Trans(Alltrim("96835020"),cCepPict)
   Else
      cEndEntr    := AllTrim(SM0->M0_ENDENT) + " - " + AllTrim(SM0->M0_CIDENT) + " - " + Alltrim(SM0->M0_ESTENT) + " - CEP: " + Trans(Alltrim(SM0->M0_CEPENT),cCepPict)
   EndIf 
   //**** Fim da alteração por Dario Jr em 09/03/2022 - Motivo: Local de entrega diferente da SM0 para Stadtbus Matriz e Conesul Sta. Cruz do Sul
   cEndEntr    := PADR(cEndEntr,TamSX3("C8_SENTREG")[01])
   cTransp     := Space(TAMSX3("A4_COD")[01])
   // para cada pedido, pede o complemento
   for ePeds:=1 to len(aPedidos)
      aadd(apeds, aPedidos[epeds][1])
   next
   for ePeds:=1 to len(aPeds)
      dbSelectArea("SC7")
      dbSeek( filSC7+aPeds[ePeds])
      cFornece:= Alltrim(SC7->C7_FORNECE) +' '+ Alltrim(SC7->C7_LOJA) + ' - ' + Alltrim(Posicione("SA2",1,FilSa2 + SC7->C7_FORNECE + SC7->C7_LOJA, "A2_NOME"))
      cTransp :=space(len(cTransp))
      _oDlg     :=  Nil
      DEFINE MSDIALOG _oDlg TITLE "Informações adicionais"+ Alltrim(SC7->C7_NUM) STYLE DS_MODALFRAME FROM 000,000 TO 330,630 PIXEL
      nLin := 11
      @ nLin,010 Say "Informe abaixo as dados do pedido " + Alltrim(SC7->C7_NUM) + "." Size 280,008 PIXEL OF _oDlg
      nLin += 11
      @ nLin,010 Say "Fornecedor: " + Alltrim(cFornece) Size 280,008 PIXEL OF _oDlg
      nLin += 11
      @ nLin,010 Say "Valor Total: R$ " + Alltrim(TotalPed(SC7->C7_NUM)) Size 280,008 PIXEL OF _oDlg
      nLin += 15
      @ nLin,010 Say "Endereço de Entrega: " Size 280,008 PIXEL OF _oDlg
      nLin += 11
      @ nlin,010 MSGET oEndEntr VAR cEndEntr Size 300,010 PIXEL OF _oDlg //F3 "SA4" VALID ExistCpo("SA4",cTransp)
      nLin += 20
      @ nLin,010 Say "Tipo do Frete " Size 280,008 PIXEL OF _oDlg
      nLin += 11
      // combobox CIF ou FOB
      cCombo1:= aItems[1]
      oCombo1 := TComboBox():New(nLin,010,{|u|if(PCount()>0,cCombo1:=u,cCombo1)}, aItems,050,20,_oDlg,,{|| };
      ,,,,.T.,,,,,,,,,'cCombo1')
      nLin += 20
      @ nLin,010 Say "Transportadora " Size 280,008 PIXEL OF _oDlg
      nLin += 12
      @ nlin,010 MSGET oTransp VAR cTransp     Size 40,010 F3 "SA4" VALID ExistCpo("SA4",cTransp) PIXEL OF _oDlg //F3 "SA4" VALID ExistCpo("SA4",cTransp)
      nLin += 20
      @ nlin,210 Button "Confirmar" Size 047,012 PIXEL OF _oDlg Action ( lOk := .T. , _oDlg:End() )
      ACTIVATE MSDIALOG _oDlg CENTERED
      // grava em SC7
      dbSelectArea("SC7")
      dbSeek( filSC7+aPeds[ePeds])
      do while !eof() .and. filSC7=sc7->c7_filial .and. aPeds[ePeds]==sc7->c7_num
         // posiciona no arquivo de trabalho pra pegar as observacoes - machado 18/05/20
         dbselectarea("TTRB")
         dbsetorder(2)  // C8_PRODUTO+C8_FORNECE+C8_LOJA
         dbseek(sc7->c7_produto+sc7->c7_fornece+sc7->c7_loja)
         //----------------------------------------
         dbSelectArea("SC7")
         RecLock("SC7",.F.)
         SC7->C7_SJUSTIF := TTRB->C8_SJUSTIF
         SC7->C7_SENTREG := cEndEntr
         SC7->C7_OBS     := TTRB->C7_OBS
         If ! Empty(cTransp)
            SC7->C7_STRANSP := cTransp
         EndIf
         If ! Empty(cCombo1)
            SC7->C7_TPFRETE := SubStr(cCombo1,1,1) // "C" ou "F"
         EndIf
         If SC7->(FieldPos("C7_SPRDFOR")) > 0
            SC7->C7_SPRDFOR := SC8->C8_SPRDFOR
         EndIf
         MsUnlock()
         dbskip()
      enddo
      // Grava na cotação
      dbSelectArea("SC8")
      DBSETORDER(1) // FILIAL+NUM+FORNECE
      dbSeek( filSc8 + _cNumCot)
      do While ! Eof() .AND. SC8->C8_FILIAL=FILSC8 .AND. SC8->C8_NUM==_CNUMCOT
         If SC8->C8_NUMPED==aPeds[ePeds]
            dbselectarea("TTRB")
            dbsetorder(2)   // C8_PRODUTO+C8_FORNECE+C8_LOJA
            dbseek(sc8->c8_produto+sc8->c8_fornece+sc8->c8_loja)
            // --------------------------
            RecLock("SC8",.F.)
            SC8->C8_SJUSTIF := TTRB->C8_SJUSTIF
            SC8->C8_SENTREG := cEndEntr
            MsUnlock()
         ENDIF
         dbSelectArea("SC8")
         dbskip()
      enddo
   next
Return

//**************************************
user function teste
   alert('fim')   


return
user function teste2
   alert('nada')
return
//**************************************
