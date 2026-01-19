//{HT} ================================================================================
//{HT} 000015 = User function impost
//{HT} 000087 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000156 = User Function DIPJ11
//{HT} 000230 = Static Function DIPJ11R(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000314 = user function debcre
//{HT} 000388 = Static Function debcrer(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000503 = USER FUNCTION DIRF_FRT
//{HT} 000608 = Static Function RunDirfFrt(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000779 = USER FUNCTION DIRF_ODO
//{HT} 000891 = User Function CTBVSFIN
//{HT} 000966 = Static Function RCTBFIN(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
User function impost
   //=====================================================//
   //NOMEAR: CTMP.PRW
   //NOMEFU: IMPOST
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "Impostos em F1 e F2"
   Local cPict          := ""
   Local titulo        := "Impostos em F1 e F2"
   Local nLin          := 80
   Local Cabec1        := "          Data           Pis            Pis Acum.      Cofins         Cofins Ac.     ICMS           Icms Acum"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "IMPOST"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "IMPOST    "
   Private cbtxt      := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "IMPOST"
   Private cString   := ""
   Private aPerg   :={}
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Origem......?" , "mv_ch1", "N",  1 , 0 ,"MV_PAR01","C","SF1","SF2","",1 })
   aAdd( aPerg , { "02", "Do Dia .....?" , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","","","",0 })
   aAdd( aPerg , { "03", "Ate o Dia...?" , "mv_ch3", "D",  8 , 0 ,"MV_PAR03","G","","","",0 })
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
   titulo:="Impostos por dia - NF de "+If(Mv_par01=1,"Entrada","Saida")+" de "+dtoc(mv_par02)+" ate "+dtoc(mv_par03)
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
   //NOMEAR: CTMP.PRW
   //NOMEFU: RUNREPORT(CABE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOrdem
   IF MV_PAR01=1
      cQuery:="SELECT F1_DTDIGIT AS DATANF, SUM(F1_VALIMP5) AS COFINS, SUM(F1_VALIMP6) AS PIS, SUM(F1_VALICM) AS ICMS"
      cQuery+=" FROM SF1010"
      cQuery+=" WHERE D_E_L_E_T_=' '"
      cQuery+=" AND F1_FILIAL='"+xFilial("SF1")+"'"
      cQuery+=" AND F1_DTDIGIT>='"+DTOS(MV_PAR02)+"'"
      cQuery+=" AND F1_DTDIGIT<='"+DTOS(MV_PAR03)+"'"
      cQuery+=" GROUP BY F1_DTDIGIT ORDER BY F1_DTDIGIT"
   ELSE
      cQuery:="SELECT F2_EMISSAO AS DATANF, SUM(F2_VALIMP5) AS COFINS, SUM(F2_VALIMP6) AS PIS, SUM(F2_VALICM) AS ICMS"
      cQuery+=" FROM SF2010"
      cQuery+=" WHERE D_E_L_E_T_=' '"
      cQuery+=" AND F2_FILIAL='"+xFilial("SF2")+"'"
      cQuery+=" AND F2_EMISSAO>='"+DTOS(MV_PAR02)+"'"
      cQuery+=" AND F2_EMISSAO<='"+DTOS(MV_PAR03)+"'"
      cQuery+=" GROUP BY F2_EMISSAO ORDER BY F2_EMISSAO"
   ENDIF
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   SetRegua(RecCount())
   dbGoTop()
   tpis:=0
   tcof:=0
   ticm:=0
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      tpis:=TPIS+tmp->pis
      tcof:=TCOF+tmp->cofins
      ticm:=TICM+tmp->icms
      @nlin,010 psay stod(tmp->datanf)
      @nlin,025 psay tmp->pis  picture "@E 999,999.99"
      @nlin,040 psay tpis      picture "@E 999,999.99"
      @nlin,055 psay tmp->cofins picture "@E 999,999.99"
      @nlin,070 psay tcof      picture "@E 999,999.99"
      @nlin,085 psay tmp->icms picture "@E 999,999.99"
      @nlin,100 psay ticm      picture "@E 999,999.99"
      nLin := nLin + 1
      dbSkip()
   EndDo
   dbselectarea("TMP")
   dbclosearea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//------------------------------------------------------------------
User Function DIPJ11
   //=====================================================//
   //NOMEAR: CTMP.PRW
   //NOMEFU: DIPJ11
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1      := "Inclui no relatorio vendas feitas com TES cujo"
   Local cDesc2      := "CSTPIS e CSTcof SEJA 09 agrupadas por NCM"
   Local cDesc3      := "Vendas Empresas Exportadoras"
   Local cPict       := ""
   Local titulo    := "Vendas Empresas Exportadoras"
   Local nLin        := 80
   Local Cabec1      := ""
   Local Cabec2      := "Empresa    NCM                Valor"
   Local imprime     := .T.
   Local aOrd      := {}
   Private lEnd      := .F.
   Private lAbortPrint:= .F.
   Private CbTxt   := ""
   Private limite    := 80
   Private tamanho   := "P"
   Private nomeprog  := "DIPJ11"
   Private nTipo     := 18
   Private aReturn   := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey  := 0
   Private cPerg     := "DIPJ11    "
   Private APerg     := {}
   Private cbtxt     := Space(10)
   Private cbcont    := 00
   Private CONTFL    := 01
   Private m_pag     := 01
   Private wnrel     := "DIPJ11"
   Private cString  := ""
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg)
      //..             Ordem Pergunt            Variavl  Tipo  Tam  Dec   Var01        GSC
      aAdd( aPerg , { "01"  ,"Emitidas   De..?" , "mv_ch1", "D"   ,6   ,0   ,"MV_PAR01" ,"G"})
      aAdd( aPerg , { "02"  ,"           Ate.?" , "mv_ch2", "D"   ,6   ,0   ,"MV_PAR02" ,"G"})
      For nn := 1 to Len( aPerg )
         RecLock("SX1",.t.)
         Replace  X1_GRUPO   With cPerg   , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02] , X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04] , X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06] , X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08]
         MsUnlock()
      Next
   endif
   pergunte(cPerg,.t.,titulo)
   //cabec1:="De "+dtoc(mv_par01)+" Ate "+dtoc(mv_par02)+" = Critério : Campos TES F4_CSTPIS e F4_CSTCOF = '09' "
   cabec1:="De "+dtoc(mv_par01)+" Ate "+dtoc(mv_par02)
   if SM0->M0_CODFIL=='01'
      cabec1+="= D2_TES IN ('550','561','568','573','597','613','938','962','968')"
   elseif SM0->M0_CODFIL=='41'
      cabec1+="= D2_TES IN ('533','545','547','550')"
   endif
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| DIPJ11R(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function DIPJ11R(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: CTMP.PRW
   //NOMEFU: DIPJ11R(CABEC1
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOrdem
   cQuery:="SELECT D2_FILIAL, A1_CGC, B1_POSIPI, SUM(D2_TOTAL) AS VALOR"
   cQuery+=" FROM SD2010 D2, SB1010 B1, SA1010 A1"
   cQuery+=" WHERE D2.D_E_L_E_T_=' '"
   // cQuery+=" AND D2_FILIAL+D2_TES IN (SELECT F4_FILIAL+F4_CODIGO AS TES FROM SF4010 WHERE D_E_L_E_T_=' ' AND F4_CSTPIS='09' AND F4_CSTCOF='09')"
   // claudio pediu que relatasse apenas as tes abaixo em 20/06/12 - machado
   if SM0->M0_CODFIL=='01'
      cQuery+=" AND D2_TES IN ('550','561','568','573','597','613','938','962','968')"
   elseif SM0->M0_CODFIL=='41'
      cQuery+=" AND D2_TES IN ('533','545','547','550')"
   endif
   cQuery+=" AND D2_FILIAL='"+XFILIAL("SD2")+"'"
   cQuery+=" AND D2_EMISSAO>='"+dtos(mv_par01)+"'"
   cQuery+=" AND D2_EMISSAO<='"+dtos(mv_par02)+"'"
   cQuery+=" AND B1_COD=D2_COD AND B1_FILIAL='"+xFilial("SB1")+"'"
   cQuery+=" AND A1_COD=D2_CLIENTE"
   cQuery+=" GROUP BY D2_FILIAL, A1_CGC, B1_POSIPI"
   cQuery+=" ORDER BY D2_FILIAL, A1_CGC, B1_POSIPI"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SD2QRY",.T.,.T.)
   dbgotop()
   SetRegua(RecCount())
   vcgc  :=""
   vtotcgc :=0
   vtotger :=0
   While !EOF()
      dbselectarea("SA1")
      dbsetorder(3)
      dbseek(xFilial("SA1")+SD2QRY->a1_cgc)
      dbselectarea("SD2QRY")
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
         @nlin,00 psay SD2QRY->a1_cgc+" - "+sa1->a1_nome
         vcgc:=SD2QRY->a1_cgc
         nlin+=1
      Endif
      if vcgc<>SD2QRY->a1_cgc
         vcgc:=SD2QRY->a1_cgc
         if vtotcgc==0
            NLIN+=1
            @nlin,00 psay SD2QRY->a1_cgc+" - "+sa1->a1_nome
            nlin+=1
         endif
      endif
      do while !eof() .and. vcgc==SD2QRY->a1_cgc .and. nlin<=55
         @nlin,10 psay "N.C.M.: "+SD2QRY->b1_posipi
         @nlin,30 psay SD2QRY->valor picture"@E 999,999,999.99"
         vtotcgc+=SD2QRY->valor
         vtotger+=SD2QRY->valor
         nLin := nLin + 1
         dbSkip()
      EndDo
      if vcgc<>SD2QRY->a1_cgc
         @nlin,30 psay vtotcgc picture"@E 999,999,999.99"
         vtotcgc:=0
         nlin+=1
      endif
   enddo
   nlin+=1
   @nlin,10 psay "TOTAL GERAL.: "
   @nlin,30 psay vtotger picture"@E 999,999,999.99"
   dbSELECTAREA("SD2QRY")
   dbclosearea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//======================================================================
user function debcre
   //=====================================================//
   //NOMEAR: CTMP.PRW
   //NOMEFU: DEBCRE
   //INICIO: 16/08/11
   //APL001: compara valores a debito e a credito numa eterminada conta listando inconsistências.
   //CHM001: menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "Inconsistências Entre Débito e Credito"
   Local cPict          := ""
   Local titulo        := "Inconsistências Entre Débito e Credito"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := space(30)+"Data       Historico                                    Debitado           Creditado          Historico                                  Data"
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 220
   Private tamanho      := "G"
   Private nomeprog     := "CTMP"
   Private nTipo        := 15
   Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "DEBCREDCTB"
   Private cString   := ""
   Private aPerg   := {}
   Private cPerg   := "DEBCREDCTB"
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg)
      aAdd( aPerg , { "01"  ,"Conta Contab : " , "mv_ch1", "C"   ,20   ,0   ,"MV_PAR01" ,"G","CT1","","","naovazio"})
      aAdd( aPerg , { "02"  ,"Data De      : " , "mv_ch2", "D"   ,08   ,0   ,"MV_PAR02" ,"G","","","","naovazio"})
      aAdd( aPerg , { "03"  ,"     Ate     : " , "mv_ch3", "D"   ,08   ,0   ,"MV_PAR03" ,"G","","","","naovazio"})
      aAdd( aPerg , { "04"  ,"Tipo Relatori: " , "mv_ch4", "C"   ,01   ,0   ,"MV_PAR04" ,"C","","ENCADEADO","CORRIDO",""})
      aAdd( aPerg , { "05"  ,"No Historico : " , "mv_ch5", "C"   ,10   ,0   ,"MV_PAR05" ,"G","","","",""})
      For nn := 1 to Len( aPerg )
         RecLock("SX1",.t.)
         Replace  X1_GRUPO   With cPerg   , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02] , X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04] , X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06] , X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08] , X1_F3    with aPerg[nn,09],;
         X1_DEF01 with aPerg[nn,10]   , X1_DEF02 with aPerg[nn,11], ;
         X1_VALID with aPerg[nn,12]   , X1_PRESEL with 1
         MsUnlock()
      Next
   endif
   pergunte(cPerg,.t.,titulo)
   DBSELECTAREA("CT1")
   DBSEEK(XFILIAL("CT1")+MV_PAR01)
   cabec1:="De "+dtoc(mv_par02)+" Ate "+dtoc(mv_par03)+" = Conta : "+ct1->ct1_conta+"-"+ct1->ct1_desc01+" = "+if(mv_par04==1,"ENCADEADO","CORRIDO")
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| debcrer(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function debcrer(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: CTMP.PRW   .
   //NOMEFU: DEBCRER
   //INICIO: 18/05/11
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nOrdem
   cQuery:="SELECT CT2_HIST, CT2_DATA, CT2_VALOR AS VALOR"
   cQuery+=" FROM CT2010"
   cQuery+=" WHERE D_E_L_E_T_=' '"
   cQuery+=" AND CT2_FILIAL='"+XFILIAL("CT2")+"'"
   cQuery+=" AND CT2_DEBITO='"+MV_PAR01+"'"
   cQuery+=" AND CT2_DATA>='"+dtos(mv_par02)+"'"
   cQuery+=" AND CT2_DATA<='"+dtos(mv_par03)+"'"
   if !empty(mv_par05)
      cQuery+=" AND CT2_HIST LIKE '%"+ALLTRIM(MV_PAR05)+"%'"
   endif
   cQuery+=" ORDER BY CT2_VALOR"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TDEB",.T.,.T.)
   dbselectarea("TDEB")
   dbgotop()
   cQuery:="SELECT CT2_HIST, CT2_DATA, CT2_VALOR AS VALOR"
   cQuery+=" FROM CT2010"
   cQuery+=" WHERE D_E_L_E_T_=' '"
   cQuery+=" AND CT2_FILIAL='"+XFILIAL("CT2")+"'"
   cQuery+=" AND CT2_CREDIT='"+MV_PAR01+"'"
   cQuery+=" AND CT2_DATA>='"+dtos(mv_par02)+"'"
   cQuery+=" AND CT2_DATA<='"+dtos(mv_par03)+"'"
   if !empty(mv_par05)
      cQuery+=" AND CT2_HIST LIKE '%"+ALLTRIM(MV_PAR05)+"%'"
   endif
   cQuery+=" ORDER BY CT2_VALOR"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCRE",.T.,.T.)
   dbselectarea("TCRE")
   dbgotop()
   //          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
   //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   //                              Data       Historico                                    Debitado           Creditado          Historico                                  Data
   //                              88/88/88   1234567890123456789012345678901234567890     999,999,999.99     999,999,999.99     1234567890123456789012345678901234567890   88/88/88
   limpdeb:=.f.
   limpcre:=.f.
   acumdeb:=0
   acumcre:=0
   lsaicre:=0
   lsaideb:=0
   do While lsaicre+lsaideb<2
      If nLin > 60
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nlin:=9
      Endif
      dbselectarea("TDEB")
      if !eof()
         if (mv_par04==1 .and. TDEB->VALOR<=TCRE->VALOR) .or. mv_par04==2 .OR. lsaicre==1
            @nlin,030 psay stod(TDEB->ct2_data)
            @nlin,041 psay TDEB->ct2_hist
            @nlin,086 psay TDEB->valor picture "@E 999,999,999.99"
            limpdeb:=.t.
            acumdeb+=tdeb->valor
         endif
      else
         limpdeb:=.t.
      endif
      dbselectarea("TCRE")
      IF !EOF()
         if (mv_par04==1  .AND. TCRE->VALOR<=TDEB->VALOR) .or. mv_par04==2 .or. lsaideb==1
            @nlin,105 psay TCRE->valor picture "@E 999,999,999.99"
            @nlin,124 psay TCRE->ct2_hist
            @nlin,167 psay stod(TCRE->ct2_data)
            limpcre:=.t.
            acumcre+=tcre->valor
         endif
      else
         limpcre:=.t.
      ENDIF
      nlin+=1
      if limpcre
         limpcre:=.f.
         dbselectarea("TCRE")
         dbskip()
         if eof()
            lsaicre:=1
         endif
      endif
      if limpdeb
         limpdeb:=.f.
         dbselectarea("TDEB")
         dbskip()
         if eof()
            lsaideb:=1
         endif
      endif
   enddo
   @nlin,041 psay "TOTAIS====>"
   @nlin,086 psay acumdeb picture "@E 999,999,999.99"
   @nlin,105 psay acumcre picture "@E 999,999,999.99"
   dbselectarea("TDEB")
   dbclosearea()
   dbselectarea("TCRE")
   dbclosearea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//======================================================================
USER FUNCTION DIRF_FRT
   //=====================================================//
   //NOMEAR: RL_CONTAB1.PRW
   //NOMEFU: DIRF_FRT
   //INICIO: 25/02/13
   //APL001: relaciona recibos de frete acumulado por fornecedor/mes para DIRF
   //CHM001: menu principal (CTB)
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Relaciona recibos de frete acumulado por fornecedor/mes para DIRF"
   Local cDesc2         := "F1_SERIE=RF, A2_TIPO=F - Baseado na SF1 e SE2"
   Local cDesc3         := "Fretes Pessoa Fisica Para DIRF"
   Local cPict          := ""
   Local titulo        := "Fretes Pessoa Fisica Para DIRF"
   Local nLin          := 80
   Local Cabec1        := space(5)+"Ano   Mes  Fornecedor"+space(40)+"Cpf           Documento"+space(15)+"      Valor Serv    Base 10%      Base 90%      Base INSS     INSS          SEST          IRRF"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 220
   Private tamanho      := "G"
   Private nomeprog     := "DIRF_FRT"
   Private nTipo        := 15
   Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := PADR("DIRF_FRT",10)
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "DIRF_FRT"
   Private cString   := ""
   Private aPerg   :={}
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Do Dia .....?"   , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","","","",0,"" })
   aAdd( aPerg , { "02", "Ate o Dia...?"   , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","","","",0,"" })
   aAdd( aPerg , { "03", "Do Fornecedor"   , "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G","","","",0,"SA2" })
   aAdd( aPerg , { "04", "Ate Fornec..?"   , "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G","","","",0,"SA2" })
   aAdd( aPerg , { "05", "Analitico...?"   , "mv_ch5", "N",  1 , 0 ,"MV_PAR05","C","S","N","",1,"" })
   aAdd( aPerg , { "06", "Vlr.Dependente?"  , "mv_ch6", "N", 10 , 2 ,"MV_PAR06","G","","","",0,"" })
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
         X1_PRESEL  WITH APERG[nn,12], X1_F3 WITH APERG[NN,13]
         MsUnlock()
      End
   Next
   pergunte(cPerg,.F.)
   if mv_par05==1
      titulo:=titulo+"- ANALITICO"
   ELSE
      titulo:=titulo+"- SINTETICO"
   ENDIF
   cQuery:="SELECT DATEPART(YY, F1_EMISSAO) AS ANO, "
   cQuery+=" DATEPART(MM, F1_EMISSAO) AS MES, "
   cQuery+=" F1_FORNECE, A2_NOME, A2_CGC, A2_CODINSS, A2_NUMDEP, F1_DOC, F1_VALMERC, "
   cQuery+=" F1_BASEINS, F1_EMISSAO, E2_INSS, E2_SEST, (E2_INSS+E2_SEST) AS SOMAIN, "
   cQuery+=" E2_IRRF"
   cQuery+=" FROM SF1010 F1, SE2010 E2, SA2010 A2"
   cQuery+=" WHERE F1.D_E_L_E_T_=' '"
   cQuery+=" AND A2.D_E_L_E_T_=' '"
   cQuery+=" AND E2.D_E_L_E_T_=' '"
   cQuery+=" AND F1_EMISSAO>='"+DTOS(MV_PAR01)+"'"
   cQuery+=" AND F1_EMISSAO<='"+DTOS(MV_PAR02)+"'"
   cQuery+=" AND F1_SERIE='RF'"
   cQuery+=" AND F1_FILIAL='" +XFILIAL("SF1")+"'"
   cQuery+=" AND F1_FORNECE>='"+MV_PAR03+"'"
   cQuery+=" AND F1_FORNECE<='"+MV_PAR04+"'"
   cQuery+=" AND F1_FORNECE=A2_COD"
   cQuery+=" AND (F1_FORNECE=E2_FORNECE"
   cQuery+=" AND F1_DOC=E2_NUM"
   cQuery+=" AND F1_SERIE=E2_PREFIXO"
   cQuery+=" AND F1_FILIAL=E2_FILIAL)"
   cQuery+=" AND A2_TIPO='F'"
   cQuery+=" ORDER BY A2_NOME, DATEPART(YY, F1_EMISSAO), DATEPART(MM, F1_EMISSAO), F1_DOC"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TDRF",.T.,.T.)
   dbselectarea("TDRF")
   dbgotop()
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunDirfFrt(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunDirfFrt(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   dbselectarea("TDRF")
   dbgotop()
   acufor:=0
   acuano:=0
   acumes:=0
   vmes:=""
   vano:=""
   vfor:=""
   // aculmuladores do fornecedor no mês
   vmserv:=0
   vm10 :=0
   vm90 :=0
   vmbins:=0
   vminss:=0
   vmsest:=0
   vmirrf:=0
   // acumuladores do fornecedor geral
   vfserv:=0
   vf10 :=0
   vf90 :=0
   vfbins:=0
   vfinss:=0
   vfsest:=0
   vfirrf:=0
   // acumuladores totais
   vgserv:=0
   vg10 :=0
   vg90 :=0
   vgbins:=0
   vginss:=0
   vgsest:=0
   vgirrf:=0
   vfor:=tdrf->a2_nome
   vmes:=str(tdrf->mes,2,0)
   vpdep:=alltrim(transform(mv_par06,'@E 999,999.99'))
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin,005 psay tdrf->ano
      @nlin,011 psay tdrf->mes
      @nlin,016 psay tdrf->f1_fornece+"-"
      @nlin,023 psay left(tdrf->a2_nome,40)
      @nlin,066 psay a2_cgc
      @nlin,080 psay padl(tdrf->a2_numdep,2,"0")+" Dep x"+vpdep+"= R$ "+transform(tdrf->a2_numdep*mv_par06,"@E 999,999.99")
      if mv_par05==1
         nlin+=1
      endif
      do while !eof() .and. (vfor+vmes==tdrf->a2_nome+str(tdrf->mes,2,0))
         If nLin > 58
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
            @nlin,005 psay tdrf->ano
            @nlin,011 psay tdrf->mes
            @nlin,016 psay tdrf->f1_fornece+"-"
            @nlin,023 psay left(tdrf->a2_nome,40)
            @nlin,066 psay a2_cgc
            @nlin,080 psay padl(tdrf->a2_numdep,2,"0")+" Dep x"+vpdep+"= R$ "+transform(tdrf->a2_numdep*mv_par06,"@E 999,999.99")
            if mv_par05==1
               nlin+=1
            endif
         Endif
         v10:=0
         v90:=0
         if mv_par05==1
            @nlin,080 psay tdrf->f1_doc
            @nlin,107 psay tdrf->f1_valmerc picture "@E 9,999,999.99"
            @nlin,121 psay v10:=(tdrf->f1_valmerc*0.1) picture "@E 9,999,999.99"
            @nlin,135 psay v90:=tdrf->f1_valmerc-v10   picture "@E 9,999,999.99"
            @nlin,149 psay tdrf->f1_baseins picture "@E 9,999,999.99"
            @nlin,163 psay tdrf->e2_inss    picture "@E 9,999,999.99"
            @nlin,177 psay tdrf->e2_sest    picture "@E 9,999,999.99"
            //@nlin,177 psay tdrf->somain     picture "@E 9,999,999.99"
            @nlin,191 psay tdrf->e2_irrf    picture "@E 9,999,999.99"
            nLin := nLin + 1
         endif
         vmserv+=tdrf->f1_valmerc
         vm10  +=v10
         vm90  +=v90
         vmbins+=tdrf->f1_baseins
         vminss+=tdrf->e2_inss
         vmsest+=tdrf->e2_sest
         vmirrf+=tdrf->e2_irrf
         vfserv+=tdrf->f1_valmerc
         vf10  +=v10
         vf90  +=v90
         vfbins+=tdrf->f1_baseins
         vfinss+=tdrf->e2_inss
         vfsest+=tdrf->e2_sest
         vfirrf+=tdrf->e2_irrf
         vgserv+=tdrf->f1_valmerc
         vg10  +=v10
         vg90  +=v90
         vgbins+=tdrf->f1_baseins
         vginss+=tdrf->e2_inss
         vgsest+=tdrf->e2_sest
         vgirrf+=tdrf->e2_irrf
         dbskip()
      enddo
      vmes:=str(tdrf->mes,2,0)
      if mv_par05==2
         nlin+=1
      endif
      @nlin,080 psay "TOTAL no Mes:"
      @nlin,107 psay vmserv picture "@E 9,999,999.99"
      @nlin,121 psay vm10   picture "@E 9,999,999.99"
      @nlin,135 psay vm90   picture "@E 9,999,999.99"
      @nlin,149 psay vmbins picture "@E 9,999,999.99"
      @nlin,163 psay vminss picture "@E 9,999,999.99"
      @nlin,177 psay vmsest picture "@E 9,999,999.99"
      @nlin,191 psay vmirrf picture "@E 9,999,999.99"
      vmserv:=0
      vm10 :=0
      vm90 :=0
      vmbins:=0
      vminss:=0
      vmsest:=0
      vmirrf:=0
      nlin+=1
      if vfor<>tdrf->a2_nome
         // mostra acum geral do fornecedor
         vfor:=tdrf->a2_nome
         @nlin,080 psay "TOTAL Forneced:"
         @nlin,107 psay vfserv picture "@E 9,999,999.99"
         @nlin,121 psay vf10   picture "@E 9,999,999.99"
         @nlin,135 psay vf90   picture "@E 9,999,999.99"
         @nlin,149 psay vfbins picture "@E 9,999,999.99"
         @nlin,163 psay vfinss picture "@E 9,999,999.99"
         @nlin,177 psay vfsest picture "@E 9,999,999.99"
         @nlin,191 psay vfirrf picture "@E 9,999,999.99"
         vfserv:=0
         vf10 :=0
         vf90 :=0
         vfbins:=0
         vfinss:=0
         vfsest:=0
         vfirrf:=0
         nlin+=2
      endif
      //        0         0       0           0        0         0       0         0         0         1         1         1         1         1         1         1         1         1         1         2         2         2
      //          1         2         3         4         5         6         7         8         9       0         1         2         3         4         5         6         7         8         9         0         1         2
      //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
      //     Ano   Mes  Fornecedor                                        Cpf           Documento                  Valor Serv    Base 10%      Base 90%      Base INSS     INSS          SEST          IRRF
      //     1234  12   123456-1234567890123456789012345678901234567890   12345678901   123456789                  9.999,999.99  9.999.999.99  9.999.999.99  9.999,999.99  9.999,999.99  9.999,999.99  9.999,999.99
   EndDo
   @nlin,080 psay "TOTAL GERAL:"
   @nlin,107 psay vgserv picture "@E 9,999,999.99"
   @nlin,121 psay vg10   picture "@E 9,999,999.99"
   @nlin,135 psay vg90   picture "@E 9,999,999.99"
   @nlin,149 psay vgbins picture "@E 9,999,999.99"
   @nlin,163 psay vginss picture "@E 9,999,999.99"
   @nlin,177 psay vgsest picture "@E 9,999,999.99"
   @nlin,191 psay vgirrf picture "@E 9,999,999.99"
   dbselectarea("TDRF")
   dbclosearea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//======================================================================
USER FUNCTION DIRF_ODO
   //=====================================================//
   //NOMEAR: RL_CONTAB1.PRW
   //NOMEFU: DIRF_ODO
   //INICIO: 23/02/15
   //APL001: Monta bloco INF da Dirf
   //CHM001: menu principal (CTB)
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private cPerg        := PADR("DIRF_ODO",10)
   Private aPerg   :={}
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Do Dia .....?"   , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","","","",0,"" })
   aAdd( aPerg , { "02", "Ate o Dia...?"   , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","","","",0,"" })
   aAdd( aPerg , { "03", "Do Fornecedor"   , "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G","","","",0,"SA2" })
   aAdd( aPerg , { "04", "Da Verba..?"   , "mv_ch4", "C",  3 , 0 ,"MV_PAR04","G","","","",0,"SRV" })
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
         X1_PRESEL  WITH APERG[nn,12], X1_F3 WITH APERG[NN,13]
         MsUnlock()
      End
   Next
   pergunte(cPerg,.T.,"Exporta Bloco INF da DIRF")
   cQuery:="SELECT SUM(RHS_VLRFUN) AS VALOR, RHS_FILIAL, RHS_MAT, RA_CIC, RA_NOME, RB_NOME, RB_CIC, RHM_NOME, RHM_CPF"
   cQuery+=" FROM RHS010 RHS"
   cQuery+="  INNER JOIN SRA010 RA ON (RHS_FILIAL=RA_FILIAL AND RHS_MAT=RA_MAT AND RA.D_E_L_E_T_=' ') "
   cQuery+="  LEFT JOIN RHM010 RHM ON (RHS_FILIAL=RHM_FILIAL AND RHS_MAT=RHM_MAT AND RHS_CODIGO=RHM_CODIGO AND RHM.D_E_L_E_T_=' ') "
   cQuery+="  LEFT JOIN RHL010 RHL ON (RHS_FILIAL=RHL_FILIAL AND RHS_MAT=RHL_MAT AND RHS_CODIGO=RHL_CODIGO AND RHL.D_E_L_E_T_=' ')"
   cQuery+="  LEFT JOIN SRB010 RB ON (RHL_FILIAL=RB_FILIAL AND RHL_MAT=RB_MAT AND RHL_CODIGO=RB_COD AND RB.D_E_L_E_T_=' ') "
   cQuery+=" WHERE RHS_DATA>='"+dtos(mv_par01)+"' AND RHS_DATA<='"+DTOS(mv_par02)+"'"
   cQuery+=" AND RHS.D_E_L_E_T_=' '"
   cQuery+=" AND RHS_PD='"+mv_par04+"'"
   cQuery+=" AND RHS_VLRFUN>0 AND RHS_DATA<>'20140326'"
   cQuery+=" GROUP BY RHS_FILIAL, RHS_MAT, RA_CIC, RA_NOME, RB_NOME, RB_CIC, RHM_NOME, RHM_CPF"
   cQuery+=" ORDER BY RHS_FILIAL, RA_CIC, RB_CIC, RHM_CPF"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TDRF",.T.,.T.)
   DBSELECTAREA("SA2")
   DBSETORDER(1)
   DBSEEK(xFilial("SA2")+MV_PAR03)
   DBSELECTAREA("SRV")
   DBSETORDER(1)
   DBSEEK(xFilial("SRV")+MV_PAR04)
   dbselectarea("TDRF")
   dbgotop()
   do while !eof()
      cfilial:=tdrf->rhs_filial
      cmat    :=""
      clinha :=""
      carq  :=""
      VTOTAL :=0
      resumo :={}
      do while !eof() .and. cfilial==tdrf->rhs_filial
         cmat:=tdrf->rhs_mat
         aadd(resumo,{TDRF->RA_NOME+" "+tdrf->ra_CIC,0})
         x:=len(resumo)
         clinha:="INF|"+TDRF->RA_CIC+"|"+alltrim(srv->rv_desc)+" "+alltrim(sa2->a2_nome)+" CPF:"+alltrim(sa2->a2_cgc)+" "
         DO WHILE !eof() .and. cmat==tdrf->rhs_mat
            FRACAO:=1
            IF EMPTY(TDRF->RB_NOME) .OR. EMPTY(TDRF->RHM_NOME)
               FRACAO:=1
            ENDIF
            IF !EMPTY(TDRF->RB_NOME) .AND. !EMPTY(TDRF->RHM_NOME)
               FRACAO:=2
            ENDIF
            VALX:=tdrf->valor/FRACAO
            if !empty(tdrf->rb_nome)
               clinha:=clinha+" DEPEND:"+alltrim(tdrf->rb_nome)+" CPF:"+alltrim(tdrf->rb_cic)+" VALOR: "+alltrim(transform(valx,"@E 999,999.99"))
               vtotal:=vtotal+valx
               resumo[x][2]:=resumo[x][2]+valx
            endif
            if !empty(tdrf->rhm_nome)
               clinha:=clinha+" DEPEND:"+alltrim(tdrf->rhm_nome)+" CPF:"+alltrim(tdrf->rhm_cpf)+" VALOR: "+alltrim(transform(valx,"@E 999,999.99"))
               vtotal:=vtotal+valx
               resumo[x][2]:=resumo[x][2]+valx
            endif
            dbskip()
         enddo
         clinha:=clinha+"|"+chr(13)+chr(10)
         carq:=carq+clinha
      enddo
      clinha:=clinha+"TOTAL DESTE ARQUIVO : "+transform(vtotal,"@E 999,999,999.99")+chr(13)+chr(10)
      carq:=carq+clinha
      clinha:="====================================="+chr(13)+chr(10)
      carq:=carq+clinha
      if len(resumo)>1
         asort(resumo,,,{|a,b|a[1]<b[1]})
      endif
      for i:=1 to len(resumo)
         clinha:=resumo[i][1]+" = "+transform(resumo[i][2],"@ 999,999,999.99")+chr(13)+chr(10)
         carq:=carq+clinha
      next
      memowrite("C:\TEMP\INF_"+cfilial+".TXT",CARQ)
   enddo
   dbselectarea("TDRF")
   dbclosearea()
   alert("Os arquivos foram gravados em C:\TEMP\")
Return
//======================================================================
User Function CTBVSFIN
   //=====================================================//
   //NOMEAR: RL_CONTAB1.PRW
   //NOMEFU: CTBVSFIN
   //INICIO: 15/10/2015
   //APL001: Conciliação posição financeiro vs saldo contabil na data. - vitor
   //CHM001: menu principal (CTB)
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "A PAGAR   - Contas : 21101 ate 21201"
   Local cDesc2         := "A RECEBER - Contas : 11201 ate 11220"
   Local cDesc3         := "CONCILIACAO CONTABIL X FINANCEIRO"
   Local cPict          := ""
   Local titulo        := "CONCILIACAO CONTABIL X FINANCEIRO"
   Local nLin          := 80
   Local Cabec2        := " Cliente/Fornecedor                     Conta               Contabil            Financeiro          Diferença"
   Local Cabec1        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "CTBVSFIN"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "CTBVSFIN"
   Private cString   := ""
   Private cPerg        := "CTB_X_FINA"
   Private aPerg   := {}
   //               1    2                       3        4    5   6     7       8   9     10    11   12     13
   //..   Grupo    Ordem Perguntas         Variavel Tipo Tam Dec Variavel  GSC OPC1   OPC2   OPC3 PRESEL F3
   aAdd( aPerg , { "01", "Do Dia ............?" , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G",""   ,""   ,"",0   ,"" })
   aAdd( aPerg , { "02", "Carteira...........?" , "mv_ch2", "N",  1 , 0 ,"MV_PAR02","C","A PAGAR" ,"A RECEBER","",0   ,"" })
   aAdd( aPerg , { "03", "Mostra Titulos.....?" , "mv_ch3", "N",  1 , 0 ,"MV_PAR03","C","Não"  ,"Sim"  ,"",0   ,"" })
   aAdd( aPerg , { "04", "Exibir ............?" , "mv_ch4", "N",  1 , 0 ,"MV_PAR04","C","Todos"  ,"Diferentes","",0   ,"" })
   aAdd( aPerg , { "05", "Da Conta....... ...?" , "mv_ch5", "C",  20, 0 ,"MV_PAR05","G",""   ,""   ,"",0   ,"CT1" })
   aAdd( aPerg , { "06", "Ate a Conta........?" , "mv_ch6", "C",  20, 0 ,"MV_PAR06","G",""   ,""   ,"",0   ,"CT1" })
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
         X1_PRESEL  WITH APERG[nn,12], X1_F3 WITH APERG[NN,13]
         MsUnlock()
      End
   Next
   pergunte(cPerg,.F.)
   cabec1:=if(MV_PAR02==1,'A PAGAR','A RECEBER')+' - Contas : '+MV_PAR05+' Ate '+MV_PAR06+' Saldos em : '+dtoc(MV_Par01)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RCTBFIN(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RCTBFIN(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   if mv_par02==1 // A PAGAR
      // obtem codigos de fornecedor (filiais/lojas) com a mesma conta contábil
      cQuery:="SELECT A2_COD, A2_LOJA, A2_NOME, A2_CONTA "
      cQuery+=" FROM SA2010 "
      cQuery+=" WHERE A2_CONTA<>''"
      cQuery+=" AND D_E_L_E_T_=' '"
      cQuery+=" AND A2_CONTA>='"+mv_par05+"'"
      cQuery+=" AND A2_CONTA<='"+mv_par06+"'"
      cQuery+=" ORDER BY A2_CONTA, A2_COD"
      cQuery:= ChangeQuery(cQuery)
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TFOR",.T.,.T.)
      dbgotop()
      While !EOF()
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 9
         Endif
         //===========================================================
         contacont:=TFOR->A2_CONTA
         saldocont:=0         // CONTA, DATABASE, MOEDA, TIPOSALDO, RETORNO
         saldocont:=SaldoConta(contacont, mv_par01, '01', '1', 1)
         if saldocont<0
            saldocont:=saldocont*-1
         endif
         dbselectarea("TFOR")
         // percorre todos os fornecedores da cc
         sldfin :=0
         nomfor :=left(TFOR->A2_NOME,35)
         contac :=TFOR->A2_CONTA
         tits:={}
         do while contacont==TFOR->A2_CONTA .and. !eof()
            // obtem os titulos de cada fornecedor REGISTRADOS ANTES da data solicitada.
            cQuery:="SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_NATUREZ, E2_FORNECE, E2_NOMFOR, E2_LOJA, E2_FILIAL, E2_EMISSAO, E2_DATAINC, E2_BAIXA "
            cQuery+=" FROM SE2010
            cQuery+=" WHERE E2_FILIAL='"+XFILIAL("SE2")+"'"
            cQuery+=" AND D_E_L_E_T_=' '"
            cQuery+=" AND E2_TIPO<>'NDF'"  // CHAMADO TTRSCW 27/10/15
            cQuery+=" AND E2_FORNECE='"+TFOR->A2_COD+"'"
            cQuery+=" AND E2_LOJA='"+TFOR->A2_LOJA+"'"
            cQuery+=" AND E2_DATAINC<='"+DTOS(MV_PAR01)+"'"
            cQuery+=" ORDER BY E2_BAIXA, E2_DATAINC"
            cQuery:= ChangeQuery(cQuery)
            DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TFIN",.T.,.T.)
            dbgotop()
            DO WHILE !EOF()
               DBSELECTAREA("SE2")
               DBSETORDER(1)
               DBSEEK(TFIN->E2_FILIAL+TFIN->E2_PREFIXO+TFIN->E2_NUM+TFIN->E2_PARCELA+TFIN->E2_TIPO+TFIN->E2_FORNECE+TFIN->E2_LOJA)
               sldtit:=SALDOTIT(TFIN->E2_PREFIXO,TFIN->E2_NUM,TFIN->E2_PARCELA,TFIN->E2_TIPO,TFIN->E2_NATUREZ,'P',TFIN->E2_FORNECE,1,MV_PAR01,MV_PAR01,TFIN->E2_LOJA,TFIN->E2_FILIAL)
               sldfin+=sldtit
               IF SLDTIT<>0
                  aadd(tits,{TFIN->E2_PREFIXO,TFIN->E2_NUM,TFIN->E2_PARCELA,SLDTIT, TFIN->E2_DATAINC, TFIN->E2_BAIXA, TFIN->E2_FORNECE, TFIN->E2_NOMFOR})
               ENDIF
               dbselectarea("TFIN")
               dbskip()
            enddo
            dbselectarea("TFIN")
            dbclosearea()
            dbselectarea("TFOR")
            dbskip()
         enddo
         if (((saldocont-sldfin<>0) .and. mv_par04==2) .or. mv_par04==1)
            nLin := nLin + 1
            @nlin,001 psay posicione("CT1",1,XFILIAL("CT1")+contac,"CT1_DESC01")
            @nlin,040 psay contac
            @nlin,060 psay saldocont    picture "@E 99,999,999.99"
            @nlin,080 psay sldfin      picture "@E 99,999,999.99"
            @nlin,100 psay saldocont-sldfin  picture "@E 99,999,999.99"
            nLin := nLin + 1
            if mv_par03==2
               for i:=1 to len(tits)
                  If nLin > 55
                     Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                     nLin := 9
                  Endif
                  @nlin,010 psay tits[i][7]+" "+tits[i][8]+" Titulos:"
                  @nlin,060 psay tits[i][1]
                  @nlin,064 psay tits[i][2]
                  @nlin,074 psay tits[i][3]
                  @nlin,081 psay tits[i][4] picture "@E 99,999,999.99"
                  @nlin,101 psay "I: "+DTOC(STOD(tits[i][5]))
                  @nlin,116 psay "B: "+DTOC(STOD(tits[i][6]))
                  nlin:=nlin+1
               next
            endif
         endif
         dbselectarea("TFOR")
      EndDo
      SET DEVICE TO SCREEN
      If aReturn[5]==1
         dbCommitAll()
         SET PRINTER TO
         OurSpool(wnrel)
      Endif
      MS_FLUSH()
      dbselectarea("TFOR")
      dbclosearea()
   else
      // obtem codigos de clientes (filiais/lojas) com a mesma conta contábil
      cQuery:="SELECT A1_COD, A1_LOJA, A1_NOME, A1_CONTA "
      cQuery+=" FROM SA1010 "
      cQuery+=" WHERE A1_CONTA<>''"
      cQuery+=" AND D_E_L_E_T_=' '"
      cQuery+=" AND A1_CONTA>='"+mv_par05+"'"
      cQuery+=" AND A1_CONTA<='"+mv_par06+"'"
      cQuery+=" ORDER BY A1_CONTA, A1_COD"
      cQuery:= ChangeQuery(cQuery)
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCLI",.T.,.T.)
      dbgotop()
      While !EOF()
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 9
         Endif
         //===========================================================
         contacont:=TCLI->A1_CONTA
         saldocont:=0         // CONTA, DATABASE, MOEDA, TIPOSALDO, RETORNO
         saldocont:=SaldoConta(contacont, mv_par01, '01', '1', 1)
         if saldocont<0
            saldocont:=saldocont*-1
         endif
         dbselectarea("TCLI")
         // percorre todos os fornecedores da cc
         sldfin:=0
         nomfor:=left(TCLI->A1_NOME,35)
         contac:=TCLI->A1_CONTA
         do while contacont==TCLI->A1_CONTA .and. !eof()
            // obtem os titulos de cada fornecedor emitidos ANTES da data solicitada.
            cQuery:="SELECT E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_NATUREZ, E1_CLIENTE, E1_LOJA, E1_FILIAL, E1_EMISSAO, E1_BAIXA "
            cQuery+=" FROM SE1010
            cQuery+=" WHERE E1_FILIAL='"+XFILIAL("SE1")+"'"
            cQuery+=" AND D_E_L_E_T_=' '"
            cQuery+=" AND E1_CLIENTE='"+TCLI->A1_COD+"'"
            cQuery+=" AND E1_LOJA='"+TCLI->A1_LOJA+"'"
            cQuery+=" AND E1_EMISSAO<='"+DTOS(MV_PAR01)+"'"
            cQuery+=" ORDER BY E1_BAIXA, E1_EMISSAO"
            cQuery:= ChangeQuery(cQuery)
            DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TFIN",.T.,.T.)
            dbgotop()
            tits:={}
            DO WHILE !EOF()
               DBSELECTAREA("SE1")
               DBSETORDER(2)  // FILIAL+CLIENTE+LOJA+PREFIXO+NUM+PARCELA+TIPO
               DBSEEK(TFIN->E1_FILIAL+TFIN->E1_CLIENTE+TFIN->E1_LOJA+TFIN->E1_PREFIXO+TFIN->E1_NUM+TFIN->E1_PARCELA+TFIN->E1_TIPO)
               sldtit:=SALDOTIT(TFIN->E1_PREFIXO,TFIN->E1_NUM,TFIN->E1_PARCELA,TFIN->E1_TIPO,TFIN->E1_NATUREZ,'R',TFIN->E1_CLIENTE,1,MV_PAR01,MV_PAR01,TFIN->E1_LOJA,TFIN->E1_FILIAL)
               sldfin+=sldtit
               IF SLDTIT<>0
                  aadd(tits,{TFIN->E1_PREFIXO,TFIN->E1_NUM,TFIN->E1_PARCELA,SLDTIT, TFIN->E1_EMISSAO, TFIN->E1_BAIXA})
               ENDIF
               dbselectarea("TFIN")
               dbskip()
            enddo
            dbselectarea("TFIN")
            dbclosearea()
            dbselectarea("TCLI")
            dbskip()
         enddo
         if (((saldocont-sldfin<>0) .and. mv_par04==2) .or. mv_par04==1)
            nLin := nLin + 1
            @nlin,001 psay nomfor
            @nlin,040 psay contac
            @nlin,060 psay saldocont    picture "@E 99,999,999.99"
            @nlin,080 psay sldfin      picture "@E 99,999,999.99"
            @nlin,100 psay saldocont-sldfin  picture "@E 99,999,999.99"
            nLin := nLin + 1
            if mv_par03==2
               for i:=1 to len(tits)
                  If nLin > 55
                     Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                     nLin := 9
                  Endif
                  @nlin,040 psay "Titulos:"
                  @nlin,060 psay tits[i][1]
                  @nlin,064 psay tits[i][2]
                  @nlin,074 psay tits[i][3]
                  @nlin,080 psay tits[i][4] picture "@E 99,999,999.99"
                  @nlin,101 psay "E: "+DTOC(STOD(tits[i][5]))
                  @nlin,116 psay "B: "+DTOC(STOD(tits[i][6]))
                  nlin:=nlin+1
               next
            endif
         endif
         dbselectarea("TCLI")
      EndDo
      SET DEVICE TO SCREEN
      If aReturn[5]==1
         dbCommitAll()
         SET PRINTER TO
         OurSpool(wnrel)
      Endif
      MS_FLUSH()
      dbselectarea("TCLI")
      dbclosearea()
   endif
Return
