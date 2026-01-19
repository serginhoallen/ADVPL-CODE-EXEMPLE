//{HT} ================================================================================
//{HT} 000008 = User Function H00101()
//{HT} 000024 = Static Function H0010104()
//{HT} 000133 = Static Function H0010105(lEnd,WnRel,cString)
//{HT} ================================================================================
//#INCLUDE "FINR137.ch"
#INCLUDE "PROTHEUS.CH"
User Function H00101()
   //=====================================================//
   //NOMEAR: H_001.PRW
   //NOMEFU: H00101
   //INICIO: 07/03/09
   //APL001: Posicao de Titulos a Receber por Vendedor (Antigo) FINR137R3
   //CHM001:
   //DEP001: H0010104
   //PAR001:
   //ALT001:
   //=====================================================//
   Local oReport
   H0010104()
Return
//-------------------------------------------------
Static Function H0010104()
   //=====================================================//
   //NOMEAR: H_001.PRW
   //NOMEFU: H0010104
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: MV_MOEDA
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1 :="Posicao dos Titulos a Receber por Vendedor"
   Local cDesc2 :=""
   Local cDesc3 :=""
   Local cString:="SE1"
   Local nValor
   Local nSaldo := 0
   Local dOldDtBase := dDataBase
   Private  wnrel
   Private titulo  :=""
   Private cabec1  :=""
   Private cabec2  :=""
   Private aLinha  :={}
   Private aReturn :={"Zebrado",1,"Administracao", 1, 2, 1, "",1 }
   Private cPerg    :="FIN137"
   Private nJuros  :=0
   Private nLastKey:=0
   Private nomeprog:="H_001"
   Private tamanho :="G"
   Private aTam:={}
   Private aCampos:={}
   //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
   //?DefiniáÑo dos cabeáalhos ?
   //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
   titulo := "Posicao dos Titulos a Receber por Vendedor"
   //cabec1 := "PRF NUMERO      PARC TIPO CLIENTE  LOJA  NOME DO CLIENTE          EMISSAO     VENCIMENTO                    VALOR             SALDO      JUROS  SALDO CORR. NATUREZA   DESCRICAO                    ATRASO"
   CABEC1 :="PRF NUMERO     PC  TIPO  CLIENT   NOME DO CLIENTE        EMISSAO   VENCIMEN   VALOR TOTA    SALDO         JUROS        SALDO CORR    NATUREZA   DESCRICAO                   ATRA"
   cabec2 := ""
   H0010107()
   pergunte("FIN137",.F.)
   //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
   //? Variaveis utilizadas para parametros            ?
   //? mv_par01   // Do Cliente               ?
   //? mv_par02   // Da Loja                ?
   //? mv_par03   // Ate o Cliente                ?
   //? mv_par04   // Ate a Loja                  ?
   //? mv_par05   // Da Emissao                 ?
   //? mv-par06      // Ate Emissao                   ?
   //? mv_par07   // Do vencimento                |
   //? mv_par08   // Ate o vencimento               |
   //? mv_par09   // Do vendedor                    |
   //? mv_par10   // Ate o vendedor                 |
   //? mv_par11   // Considera Tipos                  |
   //? mv_par12   // Nao considera tipos              |
   //? mv_par13   // Qual moeda                 |
   //? mv_par14   // Outras Moedas : 1-converte 2=nao imprime     |
   //? mv_par15   // Considera data base : 1-Sim, 2=Nao       |
   //? mv_par16   // Database               |
   //? mv_par17   // Considera Filiais abaixo (1=Sim/2=Nao)     |
   //? mv_par18   // Filial De                |
   //? mv_par19   // Filial Ate               |
   //? mv_par20   // Salta Pag. Vendedor            |
   //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ
   //Envia controle para a funáÑo SETPRINT
   wnrel:="FINR137"            //Nome Default do relatorio em Disco
   wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,Tamanho)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   titulo += " Valores em  " + GetMv("MV_MOEDA" + Str(mv_par13,1,0) )
   RptStatus({|lEnd| H0010105(@lEnd,wnRel,cString)},titulo)  // Chamada do Relatorio
   //Acerta a database de acordo com a database real do sistema
   If mv_par15 == 1    // Considera Data Base
      dDataBase := dOldDtBase
   Endif
Return
///*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒø±±
//±±?unáÑo  ?FA137Imp ?Autor ?Claudio Henrique    ?Data ?04.12.03    ≥±?
//±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒ¥±±
//±±?escriáÑo ?Imprime relat?io dos T?ulos a Receber por vendedor     ≥±?
//±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
//±±?intaxe e ?FA137Imp(lEnd,WnRel,cString)           ≥±?
//±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
//±±?arametros?lEnd   - Aá? do Codeblock              ≥±?
//±±?   ?wnRel   - T?ulo do relat?io           ≥±?
//±±?   ?cString - Mensagem             ≥±?
//±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
//±±?Uso   ?Generico                ≥±?
//±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
//±±?  DATA   ?Programador   ?anutencao efetuada                          ≥±?
//±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
//±±?5/10/2007?Pedro P Lima  ?oi corrigido a geracao de relatorio de      ≥±?
//±±?         ?   TI6434     ?e titulos liquidados, pois quando a rotina  ≥±?
//±±?         ?              ?odava, eram geradas linhas duplicadas desses≥±?
//±±?         ?              ?esmos titulos, causando inconsistencia no   ≥±?
//±±?         ?              ?os dados, inclusive no valor total por      ≥±?
//±±?         ?              ?endedor.                                    ≥±?
//±±?         ?              ?alizada tambem para o RELEASE 3             ≥±?
//±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
///*/
Static Function H0010105(lEnd,WnRel,cString)
   //=====================================================//
   //NOMEAR: H_001.PRW
   //NOMEFU: H0010105(LEND,
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
   //?Variaveis utilizadas para Impressao do Cabecalho e Rodape    ?
   //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
   Local nTotal := 0
   Local nTotalGeral := 0
   Local cVend
   Local nAtraso
   Local lFirst := .T.
   Local aArea := GetArea()
   Local nTotJur := 0
   Local nAbatim := 0
   Local aLiquid   := {}
   Local aVend := {}
   Local cVendedor
   Local nVend := 0
   Local nSaldo := 0
   Local nX, nY, nZ
   Local lLiq := .F.
   Local nContTit := 0
   Local cLiqProc := ""
   #IFDEF TOP
      Local cQuery:= ""
      Local nI := 0
      Local aStru := SE1->(dbStruct())
   #ENDIF
   cbtxt    := SPACE(10)
   cbcont   := 0
   li       := 80
   m_pag    := 1
   //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
   //?Geracao do arquivo de Trabalho                          ?
   //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
   aTam:=TamSX3("E1_VEND1")
   AADD(aCampos,{"CODVEND"  ,"C",aTam[1],aTam[2]})
   aTam:=TamSX3("E1_FILIAL")
   AADD(aCampos,{"FILIAL"    ,"C",aTam[1],aTam[2]})
   aTam:=TamSX3("E1_PREFIXO")
   AADD(aCampos,{"PREFIXO"    ,"C",aTam[1],aTam[2]})
   aTam:=TamSX3("E1_NUM")
   AADD(aCampos,{"NUM"    ,"C",aTam[1],aTam[2]})
   aTam:=TamSX3("E1_PARCELA")
   AADD(aCampos,{"PARCELA"    ,"C",aTam[1],aTam[2]})
   aTam:=TamSX3("E1_TIPO")
   AADD(aCampos,{"TIPO"    ,"C",aTam[1],aTam[2]})
   aTam:=TamSX3("E1_SALDO")
   AADD(aCampos,{"SALDO"    ,"N",aTam[1],aTam[2]})
   aTam:=TamSX3("E1_VALOR")
   AADD(aCampos,{"VALOR"    ,"N",aTam[1],aTam[2]})
   cArq:=CriaTrab(aCampos)
   dbUseArea( .T.,, cArq, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )
   IndRegua("TRB",cArq,"CODVEND",,,"Selecionando Registros...")
   //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ?
   //?Atribui valores as variaveis ref a filiais                ?
   //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ?
   If mv_par17 == 2
      cFilDe  := cFilAnt
      cFilAte := cFilAnt
   ELSE
      cFilDe := mv_par18 // Todas as filiais
      cFilAte:= mv_par19
   Endif
   dbSelectArea("SM0")
   dbSeek(cEmpAnt+cFilDe,.T.)
   nRegSM0 := SM0->(Recno())
   nAtuSM0 := SM0->(Recno())
   //Acerta a database de acordo com o parametro
   If mv_par15 == 1    // Considera Data Base
      dDataBase := mv_par16
   Endif
   While !Eof() .and. M0_CODIGO == cEmpAnt .and. M0_CODFIL <= cFilAte
      dbSelectArea("SE1")
      cFilAnt := SM0->M0_CODFIL
      #IFDEF TOP
         cQuery := "SELECT * FROM" + RetSqlName("SE1") + " WHERE E1_FILIAL = '" + xFilial("SE1") + "' AND "
         cQuery += "E1_CLIENTE >= '" + MV_PAR01 + "' AND E1_CLIENTE <= '" + MV_PAR03 + "' AND "
         cQuery += "E1_LOJA >= '" + MV_PAR02 + "' AND E1_LOJA <= '" + MV_PAR04 + "' AND "
         cQuery += "E1_EMISSAO >= '" + DTOS(MV_PAR05) + "' AND E1_EMISSAO <= '" + DTOS(MV_PAR06) + "' AND "
         cQuery += "E1_VENCTO >= '" + DTOS(MV_PAR07) + "' AND E1_VENCTO <= '" + DTOS(MV_PAR08) + "'AND "
         cQuery += "D_E_L_E_T_=' ' "
         cQuery := ChangeQuery(cQuery)
         dbSelectArea("SE1")
         dbCloseArea()
         dbSelectArea("SA1")
         dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),"SE1",.F., .T.)
         For nI := 1 TO LEN(aStru)
            If aStru[nI][2] != "C"
               TCSetField("SE1", aStru[nI][1], aStru[nI][2], aStru[nI][3], aStru[nI][4])
            EndIf
         Next
         dbSelectArea("SE1")
         dbGoTop()
      #ELSE
         cString := 'E1_FILIAL=="'+xFilial("SE1")+'".And.'
         cFiltro := "E1_CLIENTE >= '" + MV_PAR01 + "' .AND. E1_CLIENTE <= '" + MV_PAR03 + "' .AND. "
         cFiltro += "E1_LOJA >= '" + MV_PAR02 + "' .AND. E1_LOJA <= '" + MV_PAR04 + "' .AND. "
         cFiltro += "DTOS(E1_EMISSAO) >= '" + DTOS(MV_PAR05) + "' .AND. DTOS(E1_EMISSAO) <= '" + DTOS(MV_PAR06) + "' .AND. "
         cFiltro += "DTOS(E1_VENCTO)  >= '" + DTOS(MV_PAR07) + "' .AND. DTOS(E1_VENCTO)  <= '" + DTOS(MV_PAR08) + "'"
         cIndTmp := CriaTrab(nil,.F.)
         IndRegua("SE1",cIndTmp,IndexKey(),,cFiltro,"Selecionando Registros...")
         nIndexSE1 := RetIndex("SE1")
         dbSetIndex(cIndTmp+OrdBagExt())
         dbSetOrder(nIndexSe1+1)
         dbSelectArea("SE1")
         dbSeek(xFilial("SE1"))
      #ENDIF
      cFilterUser:=aReturn[7]
      If Select("__SE1") == 0
         ChkFile("SE1",.F.,"__SE1")
      Endif
      dbSelectArea("SE1")
      While !Eof() .and. SE1->E1_FILIAL == xFilial("SE1")
         lLiq   := .F.
         aLiquid  := {}
         nRecno      := 0
         aDadosSE1   := {}
         //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
         //?Considera filtro do usuario                                  ?
         //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
         If !Empty(cFilterUser).and.!(&cFilterUser)
            SE1->(dbSkip())
            Loop
         Endif
         If !Empty(mv_par11)
            If !SE1->E1_TIPO $ mv_par11
               SE1->(dbSkip())
               Loop
            Endif
         Endif
         If !Empty(mv_par12)
            If SE1->E1_TIPO $ mv_par12
               SE1->(dbSkip())
               Loop
            Endif
         Endif
         If mv_par14 == 2 .And. SE1->E1_MOEDA != mv_par13
            SE1->(dbSkip())
            Loop
         EndIf
         If SE1->E1_EMISSAO > mv_par16
            SE1->(dbSkip())
            Loop
         Endif
         //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
         //?Verifica se ?t?ulo Liquidado.                              ?
         //¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
         If !Empty(SE1->E1_NUMLIQ) .And. SE1->E1_SALDO <> 0 .And. ! SE1->E1_TIPO $ MV_CRNEG
            If mv_par15 == 2
               nSaldo:=xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,MV_PAR13,,,Iif(MV_PAR21==2,Iif(!Empty(SE1->E1_TXMOEDA),SE1->E1_TXMOEDA,RecMoeda(SE1->E1_EMISSAO,SE1->E1_MOEDA)),0))
            Else
               nSaldo:=SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZ,"R",SE1->E1_CLIENTE,mv_par13,mv_par16,,SE1->E1_LOJA,,Iif(MV_PAR21==2,Iif(!Empty(SE1->E1_TXMOEDA),;
               SE1->E1_TXMOEDA,RecMoeda(SE1->E1_EMISSAO,SE1->E1_MOEDA)),0))
            Endif
            If ! SE1->E1_TIPO $ MVABATIM
               If ! (SE1->E1_TIPO $ MVRECANT+"/"+MV_CRNEG) .And. ;
                  !( MV_PAR15 == 2 .And. nSaldo == 0 )   // deve olhar abatimento pois e zerado o saldo na liquidacao final do titulo
                  nAbatim := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",mv_par15,,SE1->E1_CLIENTE,SE1->E1_LOJA)
                  If STR(nSaldo,17,2) == STR(nAbatim,17,2)
                     nSaldo := 0
                  Else
                     nSaldo-= nAbatim
                  Endif
               Endif
            Else
               dbSelectArea("SE1")
               dbSkip()
               Loop
            Endif
            nSaldo:=Round(NoRound(nSaldo,3),2)
            If nSaldo <= 0
               SE1->(dbSkip())
               Loop
            Endif
            Fa440LiqSe1(SE1->E1_NUMLIQ,@aLiquid)
            nVend := fa440CntVen()
            If !(SE1->E1_NUMLIQ $ cLiqProc)
               aVend := {}
               For nZ := 1 To Len(aLiquid)
                  __SE1->(dbgoto(aLiquid[nZ]))
                  For nY := 1 To nVend
                     cVendedor := "E1_VEND" + AllTrim(Str(nY))
                     If __SE1->&(cVendedor) >= mv_par09 .AND. __SE1->&(cVendedor) <= mv_par10 .AND. !Empty(__SE1->&(cVendedor))
                        nPosVend := aScan(aVend,{|x| x[1] == __SE1->&(cVendedor)})
                        If nPosVend = 0
                           aAdd(aVend, {__SE1->&(cVendedor),__SE1->E1_VALOR})
                        Else
                           aVend[nPosVend][2] += __SE1->E1_VALOR
                        EndIf
                     EndIf
                  Next
                  cLiqProc := SE1->E1_NUMLIQ
               Next
            EndIf
            aDadosSE1 := {SE1->E1_FILIAL,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_VALOR}
            For nZ := 1 to Len(aVend)
               H0010106(aVend[nZ][1],nSaldo,aDadosSE1)
            Next
            lLiq := .T.
            dbSelectArea("SE1")
            dbSkip()
            Loop
         EndIf
         If mv_par15 == 2 .and. SE1->E1_SALDO == 0
            SE1->(dbSkip())
            Loop
         Endif
         If Empty(SE1->E1_VEND1+SE1->E1_VEND2+SE1->E1_VEND3+SE1->E1_VEND4+SE1->E1_VEND5)
            SE1->(dbSkip())
            Loop
         EndIf
         // Tratamento da correcao monetaria para a Argentina
         If  cPaisLoc=="ARG" .And. mv_par13 <> 1  .And.  SE1->E1_CONVERT=='N'
            SE1->(dbSkip())
            Loop
         Endif
         If !lLiq  //Se n? for titulo liquidado
            If mv_par15 == 2
               nSaldo:=xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,MV_PAR13,,,Iif(MV_PAR21==2,Iif(!Empty(SE1->E1_TXMOEDA),SE1->E1_TXMOEDA,RecMoeda(SE1->E1_EMISSAO,SE1->E1_MOEDA)),0))
            ELSE
               nSaldo:=SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZ,"R",SE1->E1_CLIENTE,mv_par13,mv_par16,,SE1->E1_LOJA,,Iif(MV_PAR21==2,Iif(!Empty(SE1->E1_TXMOEDA),;
               SE1->E1_TXMOEDA,RecMoeda(SE1->E1_EMISSAO,SE1->E1_MOEDA)),0))
            Endif
            If ! SE1->E1_TIPO $ MVABATIM
               If ! (SE1->E1_TIPO $ MVRECANT+"/"+MV_CRNEG) .And. ;
                  !( MV_PAR15 == 2 .And. nSaldo == 0 )   // deve olhar abatimento pois e zerado o saldo na liquidacao final do titulo
                  nAbatim := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",mv_par15,,SE1->E1_CLIENTE,SE1->E1_LOJA)
                  If STR(nSaldo,17,2) == STR(nAbatim,17,2)
                     nSaldo := 0
                  Else
                     nSaldo-= nAbatim
                  Endif
               Endif
            Else
               dbSelectArea("SE1")
               dbSkip()
               Loop
            Endif
            nSaldo:=Round(NoRound(nSaldo,3),2)
            If nSaldo <= 0
               nSaldo:=H0010108("__SE1",SE1->E1_FILIAL,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZ,SE1->E1_CLIENTE)
               aDadosSE1 := {__SE1->E1_FILIAL,__SE1->E1_PREFIXO,__SE1->E1_NUM,__SE1->E1_PARCELA,__SE1->E1_TIPO,SE1->E1_VALOR}
               If nSaldo == 0
                  SE1->(dbSkip())
                  Loop
               Endif
            Else
               aDadosSE1 := {SE1->E1_FILIAL,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_VALOR}
            Endif
            nVend := fa440CntVen()
            For nY := 1 To nVend
               cVendedor := "E1_VEND" + AllTrim(Str(nY))
               If SE1->&(cVendedor) >= mv_par09 .And. SE1->&(cVendedor) <= mv_par10 .AND. !Empty(SE1->&(cVendedor))
                  H0010106(SE1->&(cVendedor),nSaldo,aDadosSE1)
               EndIf
            Next
            dbSelectArea("SE1")
            dbSkip()
         EndIf
      Enddo
      If Empty(xFilial("SE1"))
         Exit
      Endif
      dbSelectArea("SM0")
      dbSkip()
      Loop
   Enddo
   SM0->(dbGoTo(nRegSM0))
   cFilAnt := SM0->M0_CODFIL
   #IFDEF TOP
      dbSelectArea("SE1")
      dbCloseArea()
      ChKFile("SE1")
      dbSelectArea("SE1")
      dbSetOrder(1)
   #ELSE
      dbSelectArea("SE1")
      dbClearFil()
      RetIndex( "SE1" )
      dbSetOrder(1)
   #ENDIF
   TRB->(dbgotop())
   aDados  := {}
   aTotais := {}
   While !TRB->(EOF())
      ///*
      //IF li > 58
      //li:= cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
      //li++
      //Endif
      //*/
      cVar    := TRB->CODVEND
      nTotal  := 0
      nTotJur := 0
      nTPrinc := 0
      cVend   :=Space(06)
      While !TRB->(EOF()) .AND. cVar==TRB->CODVEND
         cVend:=TRB->CODVEND
         ///*
         //IF li > 58
         //li:= cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
         //li++
         //Endif
         //
         //If lFirst
         //dbSelectArea("SA3")
         //dbSetOrder(1)
         //Dbseek(xFilial("SA3") + cVend)
         //@Li, 0 PSAY cVend + "-" + SA3->A3_NOME
         //lFirst := .F.
         //Li+=2
         //Endif
         //*/
         SE1->(dbSeek(TRB->(FILIAL+PREFIXO+NUM+PARCELA+TIPO)))
         nValor:=xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,MV_PAR13,,,Iif(MV_PAR21==2,Iif(!Empty(SE1->E1_TXMOEDA),SE1->E1_TXMOEDA,RecMoeda(SE1->E1_EMISSAO,SE1->E1_MOEDA)),0))
         nAtraso:=(mv_par16-SE1->E1_VENCTO)
         nAtraso:= If(nAtraso < 0, 0, nAtraso)
         //                                                                                                  1         1         1         1         1         1         1         1         1         1         2         2
         //           1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1
         // 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
         // PRF NUMERO     PC  TIPO  CLIENT   NOME DO CLIENTE        EMISSAO   VENCIMEN   VALOR TOTA    SALDO         JUROS        SALDO CORR    NATUREZA   DESCRICAO                   ATRA
         // 1   123456789  01  NFF   I00794   12345678901234567890   88/88/88  88/88/88   9999,999,99   9999,999,99   999,999,99   9999,999,99   123456789  1234567890123456789012345   9999
         Col_01:=TRB->PREFIXO
         Col_02:=TRB->NUM
         Col_03:=TRB->PARCELA
         Col_04:=TRB->TIPO
         Col_05:=SE1->E1_CLIENTE
         Col_06:=SE1->E1_NOMCLI
         Col_07:=SE1->E1_EMISSAO
         Col_08:=SE1->E1_VENCTO
         Col_09:=TRB->VALOR //PICTURE "@E 9999,999.99"
         Col_10:=TRB->SALDO //PICTURE "@E 9999,999.99"
         ///*
         //@Li,000 PSAY TRB->PREFIXO
         //@Li,004 PSAY TRB->NUM
         //@Li,015 PSAY TRB->PARCELA
         //@Li,019 PSAY TRB->TIPO
         //@Li,025 PSAY SE1->E1_CLIENTE
         ////@Li,___ PSAY SE1->E1_LOJA
         //@Li,034 PSAY SE1->E1_NOMCLI
         //@Li,057 PSAY SE1->E1_EMISSAO
         //@Li,067 PSAY SE1->E1_VENCTO
         //@Li,078 PSAY TRB->VALOR PICTURE "@E 9999,999.99"
         //@Li,092 PSAY TRB->SALDO PICTURE "@E 9999,999.99"
         //*/
         dbSelectArea("SE1")
         nJuros := 0
         fa070juros(mv_par13)
         ///*
         //@Li,106 PSAY nJuros    PICTURE "@E 999,999.99"
         //@Li,119 PSAY TRB->SALDO+nJuros  PICTURE "@E 9999,999.99"
         //@Li,133 PSAY SE1->E1_NATUREZ
         //*/
         dbSelectArea("SED")
         dbSetOrder(1)
         MsSeek(xFilial("SED") + SE1->E1_NATUREZ)
         ///*
         //@Li,144 PSAY Left(SED->ED_DESCRIC,25)
         //@Li,172 PSAY nAtraso Picture "9999"
         //*/
         Col_11:=nJuros    //PICTURE "@E 999,999.99"
         Col_12:=TRB->SALDO+nJuros  //PICTURE "@E 9999,999.99"
         Col_13:=SE1->E1_NATUREZ
         Col_14:=Left(SED->ED_DESCRIC,25)
         Col_15:=nAtraso //Picture "9999"
         nTotJur += nJuros
         If SE1->E1_TIPO $ MV_CRNEG+"/"+MVRECANT
            nTotal -=  TRB->SALDO
            nTPrinc-=  TRB->VALOR
         Else
            nTotal +=  TRB->SALDO
            nTPrinc+=  TRB->VALOR
         Endif
         li++
         //##############################################################################
         // ARRAY COM OS DADOS LINHA A LINHA                                            #
         //################################################################################################################################
         aADD(aDados,{Col_01,Col_02,Col_03,Col_04,Col_05,Col_06,Col_07,Col_08,Col_09,Col_10,Col_11,Col_12,Col_13,Col_14,Col_15,cVend})
         //################################################################################################################################
         TRB->(dBskip())
      Enddo
      lFirst := .T.
      dbSelectArea("SA3")
      dbSetOrder(1)
      Dbseek(xFilial("SA3") + cVend)
      //Li++
      //@Li, 000 PSAY "TOTAL DO VENDEDOR : " + cVar + " " + SA3->A3_NOME
      //@Li, 078 PSAY nTPrinc           PICTURE "@E 9999,999.99"
      //@Li, 092 PSAY nTotal   PICTURE "@E 9999,999.99"
      //@Li, 106 PSAY nTotJur   PICTURE "@E 9999,999.99"
      //@Li, 119 PSAY nTotal+nTotJur PICTURE "@E 9999,999.99"
      //##############################################################################
      // ARRAY COM OS TOTAIS                                                         #
      //##############################################################################
      Col_16:="TOTAL DO VENDEDOR : " + cVar + " " + SA3->A3_NOME
      Col_17:=nTPrinc        // PICTURE "@E 9999,999.99"
      Col_18:=nTotal  // PICTURE "@E 9999,999.99"
      Col_19:=nTotJur    // PICTURE "@E 9999,999.99"
      Col_20:=nTotal+nTotJur //PICTURE "@E 9999,999.99"
      aADD(aTotais,{Col_06,Col_16,Col_17,Col_18,Col_19,Col_20})
      //##############################################################################
      // li+=2
      //If mv_par20 == 1
      // li:= cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
      // li++
      //Endif
   Enddo
   If Select("TRB") > 0
      TRB->(dbCloseArea())
      Ferase(cArq+GetDBExtension())      // Elimina arquivos de Trabalho
      Ferase(cArq+OrdBagExt())     // Elimina arquivos de Trabalho
   Endif
   RestArea(aArea)
   aSort( aDados ,,,{ |X,Y| X[16]+X[6] < Y[16]+Y[6] } )
   cMuda := ""
   For nI:=1 To Len(aDados)
      //##############################################################################
      // IMPRESS? DOS DADOS DE CABECALHO                                               #
      //##############################################################################
      IF li > 58
         li:= cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
         li++
      Endif
      //##############################################################################
      //##############################################################################
      // IMPRESS? DOS DADOS DO VENDEDOR                                               #
      //##############################################################################
      If cMuda <> aDados[nI,16]
         If mv_par20 == 1
            li:= cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
            li++
         Endif
         dbSelectArea("SA3")
         dbSetOrder(1)
         Dbseek(xFilial("SA3") + aDados[nI,16])
         @Li, 0 PSAY aDados[nI,16] + "-" + SA3->A3_NOME
         Li+=2
      EndIf
      //##############################################################################
      //##############################################################################
      // IMPRESS? DOS DADOS ORDENADOS                                               #
      //##############################################################################
      @Li,000 PSAY aDados[nI,1]
      @Li,004 PSAY aDados[nI,2]
      @Li,015 PSAY aDados[nI,3]
      @Li,019 PSAY aDados[nI,4]
      @Li,025 PSAY aDados[nI,5]
      //@Li,___ PSAY SE1->E1_LOJ6
      @Li,034 PSAY aDados[nI,6]
      @Li,057 PSAY aDados[nI,7]
      @Li,067 PSAY aDados[nI,8]
      @Li,078 PSAY aDados[nI,9]  PICTURE "@E 9999,999.99"
      @Li,092 PSAY aDados[nI,10] PICTURE "@E 9999,999.99"
      @Li,106 PSAY aDados[nI,11] PICTURE "@E 9999,999.99"
      @Li,119 PSAY aDados[nI,12] PICTURE "@E 9999,999.99"
      @Li,133 PSAY aDados[nI,13]
      @Li,144 PSAY aDados[nI,14]
      @Li,172 PSAY aDados[nI,15] PICTURE "9999"
      Li+=1
      //##############################################################################
      //##############################################################################
      // VERIFICACAO DE TROCA DE LINHA PARA IMPRESSAO DOS TOTAIS                     #
      //##############################################################################
      //If nI==1
      cMuda := aDados[nI,16] //SETA LINHA INICIAL
      // Else
      If ( nI == Len(adados) ) .Or. ( cMuda <> aDados[nI+1,6] )
         If (nPos := aScan( aTotais, { |Y| Y[1] == cMuda } )) > 0 //PROCURA TOTAL DE REFERENCIA
            @Li, 000 PSAY aTotais[nPos,2] PICTURE "@E 9999,999.99"
            @Li, 078 PSAY aTotais[nPos,3] PICTURE "@E 9999,999.99"
            @Li, 092 PSAY aTotais[nPos,4] PICTURE "@E 9999,999.99"
            @Li, 106 PSAY aTotais[nPos,5] PICTURE "@E 9999,999.99"
            @Li, 119 PSAY aTotais[nPos,6] PICTURE "@E 9999,999.99"
            Li+=2                          //SETA PROXIMA LINHA
         EndIf
         //cMuda := aDados[nI,16]
      EndIf
      //EndIf
      //##############################################################################
   Next
   Set Device To Screen
   Set Filter to
   If aReturn[5] = 1
      Set Printer TO
      dbCommitAll()
      Ourspool(wnrel)
   Endif
   MS_FLUSH()
return
///*
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//±±
