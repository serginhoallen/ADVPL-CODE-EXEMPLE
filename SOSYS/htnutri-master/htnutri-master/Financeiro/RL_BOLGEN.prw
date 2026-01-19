//{HT} ================================================================================
//{HT} 000032 = User Function BOLGEN()
//{HT} 000142 = Static FUNCTION FA600Imp(lEnd,wnRel,cString)
//{HT} 000354 = Static Function PrintBol(aBol,nNumVias,li,nNumpas,cBoleto,cMensagem1,cMensagem2,cMensagem3,cSimb,lFirst1,cCarteira,cDataProc)
//{HT} 000473 = Static Function Fin600val()
//{HT} 000501 = Static Function FA600TEST()
//{HT} 000536 = STATIC Function CHECKIMP()
//{HT} 000564 = Static Function MontaEnd(cCampo)
//{HT} 000599 = Static Function FR600Mens(cMensagem1,cMensagem2,cMensagem3)
//{HT} 000653 = Static Function FA600Ok()
//{HT} 000683 = Static Function FR600Erro(  )
//{HT} 000719 = Static Function CHK600Erro( e )
//{HT} 000748 = Static Function RetSitua( cSitua )
//{HT} 000796 = Static Function PrintField( nLi,nlinha,nColuna,uTexto,cPicture )
//{HT} ================================================================================
#include "PROTHEUS.CH"
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³ finr600  ³ Autor ³ Wagner Xavier         ³ Data ³ 05.01.93 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Impress„o de Boleto                                        ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe e ³ finr600(void)                                              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                                                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
User Function BOLGEN()
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: BOLGEN()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   LOCAL Wnrel
   LOCAL cString:="SE1"
   LOCAL cDesc1 := "Este  programa  tem como objetivo imprimir os"
   LOCAL cDesc2 := "Boletos do banco selecionado, conforme layout"
   LOCAL cDesc3 := "previamente configurado."
   Local nMoeda, cTexto
   PRIVATE titulo          := "Impress„o do Boleto em "
   PRIVATE aReturn         := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }  //###
   PRIVATE nomeprog        := "BOLGEN"
   PRIVATE cPerg           := "BOLGEN    "
   PRIVATE aLinha          := { }
   PRIVATE nLastKey   := 0
   PRIVATE cMensagem1      := Space(80)
   PRIVATE cMensagem2      := Space(80)
   PRIVATE cMensagem3      := Space(80)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Vari veis utilizadas para Impress„o do Cabe‡alho e Rodap‚    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   li      := 00
   I       := J := 0
   aPerg :={}
   //..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3         Def01       Def02        Def03          Def04     Def05 Validaçao
   aAdd( aPerg , { "01", "Qual o Banco...?"                , "mv_ch1", "C",  3 , 0 ,"MV_PAR01","G" ,"SA6", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "02", "Titulo ........?"                , "mv_ch2", "C",  9 , 0 ,"MV_PAR02","G" ,"SF2", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "03", "Parcela de.....?"                , "mv_ch3", "C",  2 , 0 ,"MV_PAR03","G" ,"", "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "04", "Parcela Ate....?"                , "mv_ch4", "C",  2 , 0 ,"MV_PAR04","G" ,""   , ""      ,""        ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "05", "Local de Cobranca Alternativo"   , "mv_ch5", "C",  40, 0 ,"MV_PAR05","G" ,""   , "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "06", "Qual Moeda  ....?"               , "mv_ch6", "N",  1 , 0 ,"MV_PAR06","C" ,""   , "Moeda 1"  ,"Moeda 2 "   ,"Moeda 3 "     ,"Moeda 4"    ," ", " " ,""   ,""   })
   aAdd( aPerg , { "07", "Altera Mensagem   .?"            , "mv_ch7", "N",  1 , 0 ,"MV_PAR07","C" ,""   , "Sim"      ,"Nao"        ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "08", "Aceita? .....?"                  , "mv_ch8", "N",  1 , 0 ,"MV_PAR08","C" ,""   , "Sim"      ,"Nao"        ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "09", "Nosso Numero(Sem DV)...?"        , "mv_ch9", "C",  10, 0 ,"MV_PAR09","G" ,""   , "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
   aAdd( aPerg , { "10", "Serie/Prefixo..?"                , "mv_chA", "C",   3, 0 ,"MV_PAR10","G" ,""   , "       "  ,"          " ,"            " ,""           ," ", " " ,""   ,""   })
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
   Pergunte("BOLGEN",.F.)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Variaveis utilizadas para parametros                      ³
   //³ mv_par01         // Qual Banco                            ³
   //³ mv_par02         // Do Bordero                            ³
   //³ mv_par03         // Ate o Bordero                         ³
   //³ mv_par04         // Imprime o local de Pagamento          ³
   //³ mv_par05         // Qual Local De Pagamento               ³
   //³                  // Se Vazio Considera Municipio Cliente  ³
   //³ mv_par06         // Qual Moeda                            ³
   //³ mv_par07         // Altera Mensagem                       ³
   //³ mv_par08         // Aceita?                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Envia controle para a fun‡„o SETPRINT                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   wnrel   := "BOLGEN"
   wnrel   :=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,"M")
   If nLastKey == 27
      Return
   End
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nMoeda := mv_par06
   cTexto := GetMv("MV_MOEDA"+Str(nMoeda,1))
   Titulo += cTexto
   RptStatus({|lEnd| FA600Imp(@lEnd,wnRel,cString)},titulo)
Return
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³ FA600Imp ³ Autor ³ Marcos Patricio       ³ Data ³ 05.06.92 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Impressao de Boleto.                                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe e ³ FA600Imp(lEnd,wnRelm,Cstring)                              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ Parametro 1 - lEnd    - A‡Æo do CodeBlock                  ³±±
//±±³          ³ Parametro 2 - wnRel   - T¡tulo do relat¢rio                ³±±
//±±³          ³ Parametro 3 - cString - Mensagem                           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                                                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
õ
Static FUNCTION FA600Imp(lEnd,wnRel,cString)
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: FA600IMP(LEND,
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   LOCAL lContinua := .T.
   LOCAL aBol      :={}
   LOCAL aRet      :=array(2)
   LOCAL i
   LOCAL j
   LOCAL cMuni
   LOCAL cCgc
   LOCAL nNumVias := 1
   LOCAL nNumpas  := 60
   LOCAL lFirst   := .T.
   LOCAL lFirst1  := .T.
   LOCAL lEqual   := .F.
   LOCAL cSimb    := ""
   LOCAL cInd     := ""
   LOCAL cEnd1    := ""
   LOCAL cEnd2    := ""
   LOCAL cEst     := ""
   LOCAL cBoleto  := CriaVar("SA6->A6_BOLETO")
   LOCAL cCarteira
   LOCAL cDataProc
   LOCAL nTamCGC := 0
   LOCAL nDecs   :=MsDecimais(MV_PAR06)
   li      := 00
   I       := 0
   J   := 0
   dbSelectArea("SA6")
   dbSeek(cFilial+mv_par01)
   DO WHILE !EOF() .AND. ((cFilial+mv_par01)==(SA6->A6_FILIAL+SA6->A6_COD))
      IF ALLTRIM(SA6->A6_MUN)=="CAMAQUA"
         EXIT
      ENDIF
      DBSKIP()
   ENDDO
   IF EOF()
      ALERT("ERRO AO LOCALIZAR BANCO EM CAMAQUA")
      RETURN
   ENDIF
   cMensagem1:= SubStr( A6_MENSAGE,001,80 )
   cMensagem2:= SubStr( A6_MENSAGE,081,80 )
   cMensagem3:= SubStr( A6_MENSAGE,161,80 )
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se banco foi configurado                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   IF Empty( A6_BOLETO )
      Help( " ", 1, "BOLETOCONF" )
      Return
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Permite altera‡„o de mensagem.                               ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   IF  mv_par07 == 1
      FR600MENS(@cMensagem1,@cMensagem2,@cMensagem3 )
   End
   SetPrc(000,000)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Efetua teste do formul rio.                                  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   FA600TEST()
   nQtd := 0
   Set Device To Printer
   dbSelectArea( "SE1" )
   dbSetOrder( 1 )
   //      FILIA+PREFIXO+NUMERO+PARCELA
   dbSeek( cFilial+mv_paR10+ Mv_Par02+ MV_PAR03,.T.)
   SetRegua(RecCount())
   While   !Eof( ) .And. lContinua .and. E1_num == mv_par02 .And. (E1_PARCELA >= mv_par03 .AND. E1_PARCELA <= mv_par04) .And. ;
      E1_FILIAL == cFilial .and. E1_PREFIXO == mv_par10
      IF lEnd
         @PROW()+1,001 PSAY OemToAnsi("CANCELADO PELO OPERADOR")
         Exit
      Endif
      IncRegua()
      IF E1_TIPO $ MVABATIM+"/"+MVPROVIS
         dbSkip()
         Loop
      Endif
      If  lFirst
         dbSelectArea("SA6")
         cBoleto:= A6_BOLETO
         cMensagem1:= SubStr( A6_MENSAGE,001,80 )
         cMensagem2:= SubStr( A6_MENSAGE,081,80 )
         cMensagem3:= SubStr( A6_MENSAGE,161,80 )
         cDataProc := Substr( A6_BOLETO ,088,06 )
         cCarteira := Substr( A6_BOLETO ,094,06 )
         nNumVias  := Val ( SubStr ( A6_BOLETO,76,1 ) )
         nNumpas   := Val ( SubStr ( A6_BOLETO,77,3 ) )
         cSex      := SubStr (A6_BOLETO,87,1 )
         lEqual    := IIF( SubStr( A6_BOLETO,80,1 ) $ " N" , .F. , .T. )
         cInd      := Str( mv_par06,1,0 )
         cSimb     := Getmv( "MV_SIMB"+cInd )
         dbSelectArea( "SE1" )
         lFirst := .F.
      Endif
      dbSelectArea( "SA1" )
      dbSeek( cFilial+SE1->E1_CLIENTE+SE1->E1_LOJA )
      nTamCGC := Len(AllTrim(A1_CGC))
      cCgc  := IIF(nTamCGC == 11,"CPF - ","CGC - ")+ ;
      IIF(nTamCgc == 11 , Transform(A1_CGC,"@R 999.999.999-99"),Transform(A1_CGC,"@R 99.999.999/9999-99"))
      cMuni := Trim ( A1_MUN )
      If EMPTY( A1_ENDCOB )
         cEnd1 := A1_END+" "+A1_BAIRRO
         cEnd2 := A1_MUN+" "+A1_EST+" "+TRANS(A1_CEP,"@R 99999-999")
         cEst  := A1_EST
      Else
         If      "MESMO" $ Upper(Alltrim(A1_ENDCOB))
            cEnd1 := A1_END+" "+A1_BAIRRO
            cEnd2 := A1_MUN+" "+A1_EST+" "+TRANS(A1_CEP,"@R 99999-999")
            cEst  := A1_EST
         Else
            cEnd1 := memoline(a1_endcob,1,35)
            cEnd2 := memoline(a1_endcob,2,35)
            cEst  := ""
         Endif
      Endif
      dbSelectArea("SE1")
      //xMoeda(E1_VALOR-nAbatimento,E1_MOEDA,mv_par06,E1_EMISSAO,nDecs+1),;
      nAbatimento := SomaAbat(SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA,"R", 1,, SE1->E1_CLIENTE)
      AADD ( aBol, { cMuni+" "+cEst,;
      E1_VENCREA, ;
      E1_EMISSAO,;
      E1_PREFIXO+E1_NUM+E1_PARCELA, ;
      E1_TIPO,;
      mv_par08,;
      E1_SALDO,;
      SA1->A1_COD + "  " + SA1->A1_NOME,;
      cEnd1,cEnd2+" - "+cCgc,;
      iif(!Empty(cMensagem1),&cMensagem1,""),;
      iif(!Empty(cMensagem2),&cMensagem2,""),;
      iif(!Empty(cMensagem3),&cMensagem3,""),;
      iif(!Empty(cDataProc),dDataBase,""),;
      iif(!Empty(cCarteira),RetSitua(E1_SITUACA),""), "" } )   // o ultimo parametro (15) conterá nossonumero
      J++
      cNN := Mv_Par09 //nosso numero
      If nQtd > 0
         For nK := 1 To nQtd
            cNN := Soma1(cNN) // NOSSO NUMERO  - C - 10( SEM O DIGITO )
         Next
      EndIf
      nQtd += 1
      // Banco Hsbc - Calculo do Digito Verificador do Nosso Numero
      If Mv_Par01 == "399"
         nCont := 0
         nPeso := 2
         For i := 10 To 1 Step -1
            nCont += (Val(SUBSTR( cNN,i,1))) * nPeso
            nPeso += 1
            If nPeso == 8
               nPeso := 2
            Endif
         Next
         nResto := ( nCont % 11 )
         If nResto <= 1
            cDV    := "0"
         Else
            cDV    := STR(11-nResto,1)
         EndIf
         ///GRAVA O NOSSO NUM NO TITULO POSICIONADO
         RecLock("SE1",.f.)
         SE1->E1_NUMBCO := cNN + cDV
         MsUnLock()
         abol[len(abol)][15]:=se1->e1_numbco
      EndIf
      If lEqual    /* impress„o duas colunas (iguais) */
         Aadd(aBol, aBol[Len(aBol) - If(Len(aBol) = 1, 0, 1)])
         J++
      EndIf
      If J = nNumVias
         PrintBol(aBol,nNumVias,@li,nNumpas,cBoleto,cMensagem1,cMensagem2,cMensagem3,cSimb,lFirst1,cCarteira,cDataProc)
         lFirst  := .F.
         lFirst1 := .F.
         aBol := {}
         J    := 0
      End
      dbSkip( )
   End
   If !Empty( aBol )
      PrintBol(aBol,nNumVias,@li,nNumpas,cBoleto,cMensagem1,cMensagem2,cMensagem3,cSimb,lFirst1,cCarteira,cDataProc)
      lFirst1:= .F.
      aBol := {}
   End
   Set Device To Screen
   If aReturn[5] = 1
      Set Printer TO
      dbCommitAll()
      ourspool(wnrel)
   End
   MS_FLUSH()
Return
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³ PrintBol ³ Autor ³ Wagner Xavier         ³ Data ³ 12.01.93 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Imprime os Boletos de titulos previamente negociados       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                                                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function PrintBol(aBol,nNumVias,li,nNumpas,cBoleto,cMensagem1,cMensagem2,cMensagem3,cSimb,lFirst1,cCarteira,cDataProc)
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: PRINTBOL(ABOL,
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nL1  := Val(IIf(SubStr(cBoleto,01,3) # "   ",SubStr(cBoleto,01,3),"-9"))
   Local nC1  := Val(IIf(SubStr(cBoleto,04,3) # "   ",SubStr(cBoleto,04,3),"-9"))
   Local nL2  := Val(IIf(SubStr(cBoleto,07,3) # "   ",SubStr(cBoleto,07,3),"-9"))
   Local nC2  := Val(IIf(SubStr(cBoleto,10,3) # "   ",SubStr(cBoleto,10,3),"-9"))
   Local nL3  := Val(IIf(SubStr(cBoleto,13,3) # "   ",SubStr(cBoleto,13,3),"-9"))
   Local nC3  := Val(IIf(SubStr(cBoleto,16,3) # "   ",SubStr(cBoleto,16,3),"-9"))
   Local nL4  := Val(IIf(SubStr(cBoleto,19,3) # "   ",SubStr(cBoleto,19,3),"-9"))
   Local nC4  := Val(IIf(SubStr(cBoleto,22,3) # "   ",SubStr(cBoleto,22,3),"-9"))
   Local nL5  := Val(IIf(SubStr(cBoleto,25,3) # "   ",SubStr(cBoleto,25,3),"-9"))
   Local nC5  := Val(IIf(SubStr(cBoleto,28,3) # "   ",SubStr(cBoleto,28,3),"-9"))
   Local nL6  := Val(IIf(SubStr(cBoleto,31,3) # "   ",SubStr(cBoleto,31,3),"-9"))
   Local nC6  := Val(IIf(SubStr(cBoleto,34,3) # "   ",SubStr(cBoleto,34,3),"-9"))
   Local nL7  := Val(IIf(SubStr(cBoleto,37,3) # "   ",SubStr(cBoleto,37,3),"-9"))
   Local nC7  := Val(IIf(SubStr(cBoleto,40,3) # "   ",SubStr(cBoleto,40,3),"-9"))
   Local nL8  := Val(IIf(SubStr(cBoleto,43,3) # "   ",SubStr(cBoleto,43,3),"-9"))
   Local nC8  := Val(IIf(SubStr(cBoleto,46,3) # "   ",SubStr(cBoleto,46,3),"-9"))
   Local nL9  := Val(IIf(SubStr(cBoleto,49,3) # "   ",SubStr(cBoleto,49,3),"-9"))
   Local nC9  := Val(IIf(SubStr(cBoleto,52,3) # "   ",SubStr(cBoleto,52,3),"-9"))
   Local nL10 := Val(IIf(SubStr(cBoleto,55,3) # "   ",SubStr(cBoleto,55,3),"-9"))
   Local nC10 := Val(IIf(SubStr(cBoleto,58,3) # "   ",SubStr(cBoleto,58,3),"-9"))
   Local nL11 := Val(IIf(SubStr(cBoleto,61,3) # "   ",SubStr(cBoleto,61,3),"-9"))
   Local nC11 := Val(IIf(SubStr(cBoleto,64,3) # "   ",SubStr(cBoleto,64,3),"-9"))
   Local nL12 := Val(IIf(SubStr(cBoleto,67,3) # "   ",SubStr(cBoleto,67,3),"-9"))
   Local nC12 := Val(IIf(SubStr(cBoleto,70,3) # "   ",SubStr(cBoleto,70,3),"-9"))
   Local nL13 := Val(IIf(SubStr(cBoleto,81,3) # "   ",SubStr(cBoleto,81,3),"-9"))
   Local nC13 := Val(IIf(SubStr(cBoleto,84,3) # "   ",SubStr(cBoleto,84,3),"-9"))
   Local nSal := Val(IIf(SubStr(cBoleto,73,3) # "   ",SubStr(cBoleto,73,3),"-9"))
   Local cSex := Subs(cBoleto,87,1)
   Local nL14 := Val(IIf(SubStr(cBoleto,88,3) # "   ",SubStr(cBoleto,88,3),"-9"))
   Local nC14 := Val(IIf(SubStr(cBoleto,91,3) # "   ",SubStr(cBoleto,91,3),"-9"))
   Local nL15 := Val(IIf(SubStr(cBoleto,94,3) # "   ",SubStr(cBoleto,94,3),"-9"))
   Local nC15 := Val(IIf(SubStr(cBoleto,97,3) # "   ",SubStr(cBoleto,97,3),"-9"))
   Local aArea := getarea()
   __LogPages()
   If  lFirst1
      @ PROW(), PCOL() PSAY Chr(27)+Chr(64)
      @ PROW(), 001 PSay CHR(27) + CHR(33)+chr(4) ///COMPRIMIDO
      @ PROW(), 004 PSay CHR(27) + CHR(48) /// 1 / 8
   Else
      If nSal > 0
         li := Prow() + nSal
      Endif
   End
   If Empty(mv_par05)
      PrintField(li,nL1,nC1,sa1->A1_ENDCOB)  // Local de Pagamento
   Else
      PrintField(li,nL1,nC1,mv_par05)
   End
   lApresentacao := .F.
   DbSelectArea("SF2")
   DbSetOrder(1)
   If DbSeek(xFilial("SF2")+substr(aBol[1,4],4,9)+substr(aBol[1,4],1,3))
      If SF2->F2_COND == "044"
         lApresentacao := .T.
      Endif
   Endif
   If lApresentacao
      PrintField( li,nL2 , nC2,  "APRESENTACAO" )      // Data Vencimento
   Else
      PrintField( li,nL2 , nC2,  aBol[1,2] )      // Data Vencimento
   Endif
   PrintField( li,nL3 , nC3,  aBol[1,3] )      // Data Emiss„o (Documento)
   PrintField( li,nL4 , nC4,  aBol[1,4] )      // No. do Documento
   PrintField( li,nL5 , nC5,  aBol[1,5] )      // Esp‚cie Documento (Tipo)
   PrintField( li,nL6 , nC6,  aBol[1,6] )      // Aceite
   If !Empty(cDataProc)
      PrintField( li,nL14, nC14, aBol[1,14] )     // Data Processamento
   EndIf
   If !Empty(cCarteira)
      PrintField( li,nL15, nC15, aBol[1,15] )     // Carteira
   EndIf
   PrintField( li,nL13, nC13, cSimb )          // Esp‚cie Numer rio
   If  mv_par06 == 1
      PrintField( li,nL7 , nC7, aBol[1,7] , Tm(aBol[1,7],16) ) // Valor Moeda Nacional
   Else
      PrintField( li,nL8 , nC8, aBol[1,7] , Tm(aBol[1,7],16) ) // Valor Outra Moeda
   End
   If !Empty ( cMensagem1 )
      PrintField( li,nL12 , nC12, subs(aBol[01,11],1,48) )
   End
   If !Empty ( cMensagem2 )
      PrintField( li,nL12+1, nC12, SubStr(aBol[01,12],1,48) )
   End
   If !Empty ( cMensagem3 )
      PrintField( li,nL12+2, nC12, SubStr(aBol[01,13],1,48) )
   End
   PrintField( li,nL12+3, nC12, SubStr(aBol[01,15],1,48) )
   PrintField( li,nL9 , nC9,  aBol[1,8] )          // Codigo e Nome do Sacado
   PrintField( li,nL10, nC10, aBol[1,9] )          // Endereco 1a. linha
   PrintField( li,nL11, nC11, lTrim(aBol[1,10]) )  // Endereco 2a. linha
   If nL11 > 0 .and. nSal > 0
      li+=(nL11+nSal)
   Endif
   restarea(aArea)
Return .t.
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³ FIN600val³ Autor ³ Wagner Xavier         ³ Data ³ 12.01.93 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³                                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                                                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function Fin600val()
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: FIN600VAL()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   LOCAL lRet
   lRet :=IIF(mv_sn$"sSnN",.T.,.F.)
Return lRet
///*
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³ FA600Test³ Autor ³ Wagner Xavier         ³ Data ³ 05/04/93 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Teste da emiss„o do Boleto                                 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe e ³ FA600test                                                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                                                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function FA600TEST()
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: FA600TEST()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOpca:=0
   Local aSays:={}, aButtons:={},cCadastro := ""
   AADD(aSays,OemToAnsi( "Antes de iniciar a impressao, verifique se o formulario continuo esta ajustado."))
   AADD(aSays,OemToAnsi( "O teste sera impresso na coluna de local de pagamento."))
   AADD(aSays,OemToAnsi( "Clique no botao impressora para teste de posicionamento."))
   AADD(aSays,OemToAnsi( "Formulario posicionado corretamente ?"))
   AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End()}} )
   AADD(aButtons, { 6,.T.,{|o| nOpca:= 0,CHECKIMP() }} )
FormBatch( cCadastro, aSays, aButtons )
return
///*
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³ CHECKIMP ³ Autor ³ Marcos Patrico        ³ Data ³ 20/12/95 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Imprime um caracter no Boleto                              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe e ³ CHECKIMP                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                                                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
STATIC Function CHECKIMP()
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: CHECKIMP()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Set Device to Printer
   @ PROW(),PCOL() PSAY "*"
   Set Device To Screen
Return .T.
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³ MontaEnd ³ Autor ³ Wagner Xavier         ³ Data ³ 23.06.93 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Monta as duas Strings Contendo o endereco do Cliente       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                                                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function MontaEnd(cCampo)
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: MONTAEND(CCAMP
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   LOCAL aRet := Array ( 2 )
   LOCAL nPos := 0
   nPos    := AT("#",cCampo)
   If nPos == 0
      aRet[1] := Alltrim(cCampo)
      aRet[2] := ""
   Else
      aRet[1] := SubStr( cCampo,1,nPos-1 )
      aRet[2] := SubStr( cCampo,nPos+1,Len( cCampo )-nPos )
   End
Return aRet
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³Fr600Mens ³ Autor ³ Wagner Xavier         ³ Data ³ 22.12.93 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³Permite alterar mensagem do Boleto                          ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³FINR600                                                     ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function FR600Mens(cMensagem1,cMensagem2,cMensagem3)
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: FR600MENS(CMEN
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   LOCAL nOpca  :=0
   LOCAL oDlg
   DEFINE MSDIALOG oDlg FROM 173,9 TO 344,453 TITLE OemToAnsi("Faturas a Receber-FR600MENS") PIXEL  //"Faturas a Receber"
   @ 008, 007 SAY  A6_COD + "  " + SubStr( A6_NOME, 1,20 )  SIZE 120, 11 OF oDlg PIXEL
   @ 020, 007 TO 075, 175 LABEL OemToAnsi("Mensagens") OF oDlg PIXEL  //"Mensagens"
   @ 032, 014 SAY   OemToAnsi("Linha 1") OF oDlg PIXEL  //"Linha 1"
   @ 047, 014 SAY   OemToAnsi("Linha 2") OF oDlg PIXEL  //"Linha 2"
   @ 062, 014 SAY   OemToAnsi("Linha 3") OF oDlg PIXEL  //"Linha 3"
   @ 030, 040 MSGET cMensagem1  Valid FR600ERRO() SIZE 120, 11 OF oDlg PIXEL
   @ 045, 040 MSGET cMensagem2  Valid FR600ERRO() SIZE 120, 11 OF oDlg PIXEL
   @ 060, 040 MSGET cMensagem3  Valid FR600ERRO() SIZE 120, 11 OF oDlg PIXEL
   DEFINE SBUTTON FROM 07, 187 TYPE 1 ACTION (nOpca:=1,IF(FA600Ok(),oDlg:End(),nOpca:=0)) ENABLE OF oDlg
   DEFINE SBUTTON FROM 19, 187 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
   ACTIVATE MSDIALOG oDlg
   IF nOpca = 1
      Reclock( "SA6" )
      SA6->A6_MENSAGE := cMensagem1+cMensagem2+cMensagem3
      MsUnlock( )
   ENDIF
   ///*
   //IF aReturn[5] == 1
   //IF AT(".",aReturn[6]) != 0
   //cPorta := __RELDIR+SubStr(aReturn[6],1,AT(".",aReturn[6]))+"##R"
   //Else
   //cPorta := __RELDIR+TRIM(aReturn[6])+".##R"
   //End
   //cRelato := cPorta
   //Set Printer To ( cPorta )
   //End
   //*/
Return
///*
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³FA600OK   ³ Autor ³ Marcos Patricio       ³ Data ³ 20/12/95 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³Confirma mensagens.                                         ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³FINR600                                                     ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function FA600Ok()
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: FA600OK()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local lRet := .F.
   If SA6->A6_MENSAGE != cMensagem1+cMensagem2+cMensagem3
      lRet := MsgYesNo("Existem outras mensagens configuradas para o boleto, confirma substituição ?", "Bordero Gen‚rico ?")
   Else
      lRet := MsgYesNo(OemToAnsi("Quanto a grava‡„o ?"),"Bordero Gen‚rico ?")
   Endif
Return lRet
///*
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³fr600Erro ³ Autor ³ Wagner Xavier         ³ Data ³ 22/12/93 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³Verifica se mensagem est  Ok.                               ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³FINR600                                                     ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function FR600Erro(  )
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: FR600ERRO(  )
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   LOCAL xResult
   LOCAL cForm :=&(ReadVar())
   LOCAL bBlock:=ErrorBlock()
   LOCAL bErro := ErrorBlock( { |e| Chk600Erro( e ) } )
   PRIVATE lRet:=.T.
   IF Empty( cForm )
      Return .T.
   Endif
   BEGIN SEQUENCE
      xResult := &cForm
   END SEQUENCE
   ErrorBlock(bBlock)
Return lRet
///*
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³Chk600Erro³ Autor ³ Wagner Xavier         ³ Data ³ 22/12/93 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³Analisa mensagem                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³FINR600                                                     ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function CHK600Erro( e )
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: CHK600ERRO( E
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   IF e:gencode > 0
      HELP(" ",1,"ERR_MSG",,e:Description,1,1)
      lRet:=.F.
   End
   Break
return
///*
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³RetSitua  ³ Autor ³ Pilar Sanchez         ³ Data ³ 02/08/94 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³Retorna a Situa‡„o do Titulo                                ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³FINR600                                                     ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function RetSitua( cSitua )
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: RETSITUA( CSIT
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cRetorna
   //Local lRetSitua:=ExistBlock("RETSITU")
   Do Case
      Case cSitua $ " 0"
         cRetorna := "CART"
      Case cSitua == "1"
         cRetorna := "SIMPL"
      Case cSitua == "2"
         cRetorna := "DESC"
      Case cSitua == "3"
         cRetorna := "CAUC"
      Case cSitua == "4"
         cRetorna := "VINC"
      Case cSitua == "5"
         cRetorna := "ADVO"
      Case cSitua == "6"
         cRetorna := "JUDI"
         OtherWise
         cRetorna := ""
   EndCase
   //If lRetSitua
   // cRetorna := ExecBlock("RETSITU",.f.,.f.)
   //Endif
Return cRetorna
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³ PrintField³ Autor ³ Vin¡cius Barreira    ³ Data ³ 11.08.95 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Imprime os campos dos boletos sob crit‚rios.               ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                                                   ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function PrintField( nLi,nlinha,nColuna,uTexto,cPicture )
   //=====================================================//
   //NOMEAR: BOLGEN.PRW
   //NOMEFU: PRINTFIELD( NL
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Caso a linha ou a coluna n„o tenha sido definido, n„o se imprime   ³
   //³ o campo em quest„o.                                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nLinha < 0 .Or. nColuna < 0
      Return Nil
   Endif
   If ValType(cPicture) == "C"
      @ nLi+nLinha,nColuna PSAY uTexto Picture cPicture
   Else
      @ nLi+nLinha,nColuna PSAY uTexto
   Endif
Return Nil
