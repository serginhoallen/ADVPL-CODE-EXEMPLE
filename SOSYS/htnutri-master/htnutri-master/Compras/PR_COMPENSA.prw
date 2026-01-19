//{HT} ================================================================================
//{HT} 000020 = User Function HT100COMP()
//{HT} 000358 = Static Function sdtrc1( nIt, aVetor, oValComp, nSaldo, nNum )
//{HT} 000424 = user function axobras
//{HT} 000434 = USER FUNCTION AXORCA
//{HT} ================================================================================
#INCLUDE "Protheus.Ch"
// Posicoes das informacoes do Titulo Principal dentro do array aTitNF
#DEFINE POS_E2_PREFIXO 01
#DEFINE POS_E2_NUM  02
#DEFINE POS_E2_PARCELA 03
#DEFINE POS_E2_TIPO  04
#DEFINE POS_E2_FORNECE 05
#DEFINE POS_E2_LOJA  06
#DEFINE POS_E2_SALDO 07
#DEFINE POS_E2_MOEDA 08
#DEFINE POS_E2_VALOR 09
#DEFINE POS_E2_CONTRA 10
#DEFINE POS_E2_NATUREZ 11
User Function HT100COMP()
   //=====================================================//
   //MODULO: COM
   //NOMEAR: HT100COMP.PRW
   //NOMEFU: HT100COMP()
   //INICIO: 01/01/11
   //APL001: Compensação automática
   //TABELA: SE2
   //CHM001: MT100AGR; MT116AGR(); GERAF1()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nOpc
   Local oDlg1
   Local oDlg2
   Local nTit     := 0
   Local aTitNF   := {}
   Local cTitNF    := ""
   Local cTitPA    := ""
   Private cFornece := SE2->E2_FORNECE
   Private cNomFor := SE2->E2_NOMFOR
   Private cLoja   := SE2->E2_LOJA
   Private cPrefixo  := SE2->E2_PREFIXO
   Private cNumero  := SE2->E2_NUM
   Private nValor   := SE2->E2_VALOR
   Private nSaldo   := SE2->E2_SALDO
   Private cTipo   := SE2->E2_TIPO
   Private nMoeda   := SE2->E2_MOEDA
   Private cContra   := SE2->E2_CONTRA
   Private cNaturez  := SE2->E2_NATUREZ
   Private nValComp  := 0
   Private nSaldo   := 0
   Private nSaldComp := 0
   Private nResto   := 0
   Private oList
   Private oValComp
   Private aList     := Array( 0 )
   Private aListFIM  := Array( 0 )
   Private oOk       := Loadbitmap( GetResources(), 'LBOK' )
   Private oNo       := Loadbitmap( GetResources(), 'LBNO' )
   Private nSeq  := 0
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Busca o Titulo principal para que o usuario possa selecionar AS PARCELAS a serem compensadas ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cQuery := "SELECT E2_PREFIXO "
   cQuery += "  , E2_NUM "
   cQuery += "     , E2_PARCELA "
   cQuery += "     , E2_TIPO "
   cQuery += "     , E2_FORNECE "
   cQuery += "     , E2_LOJA "
   cQuery += "     , E2_SALDO "
   cQuery += "     , E2_MOEDA "
   cQuery += "     , E2_VALOR "
   cQuery += "     , E2_CONTRA, E2_NATUREZ "
   cQuery += "  FROM " + RetSqlName("SE2")
   cQuery += " WHERE D_E_L_E_T_ = ' ' "
   cQuery += "   AND E2_FILIAL  = '" + xFilial("SE2") + "'"
   cQuery += "   AND E2_FORNECE = '" + cFornece + "'"
   cQuery += "   AND E2_LOJA    = '" + cLoja  + "'"
   cQuery += "   AND E2_PREFIXO = '" + cPrefixo + "'"
   cQuery += "   AND E2_NUM   = '" + cNumero + "'"
   cQuery += "   AND E2_TIPO    = 'NF ' "
   cQuery += " ORDER BY E2_PARCELA "
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TITNF",.F.,.T.)
   DBSELECTAREA("TITNF")
   DBGOTOP("TITNF")
   WHILE !EOF("TITNF")
      aAdd( aTitNF, {E2_PREFIXO,;     //01
      E2_NUM,;     //02
      E2_PARCELA,;         //03
      E2_TIPO,;            //04
      E2_FORNECE,;         //05
      E2_LOJA,;    //06
      E2_SALDO,;    //07
      E2_MOEDA,;    //08
      E2_VALOR,;           //09
      E2_CONTRA,;       //10
      E2_NATUREZ } ) // 11
      DBSKIP()
   ENDDO
   DBSELECTAREA("TITNF")
   DbCloseArea()
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Para cada parcela do Titulo Principal, sera apresentada a tela para compensacao somente dessa PARCELA ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   For nTit := 1 To Len( aTitNF )
      cPrefixo := aTitNF[ nTit, POS_E2_PREFIXO ]
      cNumero  := aTitNF[ nTit, POS_E2_NUM  ]
      cParcela := aTitNF[ nTit, POS_E2_PARCELA  ]
      cTipo   := aTitNF[ nTit, POS_E2_TIPO   ]
      cFornece := aTitNF[ nTit, POS_E2_FORNECE  ]
      cLoja   := aTitNF[ nTit, POS_E2_LOJA  ]
      nSaldo   := aTitNF[ nTit, POS_E2_SALDO  ]
      nMoeda   := aTitNF[ nTit, POS_E2_MOEDA  ]
      nValor   := aTitNF[ nTit, POS_E2_VALOR  ]
      cContra := aTitNF[ nTit, POS_E2_CONTRA ]
      cNaturez := aTitNF[ nTit, POS_E2_NATUREZ ]
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Selecao dos Titulos PA a ser compensado  ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cQuery := "SELECT E2_PREFIXO "
      cQuery += "  , E2_NUM "
      cQuery += "     , E2_PARCELA "
      cQuery += "     , E2_TIPO "
      cQuery += "     , E2_EMISSAO "
      cQuery += "     , E2_VENCREA "
      cQuery += "     , E2_SALDO"
      cQuery += "     , E2_FORNECE "
      cQuery += "     , E2_LOJA "
      cQuery += "     , E2_CONTRA, E2_NATUREZ "
      cQuery += "  FROM " + RetSqlName("SE2")
      cQuery += " WHERE D_E_L_E_T_ = ' ' "
      cQuery += "   AND E2_FILIAL  = '" + xFilial("SE2") + "'"
      cQuery += "   AND E2_FORNECE = '" + cFornece + "'"
      cQuery += "   AND E2_LOJA    = '" + cLoja  + "'"
      cQuery += "   AND (E2_TIPO    = 'PA ' OR E2_TIPO='NDF') "  // REIMER 07/11/11
      cQuery += "   AND E2_SALDO   > 0  "
      //IF !EMPTY(cNumContra)
      //   cQuery+=" AND E2_CONTRA='"+cNumContra+"'"       ISOLADO EM 10/09 - MACHADO = SC=CONTRATO (TEM QUE TRATAR SEPARADO - PROCURAR SOLUCAO)
      //ENDIF
      //  MEMOWRITE("C:\TESTE.TXT",CQUERY)
      cQuery += " ORDER BY E2_EMISSAO, R_E_C_N_O_ "
      cQuery := ChangeQuery(cQuery)
      DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PAS",.F.,.T.)
      DBSELECTAREA("PAS")
      DBGOTOP("PAS")
      aList := {}
      WHILE !EOF("PAS")
         aAdd( aList, { .F.,;        //01
         E2_PREFIXO,;     //02
         E2_NUM,;     //03
         E2_PARCELA,;         //04
         E2_TIPO,;            //05
         STOD(E2_EMISSAO),;   //06
         STOD(E2_VENCREA),;   //07
         E2_SALDO,;    //08
         nSaldComp,;    //09
         E2_FORNECE,;         //10
         E2_LOJA,;    //11
         E2_CONTRA,;        //12
         E2_NATUREZ } )  // 13
         DBSKIP()
      ENDDO
      DBSELECTAREA("PAS")
      DbCloseArea()
      nResto := nSaldo
      nOpca  := 0
      // Caso tenha encontrado registros e confirme a compensacao, irao aparecer a tela do Titulo NF e a tela dos RA's para compensacao
      If !Empty(aList) .And. MsgYesNo( "Deseja compensar os Adiantamentos de Títulos localizados ?", "Adiantamento de Títulos" )
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Apresentacao da parcela do Titulo principal a ser compensado ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         DEFINE MSDIALOG oDlg1 FROM 88,31 TO 275,485 TITLE "Compensação de Titulos a Pagar-HT100COMP" PIXEL
         @ 00, 002 TO 30,227 OF oDlg1 PIXEL
         @ 07, 006 SAY "Prefixo"       SIZE 21, 7 OF oDlg1 PIXEL
         @ 07, 032 SAY "Número"              SIZE 22, 7 OF oDlg1 PIXEL
         @ 06, 072 SAY "Parcela"             SIZE 23, 7 OF oDlg1 PIXEL
         @ 06, 098 SAY "Tipo"                SIZE 14, 7 OF oDlg1 PIXEL
         @ 06, 124 SAY "Fornecedor"          SIZE 34, 7 OF oDlg1 PIXEL
         @ 06, 195 SAY "Loja"                SIZE 14, 7 OF oDlg1 PIXEL
         @ 15, 006 MSGET cPrefixo WHEN .F. SIZE 19, 10 OF oDlg1 PIXEL
         @ 15, 032 MSGET cNumero  VALID !EMPTY(cNumero) WHEN .F. SIZE 39, 10 OF oDlg1 PIXEL
         @ 15, 072 MSGET cParcela   WHEN .F. SIZE 20, 10 OF oDlg1 PIXEL
         @ 15, 098 MSGET cTipo    PICTURE "@!" VALID !EMPTY(cTipo)  WHEN .F. SIZE 12, 10 OF oDlg1 PIXEL
         @ 15, 124 MSGET cFornece   WHEN .F. SIZE 70, 10 OF oDlg1 PIXEL
         @ 15, 195 MSGET cLoja      WHEN .F. SIZE 16, 10 OF oDlg1 PIXEL
         @ 31, 002 TO 62,227 OF oDlg1 PIXEL
         @ 38, 006 SAY "Saldo"               SIZE 34, 7 OF oDlg1 PIXEL
         @ 38, 060 SAY "Moeda"               SIZE 21, 7 OF oDlg1 PIXEL
         @ 38, 085 SAY "Valor a Compensar"   SIZE 55, 7 OF oDlg1 PIXEL
         @ 38, 142 SAY "Data da Baixa"       SIZE 45, 7 OF oDlg1 PIXEL
         @ 47, 006 MSGET nSaldo    PICTURE "@E 9999,999,999.99"    WHEN .F. SIZE 41, 10 OF oDlg1 PIXEL
         @ 47, 060 MSGET nMoeda    PICTURE "@E 999"        WHEN .F. SIZE 18, 10 OF oDlg1 PIXEL
         @ 47, 085 MSGET nValor    PICTURE "@E 9999,999,999.99"     WHEN .F. SIZE 52, 10 OF oDlg1 PIXEL
         @ 47, 142 MSGET dDataBase  WHEN .F. SIZE 41,10 OF oDlg1 PIXEL
         DEFINE SBUTTON FROM 68, 167 TYPE 1 ENABLE ACTION (nOpca:=1,oDLg1:End()) OF oDlg1
         DEFINE SBUTTON FROM 68, 195 TYPE 2 ENABLE ACTION (nOpca:=0,oDlg1:End()) OF oDlg1
         ACTIVATE MSDIALOG oDlg1 CENTERED
         IF nOPCA <> 1
            Exit
         EndIf
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Selecao dos PA's do Fornecedor para serem compensados ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         Define MSDialog oDlg Title 'Selecione os títulos-HT100COMP' From 0,0 To 32,126 Of oMainWnd
         @ 30,010 BUTTON "Seleciona Todos"                 SIZE 50,18 ACTION ( sdtrc1( oList:nAt, aList, oValComp, nResto, 1 ) ) OF oDlg PIXEL
         @ 50,010 BUTTON "Inverte Seleção"                 SIZE 50,18 ACTION ( sdtrc1( oList:nAt, aList, oValComp, nResto, 2 ) ) OF oDlg PIXEL
         @ 30,100 SAY    "Valor do documento de Entrada"     SIZE 90,10 OF oDlg PIXEL
         @ 50,100 SAY    "Valor a Compensar"                 SIZE 90,10 OF oDlg PIXEL
         @ 30,180 MSGET  nSaldo     PICTURE "@E 9999,999,999.99" WHEN .F.  SIZE 70,10 OF oDlg PIXEL
         @ 30,270 MSGET  cNomFor  WHEN .F.  SIZE 130,10 OF oDlg PIXEL
         @ 50,180 MSGET  oValComp  VAR nValComp   PICTURE "@E 9999,999,999.99" WHEN .F.  SIZE 70,10 OF oDlg PIXEL
         @ 70,00  ListBox oList ;
         Fields Header  '  ','Prefixo', 'Número', 'Parcela', 'Tipo', 'Emissão', 'Vencimento', 'Saldo Título', 'Valor a Compensar', 'Fornecedor', 'Loja', 'Contrato', 'Naturez' ;
         Size 500, 182 Pixel Of oDlg ;
         On dblClick( aList := sdtrc1( oList:nAt, aList, oValComp, nResto, 3 ), oList:Refresh() )
         oList:SetArray( aList )
         oList:bLine := { || { If( aList[ oList:nAt, 01 ], oOk, oNo ), ;
         aList[ oList:nAt, 02 ],;
         aList[ oList:nAt, 03 ],;
         aList[ oList:nAt, 04 ],;
         aList[ oList:nAt, 05 ],;
         aList[ oList:nAt, 06 ],;
         aList[ oList:nAt, 07 ],;
         Transform( aList[ oList:nAt, 08 ], "@E 9999,999,999.99" ),;
         Transform( aList[ oList:nAt, 09 ], "@E 9999,999,999.99" ),;
         aList[ oList:nAt, 10 ],;
         aList[ oList:nAt, 11 ],;
         aList[ oList:nAt, 13 ] } }
         Activate MsDialog oDlg On Init EnchoiceBar( oDlg, {||( nOpc := 1, oDlg:End() )}, {||( nOpc := 0, oDlg:End() )},, ) Centered
         If nOpc <> 1
            Exit
         EndIf
         Begin Transaction
            //Aqui verifico os Titulos que serão
            //compesados apos o botão OK ser clicado!
            For nX := 1 to Len(aList)
               If aList[nX,1] == .T.
                  //Dados da PA!
                  cPrefixPA  := aList[nX,02]
                  cNumPA     := aList[nX,03]
                  cParcPA   := aList[nX,04]
                  cTipoPA   := aList[nX,05]
                  nValPA    := aList[nX,09]
                  cFornecPA  := aList[nX,10]
                  cLojaPA   := aList[nX,11]
                  cNatPA    := aList[nX,13]
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Query para verificar a ultima sequencia gravada na Movimentação Bancária. MACHADO-28/06/13
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  //MANPA1        PA M0149401
                  cQuery := "SELECT MAX( E5_SEQ ) AS MAIOR_SEQ "
                  cQuery += "  FROM " + RetSqlName("SE5")
                  cQuery += " WHERE E5_DOCUMEN = '" + cPrefixPA+cNumPA+cParcPA+cTipoPA+cFornecPA+cLojaPA+ "' AND D_E_L_E_T_ = ''"
                  cQuery := ChangeQuery(cQuery)
                  DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QSEQ",.F.,.T.)
                  DbSelectArea("QSEQ")
                  DbGoTop()
                  // Sequencia de Lançamentos na Movimentação Bancária
                  nSeq := Val( QSEQ->MAIOR_SEQ ) + 1
                  DbSelectArea("QSEQ")
                  DbCloseArea()
                  // Carrega as informacoes para gravar do SE5->E5_DOCUM
                  cTitNF := cPrefixPA + cNumPA  + cParcPA  + cTipoPA + cFornecPA + cLojaPA
                  cTitPA := cPrefixo  + cNumero + cParcela + cTipo   + cLoja
                  //Movimentacao Bancaria do Titulo NF
                  DbSelectArea("SE5")
                  RecLock("SE5",.T.)
                  SE5->E5_FILIAL   := xFILIAL("SE5")
                  SE5->E5_FILORIG  := xFILIAL("SE5")
                  SE5->E5_DATA    := dDataBase
                  SE5->E5_TIPO    := cTipo
                  SE5->E5_VALOR    := aList[nX, 09]   //   nValComp
                  SE5->E5_DOCUMEN  := cTitNF
                  SE5->E5_RECPAG   := "P"
                  SE5->E5_BENEF   := POSICIONE("SA2",1,xFILIAL("SA2")+cFornece+cLoja,"A2_NREDUZ")
                  SE5->E5_HISTOR   := "COMPENS. ADIANTAMENTO"
                  SE5->E5_TIPODOC  := "CP"
                  SE5->E5_VLMOED2  := aList[nX, 09]   //   nValComp
                  SE5->E5_LA     := "N"
                  SE5->E5_PREFIXO  := cPrefixo
                  SE5->E5_NUMERO   := cNumero
                  SE5->E5_PARCELA  := cParcela
                  SE5->E5_CLIFOR   := cFornece
                  SE5->E5_LOJA    := cLoja
                  SE5->E5_DTDIGIT  := dDataBase
                  SE5->E5_MOTBX   := "CMP"
                  SE5->E5_SEQ     := Strzero(nSeq,2)
                  SE5->E5_DTDISPO  := dDataBase
                  SE5->E5_FORNADT  := cFornece
                  SE5->E5_LOJAADT  := cLoja
                  SE5->E5_FORNECE  := cFornece
                  SE5->E5_NATUREZ  := cNaturez
                  SE5->E5_LOTE      := "8850"
                  MsUnLock()
                  //Movimentacao Bancaria do Titulo PA
                  DbSelectArea("SE5")
                  RecLock("SE5",.T.)
                  SE5->E5_FILIAL   := xFILIAL("SE5")
                  SE5->E5_FILORIG  := xFILIAL("SE5")
                  SE5->E5_DATA    := dDataBase
                  SE5->E5_TIPO    := cTipoPA
                  SE5->E5_VALOR    := aList[nX, 09]   //   nValComp
                  SE5->E5_DOCUMEN   := cTitPA
                  SE5->E5_RECPAG   := "P"
                  SE5->E5_BENEF   := POSICIONE("SA2",1,xFILIAL("SA2")+cFornecPA+cLojaPA,"A2_NREDUZ")
                  SE5->E5_HISTOR   := "BAIXA POR COMPENSACÃO"
                  SE5->E5_TIPODOC  := "BA"
                  SE5->E5_VLMOED2  := aList[nX, 09]   //   nValComp
                  SE5->E5_LA     := "N"
                  SE5->E5_PREFIXO  := cPrefixPA
                  SE5->E5_NUMERO   := cNumPA
                  SE5->E5_PARCELA  := cParcPA
                  SE5->E5_CLIFOR   := cFornecPA
                  SE5->E5_LOJA    := cLojaPA
                  SE5->E5_DTDIGIT  := dDataBase
                  SE5->E5_MOTBX   := "CMP"
                  SE5->E5_SEQ     := Strzero(nSeq,2)
                  SE5->E5_DTDISPO  := dDataBase
                  SE5->E5_FORNADT  := cFornecPA
                  SE5->E5_LOJAADT  := cLojaPA
                  SE5->E5_FORNECE  := cFornecPA
                  SE5->E5_NATUREZ := cNatPA
                  MsUnLock()
                  //Dando baixa no Titulo do PA!
                  DbSelectArea("SE2")
                  DbSetOrder(1)
                  If DbSeek(xFilial("SE2") + cPrefixPA + cNumPA + cParcPA + cTipoPA + cFornecPA + cLojaPA , .F.)
                     RecLock("SE2",.F.)
                     SE2->E2_BAIXA   := dDataBase
                     SE2->E2_MOVIMEN  := dDataBase
                     SE2->E2_SALDO    -= nValPA
                     SE2->E2_VALLIQ   += nValPA
                     MsUnLock()
                  EndIf
               EndIf
            Next
            //Apos a compensação dos títulos, dou baixa no Título Original
            DbSelectArea("SE2")
            DbSetOrder(1)
            If DbSeek(xFilial("SE2") + cPrefixo + cNumero + cParcela + cTipo + cFornece + cLoja , .F.)
               RecLock("SE2",.F.)
               SE2->E2_BAIXA  := dDataBase
               SE2->E2_MOVIMEN := dDataBase
               SE2->E2_SALDO    -= nValComp
               SE2->E2_VALLIQ   += nValComp
               SE2->E2_LOTE  := '8850'
               MsUnLock()
            EndIf
         End Transaction
      else
         //alert("Nao foram localizados titulos compensaveis")
      EndIf // If !Empty(aList) ...
   Next //For nTit := 1 To Len( aTitNF )
Return
Static Function sdtrc1( nIt, aVetor, oValComp, nSaldo, nNum )
   //=====================================================//
   //MODULO: COM
   //NOMEAR: HT100COMP.PRW
   //NOMEFU: sdtrc1
   //INICIO: 07/08/09
   //APL001: Marca / Desmarca todos ou o título selecionado da tela
   //TABELA:
   //CHM001: Ht100Comp() via botao
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nResto := nSaldo
   Local nT := 0
   // Seleciona todos ou inverte a selecao
   If nNum <> 3
      For nT := 1 to Len( aVetor )
         // Seleciona todos
         If nNum = 1
            aVetor[ nT, 1 ] := .T.
         Else // Inverte a selecao
            aVetor[ nT, 1 ] := !aVetor[ nT, 1 ]
         EndIf
      Next
   Else
      //Este vai selecionando conforme o titulo posicionado
      aVetor[ nIt, 1 ] := !aVetor[ nIt, 1 ]
   EndIf
   //Reinicio a Variavel ValComp que sempre será atualizada
   //quando um elemento da lista for selecionado!!!
   //Varro a lista e somo os valores!!!!
   //Depois devo checar se o valor total bate com o saldo
   //a compensar numa funcão TUDO_OK!!!
   nValComp := 0
   For nT := 1 to Len(aList)
      If aVetor[nT,1] == .T.
         //Se o titulo escolhido for menor ou igual
         //ao valor da nota a compensar, o saldo a
         //compensar recebe o valor do título...
         If aVetor[nT,8] <= nResto
            aVetor[nT,9] := aVetor[nT,8]
            nValComp   += aVetor[nT,9]
            nResto   -= aVetor[nT,9]
         Else
            //Aqui, se o titulo for maior do que o saldo a compesar,
            //Compenso apenas o valor restante, deixando o titulo parcial!
            aVetor[nT,9] := nResto
            nValComp   += aVetor[nT,9]
            //Se no caso o resto for igual a zero, desmarco o item...
            //...já que não faz sentido seleciona-lo!
            If nResto <= 0
               aVetor[ nT, 1 ] := .F.
            Endif
         EndIf
      Else
         //Caso o item esteja selecionado,
         //...o valor a compensar é zero!!!
         aVetor[nT,9] := 0
      Endif
   Next nT
   //ObjectMethod: digo o nome do objeto e passo o que quero fazer,
   //no caso dar um refresh na caixa do valor a compensar!
   ObjectMethod(oValComp,"Refresh()")
Return( aVetor )
//***************************************************************
user function axobras
   // 23/01/14 = para uso no campos C7_OBRA e D1_OBRA.
   Local cVldAlt  := ".T."
   Local cVldExc  := ".T."
   Private cString:= "ZOB"
   dbSelectArea("ZOB")
   AxCadastro(cString,"Cadastro de Obras-Grupo HTNutri",cVldExc,cVldAlt)
return .t.
//******************************************************************//
USER FUNCTION AXORCA
   // axcadastro para informar os limites de valores para os centro de custo.
   // nao posso usar a CTT pq ela é compartilhada, e cada empresa deve ter seu limite exclusivo.
   // MENU SIGAFIN/FINANCEIRO/ATUALIZAÇÕES/HTNUTRI
   Local cVldAlt  := ".T."
   Local cVldExc  := ".T."
   Private cString:= "ZOR"
   dbSelectArea("ZOR")
   AxCadastro(cString,"Orçamento Por Centro de Custo",cVldExc,cVldAlt)
RETURN .t.
//******************************************************************//