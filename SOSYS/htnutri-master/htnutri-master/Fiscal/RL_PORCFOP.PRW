//{HT} ================================================================================
//{HT} 000009 = User Function PORCFOP
//{HT} 000065 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000220 = Static Function ValidPerg()
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function PORCFOP
   //=====================================================//
   //NOMEAR: COPTES.PRW
   //NOMEFU: PORCFOP
   //INICIO: 06/09/11
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "Notas Fiscais Por CFOP - [Base SF3]"
   Local cPict          := ""
   Local titulo        := "Notas Fiscais Por CFOP - [Base SF3]"
   Local nLin          := 80
   Local Cabec2        := " Dt Entra   Nota Fisc  Ser  Cli/For                             CFOP   Emissao   Vlr.Contabil    Base p/ICMS     ICMS Tribut.    ICMS Isento     ICMS Outros    Observações                                  Ret.Sefaz"
   Local Cabec1        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "G"
   Private nomeprog     := "PORCFOP"
   Private nTipo        := 15
   Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "NFPORCFOP "
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "NFPORCFOP"
   Private cString   := "SF3"
   validperg(cPerg)
   dbSelectArea("SF3")
   dbSetOrder(1)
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
   if mv_par07==2
      Cabec2:=strtran(cabec2,"ICMS","IPI ")
   endif
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   local vtitres:=replicate("=",55)+" Valor Cont.         ICMS Trib"
   cQuery := " SELECT F3_FILIAL, F3_ENTRADA, F3_NFISCAL, F3_SERIE, F3_CLIEFOR, F3_CFO, F3_VALCONT, F3_OBSERV, F3_CODRSEF, F3_EMISSAO,"
   IF mv_par07==1  // icm
      cQuery+=" F3_BASEICM AS F3BASE, F3_VALICM AS F3VAL, F3_ISENICM AS F3ISEN, F3_OUTRICM AS F3OUT"
   else
      cQuery+=" F3_BASEIPI AS F3BASE, F3_VALIPI AS F3VAL, F3_ISENIPI AS F3ISEN, F3_OUTRIPI AS F3OUT"
      vtitres:=strtran(vtitres,"ICMS","IPI ")
   endif
   cQuery += " FROM SF3010 WHERE D_E_L_E_T_=' '"
   cQuery += " AND F3_FILIAL='"+XFILIAL("SF3")+"'"
   cQuery += " AND F3_ENTRADA>='"+DTOS(MV_PAR01)+"' AND F3_ENTRADA<='"+DTOS(MV_PAR02)+"'"
   if !empty(mv_par03)
      cquery +=" AND F3_CFO='"+MV_PAR03+"'"
   endif
   if !empty(mv_par04)
      cquery +=" AND F3_CLIEFOR='"+MV_PAR04+"'"
   endif
   if !empty(mv_par05)
      cquery +=" AND F3_CLIEFOR='"+MV_PAR05+"'"
   endif
   if mv_par06==2
      cquery+=" AND F3_DTCANC=''
   endif
   cQuery += " ORDER BY F3_ENTRADA, F3_NFISCAL"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   CABEC1:=CQUERY
   DBSELECTAREA("TW1")
   DBGOTOP("TW1")
   SetRegua(RecCount())
   VALCONT :=0
   BASEICM :=0
   VALICM :=0
   ISENICM :=0
   OUTRICM :=0
   aitcf:={}
   avalr:={}
   aicms:={}
   VNOTA:=""
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 60
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      @nlin,001 psay dtoc(stod(TW1->F3_ENTRADA))
      @nlin,012 psay TW1->F3_NFISCAL
      @nlin,023 psay TW1->F3_SERIE
      @nlin,028 psay TW1->F3_CLIEFOR
      IF TW1->F3_CFO>'5000'
         DBSELECTAREA("SA1")
         DBSETORDER(1)
         DBSEEK("  "+TW1->F3_CLIEFOR)
         @nlin,035 psay LEFT(SA1->A1_NOME ,28)
      ELSE
         DBSELECTAREA("SA2")
         DBSETORDER(1)
         DBSEEK("  "+TW1->F3_CLIEFOR)
         @nlin,035 psay LEFT(SA2->A2_NOME ,28)
      ENDIF
      @nlin,065 psay TW1->F3_CFO
      @nlin,071 psay dtoc(stod(TW1->F3_EMISSAO ))
      @nlin,079 psay TW1->F3_VALCONT  picture "@E 999,999,999.99"
      @nlin,095 psay TW1->F3BASE   picture "@E 999,999,999.99"
      @nlin,110 psay TW1->F3VAL    picture "@E 999,999,999.99"
      @nlin,126 psay TW1->F3ISEN   picture "@E 999,999,999.99"
      @nlin,141 psay TW1->F3OUT    picture "@E 999,999,999.99"
      @nlin,160 psay tw1->f3_observ
      @NLIN,205 psay tw1->f3_codrsef
      VALCONT += TW1->F3_VALCONT
      BASEICM += TW1->F3BASE
      VALICM += TW1->F3VAL
      ISENICM += TW1->F3ISEN
      OUTRICM += TW1->F3OUT
      nLin := nLin + 1
      if TW1->F3VAL+TW1->F3ISEN+TW1->F3OUT>0 .AND. VNOTA==""
         VNOTA:=TW1->F3_NFISCAL+TW1->F3_SERIE+TW1->F3_CLIEFOR
         dbselectarea("SD1")
         dbsetorder(1)
         dbseek(tw1->f3_filial+tw1->f3_nfiscal+tw1->f3_serie+tw1->f3_cliefor)
         do while !eof() .and. tw1->f3_filial+tw1->f3_nfiscal+tw1->f3_serie+tw1->f3_cliefor==sd1->d1_filial+sd1->d1_doc+sd1->d1_serie+sd1->d1_fornece
            if tw1->f3_cfo==sd1->d1_cf
               oo:=ascan(aitcf,sd1->d1_cod+sd1->d1_cf)
               if oo==0
                  aadd(aitcf,sd1->d1_cod+sd1->d1_cf)
                  aadd(avalr,0)
                  aadd(aicms,0)
                  loop
               endif
               avalr[oo]:=avalr[oo]+(sd1->d1_total-sd1->d1_valdesc+sd1->d1_valipi)
               aicms[oo]:=aicms[oo]+sd1->d1_valicm
            endif
            dbskip()
         enddo
      endif
      dbselectarea("TW1")
      dbSkip()
      IF VNOTA<>TW1->F3_NFISCAL+TW1->F3_SERIE+TW1->F3_CLIEFOR
         VNOTA:=""
      ENDIF
   EndDo
   @nlin,079 psay VALCONT picture "@E 999,999,999.99"
   @nlin,095 psay BASEICM picture "@E 999,999,999.99"
   @nlin,110 psay VALICM  picture "@E 999,999,999.99"
   @nlin,126 psay ISENICM picture "@E 999,999,999.99"
   @nlin,141 psay OUTRICM picture "@E 999,999,999.99"
   @nlin,160 psay tw1->f3_observ
   if nlin>50
      nlin:=80
   else
      nlin:=nlin+3
      @nlin,010 psay "Totais por CFOP x Produto"
      nlin:=nlin+1
      @nlin,010 psay vtitres
      nlin:=nlin+1
   endif
   vtotalv:=0
   vtotali:=0
   for i:=1 to len(avalr)
      vtotalv:=vtotalv+avalr[i]
      vtotali:=vtotali+aicms[i]
   next
   aadd(aitcf,"TOTAL DA CFOP       ")
   aadd(avalr,vtotalv)
   aadd(aicms,vtotali)
   for i:=1 to len(avalr)
      If nLin > 60
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
         @nlin,010 psay "Totais por CFOP x Produto"
         nlin:=nlin+1
         @nlin,010 psay vtitres
         nlin:=nlin+1
      Endif
      @nlin,010 psay right(aitcf[i],5)
      @nlin,020 psay left(aitcf[i],7)+"   "+LEFT(posicione("SB1",1,xFilial("SB1")+left(aitcf[i],7),"B1_ESPECIF"),30)+"   "+TRANSFORM(avalr[i],"@E 999,999,999.99")+"     "+;
      TRANSFORM(aicms[i],"@E 999,999,999.99")
      nlin:=nlin+1
   next
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   dbselectarea("TW1")
   DBCLOSEAREA()
   MS_FLUSH()
Return
//**************************************************************************************************
Static Function ValidPerg()
   Local nn
   Local aPerg :={}
   //..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Validaçao
   aAdd( aPerg , { "01", "Emissao/Entrada De?"  , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,"", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "02", "Ate...............?" , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,"", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "03", "CFOP.............?" , "mv_ch3", "C",  5 , 0 ,"MV_PAR03","G" ,"", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "04", "Cliente..........?" , "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G" ,"SA1", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "05", "Fornecedor.......?" , "mv_ch5", "C",  6 , 0 ,"MV_PAR05","G" ,"SA2", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "06", "Mostra Canceladas?" , "mv_ch6", "N",  1 , 0 ,"MV_PAR06","C" ,""   , "Sim"  ,"Não" ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "07", "ICM/IPI..........?" , "mv_ch7", "N",  1 , 0 ,"MV_PAR07","C" ,""   , "ICMS"  ,"IPI" ,"            " ,""           ," ", " " ,""   ,""   })
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
         X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
         X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
         X1_Def05   With aPerg[nn,14]
         MsUnlock()
      End
   Next
Return
//**************************************************************************************************
