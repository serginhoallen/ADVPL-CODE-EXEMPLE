//{HT} ================================================================================
//{HT} 000026 = User Function RTMSR01()
//{HT} 000081 = Static Function RTMSR01Imp(lEnd,wnRel,titulo,tamanho,cSelFis,cSeloFis,cSerSelo)
//{HT} 000489 = Static Function RTMSR01DT6()
//{HT} 000605 = Static Function RTmsr01NFCli(nOrdem, bBloco, cNumNotas, cNumCot, aEnder, nDtcValor, nDtcPeso, nDtcQtdVol)
//{HT} 000668 = Static Function RTMSR01Obs(aObservacoes)
//{HT} ================================================================================
#INCLUDE "protheus.ch"
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³ RTMSR01  ³ Autor ³Patricia A. Salomao    ³ Data ³14.02.2002³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Conhecimento de Transporte Rodoviario de Carga             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±       .
//±±³Sintaxe   ³ RTMSR01                                                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Gestao de Transporte                                       ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
User Function RTMSR01()
   //=====================================================//
   //NOMEAR: RTMSR01.PRW
   //NOMEFU: RTMSR01()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cSelFis := SuperGetMv('MV_SELFIS')
   Local cSeloFis:= ""
   Local cSerSelo:= ""
   LOCAL titulo  := "Impressao do Conhecimento de Transporte"
   LOCAL cString := "DTP"
   LOCAL wnrel   := "RTMSR01"
   LOCAL cDesc1  := "Este programa ira listar o Conhecimento de Transporte"
   LOCAL cDesc2  := "Rodoviario de Carga."
   LOCAL cDesc3  := ""
   LOCAL aOrd    := {"Documento","Nota Fiscal"}
   Local nZ      :=0
   LOCAL IMPRIME:=.T.
   PRIVATE Cabec1:=""
   PRIVATE Cabec2:=""
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite     := 80
   Private tamanho    := "M"
   PRIVATE aReturn    := {"Zebrado",1,"Administracao",1, 2, 1, "",1 }
   PRIVATE cPerg      := "" //"RTMR01"
   PRIVATE nLastKey   := 0
   PRIVATE aParamRl   := Array(20)
   private nlin     :=0
   Private nomeprog  :="RTMSR01"
   Private nTipo   :=15
   Private m_pag   :=01
   Private wnrel   :="RTMSR01"
   mv_par01:=DTP->DTP_LOTNFC
   mv_par02:=mv_par01
   wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,,Tamanho)
   If nLastKey = 27
      Set Filter To
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey = 27
      Set Filter To
      Return
   Endif
   RptStatus({|lEnd| RTMSR01Imp(@lEnd,wnRel,titulo,tamanho,cSelFis,cSeloFis,cSerSelo)},titulo)
Return NIL
//*************************************************************************
Static Function RTMSR01Imp(lEnd,wnRel,titulo,tamanho,cSelFis,cSeloFis,cSerSelo)
   //=====================================================//
   //NOMEAR: RTMSR01.PRW
   //NOMEFU: RTMSR01IMP(LEN
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local lFirstSelo    := .T.
   Local  cLotNfc      := ""
   Local  cStatus      := "3/4"
   Local  aPicICM      := {}
   Local  aEnder       := {}
   Local  nTotal       := 0
   Local  lAgrega    := .F.
   Local  aCompFrete   := Array(12,2)
   Local  cNumNotas    := ""
   Local  nDtcValor   := NDTCPESO:= NDTCQTDVOL:=0
   Local  cNumCot      := ""
   Local  bCondDTC     := {|| }
   Local  aObservacoes := Array(6)
   Local  aDoctos      := {}
   Local  bWhile       := {|| }
   Local  nOrdDT6      := 0
   Local  nCnt         := 0
   Local  nOrdem       := aReturn[8]
   Local nX            :=0
   Local lPgImpar  := .T.
   Private sSeg    := sApo:=""
   Private cNomRem     := cEndRem    := cCEPRem    := cMunRem    := cEstRem    := cCGCRem    := cInscRem    := ""
   Private cNomDev     := cEndDev    := cCEPDev    := cMunDev    := cEstDev    := cCGCDev    := cInscDev    := ""
   Private cNomDes     := cEndDes    := cCEPDes    := cMunDes    := cEstDes    := cCGCDes    := cInscDes    := cEndEnt := ""
   Private cNomCONDPC  := cEndCONDPC := cCEPCONDPC := cMunCONDPC := cEstCONDPC := cCGCCONDPC := cInscCONDPC := ""
   Private cDevFrete   := cTipFrete  := cDestCalc  := cTES     := cCodObs := cMotora := cPlacaVeic := ""
   Private aObserv  := {}
   SM0->(MsSeek(cEmpAnt+cFilAnt, .T.))
   dbSelectArea("DTP")
   dbSetOrder(2)
   MsSeek(xFilial("DTP") + cFilAnt + mv_par01, .T.)
   SetRegua(LastRec())
   nLin := 0
   CABEC("CTR INTERNO",CABEC1,CABEC2,"RTMSR01",TAMANHO,NTIPO) // MACHADO 21/01/14
   Do While !Eof() .And. (DTP_FILIAL+DTP_FILORI==xFilial("DTP")+cFilAnt) .And. (DTP_LOTNFC <= mv_par02)
      cMotora   := ""
      cPlacaVeic  := ""
      IncRegua()
      If Interrupcao(@lEnd)
         Exit
      Endif
      If !(DTP->DTP_STATUS $ cStatus)
         DTP->(dbSkip())
         Loop
      EndIf
      aDoctos := {}
      cLotNfc := DTP_LOTNFC
      cFilOri := DTP_FILORI
      If nOrdem == 1 //-- Documento
         bWhile  := { || DT6->(!Eof()) .And. DT6->DT6_FILIAL + DT6->DT6_FILORI + DT6->DT6_LOTNFC == xFilial("DT6")+aDoctos[nCnt] }
         nOrdDT6 := 2
         Aadd( aDoctos, cFilOri + cLotNfc )
      ElseIf nOrdem == 2 //-- Nota Fiscal
         bWhile  := { || DT6->(!Eof()) .And. DT6->DT6_FILIAL + DT6->DT6_FILDOC + DT6->DT6_DOC + DT6->DT6_SERIE == xFilial("DT6")+aDoctos[nCnt] }
         nOrdDT6 := 1
         cIndex  := CriaTrab(NIL,.F.)
         cFiltro := " DTC->DTC_FILIAL == '" + xFilial("DTC")  + "' "
         cFiltro += " .And. DTC->DTC_FILORI == '" + cFilOri + "' "
         cFiltro += " .And. DTC->DTC_LOTNFC == '" + cLotNfc + "' "
         IndRegua('DTC',cIndex,'DTC_FILIAL+DTC_FILORI+DTC_NUMNFC',,cFiltro,"Selecionando Registros",.F.)
         While DTC->(!Eof())
            If Ascan( aDoctos, { |x| x == DTC->DTC_FILDOC + DTC->DTC_DOC + DTC->DTC_SERIE } ) == 0
               Aadd( aDoctos, DTC->DTC_FILDOC + DTC->DTC_DOC + DTC->DTC_SERIE )
            EndIf
            DTC->(DbSkip())
         EndDo
         RetIndex("DTC")
         If File(cIndex+OrdBagExt())
            Ferase(cIndex+OrdBagExt())
         EndIf
      EndIf
      dbselectarea("DTC")
      dbsetorder(1)
      dbseek(xFilial("DTC")+cFilOri+ cLotNfc)
      For nCnt := 1 To Len(aDoctos)
         dbSelectArea("DT6")
         dbSetOrder(nOrdDT6)
         MsSeek(xFilial("DT6")+aDoctos[nCnt])
         Do While Eval(bWhile)
            dbSelectArea("DT6")
            //-- Obtem o nr. do selo fiscal, se a filial estiver contida no parametro
            If cFilAnt $ cSelFis
               // Nao soma um item no primeiro selo
               If !lFirstSelo
                  cSeloFis := Soma1(cSeloFis)
               EndIf
               If lFirstSelo
                  lFirstSelo:=.F.
               EndIf
            EndIf
            // Busca as notas do cliente para o 1o percurso.
            If DT6->DT6_PRIPER == StrZero(1, Len(DT6->DT6_PRIPER))
               bCondDTC := {|| !DTC->(Eof()) .And. DTC->(DTC_FILDOC+DTC_DOCPER+DTC_SERIE) == DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)}
               RTmsr01NFCli(4, bCondDTC, @cNumNotas, @cNumCot, @aEnder, @nDtcValor, @nDtcPeso, @nDtcQtdVol)
               // Busca as notas do cliente para o 2o percurso.
            Else
               bCondDTC := {|| !DTC->(Eof()) .And. DTC->(DTC_FILDOC+DTC_DOC+DTC_SERIE) ==DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)}
               RTmsr01NFCli(3, bCondDTC, @cNumNotas, @cNumCot, @aEnder, @nDtcValor, @nDtcPeso, @nDtcQtdVol)
            EndIf
            //-- Itens da Nota Fiscal de Saida
            SD2->(dbSetOrder(3))
            SD2->(MsSeek(xFilial("SD2")+DT6->(DT6_DOC + DT6_SERIE)))
            cCodPro  := SD2->D2_COD
            cTes  := SD2->D2_TES
            nAliqICMS  := SD2->D2_PICM
            aAreaSD2 := SD2->(GetArea())
            SD2->( DbEval( { || IIF(!SD2->(Eof()) .And. D2_PICM <> 0,AADD(aPicICM, Transform(SD2->D2_PICM,PesqPict('SD2','D2_PICM'))) ,.T.) },, ;
            { || D2_FILIAL+D2_DOC + D2_SERIE == ;
            xFilial("SD2")+DT6->DT6_DOC + DT6->DT6_SERIE } ) )
            RestArea(aAreaSD2)
            //-- Nota Fiscal de Saida
            SF2->(dbSetOrder(1))
            SF2->(MsSeek(xFilial("SF2")+DT6->(DT6_DOC + DT6_SERIE)))
            cMotora   := Alltrim(SF2->F2_MOTORIS)
            cPlacaVeic  := Alltrim(SF2->F2_VEICUL1) + " " + Alltrim(SF2->F2_VEICUL2) + " " + Alltrim(SF2->F2_VEICUL3)
            //Validação do motorista
            //Se o motorista veio em branco é porque ele não é da CLW, ou não foi gravado!
            If Alltrim(SF2->F2_MOTORIS) == "" .and. Alltrim(SF2->F2_VEICUL1) == ""
               Alert("Informe o parametro Motorista e Placa!")
               Set Printer To
               dbCommitAll()
               //OurSpool(wnrel)
               MS_FLUSH()
               RETURN()
            EndIf
            //-- Verifica os dados dos Clientes
            RTMSR01DT6()
            *****************************************************************
            //Imprime dados do conhecimento de Transporte Rodoviário de Carga
            //Inicio da Linha em 4 quando é a primeira pagina
            If lPgImpar
               nLin := 4
               lPgImpar := .F.
            Else
               nLin := 40
               lPgImpar := .T.
            EndIf
            //CFOP e Descrição
            //Local e data de emissao
            //Numero do Conhecimento
            nlin:=6
            @ nlin, 000 psay "CLW ALIMENTOS LTDA"                   ; nlin+=1
            @ nlin, 000 psay "RUA SAO CARLOS, S/N - VILA SAO CARLOS"  ; nlin+=1
            @ nlin, 000 psay "CAMAQUA - RS = FONE: 51 3692 8800 = CAIXA POSTAL 140 = CEP 96.180-000"; nlin+=1
            @ nLin,088 PSay Alltrim(SD2->D2_CF) +" - "+ SubStr( Posicione("SX5",1,xFilial("SX5")+"13"+SD2->D2_CF+" ","X5_DESCRI"),1,40 )
            @ nLin,121 PSay IIF(SA1->A1_EST == "RS","1","2")
            nLin += 1
            @ nlin, 000 psay "INSC.CNPJ.: 05.252.578/0001-59 - INSC.EST.: 017/0102840"
            @ nLin, 088 PSay "CAMAQUA - RS - " + DTOC(SD2->D2_EMISSAO)
            nLin += 1
            @ nlin, 000 psay "SITE www.clwalimentos.com.br - e-Mail: clw@ht.ind.br"
            @ nLin, 088 PSay DT6->DT6_DOC + "       RNTRC: "+ getmv("MV_TMSANTT")
            //Inicio do dados de remetente e Destinatario
            nLin++
            @nlin, 000 psay replicate("=",132)
            nLin++
            ****************************************
            //Esses dados vem da função RTMSR01DT6()
            //--Dados do Remetente
            //cNomRem  := SA1->A1_NOME
            //cEndRem  := SA1->A1_END
            //cCEPRem  := SA1->A1_CEP
            //cMunRem  := SA1->A1_MUN
            //cEstRem  := SA1->A1_ESTADO
            //cCGCRem  := SA1->A1_CGC
            //InscRem
            //-- Dados do Destinatario
            //cNomDes  := SA1->A1_NOME
            //cEndDes  := SA1->A1_END
            //cCEPDes  := SA1->A1_CEP
            //cMunDes  := SA1->A1_MUN
            //cEstDes  := SA1->A1_ESTADO
            //cCGCDes  := SA1->A1_CGC
            //InscDes
            @ nlin, 000 psay "REMET.: "+Substr(cNomRem,1,50)
            @ nlin, 066 psay "DESTI.: "+subStr(cNomDes,1,50);nLin++
            @ nlin, 000 psay "ENDER.: "+Substr(cEndRem,1,55)
            @ nlin, 066 psay "ENDER.: "+Substr(cEndDes,1,55);nLin++
            @ nlin, 000 psay "MUNIC.: "+Substr(cMunRem,1,25)+"     "+cEstRem
            @ nlin, 066 psay "MUNIC.: "+Substr(cMunDes,1,25)+"     "+cEstDes;nLin++
            @ nlin, 000 psay "CNPJ..: "+Transform(cCGCRem,IIF(Len(Alltrim(cCGCRem))>11,"@R 99.999.999/9999-99","@R 999.999.999-99"))
            @ nlin, 038 psay "I.E..: "+cInscRem
            @ nlin, 066 psay "CNPJ..: "+Transform(cCGCDes,IIF(Len(Alltrim(cCGCDes))>11,"@R 99.999.999/9999-99","@R 999.999.999-99"))
            @ nlin, 104 psay "I.E..: "+cInscDes;nlin++
            //Esses dados vem da função RTMSR01DT6()
            **************************
            //--Dados do Consignatário
            **************************
            //cNomCONDPC  := SA1->A1_NOME
            //cEndCONDPC  := SA1->A1_END
            //cCEPCONDPC  := SA1->A1_CEP
            //cMunCONDPC  := SA1->A1_MUN
            //cEstCONDPC  := SA1->A1_ESTADO
            //cCGCCONDPC  := SA1->A1_CGC
            //cInscDev    := cInscCONDPC
            @ nlin, 000 psay "CONSIG.: "+cNomCONDPC;nlin++
            //Depois do Nome do consignatario vem a sinalização do...
            //...Redespacho / Consignatario
            //If cDevFrete=="4"
            //   @nlin, 115,"PAGO[")
            //   @ nLin,121 PSay "XX"
            //   @nlin, 122,"]")
            //ElseIf cDevFrete=="3"
            //   @nlin, 135,"A PAG[")
            //   @ nLin,141 PSay "XX"
            //   @nlin, 142,"]")
            //EndIf
            @ nlin, 000 psay "ENDER.:"
            @ nlin, 066 psay "EMPRESA"; nLin++
            @ nlin, 000 psay "MUNIC.:"
            @ nlin, 066 psay "ENDER.:"; nLin++
            @ nlin, 000 PSAY "CNPJ..:"
            @ nlin, 066 PSAY "MUNIC.:"; nLin++
            @ nlin, 000 PSAY "FRETE.:"
            @ nlin, 066 PSAY "CNPJ..:"; nLin++
            @ nlin, 000 psay REPLICATE("=",132);nLin++
            @ nlin, 045 PSAY "---> MERCADORIA TRANSPORTADA <---";nLin++
            @ nlin, 000 psay "NATUREZA                         QUANTID     ESP  PESO         M3/LT   NOTA FISC                          VLR MERC      MARCA";nLin++
            @ nlin, 000 psay "------------------------------   ----------  ---  ----------   -----   -----------------------------      ----------    ----------";nlin++
            ******************************************************
            //I1nicio a impressao dos Dados Mercadoria Transportada
            @ nLin,000 PSay Substr(DTC->DTC_DESCPR,1,30)       //Natureza da Carga
            @ nLin,033 PSay Transform(IIF(DTC->DTC_CODEMB $ "TN ,GR ", NDTCPESO/1000 , NDTCQTDVOL ),"@E 999,999.99")  //Quantidade
            @ nLin,045 PSay DTC->DTC_CODEMB         //Especie
            @ nLin,050 PSay Transform(NDTCPESO,"@E 999,999.99")  //Peso
            @ nLin,063 PSay "0,00"            //M3 ou Litro?
            @ nLin,071 PSay cNumNotas
            @ nLin,106 PSay Transform(nDTCVALOR,"@E 999,999.99") //Valor da Mercadoria
            @ nLin,120 PSay DTC->DTC_MARCA         //Marca
            nLin++
            @nlin, 000 psay REPLICATE("-",132)
            nLin++
            @ nlin, 000 psay "FRETE PESO   FRETE VALR   SEC/CAT   DESPACHO   PEDAGIO   OUTROS     TOTAL PREST    BASE CALC    ALIQ    ICMS              PAGO["+If(cTipFrete == "1","XX]","  ]");nLin++
            @ nlin, 000 psay "----------   ----------   -------   --------   -------   -------    -----------    ----------   -----   ---------";nlin++
            *****************************
            //Segundo grupo de informação
            *****************************
            //Atraves desta query monto o calculo do frete. Dependendo da tabela o sistema deve
            //Calcular de diferentes formas...
            //Denis Tsuchiya 24/03/2010
            _cQuery := ""
            _cQuery += " SELECT DT8_DOC, DT8_SERIE, DT8_CODPAS, DT8_VALPAS, DT8_VALTOT, DT8_TABFRE, DT1_TABFRE, DT1_CODPAS, DT1_VALOR
            _cQuery += " FROM "+RetSQLName("DT8")+" DT8, "+RetSQLName("DT1")+" DT1 "
            _cQuery += " WHERE DT8_FILIAL = '"+xFILIAL("DT8")+"' "
            _cQuery += " AND DT1_FILIAL = '"+xFILIAL("DT1")+"' "
            _cQuery += " AND DT8_DOC = '"+DT6->DT6_DOC+"' "
            _cQuery += " AND DT8_SERIE = '"+DT6->DT6_SERIE+"' "
            _cQuery += "  AND DT1_TABFRE = DT8_TABFRE "
            _cQuery += " AND DT1_CODPAS = DT8_CODPAS "
            _cQuery += "  AND DT1_CDRORI = DT8_CDRORI "
            _cQuery += " AND DT1_CDRDES = DT8_CDRDES "
            _cQuery += " AND DT1.D_E_L_E_T_ <> '*' "
            _cQuery += " AND DT8.D_E_L_E_T_ <> '*' "
            _cQuery := changequery(_cquery)
            DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_cQuery),"FRT",.F.,.T.)
            DBGOTOP('FRT')
            _nPedagio  := 0
            _nFretePeso := 0
            _nValFrete := 0
            _nOutros  := 0
            DO WHILE !EOF('FRT')
               IF FRT->DT8_CODPAS == "40"
                  _nPedagio += FRT->DT8_VALTOT
               ELSEIF FRT->DT8_CODPAS == "20"
                  _nValFrete  += FRT->DT8_VALTOT
                  DBSELECTAREA("DTC")
                  DBSETORDER(3)  // FILIAL+FILDOC+DOC+SERIE+SERVIC+CODPRO
                  DBSEEK(xFilial("DTC")+"01"+frt->dt8_doc+frt->dt8_serie)
                  nqttmp:=0
                  DO WHILE !EOF() .AND. DTC->DTC_DOC+DTC->DTC_SERIE==FRT->DT8_DOC+FRT->DT8_SERIE
                     nqttmp += (DTC->DTC_QTDVOL/IF(DTC->DTC_CODEMB=="TN ",1000,1))
                     DBSKIP()
                  ENDDO
                  _nFretePeso += (FRT->DT8_VALTOT / nqttmp)
                  dbsetorder(1)
                  dbseek(xFilial("DTC")+cFilOri+ cLotNfc)
                  dbselectarea("FRT")
               ELSEIF FRT->DT8_CODPAS == "50"
                  _nOutros    += FRT->DT8_VALTOT
               ELSEIF  ( FRT->DT8_CODPAS == "10" .OR. FRT->DT8_CODPAS == "30" )
                  _nFretePeso += FRT->DT1_VALOR
                  _nValFrete  += FRT->DT8_VALTOT
               Endif
               DBSkip()
            EndDo
            FRT->(DBCloseArea())
            @ nLin,000 PSay Transform(_nFretePeso,"@E 999,999.99")   //Frete/Peso/Volume   23
            @ nLin,013 PSay Transform(_nValFrete ,"@E 999,999.99")    //Frete Valor
            @ nLin,026 PSay Transform( 0 ,"@E 9999.99")        //SEM CAT
            @ nLin,036 PSay Transform( 0 ,"@E 9999.99")        //Despacho
            @ nLin,047 PSay Transform(_nPedagio,"@E 9999.99")     //Pedagio
            @ nLin,057 PSay Transform(_nOutros ,"@E 9999.99")      //Outros
            @ nLin,069 PSay Transform(_nPedagio + _nValFrete+ _nOutros ,"@E 999,999.99")          //Total da Prestação
            @ nLin,083 PSay Transform(if(dt6->dt6_valimp>0,_nPedagio + _nValFrete + _nOutros  ,0),"@E 999,999.99") //Base de Calculo
            @ nLin,096 PSay Transform(nAliqICMS, "@E 99.99" )       //Aliquota
            @ nLin,104 PSay Transform(DT6->DT6_VALIMP ,"@E 99,999.99")   //ICMS
            nLin++
            @ nlin,122 psay "APAG["+If(cTipFrete <> "1","XX]","  ]"); nLin++
            @nlin, 000 psay "PLACA                       LOCAL     UF    MOTORISTA                     LOCAL COLETA                   LOCAL ENTREGA"; nlin++
            @nlin, 000 psay "-----------------------     -------   --    ------------------------      -------------------------      -------------------------";nlin++
            ************************
            //Dados do Transportador
            ************************
            @ nLin,000 PSay cPlacaVeic
            @ nLin,028 PSay "CAMAQUA"             //Local
            @ nLin,038 PSay "RS"               //UF
            @ nLin,044 PSay cMotora              //Motorista
            @ nLin,074 PSay Alltrim( Substr(cMunRem,1,25) )+ "/" +cEstRem //Local de Coleta
            @ nLin,105 PSay Alltrim( Substr(cMunDes,1,25) )+ "/" +cEstDes //Local de Entrega
            nLin++ //26
            @nlin, 000 psay REPLICATE("=",132)
            nLin++ //27
            @nlin, 000 psay "OBSERVACOES    LOTE: "+MV_PAR01
            nLin++ //28
            ************************
            //Observações da TES
            ************************
            cMemo := "" //Guardará todas as mensagens Denis Tsuchiya 24/03/2010
            cCodMsgTes := ""
            cCodMsgTes := Posicione("SF4",1,xFilial("SF4")+Alltrim(cTES),"F4_FORM1")
            _cQuery := ""
            _cQuery += " SELECT * FROM "+RetSqlname("SM4")+" SM4 "
            _cQuery += " WHERE  M4_FILIAL = '"+xFilial("SM4")+"' "
            _cQuery += "  AND M4_CODIGO = '"+cCodMsgTes+"' "
            _cQuery += " AND D_E_L_E_T_ <> '*' "
            _cQuery := changequery(_cquery)
            DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_cQuery),"MSG",.F.,.T.)
            DBGOTOP('MSG')
            DO WHILE !EOF('MSG')
               cMemo += Alltrim(MSG->M4_FORMULA)
               DBSKIP()
            EndDo
            MSG->(DBCLOSEAREA())
            ************************
            //APOLICE E SEGURADORA
            ************************
            sApo+=DTC->DTC_APO
            sseg:=posicione("ZAP",1,xFilial("ZAP")+DTC->DTC_APO,"ZAP_SEG")
            ************************
            //Observações do DTC
            ************************
            _cQuery := ""
            _cQuery += " SELECT * FROM "+RetSqlname("SYP")+" SYP "
            _cQuery += " WHERE  YP_FILIAL = '"+xFilial("SYP")+"' "
            _cQuery += "  AND YP_CHAVE = '"+DTC->DTC_CODOBS+"' "
            _cQuery += " AND YP_CAMPO = 'DTC_CODOBS' "
            _cQuery += " AND D_E_L_E_T_ <> '*' "
            _cQuery := changequery(_cquery)
            DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_cQuery),"OBS",.F.,.T.)
            DBGOTOP('OBS')
            If !EOF('OBS')
               cMemo += " | "
            Endif
            DO WHILE !EOF('OBS')
               cMemo += STRTRAN(Alltrim( OBS->YP_TEXTO ),'\13\10','')
               DBSKIP()
            EndDo
            OBS->(DBCLOSEAREA())
            nMemCount := MlCount( cMemo ,130 )
            @ nLin,000 PSay "APO "+ ALLTRIM(sApo) +"/"+ ALLTRIM(sSeg)
            nLin++
            For nLinhas := 1 to nMemCount
               @ nLin,000 PSay MemoLine(cMemo, 130, nLinhas)
               nLin++
            Next
            DT6->(dbSkip())
         EndDo
      Next nCnt
      dbSelectArea("DTP")
      dbSkip()
   EndDo
   If aReturn[5] == 1
      Set Printer To
      dbCommitAll()
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³RTMSR01DT6³ Autor ³Patricia A. Salomao    ³ Data ³14.02.2002³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Verifica todos os clientes                                 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ RTMSR01DT6()                                               ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametro ³ Nenhum                                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ RTMSR01                                               ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function RTMSR01DT6()
   //=====================================================//
   //NOMEAR: RTMSR01.PRW
   //NOMEFU: RTMSR01DT6()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local aAreaDT6  := DT6->(GetArea())
   Local aCliCalc  := {}
   Local cImpDev   := ""
   //-- Dados do Consignatario
   cNomCONDPC  := cEndCONDPC := cCEPCONDPC := cMunCONDPC := cEstCONDPC := cCGCCONDPC := cInscCONDPC := ""
   cDevFrete := DT6->DT6_DEVFRE
   cTipFrete := DT6->DT6_TIPFRE
   //-- Dados do Remetente
   SA1->(dbSetOrder(1))
   SA1->(MsSeek(xFilial()+DT6->DT6_CLIREM+DT6->DT6_LOJREM))
   cNomRem  := SA1->A1_NOME
   cEndRem  := SA1->A1_END
   cCEPRem  := SA1->A1_CEP
   cMunRem  := SA1->A1_MUN
   cEstRem  := SA1->A1_EST
   cCGCRem  := SA1->A1_CGC
   DV3->(dbSetOrder(1))
   If DV3->(MsSeek(xFilial("DV3") + DTC->DTC_CLIREM + DTC->DTC_LOJREM + If(DTC->(FieldPos("DTC_SQIREM"))>0,DTC->DTC_SQIREM,'')))
      cInscRem := DV3->DV3_INSCR
   Else
      cInscRem := SA1->A1_INSCR
   EndIf
   If cDevFrete == "1"
      cInscDev := cInscRem
   EndIf
   //-- Dados do Destinatario
   SA1->(MsSeek(xFilial()+DT6->DT6_CLIDES+DT6->DT6_LOJDES))
   cNomDes  := SA1->A1_NOME
   cEndDes  := SA1->A1_END
   cCEPDes  := SA1->A1_CEP
   cMunDes  := SA1->A1_MUN
   cEstDes  := SA1->A1_EST
   cCGCDes  := SA1->A1_CGC
   DV3->(dbSetOrder(1))
   If DV3->(MsSeek(xFilial("DV3") + DTC->DTC_CLIDES + DTC->DTC_LOJDES + If(DTC->(FieldPos("DTC_SQIDES"))>0,DTC->DTC_SQIDES,'')))
      cInscDes := DV3->DV3_INSCR
   Else
      cInscDes := SA1->A1_INSCR
   EndIf
   cEndEnt  := SA1->A1_ENDENT
   If cDevFrete == "2"
      cInscDev := cInscDes
   EndIf
   //-- Dados do Devedor
   SA1->(MsSeek(xFilial()+DT6->DT6_CLIDEV+DT6->DT6_LOJDEV))
   cNomDev  := SA1->A1_NOME
   cEndDev  := SA1->A1_END
   cCEPDev  := SA1->A1_CEP
   cMunDev  := SA1->A1_MUN
   cEstDev  := SA1->A1_EST
   cCGCDev  := SA1->A1_CGC
   aCliCalc := TmsCliCalc(DT6->DT6_CLIREM,DT6->DT6_LOJREM,DT6->DT6_CLIDES,DT6->DT6_LOJDES)
   If Empty( aCliCalc )
      aCliCalc := {DT6->DT6_CLIDEV,DT6->DT6_LOJDEV,"1"}
   EndIf
   cImpDev := aCliCalc[3]  // Imprime Devedor do Frete ?
   //-- Se o Devedor do Frete for o Consignatario ou o Despachante
   If cImpDev == StrZero(1, Len(DTI->DTI_IMPDEV)) .And. (cDevFrete  == "3" .Or. cDevFrete  == "4")
      //-- Dados do Consignatario ou Despachante
      If cDevFrete=="4"
         SA1->(MsSeek(xFilial()+DT6->DT6_CLIDPC+DT6->DT6_LOJDPC))
         DV3->(dbSetOrder(1))
         If DV3->(MsSeek(xFilial("DV3") + DTC->DTC_CLIDPC + DTC->DTC_LOJDPC + If(DTC->(FieldPos("DTC_SQIDPC"))>0,DTC->DTC_SQIDPC,'')))
            cInscCONDPC := DV3->DV3_INSCR
         Else
            cInscCONDPC := SA1->A1_INSCR
         EndIf
      ElseIf cDevFrete=="3"
         SA1->(MsSeek(xFilial()+DT6->DT6_CLICON+DT6->DT6_LOJCON))
         DV3->(dbSetOrder(1))
         If DV3->(MsSeek(xFilial("DV3") + DTC->DTC_CLICON + DTC->DTC_LOJCON + If(DTC->(FieldPos("DTC_SQICON"))>0,DTC->DTC_SQICON,'')))
            cInscCONDPC := DV3->DV3_INSCR
         Else
            cInscCONDPC := SA1->A1_INSCR
         EndIf
      EndIf
      cNomCONDPC  := SA1->A1_NOME
      cEndCONDPC  := SA1->A1_END
      cCEPCONDPC  := SA1->A1_CEP
      cMunCONDPC  := SA1->A1_MUN
      cEstCONDPC  := SA1->A1_EST
      cCGCCONDPC  := SA1->A1_CGC
      cInscDev    := cInscCONDPC
   EndIf
   //-- Destino de Calculo
   DUY->(dbSetOrder(1))
   If DUY->(MsSeek(xFilial("DUY")+ DT6->DT6_CDRCAL ))
      cDestCalc := Alltrim(DUY->DUY_DESCRI)+"  "+DUY->DUY_EST
   EndIf
   RestArea(aAreaDT6)
Return
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³RTmsr01NfC³ Autor ³Robson Alves           ³ Data ³09.10.2002³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Busca as Nf's do Cliente.                                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ ExpA1:=TmsPesoVge(ExpC1,ExpC2)                             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ ExpN1 = Indice do DTC.                                     ³±±
//±±³          ³ ExpB1 = Bloco com a condicao do While.                     ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function RTmsr01NFCli(nOrdem, bBloco, cNumNotas, cNumCot, aEnder, nDtcValor, nDtcPeso, nDtcQtdVol)
   //=====================================================//
   //NOMEAR: RTMSR01.PRW
   //NOMEFU: RTMSR01NFCLI(N
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local aAreaDTC := {}
   Local aAreaDUH := {}
   aAreaDTC  := DTC->(GetArea())
   cNumNotas := ""
   While Eval(bBloco)
      //-- Enderecamento de Notas Fiscais
      DUH->(dbSetOrder(1))
      DUH->(MsSeek(xFilial("DUH")+DTC->(DTC_FILORI+DTC_NUMNFC+DTC_SERNFC+DTC_CLIREM+DTC_LOJREM)))
      aAreaDUH := DUH->(GetArea())
      DUH->( DbEval( { || IIf(Ascan(aEnder, {|x| x == AllTrim(DUH->DUH_LOCALI)+"/" })== 0,AADD(aEnder,AllTrim(DUH_LOCALI)+"/" ),.T.) },, ;
      { || DUH_FILIAL+DUH_FILORI+DUH_NUMNFC+DUH_SERNFC+DUH_CLIREM+DUH_LOJREM == ;
      xFilial("DTC")+DTC->(DTC_FILORI+DTC_NUMNFC+DTC_SERNFC+DTC_CLIREM+DTC_LOJREM) } ) )
      RestArea(aAreaDUH)
      cNumNotas += ALLTRIM(DTC->DTC_NUMNFC)+"/"
      cNumCot   := DTC->DTC_NUMCOT // Numero da cotacao.
      nDtcValor += DTC->DTC_VALOR
      nDtcPeso  += DTC->DTC_PESO
      nDtcQtdVol+= DTC->DTC_QTDVOL
      //Se o rememtente for a Propria CLW pego os dados do motorista e placa
      //Do cabeçalho da nota...
      //Denis Tsuchiya 24/03/2010
      IF DT6->DT6_CLIREM == 'N00018'
         DBSelectArea("SF2")
         DBSetOrder(1)
         Dbseek(xFILIAL("SF2")+DTC->DTC_NUMNFC+DTC->DTC_SERNFC)
         cMotora  := Alltrim(SF2->F2_MOTORIS)
         cPlacaVeic := Alltrim(SF2->F2_VEICUL1) + "  " + Alltrim(SF2->F2_VEICUL2) + " " + Alltrim(SF2->F2_VEICUL2)
      EndIf
      DTC->(dbSkip())
   EndDo
   RestArea(aAreaDTC)
Return Nil
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³RTMSR01Obs³ Autor ³ Robson Alves          ³ Data ³19.11.02  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Obtem as observacoes.                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³RTMSR01Obs(ExpA1)                                           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ ExpA1 = Array para devolver as observacoes.                ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³            ³        ³      ³                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RTMSR01Obs(aObservacoes)
   //=====================================================//
   //NOMEAR: RTMSR01.PRW
   //NOMEFU: RTMSR01OBS(AOB
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cObs     := ""
   Local cObs1    := ""
   Local cObs2    := ""
   Local nI       := 1
   Local cSeekSD2 := ""
   Local nPercDif := 0
   AFill(aObservacoes, Space(40))
   ///* Obtem a observacao fiscal. */
   cObs  := StrTran(MsMM(DT6->DT6_CODOBS,52),Chr(13),"")
   cObs  := StrTran(cObs, Chr(10),"")
   cObs1 := SubStr(cObs,  1, 40)
   cObs2 := SubStr(cObs, 41, 40)
   If !Empty(cObs1)
      aObservacoes[nI] := cObs1
      nI += 1
      If !Empty(cObs2)
         aObservacoes[nI] := cObs2
         nI += 1
      EndIf
      If SF2->(FieldPos("F2_ICMSDIF")) > 0
         SF2->(dbSetOrder(1))
         If SF2->(MsSeek(xFilial("SF2")+DT6->(DT6_DOC+DT6_SERIE+DT6_CLIDEV+DT6_LOJDEV))) .And. SF2->F2_ICMSDIF > 0
            SD2->(dbSetOrder(3))
            SD2->(MsSeek(cSeekSD2 := xFilial("SD2")+DT6->(DT6_DOC+DT6_SERIE+DT6_CLIDEV+DT6_LOJDEV)))
            While SD2->(!Eof()) .And. SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA) == cSeekSD2
               SF4->(dbSetOrder(1))
               If SF4->(MsSeek(xFilial("SF4")+SD2->D2_TES)) .And. SF4->F4_PICMDIF > 0
                  nPercDif := SF4->F4_PICMDIF
                  Exit
               EndIf
               SD2->(dbSkip())
            EndDo
            If nPercDif > 0
               aObservacoes[nI] := "Substituto " + Transform(nPercDif,"@E 999.99") + "%: " + Transform(SF2->F2_ICMSDIF,"@E 999,999.99")
               nI += 1
               aObservacoes[nI] := "Substituido " + Transform((100 - nPercDif),"@E 999.99") + "%: " + Transform(SF2->(F2_VALICM - F2_ICMSDIF),"@E 999,999.99")
               nI += 1
            EndIf
         EndIf
      EndIf
   EndIf
   ///* Obtem a observacao do conhecimento. */
   DUO->(dbSetOrder(1))
   If DUO->(MsSeek(xFilial("DUO") + DTC->DTC_CLIREM + DTC->DTC_LOJREM))
      cObs  := StrTran(MsMM(DUO->DUO_CDOCTR,80),Chr(13),"")
      cObs  := StrTran(cObs, Chr(10),"")
      cObs1 := SubStr(cObs,  1, 40)
      cObs2 := SubStr(cObs, 41, 40)
      If !Empty(cObs1)
         aObservacoes[nI] := cObs1
         nI += 1
         If !Empty(cObs2)
            aObservacoes[nI] := cObs2
            nI += 1
         EndIf
      EndIf
   EndIf
   ///* Obtem a observacao do cliente. */
   cObs  := StrTran(MsMM(DTC->DTC_CODOBS,80),Chr(13),"")
   cObs  := StrTran(cObs, Chr(10),"")
   cObs1 := SubStr(cObs,  1, 40)
   cObs2 := SubStr(cObs, 41, 40)
   If !Empty(cObs1)
      aObservacoes[nI] := cObs1
      nI += 1
      If !Empty(cObs2)
         aObservacoes[nI] := cObs2
         nI += 1
      EndIf
   EndIf
Return Nil
//================================================================
