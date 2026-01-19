//{HT} ================================================================================
//{HT} 000029 = USER Function HFINR610()
//{HT} 000046 = USER Function HELR610R3()
//{HT} 000124 = USER Function hHELR610R3()
//{HT} 000202 = Static Function FA610Imp(lEnd,wnRel,cString)
//{HT} 000901 = STATIC Function GRAVACOM(nX,lPVen,nChvFat,cVend)
//{HT} 000951 = STATIC Function ImpSub610(nValTit,nComEnt,nComVen,nValBas,nPorc,nVendComis,nIrEnt,nIrVen,nVendIr,nCount, aColu, nFreteVend)
//{HT} 001013 = STATIC Function ImpTot610(nTotTit,nTotEnt,nTotVen,nTotBas,nTotComis,nTotIrE,;
//{HT} 001077 = USER Function HF610ComPg(aBases,cChaveSE3,nBases,cTipo,cParcela,nValorFat,nBaseCom,nComissao,nFreteInc)
//{HT} ================================================================================
//#INCLUDE "FINR610.CH"
#INCLUDE "PROTHEUS.CH"
#DEFINE CRLF CHR(13)+CHR(10)
#DEFINE PREFIXO   1
#DEFINE TITULO   2
#DEFINE PARCELA   3
#DEFINE COD_CLI   4
#DEFINE LOJA   5
#DEFINE NOME_CLI  6
#DEFINE DT_EMIS   7
#DEFINE DT_VENC   8
#DEFINE VAL_TIT   9
#DEFINE COM_EMISS  10
#DEFINE COM_BAIXA  11
#DEFINE VAL_BASE  12
#DEFINE PERC   13
#DEFINE VAL_COMIS  14
#DEFINE PARC   15
USER Function HFINR610()
   //=====================================================//
   //MODULO: FIN
   //NOMEAR: HFINR610.PRX
   //NOMEFU: HFINR610
   //INICIO: 01/01/11
   //APL001: Relatorio de previsao de comissoes
   //TABELA:
   //CHM001: Menu principal (financeiro)
   //DEP001: HelR610R3()
   //PAR001:
   //ALT001:
   //=====================================================//
   // CHAMADO DE MENU PRINCIPAL
   U_HELR610R3()
Return
USER Function HELR610R3()
   //=====================================================//
   //NOMEAR: HFINR610.PRX
   //NOMEFU: HELR610R3()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Define Variaveis                                             ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   LOCAL wnrel
   LOCAL cString :="SE1"
   LOCAL cDesc1  :=OemToAnsi( "Este relatorio ira emitir a Previsao das" )
   LOCAL cDesc2  :=OemToAnsi( "Comissoes a Serem pagas." )
   LOCAL cDesc3  :=""
   PRIVATE titulo  := "Previsao de Comissoes"
   PRIVATE cabec1
   PRIVATE cabec2
   PRIVATE aReturn := { OemToAnsi("Zebrado"),1,OemToAnsi("Administracao"),2,2,1,"",1}
   PRIVATE nomeprog:= "FINR610"
   PRIVATE tamanho := "G"
   PRIVATE aLinha  := { },nLastKey := 0
   PRIVATE cPerg   :="FIN610"
   pergunte("FIN610",.F.)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Vari veis utilizadas para parametros                         ?
   //?mv_par01         // Do Vendedor                              ?
   //?mv_par02         // At‚ o Vendedor                           ?
   //?mv_par03         // Vencto de                                ?
   //?mv_par04         // Vencto At‚                               ?
   //?mv_par05         // Qual Moeda                               ?
   //?mv_par06         // Da emiss„o                               ?
   //?mv_par07         // At‚ a emiss„o                            ?
   //?mv_par08         // Comiss„o Zero                            ?
   //?mv_par09         // Considera P.Venda                        ?
   //?mv_par10         // Abate IR Comiss                          ?
   //?mv_par11         // Outras Moedas                            ?
   //?mv_par12         // Salta Pagina por Vendedor                ?
   //?mv_par13         // Nome cliente           ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Envia controle para a fun‡„o SETPRINT                        ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   wnrel:="FINR610"
   wnrel:= SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,"",.F.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   RptStatus({|lEnd| Fa610Imp(@lEnd,wnRel,cString)},Titulo)
Return
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±?
//±±?un‡„o    ?FA610Imp ?Autor ?Paulo Boschetti       ?Data ?13.07.93 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±?
//±±?escri‡„o ?Previs„o de Comiss”es                                      ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?intaxe   ?FA610Imp(lEnd,wnRel,cString)                               ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?arametros?lEnd    - A‡? do Codeblock                                ³±?
//±±?         ?wnRel   - T?ulo do relat?io                              ³±?
//±±?         ?cString - Mensagem                                         ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?Uso      ?Gen‚rico                                                   ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
///*/
USER Function hHELR610R3()
   //=====================================================//
   //NOMEAR: HFINR610.PRX
   //NOMEFU: HHELR610R3()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Define Variaveis                                             ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   LOCAL wnrel
   LOCAL cString :="SE1"
   LOCAL cDesc1  :=OemToAnsi( "Este relatorio ira emitir a Previsao das" ) // "Este relatorio ir  emitir a Previs„o das"
   LOCAL cDesc2  :=OemToAnsi( "Comissoes a Serem pagas." ) // "Comiss”es a Serem pagas."
   LOCAL cDesc3  :=""
   PRIVATE titulo  := "Previsao de Comissoes" //"Previsao de Comissoes"
   PRIVATE cabec1
   PRIVATE cabec2
   PRIVATE aReturn := { OemToAnsi("Zebrado"),1,OemToAnsi("Administracao"),2,2,1,"",1} //"Zebrado"### //"Administracao"
   PRIVATE nomeprog:= "FINR610"
   PRIVATE tamanho := "G"
   PRIVATE aLinha  := { },nLastKey := 0
   PRIVATE cPerg   :="FIN610"
   pergunte("FIN610",.F.)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Vari veis utilizadas para parametros                         ?
   //?mv_par01         // Do Vendedor                              ?
   //?mv_par02         // At‚ o Vendedor                           ?
   //?mv_par03         // Vencto de                                ?
   //?mv_par04         // Vencto At‚                               ?
   //?mv_par05         // Qual Moeda                               ?
   //?mv_par06         // Da emiss„o                              ?
   //?mv_par07         // At‚ a emiss„o                            ?
   //?mv_par08         // Comiss„o Zero                            ?
   //?mv_par09         // Considera P.Venda                        ?
   //?mv_par10         // Abate IR Comiss                          ?
   //?mv_par11         // Outras Moedas                            ?
   //?mv_par12         // Salta Pagina por Vendedor                ?
   //?mv_par13         // Nome cliente           ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Envia controle para a fun‡„o SETPRINT                        ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   wnrel:="FINR610"
   wnrel:= SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho,"",.F.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   RptStatus({|lEnd| Fa610Imp(@lEnd,wnRel,cString)},Titulo)
Return
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±?
//±±?un‡„o    ?FA610Imp ?Autor ?Paulo Boschetti       ?Data ?13.07.93 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±?
//±±?escri‡„o ?Previs„o de Comiss”es                                      ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?intaxe   ?FA610Imp(lEnd,wnRel,cString)                               ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?arametros?lEnd    - A‡? do Codeblock                                ³±?
//±±?         ?wnRel   - T?ulo do relat?io                              ³±?
//±±?         ?cString - Mensagem                                         ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?Uso      ?Gen‚rico                                                   ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
///*/
Static Function FA610Imp(lEnd,wnRel,cString)
   //=====================================================//
   //NOMEAR: HFINR610.PRX
   //NOMEFU: FA610IMP(LEND,
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   LOCAL CbTxt,CbCont
   LOCAL tamanho :="G"
   LOCAL aCampos :={}
   LOCAL cVendAnt:=Space(6)
   LOCAL nComissao := 0.00
   Local nFreteInc := 0.00
   LOCAL nValTit  := 0.00
   LOCAL nComEnt  := 0.00
   LOCAL nComVen  := 0.00
   LOCAL nValBas  := 0.00
   LOCAL nPorc    := 0.00
   LOCAL nVendComis:= 0.00
   Local nFreteVend:= 0.00
   LOCAL nTotTit  := 0.00
   LOCAL nTotEnt  := 0.00
   LOCAL nTotVen  := 0.00
   LOCAL nTotBas  := 0.00
   LOCAL nTotComis := 0.00
   Local nTotFrete := 0.00
   LOCAL lFirst := .T.
   LOCAL lPVen  := .F.  // Flag diferenciador de pedido de venda
   LOCAL aParcelas := {} // Array das comissoes (geral)
   LOCAL aParcItem := {} // Array das comissoes (item)
   LOCAL nVendSC5  := 0  // Codigo do vendedor no pedido
   LOCAL nComiSC5  := 0  // Percentual Comissao no pedido
   LOCAL nComiSC6  := 0  // Percentual comissao no item do pedido
   LOCAL nPerComE  := 0  // Percentual comissao na emissao vendedor
   LOCAL nPerComB := 0 // Percentual comissao na Baixa vendedor
   LOCAL nRegSC6 := 0 // Registro do item de pedido
   LOCAL nQtdItem  := 0  // Quantidade de produtos nao entregues
   LOCAL nPercItem := 0  // Percentual a ser usado (pedido ou item)
   LOCAL nVlTotPed := 0  // Valor total do pedido nao entregue
   LOCAL nIrEnt := 0 // Ir na Emissao
   LOCAL nIrVen := 0 // Ir na Baixa
   LOCAL nVendIr := 0 // total de Ir do vendedor
   LOCAL nTotIrE := 0 // Total geral de IR na emissao
   LOCAL nTotIrB := 0 // Total geral de IR na Baixa
   LOCAL nTotIrVen := 0  // Total geral de IR do relatorio
   LOCAL nTotPorc  := 0  // Percentual medio de comissoes do relatorio
   LOCAL nTotCount := 0
   LOCAL nCount := 0
   LOCAL nTotAbat  := 0
   LOCAL aTam  := {}
   LOCAL aColu  := {}
   LOCAL nValMinRet:= 0   // Valor minimo para retencao do IR
   Local nMoedaBco :=1, dDataConv
   Local cTipo
   Local cParcela
   Local cPrefixo
   Local cNum
   Local cTipoFat
   Local nBaseCom
   Local nValorFat
   Local nCond
   Local JX
   Local nIrrItem  := 0
   Local nInsItem  := 0
   Local nPisItem  := 0
   Local nCofItem  := 0
   Local nCslItem  := 0
   Local nIcmItem  := 0
   Local nIssItem  := 0
   Local nSolItem  := 0
   Local nRecOri := 0
   Local nItem  := 0
   Local nTotImp := 0
   Private nDecs   := MsDecimais(mv_par05)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Variaveis utilizadas para Impressao do Cabecalho e Rodape    ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cbtxt    := SPACE(10)
   cbcont   := 0
   li       := 80
   m_pag    := 1
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Define array para arquivo de trabalho                        ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aTam:=TamSX3("E1_VEND1")
   AADD(aCampos,{ "CODIGO" ,"C",aTam[1],aTam[2] } )
   AADD(aCampos,{ "CHAVE"  ,"C",10,0 } )
   AADD(aCampos,{ "NVEND"  ,"N",01,0 } )
   AADD(aCampos,{ "PVEND"  ,"C",01,0 } )
   AADD(aCampos,{ "CHVFAT" ,"N",10,0 } )
   aTam := TamSX3("E1_CLIENTE")
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Cria arquivo de Trabalho                                     ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cNomArq := CriaTrab(aCampos)
   dbUseArea( .T.,, cNomArq, "Trb", if(.F. .OR. .F., !.F., NIL), .F. )
   IndRegua("TRB",cNomArq,"CODIGO+CHAVE",,,OemToAnsi("Selecionando Registros..."))
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Defini‡„o dos cabe‡alhos                                     ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   titulo+=  OemToAnsi(" em ")+GetMV("MV_MOEDA"+Str(mv_par05,1))
   _cCAB1 := "PRF TITULO       PRC CODIGO               LJ   NOME                 DATA DE    DATA               VALOR      COMISSAO      COMISSAO    VALOR BASE %COMIS   VALOR TOTAL P/T           FRETE "
   _cCAB2 := "    PEDIDO           CLIENTE                                        EMISSAO    VENCTO            TITULO     P/EMISSAO       P/BAIXA      P/ BAIXA  TOTAL   DA COMISSAO               INC   "
   //  ppp ttttttttt                                                                                                                                                            999,999,999.99
   //  0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   //            1         2         3         4         5         6         7         8         9        100       110       120       130       140       150       160       170       180       190       200
   _cCAB3 := "PRF TITULO       PRC CODIGO LJ NOME                 DATA DE    DATA               VALOR      COMISSAO      COMISSAO    VALOR BASE %COMIS   VALOR TOTAL P/T           FRETE "
   _cCAB4 := "    PEDIDO           CLIENTE                        EMISSAO    VENCTO            TITULO     P/EMISSAO       P/BAIXA      P/ BAIXA  TOTAL   DA COMISSAO               INC   "
   //                                                                                                                                                              999,999,999.99
   //  01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   //            1         2         3         4         5         6         7         8         9        100       110       120       130       140       150       160       170       180
   cabec1:= IIF(aTam[1] > 6, _cCAB1,_cCAB3) // "PRF TITULO       PRC CODIGO               TD   NOMBRE               FCH. DE    FCH.               VALOR      COMISION      COMISION    VALOR BASE %COMIS   VALOR TOTAL P/T   FRETE  "
   cabec2:= IIF(aTam[1] > 6, _cCAB2,_cCAB4) // "    PEDIDO           CLIENTE                                        EMISION    VENCTO            TITULO     P/ EMISION       P/ BAJA      P/ BAJA  TOTAL   DE COMISION       INC    "
   //  01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   //            1         2         3         4         5         6         7         8         9        100       110       120       130       140       150       160       170       180
   dbSelectarea("TRB")
   dbSetOrder(1)
   dbGoTop()
   dbSelectarea("SE1")
   dbsetOrder(7)
   SetRegua(Reccount())
   dbSeek(xFilial("SE1")+DtoS(mv_par03),.T.)
   While SE1->(!Eof()) .and. xFilial("SE1") == SE1->E1_FILIAL .and. SE1->E1_VENCREA <= mv_par04
      lPVen := .F.
      IF lEnd
         @PROW()+1,001 PSAY "CANCELADO PELO OPERADOR"
         Exit
      Endif
      IncRegua()
      If E1_TIPO $ MVABATIM
         dbSkip()
         Loop
      Endif
      If ( E1_SALDO == 0  .and. Empty(SE1->E1_FATURA) ) .or. AllTrim(SE1->E1_FATURA) == "NOTFAT"
         dbSkip()
         Loop
      Endif
      If E1_EMISSAO < mv_par06 .or. E1_EMISSAO > mv_par07
         dbSkip()
         Loop
      Endif
      // Despreza registros de outra moeda se escolhido nao imprimir
      If mv_par11 == 2 .AND. E1_MOEDA != mv_par05
         dbSkip()
         Loop
      Endif
      For JX:=1 TO 5
         nx := Str(JX,1)
         IF !EMPTY(E1_VEND&nx.)
            If E1_VEND&nx. >= mv_par01 .and. E1_VEND&nx. <= mv_par02
               If !Empty(SE1->E1_FATURA) .And. (AllTrim(SE1->E1_FATURA) <> "NOTFAT")
                  aAreaSE1 := GetArea()
                  cCliente := E1_CLIENTE  //Declarar variaveis
                  cLoja    := E1_LOJA
                  cFatura  := E1_FATURA
                  cFatPref := E1_FATPREF
                  cVend    := E1_VEND&nx
                  nChvFat  := SE1->(Recno())
                  SE1->(dbSetOrder(1))
                  SE1->(dbGotop())
                  cChaveSE1 := xFilial("SE1") + cFatPref + cFatura
                  SE1->(dbSeek(cChaveSE1))
                  While(cChaveSE1 == xFilial("SE1") + E1_PREFIXO + E1_NUM)
                     If SE1->E1_VENCREA >= mv_par03 .And. SE1->E1_VENCREA <= mv_par04
                        If AllTrim(E1_FATURA) == "NOTFAT" .And. E1_SALDO > 0
                           GravaCom(nX,lPVen,nChvFat,cVend)
                        Endif
                     Endif
                     SE1->(DbSkip())
                  EndDo
                  RestArea(aAreaSE1)
               Else
                  GravaCom(nX,lPVen)
               Endif
            Endif
         Endif
      Next
      SE1->(dbSkip())
   Enddo
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Verifica se considera pedidos de venda                       ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If mv_par09 == 1  // Considera Ped. Venda
      lPVen := .T.
      dbSelectarea("SC5")
      dbsetOrder(2)
      SetRegua(Reccount())
      dbSeek(cFilial+DtoS(mv_par03),.T.)
      While !Eof() .and. cFilial == C5_FILIAL .and. C5_EMISSAO <= mv_par04
         IF lEnd
            @PROW()+1,001 PSAY "CANCELADO PELO OPERADOR" // "CANCELADO PELO OPERADOR"
            Exit
         Endif
         IncRegua()
         If C5_EMISSAO < mv_par06 .or. C5_EMISSAO > mv_par07
            dbSkip()
            Loop
         Endif
         For JX:=1 TO 5  // grava vendedores no arq TRB
            nx := Str(JX,1)
            IF !EMPTY(C5_VEND&nx.)
               If C5_VEND&nx. >= mv_par01 .and. C5_VEND&nx. <= mv_par02
                  GravaCom(nX,lPVen)
               End
            End
         next
         dbSkip()
      Enddo
   Endif
   dbSelectarea("TRB")
   dbGotop()
   SetRegua(RecCount())
   While !Eof()
      lFirst  := .T.
      cVendAnt:= CODIGO
      nCount := 0
      While !Eof() .and. cVendAnt == CODIGO
         IF lEnd
            @PROW()+1,001 PSAY "CANCELADO PELO OPERADOR" // "CANCELADO PELO OPERADOR"
            Exit
         Endif
         IncRegua()
         nComissao := 0
         nFreteInc := 0
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //?Verifica se a previsao sera calculada por titulo ja gerado   ?
         //?ou pedido de vendas.                                         ?
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If TRB->PVEND == "N"
            dbSelectArea("SE1")
            dbSetOrder(1)
            If TRB->CHVFAT > 0
               dbGOTO(TRB->CHVFAT)
            Else
               dbGoTo(Val(TRB->CHAVE))
            Endif
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //?Calculo Bases, valores e percentuais de comissao.            ?
            //?Constituicao de aBases{} retornada por FA440COMIS()          ?
            //?Coluna 01    Vendedor                                   ?
            //?Coluna 02    Valor do Titulo                             ?
            //?Coluna 03    Base Comissao Emissao                       ?
            //?Coluna 04    Base Comissao Baixa                           ?
            //?Coluna 05    Comissao Emissao            ?
            //?Coluna 06    Comissao Baixa                                  ?
            //?Coluna 07    % Total da comissao                             ?
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            aBases    := Fa440Comis(SE1->(Recno()),.F.,.T.)
            nBases   := aScan(aBases,{|x| x[1] == TRB->CODIGO })
            nFreteInc := SE1->E1_FRTINC
            SE3->( dbSetOrder(3) )
            If  TRB->CHVFAT > 0 .And. aBases[nBases][7] == 0 .And.; // Existe mais de um percentual de comissao (comissao por produto)
               !SE3->( MsSeek( xFilial("SE3") + aBases[nBases,1]+SE1->(E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM) ) ) // Nao eh comissao realizada
               // Recalcula bases pelo total da nota de saida, sem considerar parcelas geradas.
               aBases := Fa440Comis(SE1->(Recno()),.F.,.T.,,.F./*Nao calcula por parcelas*/)
            EndIf
            If TRB->CHVFAT > 0
               dbGoTo(Val(TRB->CHAVE))
            Endif
            If nBases = 0
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //?Caso vendedor n„o seja encontrado...           ?
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               dbSelectArea("TRB")
               dbSkip()
               LOOP
            Endif
            aBases[nBases][2] := SE1->E1_VLCRUZ
            If TRB->CHVFAT > 0
               aBases[nBases][4] := SE1->E1_VALOR
               If aBases[nBases][7] > 0
                  aBases[nBases][6] := SE1->E1_VALOR * (aBases[nBases][7]/100)
               EndIf
            Endif
            cChaveSE3 := aBases[nBases,1]+SE1->(E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM)
            cTipo   := SE1->E1_TIPO
            cParcela  := SE1->E1_PARCELA
            nBaseCom  := SE1->&("E1_BASCOM"+Str(TRB->NVEND,1)) // Utilizado para estornar a base de comissao do titulo
            nComissao := (SE1->&("E1_COMIS"+Str(TRB->NVEND,1))/100)*nBaseCom // Utilizado para estornar o valor da comissao do titulo
            If !Empty(SE1->E1_FATURA) .And. AllTrim(SE1->E1_FATURA) != "NOTFAT"
               cTipoFat := SE1->E1_TIPOFAT
               // Localiza o titulo de fatura, pois no SE3 eh gerado o titulo de fatura
               // para verificar as comissoes que ja foram pagas.
               SE1->(MsSeek(xFilial("SE1")+E1_FATPREF+E1_FATURA)) // Localiza o titulo de fatura
               cPrefixo := SE1->E1_PREFIXO
               cNum    := SE1->E1_NUM
               // Processar todas as parcelas da fatura gerada e verificar se a comissao
               // para a parcela nao foi paga.
               While xFilial("SE1")+SE1->(E1_PREFIXO+E1_NUM) == xFilial("SE1")+cPrefixo+cNum .And.;
                  SE1->(!Eof())
                  If SE1->E1_TIPO == cTipoFat
                     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                     //?Verificar comissoes ja pagas                                 ?
                     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                     cChaveSE3  := aBases[nBases,1]+SE1->(E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM)
                     cTipo    := SE1->E1_TIPO
                     cParcela := SE1->E1_PARCELA
                     nValorFat  := SE1->E1_VLCRUZ
                     nFreteInc := SE1->E1_FRTINC
                     alert(SE1->E1_FRTINC)
                     U_HF610ComPg(@aBases,cChaveSE3,nBases,cTipo,cParcela,nValorFat,nBaseCom,nComissao)
                  Endif
                  SE1->(DbSkip())
               End
               dbSelectArea("SE1")
               dbSetOrder(1)
               dbGOTO(Val(TRB->CHAVE))
            Else
               U_HF610ComPg(@aBases,cChaveSE3,nBases,cTipo,cParcela,SE1->E1_VLCRUZ,nBaseCom,nComissao)
            Endif
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //?Caso percentual de comissao seja retornado == a zero, devo   ?
            //?calcular a media (Faturamento com comissao no item <> percen-?
            //?tual do vendedor)                                            ?
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If aBases[nBases,7] == 0
               aBases[nBases,7] := (((aBases[nBases,5]+aBases[nBases,6])*100)/aBases[nBases,2])
            Endif
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //?Verifica tamanho do campo E1_CLIENTE para posicionamento das ?
            //?colunas do relatorio                                         ?
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            aColu := IIF (aTam[1] > 6,;
            {000,004,017,021,042,047,068,079,090,104,118,132,146,153,168,172},;
            {000,004,017,021,028,031,052,063,074,088,102,116,130,137,152,156})
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //?Imprime o Vendedor caso possa imprimir Comiss„o Zero ou      ?
            //?exista alguma comiss„o para o Vendedor                       ?
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If mv_par08 == 1 .or. aBases[nBases,6] != 0 .Or. aBases[nBases,5] != 0
               IF li > 55
                  cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,15,18))
               EndIF
               If lFirst
                  Li++
                  dbSelectArea("SA3")
                  dbSeek(cFilial+TRB->CODIGO)
                  @li,  0 PSAY "CODIGO : " + TRB->CODIGO
                  @li, 16 PSAY "NOME : " + SA3->A3_NOME
                  dbSelectArea("TRB")
                  Li+=2
                  lFirst := .F.
               Endif
               dbSelectArea("SE1")
               dbSetOrder(1)
               dbGOTO(Val(TRB->CHAVE))
               If cPaisLoc == "BRA"
                  nMoedaBco := 1
                  dDataConv := dDataBase
               Else
                  nMoedaBco := SE1->E1_MOEDA
                  dDataConv := SE1->E1_EMISSAO
               EndIf
               nComissao := xMoeda(aBases[nBases,5] + aBases[nBases,6],nMoedaBco,mv_par05,dDataConv,nDecs+1)
               aBases[nBases,2] := xMoeda(aBases[nBases,2],nMoedaBco,mv_par05,dDataConv,nDecs+1)
               aBases[nBases,4] := xMoeda(aBases[nBases,4],nMoedaBco,mv_par05,dDataConv,nDecs+1)
               aBases[nBases,5] := xMoeda(aBases[nBases,5],nMoedaBco,mv_par05,dDataConv,nDecs+1)
               aBases[nBases,6] := xMoeda(aBases[nBases,6],nMoedaBco,mv_par05,dDataConv,nDecs+1)
               @li, aColu[1] PSAY E1_PREFIXO
               @li, aColu[2] PSAY E1_NUM
               @li, aColu[3] PSAY E1_PARCELA
               @li, aColu[4] PSAY E1_CLIENTE
               @li, aColu[5] PSAY E1_LOJA
               dbSelectArea("SA1")
               dbSeek(cFilial+SE1->E1_CLIENTE+SE1->E1_LOJA)
               @li, aColu[6] PSAY IF(mv_par13 == 1,Substr(SA1->A1_NREDUZ,1,20),Substr(SA1->A1_NOME,1,20))
               dbSelectArea("SE1")
               @li, aColu[7] PSAY E1_EMISSAO
               @li, aColu[8] PSAY E1_VENCREA
               @li, aColu[9]  PSAY aBases[nBases,2] Picture tm(aBases[nBases,2],13,nDecs)
               @li, aColu[10] PSAY aBases[nBases,5] Picture tm(aBases[nBases,5],13,nDecs)
               @li, aColu[11] PSAY aBases[nBases,6] Picture tm(aBases[nBases,6],13,nDecs)
               @li, aColu[12] PSAY aBases[nBases,4] Picture tm(aBases[nBases,4],13,nDecs)
               @li, aColu[13] PSAY aBases[nBases,7] Picture "999.99"
               @li, aColu[14] PSAY nComissao   Picture tm(nComissao,13,nDecs)
               @li, aColu[15] PSAY "T"     // identificador de Titulo ou Pedido
               @li, aColu[16] PSAY nFreteInc   Picture "99,999,999.99"
               li++
               nValMinRet := GetMv( "MV_VLRETIR" )
               nValTit  += aBases[nBases,2]
               nComEnt  += aBases[nBases,5]
               nIrEnt  += If(aBases[nBases,2] > nValMinRet,aBases[nBases,5] * (mv_par10/100),0)
               nComVen  += aBases[nBases,6]
               nIrVen  += If(aBases[nBases,2] > nValMinRet, aBases[nBases,6] * (mv_par10/100),0)
               nValBas  += aBases[nBases,4]
               nPorc  += aBases[nBases,7]
               nVendComis += nComissao
               nFreteVend += nFreteInc
               nVendIr  += If(aBases[nBases,2] > nValMinRet,(aBases[nBases,5]+aBases[nBases,6])* (mv_par10/100),0)
               nCount++
            EndIf
         Else
            // calculo das comissoes p/ pedido venda
            dbSelectArea("SC5")
            dbSetOrder(1)
            DbGoto(Val(TRB->CHAVE))
            //Fecho os dados fiscais de um pedido antes de carregar um novo pedido
            MaFisEnd()
            //Inicializo a funcao fiscal
            MaFisIni(C5_CLIENTE,;// 1-Codigo Cliente/Fornecedor
            C5_LOJAENT,;  // 2-Loja do Cliente/Fornecedor
            IIf(C5_TIPO$'DB',"F","C"),;    // 3-C:Cliente , F:Fornecedor
            C5_TIPO,;    // 4-Tipo da NF
            C5_TIPOCLI,;  // 5-Tipo do Cliente/Fornecedor
            Nil,;
            Nil,;
            Nil,;
            Nil,;
            "MATA461")
            dbSelectArea("SC6")
            dbSetOrder(1)
            If dbSeek(xFilial("SC6")+SC5->C5_NUM)
               While !Eof() .and. SC6->C6_NUM == SC5->C5_NUM
                  nRecOri := 0
                  If !Empty(SC6->C6_NFORI) .And. !Empty(SC6->C6_ITEMORI)
                     SD1->(dbSetOrder(1))
                     If SD1->(MSSeek(xFilial("SD1")+SC6->C6_NFORI+SC6->C6_SERIORI+SC5->C5_CLIENTE+SC5->C5_LOJACLI+SC6->C6_PRODUTO+SC6->C6_ITEMORI))
                        nRecOri := SD1->(Recno())
                     Endif
                  Endif
                  MaFisAdd(C6_PRODUTO,;    // 1-Codigo do Produto ( Obrigatorio )
                  C6_TES,;     // 2-Codigo do TES ( Opcional )
                  C6_QTDVEN,;   // 3-Quantidade ( Obrigatorio )
                  C6_PRCVEN,;     // 4-Preco Unitario ( Obrigatorio )
                  a410Arred(C6_QTDVEN*C6_PRCVEN,"D2_DESCON")-C6_VALOR,;  // 5-Valor do Desconto ( Opcional )
                  "",;       // 6-Numero da NF Original ( Devolucao/Benef )
                  "",;    // 7-Serie da NF Original ( Devolucao/Benef )
                  nRecOri,;     // 8-RecNo da NF Original no arq SD1/SD2
                  0,;     // 9-Valor do Frete do Item ( Opcional )
                  0,;     // 10-Valor da Despesa do item ( Opcional )
                  0,;     // 11-Valor do Seguro do item ( Opcional )
                  0,;     // 12-Valor do Frete Autonomo ( Opcional )
                  C6_VALOR ,;   // 13-Valor da Mercadoria ( Obrigatorio )
                  0)     // 14-Valor da Embalagem ( Opiconal )
                  SC6->(DBSkip())
               Enddo
            Endif
            nComissao := 0
            nFreteInc := 0
            nVlTotPed := 0
            dbSelectArea("SC6")
            dbSetOrder(1)
            If dbSeek(xFilial("SC6")+SC5->C5_NUM)
               aParcelas := {}
               nVendSC5 := SC5->(FieldPos("C5_VEND"+STR(TRB->NVEND,1)))
               nComiSC5 := SC5->(FieldPos("C5_COMIS"+STR(TRB->NVEND,1)))
               nComiSC6 := SC6->(FieldPos("C6_COMIS"+STR(TRB->NVEND,1)))
               dbSelectArea("SA3")
               dbSeek(xFilial("SA3")+SC5->(FieldGet(nVendsc5)))
               nPerComE  := (SA3->A3_ALEMISS/100)
               nPerComB  := (SA3->A3_ALBAIXA/100)
               dbSelectArea("SC6")
               nRegSC6 := Recno()
               // valor de nao entregues total no pedido
               bAcao:= {|| nVlTotPed += SC6->(C6_PRCVEN * (C6_QTDVEN - C6_QTDENT))}
               dbEval(bAcao,,{||!Eof() .and. SC6->C6_NUM == SC5->C5_NUM},,,.T.)
               dbGoto(nRegSC6)
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //?Constituicao de aParcelas{}                           ?
               //?Coluna 01    Data Vencto da Parcela                    ?
               //?Coluna 02    Valor da Parcela                          ?
               //?Coluna 03    Valor Comissao Emissao                      ?
               //?Coluna 04    Valor Comissao Baixa                            ?
               //?Coluna 05    Base da Baixa                                   ?
               //?Coluna 06    % Total da comissao                             ?
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               aParcelas := Condicao (nVlTotPed,SC5->C5_CONDPAG,,SC5->C5_EMISSAO)
               aEval(aParcelas,{|elem| aadd(elem,0),aadd(elem,0),aadd(elem,0),aadd(elem,0),aadd(elem,0)})
               dbSelectArea("SC6")
               nItem  := 0
               nTotImp := 0
               While !Eof() .and. SC6->C6_NUM == SC5->C5_NUM
                  nItem++
                  If SC6->C6_QTDENT >= SC6->C6_QTDVEN .Or.;
                     !Empty(SC6->C6_BLOQUEI)          .Or.;
                     Left(SC6->C6_BLQ,1) $ "RS"
                     dbskip()
                     Loop
                  Endif
                  nQtdItem := SC6->(C6_QTDVEN - C6_QTDENT)  // Qtde nao entregue
                  nBasItem := SC6->(C6_PRCVEN * nQtdItem)  // Valor ref. nao entregue
                  nIrrItem := 0
                  nInsItem := 0
                  nPisItem := 0
                  nCofItem := 0
                  nCslItem := 0
                  nIcmItem := 0
                  nIssItem := 0
                  nSolItem := 0
                  If SuperGetMv("MV_COMISIR") == "N"
                     nIrrItem := MafisRet(nItem, "IT_VALIRR")
                     nBasItem -= nIrrItem
                  Endif
                  If GetNewPar("MV_COMIINS","N") == "N"
                     nInsItem := MafisRet(nItem, "IT_VALINS")
                     nBasItem -= nInsItem
                  EndIf
                  If GetNewPar("MV_COMIPIS","N") == "N"
                     nPisItem := MafisRet(nItem, "IT_VALPIS")
                     nBasItem -= nPisItem
                  EndIf
                  If GetNewPar("MV_COMICOF","N") == "N"
                     nCofItem := MafisRet(nItem, "IT_VALCOF")
                     nBasItem -= nCofItem
                  EndIf
                  If GetNewPar("MV_COMICSL","N") == "N"
                     nCslItem := MafisRet(nItem, "IT_VALCSL")
                     nBasItem -= nCslItem
                  EndIf
                  // Calcula abatimento de ISS e ICMS da base da comissao do vendedor
                  SF4->(dbSetOrder(1))
                  SF4->(MsSeek(xFilial("SF4")+SC6->C6_TES))
                  If !(SF4->F4_ISS == "S")
                     If ( SA3->A3_ICM == "N" )
                        nIcmItem := MaFisRet(nItem, "IT_VALICM")
                        nBasItem -= nIcmItem
                     EndIf
                  Else
                     If ( SA3->A3_ISS == "N" )
                        nIssItem := MaFisRet(nItem, "IT_VALISS")
                        nBasItem -= nIssItem
                     EndIf
                  EndIf
                  If ( SA3->A3_ICMSRET == "N" )
                     nSolItem := MaFisRet(nItem, "IT_VALSOL")
                     nBasItem -= nSolItem
                  EndIf
                  nPercItem:= IIF(SC6->(FieldGet(nComiSC6))== 0,;
                  SC5->(FieldGet(nComiSC5)),  ; // Percentual no Pedido
                  SC6->(FieldGet(nComiSC6)))  // Percentual no Item
                  aParcItem:= Condicao(nBasItem,SC5->C5_CONDPAG,,SC5->C5_EMISSAO)
                  //valor dos impostos do pedido
                  nTotImp := nIrrItem + nInsItem + nPisItem + nCofItem + nCslItem + nIcmItem + nIssItem + nSolItem
                  dbSelectArea("SC6")
                  For nCond := 1 to Len(aParcItem)
                     aParcelas[nCond,3] += ((aParcItem[nCond,2] * (nPercItem/100)) * nPerComE)
                     aParcelas[nCond,4] += ((aParcItem[nCond,2] * (nPercItem/100)) * nPerComB)
                     aParcelas[nCond,5] += (aParcItem[nCond,2] * nPerComB)
                     aParcelas[nCond,7] += (nTotImp / Len(aParcItem))
                  Next
                  dbskip()
               Enddo
               For nCond := 1 to Len(aParcelas)
                  aParcelas[nCond,6] += (((aParcelas[nCond,3]+aParcelas[nCond,4]) * 100) / (aParcelas[nCond,2] - aParcelas[nCond,7]))
                  nComissao += (aParcelas[nCond,3]+aParcelas[nCond,4])
               Next
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //?Verifica tamanho do campo C5_CLIENTE para posiciona- ?
               //?mento das colunas do relatorio                       ?
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               aColu := IIF (aTam[1] > 6,;
               {000,004,017,021,042,047,068,079,090,104,118,132,146,153,168,172},;
               {000,004,017,021,028,031,052,063,074,088,102,116,130,137,152,156})
               // impressao das previsoes de comiss do ped venda
               If ( nComissao != 0 )
                  IF li > 55
                     cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,15,18))
                  EndIF
                  If lFirst
                     Li++
                     @li,  0 PSAY "CODIGO : " + TRB->CODIGO //"CODIGO : "
                     @li, 16 PSAY "NOME : " + SA3->A3_NOME //"NOME : "
                     dbSelectArea("TRB")
                     Li+=2
                     lFirst := .F.
                  Endif
                  dbSelectArea("SC5")
                  dbSetOrder(1)
                  dbGOTO(Val(TRB->CHAVE))
                  If cPaisLoc == "BRA"
                     nMoedaBco := 1
                     dDataConv := dDataBase
                  Else
                     nMoedaBco := SC5->C5_MOEDA
                     dDataConv := SC5->C5_EMISSAO
                  Endif
                  For nCond := 1 to Len(aParcelas)
                     If aParcelas[nCond,1] > mv_par03 .and.  ;
                        aParcelas[nCond,1] < mv_par04
                        aParcelas[nCond,2] := xMoeda(aParcelas[nCond,2],nMoedaBco,mv_par05,dDataConv,nDecs+1)
                        aParcelas[nCond,3] := xMoeda(aParcelas[nCond,3],nMoedaBco,mv_par05,dDataConv,nDecs+1)
                        aParcelas[nCond,4] := xMoeda(aParcelas[nCond,4],nMoedaBco,mv_par05,dDataConv,nDecs+1)
                        aParcelas[nCond,5] := xMoeda(aParcelas[nCond,5],nMoedaBco,mv_par05,dDataConv,nDecs+1)
                        @li, aColu[2] PSAY C5_NUM
                        @li, aColu[3] PSAY Str(nCond,3)
                        @li, aColu[4] PSAY C5_CLIENTE
                        @li, aColu[5] PSAY C5_LOJACLI
                        dbSelectArea("SA1")
                        dbSeek(cFilial+SC5->C5_CLIENTE+SC5->C5_LOJACLI)
                        @li, aColu[6] PSAY IF(mv_par13 == 1,Substr(SA1->A1_NREDUZ,1,20),Substr(SA1->A1_NOME,1,20))
                        dbSelectArea("SC5")
                        @li, aColu[7] PSAY C5_EMISSAO
                        @li, aColu[8] PSAY aParcelas[nCond,1]   //Vencto
                        @li, aColu[9]  PSAY aParcelas[nCond,2] Picture tm(aParcelas[nCond,2],13,nDecs) //Valor do titulo
                        @li, aColu[10] PSAY aParcelas[nCond,3] Picture tm(aParcelas[nCond,3],13,nDecs) //Comissao Emissao
                        @li, aColu[11] PSAY aParcelas[nCond,4] Picture tm(aParcelas[nCond,4],13,nDecs) //Comissao Baixa
                        @li, aColu[12] PSAY aParcelas[nCond,5] Picture tm(aParcelas[nCond,5],13,nDecs) //Base Comissao Baixa
                        @li, aColu[13] PSAY aParcelas[nCond,6] Picture "999.99"  //Percentual de Comissao
                        @li, aColu[14] PSAY aParcelas[nCond,3]+aParcelas[nCond,4] ;  //Total Comissao (Emissao+Baixa)
                        Picture tm(aParcelas[nCond,3]+aParcelas[nCond,4],13,nDecs)
                        @li, aColu[15] PSAY "P"     // identificador de Titulo ou Pedido
                        li++
                        nValMinRet := GetMv( "MV_VLRETIR" )
                        nValTit  += aParcelas[nCond,2]
                        nComEnt  += aParcelas[nCond,3]
                        nIrEnt  += If(aParcelas[nCond,2] > nValMinRet, aParcelas[nCond,3] * (mv_par10/100),0)
                        nComVen  += aParcelas[nCond,4]
                        nIrVen  += If(aParcelas[nCond,2] > nValMinRet, aParcelas[nCond,4] * (mv_par10/100),0)
                        nValBas  += aParcelas[nCond,5]
                        nPorc  += aParcelas[nCond,6]
                        nVendComis += aParcelas[nCond,3]+aParcelas[nCond,4]
                        nFreteVend += nFreteInc
                        nVendIr  += If(aParcelas[nCond,2] > nValMinRet, aParcelas[nCond,3]+aParcelas[nCond,4] * (mv_par10/100),0)
                        nCount++
                     Endif
                  Next
               Endif
            Endif
         EndIf
         dbSelectArea("TRB")
         dbSkip()
      End
      nTotTit   += nValTit
      nTotEnt   += nComEnt
      nTotIrE   += nIrEnt
      nTotVen   += nComVen
      nTotIrB   += nIrVen
      nTotBas   += nValBas
      nTotComis += nVendComis
      nTotFrete += nFreteVend
      nTotIrVen += nVendIr
      nTotPorc  += nPorc
      nTotCount += nCount
      If (nVendComis <> 0 .or. nTotCount > 0) .or. mv_par08 == 1
         ImpSub610(nValTit,nComEnt,nComVen,nValBas,nPorc,nVendComis,nIrEnt,;
         nIrVen,nVendIr,nCount,aColu, nFreteVend)
      Endif
      nValTit  := 0.00
      nComEnt  := 0.00
      nIrEnt  := 0.00
      nComVen  := 0.00
      nIrVen  := 0.00
      nValBas  := 0.00
      nPorc   := 0
      nVendComis  := 0.00
      nFreteVend := 0.00
      nVendIr  := 0.00
      If mv_par12 == 1
         li := 80
      Endif
   Enddo
   If nTotComis <> 0
      ImpTot610(nTotTit,nTotEnt,nTotVen,nTotBas,nTotComis,nTotIrE,;
      nTotIrB,nTotIrVen,nTotPorc,nTotCount,aColu, nTotFrete )
   Endif
   IF li != 80
      li++
      roda(cbcont,cbtxt,"G")
   End
   //Fecho os dados fiscais de um pedido
   MaFisEnd()
   dbSelectarea("Trb")
   dbCloseArea( )
   Ferase(cNomArq+GetDBExtension())         //arquivo de trabalho
   Ferase(cNomArq+OrdBagExt())    //indice gerado
   dbSelectArea("SE3")
   dbSetOrder(1)
   DbSelectarea("SE1")
   DbsetOrder(1)
   dbClearFilter()
   Set Device To Screen
   If aReturn[5] = 1
      Set Printer To
      dbCommitAll()
      ourspool(wnrel)
   Endif
   MS_FLUSH()
Return
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±?
//±±?un‡„o    ?GRAVACOM ?Autor ? Paulo Boschetti      ?Data ?13.07.93 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±?
//±±?escri‡„o ?Grava Arquivo de Trabalho                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?intaxe   ?GRAVACOM(void)                                             ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?arametros?                                                           ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?Uso      ?Gen‚rico                                                   ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
///*/
STATIC Function GRAVACOM(nX,lPVen,nChvFat,cVend)
   //=====================================================//
   //NOMEAR: HFINR610.PRX
   //NOMEFU: GRAVACOM(NX,LP
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cAlias := Alias()
   Default nChvFat := 0
   Default cVend   := ""
   dbSelectarea("TRB")
   nChave := AllTrim(Str(&(cAlias+"->(RECNO())")))
   If TRB->(!DbSeek(cVend+nChave))
      RecLock("TRB",.T.)
      If Empty(cVend)
         cVend := IIf(lPVen,"SC5->C5_VEND","SE1->E1_VEND")+nX
         cVend := &cVend
      Endif
      Replace CODIGO With cVend
      Replace CHAVE  With AllTrim(Str(&(cAlias+"->(RECNO())")))
      Replace NVEND  With VAL(nX)
      Replace PVEND  With IIF(lPVen,"S","N")
      If nChvFat > 0
         Replace CHVFAT With nChvFat
      Endif
      MsUnlock()
   EndIf
   DbSelectarea(cAlias)
Return .T.
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±?
//±±?un‡„o    ?IMPSUB610?Autor ? Paulo Boschetti      ?Data ?13.07.93 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±?
//±±?escri‡„o ?Imprime Sub-Total                                          ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?intaxe   ?ImpSub610(void)                                            ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?arametros?                                                           ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?Uso      ?Gen‚rico                                                   ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
///*/
STATIC Function ImpSub610(nValTit,nComEnt,nComVen,nValBas,nPorc,nVendComis,nIrEnt,nIrVen,nVendIr,nCount, aColu, nFreteVend)
   //=====================================================//
   //NOMEAR: HFINR610.PRX
   //NOMEFU: IMPSUB610(NVAL
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   If mv_par10 > 0  // Aliquota IRRF
      Li++
      IF li > 55
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,15,18))
      EndIF
      @li, aColu[1]  PSAY "SUBTOTAL DO VENDEDOR --->"
      @li, aColu[9]  PSAY nValTit          Picture tm(nValTit,13,nDecs)
      @li, aColu[10] PSAY nComEnt          Picture tm(nComEnt,13,nDecs)
      @li, aColu[11] PSAY nComVen          Picture tm(nComVen,13,nDecs)
      @li, aColu[12] PSAY nValBas       Picture tm(nValBas,13,nDecs)
      @li, aColu[13] PSAY nPorc/nCount  Picture "999.99"
      @li, aColu[14] PSAY nVendComis       PicTure tm(nVendComis,13,nDecs)
      @li, aColu[16] PSAY nFreteVend       Picture "99,999,999.99"
      Li++
      @li, aColu[1]  PSAY "TOTAL IR VENDEDOR    --->"
      @li, aColu[10] PSAY nIrEnt    Picture tm(nIrEnt,13,nDecs)
      @li, aColu[11] PSAY nIrVen    Picture tm(nIrVen,13,nDecs)
      @li, aColu[13] PSAY mv_par10     Picture "999.99"
      @li, aColu[14] PSAY nVendIr   PicTure tm(nVendIr,13,nDecs)
   Endif
   Li++
   IF li > 55
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,15,18))
   EndIF
   @li, aColu[1]  PSAY "TOTAL DO VENDEDOR    --->" // "TOTAL DO VENDEDOR    --->"
   @li, aColu[9]  PSAY nValTit         Picture tm(nValTit,13,nDecs)
   @li, aColu[10] PSAY nComEnt         Picture tm(nComEnt,13,nDecs)
   @li, aColu[11] PSAY nComVen         Picture tm(nComVen,13,nDecs)
   @li, aColu[12] PSAY nValBas     Picture tm(nValBas,13,nDecs)
   @li, aColu[13] PSAY nPorc/nCount Picture "999.99"
   @li, aColu[14] PSAY nVendComis      PicTure tm(nVendComis,13,nDecs)
   @li, aColu[16] PSAY nFreteVend  Picture "99,999,999.99"
   Li++
Return .T.
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±?
//±±?un‡„o    ?IMPTOT610?Autor ? Paulo Boschetti      ?Data ?13.07.93 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±?
//±±?escri‡„o ?Imprime Total De Comiss”es                                 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?intaxe   ?ImpTot610(void)                                            ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?arametros?                                                           ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?Uso      ?Gen‚rico                                                   ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
///*/
STATIC Function ImpTot610(nTotTit,nTotEnt,nTotVen,nTotBas,nTotComis,nTotIrE,;
   nTotIrB,nTotIrVen,nTotPorc,nTotCount,aColu, nTotFrete )
   //=====================================================//
   //NOMEAR: HFINR610.PRX
   //NOMEFU: IMPTOT610(NTOT
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Li++
   IF li > 55
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,15,18))
   EndIF
   If mv_par10 > 0  // Aliquota IRRF
      Li++
      @li, aColu[1]  PSAY "SUBTOTAL GERAL       --->"
      @li, aColu[9]  PSAY nTotTit   Picture tm(nTotTit,13,nDecs)
      @li, aColu[10] PSAY nTotEnt          Picture tm(nTotEnt,13,nDecs)
      @li, aColu[11] PSAY nTotVen         Picture tm(nTotVen,13,nDecs)
      @li, aColu[12] PSAY nTotBas      Picture tm(nTotBas,13,nDecs)
      @li, aColu[13] PSAY nTotPorc/nTotCount Picture "999.99"
      @li, aColu[14] PSAY nTotComis   PicTure tm(nTotComis,13,nDecs)
      @li, aColu[16] PSAY nTotFrete  Picture "99,999,999.99"
      Li++
      @li, aColu[1]  PSAY "TOTAL GERAL IR       --->"
      @li, aColu[10] PSAY nTotIrE   Picture tm(nTotIrE,13,nDecs)
      @li, aColu[11] PSAY nTotIrB   Picture tm(nTotIrB,13,nDecs)
      @li, aColu[13] PSAY mv_par10     Picture "999.99"
      @li, aColu[14] PSAY nTotIrVen   PicTure tm(nTotIrVen,13,nDecs)
   Endif
   Li++
   IF li > 55
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,15,18))
   EndIF
   @li, aColu[1]  PSAY "TOTAL  GERAL         --->"
   @li, aColu[9]  PSAY nTotTit           Picture tm(nTotTit,13,nDecs)
   @li, aColu[10] PSAY nTotEnt           Picture tm(nTotEnt,13,nDecs)
   @li, aColu[11] PSAY nTotVen           Picture tm(nTotVen,13,nDecs)
   @li, aColu[12] PSAY nTotBas      Picture tm(nTotBas,13,nDecs)
   @li, aColu[13] PSAY nTotPorc/nTotCount Picture "999.99"
   @li, aColu[14] PSAY nTotComis         PicTure tm(nTotComis,13,nDecs)
   @li, aColu[16] PSAY nTotFrete  Picture "99,999,999.99"
   Li++
Return .T.
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±?
//±±?un‡„o    ?F610COMPG?Autor ?Mauricio Pequim jr    ?Data ?30.07.99 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±?
//±±?escri‡„o ?Verifica comissoes j  pagas          ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?intaxe   ?HF610COMPG(aBases,cChaveSE3)                               ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?arametros?                                                          ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?Uso      ?Generico                                                   ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
///*/
USER Function HF610ComPg(aBases,cChaveSE3,nBases,cTipo,cParcela,nValorFat,nBaseCom,nComissao,nFreteInc)
   //=====================================================//
   //NOMEAR: HFINR610.PRX
   //NOMEFU: HF610COMPG(ABASE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nPercBase := 0
   Local nPercEst
   DEFAULT cTipo    := SE1->E1_TIPO
   DEFAULT cParcela := SE1->E1_PARCELA
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Caso percentual de comissao seja retornado == a zero, devo   ?
   //?calcular a media (Faturamento com comissao no item <> percen-?
   //?tual do vendedor)                                            ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If aBases[nBases,7] == 0
      aBases[nBases,7] := (((aBases[nBases,5]+aBases[nBases,6])*100)/aBases[nBases,2])
   Endif
   dbSelectArea("SE3")
   dbSetOrder(3)
   If dbSeek(xFilial("SE3")+cChaveSE3)
      While !Eof() .and. xFilial("SE3")== E3_FILIAL .and.;
         E3_VEND+E3_CODCLI+E3_LOJA+E3_PREFIXO+E3_NUM == cChaveSE3
         If !Empty(E3_DATA) .or. E3_COMIS < 0
            nPercEst := Abs(SE3->E3_BASE / nValorFat)
            If E3_BAIEMI == "E"
               If E3_COMIS < 0
                  aBases[nBases,3] += E3_BASE
                  aBases[nBases,5] += E3_COMIS
               Else
                  If aBases[nBases,3] > 0 .and. E3_BASE <> aBases[nBases,3]
                     nPercBase:= Round(NoRound((aBases[nBases,3] * 100) / E3_BASE, 3),2)
                  Else
                     nPercBase:= 100
                  Endif
                  aBases[nBases,3] -= Round(NoRound(E3_BASE * (nPercBase/100) ,3),2)
                  aBases[nBases,5] -= Round(NoRound(E3_COMIS * (nPercBase/100) ,3),2)
               Endif
            Else
               If E3_BAIEMI == "B" .and. cTIPO+cPARCELA == SE3->E3_TIPO+SE3->E3_PARCELA .and. E3_COMIS > 0
                  aBases[nBases,4] -= (nBaseCom*nPercEst)
                  aBases[nBases,6] -= (nComissao*nPercEst)
               ElseIf E3_BAIEMI == "B" .and. cTIPO+cPARCELA == SE3->E3_TIPO+SE3->E3_PARCELA .and. E3_COMIS < 0
                  aBases[nBases,4] += (nBaseCom*nPercEst)
                  aBases[nBases,6] += (nComissao*nPercEst)
               Endif
            Endif
         EndIf
         dbSkip()
      EndDo
   EndIf
Return
