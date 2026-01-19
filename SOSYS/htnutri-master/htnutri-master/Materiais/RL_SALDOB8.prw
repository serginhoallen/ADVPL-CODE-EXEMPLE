//{HT} ================================================================================
//{HT} 000012 = User Function saldob8
//{HT} 000084 = Static Function RReport2(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000158 = USER FUNCTION AJB2
//{HT} 000205 = User Function retalmx
//{HT} 000284 = Static Function RunRepor3(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000379 = User Function b2vsb8
//{HT} 000454 = Static Function RB2VSB8(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
#Include "PROTHEUS.CH"
//*******************************************************************
User Function saldob8
   //=====================================================//
   //NOMEAR: RSALDOB8.PRW
   //NOMEFU: SALDOB8
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "SALDOS POR LOTE"
   Local cPict          := ""
   Local titulo        := "SALDOS POR LOTE"
   Local nLin          := 80
   Local Cabec1        := "Todos os produtos que controlam Lote, com saldo >0"
   Local Cabec2        := "CODIGO   DESCRICAO                       LOTE        SALDO        REAL"
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd        := .F.
   Private lAbortPrint := .F.
   Private CbTxt       := ""
   Private limite      := 80
   Private tamanho     := "P"
   Private nomeprog    := "SALDOB8"
   Private nTipo       := 18
   Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey    := 0
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "SALDOB8"
   Private cString   := ""
   Private cPerg        := "SALDOB8"
   Private aPerg:={}
   //..           Ordem    Perguntas           Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Minimo..?", "mv_ch1", "N",  3 , 0 ,"MV_PAR01","G"})
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg )
      For nn := 1 to Len( aPerg )
         RecLock("SX1",.t.)
         SX1->X1_GRUPO   := cPerg
         SX1->X1_ORDEM   := aPerg[nn,01]
         SX1->X1_PERGUNT := aPerg[nn,02]
         SX1->X1_VARIAVL := aPerg[nn,03]
         SX1->X1_TIPO    := aPerg[nn,04]
         SX1->X1_TAMANHO := aPerg[nn,05]
         SX1->X1_DECIMAL := aPerg[nn,06]
         SX1->X1_VAR01   := aPerg[nn,07]
         SX1->X1_GSC     := aPerg[nn,08]
         MsUnlock()
      Next
   End
   pergunte(cPerg,.t.)
   dbSelectArea("SB1")
   dbSetOrder(2)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RReport2(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RReport2(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: RSALDOB8.PRW
   //NOMEFU: RREPORT2(CABEC
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOrdem
   cQuery:="SELECT B1_COD, B1_ESPECIF, B8_LOTECTL, B8_DTVALID, B8_SALDO, B1_TIPO "
   cQuery+=" FROM SB1010 B1, SB8010 B8"
   cQuery+=" WHERE (B1_COD=B8_PRODUTO AND B1_FILIAL='"+xFilial("SB1")+"')"
   cQuery+=" AND (B8_SALDO>="+str(mv_par01,3,0)+" OR B8_SALDO<0)" // NEGATIVO SEMPRE LISTA
   cQuery+=" AND B8.D_E_L_E_T_=' '"
   cQuery+=" AND B1.D_E_L_E_T_=' '"
   cQuery+=" AND B8_FILIAL='"+xFilial("SB8")+"'"
   cQuery+=" ORDER BY B1_ESPECIF, B8_LOTECTL"
   cQuery:= ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TSB8', .t., .t. )
   SetRegua(RecCount())
   dbGoTop()
   VDATA:=CTOD("18/06/12")
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      //DBSELECTAREA("SB7")
      //RECLOCK("SB7",.T.)
      //SB7->B7_FILIAL :="01"
      //SB7->B7_COD  :=tsb8->b1_cod
      //SB7->B7_LOCAL :="01"
      //SB7->B7_TIPO :=tsb8->b1_TIPO
      //SB7->B7_DOC  :="INV190612"
      //SB7->B7_QUANT :=0
      //SB7->B7_DATA :=VDATA
      //SB7->B7_LOTECTL:=tsb8->b8_lotectl
      //SB7->B7_DTVALID:=stod(tsb8->b8_DTVALID)
      //MSUNLOCK()
      DBSELECTAREA("TSB8")
      @nlin,000 psay left(tsb8->b1_cod,7)
      @nlin,009 psay LEFT(tsb8->b1_ESPECIF,30)
      @nlin,041 psay tsb8->b8_lotectl
      @nlin,053 psay tsb8->b8_saldo picture "@E 999,999.99"
      @nlin,066 psay "______________"
      nLin := nLin + 1
      dbSkip()
   EndDo
   X:=0
   do while nlin<58 .and. x<10
      @nlin,000 psay "_______  ______________________________  __________  __________   ______________"
      nLin  := nLin + 1
      x  := x+1
   enddo
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
   //        1         2         3         4         5         6         7         8
   //012345678901234567890123456789012345678901234567890123456789012345678901234567890
   //1234567  123456789012345678901234567890  1234567890  999.999.99   ______________
   //_______  ______________________________  __________  __________   ______________
   //CODIGO   DESCRICAO                       LOTE        SALDO        REAL
Return
USER FUNCTION AJB2
   //=====================================================//
   //NOMEAR: RSALDOB8.PRW
   //NOMEFU: AJB2
   //INICIO: 00/00/00
   //APL001: LIMPA VALORES DOISOD DO B2
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   DBSELECTAREA("SB2")
   DBSETORDER(1)
   DBGOTOP()
   VFILIAL:=XFILIAL("SB2")
   DBSEEK(VFILIAL+"2031")
   DO WHILE !EOF() .AND. SB2->B2_FILIAL==VFILIAL .AND. SB2->B2_COD<'2032ZZZ'
      IF (SB2->B2_VATU1<0 .OR. SB2->B2_VATU1>1000)  .OR.   ;
         (SB2->B2_CM1<0 .OR. SB2->B2_CM1>1000)          .OR.  ;
         (SB2->B2_VATU2<0 .OR. SB2->B2_VATU2>1000)     .OR. ;
         (SB2->B2_CM2<0 .OR. SB2->B2_CM2>1000)
         RECLOCK("SB2",.F.)
         SB2->B2_VATU1:=1
         SB2->B2_VATU1:=1
         SB2->B2_CM1:= 1
         SB2->B2_CM2:= 1
         MSUNLOCK()
      ENDIF
      DBSKIP()
   ENDDO
   DBSELECTAREA("SD3")
   DBSETORDER(3)
   DBGOTOP()
   VFILIAL:=XFILIAL("SD3")
   DBSEEK(VFILIAL+"2031")
   DO WHILE !EOF() .AND. SD3->D3_FILIAL==VFILIAL .AND. SD3->D3_COD<'2032ZZZ'
      IF (SD3->D3_CUSTO1<0 .OR. SD3->D3_CUSTO1>1000)
         RECLOCK("SD3",.F.)
         SD3->D3_CUSTO1:=1
         MSUNLOCK()
      ENDIF
      DBSKIP()
   ENDDO
   ALERT("ok")
RETURN
//*****************************************************************
User Function retalmx
   //=====================================================//
   //NOMEAR: RSALDOB8.PRW
   //NOMEFU: RETALMX
   //INICIO: 15/02/2012
   //APL001: RELATORIO DE RETIRADAS DO ALMOXARIFADO
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "Retiradas do Almoxarifado"
   Local cPict          := ""
   Local titulo        := "Retiradas do Almoxarifado"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Local nn
   Local aPerg    :={}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "RSALDOB8"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cPerg      := "RETALM    "
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "RETALM"
   Private cString  := ""
   //..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3 def01 def02 def03
   aAdd( aPerg , { "01", "Data Inicio..?", "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,"" ,"","",""})
   aAdd( aPerg , { "02", "Data Fim.....?", "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,"" ,"","",""})
   aAdd( aPerg , { "03", "Do Item......?", "mv_ch3", "C", 15 , 0 ,"MV_PAR03","G" ,"SB1","","",""})
   aAdd( aPerg , { "04", "Até o Item...?", "mv_ch4", "C", 15 , 0 ,"MV_PAR04","G" ,"SB1","","",""})
   aAdd( aPerg , { "05", "Ordem........?", "mv_ch5", "C", 60 , 0 ,"MV_PAR05","C" ,"SB1","Fun+Dat+Set","Set+Fun+Dat",""})
   aAdd( aPerg , { "06", "Com a Express?", "mv_ch6", "C", 60 , 0 ,"MV_PAR06","G" ,"","","",""})
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO With cPerg   , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
         X1_DEF01   With aPerg[nn,10], X1_DEF02   With aPerg[nn,11],;
         X1_DEF03   With aPerg[nn,12]
         MsUnlock()
      End
   Next
   pergunte(cPerg,.F.)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   IF MV_PAR05==1
      Cabec1:= "Data      Quantidade   Cod.Item         Descr.Item                                 Para que setor       Custo Medio"
   ELSE
      Cabec1:= "Data      Quantidade   Cod.Item         Descr.Item                                 Retirado Por         Custo Medio"
   ENDIF
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunRepor3(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunRepor3(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   cquery:="SELECT ZBF_QTD, ZBF_DATA, ZBF_PRODUT, ZBF_PDESC, ZBF_NRESP, ZBF_DCC, ZBF_VMAF "
   cquery+=" FROM ZBF010 WHERE D_E_L_E_T_=' ' AND ZBF_TM='S' "
   cquery+=" AND ZBF_DATA>='"+DTOS(MV_PAR01)+"'"
   cquery+=" AND ZBF_DATA<='"+DTOS(MV_PAR02)+"'"
   cquery+=" AND ZBF_PRODUT>='"+MV_PAR03+"'"
   cquery+=" AND ZBF_PRODUT<='"+MV_PAR04+"'"
   if !empty(mv_par06)
      mv_Par06:=alltrim(mv_par06)
      cquery+=" AND ZBF_PDESC LIKE '%"+MV_PAR06+"%'"
   ENDIF
   IF MV_PAR05==1
      cquery+=" ORDER BY ZBF_NRESP, ZBF_DATA, ZBF_DCC"
   ELSE
      cquery+=" ORDER BY ZBF_DCC, ZBF_NRESP, ZBF_DATA"
   ENDIF
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   SetRegua(RecCount())
   dbGoTop()
   controle:=""
   totger:=0
   totgru:=0
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      IF MV_PAR05==1
         if controle<>tw1->zbf_NRESP
            if totgru>0
               @nlin,040 psay "Sub Total"
               @nlin,106 psay totgru picture "@E 999,999.99"
               totgru:=0
               nlin+=1
               loop
            endif
            controle:=tw1->zbf_NRESP
            @nlin,00 psay "*** - "+tw1->zbf_NRESP
            nlin+=1
            loop
         endif
         @nlin,000 psay stod(tw1->zbf_data)
         @nlin,010 psay tw1->zbf_qtd picture "999,999.99"
         @nlin,023 psay tw1->zbf_produt
         @nlin,040 psay left(tw1->zbf_pdesc,40)
         @nlin,083 psay left(tw1->zbf_dcc,20)
         @nlin,106 psay tw1->zbf_vmaF picture "@E 999,999.99"
      ELSE
         if controle<>tw1->zbf_DCC
            if totgru>0
               @nlin,040 psay "Sub Total"
               @nlin,106 psay totgru picture "@E 999,999.99"
               totgru:=0
               nlin+=1
               loop
            endif
            controle:=tw1->zbf_DCC
            @nlin,00 psay "*** - "+tw1->zbf_DCC
            nlin+=1
            loop
         endif
         @nlin,000 psay stod(tw1->zbf_data)
         @nlin,010 psay tw1->zbf_qtd picture "999,999.99"
         @nlin,023 psay tw1->zbf_produt
         @nlin,040 psay left(tw1->zbf_pdesc,40)
         @nlin,083 psay left(tw1->zbf_NRESP,20)
         @nlin,106 psay tw1->zbf_vmaF picture "@E 999,999.99"
      ENDIF
      totger+=tw1->zbf_vmaF
      totgru+=tw1->zbf_vmaF
      nLin := nLin + 1
      dbSkip()
   EndDo
   @nlin,040 psay "Sub Total"
   @nlin,106 psay totgru picture "@E 999,999.99"
   nlin+=1
   @nlin,040 psay "Total"
   @nlin,106 psay totger picture "@E 999,999.99"
   dbselectarea("TW1")
   dbclosearea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//*****************************************************************
User Function b2vsb8
   //=====================================================//
   //NOMEAR: RL_SALDOB8.PRW
   //NOMEFU: B2VSB8
   //INICIO: 18/04/2016
   //APL001: RELATA SALDOS B2 VS B8
   //CHM001: MENU PRINCIPAL
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "SALDOS POR LOTE VS SALDO B2"
   Local cPict          := ""
   Local titulo        := "SALDOS POR LOT VS SALDO B2E"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd        := .F.
   Private lAbortPrint := .F.
   Private CbTxt       := ""
   Private limite      := 80
   Private tamanho     := "P"
   Private nomeprog    := "SALDOB8"
   Private nTipo       := 18
   Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey    := 0
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "B2VSB80000"
   Private cString   := ""
   Private cPerg        := "B2VSB80000"
   Private aPerg:={}
   ALERT('ESTE RELATÓRIO SÓ DEVE SER CONSIDERADO APÓS RECALCULO DOS SALDOS !')
   ALERT('ESTE RELATÓRIO SÓ DEVE SER CONSIDERADO APÓS RECALCULO DOS SALDOS !')
   //..           Ordem    Perguntas           Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "So Diferente ?", "mv_ch1", "N",  1 , 0 ,"MV_PAR01","C","Não","Sim"})
   //aAdd( aPerg , { "02", "Corrigir B2  ?", "mv_ch2", "N",  1 , 0 ,"MV_PAR02","C","Não","Sim"})
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg )
      For nn := 1 to Len( aPerg )
         RecLock("SX1",.t.)
         SX1->X1_GRUPO   := cPerg
         SX1->X1_ORDEM   := aPerg[nn,01]
         SX1->X1_PERGUNT := aPerg[nn,02]
         SX1->X1_VARIAVL := aPerg[nn,03]
         SX1->X1_TIPO    := aPerg[nn,04]
         SX1->X1_TAMANHO := aPerg[nn,05]
         SX1->X1_DECIMAL := aPerg[nn,06]
         SX1->X1_VAR01   := aPerg[nn,07]
         SX1->X1_GSC     := aPerg[nn,08]
         SX1->X1_DEF01   := aPerg[nn,09]
         SX1->X1_DEF02   := aPerg[nn,10]
         MsUnlock()
      Next
   End
   pergunte(cPerg,.T.)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RB2VSB8(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RB2VSB8(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   Local mvPar01:=MV_PAR01
   Local mvPar02:=MV_PAR02
   cQuery:="SELECT B8_FILIAL, B8_PRODUTO, B8_LOCAL, B8_SALDO, B8_LOTECTL"
   cQuery+=" FROM SB8010 B8 "
   cQuery+=" WHERE B8_FILIAL='"+xFilial("SB8")+"'"
   cQuery+=" AND B8.D_E_L_E_T_=' '"
   cQuery+=" ORDER BY B8_PRODUTO, B8_LOCAL, B8_LOTECTL"
   cQuery:= ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TSB8', .t., .t. )
   SetRegua(RecCount())
   dbGoTOp()
   vMotiv:="B2:=B8 "+DTOC(DATE())+" "+TIME()
   While !EOF()
      If nLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      vctrl:=TSB8->B8_FILIAL+TSB8->B8_PRODUTO+tsb8->b8_local
      DBSELECTAREA("SB1")
      DBSETORDER(1)
      DBSEEK(TSB8->B8_FILIAL+TSB8->B8_PRODUTO)
      DBSELECTAREA("SB2")
      DBSETORDER(1)
      DBSEEK(TSB8->B8_FILIAL+TSB8->B8_PRODUTO+TSB8->B8_LOCAL)
      DBSELECTAREA("TSB8")
      totb8:=0
      alotes:={}
      do while !eof() .and. vctrl==TSB8->B8_FILIAL+TSB8->B8_PRODUTO+tsb8->b8_local
         IF TSB8->B8_SALDO<>0
            aadd(alotes,{"LOTE: "+tsb8->b8_lotectl,tsb8->b8_local,tsb8->b8_saldo})
            totb8+=tsb8->b8_saldo
         ENDIF
         dbSkip()
         if vctrl<>TSB8->B8_FILIAL+TSB8->B8_PRODUTO+tsb8->b8_local
            exit
         endif
      EndDo
      if (sb2->b2_qatu==totb8 .and. MVPAR01==2)
         loop
      endif
      @nlin,000 psay SB2->B2_COD
      @nlin,017 psay LEFT(SB1->B1_ESPECIF,30)
      @nlin,049 psay sb2->b2_local+"  "
      @nlin,067 psay sb2->b2_qatu PICTURE "@E 999,999.99"
      nlin++
      //0         1         2         3         4         5         6         7
      //01234567890123456789012345678901234567890123456789012345678901234567890123456789
      //123456789012345  123456789012345678901234567890  01  999,999.99    999,999.99
      //                 LOTE : 1234567890               01  999,999.99    999,999.99
      DBSELECTAREA("TSB8")
      for i:=1 to len(alotes)
         If nLin > 58
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
         Endif
         @nlin,017 psay alotes[i][1]
         @nlin,049 psay alotes[i][2]
         @nlin,053 psay alotes[i][3] picture "@E 999,999.99"
         if i==len(alotes)
            @nlin,067 psay totb8 picture "@E 999,999.99"
            nLin := nLin + 1
         endif
         nLin := nLin + 1
      next
      ///*
      //if mvpar02==2 .and. totb8<>sb2->b2_qatu
      //// LIBERA PARA QUE SEJA FEITA MOVIMENTAÇÃO
      //B1MSBLQL:=SB1->B1_MSBLQL
      //B1RASTRO:=SB1->B1_RASTRO
      //RECLOCK("SB1",.F.)
      //SB1->B1_MSBLQL:="2"
      //SB1->B1_RASTRO:="N"
      //MSUNLOCK()
      //
      //// INCLUI MOVIMENTAÇÃO PARA AJUSTAR O B2
      //lMsErroAuto := .F.
      //Begin Transaction
      //D3FILIAL :=XFILIAL("SD3")
      //D3COD  :=sb2->b2_cod
      //D3UM  :=Sb1->B1_UM
      //D3LOCAL :=sb2->b2_local
      //D3QUANT :=if(totb8>sb2->b2_qatu, totb8-sb2->b2_qatu, sb2->b2_qatu-totb8)
      //D3STSERV:="1"
      //D3GRUPO :=SB1->B1_GRUPO
      //D3CF  :=if(totb8>sb2->b2_qatu, 'DE0','RE0')
      //D3CONTA :=Sb1->B1_Conta
      //D3TIPO :=Sb1->B1_TIPO
      //D3TM  :=if(totb8>sb2->b2_qatu, '001','501')
      //D3CHAVE :="E0"
      //D3EMISSAO:=DDATABASE
      //D3MOTIV :=vMotiv
      //
      //aItem:= {{"D3_FILIAL"  , D3FILIAL     ,Nil},;
      //{"D3_COD"      , D3COD      ,Nil},;
      //{"D3_UM"       , D3UM    ,Nil},;
      //{"D3_LOCAL"    , D3LOCAL    ,Nil},;
      //{"D3_QUANT"    , D3QUANT  ,NIL},;
      //{"D3_STSERV"   , "1"      ,NIL},;
      //{"D3_GRUPO"    , D3GRUPO      ,NIL},;
      //{"D3_CF"       , D3CF         ,NIL},;
      //{"D3_CONTA"    , D3CONTA    ,NIL},;
      //{"D3_TIPO"     , D3TIPO   ,NIL},;
      //{"D3_TM"       , D3TM        ,Nil},;
      //{"D3_CHAVE"    , "E0"        ,Nil},;
      //{"D3_EMISSAO"  , DDATABASE   ,Nil},;
      //{"D3_MOTIV"  , D3MOTIV     ,Nil},;
      //{"D3_LOTECTL"  , ""    ,Nil}}
      //MSExecAuto({|x,y| mata240(x,y)},aItem,3)
      //If lMsErroAuto
      //MostraErro()
      //EndIf
      //End Transaction
      //
      //// RESTAURA CONFIGURAÇÃO DO PRODUTO
      //RECLOCK("SB1",.F.)
      //SB1->B1_MSBLQL:=B1MSBLQL
      //SB1->B1_RASTRO:=B1RASTRO
      //MSUNLOCK()
      //
      //endif
      //*/
      DBSELECTAREA("TSB8")
   enddo
   if mvpar02==2
      alert("ATENÇÃO - RECALCULE SALDOS PARA APLICAR OS AJUSTES !")
      alert("ATENÇÃO - RECALCULE SALDOS PARA APLICAR OS AJUSTES !")
   endif
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
