//{HT} ================================================================================
//{HT} 000010 = User Function CLWF002
//{HT} 000188 = Static Function Topo2()
//{HT} 000239 = User Function RASTRO
//{HT} 000334 = Static Function RunRastro(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000427 = User Function FATPORPAIS
//{HT} 000493 = Static Function RunRepPais(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
#INCLUDE "rwmake.ch"
User Function CLWF002
   //=====================================================//
   //NOMEAR: CLWF002.PRW
   //NOMEFU: CLWF002
   //INICIO: 17/07/09
   //APL001: Imprime Ordem de Venda
   //CHM001: botao na enchoice bar do pedido de venda via pe_A410CONS()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "Ordem de Venda"
   Local cPict          := ""
   Local titulo       := "Ordem de Carregamento"
   Local Cabec1       := ""
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd := {}
   Private nLin         := 80
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite           := 132
   Private tamanho          := "M"
   Private nomeprog         := "CLWF002"
   Private nTipo            := 18
   Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey        := 0
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "CLWF002"
   Private aMensagens := {}
   Private dDataInd  := ddatabase
   Private dDataVal  := ddatabase+7300
   Private dDtCarreg := ctod("  /  /  ")
   Private dDtEntreg := ctod("  /  /  ")
   Private cString := "SC5"
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   DbSelectArea("SF4")
   SF4->( DbSetOrder(1) ) //TES
   SM4->( DbSetOrder(1) ) //Formulas mensagem
   SA3->( DbSetOrder(1) ) //Vendedores
   SB1->( DbSetOrder(1) ) //Produto
   dbSelectArea("SC6")
   DbSetorder(1)
   DbSeek(SC5->C5_FILIAL+SC5->C5_NUM)
   While SC6->(!EOF()) .and. SC6->C6_FILIAL == SC5->C5_FILIAL .and. SC6->C6_NUM == SC5->C5_NUM
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 6
         Topo2()
      Endif
      @nLin,00 PSAY SUBSTR(SC6->C6_PRODUTO,1,7)
      @nLin,10 PSAY SC6->C6_DESCRI
      @nLin,43 PSAY Transform(SC6->C6_QTDVEN,"@E 99,999,999.99")
      @nLin,60 PSAY SC6->C6_UM
      @nLin,63 PSAY Transform(SC6->C6_PRCVEN,"@E 99,999,999,999.999999")
      @nLin,87 PSAY SC6->C6_TES
      @nLin,92 PSAY SC6->C6_CF
      @nlin,100 PSAY POSICIONE("SB2",1,XFILIAL("SB2")+SC6->C6_PRODUTO,"B2_QATU") picture"@E 999,999,999.99"
      // RLC 13/05/09 -> Calculo das datas de industrializacao e validade
      SB1->( dbSeek(xFilial("SB1")+SC6->C6_PRODUTO) )
      pmDTI   := ddatabase - SB1->B1_DIASINI
      dDataInd:= Min(dDataInd,pmDTI)
      pmDTV   := dDataInd + SB1->B1_DIASFIM
      dDataVal:= MIN(dDataVal,pmDTV)
      If dDtEntreg < SC6->C6_CARREG
         dDtCarreg := SC6->C6_CARREG
         dDtEntreg := SC6->C6_ENTREG
      Endif
      nLin++
      If SF4->( DbSeek(xFilial("SF4")+SC6->C6_TES) )
         For _i := 1 to 4
            _cAux := "SF4->F4_FORM"+str(_i,1)
            If !empty(&_cAux)
               If SM4->( DbSeek(xFilial("SM4")+&_cAux) )
                  cFormula := &(SM4->M4_FORMULA)
                  cFormula := STRTRAN(cFormula,"[II/II/II]",Dtoc(dDataInd))
                  cFormula := STRTRAN(cFormula,"[FF/FF/FF]",Dtoc(dDataVal))
                  cFormula := substr(cFormula,1,100)
                  If aScan(aMensagens,alltrim(cFormula)) <= 0
                     aadd(aMensagens,alltrim(cFormula))
                  Endif
               Endif
            Endif
         Next _i
      Endif
      SC6->(dbSkip())
   EndDo
   If !Empty(SC5->C5_MENNOTA) .and. left(sc5->c5_mennota,1)<>":"  // os : indicam que ela sera usada em formulas.
      aadd(aMensagens,SC5->C5_MENNOTA)
   Endif
   If !Empty(SC5->C5_MENPAD)
      If SM4->( DbSeek(xFilial("SM4")+SC5->C5_MENPAD) )
         cFormula := &(SM4->M4_FORMULA)
         cFormula := STRTRAN(cFormula,"[II/II/II]",Dtoc(dDataInd))
         cFormula := STRTRAN(cFormula,"[FF/FF/FF]",Dtoc(dDataVal))
         cFormula := substr(cFormula,1,100)
         If aScan(aMensagens,alltrim(cFormula)) <= 0
            aadd(aMensagens,alltrim(cFormula))
         Endif
      Endif
   Endif
   For _i := 1 to 4
      _cAux := "SC5->C5_MENS"+str(_i,1)
      If !empty(&_cAux)
         If SM4->( DbSeek(xFilial("SM4")+&_cAux) )
            cFormula := &(SM4->M4_FORMULA)
            cFormula := STRTRAN(cFormula,"[II/II/II]",Dtoc(dDataInd))
            cFormula := STRTRAN(cFormula,"[FF/FF/FF]",Dtoc(dDataVal))
            cFormula := substr(cFormula,1,100)
            If aScan(aMensagens,alltrim(cFormula)) <= 0
               aadd(aMensagens,alltrim(cFormula))
            Endif
         Endif
      Endif
   Next _i
   nLin++
   @ nLin,00 PSAY repl("-",132)
   nLin++
   If nLin > 55
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 6
      Topo2()
   Endif
   If len(aMensagens) > 0
      @ nLin,00 PSAY "Mensagens: "
      nLin++
      nLin++
      For _i := 1 to len(aMensagens)
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 6
            Topo2()
         Endif
         @nLin,00 PSAY aMensagens[_i]
         nLin++
      Next _i
      nLin++
      @ nLin,00 PSAY repl("-",132)
      nLin++
   Endif
   @nLin,00 PSAY "Data Carrega"
   @nLin,30 PSAY "Data Entrega"
   @nLin,60 PSAY "Peso Liquido"
   @nLin,90 PSAY "Peso Bruto"
   nLin++
   @nLin,05 PSAY Dtoc(dDtCarreg)
   @nLin,35 PSAY Dtoc(dDtEntreg)
   @nLin,60 PSAY Transform(SC5->C5_PESOL,"@E 999,999,999.99")
   @nLin,90 PSAY Transform(SC5->C5_PBRUTO,"@E 999,999,999.99")
   nLin++
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//--------------------------------------------------------------------------------------//
Static Function Topo2()
   //=====================================================//
   //NOMEAR: CLWF002.PRW
   //NOMEFU: TOPO2()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   @nLin,00 PSAY "Numero.......: "+Alltrim(SC5->C5_NUM)+space(54)+"Data do Pedido: "+dtoc(C5_EMISSAO)
   nLin++
   IF SC5->C5_TIPO=="D"
      dbselectarea("SA2")
      dbsetorder(1)
      dbseek(xFilial("SA2")+SC5->C5_CLIENTE)
      varCodigo:=sa2->a2_cod
      varNome :=alltrim(sa2->a2_nome)
      varCidade:=alltrim(sa2->a2_mun)
      varUf  :=sa2->a2_estado
      varCnpj :=sa2->a2_cgc
   ELSE
      dbselectarea("SA1")

      dbsetorder(1)
      dbseek(xFilial("SA1")+SC5->C5_CLIENTE)
      varCodigo:=sa1->a1_cod
      varNome :=alltrim(sa1->a1_nome)
      varCidade:=alltrim(sa1->a1_mun)
      varUf  :=sa1->a1_est
      varCnpj :=TRANSFORM(sa1->a1_cgc,"@R 99.999.999/9999-99")
   ENDIF
   dbselectarea("SC5")
   @nLin,00 PSAY "Razao Social : "+varCodigo+ " - " + varNome
   nLin++
   @nLin,00 PSAY "C.N.P.J......: "+varCnpj+"              Cidade....: "+varCidade+" - "+varUf
   nLin++
   @nLin,00 PSAY "Vendedor.....: "+SC5->C5_VEND1+ " - "+Posicione("SA3",1,SC5->C5_FILIAL+SC5->C5_VEND1,"A3_NOME")
   nLin++
   @nLin,00 PSAY "Cond. Pag....: "+SC5->C5_CONDPAG+" - "+Posicione("SE4",1,xFilial("SE4")+SC5->C5_CONDPAG,"E4_DESCRI")
   @nLin, 70 PSAY "Frete : "+ IF( SC5->c5_tpfrete=="F","FOB","CIF")
   nLin++
   @nLin,00 PSAY Repl("-",132)
   nLin++
   @ nLin, 00 PSAY PADR("Cod.",10)+PADR("Descr.",33)+PADL("Quanti.",14)+"  "+PADR("Un.",4)+PADL("Valor Unitario",21)+"   "+PADR("TES",5)+;
   "CFOP      [DISPONIVEL AS "+TIME()+"]"
   nLin++
   @nLin,00 PSAY Repl("-",132)
   nLin++
Return
//*******************************************************************
User Function RASTRO
   //=====================================================//
   //NOMEAR: rl_ordcarr.prw
   //NOMEFU: RASTRO
   //INICIO: 07/10/2014
   //APL001: Rastreamento de produtos e lotes para setor de qualidade. (Elton Z./Tiago)
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1       := "Rastreamento de produtos e lotes para depto de "
   Local cDesc2       := "qualidade - relatorio personalizado. HTNUTRI"
   Local cDesc3       := "Rastreamento"
   Local cPict        := ""
   Local titulo       := "Planilha de Rastreabilidade - ( R-CLW-01/08 )"
   Local nLin         := 80
   Local Cabec1       := "Dt.Pedid  Pedido  Dt.Produ  Dt.NotaF  Nota Fisc  Produto"+SPACE(41)+"Lote        Peso NF    Peso Bala  Ticket  Cliente"+SPACE(47)+"Municipio"
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd         := {}
   Private lEnd       := .F.
   Private lAbortPrint:= .F.
   Private CbTxt      := ""
   Private limite     := 220
   Private tamanho    := "G"
   Private nomeprog   := "RASTRO"
   Private nTipo      := 15
   Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cPerg      := "RASTREAMEN"
   Private aPerg      :={}
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "RASTREAMENTO"
   Private cString    := "SD1"
   Private Filtros    :={"","",""}
   Private Totais     :={"","",""}
   dbSelectArea("SD1")
   dbSetOrder(1)
   //               1          2             3       4    5    6      7       8   9   0   1   2  3
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo  Tam Dec  Variavel   GSC def def def pre f3
   aAdd( aPerg , { "01", "Do Dia .....?" , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","" ,"" ,"" ,0  ,"" })
   aAdd( aPerg , { "02", "Ate o Dia...?" , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","" ,"" ,"" ,0  ,"" })
   aAdd( aPerg , { "03", "Do Cliente..?" , "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G","" ,"" ,"" ,0  ,"SA1" })
   aAdd( aPerg , { "04", "Do Produto..?" , "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G","" ,"" ,"" ,0  ,"SB1" })
   aAdd( aPerg , { "05", "Lote........?" , "mv_ch5", "C",  10, 0 ,"MV_PAR05","G","" ,"" ,"" ,0  ,"" })
   aAdd( aPerg , { "06", "Nota Fiscal.?" , "mv_ch6", "C",  9 , 0 ,"MV_PAR06","G","" ,"" ,"" ,0  ,"" })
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
   aadd(Filtros,"Filtros Aplicados neste Relatório")
   aadd(Filtros,"---------------------------------")
   aadd(Filtros,"Data de Expedição entre "+dtoc(mv_par01)+" e "+dtoc(mv_par02))
   aadd(Filtros,"Cliente.....: "+if(empty(mv_par03),"Todos",sa1->a1_cod+" "+sa1->a1_nome))
   aadd(Filtros,"Produto.....: "+if(empty(mv_par04),"Todos",sb1->b1_cod+" "+LEFT(sb1->b1_ESPECIF,30)))
   aadd(Filtros,"Lote........: "+if(empty(mv_par05),"Todos",mv_par05))
   aadd(Filtros,"Nota Fiscal.: "+if(empty(mv_par06),"Todos",mv_par06))
   aadd(Filtros,"---------------------------------")
   aadd(Totais,"Totais deste Relatório")
   aadd(Totais,"---------------------------------")
   aadd(Totais,"Quantidade total relatada: ")
   aadd(Totais,"Peso Acumulado Cfe. NF...: ")
   aadd(Totais,"Peso Acumulado Cfe. Balan: ")
   aadd(Totais,"")
   aadd(Totais,"")
   aadd(Totais,"---------------------------------")
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunRastro(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//**************************************************************************
Static Function RunRastro(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   cQuery:="SELECT D2_EMISSAO, D2_LOTECTL, D2_COD, D2_QUANT, D2_CLIENTE, D2_DOC, D2_SERIE, D2_PEDIDO, "
   cQuery+="  C5_NUM, C5_TICKET, C5_EMISSAO, A1_NOME, A1_MUN, D2_PESO, MIN(D3_EMISSAO) AS INIPROD, B1_ESPECIF, ZBB_PESOLQ"
   cQuery+=" FROM SD2010 D2"
   cQuery+="  INNER JOIN SC5010 C5 ON (C5_NUM=D2_PEDIDO AND C5_FILIAL=D2_FILIAL AND C5.D_E_L_E_T_=' ')"
   cQuery+="  INNER JOIN SA1010 A1 ON (A1_COD=D2_CLIENTE AND A1.D_E_L_E_T_=' ')"
   cQuery+="  INNER JOIN SB1010 B1 ON (B1_COD=D2_COD AND B1_FILIAL='"+xFilial("SB1")+"' AND B1.D_E_L_E_T_=' ')"
   cQuery+="  INNER JOIN SF4010 F4 ON (F4_CODIGO=D2_TES AND F4_FILIAL=D2_FILIAL AND F4.D_E_L_E_T_=' ')"
   cQuery+="  LEFT JOIN SD3010 D3 ON (D2_FILIAL=D3_FILIAL AND D2_LOTECTL=D3_LOTECTL AND D2_COD=D3_COD AND D3_CF='PR0' AND D2_EMISSAO>=D3_EMISSAO)"
   cQuery+="  LEFT JOIN ZBB010 ZBB ON  (C5_TICKET=ZBB_TCK)"
   cQuery+=" WHERE D2_FILIAL='"+xFilial("SD2")+"'"
   cQuery+="  AND D2_EMISSAO>='"+dtos(mv_par01)+"'"
   cQuery+="  AND D2_EMISSAO<='"+dtos(mv_par02)+"'"
   if !empty(mv_par03)
      cQuery+="  AND D2_CLIENTE='"+MV_PAR03+"'"
   endif
   if !empty(MV_PAR04)
      cQuery+="  AND D2_COD='"+MV_PAR04+"'"
   endif
   if !empty(MV_PAR05)
      cQuery+="  AND D2_LOTECTL='"+MV_PAR05+"'"
   endif
   if !empty(MV_PAR06)
      cQuery+="  AND D2_DOC='"+MV_PAR06+"'"
   endif
   cQuery+="  AND D2.D_E_L_E_T_=' '"
   cQuery+="  AND F4_ESTOQUE='S'"
   cQuery+=" GROUP BY D2_EMISSAO, D2_LOTECTL, D2_COD, D2_QUANT, D2_CLIENTE, D2_DOC, D2_SERIE, D2_PEDIDO,
   cQuery+="   C5_NUM, C5_TICKET, C5_EMISSAO, A1_NOME, A1_MUN, D2_PESO, B1_ESPECIF, ZBB_PESOLQ"
   cQuery+=" ORDER BY C5_EMISSAO, D2_EMISSAO, D2_DOC, D2_COD, D2_LOTECTL"
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   SetRegua(RecCount())
   dbGoTop()
   acquant :=0
   acbal  :=0
   acpeso :=0
   utck     :=0
   While !EOF()
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin,001 psay stod(tmp->c5_emissao)
      @nlin,011 psay tmp->c5_num
      @nlin,019 psay stod(tmp->iniprod)
      @nlin,029 psay stod(tmp->d2_emissao)
      @nlin,039 psay tmp->d2_doc
      @nlin,050 psay tmp->d2_cod+" "+LEFT(tmp->b1_ESPECIF,30)
      @nlin,098 psay tmp->d2_lotectl
      @nlin,111 psay tmp->d2_peso*tmp->d2_quant picture "@E 99,999"
      if utck<>tmp->c5_ticket
         @nlin,123 psay tmp->zbb_pesolq picture "@E 99,999"
         @nlin,132 psay tmp->c5_ticket picture "999999"
      endif
      @nlin,140 psay tmp->d2_cliente+" "+left(tmp->a1_nome,45)+" "+tmp->a1_mun
      if utck<>tmp->c5_ticket // registra somente uma ocorrencia de cada ticket
         utck:=tmp->c5_ticket
         acbal  :=acbal+tmp->zbb_pesolq
      endif
      acquant :=acquant+tmp->d2_quant
      acpeso :=acpeso+(tmp->d2_peso*tmp->d2_quant)
      //          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
      //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
      // Dt.Pedid  Pedido  Dt.Produ  Dt.NotaF  Nota Fisc  Produto                                         Lote        Peso NF    Peso Bala  Ticket  Cliente                                               Municipio
      // 88/88/88  123456  88/88/88  88/88/88  123456789  123456789012345 123456789012345678901234567890  1234567890   99,999      99,999   123456  123456 123456789012345678901234567890123456789012345  1234567890123456789012345
      nLin := nLin + 1
      dbSkip()
   EndDo
   Totais[6]:=totais[6]+transform(acquant,"999,999,999")
   Totais[7]:=totais[7]+transform(acpeso ,"999,999,999")
   Totais[8]:=totais[8]+transform(acbal  ,"999,999,999")
   for i:=1 to len(Filtros)
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin,010 psay filtros[i]
      @nlin,100 psay totais[i]
      nLin := nLin + 1
   next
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
//*****************************************************************************************
User Function FATPORPAIS
   Local cDesc1         := "Relação de faturamento por país para "
   Local cDesc2         := "Análise de desempenho de vendas. - HTNUTRI"
   Local cDesc3         := "FATURAMENTO POR PAIS"
   Local cPict          := ""
   Local titulo        := "FATURAMENTO POR PAIS"
   Local nLin          := 80
   Local Cabec1        := "     Emissao                  Produto                          Peso Total    Unit R$      Unit US$     R$/US$    Total R$         Pais                          Cliente"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 220
   Private tamanho      := "G"
   Private nomeprog     := "FATPORPAIS"
   Private nTipo        := 15
   Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "FATPORPAIS"
   Private aPerg   :={}
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "FATPORPAIS"
   Private cString   := "SD2"
   dbSelectArea("SD2")
   dbSetOrder(1)
   //               1          2             3       4    5    6      7       8   9   0   1   2  3
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo  Tam Dec  Variavel   GSC def def def pre f3
   aAdd( aPerg , { "01", "Do Dia .....?" , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","" ,"" ,"" ,0  ,"" })
   aAdd( aPerg , { "02", "Ate o Dia...?" , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","" ,"" ,"" ,0  ,"" })
   aAdd( aPerg , { "03", "Do Cliente..?" , "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G","" ,"" ,"" ,0  ,"SA1" })
   aAdd( aPerg , { "04", "Do Produto..?" , "mv_ch4", "C",  15, 0 ,"MV_PAR04","G","" ,"" ,"" ,0  ,"SB1" })
   aAdd( aPerg , { "05", "Até Produto.?" , "mv_ch5", "C",  15, 0 ,"MV_PAR05","G","" ,"" ,"" ,0  ,"SB1" })
   aAdd( aPerg , { "06", "Do Pais.....?" , "mv_ch6", "C",  3 , 0 ,"MV_PAR06","G","" ,"" ,"" ,0  ,"SYA" })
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
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunRepPais(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RunRepPais(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   dbSelectArea(cString)
   dbSetOrder(1)
   cQuery:="SELECT D2_DOC, D2_EMISSAO, D2_QUANT*D2_PESO AS PESO, D2_PRCVEN AS REAIS, D2_PRCVEN/C6_PRCVEN AS COTACAO, D2_TOTAL, D2_CLIENTE, D2_SERIE, D2_PEDIDO"
   cQuery+=" ,D1_DOC, D1_SERIE, D1_CF, D1_QUANT, D1_VUNIT, D1_TOTAL, (D1_QUANT*B1_PESO) AS PESODEV, D1_NFORI, D1_SERIORI, D1_FILIAL, D2_VALFRE, D2_SEGURO, D2_DESPESA"
   cQuery+=" ,B1_ESPECIF, C6_PRCVEN AS DOLAR, YA_CODGI, YA_DESCR, A1_NOME"
   cQuery+=" FROM SD2010 D2"
   cQuery+=" INNER JOIN SA1010 A1 ON (D2_CLIENTE=A1_COD AND A1.D_E_L_E_T_=' ')"
   cQuery+=" INNER JOIN SB1010 B1 ON (D2_COD=B1_COD AND B1_FILIAL='"+xFilial("SB1")+"' AND B1.D_E_L_E_T_=' ')"
   cQuery+=" LEFT JOIN SD1010 D1 ON (D2_FILIAL=D1_FILIAL AND D2_DOC=D1_NFORI AND D2_SERIE=D1_SERIORI AND D2_COD=D1_COD AND D1.D_E_L_E_T_=' ')"
   cQuery+=" LEFT JOIN SYA010 YA ON (A1_PAIS=YA_CODGI AND YA.D_E_L_E_T_=' ')"
   cQuery+=" LEFT JOIN SC6010 C6 ON (D2_PEDIDO=C6_NUM AND D2_FILIAL=C6_FILIAL AND D2_ITEMPV=C6_ITEM AND C6.D_E_L_E_T_=' ')"
   cQuery+=" WHERE D2_FILIAL='"+cFilAnt+"'"
   cQuery+=" AND D2_CF<'7200'"
   cQuery+=" AND D2_EMISSAO>='"+dtos(mv_par01)+"' AND D2_EMISSAO<='"+dtos(mv_par02)+"'"
   if !empty(mv_par03)
      cQuery+=" AND D2_CLIENTE='"+mv_Par03+"'"
   endif
   cQuery+=" AND D2_COD>='"+mv_par04+"' AND D2_COD<='"+mv_par05+"'"
   cQuery+=" AND D2.D_E_L_E_T_=' '"
   cQuery+=" AND A1_PAIS<>'105'"
   cQuery+=" AND A1_PAIS<>''"
   if !empty(mv_par06)
      cQuery+=" AND A1_PAIS='"+mvPar_06+"'"
   endif
   cQuery+=" ORDER BY A1_PAIS, A1_NOME, D2_EMISSAO, D2_DOC"
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   SetRegua(RecCount())
   dbGoTop()
   totcli:=0
   totpai:=0
   totger:=0
   clicod:=tmp->d2_cliente
   paicod:=tmp->ya_codgi
   aDev:={}
   While !EOF()
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      vvalitem:=tmp->d2_total+(tmp->d2_seguro+tmp->d2_valfre+tmp->d2_despesa)
      @nlin,005 psay stod(tmp->d2_emissao)
      @nlin,016 psay tmp->D2_DOC
      @nlin,030 psay LEFT(tmp->b1_ESPECIF,30)
      @nlin,063 psay tmp->PESO     picture "@E 999,999,999"
      @nlin,077 psay tmp->reais      picture "@E 999,999.99"
      @nlin,090 psay tmp->dolar      picture "@E 999,999.99"
      @nlin,103 psay tmp->cotacao    picture "@E 999.999"
      @nlin,113 psay vvalItem    picture "@E 999,999,999.99"
      @nlin,130 psay tmp->ya_descr
      @nlin,160 psay tmp->a1_nome
      totcli+=vvalitem
      totpai+=vvalitem
      totger+=vvalitem
      if !empty(tmp->d1_doc)
         aadd(aDev, {tmp->d2_doc,tmp->d1_doc,LEFT(tmp->b1_ESPECIF,30), tmp->pesodev, tmp->reais, tmp->dolar, tmp->cotacao, tmp->d1_total, tmp->ya_descr, tmp->a1_nome})
         totcli-=tmp->d1_total
         totpai-=tmp->d1_total
         totger-=tmp->d1_total
      endif
      //          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
      //012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
      //     Emissao          Produto                          Quantidade    Unit R$      Unit US$     R$/US$    Total R$         Pais                          Cliente
      //     88/88/88                 HT ADL 300 +M 25KG CLW VALV GR   999,999,999   999,999.99   999,999.99   999.999   999,999,999.99   REPUBLICA DOMINICANA          12345678901234567890123456789012345678901234567890
      nLin := nLin + 1
      dbselectarea("TMP")
      dbSkip()
      if clicod<>tmp->d2_cliente .or. eof()
         if len(aDev)>0
            for e:=1 to len(aDev)
               @nlin,005 psay aDev[e][1]
               @nlin,016 psay aDev[e][2]
               @nlin,030 psay aDev[e][3]
               @nlin,063 psay aDev[e][4] picture "@E 999,999,999"
               @nlin,077 psay aDev[e][5] picture "@E 999,999.99"
               @nlin,090 psay aDev[e][6] picture "@E 999,999.99"
               @nlin,103 psay aDev[e][7] picture "@E 999.999"
               @nlin,113 psay aDev[e][8]*-1 picture "@E 999,999,999.99"
               @nlin,130 psay aDev[e][9]
               @nlin,160 psay aDev[e][10]
               nlin+=1
               If nLin > 55
                  Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                  nLin := 8
               Endif
            next
         ENDIF
         aDev:={}
         @nlin,063 psay "Total do Cliente...: "
         @nlin,113 psay totcli  picture "@E 999,999,999.99"
         @nlin,130 psay "(inclui frete e seguro)"
         totcli:=0
         clicod:=tmp->d2_cliente
         nlin:=nlin+1
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
         Endif
      endif
      if paicod<>tmp->ya_codgi .or. eof()
         @nlin,063 psay "Total do Pais......: "
         @nlin,113 psay totpai  picture "@E 999,999,999.99"
         @nlin,130 psay "(inclui frete e seguro)"
         totpai:=0
         paicod:=tmp->ya_codgi
         for i:=1 to 2
            nlin:=nlin+1
            If nLin > 55
               Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
               nLin := 8
            Endif
         next
      endif
   EndDo
   @nlin,063 psay "TOTAL GERAL..........: "
   @nlin,113 psay totger  picture "@E 999,999,999.99"
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
