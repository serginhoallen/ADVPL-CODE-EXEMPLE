//{IX} ================================================================================
//{IX} 000021 = User Function M410PVNF()
//{IX} 000110 = Static function fTracker()
//{IX} 000126 = user function xMAC410(pMan) // desdobra itens de pedido em lotes obedecendo validade minima
//{IX} 000217 = USER FUNCTION xMAC410A
//{IX} ================================================================================
#Include 'Protheus.ch'
///*/{Protheus.doc} M410PVNF
//Ponto de entrada para validação.
//Executado antes da rotina de geração de NF's (MA410PVNFS())
//
//Utilizado para validar as quantidades dos itens de pedidos de venda antes de executar o preparadoc.
//@author Everson da Costa Almeida
//@since 23/02/2017
//@version 1.0
//@return lRet, lógico identificando que o processo deverá ou não dar sequencia
//@obs
//[Everson 13/03/2017] Adicionado condição de que somente para Pedidos gerados por CallCenter é que sofrerão a validação. **Empty( SC5->C5_MDCONTR )
///*/
// MACHADO 27/05/21
User Function M410PVNF()
   Local aArea := GetArea()
   Local nSaldo := 0
   Local lRet := .T.
   local filsf4  :=xfilial("SF4")
   local filsa1  :=xfilial("SA1")
   local filsc5  :=xfilial("SC5")
   local filcn9  :=xfilial("CN9")
   local filsc6  :=xfilial("SC6")
   local filsb2  :=xfilial("SB2")
   Local aAreaC5 := SC5->(GetArea())
   Local aAreaC6 := SC6->(GetArea())
   Local cCliente:= sc5->c5_cliente
   local cLoja   := sc5->c5_lojacli
   Local nDiasVld:= 0
   Local aSaldo
   Local cQuery
   Local nposprd:=0
   local aprdlst:={}
   SB2->( dbSetOrder( 1 ) )
   SB1->( dbSetOrder( 1 ) )
   SC6->( dbSetOrder( 1 ) )
   SF4->( dbSetOrder( 1 ) )
   If Empty( SC5->C5_MDCONTR ) //não oriundo de contratos
      If SC6->( MsSeek( xFilial( "SC6" ) + SC5->C5_NUM ) )
         //While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + SC5->C5_NUM
         //   If SF4->( MsSeek( xFilial( "SF4" ) + SC6->C6_TES ) )
         //      If AllTrim( SF4->F4_ESTOQUE ) == "S"
         //         SB2->( MsSeek( xFilial( "SB2" ) + SC6->( C6_PRODUTO + C6_LOCAL ) ) )
         //         nSaldo := SaldoSB2()
         //         If nSaldo < SC6->C6_QTDVEN .and. empty(SC6->C6_RESERVA)
         //            lRet := .F.
         //            MsgInfo( "Atenção! O item: " + SC6->C6_ITEM + " não tem saldo( " + cValToChar( nSaldo ) + " ) suficiente. Revise o Pedido para ajustar as quantidades." , "Atenção!")
         //            Exit
         //         Endif
         //      Endif
         //   Endif
         //   SC6->( dbSkip() )
         //End
         //
         While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == filsc6 + SC5->C5_NUM
            If SF4->( MsSeek( filsf4 + SC6->C6_TES ) )
               If AllTrim( SF4->F4_ESTOQUE ) == "S"
                  nposprd:=ascan(aprdlst, {|x| x[1]==sc6->c6_produto})
                  if nposprd==0
                     aadd(aprdlst , {sc6->c6_produto, SC6->C6_QTDVEN, SC6->C6_RESERVA, sc6->c6_local})
                  else
                     aprdlst[nposprd][2] :=aprdlst[nposprd][2]+SC6->C6_QTDVEN
                  endif
               Endif
            Endif
            SC6->( dbSkip() )
         End
         for nposprd:=1 to len(aprdlst)
            SB2->( MsSeek( filsb2 + aprdlst[nposprd][1]+aprdlst[nposprd][4] ) )
            nSaldo := SaldoSB2()
            //nsaldo:=max(SaldoSB2()-u_QRYSAIDA(aprdlst[nposprd][1]),0)  // a qtd em SAIDA já faz parte de B2_RESERVA (27/01/20 machado)
            If nSaldo < aprdlst[nposprd][2] .and. empty(aprdlst[nposprd][3])
               //lRet := .F.
               MsgInfo( "Atenção! O produto: " + aprdlst[nposprd][1] + " não tem saldo( " + cValToChar( nSaldo ) + " ) suficiente. Revise o Pedido para ajustar as quantidades." , "Atenção!")
               //Exit
            Endif
         next
         //
      Endif
   Endif
   //
   if lret
      //
      //U_MAC410()  // DESDOBRA ITENS
      //
      fTracker()
   Endif
   ///* COMENTADO POR: Carlos Galimberti - 04/04/22
   //
   //If filsc5='0101'
   //FwMsgRun(,{|| u_UpdSPKSC9(.F.,SC5->C5_NUM) },"Integração SPARK","Obtendo Lotes/Seriais do WMS")
   //EndIf
   //*/
   if SuperGetMV("MV_SPARK",.F.)
      u_pe_M410PVNF()
   endif
   RestArea(aAreaC6)
   RestArea(aAreaC5)
   RestArea( aArea )
Return lRet
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao fTracker()                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static function fTracker()
   Local aDados := {}
   if GetMV("FB_ATTRACK") == "S"
      //Se for inclusao
      SC6->( dbSetOrder( 1 ) )
      SC6->( MsSeek( xFilial( "SC6" ) + SC5->C5_NUM ) )
      While !SC6->( EOF() ) .AND. SC6->( C6_FILIAL + C6_NUM ) == xFilial( "SC6" ) + SC5->C5_NUM
         aadd(aDados,{SC5->C5_NUM, SC6->C6_ITEM, SC6->C6_PRODUTO,  SC5->C5_CONTRA,  SC5->C5_MDCONTRA, "", "","", SC6->C6_QTDVEN, "Prepara Doc. de Saída do Pedido", CUSERNAME, dDatabase, time() })
         SC6->(Dbskip())
      enddo
      if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
         u_FB212FAT(aDados)
      endif
   endif
Return
//**********************************************
user function xMAC410(pMan) // desdobra itens de pedido em lotes obedecendo validade minima
   // chamado no PE M410PVNF - Machado 26/12/19
   Private Filsf4  := xfilial("SF4")
   Private Filsa1  := xfilial("SA1")
   Private Filsc5  := xfilial("SC5")
   Private Filcn9  := xfilial("CN9")
   Private Filsc6  := xfilial("SC6")
   Private Filsb1  := xfilial("SB1")
   Private lRet    := .T.
   Private aArea   := GetArea()
   Private aAreaC5 := SC5->(GetArea())
   Private aAreaC6 := SC6->(GetArea())
   Private cCliente:= sc5->c5_cliente
   Private cLoja   := sc5->c5_lojacli
   Private nDiasVld:= 0
   Private aCabec  := {}
   Private aItens  := {}
   Private aLinha  := {}
   Private cItem   := ""
   Private aSaldo
   Private cQuery
   Private cTes
   Private ultitem:=""
   Private lMsErroAuto    := .F.
   Private lAutoErrNoFile := .F.
   Default pMan           :=.f.  // Operação manual
   // ===================================
   //dbselectarea("SC5")
   //dbsetorder(1)
   //dbseek(filsc5+"258383")          //  dados para teste.
   //cCliente:= sc5->c5_cliente
   //cLoja   := sc5->c5_lojacli
   //alert(sc5->c5_num)
   // ===================================
   dbselectarea("SA1")
   dbSetOrder( 1 )
   dbSeek(filsa1 + cCliente + cLoja )
   nDiasVld := SA1->A1_MDIAVLT
   //
   if nDiasVld<=0
      RestArea(aAreaC6)
      RestArea(aAreaC5)
      RestArea(aArea)
      return lRet
   endif
   //
   dbselectarea("SC5")
   dbsetorder(1)
   //
   aadd(aCabec, {"C5_NUM"    , sc5->c5_num    , Nil})
   aadd(aCabec, {"C5_TIPO"   , sc5->c5_tipo   , Nil})
   aadd(aCabec, {"C5_CLIENTE", sc5->c5_cliente, Nil})
   aadd(aCabec, {"C5_LOJACLI", sc5->c5_lojacli, Nil})
   aadd(aCabec, {"C5_LOJAENT", sc5->c5_lojaent, Nil})
   aadd(aCabec, {"C5_CONDPAG", sc5->c5_condpag, Nil})
   //
   // armazena itens originais do pedido.
   ac6itens:={}
   dbselectarea("SC6")
   dbsetorder(1)
   dbseek(filsc6+sc5->c5_num)
   do while !eof() .and. (filsc6+sc5->c5_num)==(sc6->c6_filial+sc6->c6_num)
      If !empty(SC6->C6_LOTECTL) .or. !empty(sc6->c6_bloquei) // os que já tem lote designado, bloqueados ou não movimentam estoque são ignorados
         dbselectarea("SC6")
         dbskip()
         loop
      endif
      dbselectarea("SF4")
      dbSetOrder( 1 )
      dbSeek( filsf4 + SC6->C6_TES )
      //TES que movimenta estoque
      If SF4->F4_ESTOQUE <> "S"
         dbselectarea("SC6")
         dbskip()
         loop
      endif   //           1                2              3               4             5            6           7           8
      aadd(ac6itens, {SC6->C6_ITEM, SC6->C6_PRODUTO,SC6->C6_QTDVEN,SC6->C6_PRCVEN,SC6->C6_VALOR,SC6->C6_TES, SC6->(RECNO()), .F.})
      dbselectarea("SC6")
      dbskip()
   enddo
   //
   if len(ac6itens)==0
      RestArea(aAreaC6)
      RestArea(aAreaC5)
      RestArea(aArea)
      return .t.   // nada pra fazer
   endif
   ltupd:={}
   Processa( {|| U_MAC410A() }, "Aguarde...", "Selecionando lotes...",.F.)
   //
return lRet
USER FUNCTION xMAC410A
   local ni
   local nc6
   ProcRegua(len(ac6itens)*3)
   for nc6:=1 to len(ac6itens)
      dbselectarea("SC6")
      dbsetorder(1) // FILIAL+NUM+ITEM+PRODUTOP
      dbseek(filsc6+sc5->c5_num+ac6Itens[nc6][1]+ac6Itens[nc6][2])
      cCodPro  := SC6->C6_PRODUTO
      cLocal   := SC6->C6_LOCAL
      nQtd     := SC6->c6_QTDVEN
      nQtd2UM  := sc6->c6_UNSVEN
      cLoteCtl := nil
      cNumLote := nil
      cLocaliza:= nil
      cNumSer  := nil
      aTravas  := nil
      lBaixaEmp:= nil
      cLocalAte:= nil
      lConsVenc:= Iif( !Empty( SC6->C6_LOTECTL + SC6->C6_NUMLOTE ), .T., ( SuperGetMv( "MV_LOTVENC" ) == "S" ) )
      aLotesFil:= nil
      lEmpPrevisto:= nil
      dDataRef    := dDataBase
      lInfoWms    := nil
      cOP         := nil
      lSaldo      := nil
      nPercPrM    := nil
      lAtuSB2     := nil
      //verifico o saldo por lote do Produto no qual estou posicionado na sc6
      //verificar ponto de entrada MTSLDLOT
      aSaldo := SldPorLote( cCodPro, cLocal, nQtd, nQtd2UM, cLoteCtl, cNumLote, cLocaliza, cNumSer, aTravas, lBaixaEmp, cLocalAte, lConsVenc, aLotesFil, lEmpPrevisto, dDataRef, lInfoWms, cOP, lSaldo, nPercPrM, lAtuSB2 )
      incproc()
      //aSaldo
      //[01] Lote de Controle
      //[02] Sub-Lote
      //[03] Localizacao
      //[04] Numero de Serie
      //[05] Quantidade
      //[06] Quantidade 2aUM
      //[07] Data de Validade
      //[08] Registro do SB2
      //[09] Registro do SBF
      //[10] Array com Registros do SB8 e qtd
      //[11] Local
      //[12] Potencia
      //[13] Prioridade do endereco (BF_PRIOR)
      //não havendo saldos por lote
      If Len( aSaldo ) == 0
         Alert("Saldo disponível em estoque não atende exigência mínima do cliente (" + cValtoChar( nDiasVld ) + " dias)")
         RestArea(aAreaC6)
         RestArea(aAreaC5)
         RestArea(aArea)
         lRet:=.F.
         return .F.
      endif
      // verifica e restaura validade no cliente
      if sa1->a1_MDIAVLT<0
         reclock("SA1",.F.)
         sa1->a1_MDIAVLT:=sa1->a1_MDIAVLT*-1
         msunlock()
         nDiasVld := SA1->A1_MDIAVLT
      endif
      //
      nasaldo:=0
      aeval(aSaldo,{|x| nasaldo:=nasaldo+x[5]})
      if Len( aSaldo ) == 0 .or. nasaldo<nqtd
         Alert("Não existem lotes suficientes que atendam o cliente para o item "+sc6->c6_produto)
         RestArea(aAreaC6)
         RestArea(aAreaC5)
         RestArea(aArea)
         lRet:=.F.
         return .F.
      elseIf Len( aSaldo ) == 1
         //não é necessário rateio do item da SC6 por lote
         dbselectarea("SC6")
         RecLock( "SC6", .F. )
         SC6->C6_LOTECTL := aSaldo[1][1]
         SC6->C6_REGWMS  := '1'
         SC6->C6_NUMOSFA :=  "M410PVNFSPK"
         MsUnlock()
         incproc()
      Else
         // necessário rateio de lotes, ajusto a quantidade e valor do item atual
         // U_LFMOSTRA(ASALDO)
         ac6Itens[nc6][3]:=aSaldo[1][5]
         ac6Itens[nc6][5]:=round(ac6Itens[nc6][3]*ac6Itens[nc6][4],2)
         aadd(aLinha,{"LINPOS","C6_ITEM",ac6Itens[nc6][1]})
         aadd(aLinha,{"C6_ITEM"   , ac6Itens[nc6][1], Nil})
         aadd(aLinha,{"C6_PRODUTO", ac6Itens[nc6][2], Nil})
         aadd(aLinha,{"C6_QTDVEN" , ac6Itens[nc6][3], Nil})
         aadd(aLinha,{"C6_PRCVEN" , ac6Itens[nc6][4], Nil})
         aadd(aLinha,{"C6_VALOR"  , ac6Itens[nc6][5], Nil})
         aadd(aLinha,{"C6_TES"    , ac6Itens[nc6][6], Nil})
         aadd(aLinha,{"AUTDELETA","N",Nil})
         //aadd(aLinha,{"C6_LOTECTL", aSaldo[1][1]    , Nil})
         //aadd(aLinha,{"C6_REGWMS" , "1"             , Nil})  // no 17 se eu atribuir REGWMS o sistema tranca.
         aadd(aItens, aLinha)
         aadd(ltupd, {sc6->c6_produto, aSaldo[1][5], aSaldo[1][1] })
         aLinha:={}
         // crio array com novos itens
         cItem := ""
         For nI := 2 To Len( aSaldo )
            aadd(aLinha,{"C6_ITEM"   , citem                       , Nil})
            aadd(aLinha,{"C6_PRODUTO", sc6->c6_produto             , Nil})
            aadd(aLinha,{"C6_QTDVEN" , aSaldo[nI][5]               , Nil})
            aadd(aLinha,{"C6_PRCVEN" , sc6->c6_prcven              , Nil})
            aadd(aLinha,{"C6_VALOR"  , round(aSaldo[nI][5]*sc6->c6_prcven,2), Nil})
            aadd(aLinha,{"C6_TES"    , sc6->c6_tes                 , Nil})
            //aadd(aLinha,{"C6_LOTECTL", aSaldo[nI][1]             , Nil})
            //aadd(aLinha,{"C6_REGWMS" , "1"                       , Nil}) // no 17 se eu atribuir REGWMS o sistema tranca.
            aadd(aItens, aLinha)
            aadd(ltupd, {sc6->c6_produto, aSaldo[nI][5], aSaldo[nI][1] })
            aLinha:={}
         Next nI
      endif
      ultitem:=if(ac6Itens[nc6][1]>ultitem,ac6Itens[nc6][1],ultitem )  // guarda o ultimo item
      incproc()
   next
   //
   if len(aItens)>0  // tem novos itens para incluir
      // -------------------------
      // "desliga" o simfrete até que a operação esteja completa - ver AfterLogin() - 11/10/19
      exesmfrt:= .F.
      // -------------------------
      //****************************************************************
      //* Inclusao dos novos itens
      // ajusta a sequencia dos itens novos
      c6item:=Soma1( ultitem )
      for ni:=1 to len(aitens)
         if aitens[ni][1][1]=="C6_ITEM"
            if empty(aitens[ni][1][2])
               aitens[ni][1][2]:=c6item
               c6item:=Soma1( c6item )
            endif
         endif
      next
      lMsErroAuto := .F.
      //memowrite("c:\temp\acabec.txt",varinfo("VAR", aCabec, 0,.f.,.f.))
      //memowrite("c:\temp\aItens.txt",varinfo("VAR", aItens, 0,.f.,.f.))
      IncProc()
      MSExecAuto({|a, b, c, d| MATA410(a, b, c, d)}, aCabec, aItens, 4, .F.)  // 3= inlucaso 4=alteracao incluindo novos itens
      If lMsErroAuto
         alert("Erro na alteração!")
         MostraErro()
      else
         dbselectarea("SC6")
         dbsetorder(1)
         dbseek(filsc6+sc5->c5_num)
         do while !eof() .and. (filsc6+sc5->c5_num)==(sc6->c6_filial+sc6->c6_num)
            ni:=ascan(ltupd, {|x| x[1]==sc6->c6_produto .and. x[2]==sc6->c6_qtdven})
            if ni>0
               reclock("SC6", .F.)
               sc6->c6_regwms :="1"   // ...entao ajusto via reclock
               sc6->c6_lotectl:=ltupd[ni][3]
               msunlock()
               IncProc()
            endif
            dbskip()
         enddo
         dbseek(filsc6+sc5->c5_num)
      endif
      //*********************************************
      // libera regras de novo
      MaAvalSC5("SC5",9)
      IncProc()
      //*********************************************
      // -------------------------
      // "religa" o simfrete - ver AfterLogin() - 11/10/19
      exesmfrt:= .T.
      // -------------------------
   endif
   RestArea(aAreaC6)
   RestArea(aAreaC5)
   RestArea(aArea)
   IncProc()
return lRet
//*********************************************************************
