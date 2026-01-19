//{HT} ================================================================================
//{HT} 000012 = User Function ctorig
//{HT} 000081 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000188 = User Function NTSEMCTR
//{HT} 000260 = Static Function RNtSemCtr(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'FILEIO.CH'
User Function ctorig
   //=====================================================//
   //NOMEAR: GILCN.PRW
   //NOMEFU: CTORIG
   //INICIO: 24/02/2012
   //APL001: Relata CTRC Emitidos cuja ORIGEM da carga seja no RS
   //CHM001: Menu Principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "CTRC por Origem"
   Local cPict          := ""
   Local titulo        := "CTRC por Origem - Somente RS"
   Local nLin          := 80
   Local Cabec1        := space(10)+"Documento       Municipio Origem                     Valor"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Local nn
   Local aPerg :={}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 80
   Private tamanho      := "P"
   Private nomeprog     := "GILCN"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cPerg      := "CTORIG    "
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "CTORIG"
   Private cString  := ""
   //..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3
   aAdd( aPerg , { "01", "Data Inicio.......?", "mv_ch1", "D",  8, 0 ,"MV_PAR01","G" ,"","",""})
   aAdd( aPerg , { "02", "Data Fim..........?", "mv_ch2", "D",  8, 0 ,"MV_PAR02","G" ,"","",""})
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
         X1_DEF01   With aPerg[nn,10], X1_DEF02   With aPerg[nn,11]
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
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: GILCN.PRW
   //NOMEFU: CTORIG
   //INICIO: 24/02/2012
   //APL001: Relata CTRC Emitidos cuja ORIGEM da carga seja no RS
   //CHM001: CTORIG
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nOrdem
   cquery:=" SELECT DT6_FILIAL, DT6_DOC, DT6_SERIE, DTC_CLIREM, A1_MUN "
   cquery+=" FROM DT6010 DT6"
   cquery+=" LEFT JOIN DTC010 DTC ON (DT6_SERIE=DTC_SERIE AND DT6_DOC=DTC_DOC AND DTC.D_E_L_E_T_=' ')"
   cquery+=" LEFT JOIN SA1010 A1 ON (DTC_CLIREM=A1_COD AND A1.D_E_L_E_T_=' ' AND A1_EST='RS') "
   cquery+=" WHERE (DT6_SERIE='U' OR DT6_SERIE='0') "
   cquery+=" AND DT6_DATEMI>='"+dtos(mv_par01)+"'"
   cquery+=" AND DT6_DATEMI<='"+dtos(mv_par02)+"'"
   cquery+=" AND DT6.D_E_L_E_T_=' ' "
   cquery+=" AND DT6_DOCDCO=''"
   cquery+=" UNION"
   cquery+=" SELECT DT6_FILIAL, DT6_DOC, DT6_SERIE, DTC_CLIREM, A1_MUN "
   cquery+=" FROM DT6010 DT6"
   cquery+=" LEFT JOIN DTC010 DTC ON (DT6_SERIE=DTC_SERIE AND DT6_DOCDCO=DTC_DOC AND DTC.D_E_L_E_T_=' ')"
   cquery+=" LEFT JOIN SA1010 A1 ON (DTC_CLIREM=A1_COD AND A1.D_E_L_E_T_=' ' AND A1_EST='RS') "
   cquery+=" WHERE (DT6_SERIE='U' OR DT6_SERIE='0') "
   cquery+=" AND DT6_DATEMI>='"+dtos(mv_par01)+"'"
   cquery+=" AND DT6_DATEMI<='"+dtos(mv_par02)+"'"
   cquery+=" AND DT6_DOCDCO<>''"
   cquery+=" AND DT6.D_E_L_E_T_=' ' "
   cquery+=" GROUP BY DT6_FILIAL, DTC_CLIREM, DT6_DOC, DT6_SERIE, A1_MUN"
   cquery+=" ORDER BY A1_MUN"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   dbGoTop()
   vtotal:=0
   ACFOPS:={}
   amunic:={}
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      dbselectarea("SD2")
      dbsetorder(3)
      alvo:=tw1->dt6_filial+tw1->dt6_doc+tw1->dt6_serie
      dbseek(alvo)
      do while !eof() .and. alvo==sd2->d2_filial+sd2->d2_doc+sd2->d2_serie
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
         Endif
         @nlin,000 psay sd2->d2_cf
         @nlin,010 psay tw1->dt6_doc
         @nlin,025 psay tw1->a1_mun
         @nlin,060 psay sd2->d2_valbrut picture "@E 999,999,999.99"
         // acumulador de cfop
         NELEM:=ASCAN(ACFOPS,{|X|X[1]==sd2->d2_cf})
         IF NELEM==0
            AADD(ACFOPS,{sd2->d2_cf,0})
            NELEM:=LEN(ACFOPS)
         ENDIF
         ACFOPS[NELEM][2]:=ACFOPS[NELEM][2]+sd2->d2_valbrut
         // acumulador de cidades
         NELEM:=ASCAN(Amunic,{|X|X[1]==tw1->a1_mun})
         IF NELEM==0
            AADD(Amunic,{tw1->a1_mun,0})
            NELEM:=LEN(Amunic)
         ENDIF
         Amunic[NELEM][2]:=Amunic[NELEM][2]+sd2->d2_valbrut
         vtotal+=sd2->d2_valbrut
         nLin := nLin + 1
         dbskip()
      enddo
      dbselectarea("TW1")
      dbSkip()
   EndDo
   @nlin,060 psay vtotal picture "@E 999,999,999.99"
   Cabec(Titulo+"- Resumo por CFOP",Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
   FOR NELEM:=1 TO LEN(ACFOPS)
      @NLIN,10 PSAY ACFOPS[NELEM][1]
      @NLIN,20 PSAY ACFOPS[NELEM][2] PICTURE "@e 999,999,999.99"
      NLIN+=1
   NEXT
   Cabec(Titulo+"- Resumo por Cidade de Origem",Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
   ttger:=0
   FOR NELEM:=1 TO LEN(Amunic)
      @NLIN,10 PSAY Amunic[NELEM][1]
      @NLIN,40 PSAY Amunic[NELEM][2] PICTURE "@e 999,999,999.99"
      ttger+=Amunic[NELEM][2]
      NLIN+=1
   NEXT
   @NLIN,40 PSAY ttger PICTURE "@e 999,999,999.99"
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
//*******************************************************************
User Function NTSEMCTR
   //=====================================================//
   //NOMEAR: GILCN.PRW
   //NOMEFU: NTSEMCTR
   //INICIO: 08/10/2015
   //APL001: Relata Notas que ainda não tem CTRC associado - Sol: Elton
   //CHM001: Menu Principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "NOTAS SEM CONHECIMENTO"
   Local cPict          := ""
   Local titulo        := "NOTAS SEM CONHECIMENTO"
   Local nLin          := 80
   Local Cabec1        := " OPE  NOTAFIS    SER  DATA      CLI/FOR                                 TRANSP                                  CTRC        SER"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "RL_CT_RS"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "NOTASEMCTR"
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel      := "NOTASEMCTR"
   Private cString   := ""
   Private aPerg     :={}
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Do Dia .....?" , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","","","",0 })
   aAdd( aPerg , { "02", "Ate o Dia...?" , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","","","",0 })
   aAdd( aPerg , { "03", "Ordem.......?" , "mv_ch3", "N",  1 , 0 ,"MV_PAR03","C","DATA","CLIFOR","",0 })
   aAdd( aPerg , { "04", "Listar......?" , "mv_ch4", "N",  1 , 0 ,"MV_PAR04","C","SEM CTRC","COM CTRC","TODAS",0 })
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
         X1_PRESEL  WITH APERG[nn,12]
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
   RptStatus({|| RNtSemCtr(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RNtSemCtr(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   cquery:="SELECT 'ENT' AS OPERACAO, F1_DOC AS NOTA, F1_SERIE AS SERIE , F1_DTDIGIT AS EMISSAO, F1_FORNECE AS CLIFOR, CF.A2_NOME AS NOMCLIFOR, "
   cquery+=" F8_NFDIFRE AS CTRC, F8_SEDIFRE AS SERCTR, F8_TRANSP AS CDTRAN, TR.A2_NOME AS NOMTRAN"
   cquery+=" FROM SF1010 F1"
   cquery+=" INNER JOIN SA2010 CF ON (F1_FORNECE=A2_COD AND CF.D_E_L_E_T_=' ')"
   cquery+=" INNER JOIN SD1010 D1 ON (F1_FILIAL=D1_FILIAL AND F1_DOC=D1_DOC AND F1_SERIE=D1_SERIE AND F1_FORNECE=D1_FORNECE AND D1.D_E_L_E_T_=' ')
   cquery+=" LEFT JOIN SF8010 F8 ON (F1_FILIAL=F8_FILIAL AND F1_DOC=F8_NFORIG AND F1_SERIE=F8_SERORIG AND F1_FORNECE=F8_FORNECE AND F8.D_E_L_E_T_=' ')"
   cquery+=" LEFT JOIN SA2010 TR ON (F8_TRANSP=TR.A2_COD AND TR.D_E_L_E_T_=' ')"
   cquery+=" WHERE F1.D_E_L_E_T_=' '"
   cquery+=" AND F1_TPFRETE='F'"
   cquery+=" AND F1_DTDIGIT>='"+DTOS(MV_PAR01)+"'"
   cquery+=" AND F1_DTDIGIT<='"+DTOS(MV_PAR02)+"'"
   cquery+=" AND F1_FILIAL='"+XFILIAL("SF1")+"'"
   cquery+=" AND D1_COD NOT IN ('1120005','1120007')"
   //
   cquery+=" UNION "
   cquery+="SELECT 'SAI' AS OPERACAO, F2_DOC AS NOTA, F2_SERIE AS SERIE, F2_EMISSAO AS EMISSAO, F2_CLIENTE AS CLIFOR , A1_NOME AS NOMCLIFOR, "
   cquery+=" D1_DOC AS CTRC, D1_SERIE AS SERCTR, F2_TRANSP AS CDTRAN, TR.A4_NOME AS NOMTRAN"
   cquery+=" FROM SF2010 F2"
   cquery+=" INNER JOIN SA1010 A1 ON (F2_CLIENTE=A1_COD AND A1.D_E_L_E_T_=' ')"
   cquery+=" LEFT JOIN SD1010 D1 ON (F2_FILIAL=D1_FILIAL AND F2_DOC=D1_NFORIGI AND F2_SERIE=D1_SERINFV AND D1.D_E_L_E_T_=' ')"
   cquery+=" LEFT JOIN SA4010 TR ON (F2_TRANSP=TR.A4_COD AND TR.D_E_L_E_T_=' ')"
   cquery+=" WHERE F2.D_E_L_E_T_=' '"
   cquery+=" AND F2_TPFRETE='C'"
   cquery+=" AND F2_ESPECIE<>'CTE'"
   cquery+=" AND F2_EMISSAO>='"+DTOS(MV_PAR01)+"'"
   cquery+=" AND F2_EMISSAO<='"+DTOS(MV_PAR02)+"'"
   cquery+=" AND F2_FILIAL='"+XFILIAL("SF2")+"'"
   //
   cquery+=" UNION "
   cquery+="SELECT 'SAI' AS OPERACAO, F2_DOC AS NOTA, F2_SERIE AS SERIE, F2_EMISSAO AS EMISSAO, F2_CLIENTE AS CLIFOR , A2_NOME AS NOMCLIFOR, "
   cquery+=" D1_DOC AS CTRC, D1_SERIE AS SERCTR, F2_TRANSP AS CDTRAN, TR.A4_NOME AS NOMTRAN"
   cquery+=" FROM SF2010 F2"
   cquery+=" INNER JOIN SA2010 A2 ON (F2_CLIENTE=A2_COD AND A2.D_E_L_E_T_=' ')"
   cquery+=" LEFT JOIN SD1010 D1 ON (F2_FILIAL=D1_FILIAL AND F2_DOC=D1_NFORIGI AND F2_SERIE=D1_SERINFV AND D1.D_E_L_E_T_=' ')"
   cquery+=" LEFT JOIN SA4010 TR ON (F2_TRANSP=TR.A4_COD AND TR.D_E_L_E_T_=' ')"
   cquery+=" WHERE F2.D_E_L_E_T_=' '"
   cquery+=" AND F2_TPFRETE='C'"
   cquery+=" AND F2_ESPECIE<>'CTE'"
   cquery+=" AND F2_EMISSAO>='"+DTOS(MV_PAR01)+"'"
   cquery+=" AND F2_EMISSAO<='"+DTOS(MV_PAR02)+"'"
   cquery+=" AND F2_FILIAL='"+XFILIAL("SF2")+"'"
   //
   IF MV_PAR03=1
      cquery+=" ORDER BY EMISSAO, CLIFOR, NOTA"
   ELSE
      cquery+=" ORDER BY NOMCLIFOR, NOTA"
   ENDIF              
   
   MEMOWRIT('C:\TEMP\RLCT.TXT', CQUERY)
   
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   dbGoTop()
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      IF ((MV_PAR04==1 .AND. EMPTY(tmp->ctrc)) .OR. (MV_PAR04==2 .AND. !EMPTY(tmp->ctrc))) .OR. MV_PAR04==3
         @nlin, 001 psay tmp->operacao
         @nlin, 006 psay tmp->nota
         @nlin, 017 psay tmp->serie
         @nlin, 022 psay stod(tmp->emissao)
         @nlin, 031 psay "|"+tmp->clifor
         @nlin, 040 psay left(tmp->nomclifor,30)
         @nlin, 071 psay "|"+tmp->cdtran
         @nlin, 080 psay left(tmp->nomtran,30)
         @nlin, 111 psay "|"+tmp->ctrc
         @nlin, 124 psay tmp->serctr
         nLin := nLin + 1
      ENDIF
      dbSkip()
   EndDo
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
   dbselectarea("TMP")
   dbclosearea()
Return
//*******************************************************************
