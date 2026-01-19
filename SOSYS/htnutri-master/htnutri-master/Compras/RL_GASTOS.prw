//{HT} ================================================================================
//{HT} 000011 = User Function RelGastos
//{HT} 000090 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000387 = User Function rlobras
//{HT} 000461 = Static Function RunObras(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000553 = User Function PEDTPCC
//{HT} 000626 = Static Function RunTpCC(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000770 = USER FUNCTION TESTE
//{HT} ================================================================================
#INCLUDE "Protheus.ch"
User Function RelGastos
   //=====================================================//
   //NOMEAR: RELGASTOS.PRW
   //NOMEFU: RELGASTOS
   //INICIO: 07/10/2011
   //APL001: Relatorio de despesase investimentos por centro de custo
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Filtros : Tem financeiro, Tipo de produto Diferente de MP ou PA "
   Local cDesc2         := "Não é nota de entrada. Não é CTR"
   Local cDesc3         := "Base Itens das Notas de Entrada"
   Local cPict          := ""
   Local titulo        := "Despesas e Investimentos por CC - Base Notas de Entrada"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "RELGASTOS"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := PADR("GASTOS",10," ")
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "RELGASTOS"
   Private cString   := "SD1"
   Private aPerg   :={}
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas           Variavel  Tipo Tam Dec  Variavel GSC DEF01 DEF02 DEF03 PRESEL F3
   aAdd( aPerg , { "01", "Do Dia .......?"  , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","" ,"" ,"" ,0 ,""})
   aAdd( aPerg , { "02", "Ate o Dia.....?"  , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","" ,"" ,"" ,0 ,""})
   aAdd( aPerg , { "03", "Por CC........?"  , "mv_ch3", "N",  1 , 0 ,"MV_PAR03","C","Sim","Nao","" ,0 ,""})
   aAdd( aPerg , { "04", "Por TES.......?"  , "mv_ch4", "N",  1 , 0 ,"MV_PAR04","C","Sim","Nao","" ,0 ,""})
   aAdd( aPerg , { "05", "Por Tipo Prod.?" , "mv_ch5", "N",  1 , 0 ,"MV_PAR05","C","Sim","Nao","" ,0 ,""})
   aAdd( aPerg , { "06", "Por Produto...?" , "mv_ch6", "N",  1 , 0 ,"MV_PAR06","C","Sim","Nao","" ,0 ,""})
   aAdd( aPerg , { "07", "Composicao CC.?" , "mv_ch7", "N",  1 , 0 ,"MV_PAR07","C","Sim","Nao","" ,0 ,""})
   aAdd( aPerg , { "08", "Centro de Custo" , "mv_ch8", "C",  9 , 0 ,"MV_PAR08","G",""   ,""   ,"" ,0 ,"CTT"})
   aAdd( aPerg , { "09", "Obra HT.......?" , "mv_ch9", "C",  4 , 0 ,"MV_PAR09","G",""   ,""   ,"" ,0 ,"ZOB"})
   aAdd( aPerg , { "10", "Tipo CC ......?" , "mv_ch0", "C",  6 , 0 ,"MV_PAR10","G",""   ,""   ,"" ,0 ,""})
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  ,  X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_DEF01   WITH APERG[nn,09],;
         X1_DEF02   WITH APERG[nn,10], X1_DEF03   WITH APERG[nn,11],;
         X1_PRESEL  WITH APERG[nn,12], X1_F3      WITH APERG[nn,12]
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
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//========================================================================
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: RELGASTOS.PRW
   //NOMEFU: RUNREPORT
   //INICIO: 07/10/2011
   //APL001: Relatorio de despesase investimentos por centro de custo
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nOrdem
   TIPOSCCS:=""
   IF !EMPTY(MV_PAR10)
      TIPOSCCS:="("
      FOR p:=1 to 6
         if substr(mv_par10,p,1)$"ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
            TIPOSCCS+="'"+substr(mv_par10,p,1)+"',"
         ENDIF
      next
      TIPOSCCS:=LEFT(TIPOSCCS,LEN(TIPOSCCS)-1)+")"
   ENDIF
   //=================================================================================================
   IF MV_PAR03==1
      cQuery:="SELECT D1_CC, SUM(D1_TOTAL-D1_VALDESC) AS VALOR"
      cQuery+=" FROM SD1010 D1"
      cQuery+=" INNER JOIN SF4010 F4 ON (D1_FILIAL=F4_FILIAL AND D1_TES=F4_CODIGO)"
      cQuery+=" INNER JOIN SB1010 B1 ON (D1_COD=B1_COD AND B1_FILIAL='"+xFilial("SB1")+"')"
      cQuery+=" INNER JOIN SF1010 F1 ON (D1_FILIAL=F1_FILIAL AND D1_SERIE=F1_SERIE AND D1_DOC=F1_DOC AND D1_FORNECE=F1_FORNECE)"
      cQuery+=" WHERE D1.D_E_L_E_T_=' '"
      cQuery+=" AND D1_FILIAL='"+xfilial("SD1")+"' AND D1_DTDIGIT>='"+dtos(mv_par01)+"' AND D1_DTDIGIT<='"+dtos(mv_par02)+"'"
      cQuery+=" AND (F4_DUPLIC='S' AND F4.D_E_L_E_T_=' ')"
      cQuery+=" AND (B1_TIPO<>'MP' AND B1_TIPO<>'PA'  AND B1.D_E_L_E_T_=' ')"
      cQuery+=" AND (F1_FORMUL<>'S' AND F1_ESPECIE<>'CTR  '  AND F1.D_E_L_E_T_=' ')"
      IF !EMPTY(MV_PAR08) // CC
         cQuery+=" AND D1_CC='"+MV_PAR08+"'"
      ENDIF
      IF !EMPTY(MV_PAR09) // OBRA
         cQuery+=" AND D1_OBRA='"+MV_PAR09+"'"
      ENDIF
      IF !EMPTY(TIPOSCCS) // TIPOCC
         cQuery+=" AND D1_TPCC IN "+TIPOSCCS
      ENDIF
      cQuery+=" GROUP BY D1_CC
      cQuery+=" ORDER BY D1_CC"
      cQuery:= ChangeQuery( cQuery )
      dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW1', .t., .t. )
      SetRegua(RecCount())
      dbGoTop()
      nAcum:=0
      Cabec1:="RESUMO POR CENTRO DE CUSTO (SOMENTE COM FINANCEIRO)"
      Cabec2:="Filtros : Tem financeiro, Tipo de produto Diferente de MP ou PA. Não é nota de entrada. Não é CTR. Base Itens das Notas de Entrada"
      While !EOF()
         If lAbortPrint
            @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
            Exit
         Endif
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
         Endif
         cNomeCC:=posicione("CTT",1,xFilial("CTT")+tw1->d1_cc,"CTT_DESC01")
         @NLIN,010 PSAY TW1->D1_CC+"  "+cNomeCC+"      "+transform(tw1->valor,"@E 999,999,999.99")
         nAcum+=tw1->valor
         nLin := nLin + 1
         dbSkip()
      EndDo
      nlin+=1
      @nlin,030 psay "Total do Periodo : "+transform(nAcum,"@E 999,999,999.99")
      dbselectarea("TW1")
      dbclosearea()
   ENDIF
   //=================================================================================================
   IF MV_PAR04==1
      nLin := 80
      cQuery:="SELECT D1_TES, SUM(D1_TOTAL-D1_VALDESC) AS VALOR"
      cQuery+=" FROM SD1010 D1"
      cQuery+=" INNER JOIN SF4010 F4 ON (D1_FILIAL=F4_FILIAL AND D1_TES=F4_CODIGO)"
      cQuery+=" INNER JOIN SB1010 B1 ON (D1_COD=B1_COD AND B1_FILIAL='"+xFilial("SB1")+"')"
      cQuery+=" INNER JOIN SF1010 F1 ON (D1_FILIAL=F1_FILIAL AND D1_SERIE=F1_SERIE AND D1_DOC=F1_DOC AND D1_FORNECE=F1_FORNECE)"
      cQuery+=" WHERE D1.D_E_L_E_T_=' '"
      cQuery+=" AND D1_FILIAL='"+xfilial("SD1")+"' AND D1_DTDIGIT>='"+dtos(mv_par01)+"' AND D1_DTDIGIT<='"+dtos(mv_par02)+"'"
      cQuery+=" AND (F4_DUPLIC='S' AND F4.D_E_L_E_T_=' ')"
      cQuery+=" AND (B1_TIPO<>'MP' AND B1_TIPO<>'PA'  AND B1.D_E_L_E_T_=' ')"
      cQuery+=" AND (F1_FORMUL<>'S' AND F1_ESPECIE<>'CTR  '  AND F1.D_E_L_E_T_=' ')"
      IF !EMPTY(MV_PAR08) // CC
         cQuery+=" AND D1_CC='"+MV_PAR08+"'"
      ENDIF
      IF !EMPTY(MV_PAR09) // OBRA
         cQuery+=" AND D1_OBRA='"+MV_PAR09+"'"
      ENDIF
      IF !EMPTY(TIPOSCCS) // TIPOCC
         cQuery+=" AND D1_TPCC IN "+TIPOSCCS
      ENDIF
      cQuery+=" GROUP BY D1_TES
      cQuery+=" ORDER BY D1_TES"
      cQuery:= ChangeQuery( cQuery )
      dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW1', .t., .t. )
      SetRegua(RecCount())
      dbGoTop()
      nAcum:=0
      cabec1:="RESUMO POR TES (TIPO DE OPERAÇÃO)"
      While !EOF()
         If lAbortPrint
            @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
            Exit
         Endif
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
         Endif
         cNomeCC:=LEFT(posicione("SF4",1,xFilial("SF4")+tw1->d1_TES,"F4_FINALID"),70)
         @NLIN,010 PSAY TW1->D1_TES+"  "+cNomeCC+"      "+transform(tw1->valor,"@E 999,999,999.99")
         nAcum+=tw1->valor
         nLin := nLin + 1
         dbSkip()
      EndDo
      nlin+=1
      @nlin,030 psay "Total do Periodo : "+transform(nAcum,"@E 999,999,999.99")
      dbselectarea("TW1")
      dbclosearea()
   ENDIF
   //=================================================================================================
   IF MV_PAR05==1
      nLin := 80
      cQuery:="SELECT B1_TIPO, SUM(D1_TOTAL-D1_VALDESC) AS VALOR"
      cQuery+=" FROM SD1010 D1"
      cQuery+=" INNER JOIN SF4010 F4 ON (D1_FILIAL=F4_FILIAL AND D1_TES=F4_CODIGO)"
      cQuery+=" INNER JOIN SB1010 B1 ON (D1_COD=B1_COD AND B1_FILIAL='"+xFilial("SB1")+"')"
      cQuery+=" INNER JOIN SF1010 F1 ON (D1_FILIAL=F1_FILIAL AND D1_SERIE=F1_SERIE AND D1_DOC=F1_DOC AND D1_FORNECE=F1_FORNECE)"
      cQuery+=" WHERE D1.D_E_L_E_T_=' '"
      cQuery+=" AND D1_FILIAL='"+xfilial("SD1")+"' AND D1_DTDIGIT>='"+dtos(mv_par01)+"' AND D1_DTDIGIT<='"+dtos(mv_par02)+"'"
      cQuery+=" AND (F4_DUPLIC='S' AND F4.D_E_L_E_T_=' ')"
      cQuery+=" AND (B1_TIPO<>'MP' AND B1_TIPO<>'PA'  AND B1.D_E_L_E_T_=' ')"
      cQuery+=" AND (F1_FORMUL<>'S' AND F1_ESPECIE<>'CTR  '  AND F1.D_E_L_E_T_=' ')"
      IF !EMPTY(MV_PAR08) // CC
         cQuery+=" AND D1_CC='"+MV_PAR08+"'"
      ENDIF
      IF !EMPTY(MV_PAR09) // OBRA
         cQuery+=" AND D1_OBRA='"+MV_PAR09+"'"
      ENDIF
      IF !EMPTY(TIPOSCCS) // TIPOCC
         cQuery+=" AND D1_TPCC IN "+TIPOSCCS
      ENDIF
      cQuery+=" GROUP BY B1_TIPO"
      cQuery+=" ORDER BY B1_TIPO"
      cQuery:= ChangeQuery( cQuery )
      dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW1', .t., .t. )
      SetRegua(RecCount())
      dbGoTop()
      nAcum:=0
      cabec1:="RESUMO POR TIPO DE PRODUTO"
      While !EOF()
         If lAbortPrint
            @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
            Exit
         Endif
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
         Endif
         cNomeCC:=posicione("SX5",1,xFilial("SX5")+"02"+tw1->B1_TIPO,"X5_DESCRI")
         @NLIN,010 PSAY TW1->B1_TIPO+"  "+cNomeCC+"      "+transform(tw1->valor,"@E 999,999,999.99")
         nAcum+=tw1->valor
         nLin := nLin + 1
         dbSkip()
      EndDo
      nlin+=1
      @nlin,030 psay "Total do Periodo : "+transform(nAcum,"@E 999,999,999.99")
      dbselectarea("TW1")
      dbclosearea()
   ENDIF
   //=================================================================================================
   IF MV_PAR06==1
      nLin := 80
      cQuery:="SELECT B1_ESPECIF, SUM(D1_TOTAL-D1_VALDESC) AS VALOR"
      cQuery+=" FROM SD1010 D1"
      cQuery+=" INNER JOIN SF4010 F4 ON (D1_FILIAL=F4_FILIAL AND D1_TES=F4_CODIGO)"
      cQuery+=" INNER JOIN SB1010 B1 ON (D1_COD=B1_COD AND B1_FILIAL='"+xFilial("SB1")+"')"
      cQuery+=" INNER JOIN SF1010 F1 ON (D1_FILIAL=F1_FILIAL AND D1_SERIE=F1_SERIE AND D1_DOC=F1_DOC AND D1_FORNECE=F1_FORNECE)"
      cQuery+=" WHERE D1.D_E_L_E_T_=' '"
      cQuery+=" AND D1_FILIAL='"+xfilial("SD1")+"' AND D1_DTDIGIT>='"+dtos(mv_par01)+"' AND D1_DTDIGIT<='"+dtos(mv_par02)+"'"
      cQuery+=" AND (F4_DUPLIC='S' AND F4.D_E_L_E_T_=' ')"
      cQuery+=" AND (B1_TIPO<>'MP' AND B1_TIPO<>'PA'  AND B1.D_E_L_E_T_=' ')"
      cQuery+=" AND (F1_FORMUL<>'S' AND F1_ESPECIE<>'CTR  '  AND F1.D_E_L_E_T_=' ')"
      IF !EMPTY(MV_PAR08) // CC
         cQuery+=" AND D1_CC='"+MV_PAR08+"'"
      ENDIF
      IF !EMPTY(MV_PAR09) // OBRA
         cQuery+=" AND D1_OBRA='"+MV_PAR09+"'"
      ENDIF
      IF !EMPTY(TIPOSCCS) // TIPOCC
         cQuery+=" AND D1_TPCC IN "+TIPOSCCS
      ENDIF
      cQuery+=" GROUP BY B1_ESPECIF"
      cQuery+=" ORDER BY B1_ESPECIF"
      cQuery:= ChangeQuery( cQuery )
      dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW1', .t., .t. )
      SetRegua(RecCount())
      dbGoTop()
      nAcum:=0
      cabec1:="RESUMO POR PRODUTO MOVIMENTADO"
      While !EOF()
         If lAbortPrint
            @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
            Exit
         Endif
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
         Endif
         cNomeCC:=posicione("SB1",3,xFilial("SB1")+tw1->B1_ESPECIF,"B1_COD")
         @NLIN,010 PSAY cNomeCC+"   "+TW1->B1_ESPECIF+"  "+transform(tw1->valor,"@E 999,999,999.99")
         nAcum+=tw1->valor
         nLin := nLin + 1
         dbSkip()
      EndDo
      nlin+=1
      @nlin,030 psay "Total do Periodo : "+transform(nAcum,"@E 999,999,999.99")
      dbselectarea("TW1")
      dbclosearea()
   ENDIF
   //=================================================================================================
   IF MV_PAR07==1
      nLin := 80
      cQuery:="SELECT D1_CC, D1_COD, SUM(D1_TOTAL-D1_VALDESC) AS VALOR"
      cQuery+=" FROM SD1010 D1"
      cQuery+=" INNER JOIN SF4010 F4 ON (D1_FILIAL=F4_FILIAL AND D1_TES=F4_CODIGO)"
      cQuery+=" INNER JOIN SB1010 B1 ON (D1_COD=B1_COD AND B1_FILIAL='"+xFilial("SB1")+"')"
      cQuery+=" INNER JOIN SF1010 F1 ON (D1_FILIAL=F1_FILIAL AND D1_SERIE=F1_SERIE AND D1_DOC=F1_DOC AND D1_FORNECE=F1_FORNECE)"
      cQuery+=" WHERE D1.D_E_L_E_T_=' '"
      cQuery+=" AND D1_FILIAL='"+xfilial("SD1")+"' AND D1_DTDIGIT>='"+dtos(mv_par01)+"' AND D1_DTDIGIT<='"+dtos(mv_par02)+"'"
      cQuery+=" AND (F4_DUPLIC='S' AND F4.D_E_L_E_T_=' ')"
      cQuery+=" AND (B1_TIPO<>'MP' AND B1_TIPO<>'PA'  AND B1.D_E_L_E_T_=' ')"
      cQuery+=" AND (F1_FORMUL<>'S' AND F1_ESPECIE<>'CTR  '  AND F1.D_E_L_E_T_=' ')"
      IF !EMPTY(MV_PAR08) // CC
         cQuery+=" AND D1_CC='"+MV_PAR08+"'"
      ENDIF
      IF !EMPTY(MV_PAR09) // OBRA
         cQuery+=" AND D1_OBRA='"+MV_PAR09+"'"
      ENDIF
      IF !EMPTY(TIPOSCCS) // TIPOCC
         cQuery+=" AND D1_TPCC IN "+TIPOSCCS
      ENDIF
      cQuery+=" GROUP BY D1_CC, D1_COD"
      cQuery+=" ORDER BY D1_CC, D1_COD"
      cQuery:= ChangeQuery( cQuery )
      dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW1', .t., .t. )
      SetRegua(RecCount())
      dbGoTop()
      nAcum:=0
      nAcumG:=0
      cabec1:="PRODUTOS MOVIMENTADOS NOS CENTROS DE CUSTO"
      controle:=""
      While !EOF()
         If lAbortPrint
            @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
            Exit
         Endif
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
         Endif
         cNomePr:=posicione("SB1",1,xFilial("SB1")+tw1->D1_COD,"B1_ESPECIF")
         if controle<>tw1->d1_cc
            cNomeCC:=posicione("CTT",1,xFilial("CTT")+tw1->d1_cc,"CTT_DESC01")
            controle:=tw1->d1_cc
            @nlin,010 psay tw1->d1_cc+" - "+cNomeCC
            nlin+=1
            loop
         endif
         @NLIN,010 PSAY tw1->d1_cod+"   "+ cNomePr+"   "+transform(tw1->valor,"@E 999,999,999.99")
         nAcum+=tw1->valor
         nAcumG+=tw1->valor
         nLin := nLin + 1
         dbSkip()
         if controle<>tw1->d1_cc
            @nlin,030 psay "Total de "+cNomeCC +"  "+transform(nAcum,"@E 999,999,999.99")
            nlin+=1
            nAcum:=0
         endif
      EndDo
      nlin+=1
      @nlin,030 psay "Total do Periodo : "+transform(nAcumG,"@E 999,999,999.99")
      dbselectarea("TW1")
      dbclosearea()
   ENDIF
   //=================================================================================================
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//========================================================================
User Function rlobras
   //=====================================================//
   //NOMEAR: RELGASTOS.PRW
   //NOMEFU: RLOBRAS
   //INICIO: 20/11/2013
   //APL001: Relatorio Notas Fiscais por centro de custo - homero
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "Notas por Centro de Custo."
   Local cPict          := ""
   Local titulo        := "Notas por Centro de Custo."
   Local nLin          := 80
   Local Cabec1        := "Filtros : Tem financeiro, Tipo de produto Diferente de MP ou PA. Não é nota de entrada. Não é CTR. Base Itens das Notas de Entrada"
   Local Cabec2        := "_______DataEnt   Documento  Ser  CodFor   Fornecedor                              Val.Merc.(liq)   ICM Comp     Merc+ICM         Tipo CC   Centro Custo             Obra"
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 80
   Private tamanho      := "G"
   Private nomeprog     := "RLOBRAS"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "NFPORCCUST"
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "OBRAS"
   Private cString   := "SF1"
   Private aPerg   :={}
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Do Dia ...?"  , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","","","","" })
   aAdd( aPerg , { "02", "Ate o Dia.?"  , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","","","","" })
   aAdd( aPerg , { "03", "CC........?"  , "mv_ch3", "C",  9 , 0 ,"MV_PAR03","G","","","","CTT"})
   aAdd( aPerg , { "04", "Obra HT...?"  , "mv_ch4", "C",  4 , 0 ,"MV_PAR04","G","","","","ZOB"})
   aAdd( aPerg , { "05", "Tipo CC ..?"  , "mv_ch5", "C",  6 , 0 ,"MV_PAR05","G","","","",""})
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  ,  X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_DEF01   WITH APERG[nn,09],;
         X1_DEF02   WITH APERG[nn,10], X1_DEF03   WITH APERG[nn,11],;
         X1_F3  WITH APERG[nn,12]
         MsUnlock()
      End
   Next
   pergunte(cPerg,.F.)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   cabec1:="Filtros : Tem financeiro, Tipo de produto Diferente de MP ou PA. Não é nota de entrada. Não é CTR. Base Itens das Notas de Entrada"
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunObras(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunObras(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   TIPOSCCS:=""
   IF !EMPTY(MV_PAR05)
      TIPOSCCS:="("
      FOR p:=1 to 6
         if substr(mv_par05,p,1)$"ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
            TIPOSCCS+="'"+substr(mv_par05,p,1)+"',"
         ENDIF
      next
      TIPOSCCS:=LEFT(TIPOSCCS,LEN(TIPOSCCS)-1)+")"
   ENDIF
   cQuery:="SELECT D1_FILIAL AS FILIAL, D1_DTDIGIT, D1_DOC, D1_SERIE, D1_FORNECE, A2_NOME, SUM(D1_TOTAL-D1_VALDESC) AS TBRUT"
   cQuery+=" ,D1_TPCC, D1_CC, D1_OBRA
   CQUERY+=" FROM SD1010 D1
   CQUERY+=" INNER JOIN SA2010 A2 ON (D1_FORNECE=A2_COD AND A2.D_E_L_E_T_=' ')"
   cQuery+=" INNER JOIN SF1010 F1 ON (D1_FILIAL=F1_FILIAL AND D1_SERIE=F1_SERIE AND D1_DOC=F1_DOC AND D1_FORNECE=F1_FORNECE)"
   cQuery+=" INNER JOIN SF4010 F4 ON (D1_FILIAL=F4_FILIAL AND D1_TES=F4_CODIGO)"
   cQuery+=" INNER JOIN SB1010 B1 ON (D1_COD=B1_COD AND B1_FILIAL='"+xFilial("SB1")+"')"
   cQuery+=" WHERE D1.D_E_L_E_T_=' '"
   cQuery+=" AND D1_FILIAL='"+xfilial("SD1")+"' AND D1_DTDIGIT>='"+dtos(mv_par01)+"' AND D1_DTDIGIT<='"+dtos(mv_par02)+"'"
   cQuery+=" AND (F4_DUPLIC='S' AND F4.D_E_L_E_T_=' ')"
   CQUERY+=" AND (B1_TIPO<>'MP' AND B1_TIPO<>'PA' AND B1.D_E_L_E_T_=' ')"
   cQuery+=" AND (F1_FORMUL<>'S' AND F1_ESPECIE<>'CTR  ' AND F1.D_E_L_E_T_=' ')"
   IF !EMPTY(MV_PAR03) // CC
      cQuery+=" AND D1_CC='"+MV_PAR03+"'"
   ENDIF
   IF !EMPTY(MV_PAR04) // OBRA
      cQuery+=" AND D1_OBRA='"+MV_PAR04+"'"
   ENDIF
   IF !EMPTY(TIPOSCCS) // TIPOCC
      cQuery+=" AND D1_TPCC IN "+TIPOSCCS
   ENDIF
   cQuery+=" GROUP BY D1_FILIAL, D1_DTDIGIT, D1_DOC, D1_SERIE, D1_FORNECE, A2_NOME,D1_TPCC, D1_CC, D1_OBRA"
   cQuery+=" ORDER BY D1_DTDIGIT, D1_DOC"
   cQuery:= ChangeQuery( cQuery )
   dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW1', .t., .t. )
   dbGoTop()
   VTOTAL:=0
   vtmerc:=0
   vticm  :=0
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      //          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
      //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
      //       DataEnt   Documento  Ser  CodFor   Fornecedor                              Val.Merc.(liq)   ICM Comp     Merc+ICM         Tipo CC   Centro Custo    Obra
      //   88/88/88  123456789  123  1234567  12345678901234567890123456789012345678  999,999,999.99   999,999.99   999,999,999.99      X       123456789      1234-12345678901234567890
      vicmcom:=0
      DBSELECTAREA("SF3")
      DBSETORDER(4) // FILIAL+CLIEFOR+LOJA+NFISCAL+SERIE
      DBSEEK(XFILIAL("SF3")+TW1->D1_FORNECE+"01"+TW1->D1_DOC+TW1->D1_SERIE)
      vicmcom:=sf3->f3_icmscom
      DBSELECTAREA("TW1")
      @nlin,007 psay stod(tw1->d1_dtdigit)
      @nlin,017 psay tw1->d1_doc
      @nlin,028 psay tw1->d1_serie
      @nlin,033 psay tw1->d1_fornece
      @nlin,042 psay left(tw1->a2_nome,38)
      @nlin,082 psay tw1->TBRUT    picture "@E 999,999,999.99"
      @nlin,099 psay vicmcom     picture "@E 999,999.99"
      @nlin,112 psay tw1->TBRUT+vicmcom  picture "@E 999,999,999.99"
      @nlin,132 psay tw1->d1_tpcc
      @nlin,140 psay tw1->d1_cc+"-"+LEft(posicione("CTT",1,"  "+tw1->d1_cc,"CTT_DESC01"),20)+"     "+;
      IF(EMPTY(TW1->D1_OBRA),"",tw1->d1_obra+"-"+LEft(posicione("ZOB",1,TW1->FILIAL+tw1->d1_OBRA,"ZOB_DESC"),20))
      vtmerc+=tw1->TBRUT
      vticm+=vicmcom
      vtotal+=(tw1->TBRUT+vicmcom)
      nLin := nLin + 1
      dbSkip()
   EndDo
   @nlin,036 psay "TOTAL ===>"
   @nlin,082 psay vtmerc picture "@E 999,999,999.99"
   @nlin,099 psay vticm  picture "@E 999,999.99"
   @nlin,112 psay vtotal picture "@E 999,999,999.99"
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
//========================================================================
User Function PEDTPCC
   //=====================================================//
   //NOMEAR: RELGASTOS.PRW
   //NOMEFU: PEDTPCC
   //INICIO: 09/01/14
   //APL001: Pedidos por Tipo de CC - Marilaine
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "Pedidos Por Tipo CC"
   Local cPict          := ""
   Local titulo        := "Pedidos Por Tipo CC"
   Local nLin          := 80
   Local Cabec1        := ".      Pedido  Data Ped  Cod CC     DescricaoSer                               Vlr Total         Atendido    Na Nota"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 80
   Private tamanho      := "M"
   Private nomeprog     := "PEDTPCC"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "PEDTPCC   "
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "PEDTPCC"
   Private cString   := "SC7"
   Private aPerg   :={}
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Do Dia ...?"  , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","","","","" })
   aAdd( aPerg , { "02", "Ate o Dia.?"  , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","","","","" })
   aAdd( aPerg , { "03", "CC........?"  , "mv_ch3", "C",  9 , 0 ,"MV_PAR03","G","","","","CTT"})
   aAdd( aPerg , { "04", "Obra HT...?"  , "mv_ch4", "C",  4 , 0 ,"MV_PAR04","G","","","","ZOB"})
   aAdd( aPerg , { "05", "Tipo CC ..?"  , "mv_ch5", "C",  6 , 0 ,"MV_PAR05","G","","","",""})
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  ,  X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_DEF01   WITH APERG[nn,09],;
         X1_DEF02   WITH APERG[nn,10], X1_DEF03   WITH APERG[nn,11],;
         X1_F3  WITH APERG[nn,12]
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
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunTpCC(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunTpCC(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   local ntipo
   local nel
   TIPOSCCS:=""
   IF !EMPTY(MV_PAR05)
      TIPOSCCS:="("
      FOR p:=1 to 6
         if substr(mv_par05,p,1)$"ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
            TIPOSCCS+="'"+substr(mv_par05,p,1)+"',"
         ENDIF
      next
      TIPOSCCS:=LEFT(TIPOSCCS,LEN(TIPOSCCS)-1)+")"
   ENDIF
   cQuery:="SELECT C7_EMISSAO, C7_TPCC, C7_CC, CTT_DESC01, SUM(C7_TOTAL) AS VALOR, C7_NUM, C7_FILIAL"
   cQuery+=" FROM SC7010 C7, CTT010 CTT"
   cQuery+=" WHERE C7.D_E_L_E_T_=' '"
   cQuery+=" AND C7_FILIAL='"+xfilial("SC7")+"' AND C7_EMISSAO>='"+dtos(mv_par01)+"' AND C7_EMISSAO<='"+dtos(mv_par02)+"'"
   cQuery+=" AND C7_CC=CTT_CUSTO AND CTT.D_E_L_E_T_=' '"
   IF !EMPTY(MV_PAR03) // CC
      cQuery+=" AND C7_CC='"+MV_PAR03+"'"
   ENDIF
   IF !EMPTY(MV_PAR04) // OBRA
      cQuery+=" AND C7_OBRA='"+MV_PAR04+"'"
   ENDIF
   IF !EMPTY(TIPOSCCS) // TIPOCC
      cQuery+=" AND C7_TPCC IN "+TIPOSCCS
   ENDIF
   cQuery+=" GROUP BY C7_EMISSAO, C7_TPCC, C7_CC, CTT_DESC01, C7_NUM, C7_FILIAL"
   cQuery+=" ORDER BY C7_EMISSAO, C7_TPCC, C7_CC"
   cQuery:= ChangeQuery( cQuery )
   dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW1', .t., .t. )
   dbGoTop()
   ctremissao :=""
   ctrtpcc  :=""
   totdodia  :=0
   totdotpcc :=0
   totgeral  :=0
   atpcc   :={{"I","INVESTIMENTO    ",0,0},{"D","DESPESA         ",0,0},{"M","MAT PRIMA       ",0,0},{"O","OUTROS          ",0,0},{"#","NAO CLASSIFICADO",0,0}}
   ntipo:=ascan(atpcc,{|x| x[1]==tw1->c7_tpcc})
   if ntipo==0
      ntipo:=5
   endif
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      if ctremissao<>tw1->c7_emissao .or. ctrtpcc<>tw1->c7_tpcc
         if totdotpcc>0
            @nlin,036 psay "Total de "+atpcc[ntipo][2]
            @nlin,079 psay totdotpcc picture "@E 99,999,999.99"
            nlin++
            totdotpcc:=0
            loop
         endif
         if totdodia>0 .AND. ctremissao<>tw1->c7_emissao
            @nlin,036 psay "Total do dia "
            @nlin,079 psay totdodia picture "@E 99,999,999.99"
            nlin++
            totdodia:=0
            loop
         endif
         if ctremissao<>tw1->c7_emissao
            if nlin<53
               ctremissao:=tw1->c7_emissao
               @nlin,000 psay "Emitidos em : "+dtoc(stod(tw1->c7_emissao))
            endif
            nlin++
            loop
         endif
         if ctrtpcc<>tw1->c7_tpcc
            if nlin<53
               ctrtpcc:=tw1->c7_tpcc
               ntipo:=ascan(atpcc,{|x| x[1]==tw1->c7_tpcc})
               if ntipo==0
                  ntipo:=5
               endif
               @nlin,000 psay atpcc[ntipo][2]
            endif
            nlin++
            loop
         endif
      endif
      //          1         2         3         4         5         6         7         8         9         0         1         2         3
      //0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
      //       Pedido  Data Ped  Cod CC     DescricaoSer                               Vlr Total         Atendido    Na Nota
      //   123456  88/88/88  123456789  1234567890123456789012345678901234567890   99,999,999.99     88/88/88    1234567890
      @nlin,007 psay tw1->c7_num
      @nlin,015 psay stod(tw1->c7_emissao)
      @nlin,025 psay tw1->c7_cc
      @nlin,036 psay tw1->ctt_desc01
      @nlin,079 psay tw1->VALOR picture "@E 99,999,999.99"
      docatend:=U_SQL("SD1" , "D1_FILIAL+D1_PEDIDO" ,tw1->C7_FILIAL+tw1->C7_NUM , {"D1_DTDIGIT","D1_DOC"})
      @nlin,097 psay stod(docatend[1])
      @nlin,109 psay docatend[2]
      totdodia +=tw1->VALOR
      totdotpcc+=tw1->VALOR
      totgeral +=tw1->VALOR
      atpcc[ntipo][IF(!EMPTY(DOCATEND[2]),3,4)]+=tw1->VALOR
      dbselectarea("TW1")
      nLin := nLin + 1
      dbSkip()
   EndDo
   nel:=1
   While nel<=len(atpcc)
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      if totdotpcc>0
         @nlin,036 psay "Total de "+atpcc[ntipo][2]
         @nlin,079 psay totdotpcc picture "@E 99,999,999.99"
         nlin++
         totdotpcc:=0
         loop
      endif
      if totdodia>0
         @nlin,036 psay "Total do dia "
         @nlin,079 psay totdodia picture "@E 99,999,999.99"
         nlin+=2
         totdodia:=0
         loop
      endif
      @nlin,010 psay atpcc[nel][2]+"  Atendido: R$ "+transform(atpcc[nel][3],"@E 99,999,999.99")+"   Aberto : R$ "+transform(atpcc[nel][4],"@E 99,999,999.99")+;
      "   Total : R$ "+transform(atpcc[nel][3]+atpcc[nel][4],"@E 99,999,999.99")
      nlin++
      nel++
   enddo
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
//========================================================================
USER FUNCTION TESTE
return .t.
//========================================================================
