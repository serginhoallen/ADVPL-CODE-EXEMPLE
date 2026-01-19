//{HT} ================================================================================
//{HT} 000045 = USER Function RFIN150()
//{HT} 000051 = STATIC Function FinR150R3()
//{HT} 000213 = Static Function FA150Imp(lEnd,wnRel,cString)
//{HT} 000873 = STATIC Function ImpMes150(nMesTot0,nMesTot1,nMesTot2,nMesTot3,nMesTot4,nMesTTit,nMesTotJ,nDecs)
//{HT} 000911 = STATIC Function ImpFil150(nFil0,nFil1,nFil2,nFil3,nFil4,nFilTit,nFilJ,nDecs,cFilSM0)
//{HT} 000944 = STATIC Function fr150IndR()
//{HT} 000965 = Static Function PutDtBase()
//{HT} 000994 = Static Function CriaSX1( cPerg )
//{HT} 001066 = Static Function AjustaSX1()
//{HT} 001096 = Static Function AdmAbreSM0()
//{HT} 001121 = User Function FINPNAT
//{HT} 001198 = Static Function FPNAT01(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
//#INCLUDE "FINR151.CH"
#Include "PROTHEUS.Ch"
#DEFINE QUEBR    1
#DEFINE FORNEC    2
#DEFINE TITUL    3
#DEFINE TIPO    4
#DEFINE NATUREZA   5
#DEFINE EMISSAO   6
#DEFINE VENCTO    7
#DEFINE VENCREA   8
#DEFINE VL_ORIG   9
#DEFINE VL_NOMINAL  10
#DEFINE VL_CORRIG   11
#DEFINE VL_VENCIDO  12
#DEFINE PORTADOR   13                                             '
#DEFINE VL_JUROS   14
#DEFINE ATRASO    15
#DEFINE HISTORICO   16
#DEFINE VL_SOMA   17
//=====================================================//
//NOMEAR: RL_TITAPAG.PRW
//NOMEFU: RFIN150
//INICIO:
//APL001: RELATORIO FINR150 PERSONALIZADO
//CHM001: MENU PRINCIPAL
//DEP001:
//PAR001:
//ALT001:
//=====================================================//
Static lFWCodFil := FindFunction("FWCodFil")
USER Function RFIN150()
   Local oReport
   AjustaSX1()
Return FINR150R3() // Executa versão anterior do fonte
Return
STATIC Function FinR150R3()
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Define Vari veis ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Local cDesc1 :="FINR150 - CONTAS A PAGAR PERSONALIZADO HT"
   Local cDesc2 :=""
   LOCAL cDesc3 :=""
   LOCAL cString:="SE2"
   LOCAL nRegEmp := SM0->(RecNo())
   Local dOldDtBase := dDataBase
   Local dOldData := dDataBase
   Local wnrel
   Local nTamPar01,nTamPar02,nTamPar03,nTamPar04,nTamPar05,nTamPar06,nTamPar09,nTamPar10,nTamPar11,nTamPar12,nTamPar23,nTamPar24,nTamPar25,nTamPar26,nTamPar30,nTamPar31
   Local i
   PRIVATE cPerg    := Padr("FIN150",Len(SX1->X1_GRUPO))
   PRIVATE aReturn := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
   PRIVATE nomeprog:="RFIN150"
   PRIVATE aLinha  := { },nLastKey := 0
   PRIVATE nJuros  :=0
   PRIVATE tamanho:="M"
   PRIVATE titulo  := ""
   PRIVATE cabec1
   PRIVATE cabec2
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Definicao dos cabe‡alhos ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   titulo := OemToAnsi("Posicao dos Titulos a Pagar")+" PERSONALIZADO HT"
   cabec1 := OemToAnsi("   Codigo    Nome                    Prf    Numero       Parc     Data de     Vencto      Valor")
   cabec2 := OemToAnsi("                                                                  emissão     real")
   //Nao retire esta chamada. Verifique antes !!!
   //Ela é necessaria para o correto funcionamento da pergunte 36 (Data Base)
   PutDtBase()
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica as perguntas selecionadas ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   CriaSX1( cPerg )
   pergunte("FIN150",.F.)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Variaveis utilizadas para parametros ³
   //³ mv_par01   // do Numero      ³
   //³ mv_par02   // at‚ o Numero     ³
   //³ mv_par03   // do Prefixo     ³
   //³ mv_par04   // at‚ o Prefixo    ³
   //³ mv_par05   // da Natureza        ³
   //³ mv_par06   // at‚ a Natureza    ³
   //³ mv_par07   // do Vencimento    ³
   //³ mv_par08   // at‚ o Vencimento   ³
   //³ mv_par09   // do Banco        ³
   //³ mv_par10   // at‚ o Banco       ³
   //³ mv_par11   // do Fornecedor    ³
   //³ mv_par12   // at‚ o Fornecedor   ³
   //³ mv_par13   // Da Emiss„o     ³
   //³ mv_par14   // Ate a Emiss„o    ³
   //³ mv_par15   // qual Moeda     ³
   //³ mv_par16   // Imprime Provis¢rios  ³
   //³ mv_par17   // Reajuste pelo vencto ³
   //³ mv_par18   // Da data contabil   ³
   //³ mv_par19   // Ate data contabil   ³
   //³ mv_par20   // Imprime Rel anal/sint³
   //³ mv_par21   // Considera  Data Base?³
   //³ mv_par22   // Cons filiais abaixo ?³
   //³ mv_par23   // Filial de            ³
   //³ mv_par24   // Filial ate           ³
   //³ mv_par25   // Loja de              ³
   //³ mv_par26   // Loja ate             ³
   //³ mv_par27    // Considera Adiantam.? ³
   //³ mv_par28   // Imprime Nome     ³
   //³ mv_par29   // Outras Moedas     ³
   //³ mv_par30     // Imprimir os Tipos    ³
   //³ mv_par31     // Nao Imprimir Tipos   ³
   //³ mv_par32     // Consid. Fluxo Caixa  ³
   //³ mv_par33     // DataBase             ³
   //³ mv_par34     // Tipo de Data p/Saldo ³
   //³ mv_par35     // Quanto a taxa    ³
   //³ mv_par36     // Tit.Emissao Futura   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Envia controle para a funcao SETPRINT ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   #IFDEF TOP
      IF TcSrvType() == "AS/400" .and. Select("__SE2") == 0
         ChkFile("SE2",.f.,"__SE2")
      Endif
   #ENDIF
   If IsBlind() // Guardando os tamanhos para restaurar apos pegar os valores do webspool
      nTamPar01:=len(mv_par01)
      nTamPar02:=len(mv_par02)
      nTamPar03:=len(mv_par03)
      nTamPar04:=len(mv_par04)
      nTamPar05:=len(mv_par05)
      nTamPar06:=len(mv_par06)
      nTamPar09:=len(mv_par09)
      nTamPar10:=len(mv_par10)
      nTamPar11:=len(mv_par11)
      nTamPar12:=len(mv_par12)
      nTamPar23:=len(mv_par23)
      nTamPar24:=len(mv_par24)
      nTamPar25:=len(mv_par25)
      nTamPar26:=len(mv_par26)
      nTamPar30:=len(mv_par30)
      nTamPar31:=len(mv_par31)
   EndIf
   wnrel := "FINR150"            //Nome Default do relatorio em Disco
   aOrd := {OemToAnsi("Por Numero"),OemToAnsi("Por Natureza"),OemToAnsi("Por Vencimento") ,;
   OemToAnsi("Por Banco"),OemToAnsi("Fornecedor"),OemToAnsi("Por Emissao"),OemToAnsi("Por Cod.Fornec.") }
   wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)
   If IsBlind() // Acerto dos parametros apos chamada pelo webspool
      mv_par01:=padr(IIf(alltrim(mv_par01)='#','',mv_par01), nTamPar01)
      mv_par02:=padr(IIf(alltrim(mv_par02)='#','',mv_par02), nTamPar02)
      mv_par03:=padr(IIf(alltrim(mv_par03)='#','',mv_par03), nTamPar03)
      mv_par04:=padr(IIf(alltrim(mv_par04)='#','',mv_par04), nTamPar04)
      mv_par05:=padr(IIf(alltrim(mv_par05)='#','',mv_par05), nTamPar05)
      mv_par06:=padr(IIf(alltrim(mv_par06)='#','',mv_par06), nTamPar06)
      mv_par09:=padr(IIf(alltrim(mv_par09)='#','',mv_par09), nTamPar09)
      mv_par10:=padr(IIf(alltrim(mv_par10)='#','',mv_par10), nTamPar10)
      mv_par11:=padr(IIf(alltrim(mv_par11)='#','',mv_par11), nTamPar11)
      mv_par12:=padr(IIf(alltrim(mv_par12)='#','',mv_par12), nTamPar12)
      mv_par22:=IIf(valtype(mv_par22)='C',val(mv_par22),mv_par22)
      mv_par23:=padr(IIf(alltrim(mv_par23)='#','',mv_par23), nTamPar23)
      mv_par24:=padr(IIf(alltrim(mv_par24)='#','',mv_par24), nTamPar24)
      mv_par25:=padr(IIf(alltrim(mv_par25)='#','',mv_par25), nTamPar25)
      mv_par26:=padr(IIf(alltrim(mv_par26)='#','',mv_par26), nTamPar26)
      mv_par30:=padr(IIf(alltrim(mv_par30)='#','',mv_par30), nTamPar30)
      mv_par31:=padr(IIf(alltrim(mv_par31)='#','',mv_par31), nTamPar31)
   EndIf
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   RptStatus({|lEnd| Fa150Imp(@lEnd,wnRel,cString)},Titulo)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Restaura empresa / filial original    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   SM0->(dbGoto(nRegEmp))
   cFilAnt := SM0->M0_CODFIL
   //Acerta a database de acordo com a database real do sistema
   If mv_par21 == 1    // Considera Data Base
      dDataBase := dOldDtBase
   Endif
Return
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o  ³ FA150Imp ³ Autor ³ Wagner Xavier     ³ Data ³ 02.10.92 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Posi‡„o dos Titulos a Pagar            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe e ³ FA150Imp(lEnd,wnRel,cString)            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ lEnd   - A‡Æo do Codeblock            ³±±
//±±³    ³ wnRel   - T¡tulo do relat¢rio            ³±±
//±±³    ³ cString - Mensagem                ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso   ³ Gen‚rico                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function FA150Imp(lEnd,wnRel,cString)
   LOCAL CbCont
   LOCAL CbTxt
   LOCAL nOrdem :=0
   LOCAL nQualIndice := 0
   LOCAL lContinua := .T.
   LOCAL nTit0:=0,nTit1:=0,nTit2:=0,nTit3:=0,nTit4:=0,nTit5:=0
   LOCAL nTot0:=0,nTot1:=0,nTot2:=0,nTot3:=0,nTot4:=0,nTotTit:=0,nTotJ:=0,nTotJur:=0
   LOCAL nFil0:=0,nFil1:=0,nFil2:=0,nFil3:=0,nFil4:=0,nFilTit:=0,nFilJ:=0
   LOCAL cCond1,cCond2,cCarAnt,nSaldo:=0,nAtraso:=0
   LOCAL dDataReaj
   LOCAL dDataAnt := dDataBase , lQuebra
   LOCAL nMestit0:= nMesTit1 := nMesTit2 := nMesTit3 := nMesTit4 := nMesTTit := nMesTitj := 0
   LOCAL dDtContab
   LOCAL cIndexSe2
   LOCAL cChaveSe2
   LOCAL nIndexSE2
   LOCAL cFilDe,cFilAte
   Local nTotsRec := SE2->(RecCount())
   Local cTamFor, cTamTit := ""
   Local aTamFor := TAMSX3("E2_FORNECE")
   Local nDecs := Msdecimais(mv_par15)
   Local lFr150Flt := EXISTBLOCK("FR150FLT")
   Local cFr150Flt
   Local aFiliais := {}
   Local nInc := 0
   Local aSM0 := {}
   #IFDEF TOP
      Local nI := 0
      Local aStru := SE2->(dbStruct())
   #ENDIF
   Private nRegSM0 := SM0->(Recno())
   Private nAtuSM0 := SM0->(Recno())
   PRIVATE dBaixa := dDataBase
   //*******************************************************
   // Solução para o problema no filtro de Serie minuscula *
   //*******************************************************
   //mv_par04 := LOWER(mv_par04)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Ponto de entrada para Filtrar             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Localiza‡”es ArgentinaÄÙ
   If lFr150Flt
      cFr150Flt := EXECBLOCK("Fr150FLT",.f.,.f.)
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Variaveis utilizadas para Impress„o do Cabe‡alho e Rodap‚ ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cbtxt  := OemToAnsi("* indica titulo provisorio, P indica Saldo Parcial")
   cbcont := 0
   li   := 80
   m_pag  := 1
   nOrdem := aReturn[8]
   cMoeda := LTrim(Str(mv_par15))
   Titulo += OemToAnsi(" em ")+GetMv("MV_MOEDA"+cMoeda)
   dbSelectArea ( "SE2" )
   Set Softseek On
   If mv_par22 == 2
      cFilDe  := cFilAnt
      cFilAte := cFilAnt
   ELSE
      cFilDe := mv_par23
      cFilAte:= mv_par24
   Endif
   //Acerta a database de acordo com o parametro
   If mv_par21 == 1    // Considera Data Base
      dDataBase := mv_par33
   Endif
   // Cria vetor com os codigos das filiais da empresa corrente
   aFiliais := FinRetFil()
   dbSelectArea("SM0")
   nRegSM0 := SM0->(Recno())
   nAtuSM0 := SM0->(Recno())
   aSM0 := AdmAbreSM0()
   For nInc := 1 To Len( aSM0 )
      If !Empty(cFilAte) .AND. aSM0[nInc][1] == cEmpAnt .AND. (aSM0[nInc][2] >= cFilDe .and. aSM0[nInc][2] <= cFilAte)
         dbSelectArea("SE2")
         cFilAnt := aSM0[nInc][2]
         #IFDEF TOP
            // Monta total de registros para IncRegua()
            If !Empty(mv_par07)
               cQuery := "SELECT COUNT( R_E_C_N_O_ ) TOTREC "
               cQuery += "FROM " + RetSqlName("SE2") + " "
               cQuery += "WHERE E2_FILIAL = '" + xFilial("SE2") + "' AND "
               cQuery += "E2_VENCREA >= '" + DtoS(mv_par07) + "' AND "
               cQuery += "E2_VENCREA <= '" + DtoS(mv_par08) + "' AND "
               cQuery += "D_E_L_E_T_ = ' '"
               cQuery := ChangeQuery(cQuery)
               dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
               nTotsRec := TRB->TOTREC
            Else
               cQuery := "SELECT COUNT( R_E_C_N_O_ ) TOTREC "
               cQuery += "FROM " + RetSqlName("SE2") + " "
               cQuery += "WHERE E2_FILIAL = '" + xFilial("SE2") + "' AND "
               cQuery += "E2_EMISSAO >= '" + DtoS(mv_par13) + "' AND "
               cQuery += "E2_EMISSAO <= '" + DtoS(mv_par14) + "' AND "
               cQuery += "D_E_L_E_T_ = ' '"
               cQuery := ChangeQuery(cQuery)
               dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
               nTotsRec := TRB->TOTREC
            EndIf
            dbSelectArea("TRB")
            dbCloseArea()
            dbSelectArea("SE2")
            if TcSrvType() != "AS/400"
               cQuery := "SELECT * "
               cQuery += "  FROM "+ RetSqlName("SE2")
               cQuery += " WHERE E2_FILIAL = '" + xFilial("SE2") + "'"
               cQuery += "   AND D_E_L_E_T_ = ' ' "
            endif
         #ENDIF
         IF nOrdem == 1
            SE2->(dbSetOrder(1))
            #IFDEF TOP
               if TcSrvType() == "AS/400"
                  dbSeek(xFilial("SE2")+mv_par03+mv_par01,.T.)
               else
                  cOrder := SqlOrder(indexkey())
               endif
            #ELSE
               dbSeek(xFilial("SE2")+mv_par03+mv_par01,.T.)
            #ENDIF
            cCond1 := "E2_PREFIXO <= mv_par04"
            cCond2 := "E2_PREFIXO"
            titulo += OemToAnsi(" - Por Numero")
            nQualIndice := 1
         Elseif nOrdem == 2
            SE2->(dbSetOrder(2))
            #IFDEF TOP
               if TcSrvType() == "AS/400"
                  dbSeek(xFilial("SE2")+mv_par05,.T.)
               else
                  cOrder := SqlOrder(indexkey())
               endif
            #ELSE
               dbSeek(xFilial("SE2")+mv_par05,.T.)
            #ENDIF
            cCond1 := "E2_NATUREZ <= mv_par06"
            cCond2 := "E2_NATUREZ"
            titulo += OemToAnsi(" - Por Natureza")
            nQualIndice := 2
         Elseif nOrdem == 3
            SE2->(dbSetOrder(3))
            #IFDEF TOP
               if TcSrvType() == "AS/400"
                  dbSeek(xFilial("SE2")+Dtos(mv_par07),.T.)
               else
                  cOrder := SqlOrder(indexkey())
               endif
            #ELSE
               dbSeek(xFilial("SE2")+Dtos(mv_par07),.T.)
            #ENDIF
            cCond1 := "E2_VENCREA <= mv_par08"
            cCond2 := "E2_VENCREA"
            titulo += OemToAnsi(" - Por Vencimento")
            nQualIndice := 3
         Elseif nOrdem == 4
            SE2->(dbSetOrder(4))
            #IFDEF TOP
               if TcSrvType() == "AS/400"
                  dbSeek(xFilial("SE2")+mv_par09,.T.)
               else
                  cOrder := SqlOrder(indexkey())
               endif
            #ELSE
               dbSeek(xFilial("SE2")+mv_par09,.T.)
            #ENDIF
            cCond1 := "E2_PORTADO <= mv_par10"
            cCond2 := "E2_PORTADO"
            titulo += OemToAnsi(" - Por Banco")
            nQualIndice := 4
         Elseif nOrdem == 6
            SE2->(dbSetOrder(5))
            #IFDEF TOP
               if TcSrvType() == "AS/400"
                  dbSeek(xFilial("SE2")+DTOS(mv_par13),.T.)
               else
                  cOrder := SqlOrder(indexkey())
               endif
            #ELSE
               dbSeek(xFilial("SE2")+DTOS(mv_par13),.T.)
            #ENDIF
            cCond1 := "E2_EMISSAO <= mv_par14"
            cCond2 := "E2_EMISSAO"
            titulo += OemToAnsi(" - Por Emissao")
            nQualIndice := 5
         Elseif nOrdem == 7
            SE2->(dbSetOrder(6))
            #IFDEF TOP
               if TcSrvType() == "AS/400"
                  dbSeek(xFilial("SE2")+mv_par11,.T.)
               else
                  cOrder := SqlOrder(indexkey())
               endif
            #ELSE
               dbSeek(xFilial("SE2")+mv_par11,.T.)
            #ENDIF
            cCond1 := "E2_FORNECE <= mv_par12"
            cCond2 := "E2_FORNECE"
            titulo += OemToAnsi(" - Por Cod.Fornecedor")
            nQualIndice := 6
         Else
            cChaveSe2 := "E2_FILIAL+E2_NOMFOR+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO"
            #IFDEF TOP
               if TcSrvType() == "AS/400"
                  cIndexSe2 := CriaTrab(nil,.f.)
                  IndRegua("SE2",cIndexSe2,cChaveSe2,,Fr150IndR(),OemToAnsi("Selecionando Registros..."))  // //"Selecionando Registros..."
                  nIndexSE2 := RetIndex("SE2")
                  dbSetOrder(nIndexSe2+1)
                  dbSeek(xFilial("SE2"))
               else
                  cOrder := SqlOrder(cChaveSe2)
               endif
            #ELSE
               cIndexSe2 := CriaTrab(nil,.f.)
               IndRegua("SE2",cIndexSe2,cChaveSe2,,Fr150IndR(),OemToAnsi("Selecionando Registros..."))  // //"Selecionando Registros..."
               nIndexSE2 := RetIndex("SE2")
               dbSetIndex(cIndexSe2+OrdBagExt())
               dbSetOrder(nIndexSe2+1)
               dbSeek(xFilial("SE2"))
            #ENDIF
            cCond1 := "E2_FORNECE <= mv_par12"
            cCond2 := "E2_FORNECE+E2_LOJA"
            titulo += OemToAnsi(" - Por Fornecedor")
            nQualIndice := IndexOrd()
         EndIF
         If mv_par20 == 1
            titulo += OemToAnsi(" - Analitico")
         Else
            titulo += OemToAnsi(" - Sintetico")
            cabec1 := OemToAnsi("                                                                                                              |        Titulos vencidos         | Titulos a vencer |         Vlr.juros ou                  (Vencidos+Vencer)")
            cabec2 := OemToAnsi("                                                                                                              |  Valor nominal  Valor corrigido |   Valor nominal  |          permanencia                       ")
         EndIf
         dbSelectArea("SE2")
         cFilterUser:=aReturn[7]
         Set Softseek Off
         #IFDEF TOP
            if TcSrvType() != "AS/400"
               cQuery += " AND E2_NUM     BETWEEN '"+ mv_par01+ "' AND '"+ mv_par02 + "'"
               cQuery += " AND E2_PREFIXO BETWEEN '"+ mv_par03+ "' AND '"+ mv_par04 + "'"
               cQuery += " AND (E2_MULTNAT = '1' OR (E2_NATUREZ BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'))"
               cQuery += " AND E2_VENCREA BETWEEN '"+ DTOS(mv_par07)+ "' AND '"+ DTOS(mv_par08) + "'"
               cQuery += " AND E2_PORTADO BETWEEN '"+ mv_par09+ "' AND '"+ mv_par10 + "'"
               cQuery += " AND E2_FORNECE BETWEEN '"+ mv_par11+ "' AND '"+ mv_par12 + "'"
               cQuery += " AND E2_EMISSAO BETWEEN '"+ DTOS(mv_par13)+ "' AND '"+ DTOS(mv_par14) + "'"
               cQuery += " AND E2_LOJA    BETWEEN '"+ mv_par25 + "' AND '"+ mv_par26 + "'"
               //Considerar titulos cuja emissao seja maior que a database do sistema
               If mv_par36 == 2
                  cQuery += " AND E2_EMISSAO <= '" + DTOS(dDataBase) +"'"
               Endif
               If !Empty(mv_par30) // Deseja imprimir apenas os tipos do parametro 30
                  cQuery += " AND E2_TIPO IN "+FormatIn(mv_par30,";")
               ElseIf !Empty(Mv_par31) // Deseja excluir os tipos do parametro 31
                  cQuery += " AND E2_TIPO NOT IN "+FormatIn(mv_par31,";")
               EndIf
               If mv_par32 == 1
                  cQuery += " AND E2_FLUXO <> 'N'"
               Endif
               cQuery += " AND E2_TIPO NOT IN "+FormatIn(MVABATIM,";")
               If mv_par16 == 2
                  cQuery += " AND E2_TIPO NOT IN "+FormatIn(MVPROVIS,";")
               Endif
               If mv_par27 == 2
                  cQuery += " AND E2_TIPO NOT IN "+FormatIn(MVPAGANT,";")
                  cQuery += " AND E2_TIPO NOT IN "+FormatIn(MV_CPNEG,";")
               Endif
               cQuery += " ORDER BY "+ cOrder
               cQuery := ChangeQuery(cQuery)
               dbSelectArea("SE2")
               dbCloseArea()
               dbSelectArea("SA2")
               dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE2', .F., .T.)
               For ni := 1 to Len(aStru)
                  If aStru[ni,2] != 'C'
                     TCSetField('SE2', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
                  Endif
               Next
            endif
         #ENDIF
         SetRegua(nTotsRec)
         If MV_MULNATP .And. nOrdem == 2
            Finr155R3(cFr150Flt, lEnd, @nTot0, @nTot1, @nTot2, @nTot3, @nTotTit, @nTotJ )
            #IFDEF TOP
               if TcSrvType() != "AS/400"
                  dbSelectArea("SE2")
                  dbCloseArea()
                  ChKFile("SE2")
                  dbSetOrder(1)
               endif
            #ENDIF
            If Empty(xFilial("SE2"))
               Exit
            Endif
            Loop
         Endif
         aCC :={{"Diversos.","Titulo Manual",0}}
         tger:=0
         While &cCond1 .and. !Eof() .and. lContinua .and. E2_FILIAL == xFilial("SE2")
            IF lEnd
               @PROW()+1,001 PSAY OemToAnsi("CANCELADO PELO OPERADOR")
               Exit
            End
            IncRegua()
            dbSelectArea("SE2")
            Store 0 To nTit1,nTit2,nTit3,nTit4,nTit5
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Carrega data do registro para permitir ³
            //³ posterior analise de quebra por mes.  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dDataAnt := Iif(nOrdem == 3, SE2->E2_VENCREA, SE2->E2_EMISSAO)
            cCarAnt := &cCond2
            While &cCond2 == cCarAnt .and. !Eof() .and. lContinua .and. E2_FILIAL == xFilial("SE2")
               IF lEnd
                  @PROW()+1,001 PSAY OemToAnsi("CANCELADO PELO OPERADOR")  //"CANCELADO PELO OPERADOR"
                  Exit
               End
               IncRegua()
               dbSelectArea("SE2")
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Considera filtro do usuario                                  ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If !Empty(cFilterUser).and.!(&cFilterUser)
                  dbSkip()
                  Loop
               Endif
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Considera filtro do usuario no ponto de entrada.             ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If lFr150flt
                  If &cFr150flt
                     DbSkip()
                     Loop
                  Endif
               Endif
               #IFNDEF TOP
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Verifica se trata-se de abatimento ou provisorio, ou ³
                  //³ Somente titulos emitidos ate a data base       ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  IF SE2->E2_TIPO $ MVABATIM .Or. (SE2 -> E2_EMISSAO > dDataBase .and. mv_par36 == 2)
                     dbSkip()
                     Loop
                  EndIF
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Verifica se ser  impresso titulos provis¢rios     ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  IF E2_TIPO $ MVPROVIS .and. mv_par16 == 2
                     dbSkip()
                     Loop
                  EndIF
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Verifica se ser  impresso titulos de Adiantamento  ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  IF SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG .and. mv_par27 == 2
                     dbSkip()
                     Loop
                  EndIF
               #ENDIF
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Verifica se deve imprimir outras moedas³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If mv_par29 == 2 // nao imprime
                  if SE2->E2_MOEDA != mv_par15 //verifica moeda do campo=moeda parametro
                     dbSkip()
                     Loop
                  endif
               Endif
               // dDtContab para casos em que o campo E2_EMIS1 esteja vazio
               // compatibilizando com a vers„o 2.04 que n„o gerava para titulos
               // de ISS e FunRural
               dDtContab := Iif(Empty(SE2->E2_EMIS1),SE2->E2_EMISSAO,SE2->E2_EMIS1)
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Verifica se esta dentro dos parametros ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               IF E2_NUM < mv_par01      .OR. E2_NUM > mv_par02 .OR. ;
                  E2_PREFIXO < mv_par03  .OR. E2_PREFIXO > mv_par04 .OR. ;
                  E2_NATUREZ < mv_par05  .OR. E2_NATUREZ > mv_par06 .OR. ;
                  E2_VENCREA < mv_par07  .OR. E2_VENCREA > mv_par08 .OR. ;
                  E2_PORTADO < mv_par09  .OR. E2_PORTADO > mv_par10 .OR. ;
                  E2_FORNECE < mv_par11  .OR. E2_FORNECE > mv_par12 .OR. ;
                  E2_EMISSAO < mv_par13  .OR. E2_EMISSAO > mv_par14 .OR. ;
                  (E2_EMISSAO > dDataBase .and. mv_par36 == 2) .OR. dDtContab  < mv_par18 .OR. ;
                  E2_LOJA    < mv_par25  .OR. E2_LOJA    > mv_par26 .OR. ;
                  dDtContab  > mv_par19  .Or. !&(fr150IndR())
                  dbSkip()
                  Loop
               Endif
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Verifica se esta dentro do parametro compor pela data de digitação ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               IF mv_par34 == 2 .And. !Empty(E2_EMIS1) .And. !Empty(mv_par33)
                  If E2_EMIS1 > mv_par33
                     dbSkip()
                     Loop
                  Endif
               Endif
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Verifica se titulo, apesar do E2_SALDO = 0, deve aparecer ou ³
               //³ nÆo no relat¢rio quando se considera database (mv_par21 = 1) ³
               //³ ou caso nÆo se considere a database, se o titulo foi totalmen³
               //³ te baixado.                  ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               dbSelectArea("SE2")
               IF !Empty(SE2->E2_BAIXA) .and. Iif(mv_par21 == 2 ,SE2->E2_SALDO == 0 ,;
                  IIF(mv_par34 == 1,(SE2->E2_SALDO == 0 .and. SE2->E2_BAIXA <= dDataBase),.F.))
                  dbSkip()
                  Loop
               EndIF
               IF !EMPTY(SE2->E2_FATPREF)
                  // FOI LIQUIDADO COM FATURA, NÃO DEVE SER INCLUIDO NO RELATORIO POIS A FATURA O SUBSTITUI OU SUBSTITUIRÁ
                  DBSKIP()
                  LOOP
               ENDIF
               // Tratamento da correcao monetaria para a Argentina
               If  cPaisLoc=="ARG" .And. mv_par15 <> 1  .And.  SE2->E2_CONVERT=='N'
                  dbSkip()
                  Loop
               Endif
               dbSelectArea("SA2")
               MSSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA)
               dbSelectArea("SE2")
               // Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
               If SE2->E2_VENCREA < dDataBase
                  If mv_par17 == 2 .And. RecMoeda(SE2->E2_VENCREA,cMoeda) > 0
                     dDataReaj := SE2->E2_VENCREA
                  Else
                     dDataReaj := dDataBase
                  EndIf
               Else
                  dDataReaj := dDataBase
               EndIf
               If mv_par21 == 1
                  nSaldo := SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZ,"P",SE2->E2_FORNECE,mv_par15,dDataReaj,,SE2->E2_LOJA,,If(mv_par35==1,SE2->E2_TXMOEDA,Nil),IIF(mv_par34 == 2,3,1)) // 1 = DT BAIXA    3 = DT DIGIT
                  //Verifica se existem compensações em outras filiais para descontar do saldo, pois a SaldoTit() somente
                  //verifica as movimentações da filial corrente. Nao deve processar quando existe somente uma filial.
                  If !Empty(xFilial("SE2")) .And. !Empty(xFilial("SE5")) .And. Len(aFiliais) > 1
                     nSaldo -= Round(NoRound(xMoeda(FRVlCompFil("P",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,IIF(mv_par34 == 2,3,1),aFiliais);
                     ,SE2->E2_MOEDA,mv_par15,dDataReaj,ndecs+1,If(mv_par35==1,SE2->E2_TXMOEDA,Nil)),nDecs+1),nDecs)
                  EndIf
                  // Subtrai decrescimo para recompor o saldo na data escolhida.
                  If Str(SE2->E2_VALOR,17,2) == Str(nSaldo,17,2) .And. SE2->E2_DECRESC > 0 .And. SE2->E2_SDDECRE == 0
                     nSAldo -= SE2->E2_DECRESC
                  Endif
                  // Soma Acrescimo para recompor o saldo na data escolhida.
                  If Str(SE2->E2_VALOR,17,2) == Str(nSaldo,17,2) .And. SE2->E2_ACRESC > 0 .And. SE2->E2_SDACRES == 0
                     nSAldo += SE2->E2_ACRESC
                  Endif
               Else
                  nSaldo := xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par15,dDataReaj,ndecs+1,If(mv_par35==1,SE2->E2_TXMOEDA,Nil))
               Endif
               If ! (SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG) .And. ;
                  ! ( MV_PAR21 == 2 .And. nSaldo == 0 ) // nao deve olhar abatimento pois e zerado o saldo na liquidacao final do titulo
                  //Quando considerar Titulos com emissao futura, eh necessario
                  //colocar-se a database para o futuro de forma que a Somaabat()
                  //considere os titulos de abatimento
                  If mv_par36 == 1
                     dOldData := dDataBase
                     dDataBase := CTOD("31/12/40")
                  Endif
                  nSaldo-=SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",mv_par15,dDataReaj,SE2->E2_FORNECE,SE2->E2_LOJA)
                  If mv_par36 == 1
                     dDataBase := dOldData
                  Endif
               EndIf
               nSaldo:=Round(NoRound(nSaldo,3),2)
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Desconsidera caso saldo seja menor ou igual a zero   ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If nSaldo <= 0
                  dbSkip()
                  Loop
               Endif
               IF li > 58
                  SM0->(dbGoto(nRegSM0))
                  cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
               EndIF
               listacc:=""
               vValor:=nSaldo
               PONTEIRO:=xFilial("SD1")+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE
               dbselectarea("SF1")
               dbsetorder(1)
               dbseek(PONTEIRO)
               dbselectarea("SD1")
               dbsetorder(1)
               dbseek(PONTEIRO)
               if found()
                  DO WHILE !EOF() .AND. PONTEIRO==SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE
                     aPos:=ascan(aCC,{|el|el[1]==sd1->d1_cc})
                     listacc:=listacc+","+alltrim(sd1->d1_cc)
                     if apos==0
                        aadd(aCC,{sd1->d1_cc, Space(10), 0})
                        apos:=len(aCC)
                     endif
                     vrat:=(VVALOR/sf1->F1_VALBRUT)*(SD1->D1_TOTAL+sd1->d1_VALIPI-SD1->D1_VALDESC+SD1->D1_VALFRE+SD1->D1_ICMSRET)
                     aCC[aPos][3]:= aCC[aPos][3]+vRat
                     dbskip()
                  ENDDO
               else
                  aCC[1][3]:= aCC[1][3]+vValor
               endif
               DBSELECTAREA("SE2")
               //============================================================
               If mv_par20 == 1
                  @li,003 PSAY SE2->E2_FORNECE
                  @li,013 psay se2->e2_nomfor
                  @li,037 pSAY SE2->E2_PREFIXO
                  @li,044 psay SE2->E2_NUM
                  @li,058 psay SE2->E2_PARCELA
                  @li,066 PSAY SE2->E2_EMISSAO
                  @li,078 PSAY SE2->E2_VENCREA
                  @li,090 PSAY vValor picture "@E 999,999,999.99"
                  //@li,107 psay listacc
               EndIf
               tger+=vValor
               #IFDEF TOP
                  If TcSrvType() == "AS/400"
                     dbSetOrder( nQualIndice )
                  Endif
               #ELSE
                  dbSetOrder( nQualIndice )
               #ENDIF
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Carrega data do registro para permitir ³
               //³ posterior analise de quebra por mes.  ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               dDataAnt := Iif(nOrdem == 3, SE2->E2_VENCREA, SE2->E2_EMISSAO)
               dbSkip()
               nTotTit ++
               nMesTTit ++
               nFiltit++
               nTit5 ++
               If mv_par20 == 1
                  li ++
               EndIf
            EndDO
            IF nTit5 > 0 .and. nOrdem != 1
               If mv_par20 == 1
                  li++
               EndIf
            EndIF
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Verifica quebra por mes      ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            lQuebra := .F.
            If nOrdem == 3 .and. Month(SE2->E2_VENCREA) # Month(dDataAnt)
               lQuebra := .T.
            Elseif nOrdem == 6 .and. Month(SE2->E2_EMISSAO) # Month(dDataAnt)
               lQuebra := .T.
            Endif
            If lQuebra .and. nMesTTit # 0
               nMesTit0 := nMesTit1 := nMesTit2 := nMesTit3 := nMesTit4 := nMesTTit := nMesTitj := 0
            Endif
            dbSelectArea("SE2")
            nTot0 += nTit0
            nTot1 += nTit1
            nTot2 += nTit2
            nTot3 += nTit3
            nTot4 += nTit4
            nTotJ += nTotJur
            nFil0 += nTit0
            nFil1 += nTit1
            nFil2 += nTit2
            nFil3 += nTit3
            nFil4 += nTit4
            nFilJ += nTotJur
            Store 0 To nTit0,nTit1,nTit2,nTit3,nTit4,nTit5,nTotJur
         Enddo
         dbSelectArea("SE2")  // voltar para alias existente, se nao, nao funciona
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Imprimir TOTAL por filial somente quan-³
         //³ do houver mais do que 1 filial.        ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         Store 0 To nFil0,nFil1,nFil2,nFil3,nFil4,nFilTit,nFilJ
         If Empty(xFilial("SE2"))
            Exit
         Endif
         #IFDEF TOP
            if TcSrvType() != "AS/400"
               dbSelectArea("SE2")
               dbCloseArea()
               ChKFile("SE2")
               dbSetOrder(1)
            endif
         #ENDIF
      EndIf
   Next
   SM0->(dbGoTo(nRegSM0))
   cFilAnt := SM0->M0_CODFIL
   @li,090 PSAY tger picture "@E 999,999,999.99"
   IF li != 80
      If mv_par20 == 1
         li +=2
      Endif
      //===================================================================
      // IMPRIME O RESUMO POR CENTRO DE CUSTO - MACHADO 10/11/11
      vtotal:=0
      for el:=1 to len(aCC)
         @LI,10 psay aCC[el][1]+" "+posicione("CTT",1,xfilial("CTT")+aCC[el][1],"CTT_DESC01")+"   R$"+transform(aCC[el][3],"@E 999,999,999.99")
         vtotal+=aCC[el][3]
         li++
         If LI > 58
            SM0->(dbGoto(nRegSM0))
            cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
            LI := 9
         Endif
      next
      @li,10 psay "TOTAL ===>"
      @li,65 psay transform(vTotal,"@E 999,999,999.99")
      //===================================================================
      cbcont := 1
      roda(cbcont,cbtxt,"G")
   EndIF
   Set Device To Screen
   #IFNDEF TOP
      dbSelectArea( "SE2" )
      dbClearFil()
      RetIndex( "SE2" )
      If !Empty(cIndexSE2)
         FErase (cIndexSE2+OrdBagExt())
      Endif
      dbSetOrder(1)
   #ELSE
      if TcSrvType() != "AS/400"
         dbSelectArea("SE2")
         dbCloseArea()
         ChKFile("SE2")
         dbSetOrder(1)
      else
         dbSelectArea( "SE2" )
         dbClearFil()
         RetIndex( "SE2" )
         If !Empty(cIndexSE2)
            FErase (cIndexSE2+OrdBagExt())
         Endif
         dbSetOrder(1)
      endif
   #ENDIF
   If aReturn[5] = 1
      Set Printer To
      dbCommitAll()
      ourspool(wnrel)
   Endif
   MS_FLUSH()
RETURN
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o  ³ImpMes150 ³ Autor ³ Vinicius Barreira   ³ Data ³ 12.12.94 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³IMPRIMIR TOTAL DO RELATORIO - QUEBRA POR MES       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe e ³ ImpMes150()                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso   ³ Generico                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
STATIC Function ImpMes150(nMesTot0,nMesTot1,nMesTot2,nMesTot3,nMesTot4,nMesTTit,nMesTotJ,nDecs)
   DEFAULT nDecs := Msdecimais(mv_par15)
   li++
   IF li > 58
      nAtuSM0 := SM0->(Recno())
      SM0->(dbGoto(nRegSM0))
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
      SM0->(dbGoTo(nAtuSM0))
   EndIF
   @li,000 PSAY OemToAnsi("T O T A L   D O  M E S ---> ")
   @li,028 PSAY "("+ALLTRIM(STR(nMesTTit))+" "+IIF(nMesTTit > 1,OemToAnsi("MOVIMENTACOES"),OemToAnsi("TITULO"))+")"  //"TITULOS"###"TITULO"
   if mv_par20 == 1
      @li,096 PSAY nMesTot0   Picture TM(nMesTot0,14,nDecs)
   endif
   @li,112 PSAY nMesTot1 Picture TM(nMesTot1,14,nDecs)
   @li,129 PSAY nMesTot2 Picture TM(nMesTot2,14,nDecs)
   @li,147 PSAY nMesTot3 Picture TM(nMesTot3,14,nDecs)
   @li,173 PSAY nMesTotJ Picture TM(nMesTotJ,12,nDecs)
   @li,204 PSAY nMesTot2+nMesTot3 Picture TM(nMesTot2+nMesTot3,16,nDecs)
   li+=2
Return(.T.)
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o  ³ ImpFil150³ Autor ³ Paulo Boschetti       ³ Data ³ 01.06.92 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Imprimir total do relatorio            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe e ³ ImpFil150()                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                      ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
STATIC Function ImpFil150(nFil0,nFil1,nFil2,nFil3,nFil4,nFilTit,nFilJ,nDecs,cFilSM0)
   DEFAULT nDecs := Msdecimais(mv_par15)
   li++
   IF li > 58
      nAtuSM0 := SM0->(Recno())
      SM0->(dbGoto(nRegSM0))
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
      SM0->(dbGoTo(nAtuSM0))
   EndIF
   @li,000 PSAY OemToAnsi("T O T A L   F I L I A L --->")+" "+cFilAnt+" - " + AllTrim(cFilSM0)
   if mv_par20 == 1
      @li,096 PSAY nFil0        Picture TM(nFil0,14,nDecs)
   endif
   @li,112 PSAY nFil1        Picture TM(nFil1,14,nDecs)
   @li,129 PSAY nFil2        Picture TM(nFil2,14,nDecs)
   @li,147 PSAY nFil3        Picture TM(nFil3,14,nDecs)
   @li,173 PSAY nFilJ    Picture TM(nFilJ,12,nDecs)
   @li,204 PSAY nFil2+nFil3 Picture TM(nFil2+nFil3,16,nDecs)
   li+=2
Return .T.
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o  ³fr150Indr ³ Autor ³ Wagner              ³ Data ³ 12.12.94 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³Monta Indregua para impressao do relat¢rio        ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso   ³ Generico                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
STATIC Function fr150IndR()
   Local cString
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ ATENCAO !!!!                                               ³
   //³ N„o adiconar mais nada a chave do filtro pois a mesma est  ³
   //³ com 254 caracteres.                                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cString := 'E2_FILIAL="'+xFilial()+'".And.'
   cString += '(E2_MULTNAT="1" .OR. (E2_NATUREZ>="'+mv_par05+'".and.E2_NATUREZ<="'+mv_par06+'")).And.'
   cString += 'E2_FORNECE>="'+mv_par11+'".and.E2_FORNECE<="'+mv_par12+'".And.'
   cString += 'DTOS(E2_VENCREA)>="'+DTOS(mv_par07)+'".and.DTOS(E2_VENCREA)<="'+DTOS(mv_par08)+'".And.'
   cString += 'DTOS(E2_EMISSAO)>="'+DTOS(mv_par13)+'".and.DTOS(E2_EMISSAO)<="'+DTOS(mv_par14)+'"'
   If !Empty(mv_par30) // Deseja imprimir apenas os tipos do parametro 30
      cString += '.And.E2_TIPO$"'+mv_par30+'"'
   ElseIf !Empty(Mv_par31) // Deseja excluir os tipos do parametro 31
      cString += '.And.!(E2_TIPO$'+'"'+mv_par31+'")'
   EndIf
   IF mv_par32 == 1  // Apenas titulos que estarao no fluxo de caixa
      cString += '.And.(E2_FLUXO!="N")'
   Endif
Return cString
Static Function PutDtBase()
   Local _sAlias := Alias()
   dbSelectArea("SX1")
   dbSetOrder(1)
   If MsSeek( padr( "FIN150" , Len( x1_grupo ) , ' ' )+ "33")
      //Acerto o parametro com a database
      RecLock("SX1",.F.)
      Replace x1_cnt01  With "'"+DTOC(dDataBase)+"'"
      MsUnlock()
   Endif
   dbSelectArea(_sAlias)
Return
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³ CriaSX1  ³ Autor ³ Microsiga             ³ Data ³ 10.05.08 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Cria e analisa grupo de perguntas                          ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ cPerg                                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                                                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function CriaSX1( cPerg )
   Local i,j
   Local aAreaAtu := GetArea()
   Local aAreaSX1 := SX1->( GetArea() )
   Local aTamSX3 := {}
   Local aRegs     := {}
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Grava as perguntas no arquivo SX1                                                       ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aTamSX3 := TAMSX3( "E5_NUMERO" )
   AADD(aRegs,{cPerg,"01","Do Numero ?","","","mv_ch1", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_numde", "","","","","","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"02","Ate o Numero ?","","","mv_ch2", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_numate" , "","","","ZZZZZZZZZ","","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   aTamSX3 := TAMSX3( "E5_PREFIXO" )
   AADD(aRegs,{cPerg,"03","Do Prefixo ?","","","mv_ch3", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_prfde", "","","","","","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"04","Ate o Prefixo ?","","","mv_ch4", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_prfate" , "","","","ZZ" ,"","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   aTamSX3 := TAMSX3( "ED_CODIGO" )
   AADD(aRegs,{cPerg,"05","Da Natureza ?" ,"","","mv_ch5", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_natde", "","","","","","", "","","","","", "","","","","", "","","","","", "","","","SED","S", "", "","","" })
   AADD(aRegs,{cPerg,"06","Ate a Natureza ?" ,"","","mv_ch6", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_natate" , "","","","ZZZZZZ","","", "","","","","", "","","","","", "","","","","", "","","","SED","S", "", "","","" })
   aTamSX3 := TAMSX3( "E5_VENCTO" )
   AADD(aRegs,{cPerg,"07","Do Vencimento ?","","","mv_ch7", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_vencde" , "","","","01/01/04" ,"","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"08","Ate o Vencimento ?","","","mv_ch8", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_vencate", "","","","31/12/04" ,"","", "","","","","", "","","","", "","","","","", "","","","","S", "", "","","" })
   aTamSX3 := TAMSX3( "A6_COD" )
   AADD(aRegs,{cPerg,"09","Do Banco ?" ,"","","mv_ch9", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_bcode", "","","","","","", "","","","","", "","","","","", "","","","","", "","","","BCO","S","007" , "","","" })
   AADD(aRegs,{cPerg,"10","Ate o Banco ?" ,"","","mv_cha", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_bcoate" , "","","","ZZZ","","", "","","","","", "","","","","", "","","","","", "","","","BCO","S","007" , "","","" })
   aTamSX3 := TAMSX3( "A2_COD" )
   AADD(aRegs,{cPerg,"11","Do Fornecedor ?","","","mv_chb", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_fornde" , "","","","","","", "","","","","", "","","","","", "","","","","", "","","","SA2","S","001" , "","","" })
   AADD(aRegs,{cPerg,"12","Ate o Fornecedor ?","","","mv_chc", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_fornate", "","","","ZZZZZZ","","", "","","","","", "","","","","", "","","","","", "","","","SA2","S","001" , "","","" })
   aTamSX3 := TAMSX3( "E5_DATA" )
   AADD(aRegs,{cPerg,"13","Da Emissao ?","","","mv_chd", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_emisde" , "","","","01/01/04" ,"","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"14","Ate a Emissao ?","","","mv_che", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_emisate", "","","","21/12/04" ,"","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"15","Qual Moeda ?","","","mv_chf","N", 1,0,1,"C" ,"","mv_par15","Moeda 1","" ,"","","","Moeda 2" ,"","" ,"","", "Moeda 3" , "" , "" ,"","", "Moeda 4" , "" , "" ,"","", "Moeda 5" , "" , "" ,"","","S", "", "","","" })
   AADD(aRegs,{cPerg,"16","Imprime Provisorios ?","","","mv_chg","N", 1,0,2,"C" ,"","mv_par16","Sim" ,"Si" ,"Yes","","","Nao","No","No","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"17","Converte Venci pela ?","","","mv_chh","N", 1,0,2,"C" ,"","mv_par17","Data Base" ,"","","","","Data de Vencto","","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   aTamSX3 := TAMSX3( "E5_DATA" )
   AADD(aRegs,{cPerg,"18","Da data contabil ?","","","mv_chh", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_dtcont1", "","","","01/01/04" ,"","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"19","Ate data contabil ?" ,"","","mv_chi", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_dtcont2", "","","","31/12/04" ,"","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"20","Imprime Relatorio ?" ,"","","mv_chj","N", 1,0,1,"C" ,"","mv_par20","Analitico" ,"","" ,"","","Sintetico","" ,"" ,"","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"21","Compoem Saldo Retroativo ?","","","mv_chk","N", 1,0,1,"C" ,"","mv_par21","Sim" ,"Si" ,"Yes ","","","Nao","No","No","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"22","Cons.Filiais abaixo ?","","","mv_chx","C", 1,0,2,"C" ,"","mv_par22","Sim" ,"Si" ,"Yes","","","Nao","No","No","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   aTamSX3 := TAMSX3( "E5_FILIAL" )
   AADD(aRegs,{cPerg,"23","Da Filial ?","","","mv_chy", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_par23", "","","","","","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"24","Ate a Filial ?","","","mv_chz", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_par24", "","","","ZZ" ,"","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   aTamSX3 := TAMSX3( "E5_LOJA" )
   AADD(aRegs,{cPerg,"25","Da Loja ?","","","mv_cho", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_par25", "","","","","","", "","","","","", "","","","","", "","","","","", "","","","","S","002" , "","","" })
   AADD(aRegs,{cPerg,"26","Ate a Loja ?","","","mv_chp", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_par26", "","","","ZZ" ,"","", "","","","","", "","","","","", "","","","","", "","","","","S","002" , "","","" })
   AADD(aRegs,{cPerg,"27","Considera Adiantam. ?","","","mv_chq","N", 1,0,0,"C" ,"","mv_par27","Sim" ,"Si" ,"Yes","","","Nao","No","No","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"28","Imprime Nome ?","","","mv_chm","N", 1,0,1,"C" ,"","mv_par28","Nome Reduzido","","","","","Razao Social","" ,"" ,"","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"29","Outras Moedas ?","","","mv_chn","N", 1,0,1,"C" ,"","mv_par29","Converter" ,"","","","","Nao Imprimir","","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"30","Imprimir Tipos ?" ,"","","mv_cho","C",40,0,0,"G" ,"","mv_par30", "","","","","","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"31","Nao Imprimir Tipos ?","","","mv_chn","C",40,0,0,"G" ,"","mv_par31", "","","","","","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"32","Somente Tit.p/Fluxo ?","","","mv_cho","N", 1,0,0,"C" ,"","mv_par32","Sim" ,"Si" ,"Yes","","","Nao","No","No","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   aTamSX3 := TAMSX3( "E5_DATA" )
   AADD(aRegs,{cPerg,"33","Data Base ?","","","MV_CHR", aTamSX3[3],aTamSx3[1],aTamSX3[2],0,"G" ,"","mv_par33", "","","","01/01/04","","", "","","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"34","Compoe Saldo por ?","","","MV_CHS","N", 1,0,1,"C" ,"","mv_par34","Data da Baixa","","","","","Data Digitacao", "" , "","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"35","Quanto a taxa ?","","","MV_CHT","N", 1,0,1,"C" ,"","mv_par35","Taxa contratada" ,"","","","","Taxa normal", "" , "","","","", "","","","","", "","","","","", "","","","","S", "", "","","" })
   AADD(aRegs,{cPerg,"36","Tit. Emissao Futura ?","","","MV_CHU","N", 1,0,2,"C" ,"","mv_par36","Sim" ,"Si" ,"Yes","","","Nao", "No" , "No","","","", "","","","","", "","","","","", "","","","","S", "",".FIN15036.","","" })
   DbSelectArea("SX1")
   SX1->(DbSetOrder(1))
   For I := 1 To Len(aRegs)
      If !MsSeek(cPerg+aRegs[i,2])
         RecLock("SX1",.T.)
         For j:=1 to FCount()
            IF j <= Len(aRegs[i])
               FieldPut(j,aRegs[i,j])
            EndIf
         Next
         MsUnLock()
      EndIf
   Next
   RestArea( aAreaSX1 )
   RestArea( aAreaAtu )
Return()
Static Function AjustaSX1()
   Local aArea := GetArea()
   Local aRegs             := {}
   Local nTamTitSX3:= 0
   Local cGrupoSX3 := ""
   dbSelectArea("SX3")
   dbSetOrder(2)
   dbSeek("E1_NUM")
   nTamTitSX3 := SX3->X3_TAMANHO
   cGrupoSX3       := SX3->X3_GRPSXG
   dbSetOrder(1)
   //cPergOrdemPergPortcPerSpacPerEngcVarTiponTam 1 2 3 4cVar01cDef01cDefSpa1 cDefEng1 cCont01cVar02cDef02cDefSpa2cDefEng2cCnt02 cVar03 cDef03cDefSpa3cDefEng3 cCnt03cVar04cDef04cDefSpa4cDefEng4cCnt04cVar05cDef05cDefSpa5cDefEng5cCnt05cF3 cGrpSxgcPymeaHelpPo
   AAdd(aRegs,{"FIN150", "01","Do Numero?","¿De Numero?","From Number?","mv_ch1","C",nTamTitSX3,0,0,"G","","mv_numde","","","","","","","","", "", "","","","", "","", "","","","","","","", "","","",cGrupoSX3, "S","","","",""})
   AAdd(aRegs,{"FIN150", "02","Ate o Numero?","¿A Numero?","To Number?","mv_ch2","C",nTamTitSX3,0,0,"G","","mv_numate","","","", "ZZZZZZZZZZZZZZZZZZZZ", "","","","", "", "","","","", "","", "","","","","","","", "","","",cGrupoSX3, "S","","","",""})
   ValidPerg(aRegs,"FIN150",.T.)
   RestArea( aArea )
Return
///*/
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o ³AdmAbreSM0³ Autor ³ Orizio ³ Data ³ 22/01/10 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³Retorna um array com as informacoes das filias das empresas ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso³ Generico³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
///*/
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
User Function FINPNAT
   //=====================================================//
   //NOMEAR: TITAPAG.PRW
   //NOMEFU: FINPNAT
   //INICIO: 03/01/2011
   //APL001: relatório Contas a Pagar por NATUREZA"
   //CHM001: menu no financeiro
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Imprime relatório Contas a Pagar por NATUREZA"
   Local cDesc2         := ""
   Local cDesc3         := ""
   Local cPict          := ""
   Local titulo         := "Relatório de Contas a Pagar Por Natureza"
   Local nLin           := 80
   Local Cabec2         := "       Prf  Numero     Pr  Fornecedor                     Valor         Saldo          Emissao   Vencimen  Pagamento  Tipo"
   Local Cabec1         := "       Exceto PA, NDF e titulos liquidados por FAT."
   Local imprime        := .T.
   Local aOrd       := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt       := ""
   Private limite      := 132
   Private tamanho     := "M"
   Private nomeprog    := "FINPNAT"
   Private nTipo       := 15
   Private aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey    := 0
   Private cPerg       := "FINPNAT"
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "FINPNAT"
   Private cString    := "SE2"
   dbSelectArea("SE2")
   dbSetOrder(1)
   DBSELECTAREA("SX1")
   dbSetOrder(1)
   DBSEEK(CPERG)
   IF !FOUND()
      aPerg:={{CPERG,'01','Emitidos De....:','mv_ch1','D',8,'G','mv_par01',''},;
      {CPERG,'01','         Ate...:','mv_ch2','D',8,'G','mv_par02',''},;
      {CPERG,'02','Vencidos De....:','mv_ch3','D',8,'G','mv_par03',''},;
      {CPERG,'03','         Ate...:','mv_ch4','D',8,'G','mv_par04',''},;
      {CPERG,'04','Pagos    De....:','mv_ch5','D',8,'G','mv_par05',''},;
      {CPERG,'05','         De....:','mv_ch6','D',8,'G','mv_par06',''}}
      for i:=1 to len(aPerg)
         RECLOCK("SX1",.T.)
         SX1->X1_GRUPO :=CPERG
         SX1->X1_ORDEM :=aPerg[i][2]
         SX1->X1_PERGUNT:=aPerg[i][3]
         SX1->X1_VARIAVL:=aPerg[i][4]
         SX1->X1_TIPO :=aPerg[i][5]
         SX1->X1_TAMANHO:=aPerg[i][6]
         SX1->X1_GSC  :=aPerg[i][7]
         SX1->X1_VAR01 :=aPerg[i][8]
         MSUNLOCK()
      next
   ENDIF
   pergunte(cPerg,.F.)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   cabec1:=cabec1+" [Em.De "+dtoc(mv_par01)+" Ate "+dtoc(mv_par02)+"  Vc.De "+dtoc(mv_par03)+" Ate "+dtoc(mv_par04)+" Pg.De "+dtoc(mv_par05)+" Ate "+dtoc(mv_par06)+"]"
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| FPNAT01(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return .T.
//*************************************************************************
Static Function FPNAT01(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: TITAPAG.PRW
   //NOMEFU: FPNAT01(CABEC1
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOrdem
   cQuery:="SELECT E2_NATUREZ, ED_DESCRIC, E2_FORNECE, E2_NOMFOR, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_EMISSAO,"
   cQuery+=" E2_VENCREA, E2_BAIXA, E2_SALDO, E2_VALOR, E2_TIPO"
   cQuery+=" FROM SE2010 E2, SED010 ED"
   cQuery+=" WHERE E2_FILIAL='"+xFilial("SE2")+"'"
   cQuery+=" AND E2.D_E_L_E_T_<>'*'"
   cQuery+=" AND E2_EMISSAO>='"+dtos(mv_par01)+"'"
   cQuery+=" AND E2_EMISSAO<='"+dtos(mv_par02)+"'"
   cQuery+=" AND E2_VENCREA>='"+dtos(mv_par03)+"'"
   cQuery+=" AND E2_VENCREA<='"+dtos(mv_par04)+"'"
   cQuery+=" AND E2_BAIXA  >='"+dtos(mv_par05)+"'"
   cQuery+=" AND E2_BAIXA  <='"+dtos(mv_par06)+"'"
   cQuery+=" AND E2_FATPREF<>'FAT'"
   cQuery+=" AND E2_TIPO<>'PA '"
   cQuery+=" AND E2_TIPO<>'NDF'"
   cQuery+=" AND ED_CODIGO=E2_NATUREZ"
   cQuery+=" ORDER BY ED_DESCRIC, E2_NOMFOR, E2_NUM"
   cQuery:= ChangeQuery(cQuery)
   dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW1", .F., .T.)
   //***************************************************
   dbGoTop()
   ctrl  :=""
   aAcNat :={}
   aAcFor :={}
   aPosNat :=0
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      if ctrl<>tw1->e2_naturez
         if aPosNat>0
            // já tem valores armazenados, imprime subtotal da natureza.
            @nlin,007 psay aAcNat[aPosNat][1]
            @nLin,058 psay aAcNat[aPosNat][2] picture"@E 9,999,999.99"
            nlin+=2
            aPosNat:=0
         else
            // primeira vez ou nova natureza
            ctrl:=tw1->e2_naturez
            @nlin,012 psay tw1->e2_naturez+" - "+tw1->ed_descric
            nlin+=1
            aadd(aAcNat,{tw1->e2_naturez+"-"+tw1->ed_descric,0})
            aPosNat:=len(aAcNat)
         endif
         loop   // volta pra verificar se nao estourou a pagina
      endif
      @nLin,007 psay tw1->e2_prefixo
      @nlin,012 psay tw1->e2_num
      @nlin,023 psay tw1->e2_parcela
      @nlin,027 psay tw1->e2_fornece
      @nlin,035 psay tw1->e2_nomfor
      @nlin,058 psay tw1->E2_VALOR  picture"@E 9,999,999.99"
      @nlin,072 psay tw1->e2_saldo  picture"@E 9,999,999.99"
      @nlin,087 psay stod(tw1->e2_emissao)
      @nlin,097 psay stod(tw1->e2_vencrea)
      @nlin,107 psay stod(tw1->e2_baixa)
      @nlin,123 psay tw1->e2_tipo
      aAcNat[aPosNat][2]+=tw1->E2_VALOR
      aPosFor:=ascan(aAcFor,{|x| x[1]=tw1->e2_fornece})
      if aPosFor==0
         aadd(aAcFor,{tw1->e2_fornece, tw1->e2_nomfor, 0})
         aPosFor:=ascan(aAcFor,{|x| x[1]=tw1->e2_fornece})
      endif
      aAcFor[aPosFor][3]+=tw1->E2_VALOR
      nLin := nLin + 1
      dbSkip()
   EndDo
   @nlin,007 psay aAcNat[aPosNat][1]
   @nLin,058 psay aAcNat[aPosNat][2] picture"@E 9,999,999.99"
   //***************************************************
   // imprime os totais por natureza em duas colunas
   vTotal:=0
   for i:=1 to len(aAcNat)
      vTotal+=aAcNat[i][2]
   next
   if len(aAcNat)%2=0
      aadd(aAcNat,{"",0})
   endif
   aadd(aAcNat,{"Total Geral ==>",vTotal})
   nlin:=80
   Cabec1:=alltrim(Cabec1)
   nLinhas:=len(aAcNat)/2
   for i:=1 to nlinhas
      If nLin > 58
         Cabec("Totais Por Natureza",Cabec1,"",NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin,000 psay aAcNat[i][1]
      @nLin,049 psay aAcNat[i][2] picture"@E 9,999,999.99"
      if aAcNat[i+nlinhas][2]<>0
         @nlin,068 psay aAcNat[i+nlinhas][1]
         @nLin,117 psay aAcNat[i+nlinhas][2] picture"@E 9,999,999.99"
      endif
      nlin+=1
   next
   //***************************************************
   // ordena fornecedores pelo nome
   asort(aAcFor,,,{|x,y|x[2]<y[2]})
   if len(aAcFor)%2>0
      aadd(aAcFor,{"","",0})
   endif
   nlin:=80
   nlinhas:=len(aAcFor)/2
   for i:=1 to nLinhas
      If nLin > 58
         Cabec("Totais Por Fornecedor",Cabec1,"",NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin,015 psay aAcFor[i][1]
      @nlin,023 psay aAcFor[i][2]
      @nlin,046 psay aAcFor[i][3] picture"@E 9,999,999.99"
      @nlin,075 psay aAcFor[i+nlinhas][1]
      @nlin,083 psay aAcFor[i+nlinhas][2]
      @nlin,106 psay aAcFor[i+nlinhas][3] picture"@E 9,999,999.99"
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
//**************************************************************************
