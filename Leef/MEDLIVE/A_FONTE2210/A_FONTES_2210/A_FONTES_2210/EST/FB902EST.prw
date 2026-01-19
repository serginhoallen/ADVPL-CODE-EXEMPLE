//{IX} ================================================================================
//{IX} 000006 = User Function FB902EST(nTipo, nUItem)
//{IX} ================================================================================
#Include 'Protheus.ch'
// leef - machado - 10/05/2023
User Function FB902EST(nTipo, nUItem, cTES)
   //
   //Função que retorna o Imposto para o calculo da Planilha de Preços
   //*** Tipos d
   //** 1 = ICMS
   //** 2 = PIS
   //** 3 = COFINS
   //** 4 = IPI
   //*/
   Local nRet    := 0
   Local cEstIcm := GetMV("MV_ESTICM")
   Local cDest   := Alltrim(MaFisRet(1 ,"NF_UFDEST" ))
   Local lInscr  := SA1->A1_CONTRIB == "1"  //MaFisRet(1 ,"NF_LINSCR" ) // Indica se o destino não possui inscricao estadual (.F. se possuir, .T. caso contrário)
   default cTES := ""
   If MaFisFound()
      do Case
         case nTipo == 1
            nRet := MaFisRet(nUItem ,"IT_ALIQICM" )
            If nRet <> 0
               // Regra difal Renata diferencial ali.
               If AllTrim(cDest) $(Alltrim(GetMV("MV_DIFALIC"))).and. !lInscr
                  lInscr:=.T.
               EndIf
               If lInscr
                  If AllTrim( SB1->B1_GRTRIB ) == "003" .OR. AllTRim( SB1->B1_GRTRIB ) == "001"
                     If Type( "_cTes" ) == "U"    //variável vem da função FB101TMK
                        _cTes := SF4->F4_CODIGO
                        u_lfconout("_cTes Assumiu : "+_cTes)
                     EndIf
                     If Type( "_cTes" ) == "C" 
                        If !Empty( _cTes )
                           dbSelectArea( "SF4" )
                           SF4->( dbSetOrder( 1 ) )
                           If SF4->( MsSeek( xFilial( "SF4" ) + _cTes ) )
                              If SF4->F4_LFICM $ "I;O;N;Z;B" .AND.;
                                 SF4->F4_SITTRIB $ "30;40;41;50;51;90"
                                 nRet := 0
                              Endif
                           Endif
                        Endif
                     Endif
                     //Posicionamento SF4 (FHELFER 31/03/2021 CHAMADO TI 777)
                  ElseIf AllTrim(SA1->A1_EST) == "RS" .And. AllTrim(SA1->A1_GRPTRIB)$"004,005"
                     //Posicionamento SF4 (FHELFER 31/03/2021 CHAMADO TI 777)
                     if empty(cTES)
                        // machado 21/05/23
                        cTES:=MaTesInt( 2, "01", SA1->A1_COD, SA1->A1_LOJA, "C", SB1->B1_COD )
                     endif
                     DBSelectArea( "SF4" )
                     SF4->( dbSetOrder( 1 ) )
                     SF4->( DBSeek(xFilial( "SF4" ) + cTES ))
                     //--
                     If SF4->(Found()) .And. SF4->F4_CF == "5102 " .And. SF4->F4_FORMULA == "64 "
                        nRet := 12.00000000000
                     EndIf
                  Endif
               Else
                  //Alterado Felipe Helfer a pedido de Renata Trindade
                  If (AllTrim( SA1->A1_EST ) == "SP")
                     If !(SA1->A1_GRPTRIB $ "003;009") .AND. AllTrim(SB1->B1_GRTRIB) $ "001;003;017;082;030;031"
                        DBSelectArea("F2Q")
                        F2Q->(DBSetOrder(1))
                        F2Q->(DBSeek(xFilial("F2Q") + SB1->B1_COD))
                        If AllTrim(SB1->B1_ORIGEM) $ "0;4;5;6;7"
                           If F2Q->(Found()) .And. F2Q->F2Q_TIPANV == "1"
                              nRet := 0.00000000000
                           Else
                              nRet := 6.00000000000
                           EndIf
                        ElseIf AllTrim(SB1->B1_ORIGEM) $ "1;2;3;8"
                           If F2Q->(Found()) .And. F2Q->F2Q_TIPANV == "1"
                              nRet := 8.00000000000
                           Else
                              nRet := 14.00000000000
                           EndIf
                        Else
                           nRet := 6.00000000000
                        Endif
                     ElseIf AllTrim( SB1->B1_GRTRIB ) $ "030;031;072;073;074;075;076;077;078;079;053;056"// .OR. AllTrim( SB1->B1_TPPROD ) == "1"
                        nRet := GetMV("FS_GENSPAL")
                     Else
                        nRet := Val(Subs(cEstIcm ,AT(cDest,cEstIcm)+2,2))
                     Endif
                  ElseIf (AllTrim( SA1->A1_EST ) == "MG")
                     If AllTrim( SB1->B1_GRTRIB ) $ "072;073;074;075;076;077;078;079"// .OR. AllTrim( SB1->B1_TPPROD ) == "1"
                        nRet := 12.00000000000
                     Else
                        nRet := Val(Subs(cEstIcm ,AT(cDest,cEstIcm)+2,2))
                     Endif
                  Elseif AllTrim(SA1->A1_EST) == "RS" .and. AllTrim(SB1->B1_GRTRIB)$"006,007,010,011,074,075,078,079"
                     // machado/renata 06/04/20 - chamado 47653
                     // quando RS, reduz para 7% a aliquota de ICMS
                     If Type( "_cTes" ) <> "C"  // ABERRACAO DO CODIGO ANTIGO....SE TIVER _CTES SERA REDUZIDO MAIS ABAIXO
                        nRet := 7.00000000000   // PELA TES - MACHADO 07/05/20
                     ENDIF
                     //Feito por Felipe Helfer a pedido de Renata Trindade (redução luvas como EPI)
                  ElseIf AllTrim(SA1->A1_EST) == "RS" .AND. AllTrim(SA1->A1_GRPTRIB)$"001,002,003,007" .AND. AllTrim(SB1->B1_POSIPI) == "40151900"
                     nRet := 12.00000000000
                     //
                  Else
                     if AllTrim(cDest) $"RO"
                        nRet := 17.5  //  (machado/renata 04/01/21 - chumbado cfe intrução Eduardo pro Skype)
                     else
                        nRet := Val(Subs(cEstIcm ,AT(cDest,cEstIcm)+2,2))  // pega so a parte inteira.
                     endif
                  Endif
                  If Type( "_cTes" ) == "C" //variável vem da função FB101TMK
                     If !Empty( _cTes )
                        dbSelectArea( "SF4" )
                        SF4->( dbSetOrder( 1 ) )
                        If SF4->( MsSeek( xFilial( "SF4" ) + _cTes ) )
                           If SF4->F4_ICM == "N" .AND.;
                              SF4->F4_LFICM $ "I;O;N;Z;B" .AND.;
                              SF4->F4_SITTRIB $ "30;40;41;50;51;90"
                              nRet := 0
                           Endif
                        Endif
                     Endif
                  Endif
               Endif
            Else
               nRet := MaFisRet(nUItem ,"IT_ALIQICM" )
            Endif
            If SA1->A1_EST  == "RJ"
               If AllTrim( SB1->B1_GRTRIB ) <> "003" .AND. AllTrim( SB1->B1_GRTRIB ) <> "001"
                  nRet := Iif( nRet > 0, nRet + SB1->B1_FECP, nRet )
               Endif
            Endif
            If Type( "_cTes" ) == "C" //variável vem da função FB101TMK
               If !Empty( _cTes )
                  dbSelectArea( "SF4" )
                  SF4->( dbSetOrder( 1 ) )
                  If SF4->( MsSeek( xFilial( "SF4" ) + _cTes ) )
                     If SF4->F4_BASEICM <> 0
                        _cReduz := "(" + cValToChar( nRet ) + "%)"
                        nRet := nRet * SF4->F4_BASEICM / 100
                     Endif
                  Endif
               Endif
            Endif
         case nTipo == 2
            nRet := MaFisRet(nUItem ,"IT_ALIQPS2" )
         case nTipo == 3
            nRet := MaFisRet(nUItem ,"IT_ALIQCF2" )
         case nTipo == 4
            nRet := MaFisRet(nUItem ,"IT_ALIQIPI" )
      endcase
   endif
   //
   cNFCODCLIFOR:=MaFisRet(nUItem ,"NF_CODCLIFOR")
   cNFLOJA     :=MaFisRet(nUItem ,"NF_LOJA")
   cNFUFDEST   :=MaFisRet(nUItem ,"NF_UFDEST")
   cITPRODUTO  :=MaFisRet(nUItem ,"IT_PRODUTO")
   cITTES      :=MaFisRet(nUItem ,"IT_TES")
   //
   /*
   if (ntipo==2 .or. ntipo==3) .and. nRet<=0 .and. (alltrim(SB1->B1_GRTRIB)=='012' .or. alltrim(SB1->B1_GRTRIB)=='058') .and. !FWIsInCallStack( "U_T5A" )
      u_lfconout(REPLICATE("-",80))
      if type("cLogCota")<>"U"
         u_lfconout("cLogCota : "+cLogCota)
      endif
      if type("nLogPreco")<>"U"
         u_lfconout("nLogPreco : "+str(nLogPreco,12,6))L
      endif
      u_lfconout("nUItem : "+str(nUItem))
      u_lfconout("NF_CODCLIFOR="+cNFCODCLIFOR)
      u_lfconout("NF_LOJA     ="+cNFLOJA)
      u_lfconout("NF_UFDEST   ="+cNFUFDEST)
      u_lfconout("IT_PRODUTO  ="+cITPRODUTO)
      u_lfconout("B1_PRODUTO  ="+SB1->B1_COD)
      u_lfconout("IT_TES      ="+cITTES)
      u_lfconout(REPLICATE("-",80))
      if !isblind()
         alert("fb902est Provavel erro de calculo para "+sb1->b1_cod)
      endif
   endif
   */
Return nRet
