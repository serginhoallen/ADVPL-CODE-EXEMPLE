//{HT} ================================================================================
//{HT} 000011 = User Function FARELO
//{HT} 000085 = Static Function FARREL(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000193 = User Function ENTSOJA
//{HT} 000267 = Static Function SOJREL(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000331 = User Function FREVENDA
//{HT} 000405 = Static Function RLFREVEN(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000484 = User Function NTFILHA
//{HT} 000562 = Static Function RLNTFILHA(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
User Function FARELO
   //=====================================================//
   //NOMEAR: FARELO.PRW
   //NOMEFU: FARELO
   //INICIO: 28/06/12
   //APL001: Relaciona compras de FARELO 1120007, 1120005 e 2010033 no período (todas filiais)
   //CHM001: Menu principal
   //DEP001: Solicitado por Ana Paula.
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "FORNECEDORES DE FARELO"
   Local cPict          := ""
   Local titulo        := "FORNECEDORES DE FARELO"
   Local nLin          := 80
   Local Cabec1        := "Relaciona compras de 1120007, 1120005 e 2010033 no período (todas filiais)"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd    := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 80
   Private tamanho      := "P"
   Private nomeprog     := "CMPFARELO"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "CMPFARELO"
   Private aPerg   :={}
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "CMPFARELO"
   Private cString   := "ZBB"
   DBSELECTAREA("SX1")
   dbSetOrder(1)
   DBSEEK(CPERG)
   IF !FOUND()
      aperg:={}
      aadd(aperg,{"01","Data Inicio","MV_CH1","D",8,"G","MV_PAR01","",""})
      aadd(aperg,{"02","Hora HH:MM ","MV_CH2","C",5,"G","MV_PAR02","",""})
      aadd(aperg,{"03","Data Fim   ","MV_CH3","D",8,"G","MV_PAR03","",""})
      aadd(aperg,{"04","Hora HH:MM ","MV_CH4","C",5,"G","MV_PAR04","",""})
      for i:=1 to 4
         RECLOCK("SX1",.T.)
         SX1->X1_GRUPO  :=CPERG
         SX1->X1_ORDEM  :=aperg[i][1]
         SX1->X1_PERGUNT:=aperg[i][2]
         SX1->X1_VARIAVL:=aperg[i][3]
         SX1->X1_TIPO  :=aperg[i][4]
         SX1->X1_TAMANHO:=aperg[i][5]
         SX1->X1_GSC   :=aperg[i][6]
         SX1->X1_VAR01  :=aperg[i][7]
         MSUNLOCK()
      next
   ENDIF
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
   RptStatus({|| FARREL(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//=================================================================
Static Function FARREL(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   cQuery:="SELECT ZBB_CDFORN, ZBB_DSFORN, ZBB_DATASA, ZBB_HORASA, ZBB_PESOCR"
   CQUERY+=" FROM ZBB010"
   CQUERY+=" WHERE ZBB_CANCEL=0"
   CQUERY+=" AND ZBB_DATASA+ZBB_HORASA>='"+DTOS(MV_PAR01)+MV_PAR02+"'"
   CQUERY+=" AND ZBB_DATASA+ZBB_HORASA<='"+DTOS(MV_PAR03)+MV_PAR04+"'"
   CQUERY+=" AND ZBB_CDPROD IN ('1120007','1120005','2010033')"
   CQUERY+=" AND ZBB_PESOSA<ZBB_PESOEN"
   CQUERY+=" ORDER BY ZBB_DATASA, ZBB_HORASA"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   dbgotop()
   // obtem o total do periodo
   ntotger:=0
   do while !eof()
      ntotger+=tw1->zbb_pesocr
      dbskip()
   enddo
   dbgotop()
   atotforn:={}  // total geral dos fornecedores
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      // coleta o periodo de 1 mes
      vmes  :=left(tw1->zbb_datasa,6)
      arelmes :={}
      nTotmes :=0
      inimes :=tw1->zbb_datasa
      do while !eof() .and. vmes==left(tw1->zbb_datasa,6)
         // array para o subtotal mensal
         npos:=ascan(arelmes,{|El|el[1]==tw1->zbb_cdforn})
         if npos==0
            aadd(arelmes,{tw1->zbb_cdforn,tw1->zbb_dsforn, 0, 0})
            npos:=len(arelmes)
         endif
         arelmes[npos][3]+=tw1->zbb_pesocr
         // array par o total geral
         npos:=ascan(atotforn,{|El|el[1]==tw1->zbb_cdforn})
         if npos==0
            aadd(atotforn,{tw1->zbb_cdforn,tw1->zbb_dsforn, 0, 0})
            npos:=len(atotforn)
         endif
         atotforn[npos][3]+=tw1->zbb_pesocr
         ntotmes+=tw1->zbb_pesocr
         fimmes:=tw1->zbb_datasa
         dbskip()
      enddo
      // atualiza a participação no mes
      for i:=1 to len(arelmes)
         arelmes[i][4]:=(arelmes[i][3]/ntotmes)*100
      next
      // ordena o vetor pelo peso decrescente
      asort(arelmes,,,{|primeiro, segundo|  primeiro[3]>segundo[3]} )
      // imprime o mes
      @nlin,00 psay "Periodo de : "+dtoc(stod(inimes))+" Ate : "+dtoc(stod(fimmes))+" Total : "+transform(ntotmes,"@E 999,999,999 Kg")
      nlin+=1
      for i:=1 to len(arelmes)
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
            @nlin,00 psay "Periodo de : "+dtoc(stod(inimes))+" Ate : "+dtoc(stod(fimmes))+" Total : "+transform(ntotmes,"@E 999,999,999 Kg")
            nlin+=1
         Endif
         @nlin,05 psay arelmes[i][1]
         @nlin,15 psay arelmes[i][2]
         @nlin,60 psay arelmes[i][3] picture "@E 9,999,999 Kg"
         @nlin,75 psay arelmes[i][4] picture "@E 999.99%"
         nlin+=1
      next
   EndDo
   for i:=1 to len(atotforn)
      atotforn[i][4]:=(atotforn[i][3]/ntotger)*100
   next
   asort(atotforn,,,{|primeiro, segundo|  primeiro[3]>segundo[3]} )
   nlin:=80
   for i:=1 to len(atotforn)
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
         @nlin,00 psay "% Participação Geral - De "+dtoc(mv_par01)+" Ate "+ dtoc(mv_par03)+" Total : "+transform(ntotger,"@E 999,999,999 Kg")
         nlin+=1
      Endif
      @nlin,05 psay atotforn[i][1]
      @nlin,15 psay atotforn[i][2]
      @nlin,60 psay atotforn[i][3] picture "@E 9,999,999 Kg"
      @nlin,75 psay atotforn[i][4] picture "@E 999.99%"
      nlin+=1
   next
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
//==========================================================================================================
//==========================================================================================================
//==========================================================================================================
User Function ENTSOJA
   //=====================================================//
   //NOMEAR: FARELO.PRW
   //NOMEFU: ENTSOJA
   //INICIO: 03/07/2014
   //APL001: Relaciona compras no período, calcula diferenca entre peso de origem e de entrada para fins de correção de estoque.
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "DIFERENÇA PESO DE ORIGEM X RECEBIDO"
   Local cPict          := ""
   Local titulo        := "DIFERENÇA PESO DE ORIGEM X RECEBIDO"
   Local nLin          := 80
   Local Cabec1        := "DATA      CODFORN  FORNECEDOR            ORIGEM   ENTRADA  DIFERENÇA  ACUMULADO"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd    := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 80
   Private tamanho      := "P"
   Private nomeprog     := "CMPSOJA"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "CMPSOJA890"
   Private aPerg   :={}
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "CMPSOJA"
   Private cString   := "SC7"
   DBSELECTAREA("SX1")
   dbSetOrder(1)
   DBSEEK(CPERG)
   IF !FOUND()
      aperg:={}//  1      2            3       4  5   6    7         8  9 10
      aadd(aperg,{"01","Data Inicio","MV_CH1","D",8 ,"G","MV_PAR01","","",""})
      aadd(aperg,{"02","Data Fim   ","MV_CH2","D",8 ,"G","MV_PAR02","","",""})
      aadd(aperg,{"03","Produto    ","MV_CH3","C",15,"G","MV_PAR03","","","SB1"})
      for i:=1 to 3
         RECLOCK("SX1",.T.)
         SX1->X1_GRUPO  :=CPERG
         SX1->X1_ORDEM  :=aperg[i][1]
         SX1->X1_PERGUNT:=aperg[i][2]
         SX1->X1_VARIAVL:=aperg[i][3]
         SX1->X1_TIPO   :=aperg[i][4]
         SX1->X1_TAMANHO:=aperg[i][5]
         SX1->X1_GSC    :=aperg[i][6]
         SX1->X1_VAR01  :=aperg[i][7]
         SX1->X1_F3  :=aperg[i][10]
         MSUNLOCK()
      next
   ENDIF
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
   RptStatus({|| SOJREL(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//=================================================================
Static Function SOJREL(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   cquery:="SELECT C7_EMISSAO, C7_NUM, C7_FORNECE, A2_NOME, C7_QTDNF, C7_QTDENT, C7_QTDNF-C7_QTDENT AS DIFERENCA"
   cquery+=" FROM SC7010 C7, SA2010 A2"
   cquery+=" WHERE C7_EMISSAO>='"+DTOS(MV_PAR01)+"'"
   cquery+=" AND C7_EMISSAO<='"+DTOS(MV_PAR02)+"'"
   cquery+=" AND C7_PRODUTO='"+MV_PAR03+"'"
   cquery+=" AND C7.D_E_L_E_T_=' '"
   cquery+=" AND C7_FORNECE=A2_COD"
   cquery+=" AND A2.D_E_L_E_T_=' '"
   cquery+=" ORDER BY C7_NUM"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   dbgotop()
   acumdia :=0
   acumgeral:=0
   vorigem :=0
   ventrada :=0
   vdia  :=tw1->c7_emissao
   DO WHILE !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin,000 psay STOD(tw1->c7_emissao)
      @nlin,010 psay tw1->c7_fornece
      @nlin,019 psay left(tw1->a2_nome,20)
      @nlin,041 psay tw1->c7_qtdnf  picture "@E 999,999"
      @nlin,050 psay tw1->c7_qtdent picture "@E 999,999"
      @nlin,061 psay tw1->c7_qtdent-tw1->c7_qtdnf picture "@E 999,999"
      acumdia  +=tw1->c7_qtdent-tw1->c7_qtdnf
      acumgeral+=tw1->c7_qtdent-tw1->c7_qtdnf
      vorigem  +=tw1->c7_qtdnf
      ventrada +=tw1->c7_qtdent
      dbskip()
      if vdia<>tw1->c7_emissao
         @nlin,072 psay acumdia  picture "@E 999,999"
         acumdia:=0
         vdia:=tw1->c7_emissao
         NLIN++
      endif
      nlin++
   enddo
   @nlin,039 psay vorigem  picture "@E 9,999,999"
   @nlin,048 psay ventrada picture "@E 9,999,999"
   //0         1         2         3         4         5         6         7         8         9         0      1         2         3
   //0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
   //DATA      CODFORN  FORNECEDOR            ORIGEM   ENTRADA  DIFERENÇA  ACUMULADO
   //88/88/88  1234567  12345678901234567890  999,999  999,999    999,999    999,999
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
//==========================================================================================================
User Function FREVENDA
   //=====================================================//
   //NOMEAR: RL_FARELO.PRW
   //NOMEFU: FRETVENDA
   //INICIO: 04/03/2014
   //APL001: Relaciona fretes sobre vendas por cliente no período.
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2       := "de acordo com os parametros informados pelo usuario."
   Local cDesc3       := "FRETES SOBRE VENDAS POR CLIENTE"
   Local cPict        := ""
   Local titulo       := "FRETES INCLUIDOS NAS NOTAS DE VENDA"
   Local nLin         := 80
   Local Cabec1       := "          Data      Conhecimento   Transportador                          Nota Fiscal    Cliente                                Municipio             CNPJ            Peso Liquido  Valor Servic   R$/Kg PTS"
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd     := {}
   Private lEnd       := .F.
   Private lAbortPrint:= .F.
   Private CbTxt      := ""
   Private limite     := 220
   Private tamanho    := "G"
   Private nomeprog   := "FRETEVEND "
   Private nTipo      := 18
   Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cPerg      := "FRETVEND "
   Private aPerg     :={}
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "FRETEVEND "
   Private cString    := "SD1"
   DBSELECTAREA("SX1")
   dbSetOrder(1)
   DBSEEK(CPERG)
   IF !FOUND()
      aperg:={} // 1      2            3       4  5  6      7       8
      aadd(aperg,{"01","Data Inicio","MV_CH1","D",8,"G","MV_PAR01",""})
      aadd(aperg,{"02","Data Fim   ","MV_CH2","D",8,"G","MV_PAR02",""})
      aadd(aperg,{"03","Cod Cliente","MV_CH3","C",5,"G","MV_PAR03","SA1"})
      aadd(aperg,{"04","....OU CNPJ","MV_CH4","C",8,"G","MV_PAR04","",})
      for i:=1 to 4
         RECLOCK("SX1",.T.)
         SX1->X1_GRUPO  :=CPERG
         SX1->X1_ORDEM  :=aperg[i][1]
         SX1->X1_PERGUNT:=aperg[i][2]
         SX1->X1_VARIAVL:=aperg[i][3]
         SX1->X1_TIPO   :=aperg[i][4]
         SX1->X1_TAMANHO:=aperg[i][5]
         SX1->X1_GSC    :=aperg[i][6]
         SX1->X1_VAR01  :=aperg[i][7]
         SX1->X1_F3   :=aperg[i][8]
         MSUNLOCK()
      next
   ENDIF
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
   RptStatus({|| RLFREVEN(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RLFREVEN(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   cquery:="SELECT F2_EMISSAO, F2_DOC, F2_SERIE, F2_TRANSP, A4_NOME, F2_CLIENTE, A1_NOME, A1_MUN, A1_CGC, F2_PLIQUI, F2_FRTINC"
   cquery+=" FROM SF2010 F2"
   cquery+=" INNER JOIN SA1010 A1 ON (F2_CLIENTE=A1_COD AND A1.D_E_L_E_T_=' ' AND A1_FILIAL='"+xFilial("SA1")+"' )"
   cquery+=" INNER JOIN SA4010 A4 ON (F2_TRANSP=A4_COD AND A4.D_E_L_E_T_=' ' AND A4_FILIAL='"+xFilial("SA4")+"' )"
   cquery+=" WHERE F2.D_E_L_E_T_=' '"
   cquery+=" AND F2_FILIAL='"+xFilial("SF2")+"'"
   if !empty(mv_par03)
      cquery+=" AND F2_CLIENTE='"+mv_par03+"'"
   elseif !empty(mv_par04)
      cquery+=" AND A1_CGC LIKE '"+mv_par04+"%'"
   endif
   cquery+=" AND F2_EMISSAO>='"+DTOS(MV_PAR01)+"'"
   cquery+=" AND F2_EMISSAO<='"+DTOS(MV_PAR02)+"'"
   cquery+=" ORDER BY A1_NOME, A1_MUN, F2_EMISSAO, F2_DOC"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   totvuni:=0
   totquni:=0
   totqger:=0
   totvger:=0
   unidctr:=tw1->f2_cliente
   dbGoTop()
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif     "F2_EMISSAO, F2_DOC, F2_SERIE, F2_TRANSP, A4_NOME, F2_CLIENTE, A1_NOME, A1_MUN, A1_CGC, F2_PLIQUI, F2_FRTINC"
      @nlin,010 psay stod(tw1->F2_EMISSAO)
      //@nlin,020 psay tw1->F2_doc+'-'+tw1->F2_serie
      @nlin,035 psay tw1->F2_TRANSP +'-'+left(tw1->a4_nome,30)
      @nlin,074 psay tw1->f2_doc    +'-'+tw1->f2_serie
      @nlin,089 psay tw1->f2_cliente+'-'+left(tw1->a1_nome,30)
      @nlin,128 psay left(tw1->a1_mun,20)
      @nlin,150 psay tw1->a1_cgc
      totvnot:=tw1->f2_frtinc
      totqnot:=tw1->f2_pliqui
      @nlin,167 psay totqnot picture "@E 9,999,999.99"
      @nlin,180 psay totvnot picture "@E 9,999,999.99"
      @nlin,195 psay totvnot/totqnot picture "@E 99,999.9999"
      totvuni:=totvuni+totvnot
      totquni:=totquni+totqnot
      totvger:=totvger+totvnot
      totqger:=totqger+totqnot
      nlin:=nlin+1
      dbskip()
      if eof() .or. unidctr<>tw1->f2_cliente
         @nlin,128 psay "Total da Unidade  ==>"
         @nlin,167 psay totquni picture "@E 9,999,999.99"
         @nlin,180 psay totvuni picture "@E 9,999,999.99"
         @nlin,195 psay totvuni/totquni picture "@E 99,999.9999"
         nlin:=nlin+2
         totquni:=0
         totvuni:=0
         unidctr:=tw1->f2_cliente
      endif
   enddo
   @nlin,128 psay "Total Geral  ==>"
   @nlin,167 psay totqGER picture "@E 9,999,999.99"
   @nlin,180 psay totvGER picture "@E 9,999,999.99"
   @nlin,195 psay totvger/totqger picture "@E 99,999.9999"
   //          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
   //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   //          Data      Conhecimento   Transportador                          Nota Fiscal    Cliente                                Municipio             CNPJ            Peso Liquido  Valor Servic   R$/Kg PTS
   //          88/88/88  123456789-123  123456-123456789012345678901234567890  123456789-123  123456-123456789012345678901234567890  12345678901234567890  12345678123412  9.999,999.99  9,999,999.99
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//==========================================================================================================
User Function NTFILHA
   //=====================================================//
   //NOMEAR: RL_FARELO.PRW
   //NOMEFU: NTFILHA
   //INICIO: 26/12/16
   //APL001: Relaciona notas filhas (D1_NFORIG=D1_DOC) = martiele
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1       := "Relaciona notas mãe (CFOP 1922) e suas notas Filhas"
   Local cDesc2       := "de acordo com os parametros informados pelo usuario."
   Local cDesc3       := "NOTAS FILHAS DE NOTAS DE ENTREGA FUTURA"
   Local cPict        := ""
   Local titulo       := "NOTAS FILHAS DE NOTAS DE ENTREGA FUTURA"
   Local nLin         := 80
   Local Cabec1       := "Produto                              Fornecedor                         DtNfOrig  NumNfOrig      Qt.NfOrig   Qt.Atendida  Vlr.Atend."
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd     := {}
   Private lEnd       := .F.
   Private lAbortPrint:= .F.
   Private CbTxt      := ""
   Private limite     := 132
   Private tamanho    := "M"
   Private nomeprog   := "NOTAFILHAS"
   Private nTipo      := 18
   Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cPerg      := "NOTAFILHAS"
   Private aPerg     :={}
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "NOTAFILHAS"
   Private cString    := "SD1"
   aperg:={} // 1      2            3       4  5  6      7       8
   aadd(aperg,{"01","DtDigit de    ","MV_CH1","D",8 ,"G","MV_PAR01",""})
   aadd(aperg,{"02","DtDigit Ate   ","MV_CH2","D",8 ,"G","MV_PAR02",""})
   aadd(aperg,{"03","Fornecedor    ","MV_CH3","C",6 ,"G","MV_PAR03","SA2"})
   aadd(aperg,{"04","Fornecedor Ate","MV_CH4","C",6 ,"G","MV_PAR04","SA2"})
   aadd(aperg,{"05","NtOrigem de   ","MV_CH5","C",9 ,"G","MV_PAR05","",})
   aadd(aperg,{"06","NtOrigem Ate  ","MV_CH6","C",9 ,"G","MV_PAR06","",})
   aadd(aperg,{"07","Produto De    ","MV_CH7","C",15,"G","MV_PAR07","SB1",})
   aadd(aperg,{"08","Produto Ate   ","MV_CH8","C",15,"G","MV_PAR08","SB1",})
   DBSELECTAREA("SX1")
   dbSetOrder(1)
   for i:=1 to 8
      DBSEEK(CPERG+aperg[i][1])
      IF !FOUND()
         RECLOCK("SX1",.T.)
         SX1->X1_GRUPO  :=CPERG
         SX1->X1_ORDEM  :=aperg[i][1]
         SX1->X1_PERGUNT:=aperg[i][2]
         SX1->X1_VARIAVL:=aperg[i][3]
         SX1->X1_TIPO   :=aperg[i][4]
         SX1->X1_TAMANHO:=aperg[i][5]
         SX1->X1_GSC    :=aperg[i][6]
         SX1->X1_VAR01  :=aperg[i][7]
         SX1->X1_F3   :=aperg[i][8]
         MSUNLOCK()
      endif
   next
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
   RptStatus({|| RLNTFILHA(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RLNTFILHA(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   cquery:="SELECT D1.D1_DTDIGIT AS D1DTDIGIT, D1.D1_DOC AS D1DOC, D1.D1_QUANT AS D1QUANT, SUM(A.D1_QUANT) AS TD1QUANT , SUM(A.D1_TOTAL) AS TD1TOTAL, D1.D1_FORNECE AS D1FORNECE,
   cquery+=" A2_NOME, D1.D1_COD AS D1COD, B1_DESC, D1.D1_SERIE AS D1SERIE "
   cquery+=" FROM SD1010 D1"
   cquery+="  LEFT JOIN SD1010 A ON (D1.D1_FILIAL=A.D1_FILIAL AND D1.D1_DOC=A.D1_NFORI AND D1.D1_FORNECE=A.D1_FORNECE AND A.D_E_L_E_T_=' ')"
   cquery+="  INNER JOIN SA2010 A2 ON (D1.D1_FORNECE= A2_COD AND A2.D_E_L_E_T_=' ')"
   cquery+="  INNER JOIN SB1010 B1 ON (D1.D1_FILIAL=B1_FILIAL AND D1.D1_COD=B1_COD AND B1.D_E_L_E_T_=' ')"
   cquery+="  WHERE D1.D1_FILIAL='"+xFilial("SD1")+"'"
   cquery+="  AND D1.D_E_L_E_T_=' '"
   cquery+="  AND D1.D1_CF='1922'"
   cquery+="  AND D1.D1_QUANT>0"
   cquery+="  AND (D1.D1_DTDIGIT>='"+dtos(mv_par01)+"' AND D1.D1_DTDIGIT<='"+dtos(mv_par02)+"')"
   cquery+="  AND (D1.D1_FORNECE>='"+mv_par03+"' AND D1.D1_FORNECE<='"+MV_PAR04+"')"
   cquery+="  AND (D1.D1_DOC>='"+MV_PAR05+"' AND D1.D1_DOC<='"+MV_PAR06+"')"
   cquery+="  AND (D1.D1_COD>='"+MV_PAR07+"' AND D1.D1_COD<='"+MV_PAR08+"')"
   cquery+="  GROUP BY D1.D1_DTDIGIT, D1.D1_DOC, D1.D1_QUANT, D1.D1_FORNECE, A2_NOME, D1.D1_COD, B1_DESC, D1.D1_SERIE"
   cquery+="  ORDER BY D1.D1_DOC
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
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
      @nlin,000 psay LEFT(tw1->D1COD,7)+"-"+left(tw1->b1_desc,25)+"  "+tw1->D1FORNECE+"-"+left(tw1->a2_nome,25)
      @nlin,069 psay STOD(tw1->D1DTDIGIT)
      @nlin,079 psay tw1->d1doc+"-"+tw1->d1serie
      @nlin,094 psay tw1->d1quant  picture "@E 99,999,999"
      @nlin,106 psay tw1->td1quant picture "@E 99,999,999"
      @nlin,119 psay tw1->td1total picture "@E 9,999,999.99"
      nlin:=nlin+1
      dbskip()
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
//==========================================================================================================
