//{HT} ================================================================================
//{HT} 000011 = User Function NFPPROD
//{HT} 000066 = Static Function RunRepor1(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000131 = Static Function VPPROD
//{HT} 000165 = User Function NFPCONS
//{HT} 000220 = Static Function RunRepor2(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000285 = Static Function VPCONS
//{HT} ================================================================================
#INCLUDE "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
User Function NFPPROD
   //=====================================================//
   //NOMEAR: NFPPROD.PRW
   //NOMEFU: NFPPROD
   //INICIO: 05/03/10
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1       := "Imprime Relatorio de Notas Fiscais Emitidas para   "
   Local cDesc2       := "produtores rurais (Contra-Nota), que não tenham CNPJ"
   Local cDesc3       := "Notas de Entrada de Emitidas Para Produtores Rurais - (Sem CNPJ)"
   Local cPict        := ""
   Local titulo       := "Notas de Entrada de Emitidas Para Produtores Rurais - (Sem CNPJ)"
   Local nLin         := 80
   Local Cabec1       := SPACE(11)+"Notas de Entrada de Emitidas Para Produtores Rurais - (Sem CNPJ) = de : "
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd     := {}
   Private lEnd       := .F.
   Private lAbortPrint:= .F.
   Private CbTxt      := ""
   Private limite     := 132
   Private tamanho    := "G"
   Private nomeprog   := "NFPPROD" // Coloque aqui o nome do programa para impressao no cabecalho
   Private nTipo      := 15
   Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private cperg   := "NFPPROD   "
   Private wnrel      := "NFPPROD" // Coloque aqui o nome do arquivo usado para impressao em disco
   Private cString   := "SD1"
   VPPROD()
   Pergunte(cPerg,.f.)
   dbSelectArea("SD1")
   dbSetOrder(1)
   cabec1:=cabec1+dtoc(mv_par01)+" Ate "+dtoc(mv_par02)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunRepor1(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//===================================================================
Static Function RunRepor1(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: NFPPROD.PRW
   //NOMEFU: RUNREPOR1(CABE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOrdem, ACUM
   DBSelectArea("SD1")
   cQuery:="SELECT A2.A2_INSCR, D1.D1_CF, D1.D1_DOC, D1.D1_SERIE, D1.D1_NFPRODT, D1.D1_DTDIGIT, A2.A2_EST, D1.D1_FORNECE, A2.A2_NOME, SUM(D1.D1_TOTAL) AS VLRTOT "
   cQuery+=" FROM SD1010 D1 INNER JOIN SA2010 A2 ON (D1.D1_FORNECE+D1.D1_LOJA=A2.A2_COD+A2.A2_LOJA) "
   cQuery+=" WHERE D1.D_E_L_E_T_<>'*' "
   cQuery+=" AND D1.D1_FILIAL='"+XFILIAL("SD1")+"'"
   cQuery+=" AND D1.D1_DTDIGIT>='"+dtos(mv_par01)+"'"
   cQuery+=" AND D1.D1_DTDIGIT<='"+dtos(mv_par02)+"'"
   cQuery+=" AND D1.D1_SERIE<>'RF ' AND A2.A2_TIPO='F' AND A2.A2_EST='RS'"
   cQuery+=" GROUP BY A2.A2_INSCR, D1.D1_CF, D1.D1_DOC, D1.D1_SERIE, D1.D1_NFPRODT, D1.D1_DTDIGIT, A2.A2_EST, D1.D1_FORNECE, A2.A2_NOME"
   cQuery+=" ORDER BY A2.A2_INSCR, D1.D1_CF, D1.D1_DOC, D1.D1_SERIE
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   SetRegua(RecCount())
   dbGoTop()
   ACUM:=0
   subt:=0
   cabec2:=SPACE(10)+" Nota     Ser   CFOP   NfProdutor  DataEntr UF  PRodutor"+SPACE(41)+"Ins.Est.                Vlr.Operacao"
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      controle:=TW1->A2_INSCR // +tw1->d1_cf
      do while !eof() .and. controle==TW1->A2_INSCR    // +tw1->d1_cf
         If nLin > 57 // Salto de Página. Neste caso o formulario tem 55 linhas...
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 9
         Endif
         @nLin,011 psay tw1->d1_doc+" "+tw1->d1_serie+"  "+tw1->d1_cf+"  "+tw1->d1_nfprodt
         @nLin,044 psay stod(tw1->d1_dtdigit)
         @nLin,054 psay TW1->A2_EST+"  "+TW1->D1_FORNECE+" "+LEFT(TW1->A2_NOME,45)+"  "+TW1->A2_INSCR
         @nLin,132 psay TW1->VLRTOT PICTURE "@e 999,999,999.99"
         ACUM+=TW1->VLRTOT
         subt+=TW1->VLRTOT
         nLin := nLin + 1 // Avanca a linha de impressao
         dbSkip() // Avanca o ponteiro do registro no arquivo
      enddo
      if subt>0
         @nLin-1,152 psay "Total "+right(controle,5)+" : "+transform(subt,"@e 999,999,999.99")
         subt:=0
      endif
   EndDo
   @nLin,054 psay "T O T A L -->"
   @nLin,132 psay ACUM PICTURE "@e 999,999,999.99"
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//======================================================================
Static Function VPPROD
   //=====================================================//
   //NOMEAR: NFPPROD.PRW
   //NOMEFU: VPPROD
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nn
   Local aPerg :={}
   //..           Ordem    Perguntas           Variavel  Tipo Tam Dec  Variavel  GSC   F3     Def01    Def02   Def03   Def04    Def05   Validaçao
   aAdd( aPerg , { "01", "Emitidas ....DE...?", "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,""   , "    "  ,"    " ,"    " ,"    "  ,"    ", " " ,""   ,""   })
   aAdd( aPerg , { "02", "Emitidas ....Até..?", "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,""   , "    "  ,"    " ,"    " ,"    "  ,"    ", " " ,""   ,""   })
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
return
//======================================================================
User Function NFPCONS
   //=====================================================//
   //NOMEAR: NFPPROD.PRW
   //NOMEFU: NFPCONS
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1       := "Imprime Relatorio de Notas Fiscais Emitidas para   "
   Local cDesc2       := "Consumidores Não COntribuintes sem Insc. Est"
   Local cDesc3       := "Notas de Saida Para Não Contribuites - (I.E.=ISENTO ou em branco exceto exportação)"
   Local cPict        := ""
   Local titulo       := cdesc3
   Local nLin         := 80
   Local Cabec1       := SPACE(11)+cdesc3
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd     := {}
   Private lEnd       := .F.
   Private lAbortPrint:= .F.
   Private CbTxt      := ""
   Private limite     := 132
   Private tamanho    := "G"
   Private nomeprog   := "NFPCONS" // Coloque aqui o nome do programa para impressao no cabecalho
   Private nTipo      := 15
   Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private cperg   := "NFPCONS   "
   Private wnrel      := "NFPCONS" // Coloque aqui o nome do arquivo usado para impressao em disco
   Private cString   := "SD2"
   VPCONS()
   Pergunte(cPerg,.f.)
   dbSelectArea("SD2")
   dbSetOrder(1)
   cabec1:=cabec1+dtoc(mv_par01)+" Ate "+dtoc(mv_par02)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunRepor2(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//===================================================================
Static Function RunRepor2(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: NFPPROD.PRW
   //NOMEFU: RUNREPOR2(CABE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOrdem, ACUM
   DBSelectArea("SD2")
   cQuery:="SELECT A1.A1_INSCR, D2.D2_CF, D2.D2_DOC, D2.D2_SERIE,  D2.D2_EMISSAO, A1.A1_EST, D2.D2_CLIENTE, A1.A1_NOME, SUM(D2.D2_TOTAL) AS VLRTOT "
   cQuery+=" FROM SD2010 D2 INNER JOIN SA1010 A1 ON (D2.D2_CLIENTE+D2.D2_LOJA=A1.A1_COD+A1.A1_LOJA) "
   cQuery+=" WHERE D2.D_E_L_E_T_<>'*' "
   cQuery+=" AND D2.D2_FILIAL='"+XFILIAL("SD2")+"'"
   cQuery+=" AND D2.D2_EMISSAO>='"+dtos(mv_par01)+"'"
   cQuery+=" AND D2.D2_EMISSAO<='"+dtos(mv_par02)+"'"
   cQuery+=" AND A1.A1_EST<>'EX' AND (A1_INSCR='ISENTO' OR A1_INSCR='') AND D2.D2_SERIE='4  ' AND D2.D2_TIPO='N'"
   cQuery+=" GROUP BY A1.A1_INSCR, D2.D2_CF, D2.D2_DOC, D2.D2_SERIE, D2.D2_EMISSAO, A1.A1_EST, D2.D2_CLIENTE, A1.A1_NOME"
   cQuery+=" ORDER BY A1.A1_INSCR, D2.D2_CF, D2.D2_DOC, D2.D2_SERIE
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   SetRegua(RecCount())
   dbGoTop()
   ACUM:=0
   subt:=0
   cabec2:=SPACE(10)+" Nota     Ser   CFOP    DataEmis  UF  Cliente "+SPACE(51)+"Ins.Est.                Vlr.Operacao"
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      controle:=TW1->A1_INSCR+tw1->D2_cf
      do while !eof() .and. controle==TW1->A1_INSCR+tw1->D2_cf
         If nLin > 57 // Salto de Página. Neste caso o formulario tem 55 linhas...
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
         Endif
         @nLin,011 psay tw1->D2_doc+" "+tw1->D2_serie+"  "+tw1->D2_cf
         @nLin,034 psay stod(tw1->D2_EMISSAO)
         @nLin,044 psay TW1->A1_EST+"  "+TW1->D2_CLIENTE+" "+TW1->A1_NOME+"  "+TW1->A1_INSCR
         @nLin,132 psay TW1->VLRTOT PICTURE "@e 999,999,999.99"
         ACUM+=TW1->VLRTOT
         subt+=TW1->VLRTOT
         nLin := nLin + 1 // Avanca a linha de impressao
         dbSkip() // Avanca o ponteiro do registro no arquivo
      enddo
      if subt>0
         @nLin-1,152 psay "Total "+right(controle,5)+" : "+transform(subt,"@e 999,999,999.99")
         subt:=0
      endif
   EndDo
   @nLin,054 psay "T O T A L -->"
   @nLin,132 psay ACUM PICTURE "@e 999,999,999.99"
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//======================================================================
Static Function VPCONS
   //=====================================================//
   //NOMEAR: NFPPROD.PRW
   //NOMEFU: VPCONS
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nn
   Local aPerg :={}
   //..           Ordem    Perguntas           Variavel  Tipo Tam Dec  Variavel  GSC   F3     Def01    Def02   Def03   Def04    Def05   Validaçao
   aAdd( aPerg , { "01", "Emitidas ....DE...?", "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,""   , "    "  ,"    " ,"    " ,"    "  ,"    ", " " ,""   ,""   })
   aAdd( aPerg , { "02", "Emitidas ....Até..?", "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,""   , "    "  ,"    " ,"    " ,"    "  ,"    ", " " ,""   ,""   })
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
return
//======================================================================
User Function ResumoTes
   //=====================================================//
   //NOMEAR: RL_NF.PRW
   //NOMEFU: RESUMOTES
   //INICIO: 26/12/17
   //APL001: Relatorio resumido das caracteristica principais das TES
   //CHM001: menu principal
   //DEP001: Machado, pedido por Elton
   //PAR001: 
   //ALT001: 
   //=====================================================//
   Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2       := "de acordo com os parametros informados pelo usuario."
   Local cDesc3       := "Tipos de Entrada e Saida - RESUMOTES"
   Local cPict        := ""
   Local titulo       := "Tipos de Entrada e Saida - RESUMOTES  (DE 100 ATE 799) "
   Local nLin         := 80
   Local Cabec1       := "                          I C M S                                     |        I P I                |         PIS/COFINS              |"
   Local Cabec2       := "Cod    Blo    Tipo   Cfop   Cal    Cre    Livr   St     Est    Fin    | Cal    Cre    Livr   Cod    | Pis    Credi  Si    Si      Cod | TesDev  Finalidade"
   Local imprime      := .T.
   Local aOrd         := {}
   Private lEnd       := .F.
   Private lAbortPrint:= .F.
   Private CbTxt      := ""
   Private limite     := 220
   Private tamanho    := "G"
   Private nomeprog   := "RESUMOTES"
   Private nTipo      := 15
   Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cPerg      := "RESUMOTES "
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "RESUMOTES"
   Private cString	 := "SF4"
   Private aPerg      :={}
   Private cPerg		 :="RESUMOTESX"
   Private htfilial	:=xFilial("SF4")
   
   
   //..    Grupo    Ordem Perguntas             Variavel  Tipo Tam Dec Variavel  GSC  F3       Def01       Def02          
   //..             1     2                        3         4    5   6   7          8   9        10          11             
   aAdd( aPerg , { "01", "Codigo De....?", "mv_ch1", "C",  3 , 0 ,"MV_PAR01","G" ,"SF4" , "       "  ,"          "})
   aAdd( aPerg , { "02", "Codigo Ate...?", "mv_ch2", "C",  3 , 0 ,"MV_PAR02","G" ,"SF4" , "       "  ,"          "})
   aAdd( aPerg , { "03", "Cfop De......?", "mv_ch3", "C",  4 , 0 ,"MV_PAR03","G" ,""    , "       "  ,"          "})
   aAdd( aPerg , { "04", "Cfop Ate.....?", "mv_ch4", "C",  4 , 0 ,"MV_PAR04","G" ,""    , "       "  ,"          "})
   aAdd( aPerg , { "05", "Imprime Bloqueados.?", "mv_ch5", "N",  1 , 0 ,"MV_PAR05","C" ,""    , "Nao    "  ,"Sim       "})
   aAdd( aPerg , { "06", "Ordem..............?", "mv_ch6", "N",  1 , 0 ,"MV_PAR06","C" ,""    , "Codigo "  ,"Cfop      "})
   
   DbSelectArea("SX1")
   DbSetOrder(1)
   cPerg := Left( cPerg + Space(Len( SX1->X1_GRUPO )) , Len( SX1->X1_GRUPO ))
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
         X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11]
         MsUnlock()
      End
   Next
	pergunte(cPerg,.F.)
   dbSelectArea("SF4")
   dbSetOrder(3)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
   	Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunRTes(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunRTes(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   dbSelectArea("SF4")
   if mv_par06==1             
	   dbSetOrder(1)  // FILIAL+CODIGO
	ELSE   
	   dbSetOrder(3)  // FILIAL+CF
	ENDIF   
   SetRegua(RecCount())
   dbGoTop()
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      IF (SF4->F4_CODIGO<'100' .OR. SF4->F4_CODIGO>'799')       .or. ;
         (SF4->F4_CODIGO<MV_PAR01 .OR. SF4->F4_CODIGO>MV_PAR02) .or. ;
         (SF4->F4_CF    <MV_PAR03 .OR. SF4->F4_CF    >MV_PAR04) .or. ;
         (sf4->f4_msblql=="1" .AND. MV_PAR05==1)                .or. ;
         sf4->f4_filial<>htfilial
         DBSKIP()
         LOOP
      ENDIF   
      @nlin,000 psay sf4->f4_codigo
      @nlin,007 psay if(sf4->f4_msblql=="1","Sim","Nao")
      @nlin,014 psay if(sf4->f4_tipo=="E","Entr","Said")
      @nlin,021 psay sf4->f4_cf
      @nlin,028 psay if(sf4->f4_icm=="S","Sim","Nao")
      @nlin,035 psay if(sf4->f4_credicm=="S","Sim","Nao")
      @nlin,042 psay substr("TribuIsentOutroNao  ZeradObser",(at(sf4->f4_lficm,"TIONZB")*5)-4,5)
      @nlin,049 psay sf4->f4_sittrib
      @nlin,056 psay if(sf4->f4_estoque=="S","Sim","Nao")
      @nlin,063 psay if(sf4->f4_duplic=="S","Sim","Nao")
      @nlin,070 psay "|"
      @nlin,072 psay if(sf4->f4_ipi=="S","Sim",if(sf4->f4_ipi="N","Nao","R"))
      @nlin,079 psay if(sf4->f4_credipi=="S","Sim","Nao")
      @nlin,086 psay substr("TribuIsentOutroNao  ZeradVIOIC",(at(sf4->f4_lfipi,"TIONZP")*5)-4,5)
      @nlin,093 psay sf4->f4_ctipi
      @nlin,100 psay "|"
      @nlin,102 psay substr("PIS  COFINAmbosNaoCo"          ,(val(sf4->f4_piscof )*5)-4,5)
      @nlin,109 psay substr("CrediDebitNaoCaCalcuExclu"     ,(val(sf4->f4_piscred)*5)-4,5)
      @nlin,116 psay sf4->f4_cstpis
      @nlin,123 psay sf4->f4_cstcof
      @nlin,130 psay sf4->f4_codbcc
      @nlin,137 psay sf4->f4_tesdv
      @nlin,144 psay sf4->f4_finalid+'.'
      nLin := nLin + 1
      dbSkip()
   EndDo
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//======================================================================