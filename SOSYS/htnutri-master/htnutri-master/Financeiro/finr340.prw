//{HT} ================================================================================
//{HT} 000024 = USER Function HFINR340()
//{HT} 000032 = STATIC Function FinR340R3()
//{HT} 000095 = Static Function FA340IHT(lEnd,wnRel,cString)
//{HT} 000656 = Static Function ImpSubTot(nTit1,nTit2,nTit3,nTit4,nTit5,nTit6,nTit7,nTit8,nTit9,nDecs)
//{HT} 000672 = Static Function ImpTotg(nTot1,nTot2,nTot3,nTot4,nTot5,nTot6,nTot7,nTot8,nTot9,aMotBx,nDecs)
//{HT} 000689 = Static Function SayValor(nNum,nTam,lInvert,nDecs)
//{HT} 000699 = Static Function Fr340Skip()
//{HT} 000732 = STATIC Function ImpFil340(nTotFil1,nTotFil2,nTotFil3,nTotFil4,nTotFil5,nTotFil6,nTotFil7,nTotFil8,nTotFil9,nDecs,cFilSm0)
//{HT} 000752 = Static Function AdmAbreSM0()
//{HT} 000778 = Static Function AjustaSX()
//{HT} ================================================================================
//‡#Include "FINR340.CH"
#Include "PROTHEUS.CH"
#Define I_CORRECAO_MONETARIA         1
#Define I_DESCONTO                   2
#Define I_JUROS                      3
#Define I_MULTA                      4
#Define I_VALOR_RECEBIDO             5
#Define I_VALOR_PAGO                 6
#Define I_RECEB_ANT                  7
#Define I_PAGAM_ANT                  8
#Define I_MOTBX                      9
USER Function HFINR340()
   Local oReport
   Local aArea := GetArea()
   AjustaSX()
   FinR340R3() // Executa versão anterior do fonte
   RestArea(aArea)
Return
STATIC Function FinR340R3()
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Define Variaveis                                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Local cDesc1 :="Este programa ir  emitir a posi‡„o de clientes "
   Local cDesc2 :="referente a data base do sistema."
   Local cDesc3 :=""
   Local cString:="SE1"
   Private aLinha:={}
   Private aReturn:={ OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
   Private cPerg:="FIN340"
   Private cabec1,cabec2,titulo,wnrel,tamanho:="G",nomeprog:="FINR340"
   Private nLastKey := 0
   Private aOrd :={OemToAnsi("Por Codigo"),OemToAnsi("Por Nome") }
   //ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Definicao dos cabecalhos                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   titulo:= OemToAnsi("Posicao dos Clientes ")
   cabec1:= OemToAnsi("Prf Numero      PC  Tip Valor Original Emissao    Vencto     Baixa                                     R  E  C  E  B  I  M  E  N  T  O  S                                                                       ")
   cabec2:= OemToAnsi("                                                                           Descontos  Abatimentos        Juros        Multa  Corr. Monet    Valor Baixado  Rec.Antecip.      Saldo Atual  Motivo           Situacao   Port.")
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica as perguntas selecionadas                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   ALERT("Para Conciliação contabil")
   pergunte("FIN340",.F.)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Variaveis utilizadas para parametros                         ³
   //³ mv_par01            // do Cliente                            ³
   //³ mv_par02            // Ate o Cliente                         ³
   //³ mv_par03            // Da Loja                               ³
   //³ mv_par04            // Ate a Loja                            ³
   //³ mv_par05            // Da Emissao                            ³
   //³ mv_par06            // Ate a Emissao                         ³
   //³ mv_par07            // Do Vencimento                         ³
   //³ mv_par08            // Ate o Vencimento                      ³
   //³ mv_par09            // Imprime os t¡tulos provis¢rios        ³
   //³ mv_par10            // Qual a moeda                          ³
   //³ mv_par11            // Reajusta pela DataBase ou Vencto      ³
   //³ mv_par12            // Considera Faturados                   ³
   //³ mv_par13            // Imprime Outras Moedas                 ³
   //³ mv_par14            // Considera Data Base                   ³
   //³ mv_par15            // Imprime Nome? (Razao Social/N.Reduzid)³
   //³ mv_par16            // Natureza De ?                         ³
   //³ mv_par17            // Natureza Ate?                         ³
   //³ mv_par18            // Considera Liquidados?                 ³
   //³ mv_par20   // Consid Filiais  ?       ³
   //³ mv_par21   // da filial       ³
   //³ mv_par22   // a flial         ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Envia controle para a funcao SETPRINT                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   wnrel:="FINR340"            //Nome Default do relatorio em Disco
   wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   RptStatus({|lEnd| Fa340IHT(@lEnd,wnRel,cString)},Titulo)
Return
Static Function FA340IHT(lEnd,wnRel,cString)
   Local CbTxt,cbCont
   Local nTotAbat:=0,nOrdem
   Local nTit1:=0,nTit2:=0,nTit3:=0,nTit4:=0,nTit5:=0,nTit6:=0,nTit7:=0,nTit8:=0,nTit9:=0
   Local nTot1:=0,nTot2:=0,nTot3:=0,nTot4:=0,nTot5:=0,nTot6:=0,nTot7:=0,nTot8:=0,nTot9:=0
   Local cForAnt:=Space(6)
   Local lContinua := .T.
   Local aValor:={0,0,0,0,0,0,0,0,""}
   Local nSaldo:=0
   Local nMoeda:=0
   Local dDataMoeda:=dDataBase
   Local aSituacao :={"Carteira","Simples","Descontada","Caucionada",;
   "Vinculada","Advogado","Judicial","Caucao Desc.",;
   "Protesto","Acordo","Cartorio" }
   LOCAL cCond1,cCond2,cChave,cIndex
   #IFDEF TOP
      Local aStru  := SE1->(dbStruct()), ni
      Local cOrder
   #ENDIF
   Local cFilterUser := aReturn[7]
   Local ndecs :=Msdecimais(mv_par10)
   Local cMotivo:= " "
   Local aMotBx := {}
   Local nValor:= 0
   Local nPos := 0
   Local cAliasSA1 := "SA1"
   Local cSitCobr := " "
   Local nTotFil1:=0
   Local nTotFil2:=0
   Local nTotFil3:=0
   Local nTotFil4:=0
   Local nTotFil5:=0
   Local nTotFil6:=0
   Local nTotFil7:=0
   Local nTotFil8:=0
   Local nTotFil9:=0
   Local aFiliais:= {}
   Local lVerFil := .F.
   Local nInc  := 0
   Local aSM0  := AdmAbreSM0()
   Local cFilOld := cFilAnt
   Local cFilSm0 := ""
   Local lCS:= lPI:= lCF:= .T.
   Local cSeek:= ""
   PRIVATE cFilDe,cFilAte
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cbtxt    := SPACE(10)
   cbcont   := 0
   li       := 80
   m_pag    := 1
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Atribui valores as variaveis ref a filiais                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Atribui valores as variaveis ref a filiais                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cFilDe  := cFilAnt
   cFilAte := cFilAnt
   aFiliais := FinRetFil()
   For nInc := 1 To Len( aSM0 )
      cFilSm0 := ""
      If aSM0[nInc][1] == cEmpAnt .AND. (aSM0[nInc][2] >= cFilDe .and. aSM0[nInc][2] <= cFilAte)
         cFilAnt := aSM0[nInc][2]
         cFilSm0 := aSM0[nInc][2] + ' - ' + aSM0[nInc][7]
         nMoeda := mv_par10
         Titulo += " - " + GetMv("MV_MOEDA"+Str(nMoeda,1))
         nOrdem := aReturn[8]
         dbSelectArea("SE1")
         IF nOrdem = 1
            dbSetOrder(2)
            cChave := IndexKey()
            dbSeek(xFilial("SE1")+mv_par01+mv_par03,.t.)
            cCond1 := 'SE1->E1_CLIENTE+SE1->E1_LOJA <= mv_par02+mv_par04 .and. SE1->E1_FILIAL == xFilial("SE1")'
            cCond2 := "SE1->E1_CLIENTE+SE1->E1_LOJA"
            #IFDEF TOP
               cOrder := SqlOrder(cChave)
            #ENDIF
         Else
            If MV_PAR15=1
               cChave  := "E1_FILIAL+E1_NOMCLI+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO"
            Else
               cChave  := "E1_FILIAL+E1_NOMCLI+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO"
            EndIf
            #IFDEF TOP
               If TCSrvType() == "AS/400"
                  cIndex := CriaTrab(nil,.f.)
                  dbSelectArea("SE1")
                  IndRegua("SE1",cIndex,cChave,,FR340FIL(),OemToAnsi("Selecionando Registros..."))
                  nIndex := RetIndex("SE1")
                  dbSetOrder(nIndex+1)
               Else
                  cOrder := SqlOrder(cChave)
               EndIf
            #ELSE
               cIndex := CriaTrab(nil,.f.)
               dbSelectArea("SE1")
               IndRegua("SE1",cIndex,cChave,,FR340FIL(),OemToAnsi("Selecionando Registros..."))
               nIndex := RetIndex("SE1")
               dbSetIndex(cIndex+OrdBagExt())
               dbSetOrder(nIndex+1)
            #ENDIF
            cCond1 := ".T."
            cCond2 := "SE1->E1_NOMCLI+SE1->E1_CLIENTE+SE1->E1_LOJA"
            SE1->( dbGoTop() )
         EndIf
         SetRegua(RecCount())
         #IFDEF TOP
            If TcSrvType() != "AS/400"
               If Select("NEWSE1") > 0
                  dbSelectArea("NEWSE1")
                  dbCloseArea()
               Endif
               ChkFile("SE1",.F.,"NEWSE1")
               dbSelectArea("SE1")
               aStru := dbStruct()
               // Montagem do SELECT apenas com os campos necessarios ao relatorio
               cQuery := "SELECT DISTINCT "
               if nOrdem == 1
                  cQuery += " SE1.E1_FILIAL, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_NOMCLI, "
               else
                  cQuery += " SE1.E1_FILIAL, SE1.E1_NOMCLI, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, "
               endif
               cQuery += " SE1.E1_NATUREZ, SE1.E1_SITUACA, SE1.E1_PORTADO, SE1.E1_SALDO, SE1.E1_MOEDA, SE1.E1_RECIBO, SE1.E1_ORIGEM, "
               cQuery += " SE1.E1_EMISSAO, SE1.E1_VENCREA, SE1.E1_BAIXA, SE1.E1_FATURA, SE1.E1_DTFATUR, SE1.E1_VALLIQ,"
               cQuery += " SE1.E1_VALOR,SE1.E1_SDACRES,SE1.E1_SDDECRE,SE1.E1_TXMOEDA,SE1.E1_ACRESC,SE1.E1_DECRESC,SE1.R_E_C_N_O_ RECNO, "
               cQuery += " SE1.E1_INSS, SE1.E1_CSLL, SE1.E1_COFINS, SE1.E1_PIS, SE1.E1_IRRF, "
               cQuery += " SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, SA1.A1_NREDUZ "
               cQuery += " FROM " + RetSqlName("SE1") +" SE1 "
               cQuery += " JOIN " + RetSQLName("SE5") + " SE5 "
               cQuery += "   ON  SE5.E5_FILIAL  = '" + xFilial("SE5") + "' AND "
               cQuery += "       SE5.E5_PREFIXO = SE1.E1_PREFIXO AND "
               cQuery += "       SE5.E5_NUMERO  = SE1.E1_NUM     AND "
               cQuery += "       SE5.E5_PARCELA = SE1.E1_PARCELA AND "
               cQuery += "       SE5.E5_TIPO    = SE1.E1_TIPO   AND "
               cQuery += "       SE5.E5_RECPAG  = 'R'           AND "
               cQuery += "       SE5.E5_MOTBX   <> 'DSD'        AND "
               If mv_par18 == 2
                  cQuery += "    SE5.E5_MOTBX   <> 'LIQ'        AND "
               EndIf
               cQuery += "       SE5.D_E_L_E_T_ = ' ' "
               cQuery += " JOIN " + RetSqlName("SA1") + " SA1 "
               cQuery += "   ON  SA1.A1_FILIAL = '" + xFilial("SA1") + "' AND "
               cQuery += "       SA1.A1_COD = SE1.E1_CLIENTE AND "
               cQuery += "       SA1.A1_LOJA = SE1.E1_LOJA  AND "
               cQuery += "       SA1.D_E_L_E_T_ = ' ' "
               cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
               cQuery += " AND SE1.E1_CLIENTE between '" + mv_par01        + "' AND '" + mv_par02       + "'"
               cQuery += " AND SE1.E1_LOJA    between '" + mv_par03        + "' AND '" + mv_par04       + "'"
               cQuery += " AND SE1.E1_EMISSAO between '" + DTOS(mv_par05)  + "' AND '" + DTOS(mv_par06) + "'"
               cQuery += " AND SE1.E1_VENCREA between '" + DTOS(mv_par07)  + "' AND '" + DTOS(mv_par08) + "'"
               cQuery += " AND SE1.E1_TIPO NOT LIKE '%-' "
               cQuery += " AND SE1.E1_EMISSAO <=  '"     + DTOS(dDataBase) + "'"
               cQuery += " AND SE1.E1_NATUREZ between '" + mv_par16        + "' AND '" + mv_par17       + "'"
               If mv_par09 == 2
                  cQuery += " AND SE1.E1_TIPO <> '"+MVPROVIS+"'"
               EndIf
               If mv_par12 == 2
                  cQuery += " AND SE1.E1_FATURA IN('"+Space(Len(E1_FATURA))+"','NOTFAT') "
               Endif
               If mv_par19 == 2
                  cQuery += "AND (( SE1.E1_RECIBO <> '"+Space(Len(SE1->E1_RECIBO))+"'"
                  cQuery += "AND SE1.E1_ORIGEM = 'FINA087A') OR (SE1.E1_RECIBO = '"+Space(Len(SE1->E1_RECIBO))+"') )"
               Endif
               cQuery += " AND SE1.D_E_L_E_T_ = ' '"
               cQuery += " UNION SELECT "
               if nOrdem == 1
                  cQuery += " SE1.E1_FILIAL, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_NOMCLI, "
               else
                  cQuery += " SE1.E1_FILIAL, SE1.E1_NOMCLI, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, "
               endif
               cQuery += " SE1.E1_NATUREZ, SE1.E1_SITUACA, SE1.E1_PORTADO, SE1.E1_SALDO, SE1.E1_MOEDA, SE1.E1_RECIBO, SE1.E1_ORIGEM, "
               cQuery += " SE1.E1_EMISSAO, SE1.E1_VENCREA, SE1.E1_BAIXA, SE1.E1_FATURA, SE1.E1_DTFATUR, SE1.E1_VALLIQ,"
               cQuery += " SE1.E1_VALOR,SE1.E1_SDACRES,SE1.E1_SDDECRE,SE1.E1_TXMOEDA,SE1.E1_ACRESC,SE1.E1_DECRESC,SE1.R_E_C_N_O_ RECNO, "
               cQuery += " SE1.E1_INSS, SE1.E1_CSLL, SE1.E1_COFINS, SE1.E1_PIS, SE1.E1_IRRF, "
               cQuery += " SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, SA1.A1_NREDUZ "
               cQuery += " FROM " + RetSqlName("SE1") +" SE1 "
               cQuery += " JOIN " + RetSqlName("SA1") + " SA1 "
               cQuery += "   ON  SA1.A1_FILIAL = '" + xFilial("SA1") + "' AND "
               cQuery += "       SA1.A1_COD = SE1.E1_CLIENTE AND "
               cQuery += "       SA1.A1_LOJA = SE1.E1_LOJA  AND "
               cQuery += "       SA1.D_E_L_E_T_ = ' ' "
               cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
               cQuery += " AND SE1.E1_CLIENTE between '" + mv_par01        + "' AND '" + mv_par02       + "'"
               cQuery += " AND SE1.E1_LOJA    between '" + mv_par03        + "' AND '" + mv_par04       + "'"
               cQuery += " AND SE1.E1_EMISSAO between '" + DTOS(mv_par05)  + "' AND '" + DTOS(mv_par06) + "'"
               cQuery += " AND SE1.E1_VENCREA between '" + DTOS(mv_par07)  + "' AND '" + DTOS(mv_par08) + "'"
               cQuery += " AND SE1.E1_TIPO NOT LIKE '%-' "
               cQuery += " AND SE1.E1_TIPO NOT LIKE 'RA' "
               cQuery += " AND SE1.E1_EMISSAO <=  '"     + DTOS(dDataBase) + "'"
               cQuery += " AND SE1.E1_NATUREZ between '" + mv_par16        + "' AND '" + mv_par17       + "'"
               If mv_par09 == 2
                  cQuery += " AND SE1.E1_TIPO <> '"+MVPROVIS+"'"
               EndIf
               If mv_par12 == 2
                  cQuery += " AND SE1.E1_FATURA IN('"+Space(Len(E1_FATURA))+"','NOTFAT') "
               Endif
               If mv_par19 == 2
                  cQuery += "AND (( SE1.E1_RECIBO <> '"+Space(Len(SE1->E1_RECIBO))+"'"
                  cQuery += "AND SE1.E1_ORIGEM = 'FINA087A') OR (SE1.E1_RECIBO = '"+Space(Len(SE1->E1_RECIBO))+"') )"
               Endif
               cQuery += " AND SE1.E1_SALDO = SE1.E1_VALOR "
               cQuery += " AND SE1.D_E_L_E_T_ = ' '"
               cQuery += " ORDER BY " + cOrder
               cQuery := ChangeQuery(cQuery)
               dbSelectArea("SE1")
               dbCloseArea()
               dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE1', .T., .T.)
               For ni := 1 to Len(aStru)
                  If aStru[ni,2] != 'C' .and. FieldPos(aStru[ni,1]) > 0
                     TCSetField('SE1', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
                  Endif
               Next
               If (SE1->(EOF()))
                  lContinua := .F.
               Else
                  lContinua := .T.
               EndIf
               cAliasSA1 := "SE1"
            EndIf
         #ENDIF
         While !Eof() .And. lContinua .And. &cCond1
            #IFNDEF TOP
               // Nao considera Ti. Liquidados ou geradores de liquidacao
               dbSelectArea("SE5")
               dbSetorder(5)
               IF SE5->(MsSeek(xFilial('SE5')+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO))
                  cChaveE1 := "xFilial('SE1')+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO"
                  cChaveE5 := "xFilial('SE5')+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO"
                  While !EOF() .And. (&(cChaveE1) == &(cChaveE5))
                     If (mv_par18 == 2 .AND. SE5->E5_MOTBX == "LIQ" ) .OR. SE5->E5_MOTBX == "DSD"
                        lSai := .T.
                        Exit
                     EndIf
                     SE5->(dbSkip())
                  Enddo
                  If lSai
                     SE1->(dbSkip())
                     Loop
                  Endif
               Endif
               dbSelectArea("SE1")
            #ENDIF
            If lEnd
               @PROW()+1,001 PSAY OemToAnsi("CANCELADO PELO OPERADOR")
               Exit
            Endif
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Considera filtro do usuario                                  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            #IFDEF TOP
               If TcSrvType() != "AS/400"
                  dbSelectArea("NEWSE1")
                  dbGoto(SE1->RECNO)
               Endif
            #Endif
            If !Empty(cFilterUser).and.!(&cFilterUser)
               dbSelectArea("SE1")
               dbSkip()
               Loop
            Endif
            dbSelectArea("SE1")
            nCont:=1
            nTit1:=nTit2:=nTit3:=nTit4:=nTit5:=nTit6:=nTit7:=nTit8:=nTit9:=0
            cForAnt:= &cCond2
            While &cCond2 == cForAnt .And. lContinua .And. &cCond1 .And. !Eof()
               #IFNDEF TOP
                  If mv_par19 == 2
                     If (!Empty(SE1->E1_RECIBO) .And. SE1->E1_ORIGEM <> "FINA087A")
                        SE1->( dbSkip() )
                        Loop
                     Endif
                  Endif
               #ENDIF
               If lEnd
                  @PROW()+1,001 PSAY OemToAnsi("CANCELADO PELO OPERADOR")  //"CANCELADO PELO OPERADOR"
                  lContinua := .F.
                  Exit
               Endif
               IncRegua()
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Considera filtro do usuario                                  ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               #IFDEF TOP
                  If TcSrvType() != "AS/400"
                     dbSelectArea("NEWSE1")
                     dbGoto(SE1->RECNO)
                  Endif
               #Endif
               If !Empty(cFilterUser).and.!(&cFilterUser)
                  dbSelectArea("SE1")
                  dbSkip()
                  Loop
               Endif
               dbSelectArea("SE1")
               If !Fr340Skip("SE1")
                  dbSelectArea("SE1")
                  dbSkip()
                  Loop
               EndIf
               #IFDEF TOP
                  If TcSrvType() == "AS/400"
                     dbSelectArea(cAliasSA1)
                     dbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
                  Endif
               #ELSE
                  dbSelectArea(cAliasSA1)
                  dbSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
               #ENDIF
               IF li > 58
                  cabec(titulo,cabec1,cabec2,nomeprog,tamanho,Iif(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
               EndIF
               If nCont = 1
                  @li,0 PSAY OemToAnsi("CLIENTE : ")+(cAliasSA1)->A1_COD+"-"+(cAliasSA1)->A1_LOJA+" "+IIF(mv_par15 == 1, (cAliasSA1)->A1_NOME,(cAliasSA1)->A1_NREDUZ)
                  // CALCULA O SALDO CONTABIL
                  dbselectarea("SA1")
                  dbsetorder(1)
                  dbseek("  "+(cAliasSA1)->A1_COD)
                  pmqry:="SELECT CT2_FILIAL, CT2_DATA, CT2_DEBITO, CT2_CREDIT, CT2_VALOR FROM CT2010 WHERE D_E_L_E_T_=' '"
                  pmqry+=" AND (CT2_DEBITO='"+SA1->A1_CONTA+"' OR CT2_CREDIT='"+SA1->A1_CONTA+"')"
                  pmqry+=" AND CT2_FILIAL='"+xfilial("SE1")+"' AND CT2_DATA>='"+DTOS(mv_par05)  + "' AND CT2_DATA<='" + DTOS(mv_par06) + "'"
                  pmqry+=" ORDER BY CT2_DATA "
                  pmqry:= ChangeQuery(pmqry)
                  dbUseArea(.T., "TOPCONN", TCGenQry(,,pmqry), 'PMSC', .T., .T.)
                  dbgotop()
                  nsaldoc:=0
                  do while !eof()
                     if empty(pmsc->ct2_debito)
                        nsaldoc-=pmsc->ct2_valor
                     else
                        nsaldoc+=pmsc->ct2_valor
                     endif
                     dbskip()
                  enddo
                  dbselectarea("PMSC")
                  dbclosearea()
                  @li,124 PSAY "Conta:"   // cor mon
                  @li,138 PSAY SA1->A1_CONTA+"="   // vlr bai
                  @li,169 PSAY nsaldoc   Picture TM(nTit9,15,nDecs)  // sld atu
                  //Li+= 2
                  nCont++
               Endif
               dbSelectArea("SE1")
               IF mv_par11 == 1
                  dDataMoeda := dDataBase
               Else
                  dDataMoeda := SE1->E1_VENCREA
               Endif
               // Indica se deve checar outras filiais
               lVerFil := (!Empty(xFilial("SE1")) .And. !Empty(xFilial("SE5")) .And. Len(aFiliais) > 1)
               aValor := Baixas(SE1->E1_NATUREZ,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,nMoeda,"R",SE1->E1_CLIENTE,dDataBase,SE1->E1_LOJA,,,,mv_par14 == 1)
               // Caso o titulo tenha baixa e a mesma nao conste para a filial corrente (vetor aValor acima), verifica se existem baixas em oturas filiais
               If lVerFil .And. !Empty(SE1->E1_BAIXA) .And. aValor[11] == 0
                  F340VerBxFil( @aValor, aFiliais, nMoeda )
               EndIf
               If mv_par14 == 1
                  nSaldo:=SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZ,"R",SE1->E1_CLIENTE,nMoeda,dDataMoeda,,SE1->E1_LOJA,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
                  // Verifica se existem compensacoes em outras filiais para descontar do saldo, pois a SaldoTit() verifica
                  // somente as movimentacoes da filial corrente.
                  If lVerFil .And. nSaldo > 0
                     nSaldo -= Round(NoRound(xMoeda(FRVlCompFil("R",SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA,,aFiliais),;
                     SE1->E1_MOEDA,mv_par10,dDataMoeda,ndecs+1,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0) ),;
                     nDecs+1),nDecs)
                  EndIf
               Else
                  nSaldo:=xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par10,,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
               Endif
               If SE1->E1_VALOR <> SE1->E1_VALLIQ .Or. SE1->(E1_CSLL+E1_COFINS+E1_PIS+E1_IRRF+E1_INSS) > 0
                  nTotAbat := SomaAbat ( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, "R", nMoeda )
                  If Select("SE1new") == 0
                     ChkFile("SE1",.F.,"SE1new")// Gerado um novo Alias para nao desposicionar o ponteiro
                  Else                            // do Alias atual (SE1).
                     DbSelectArea("SE1new")
                  EndIf
                  SE1new->(DbSetOrder(1))
                  SE1new->(DbSeek(xFilial("SE1")+ SE1->E1_PREFIXO+ SE1->E1_NUM+ SE1->E1_PARCELA))
                  Iif(SE1new->(Found()), cSeek := xFilial()+ SE1new->E1_PREFIXO+ SE1new->E1_NUM+;
                  SE1new->E1_PARCELA+ SE1new->E1_CLIENTE+ SE1new->E1_LOJA, cSeek :="")
                  //-- Quando MV_BR10925 = 1(na Baixa) a funcao SomaAbat nao considera PCC pois os titulos ainda nao foram gerados,
                  //-- por isto feito o controle abaixo.
                  Do While !Eof() .And.;
                     cSeek == xFilial()+ SE1new->E1_PREFIXO+ SE1new->E1_NUM+;
                     SE1new->E1_PARCELA+ SE1new->E1_CLIENTE+ SE1new->E1_LOJA
                     //-- Verifico se ja foi realizado titulos de abatimento para o PCC(PIS, COFINS, CSLL)
                     //-- Se sim nao sera somado o PCC novamente a variavel nTotAbat
                     //-- Controle usado quando MV_BR10925 = 2(na Emissao).
                     If "PI-"$SE1new->E1_TIPO // PIS
                        lPI := .F.
                     ElseIf "CF-"$SE1new->E1_TIPO // COFINS
                        lCF := .F.
                     ElseIf "CS-"$SE1new->E1_TIPO // CSLL
                        lCS := .F.
                     EndIf
                     SE1new->(DbSkip())
                  Enddo
                  SE1new->(DbCloseArea())// Fecho o novo Alias para o SE1 pois nao sera usado depois.
                  //-- Somo abaixo PCC dependendo se houve ou nao os titulos de abatimentos do PCC, a funcao SomaAbat somente
                  //-- considera o PCC na Emissao e coluna Abatimentos do relatorio ficava errado considerando somente
                  //-- o IRRF.
                  Iif (lPI , nTotAbat := nTotAbat + SE1->E1_PIS,  nTotAbat := nTotAbat + 0)
                  Iif (lCF , nTotAbat := nTotAbat + SE1->E1_COFINS,  nTotAbat := nTotAbat + 0)
                  Iif (lCS , nTotAbat := nTotAbat + SE1->E1_CSLL,  nTotAbat := nTotAbat + 0)
               Else
                  nTotAbat := 0
               EndIf
               // Subtrai decrescimo para recompor o saldo na data escolhida.
               If Str(SE1->E1_VALOR,17,2) == Str(nSaldo,17,2) .And. SE1->E1_DECRESC > 0 .And. SE1->E1_SDDECRE == 0
                  aValor[I_DESCONTO] += SE1->E1_DECRESC
                  nSaldo -= SE1->E1_DECRESC
               Endif
               // Soma Acrescimo para recompor o saldo na data escolhida.
               If Str(SE1->E1_VALOR,17,2) == Str(nSaldo,17,2) .And. SE1->E1_ACRESC > 0 .And. SE1->E1_SDACRES == 0
                  aValor[I_JUROS] += SE1->E1_ACRESC
                  nSaldo += SE1->E1_ACRESC
               Endif
               If SE1->E1_SALDO > 0 .And. Empty(SE1->E1_BAIXA)
                  aValor[I_JUROS] += SE1->E1_ACRESC
                  aValor[I_DESCONTO] += SE1->E1_DECRESC
               Else
                  aValor[I_JUROS] += SE1->E1_SDACRES
                  aValor[I_DESCONTO] += SE1->E1_SDDECRE
               EndIf
               If ! (SE1->E1_TIPO $ MVRECANT+"/"+MV_CRNEG) .And. ;
                  ! ( MV_PAR14 == 2 .And. nSaldo == 0 ) // nao deve olhar abatimento pois e zerado o saldo na liquidacao final do titulo
                  nSaldo -= nTotAbat
               EndIf
               Do Case
                  Case SE1->E1_SITUACA $ "01234567"
                     cSitCobr := aSituacao[Val(SE1->E1_SITUACA)+1]
                  Case SE1->E1_SITUACA == "F" //Carteira Protesto
                     cSitCobr := aSituacao[9]
                  Case SE1->E1_SITUACA == "G" //Carteira Acordo
                     cSitCobr := aSituacao[10]
                  Case SE1->E1_SITUACA == "H" //Cartorio
                     cSitCobr := aSituacao[11]
                     OtherWise
                     cSitCobr := " "
               EndCase
               //@li,  0 PSAY SE1->E1_PREFIXO+"-"+SE1->E1_NUM
               //@li, 16 PSAY SE1->E1_PARCELA
               //@li, 20 PSAY SE1->E1_TIPO
               //@li, 24 PSAY SayValor(xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,nMoeda,SE1->E1_EMISSAO,,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0)),14,;
               //alltrim(SE1->E1_TIPO)$MVRECANT+","+MV_CRNEG,nDecs)
               //@li, 39 PSAY SE1->E1_EMISSAO
               //@li, 50 PSAY SE1->E1_VENCREA
               IF dDataBase >= SE1->E1_BAIXA .Or. (mv_par14 == 2 .And. !Empty(SE1->E1_BAIXA))
                  //@li, 61 PSAY IIF(!Empty(SE1->E1_BAIXA),SE1->E1_BAIXA," ")
               Endif
               //@li, 72 PSAY aValor[I_DESCONTO]               Picture TM(aValor[I_DESCONTO]    ,13,nDecs)
               //@li, 85 PSAY nTotAbat                         Picture TM(nTotAbat      ,13,nDecs)
               //@li, 98 PSAY aValor[I_JUROS]                  Picture TM(aValor[I_JUROS]    ,13,nDecs)
               //@li,111 PSAY aValor[I_MULTA]                  Picture TM(aValor[I_MULTA]    ,13,nDecs)
               //@li,124 PSAY aValor[I_CORRECAO_MONETARIA]     Picture TM(aValor[I_CORRECAO_MONETARIA],13,nDecs)
               //@li,138 PSAY aValor[I_VALOR_RECEBIDO]         Picture TM(aValor[I_VALOR_RECEBIDO]   ,15,nDecs)
               //@li,155 PSAY aValor[I_RECEB_ANT]              Picture TM(aValor[I_RECEB_ANT]    ,13,nDecs)
               //@li,169 PSAY SayValor(nSaldo,15,alltrim(SE1->E1_TIPO)$MVRECANT+","+MV_CRNEG,nDecs)
               //@li,186 PSAY Pad(aValor[I_MOTBX],15)
               //@li,203 PSAY SUBSTR(cSitCobr,1,10)
               //@li,214 PSAY SE1->E1_PORTADO
               If ! ( SE1->E1_TIPO $ MVRECANT+"/"+MV_CRNEG )
                  nTit1+= xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,nMoeda,SE1->E1_EMISSAO,nDecs+1,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
                  nTit7+=aValor[I_VALOR_RECEBIDO]
                  nTit9+=nSaldo
               Else
                  nTit1-= xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,nMoeda,SE1->E1_EMISSAO,ndecs+1,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))
                  nTit7-=aValor[I_VALOR_RECEBIDO]
                  nTit9-=nSaldo
               Endif
               nTit2+=aValor[I_DESCONTO]
               nTit3+=nTotAbat
               nTit4+=aValor[I_JUROS]
               nTit5+=aValor[I_MULTA]
               nTit6+=aValor[I_CORRECAO_MONETARIA]
               nTit8+=aValor[I_RECEB_ANT]
               dbSelectArea("SE1")
               dbSkip()
               //li++
            Enddo
            If ( ABS(nTit1)+ABS(nTit2)+ABS(nTit3)+ABS(nTit4)+ABS(nTit5)+ABS(nTit6)+ABS(nTit7)+ABS(nTit8)+ABS(nTit9) > 0 )
               ImpSubTot(nTit1,nTit2,nTit3,nTit4,nTit5,nTit6,nTit7,nTit8,nTit9,nDecs)
               li++
               nTot1 += nTit1
               nTot2 += nTit2
               nTot3 += nTit3
               nTot4 += nTit4
               nTot5 += nTit5
               nTot6 += nTit6
               nTot7 += nTit7
               nTot8 += nTit8
               nTot9 += nTit9
               nTotFil1 += nTit1
               nTotFil2 += nTit2
               nTotFil3 += nTit3
               nTotFil4 += nTit4
               nTotFil5 += nTit5
               nTotFil6 += nTit6
               nTotFil7 += nTit7
               nTotFil8 += nTit8
               nTotFil9 += nTit9
            Endif
         Enddo
         SE1->(DbCloseArea())
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Imprimir TOTAL por filial somente quan-³
         //³ do houver mais do que 1 filial.        ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         if mv_par20 == 1 .and. Len( aSM0 ) > 1
            ImpFil340(nTotFil1,nTotFil2,nTotFil3,nTotFil4,nTotFil5,nTotFil6,nTotFil7,nTotFil8,nTotFil9,nDecs,cFilSm0)
         Endif
         Store 0 To nTotFil1,nTotFil2,nTotFil3,nTotFil4,nTotFil5,nTotFil6,nTotFil7,nTotFil8,nTotFil9
         If Empty(xFilial("SE1"))
            Exit
         Endif
      EndIf
   Next
   cFilAnt := cFilOld
   IF li > 55 .and. li != 80
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
   End
   IF li != 80
      ImpTotG(nTot1,nTot2,nTot3,nTot4,nTot5,nTot6,nTot7,nTot8,nTot9,,nDecs)
      roda(cbcont,cbtxt,tamanho)
   EndIF
   Set Device TO Screen
   #IFNDEF TOP
      dbSelectArea("SE1")
      dbClearFil()
      RetIndex( "SE1" )
      If !Empty(cIndex)
         FErase (cIndex+OrdBagExt())
      Endif
      dbSetOrder(1)
   #ELSE
      if TcSrvType() != "AS/400"
         If Select("NEWSE1") > 0
            dbSelectArea("NEWSE1")
            dbCloseArea()
         Endif
         dbSelectArea("SE1")
         dbCloseArea()
         ChkFile("SE1")
         dbSelectArea("SE1")
         dbSetOrder(1)
      else
         dbSelectArea("SE1")
         dbClearFil()
         RetIndex( "SE1" )
         If !Empty(cIndex)
            FErase (cIndex+OrdBagExt())
         Endif
         dbSetOrder(1)
      endif
   #ENDIF
   If aReturn[5] = 1
      Set Printer TO
      dbCommitAll()
      ourspool(wnrel)
   Endif
   MS_FLUSH()
Return
Static Function ImpSubTot(nTit1,nTit2,nTit3,nTit4,nTit5,nTit6,nTit7,nTit8,nTit9,nDecs)
   li++
   //@li,  0 PSAY OemToAnsi("Totais : ")
   //@li,021 PSAY nTit1   Picture TM(nTit1,17,nDecs)  // vlr orig
   @li,072 PSAY nTit2   Picture TM(nTit2,13,nDecs)  // desco
   @li,085 PSAY nTit3   Picture TM(nTit3,13,nDecs)  // abtatim
   @li,098 PSAY nTit4   Picture TM(nTit4,13,nDecs)  // juros
   @li,111 PSAY nTit5   Picture TM(nTit5,13,nDecs)  // multa
   @li,124 PSAY nTit6   Picture TM(nTit6,13,nDecs)  // cor mon
   @li,138 PSAY nTit7   Picture TM(nTit7,15,nDecs)  // vlr bai
   @li,155 PSAY nTit8   Picture TM(nTit8,13,nDecs)  // rec ant
   @li,169 PSAY nTit9   Picture TM(nTit9,15,nDecs)  // sld atu
   li++
   @li,000 PSAY Replicate("-",220)
   li++
Return(.T.)
Static Function ImpTotg(nTot1,nTot2,nTot3,nTot4,nTot5,nTot6,nTot7,nTot8,nTot9,aMotBx,nDecs)
   Local ntotaltipo:=0
   Local cTipoant:=" "
   Local i
   li++
   @li,0 PSAY OemToAnsi("TOTAL GERAL : ")  //"TOTAL GERAL : "
   @li,021 PSAY nTot1   Picture TM(nTot1,17,nDecs)
   @li,072 PSAY nTot2   Picture TM(nTot2,13,nDecs)
   @li,085 PSAY nTot3   Picture TM(nTot3,13,nDecs)
   @li,098 PSAY nTot4   Picture TM(nTot4,13,nDecs)
   @li,111 PSAY nTot5   Picture TM(nTot5,13,nDecs)
   @li,124 PSAY nTot6   Picture TM(nTot6,13,nDecs)
   @li,138 PSAY nTot7   Picture TM(nTot7,15,nDecs)
   @li,155 PSAY nTot8   Picture TM(nTot8,13,nDecs)
   @li,169 PSAY nTot9   Picture TM(nTot9,15,nDecs)
   li++
Return(.T.)
Static Function SayValor(nNum,nTam,lInvert,nDecs)
   Local cPicture,cRetorno
   cPicture := tm(nNum,nTam,nDecs)
   cRetorno := Transform(nNum,cPicture)
   IF nNum<0 .or. lInvert
      cPicture := tm(nNum,nTam-2,nDecs)
      cRetorno := Transform(nNum,cPicture)
      cRetorno := Right(Space(10)+"("+Alltrim(StrTran(cRetorno,"-",""))+")",nTam+1)
   Endif
Return cRetorno
Static Function Fr340Skip()
   Local lRet := .T.
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se esta dentro dos parametros                       ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   IF SE1->E1_CLIENTE < mv_par01 .OR. SE1->E1_CLIENTE > mv_par02 .OR. ;
      SE1->E1_LOJA    < mv_par03 .OR. SE1->E1_LOJA    > mv_par04 .OR. ;
      SE1->E1_EMISSAO < mv_par05 .OR. SE1->E1_EMISSAO > mv_par06 .OR. ;
      SE1->E1_VENCREA < mv_par07 .OR. SE1->E1_VENCREA > mv_par08 .OR. ;
      SE1->E1_NATUREZ < mv_par16 .OR. SE1->E1_NATUREZ > mv_par17 .OR. ;
      SE1->E1_TIPO $ MVABATIM
      lRet := .F.
   ElseIF SE1->E1_EMISSAO > dDataBase
      lRet := .F.
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se o t¡tulo ‚ provis¢rio                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   ElseIf (SE1->E1_TIPO $ MVPROVIS .and. mv_par09==2)
      lRet := .F.
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se o t¡tulo foi aglutinado em uma fatura            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   ElseIf !Empty(SE1->E1_FATURA) .and. Substr(SE1->E1_FATURA,1,6) != "NOTFAT"
      lRet := IIF(mv_par12 == 1, .T., .F.) // Considera Faturados = mv_par12
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Verifica se deve imprimir outras moedas³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Elseif mv_par13 == 2 // nao imprime
      If SE1->E1_MOEDA != mv_par10 //verifica moeda do campo=moeda parametro
         lRet := .F.
      Endif
   Endif
Return lRet
STATIC Function ImpFil340(nTotFil1,nTotFil2,nTotFil3,nTotFil4,nTotFil5,nTotFil6,nTotFil7,nTotFil8,nTotFil9,nDecs,cFilSm0)
   DEFAULT nDecs := Msdecimais(mv_par15)
   li--
   IF li > 58
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
   EndIF
   //@li,000 PSAY OemToAnsi("TOTAL FILIAL --> ")+" "+Iif(mv_par20==1,Alltrim(cFilSm0),"")
   //@li,050 PSAY nTotFil1 Picture TM(nTotFil1,14,nDecs)
   //@li,075 PSAY nTotFil2 Picture TM(nTotFil2,10,nDecs)
   //@li,088 PSAY nTotFil3 Picture TM(nTotFil3,10,nDecs)
   //@li,101 PSAY nTotFil4 Picture TM(nTotFil4,10,nDecs)
   //@li,114 PSAY nTotFil5 Picture TM(nTotFil5,10,nDecs)
   //@li,127 PSAY nTotFil6 Picture TM(nTotFil6,10,nDecs)
   //@li,143 PSAY nTotFil7 Picture TM(nTotFil7,10,nDecs)
   //@li,158 PSAY nTotFil8 Picture TM(nTotFil8,10,nDecs)
   //@li,174 PSAY nTotFil9 Picture TM(nTotFil9,10,nDecs)
   //li++
   //@li,000 PSAY Replicate("-",220)
   //li+=2
Return .T.
Static Function AdmAbreSM0()
   Local aArea   := SM0->( GetArea() )
   Local aAux   := {}
   Local aRetSM0  := {}
   Local lFWLoadSM0 := FindFunction( "FWLoadSM0" )
   Local lFWCodFilSM0  := FindFunction( "FWCodFil" )
   If lFWLoadSM0
      aRetSM0 := FWLoadSM0()
   Else
      DbSelectArea( "SM0" )
      SM0->( DbGoTop() )
      While SM0->( !Eof() )
         aAux := {  SM0->M0_CODIGO,;
         IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
         "",;
         "",;
         "",;
         SM0->M0_NOME,;
         SM0->M0_FILIAL }
         aAdd( aRetSM0, aClone( aAux ) )
         SM0->( DbSkip() )
      End
   EndIf
   RestArea( aArea )
Return aRetSM0
//Criação de ajusta para atualizar valid do pergunte 15
Static Function AjustaSX()
   Local nTam := 0
   DbSelectArea("SX1")
   DbSetOrder(1)
   nTam := Len(SX1->X1_GRUPO)
   If DbSeek(padr("FIN340",nTam)+"15") .and. Empty(SX1->X1_VALID)
      Reclock("SX1",.F.)
      SX1->X1_VALID := "Finr340Val()"
      MsUnlock()
   EndIf
Return
