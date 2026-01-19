//{HT} ================================================================================
//{HT} 000019 = User Function MATR110(cAlias,nReg,nOpcx)
//{HT} 000123 = Static Function C110AE(lEnd,WnRel,cString,nReg)
//{HT} 000378 = Static Function ImpProd()
//{HT} 000477 = Static Function ImpCampos()
//{HT} 000525 = Static Function FinalPed(nDescProd)
//{HT} 000902 = Static Function FinalAE(nDescProd)
//{HT} 001196 = Static Function ImpRodape()
//{HT} 001224 = Static Function ImpCabec(ncw)
//{HT} 001325 = Static Function R110Center(cLiberador)
//{HT} 001340 = Static Function AjustaSX1()
//{HT} 001367 = STATIC Function ChkPergUs(cUserId,cGrupo,cSeq)
//{HT} 001397 = Static Function C110PC(lEnd,WnRel,cString,nReg)
//{HT} 001645 = static function piccgc(sCgc)
//{HT} 001655 = static function continua
//{HT} 001697 = static function C110PCT
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
User Function MATR110(cAlias,nReg,nOpcx)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: MATR110(CALIAS,N
   //INICIO: 00/00/00
   //APL001: Impressao do pedido de compras
   //TABELA: SC7
   //CHM001: Menu dos pedidos de compras.
   //DEP001: C110PC(); C110AE()
   //PAR001:
   //ALT001:
   //=====================================================//
   LOCAL wnrel   := "MATR110"
   LOCAL cDesc1  := "Emissao dos pedidos de compras ou autorizacoes de entrega"
   LOCAL cDesc2  := "cadastradados e que ainda nao foram impressos"
   LOCAL cDesc3  := " "
   LOCAL cString  := "SC7"
   Local lComp   := .T. // Ativado habilita escolher modo RETRATO / PAISAGEM
   Local cUserId  := RetCodUsr()
   Local cCont    := Nil
   PRIVATE lAuto   := (nReg!=Nil)
   PRIVATE Tamanho := "M"
   PRIVATE titulo  :="Emissao dos Pedidos de Compras ou Autorizacoes de Entrega"
   PRIVATE aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",0 }
   PRIVATE nomeprog  :="MATR110"
   PRIVATE nLastKey := 0
   PRIVATE nBegin   := 0
   PRIVATE aLinha   := {}
   PRIVATE aSenhas  := {}
   PRIVATE aUsuarios := {}
   PRIVATE Cabec1  	:=""
   PRIVATE Cabec2  	:=""
   PRIVATE nTipo     := 15
   Private m_pag  	:=01   
   Private ImpFinal	:=.t.
   PRIVATE M_PAG  	:= 1
   If Type("lPedido") != "L"
      lPedido := .F.
   Endif
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Variaveis utilizadas para parametros                         ?
   //?mv_par01               Do Pedido                             ?
   //?mv_par02               Ate o Pedido                          ?
   //?mv_par03               A partir da data de emissao           ?
   //?mv_par04               Ate a data de emissao                 ?
   //?mv_par05               Somente os Novos                      ?
   //?mv_par06               Campo Descricao do Produto          ?
   //?mv_par07               Unidade de Medida:Primaria ou Secund. ?
   //?mv_par08               Imprime ? Pedido Compra ou Aut. Entreg?
   //?mv_par09               Numero de vias                        ?
   //?mv_par10               Pedidos ? Liberados Bloqueados Ambos  ?
   //?mv_par11               Impr. SC's Firmes, Previstas ou Ambas ?
   //?mv_par12               Qual a Moeda ?                        ?
   //?mv_par13               Endereco de Entrega                   ?
   //?mv_par14               todas ou em aberto ou atendidos       ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   AjustaSX1()
   if alltrim(procname(1))=="SIGAIXB"
      Pergunte("MTR110",.F.)
   else
      mv_par01:=SC7->C7_NUM
      mv_par02:=SC7->C7_NUM
      mv_par03:=SC7->C7_EMISSAO
      mv_par04:=SC7->C7_EMISSAO
      mv_par05:=2
      mv_par06:="C7_DESCRI"
      mv_par07:=1
      mv_par08:=1
      mv_par09:=1
      mv_par10:=3
      mv_par11:=3
      mv_par12:=1
      mv_par13:=""
      mv_par14:=1
   endif
   Cabec1:="PEDIDO DE COMPRA : "+mv_par01
   //If mv_par08 == 1 .OR. mv_par08 == 3
   //   IF SC7->C7_EMITIDO=='S'
   //      ImpFinal:=.t.
   //   else
   //    ImpFinal:=Iw_MsgBox("Imprimir e Fechar Pedido ?", "Imprimir Pedido de Compra", "YESNO")
   //   endif
   //ENDIF
   wnrel:=SetPrint(cString,wnrel,If(lAuto,Nil,"MTR110"),@Titulo,cDesc1,cDesc2,cDesc3,.F.,,lComp,Tamanho,,!lAuto)
   If nLastKey <> 27
      SetDefault(aReturn,cString)
      If lAuto
         mv_par08 := Eval({|| cCont:=ChkPergUs(cUserId,"MTR110","08"),If(cCont == Nil,SC7->C7_TIPO,cCont) })
      EndIf
      If lPedido
         mv_par12 := MAX(SC7->C7_MOEDA,1)
      Endif
      If mv_par08 == 1 .OR. mv_par08 == 3
         RptStatus({|lEnd| C110PC(@lEnd,wnRel,cString,nReg)},titulo)
      Else
         RptStatus({|lEnd| C110AE(@lEnd,wnRel,cString,nReg)},titulo)
      EndIf
      lPedido := .F.
   Else
      dbClearFilter()
   EndIf
Return .T.
//********************************************************************
Static Function C110AE(lEnd,WnRel,cString,nReg)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: C110AE
   //INICIO: 00/00/00
   //APL001: Imprime Autoriza豫o de entrega
   //TABELA: SC7
   //CHM001: MATR110
   //DEP001: ImpRodape(); ImpCabec(); ImCampos(); FinalAE()
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nReem
   Local nSavRec,aSavRec := {}
   Local aPedido := {}
   Local aPedMail:= {}
   Local nLinObs := 0
   Local ncw     := 0
   Local i       := 0
   Local cFiltro := ""
   Local cUserId := RetCodUsr()
   Local lImpri  := .F.

   Private cCGCPict, cCepPict
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?efinir as pictures                                           ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   cCepPict:=PesqPict("SA2","A2_CEP")
   cCGCPict:=PesqPict("SA2","A2_CGC")
   limite   := 155
   li       := 80
   nDescProd:= 0
   nTotal   := 0
   nTotMerc := 0
   NumPed   := Space(6)
   If !lAuto
      dbSelectArea("SC7")
      dbSetOrder(10)
      dbSeek(xFilial("SC7")+"2"+mv_par01,.T.)
   Else
      dbSelectArea("SC7")
      dbGoto(nReg)
      mv_par01 := C7_NUM
      mv_par02 := C7_NUM
      mv_par03 := C7_EMISSAO
      mv_par04 := C7_EMISSAO
      mv_par05 := Eval({|| cCont:=ChkPergUs(cUserId,"MTR110","05"),If(cCont == Nil,2,cCont) })
      mv_par08 := Eval({|| cCont:=ChkPergUs(cUserId,"MTR110","08"),If(cCont == Nil,C7_TIPO,cCont) })
      mv_par09 := Eval({|| cCont:=ChkPergUs(cUserId,"MTR110","09"),If(cCont == Nil,1,cCont) })
      mv_par10 := Eval({|| cCont:=ChkPergUs(cUserId,"MTR110","10"),If(cCont == Nil,3,cCont) })
      mv_par11 := Eval({|| cCont:=ChkPergUs(cUserId,"MTR110","11"),If(cCont == Nil,3,cCont) })
      mv_par14 := Eval({|| cCont:=ChkPergUs(cUserId,"MTR110","14"),If(cCont == Nil,1,cCont) })
      dbSelectArea("SC7")
      dbSetOrder(10)
      dbSeek(xFilial("SC7")+"2"+mv_par01,.T.)
   EndIf
   If mv_par14 == 2
      cFiltro := "SC7->C7_QUANT-SC7->C7_QUJE <= 0 .Or. !EMPTY(SC7->C7_RESIDUO)"
   Elseif mv_par14 == 3
      cFiltro := "SC7->C7_QUANT > SC7->C7_QUJE"
   EndIf
   SetRegua(Reccount())
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
   //?Faz manualmente porque nao chama a funcao Cabec()                 ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
   @ 0,0 PSay AvalImp(220)
   While !Eof().And.C7_FILIAL = xFilial("SC7") .And. C7_NUM >= mv_par01 .And. C7_NUM <= mv_par02
      //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
      //?Cria as variaveis para armazenar os valores do pedido        ?
      //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
      nOrdem   := 1
      nReem    := 0
      cObs01   := " "
      cObs02   := " "
      cObs03   := " "
      cObs04   := " "
      If C7_EMITIDO == "S" .And. mv_par05 == 1
         dbSelectArea("SC7")
         dbSkip()
         Loop
      Endif
      If (C7_CONAPRO == "B" .And. mv_par10 == 1) .Or.;
         (C7_CONAPRO != "B" .And. mv_par10 == 2)
         dbSelectArea("SC7")
         dbSkip()
         Loop
      Endif
      If (SC7->C7_EMISSAO < mv_par03) .Or. (SC7->C7_EMISSAO > mv_par04)
         dbSelectArea("SC7")
         dbSkip()
         Loop
      Endif
      If SC7->C7_TIPO != 2
         dbSelectArea("SC7")
         dbSkip()
         Loop
      EndIf
      //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
      //?Consiste este item. EM ABERTO                                ?
      //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
      If mv_par14 == 2
         If SC7->C7_QUANT-SC7->C7_QUJE <= 0 .Or. !EMPTY(SC7->C7_RESIDUO)
            dbSelectArea("SC7")
            dbSkip()
            Loop
         Endif
      Endif
      //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
      //?Consiste este item. ATENDIDOS                                ?
      //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
      If mv_par14 == 3
         If SC7->C7_QUANT > SC7->C7_QUJE
            dbSelectArea("SC7")
            dbSkip()
            Loop
         Endif
      Endif
      //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
      //?Filtra Tipo de SCs Firmes ou Previstas                       ?
      //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
      If !MtrAValOP(mv_par11, 'SC7')
         dbSelectArea("SC7")
         dbSkip()
         Loop
      EndIf
      MaFisEnd()
      MaFisIniPC(SC7->C7_NUM,,,cFiltro)
      For ncw := 1 To mv_par09  // Imprime o numero de vias informadas
         ImpCabec(ncw)
         nTotal   := 0
         nTotMerc := 0
         nDescProd:= 0
         nReem    := SC7->C7_QTDREEM + 1
         nSavRec  := SC7->(Recno())
         NumPed   := SC7->C7_NUM
         nLinObs := 0
         aPedido  := {SC7->C7_FILIAL,SC7->C7_NUM,SC7->C7_EMISSAO,SC7->C7_FORNECE,SC7->C7_LOJA,SC7->C7_TIPO}
         While !Eof() .And. C7_FILIAL = xFilial("SC7") .And. C7_NUM == NumPed
            //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
            //?Consiste este item. EM ABERTO                                ?
            //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
            If mv_par14 == 2
               If SC7->C7_QUANT-SC7->C7_QUJE <= 0 .Or. !EMPTY(SC7->C7_RESIDUO)
                  dbSelectArea("SC7")
                  dbSkip()
                  Loop
               Endif
            Endif
            //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
            //?Consiste este item. ATENDIDOS                                ?
            //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
            If mv_par14 == 3
               If SC7->C7_QUANT > SC7->C7_QUJE
                  dbSelectArea("SC7")
                  dbSkip()
                  Loop
               Endif
            Endif
            If Ascan(aSavRec,Recno()) == 0  // Guardo recno p/gravacao
               AADD(aSavRec,Recno())
            Endif
            If lEnd
               @PROW()+1,001 PSAY "CANCELADO PELO OPERADOR"
               Goto Bottom
               Exit
            Endif
            IncRegua()
            //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
            //?Verifica se havera salto de formulario                       ?
            //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
            If li > 56
               nOrdem++
               ImpRodape()  // Imprime rodape do formulario e salta para a proxima folha
               ImpCabec(ncw)
            Endif
            li++
            @ li,001 PSAY "|"
            @ li,002 PSAY SC7->C7_ITEM   Picture PesqPict("SC7","C7_ITEM")
            @ li,006 PSAY "|"
            //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
            //?Pesquisa Descricao do Produto                                ?
            //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
            ImpProd()  // Imprime dados do Produto
            If SC7->C7_DESC1 != 0 .or. SC7->C7_DESC2 != 0 .or. SC7->C7_DESC3 != 0
               nDescProd+= CalcDesc(SC7->C7_TOTAL,SC7->C7_DESC1,SC7->C7_DESC2,SC7->C7_DESC3)
            Else
               nDescProd+=SC7->C7_VLDESC
            Endif
            //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
            //?Inicializacao da Observacao do Pedido.                       ?
            //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
            If !EMPTY(SC7->C7_OBS) .And. nLinObs < 5
               nLinObs++
               cVar:="cObs"+StrZero(nLinObs,2)
               Eval(MemVarBlock(cVar),SC7->C7_OBS)
            Endif
            lImpri  := .T.
            dbSelectArea("SC7")
            dbSkip()
         EndDo
         dbGoto(nSavRec)
         If li>38
            nOrdem++
            ImpRodape()  // Imprime rodape do formulario e salta para a proxima folha
            ImpCabec(ncw)
         Endif
         FinalAE(nDescProd)  // dados complementares da Autorizacao de Entrega
      Next
      MaFisEnd()
      If Len(aSavRec)>0
         dbGoto(aSavRec[Len(aSavRec)])
         For i:=1 to Len(aSavRec)
            dbGoto(aSavRec[i])
            RecLock("SC7",.F.)  //Atualizacao do flag de Impressao
            Replace C7_EMITIDO With "S"
            Replace C7_QTDREEM With (C7_QTDREEM+1)
            MsUnLock()
         Next
      Endif
      Aadd(aPedMail,aPedido)
      aSavRec := {}
      dbSelectArea("SC7")
      dbSkip()
   Enddo
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Executa o ponto de entrada M110MAIL quando a impressao for   ?
   //?enviada por email, fornecendo um Array para o usuario conten ?
   //?do os pedidos enviados para possivel manipulacao.            ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   If ExistBlock("M110MAIL")
      lEnvMail := HasEmail(,,,,.F.)
      If lEnvMail
         Execblock("M110MAIL",.F.,.F.,{aPedMail})
      EndIf
   EndIf
   If lAuto .And. !lImpri
      Aviso("Aten豫o","Verifique os par?etros definidos para esse relat?io no configurador para o usu?io corrente.",{"OK"})
   Endif
   dbSelectArea("SC7")
   dbClearFilter()
   dbSetOrder(1)
   dbSelectArea("SX3")
   dbSetOrder(1)
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Se em disco, desvia para Spool                               ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   If aReturn[5] == 1    // Se Saida para disco, ativa SPOOL
      Set Printer TO
      Commit
      ourspool(wnrel)
   Endif
   MS_FLUSH()
Return .T.
//********************************************************************************
Static Function ImpProd()
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: IMPPROD()
   //INICIO: 00/00/00
   //APL001: Imprime Itens do pedido de compras/ae
   //TABELA: SC7
   //CHM001: C110PC(); C110AE()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   LOCAL nBegin   := 0, cDescri := "", nLinha:=0
   Local nTamDesc := 40
   Local aColuna  := Array(8)
   Local nTamProd := 15
   If Empty(mv_par06)
      mv_par06 := "B1_ESPECIF"
   EndIf
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Impressao da descricao generica do Produto.                  ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   dbSelectArea("SB1")
   dbSetOrder(1)
   dbSeek( xFilial("SB1")+SC7->C7_PRODUTO )
   cPosIpi := Alltrim(SB1->B1_POSIPI)
   dbSelectArea("SC7")
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Impressao da descricao generica do Produto.                  ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   If AllTrim(mv_par06) == "B1_ESPECIF"
      dbSelectArea("SB1")
      dbSetOrder(1)
      dbSeek( xFilial("SB1")+SC7->C7_PRODUTO )
      cDescri := Alltrim(SB1->B1_ESPECIF)
      dbSelectArea("SC7")
   EndIf
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Impressao da descricao cientifica do Produto.                ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   If AllTrim(mv_par06) == "B5_CEME"
      dbSelectArea("SB5")
      dbSetOrder(1)
      If dbSeek( xFilial("SB5")+SC7->C7_PRODUTO )
         cDescri := Alltrim(B5_CEME)
      EndIf
      dbSelectArea("SC7")
   EndIf
   dbSelectArea("SC7")
   If AllTrim(mv_par06) == "C7_DESCRI"
      cDescri := Alltrim(SC7->C7_DESCRI)
   EndIf
   If Empty(cDescri)
      dbSelectArea("SB1")
      dbSetOrder(1)
      MsSeek( xFilial("SB1")+SC7->C7_PRODUTO )
      cDescri := Alltrim(SB1->B1_ESPECIF)
      dbSelectArea("SC7")
   EndIf
   dbSelectArea("SA5")
   dbSetOrder(1)
   If dbSeek(xFilial("SA5")+SC7->C7_FORNECE+SC7->C7_LOJA+SC7->C7_PRODUTO).And. !Empty(SA5->A5_CODPRF)
      cDescri := cDescri + " ("+Alltrim(A5_CODPRF)+")"
   EndIf
   // PEGA O NOME DO SOLICITANTE
   dbSelectArea("SC1")
   dbSetOrder(1)
   dbSeek(xFilial("SC1")+SC7->C7_NUMSC)
   cSolicit := SC1->C1_SOLICIT
   dbSelectArea("SC7")
   If Len(cDescri) > Len(SC7->C7_PRODUTO)
      nLinha:= MLCount(cDescri,nTamDesc)
   Else
      nLinha:= MLCount(SC7->C7_PRODUTO,nTamProd)
   EndIf
   @ li,007 PSAY MemoLine(SC7->C7_PRODUTO,nTamProd,1)
   @ li,022 PSAY "|"
   @ li,023 PSAY MemoLine(cDescri,nTamDesc,1)
   ImpCampos()
   For nBegin := 2 To nLinha
      li++
      @ li,001 PSAY "|"
      @ li,006 PSAY "|"
      @ li,007 PSAY MemoLine(SC7->C7_PRODUTO,nTamProd,nBegin)
      @ li,022 PSAY "|"
      @ li,023 PSAY Memoline(cDescri,nTamDesc,nBegin)
      @ li,064 PSAY "|"
      @ li,067 PSAY "|"
      @ li,080 PSAY "|"
      @ li,095 PSAY "|"
      @ li,101 PSAY "|"
      @ li,118 PSAY "|"
      @ li,129 PSAY "|"
      @ li,157 PSAY "|"
      @ li,169 PSAY "|"
   Next nBegin
Return NIL
//*************************************************************************
Static Function ImpCampos()
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: IMPCAMPOS()
   //INICIO: 00/00/00
   //APL001: Imprime dados do Pedido de compras /AE
   //TABELA: SC7
   //CHM001: C110PC(); C110AE()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nTxMoeda := IIF(SC7->C7_TXMOEDA > 0,SC7->C7_TXMOEDA,Nil)
   dbSelectArea("SC7")
   @ li,064 PSAY "|"
   If MV_PAR07 == 2 .And. !Empty(SC7->C7_SEGUM)
      @ li,PCOL() PSAY SC7->C7_SEGUM
   Else
      @ li,PCOL() PSAY SC7->C7_UM
   EndIf
   @ li,067 PSAY "|"
   If MV_PAR07 == 2 .And. !Empty(SC7->C7_QTSEGUM)
      @ li,PCOL() PSAY SC7->C7_QTSEGUM Picture "@E 999,999.9999"
   Else
      @ li,PCOL() PSAY SC7->C7_QUANT   Picture "@E 999,999.9999"
   EndIf
   @ li,080 PSAY "|"
   If MV_PAR07 == 2 .And. !Empty(SC7->C7_QTSEGUM)
      @ li,PCOL() PSAY xMoeda((SC7->C7_TOTAL/SC7->C7_QTSEGUM),SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture "@E 999,999.999999"
   Else
      @ li,PCOL() PSAY xMoeda(SC7->C7_PRECO,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture "@E 999,999.999999"
   EndIf
   @ li,095 PSAY "|"
   @ li,PCOL()  PSAY SC7->C7_IPI Picture "@E 99.99"
   @ li,101   PSAY "|"
   @ li,PCOL()+1  PSAY xMoeda(SC7->C7_TOTAL,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture "@E 9,999,999.99"
   @ li,118   PSAY "|"
   @ li,PCOL()+1 PSAY SC7->C7_DATPRF Picture PesqPict("SC7","C7_DATPRF")
   @ li,129   PSAY "|"
   @ li,PCOL()+1 PSAY left(cSolicit,20)
   @ li,157   PSAY "|"
   @ li,PCOL()+1 PSAY cPosIpi
   @ li,169   PSAY "|"
   nTotal  :=nTotal+SC7->C7_TOTAL
   nTotMerc:=MaFisRet(,"NF_TOTAL")
Return .T.
//******************************************************************************
Static Function FinalPed(nDescProd)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: FINALPED
   //INICIO: 00/00/00
   //APL001: Finaliza impressao do pedido de compras
   //TABELA: SC7
   //CHM001: C110PC()
   //DEP001: R110CENTER()
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nk  := 1,nG
   Local nX  := 0
   Local nQuebra := 0
   Local nTotDesc := nDescProd
   Local lNewAlc := .F.
   Local lLiber  := .F.
   Local lImpLeg := .T.
   Local lImpLeg2 := .F.
   Local cComprador:=""
   LOcal cAlter :=""
   Local cAprov :=""
   Local nTotIpi := MaFisRet(,'NF_VALIPI')
   Local nTotIcms := MaFisRet(,'NF_VALICM')
   Local nTotDesp := MaFisRet(,'NF_DESPESA')
   Local nTotFrete := MaFisRet(,'NF_FRETE')
   Local nTotalNF := MaFisRet(,'NF_TOTAL')
   Local nTotSeguro:= MaFisRet(,'NF_SEGURO')
   Local aValIVA   := MaFisRet(,"NF_VALIMP")
   Local nValIVA   :=0
   Local aColuna   := Array(8), nTotLinhas
   Local nTxMoeda  := IIF(SC7->C7_TXMOEDA > 0,SC7->C7_TXMOEDA,Nil)
   If cPaisLoc <> "BRA" .And. !Empty(aValIVA)
      For nG:=1 to Len(aValIVA)
         nValIVA+=aValIVA[nG]
      Next
   Endif
   cMensagem:= Formula(C7_MSG)
   If !Empty(cMensagem)
      li++
      @ li,001 PSAY "|"
      @ li,002 PSAY Padc(cMensagem,129)
      @ li,169 PSAY "|"
   Endif
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   li++
   aColuna[1] := 064
   aColuna[2] := 067
   aColuna[3] := 080
   aColuna[4] := 095
   aColuna[5] := 101
   aColuna[6] := 118
   acoluna[7] := 129
   aColuna[8] := 150
   nTotLinhas :=  38
   While li<nTotLinhas
      @ li,001 PSAY "|"
      @ li,006 PSAY "|"
      @ li,022 PSAY "|"
      @ li,022 + nk PSAY "*"
      nk := IIf( nk == 42 , 1 , nk + 1 )
      @ li,064 PSAY "|"
      @ li,067 PSAY "|"
      @ li,080 PSAY "|"
      @ li,095 PSAY "|"
      @ li,101 PSAY "|"
      @ li,118 PSAY "|"
      @ li,129 PSAY "|"
      @ li,157 PSAY "|"
      @ li,169 PSAY "|"
      li++
   EndDo
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,015 PSAY "D E S C O N T O S -->"
   @ li,037 PSAY C7_DESC1 Picture "[999.99]"
   @ li,046 PSAY C7_DESC2 Picture "[999.99]"
   @ li,055 PSAY C7_DESC3 Picture "[999.99] => "
   @ li,068 PSAY xMoeda(nTotDesc,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture "@E 999,999,999.99"
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Posiciona o Arquivo de Empresa SM0.                          ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   cAlias := Alias()
   dbSelectArea("SM0")
   dbSetOrder(1)   // forca o indice na ordem certa
   nRegistro := Recno()
   dbSeek(SUBS(cNumEmp,1,2)+SC7->C7_FILENT)
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Imprime endereco de entrega do SM0 somente se o MV_PAR13 =" "?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   li++
   @LI,001 PSAY "| Local de Entrega  :"
   If Empty(MV_PAR13)
      @ li,PCOL()+1 PSAY alltrim(SM0->M0_ENDENT)+" - "+alltrim(SM0->M0_CIDENT)+" - "+SM0->M0_ESTENT+" - CEP: "+Trans(Alltrim(SM0->M0_CEPENT),cCepPict)
   Else
      @ li,PCOL()+1 PSAY MV_PAR13
   Endif
   @ li,169 PSAY "|"
   dbGoto(nRegistro)
   dbSelectArea( cAlias )
   li++
   @ li,001 PSAY "| Local de Cobran?: "
   @ li,PCOL()+1 PSAY alltrim(SM0->M0_ENDENT)+" - "+alltrim(SM0->M0_CIDENT)+" - "+SM0->M0_ESTENT+" - CEP: "+Trans(Alltrim(SM0->M0_CEPENT),cCepPict)
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   dbSelectArea("SE4")
   dbSetOrder(1)
   dbSeek(xFilial("SE4")+SC7->C7_COND)
   dbSelectArea("SC7")
   li++
   @ li,001 PSAY "|"
   @ li,003 PSAY "Condicao de Pagto "+SubStr(SE4->E4_COND,1,40)
   @ li,061 PSAY "|Data de Emissao|"
   @ li,079 PSAY "Total das Mercadorias : "
   @ li,108 PSAY xMoeda(nTotal,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture tm(nTotal,14,MsDecimais(MV_PAR12))
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,003 PSAY SubStr(SE4->E4_DESCRI,1,34)
   @ li,061 PSAY "|"
   @ li,066 PSAY SC7->C7_EMISSAO
   @ li,077 PSAY "|"
   @ li,079 PSAY "Total com Impostos : "
   @ li,108 PSAY xMoeda(nTotMerc,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture tm(nTotMerc,14,MsDecimais(MV_PAR12))
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "| Reajuste : "+ SC7->C7_REAJUST
   @ li,054 PSAY "| IPI   :"
   @ li,064 PSAY nTotIPI Picture "@E 999,999.99"
   @ li,088 PSAY "| ICMS.....:"
   @ li,100 PSAY nTotIcms Picture "@E 999,999.99"
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",52)
   @ li,054 PSAY "| Frete :"
   @ li,064 PSAY xMoeda(nTotFrete,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture "@E 999,999.99"
   @ li,088 PSAY "| Despesas.:"
   @ li,100 PSAY xMoeda(nTotDesp,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture "@E 999,999.99"
   @ li,169 PSAY "|"
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Inicializar campos de Observacoes.                           ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   If Empty(cObs02)
      If Len(cObs01) > 50
         cObs := cObs01
         cObs01 := Substr(cObs,1,50)
         For nX := 2 To 4
            cVar  := "cObs"+StrZero(nX,2)
            &cVar := Substr(cObs,(50*(nX-1))+1,50)
         Next
      EndIf
   Else
      cObs01:= Substr(cObs01,1,IIf(Len(cObs01)<50,Len(cObs01),50))
      cObs02:= Substr(cObs02,1,IIf(Len(cObs02)<50,Len(cObs01),50))
      cObs03:= Substr(cObs03,1,IIf(Len(cObs03)<50,Len(cObs01),50))
      cObs04:= Substr(cObs04,1,IIf(Len(cObs04)<50,Len(cObs01),50))
   EndIf
   dbSelectArea("SC7")
   If !Empty(C7_APROV)
      lNewAlc := .T.
      cComprador := UsrFullName(SC7->C7_USER)
      If C7_CONAPRO != "B"
         lLiber := .T.
      EndIf
      dbSelectArea("SCR")
      dbSetOrder(1)
      dbSeek(xFilial("SCR")+"PC"+SC7->C7_NUM)
      While !Eof() .And. SCR->CR_FILIAL+Alltrim(SCR->CR_NUM)==xFilial("SCR")+Alltrim(SC7->C7_NUM) .And. SCR->CR_TIPO == "PC"
         cAprov += AllTrim(UsrFullName(SCR->CR_USER))+" ["
         Do Case
            Case SCR->CR_STATUS=="03" //Liberado
               cAprov += "Ok"
            Case SCR->CR_STATUS=="04" //Bloqueado
               cAprov += "BLQ"
            Case SCR->CR_STATUS=="05" //Nivel Liberado
               cAprov += "##"
               OtherWise                 //Aguar.Lib
               cAprov += "??"
         EndCase
         cAprov += "] - "
         dbSelectArea("SCR")
         dbSkip()
      Enddo
      If !Empty(SC7->C7_GRUPCOM)
         dbSelectArea("SAJ")
         dbSetOrder(1)
         dbSeek(xFilial("SAJ")+SC7->C7_GRUPCOM)
         While !Eof() .And. SAJ->AJ_FILIAL+SAJ->AJ_GRCOM == xFilial("SAJ")+SC7->C7_GRUPCOM
            If SAJ->AJ_USER != SC7->C7_USER
               cAlter += AllTrim(UsrFullName(SAJ->AJ_USER))+"/"
            EndIf
            dbSelectArea("SAJ")
            dbSkip()
         EndDo
      EndIf
   EndIf
   li++
   @ li,001 PSAY "| Observacoes"
   @ li,054 PSAY "| Grupo :"
   @ li,088 PSAY "| SEGURO...:"
   @ li,100 PSAY xMoeda(nTotSeguro,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture "@E 999,999.99"
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,003 PSAY cObs01
   @ li,054 PSAY "|"+Replicate("-",114)
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,003 PSAY cObs02
   @ li,054 PSAY "| Total Geral : "
   If !lNewAlc
      @ li,094 PSAY xMoeda(nTotalNF,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture "@E 999,999.99"
   Else
      If lLiber
         @ li,094 PSAY xMoeda(nTotalNF,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture "@E 999,999.99"
      Else
         @ li,080 PSAY ("     P E D I D O   B L O Q U E A D O ")
      EndIf
   EndIf
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,003 PSAY cObs03
   @ li,054 PSAY "|"+Replicate("-",114)
   @ li,169 PSAY "|"
   li++
   If !lNewAlc
      @ li,001 PSAY "|"
      @ li,003 PSAY cObs04
      @ li,054 PSAY "|"
      @ li,061 PSAY "|           Liberacao do Pedido"
      @ li,102 PSAY "| Obs. do Frete: "
      @ li,119 PSAY IF( SC7->C7_TPFRETE $ "F","FOB",IF(SC7->C7_TPFRETE $ "C","CIF"," " ))
      @ li,169 PSAY "|"
      li++
      @ li,001 PSAY "|"+Replicate("-",68)
      @ li,061 PSAY "|"
      @ li,102 PSAY "|"
      @ li,169 PSAY "|"
      li++
      cLiberador := ""
      nPosicao := 0
      @ li,001 PSAY "|"
      @ li,007 PSAY "Comprador"
      @ li,021 PSAY "|"
      @ li,028 PSAY "Gerencia"
      @ li,041 PSAY "|"
      @ li,046 PSAY "Diretoria"
      @ li,061 PSAY "|     ------------------------------"
      @ li,102 PSAY "|"
      @ li,169 PSAY "|"
      li++
      @ li,001 PSAY "|"
      @ li,021 PSAY "|"
      @ li,041 PSAY "|"
      @ li,061 PSAY "|     " + R110Center(cLiberador) // 30 posicoes
      @ li,102 PSAY "|"
      @ li,169 PSAY "|"
      li++
      @ li,001 PSAY "|"
      @ li,002 PSAY Replicate("-",limite)
      @ li,169 PSAY "|"
      li++
      @ li,001 PSAY "|   Horario de recebimento de mercadorias : 08:00 as 11:00 Horas e 14:00 as 17:00 Horas"   ; @ li,169 PSAY "|"; li++
      @ li,001 PSAY "|   NAO RECEBEMOS MERCADORIAS : - Com embalagem danificada, violada, ?ida ou molhada."    ; @ li,169 PSAY "|"; li++
      @ li,001 PSAY "|                               - Com valores ou quantidades em desacordo com o pedido"    ; @ li,169 PSAY "|"; li++
      @ li,001 PSAY "|                               - Sem o n?ero do pedido impresso na Nota Fiscal."         ; @ li,169 PSAY "|"; li++
      @ li,001 PSAY "|"
      @ li,002 PSAY Replicate("-",limite)
      @ li,169 PSAY "|"
   Else
      @ li,001 PSAY "|"
      @ li,003 PSAY cObs04
      @ li,054 PSAY "|"
      @ li,059 PSAY IF(lLiber,"     P E D I D O   L I B E R A D O","|     P E D I D O   B L O Q U E A D O !!!")
      @ li,102 PSAY "| Obs. do Frete: "
      @ li,119 PSAY IF( SC7->C7_TPFRETE $ "F","FOB",IF(SC7->C7_TPFRETE $ "C","CIF"," " ))
      @ li,169 PSAY "|"
      li++
      @ li,001 PSAY "|"+Replicate("-",99)
      @ li,102 PSAY "|"
      @ li,169 PSAY "|"
      li++
      @ li,001 PSAY "|"
      @ li,003 PSAY "Comprador Responsavel :"
      @ li,027 PSAY Substr(cComprador,1,60)
      @ li,088 PSAY "|"
      @ li,089 PSAY "BLQ:Bloqueado"
      @ li,102 PSAY "|"
      @ li,169 PSAY "|"
      li++
      nAuxLin := Len(cAlter)
      @ li,001 PSAY "|"
      @ li,003 PSAY "Compradores Alternativos :"
      While nAuxLin > 0 .Or. lImpLeg
         @ li,029 PSAY Substr(cAlter,Len(cAlter)-nAuxLin+1,60)
         @ li,088 PSAY "|"
         If lImpLeg
            @ li,089 PSAY "Ok:Liberado"
            lImpLeg := .F.
         EndIf
         @ li,102 PSAY "|"
         @ li,169 PSAY "|"
         nAuxLin -= 60
         li++
      EndDo
      nAuxLin := Len(cAprov)
      lImpLeg := .T.
      While nAuxLin > 0 .Or. lImpLeg
         @ li,001 PSAY "|"
         If lImpLeg  // Imprimir soh a 1a vez
            @ li,003 PSAY "Aprovador(es) :"
         EndIf
         @ li,018 PSAY Substr(cAprov,Len(cAprov)-nAuxLin+1,70)
         @ li,088 PSAY "|"
         If lImpLeg2  // Imprimir soh a 2a vez
            @ li,089 PSAY "##:Nivel.Lib"
            lImpLeg2 := .F.
         EndIf
         If lImpLeg   // Imprimir soh a 1a vez
            @ li,089 PSAY "??:Aguar.Lib"
            lImpLeg  := .F.
            lImpLeg2 := .T.
         EndIf
         @ li,102 PSAY "|"
         @ li,169 PSAY "|"
         nAuxLin -=70
         li++
      EndDo
      If lImpLeg2
         lImpLeg2 := .F.
         @ li,001 PSAY "|"
         @ li,088 PSAY "|"
         @ li,089 PSAY "##:Nivel Lib"
         @ li,102 PSAY "|"
         @ li,169 PSAY "|"
         li++
      EndIf
      If nAuxLin == 0
         li++
      EndIf
      @ li,001 PSAY "|"
      @ li,002 PSAY Replicate("-",limite)
      @ li,169 PSAY "|"
      li++
      @ li,001 PSAY "|   Horario de recebimento de mercadorias : 08:00 as 11:00 Horas e 14:00 as 17:00 Horas"   ; @ li,169 PSAY "|"; li++
      @ li,001 PSAY "|   NAO RECEBEMOS MERCADORIAS : - Com embalagem danificada, violada, ?ida ou molhada."    ; @ li,169 PSAY "|"; li++
      @ li,001 PSAY "|                               - Com valores ou quantidades em desacordo com o pedido"    ; @ li,169 PSAY "|"; li++
      @ li,001 PSAY "|                               - Sem o n?ero do pedido impresso na Nota Fiscal."         ; @ li,169 PSAY "|"; li++
      @ li,001 PSAY "|"
      @ li,002 PSAY Replicate("-",limite)
      @ li,169 PSAY "|"
   EndIf
Return .T.
//*****************************************************************************
Static Function FinalAE(nDescProd)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: FINALAE
   //INICIO: 00/00/00
   //APL001: Finaliza impressao da autorizacao de entrega
   //TABELA:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nk := 1
   Local nX := 0
   Local nTotDesc:= nDescProd
   Local nTotNF := MaFisRet(,'NF_TOTAL')
   Local nTxMoeda := IIF(SC7->C7_TXMOEDA > 0,SC7->C7_TXMOEDA,Nil)
   Local cComprador:=""
   LOcal cAlter :=""
   Local cAprov :=""
   Local lImpLeg := .T.
   Local lImpLeg2 := .F.
   cMensagem:= Formula(C7_MSG)
   If !Empty(cMensagem)
      li++
      @ li,001 PSAY "|"
      @ li,002 PSAY Padc(cMensagem,129)
      @ li,169 PSAY "|"
   Endif
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   li++
   While li<38
      @ li,001 PSAY "|"
      @ li,006 PSAY "|"
      @ li,022 PSAY "|"
      @ li,022 + nk PSAY "*"
      nk := IIf( nk == 32 , 1 , nk + 1 )
      @ li,064 PSAY "|"
      @ li,067 PSAY "|"
      @ li,080 PSAY "|"
      @ li,095 PSAY "|"
      @ li,101 PSAY "|"
      @ li,118 PSAY "|"
      @ li,129 PSAY "|"
      @ li,157 PSAY "|"
      @ li,169 PSAY "|"
      li++
   EndDo
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Posiciona o Arquivo de Empresa SM0.                          ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   cAlias := Alias()
   dbSelectArea("SM0")
   dbSetOrder(1)   // forca o indice na ordem certa
   nRegistro := Recno()
   dbSeek(SUBS(cNumEmp,1,2)+SC7->C7_FILENT)
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Imprime endereco de entrega do SM0 somente se o MV_PAR13 =" "?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   li++
   @LI,001 PSAY "| Local de Entrega  :"
   If Empty(MV_PAR13)
      @ li,PCOL()+1 PSAY alltrim(SM0->M0_ENDENT)+" - "+alltrim(SM0->M0_CIDENT)+" - "+SM0->M0_ESTENT+" - CEP: "+Trans(Alltrim(SM0->M0_CEPENT),cCepPict)
   Else
      @ li,PCOL()+1 PSAY MV_PAR13
   Endif
   @ li,169 PSAY "|"
   dbGoto(nRegistro)
   dbSelectArea( cAlias )
   li++
   @ li,001 PSAY "| Local de Cobran?: "
   @ li,PCOL()+1 PSAY alltrim(SM0->M0_ENDENT)+" - "+alltrim(SM0->M0_CIDENT)+" - "+SM0->M0_ESTENT+" - CEP: "+Trans(Alltrim(SM0->M0_CEPENT),cCepPict)
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   dbSelectArea("SE4")
   dbSetOrder(1)
   dbSeek(xFilial("SE4")+SC7->C7_COND)
   dbSelectArea("SC7")
   li++
   @ li,001 PSAY "|"
   @ li,003 PSAY "Condicao de Pagto "+SubStr(SE4->E4_COND,1,15)
   @ li,038 PSAY "|Data de Emissao|"
   @ li,056 PSAY "Total das Mercadorias : "
   @ li,094 PSAY xMoeda(nTotal,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture "@E 999,999,999.99"
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,003 PSAY SubStr(SE4->E4_DESCRI,1,34)
   @ li,038 PSAY "|"
   @ li,043 PSAY SC7->C7_EMISSAO
   @ li,054 PSAY "|"
   @ li,056 PSAY "Total com Impostos : "
   @ li,094 PSAY xMoeda(nTotMerc,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda) Picture "@E 999,999,999.99"
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",61)
   @ li,054 PSAY "|"
   @ li,055 PSAY Replicate("-",110 )
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "| Reajuste : "+SC7->C7_REAJUST
   @ li,054 PSAY "| Total Geral : "
   @ li,094 PSAY xMoeda(nTotNF,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF,MsDecimais(SC7->C7_MOEDA),nTxMoeda)      Picture "@E 999,999,999.99"
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   //旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
   //?Inicializar campos de Observacoes.                           ?
   //읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
   If Empty(cObs02)
      If Len(cObs01) > 50
         cObs  := cObs01
         cObs01:= Substr(cObs,1,50)
         For nX := 2 To 4
            cVar  := "cObs"+StrZero(nX,2)
            &cVar := Substr(cObs,(50*(nX-1))+1,50)
         Next
      EndIf
   Else
      cObs01:= Substr(cObs01,1,IIf(Len(cObs01)<50,Len(cObs01),50))
      cObs02:= Substr(cObs02,1,IIf(Len(cObs02)<50,Len(cObs01),50))
      cObs03:= Substr(cObs03,1,IIf(Len(cObs03)<50,Len(cObs01),50))
      cObs04:= Substr(cObs04,1,IIf(Len(cObs04)<50,Len(cObs01),50))
   EndIf
   li++
   @ li,001 PSAY "| Observacoes"
   @ li,054 PSAY "| Comprador    "
   @ li,070 PSAY "| Gerencia     "
   @ li,085 PSAY "| Diretoria    "
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,003 PSAY cObs01
   @ li,054 PSAY "|"
   @ li,070 PSAY "|"
   @ li,085 PSAY "|"
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,003 PSAY cObs02
   @ li,054 PSAY "|"
   @ li,070 PSAY "|"
   @ li,085 PSAY "|"
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,003 PSAY cObs03
   @ li,054 PSAY "|"
   @ li,070 PSAY "|"
   @ li,085 PSAY "|"
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,003 PSAY cObs04
   @ li,054 PSAY "|"
   @ li,070 PSAY "|"
   @ li,085 PSAY "|"
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   li++
   //旼컴컴컴컴컴컴컴컴컴컴컴커
   //?Lista de Aprovadores   ?
   //읕컴컴컴컴컴컴컴컴컴컴컴켸
   dbSelectArea("SC7")
   lNewAlc := .F.
   If !Empty(C7_APROV)
      lNewAlc := .T.
      cComprador := UsrFullName(SC7->C7_USER)
      If C7_CONAPRO != "B"
         lLiber := .T.
      EndIf
      dbSelectArea("SCR")
      dbSetOrder(1)
      dbSeek(xFilial("SCR")+"AE"+SC7->C7_NUM)
      While !Eof() .And. SCR->CR_FILIAL+Alltrim(SCR->CR_NUM)==xFilial("SCR")+Alltrim(SC7->C7_NUM) .And. SCR->CR_TIPO == "AE"
         cAprov += AllTrim(UsrFullName(SCR->CR_USER))+" ["
         Do Case
            Case SCR->CR_STATUS=="03" //Liberado
               cAprov += "Ok"
            Case SCR->CR_STATUS=="04" //Bloqueado
               cAprov += "BLQ"
            Case SCR->CR_STATUS=="05" //Nivel Liberado
               cAprov += "##"
               OtherWise                 //Aguar.Lib
               cAprov += "??"
         EndCase
         cAprov += "] - "
         dbSelectArea("SCR")
         dbSkip()
      Enddo
      If !Empty(SC7->C7_GRUPCOM)
         dbSelectArea("SAJ")
         dbSetOrder(1)
         dbSeek(xFilial("SAJ")+SC7->C7_GRUPCOM)
         While !Eof() .And. SAJ->AJ_FILIAL+SAJ->AJ_GRCOM == xFilial("SAJ")+SC7->C7_GRUPCOM
            If SAJ->AJ_USER != SC7->C7_USER
               cAlter += AllTrim(UsrFullName(SAJ->AJ_USER))+"/"
            EndIf
            dbSelectArea("SAJ")
            dbSkip()
         EndDo
      EndIf
   EndIf
   //旼컴컴컴컴컴컴컴컴컴컴커
   //?Imprime Aprovadores  ?
   //읕컴컴컴컴컴컴컴컴컴컴켸
   If lNewAlc
      @ li,001 PSAY "|"
      @ li,003 PSAY "Comprador Responsavel :"
      @ li,027 PSAY Substr(cComprador,1,60)
      @ li,088 PSAY "|"
      @ li,089 PSAY "BLQ:Bloqueado"
      @ li,102 PSAY "|"
      @ li,169 PSAY "|"
      li++
      nAuxLin := Len(cAlter)
      @ li,001 PSAY "|"
      @ li,003 PSAY "Compradores Alternativos :"
      While nAuxLin > 0 .Or. lImpLeg
         @ li,029 PSAY Substr(cAlter,Len(cAlter)-nAuxLin+1,60)
         @ li,088 PSAY "|"
         If lImpLeg
            @ li,089 PSAY "Ok:Liberado"
            lImpLeg := .F.
         EndIf
         @ li,102 PSAY "|"
         @ li,169 PSAY "|"
         nAuxLin -= 60
         li++
      EndDo
      nAuxLin := Len(cAprov)
      lImpLeg := .T.
      While nAuxLin > 0 .Or. lImpLeg
         @ li,001 PSAY "|"
         If lImpLeg  // Imprimir soh a 1a vez
            @ li,003 PSAY "Aprovador(es) :"
         EndIf
         @ li,018 PSAY Substr(cAprov,Len(cAprov)-nAuxLin+1,70)
         @ li,088 PSAY "|"
         If lImpLeg2  // Imprimir soh a 2a vez
            @ li,089 PSAY "##:Nivel.Lib"
            lImpLeg2 := .F.
         EndIf
         If lImpLeg   // Imprimir soh a 1a vez
            @ li,089 PSAY "??:Aguar.Lib"
            lImpLeg  := .F.
            lImpLeg2 := .T.
         EndIf
         @ li,102 PSAY "|"
         @ li,169 PSAY "|"
         nAuxLin -=70
         li++
      EndDo
      If lImpLeg2
         lImpLeg2 := .F.
         @ li,001 PSAY "|"
         @ li,088 PSAY "|"
         @ li,089 PSAY "##:Nivel Lib"
         @ li,102 PSAY "|"
         @ li,169 PSAY "|"
         li++
      EndIf
      If nAuxLin == 0
         li++
      EndIf
      @ li,001 PSAY "|"
      @ li,002 PSAY Replicate("-",limite)
      @ li,169 PSAY "|"
      li++
   EndIf
   @ li,001 PSAY "|   NOTA: So aceitaremos a mercadoria se na sua Nota Fiscal constar o numero da Autorizacao de Entrega."
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
Return .T.
//************************************************************************************
Static Function ImpRodape()
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: IMPRODAPE()
   //INICIO: 00/00/00
   //APL001: Imprime rodap?do pedido de compras/AE
   //TABELA:
   //CHM001: C110PC(); C110AE()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,070 PSAY "Continua ..."
   @ li,169 PSAY "|"
   li++
   @ li,001 PSAY "|"
   @ li,002 PSAY Replicate("-",limite)
   @ li,169 PSAY "|"
   li:=0
Return .T.
//************************************************************************************
Static Function ImpCabec(ncw)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: IMPCABEC
   //INICIO: 00/00/00
   //APL001: Imprime cabecario do pedido de compras/AE
   //TABELA:
   //CHM001: C110PC(); C110AE()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nOrden, cCGC
   LOCAL cMoeda
   cMoeda := Iif(mv_par12<10,Str(mv_par12,1),Str(mv_par12,2))
   @ 01,001 PSAY "|"
   @ 01,002 PSAY Replicate("-",limite)
   @ 01,169 PSAY "|"
   @ 02,001 PSAY "|"
   @ 02,029 PSAY IIf(nOrdem>1,(" - continuacao")," ")
   If mv_par08 == 1 .OR. mv_par08 == 3
      @ 02,045 PSAY ("| P E D I D O  D E  C O M P R A S")+" - "+GetMV("MV_MOEDA"+cMoeda)
   Else
      @ 02,045 PSAY ("| A U T. D E  E N T R E G A     ")+" - "+GetMV("MV_MOEDA"+cMoeda)
   EndIf
   If ( Mv_PAR08==2 )
      @ 02,090 PSAY "|"
      @ 02,093 PSAY SC7->C7_NUMSC + "/" + SC7->C7_NUM  //    Picture PesqPict("SC7","c7_num")
   Else
      @ 02,096 PSAY "|"
      @ 02,101 PSAY SC7->C7_NUM      Picture PesqPict("SC7","c7_num")
   EndIf
   @ 02,107 PSAY "/"+Str(nOrdem,1)
   @ 02,112 PSAY IIf(SC7->C7_QTDREEM>0,Str(SC7->C7_QTDREEM+1,2)+"a.Emissao "+Str(ncw,2)+"a.VIA"," ")
   @ 02,169 PSAY "|"
   @ 03,001 PSAY "|"
   @ 03,003 PSAY SM0->M0_NOMECOM
   @ 03,045 PSAY "|"+Replicate("-",104 )
   @ 03,169 PSAY "|"
   @ 04,001 PSAY "|"
   @ 04,003 PSAY Substr(SM0->M0_ENDENT,1,42)
   dbSelectArea("SA2")
   dbSetOrder(1)
   dbSeek(xFilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA)
   @ 04,045 PSAY "|"
   @ 04,047 PSAY Substr(SA2->A2_NOME,1,35)+"-"+SA2->A2_COD+"-"+SA2->A2_LOJA+(" I.E.: ")+" " + SA2->A2_INSCR
   @ 04,169 PSAY "|"
   @ 05,001 PSAY "|"
   @ 05,003 PSAY ("CEP :")+Trans(SM0->M0_CEPENT,cCepPict)+" - "+Trim(SM0->M0_CIDENT)+" - "+SM0->M0_ESTENT
   @ 05,045 PSAY "|"
   @ 05,047 PSAY SubStr(SA2->A2_END,1,42)   Picture PesqPict("SA2","A2_END")
   @ 05,089 PSAY "-  "+SubStr(Trim(SA2->A2_BAIRRO),1,53) Picture "@!"
   @ 05,169 PSAY "|"
   @ 06,001 PSAY "|"
   @ 06,003 PSAY "TEL: "+SM0->M0_TEL
   @ 06,023 PSAY "FAX: "+SM0->M0_FAX
   @ 06,045 PSAY "|"
   @ 06,047 PSAY Trim(SA2->A2_MUN)  Picture "@!"
   @ 06,069 PSAY SA2->A2_EST      Picture PesqPict("SA2","A2_EST")
   @ 06,074 PSAY "CEP :"
   @ 06,081 PSAY SA2->A2_CEP      Picture PesqPict("SA2","A2_CEP")
   dbSelectArea("SX3")
   nOrden = IndexOrd()
   dbSetOrder(2)
   dbSeek("A2_CGC")
   cCGC := Alltrim(X3TITULO())
   @ 06,093 PSAY cCGC //"CGC: "
   dbSetOrder(nOrden)
   dbSelectArea("SA2")
   @ 06,103 PSAY SA2->A2_CGC      Picture PesqPict("SA2","A2_CGC")
   @ 06,169 PSAY "|"
   @ 07,001 PSAY "|"
   @ 07,002 PSAY (cCGC) + " "+ Transform(SM0->M0_CGC,cCgcPict)  //"CGC: "
   @ 07,029 PSAY ("IE:")+ InscrEst()
   @ 07,045 PSAY "|"
   @ 07,047 PSAY SC7->C7_CONTATO Picture PesqPict("SC7","C7_CONTATO")
   @ 07,069 PSAY "FONE: "
   @ 07,075 PSAY "("+Substr(SA2->A2_DDD,1,3)+") "+Substr(SA2->A2_TEL,1,15)
   @ 07,100 PSAY ("FAX: ")
   @ 07,106 PSAY "("+Substr(SA2->A2_DDD,1,3)+") "+SubStr(SA2->A2_FAX,1,15)
   @ 07,169 PSAY "|"
   @ 08,001 PSAY "|"
   @ 08,002 PSAY Replicate("-",limite)
   @ 08,169 PSAY "|"
   @ 09,001 PSAY "|"
   @ 09,002 PSAY "Item|"
   @ 09,009 PSAY "Codigo      "
   @ 09,022 PSAY "|Descricao do Material"
   @ 09,064 PSAY "|UM|  Quant."
   @ 09,080 PSAY "|Valor Unitario|IPI% |  Valor Total   | Entrega  "
   @ 09,129 PSAY "| SOLICITANTE"
   @ 09,157 PSAY "| N.C.M "
   @ 09,169 PSAY "|"
   @ 10,001 PSAY "|"
   @ 10,002 PSAY Replicate("-",limite)
   @ 10,169 PSAY "|"
   dbSelectArea("SC7")
   li := 10
Return .T.
//**************************************************************************
Static Function R110Center(cLiberador)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: R110CENTER
   //INICIO: 00/00/00
   //APL001: Centraliza nome do liberador no pedido de compras
   //TABELA:
   //CHM001: FinalPed()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
Return( Space((30-Len(AllTrim(cLiberador)))/2)+AllTrim(cLiberador) )
//**************************************************************************
Static Function AjustaSX1()
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: AJUSTASX1()
   //INICIO: 00/00/00
   //APL001: Grava as perguntas do MATR110
   //TABELA:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local aHelpPor := {}
   Local aHelpEng := {}
   Local aHelpSpa := {}
   Aadd( aHelpPor, "Filtra os itens do PC a serem impressos " )
   Aadd( aHelpPor, "Todos,somente os abertos ou Atendidos.  " )
   Aadd( aHelpEng, "                                        " )
   Aadd( aHelpEng, "                                        " )
   Aadd( aHelpSpa, "                                        " )
   Aadd( aHelpSpa, "                                        " )
   PutSx1("MTR110","14","Lista quais ?       ","Cuales Lista ?      ","List which ?        ","mv_che","N",1,0,1,"C","","","","","mv_par14",;
   "Todos ","Todos ","All ","","Em Aberto ","En abierto ","Open ","Atendidos ","Atendidos ","Serviced ","","","","","","","","","","")
   PutSX1Help("P.MTR11014.",aHelpPor,aHelpEng,aHelpSpa)
Return
//******************************************************************************
STATIC Function ChkPergUs(cUserId,cGrupo,cSeq)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: CHKPERGUS
   //INICIO: 00/00/00
   //APL001: Carrega Perguntas( respostas) do usu?io.
   //TABELA:
   //CHM001: MATR110(); C110PC(); C110AE()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local aArea  := GetArea()
   Local cRet   := Nil
   Local cParam := "MV_PAR"+cSeq
   dbSelectArea("SXK")
   dbSetOrder(2)
   If dbSeek("U"+cUserId+cGrupo+cSeq)
      If ValType(&cParam) == "C"
         cRet := AllTrim(SXK->XK_CONTEUD)
      ElseIf  ValType(&cParam) == "N"
         cRet := Val(AllTrim(SXK->XK_CONTEUD))
      ElseIf  ValType(&cParam) == "D"
         cRet := CTOD((AllTrim(SXK->XK_CONTEUD)))
      Endif
   Endif
   RestArea(aArea)
Return(cRet)
//********************************************************************************
Static Function C110PC(lEnd,WnRel,cString,nReg)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: MATR110.PRX
   //NOMEFU: C110PC
   //INICIO: 11/10/11
   //APL001: Imprime Pedido de Compras Personalizado
   //TABELA:
   //CHM001: MATR110()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local e := 0 
   
   cCGCPict:=PesqPict("SA2","A2_CGC")
   cQuery:="SELECT C7_ITEM, C7_PRODUTO, C7_DESCRI, C7_UM, C7_QUANT, C7_PRECO, C7_TOTAL, C7_VLDESC, C7_ICMSRET, C7_DESPESA,"
   cQuery+=" C7_IPI, C7_FORNECE, C7_CC, C7_CONTA, C7_COND, C7_EMISSAO, C7_TPFRETE, C7_FILIAL, C7_USUASOL,"
   cQuery+=" C7_OBS, C7_USER, C7_TPFRETE, C7_NUM, C7_NUMSC, C7_VALFRE, C7_VALIPI, C7_TPCC, C7_OBRA"
   cQuery+=" FROM SC7010 C7 WHERE C7.D_E_L_E_T_=' ' "
   cQuery+=" AND C7_NUM='"+MV_PAR01+"' AND C7_FILIAL='"+SC7->C7_FILIAL+"'"
   cQuery+=" ORDER BY C7_CC, C7_ITEM"
   cQuery:= ChangeQuery( cQuery )
   dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW1', .t., .t. )
   SetRegua(RecCount())
   dbGoTop()
   dbselectarea("SA2")
   dbsetorder(1)
   dbseek(xFilial("SA2")+tw1->c7_fornece)
   dbselectarea("SE4")
   dbsetorder(1)
   dbseek(xFilial("SE4")+tw1->c7_cond)
   dbselectarea("TW1")
   CABEC("PEDIDO DE COMPRAS",CABEC1,CABEC2,"C110PC",TAMANHO,NTIPO) // MACHADO 12/05/14
   nlin:=8
   @nlin,000 psay "ORDEM DE COMPRA NUMERO: "+PADL(TW1->C7_NUM,6,"0")
   @nlin,053 psay "DATA....: "+dtoc(STOD(tw1->c7_emissao))
   @nlin,097 psay "HORA.: "+time()
   nlin++
   @nlin,000 psay "COMPRADOR RESPONSAVEL.: " + UsrFullName(tw1->C7_USER)
   @nlin,053 psay "COND.PAG: "+se4->e4_descri
   @nlin,097 psay "FRETE: "+IF( tw1->C7_TPFRETE $ "F","FOB",IF(tw1->C7_TPFRETE $ "C","CIF"," " ))
   nlin++
   @nlin,000 psay if(ImpFinal,replicate("=",129),padc("[ NAO VALE COMO PEDIDO DE COMPRA ]",129,"="))
   nlin++
   @nlin,000 psay "DADOS DO CLIENTE:"
   @nlin,053 psay "| DADOS DO FORNECEDOR:"
   nlin++
   @nlin,000 psay alltrim(SM0->M0_NOMECOM)
   @nlin,053 psay "|"
   nlin++
   @nlin,000 psay alltrim(SM0->M0_ENDENT)
   @nlin,053 psay "| "+sa2->a2_cod+"-"+sa2->a2_nome
   nlin++
   @nlin,000 psay "CEP :"+SM0->M0_CEPENT+" - "+Trim(SM0->M0_CIDENT)+" - "+SM0->M0_ESTENT
   @nlin,053 psay "| "+alltrim(sa2->a2_end)
   nlin++
   @nlin,000 psay "TEL : "+SM0->M0_TEL
   @NLIN,053 psay "| "+alltrim(sa2->a2_mun)+"-"+sa2->a2_est
   nlin++
   @nlin,000 psay "CNPJ: "+piccgc(SM0->M0_CGC) +"   INSC.EST.: "+substr(SM0->M0_INSC,1,3)+"/"+substr(SM0->M0_INSC,4,7)
   @nlin,053 psay "| CNPJ: "+piccgc(sa2->a2_cgc) +"   INSC.EST.: "+sa2->a2_inscr
   nlin++
   @nlin,000 psay if(ImpFinal,replicate("=",129),padc("[ NAO VALE COMO PEDIDO DE COMPRA ]",129,"="))
   nlin++
   @nlin,000 psay "ITEM  CODIGO   DESCRICAO DO MATERIAL                        UN  QUANTIDADE     VLR UNITAR    % IPI    VLR TOTAL     NCM"
   nlin++
   @nlin,015 psay "SOLICITANTE                                  CENTRO DE CUSTO                           OBRA          ACUM"
   nlin++
   @nlin,000 psay replicate("-",129)
   nlin++
   aMens  :={}
   cctrCC :=TW1->C7_CC
   vTotCC :=0
   VTOTPC :=0
   vtotds :=0
   primvez:=.t.
   nValFre:=0
   nValDes:=0
   vTotIp:=0
   vIcmsSt:=0
   AOBRAS:={}
   do while !eof()
      unilin:=len(alltrim(tw1->c7_descri))<=40
      if primvez .or. unilin
         @nlin,000 psay tw1->c7_item
         @nlin,006 psay left(tw1->c7_produto,7)
         @nlin,015 psay left(tw1->c7_descri,40)
         @nlin,060 psay tw1->c7_um
         IF !EMPTY(TW1->C7_OBS)
            AADD(AMENS,tw1->c7_item+"-"+TW1->C7_OBS)
         ENDIF
      endif
      IF tw1->c7_tpcc=="I"
         vtpcc:="INV"
      elseIF tw1->c7_tpcc=="D"
         vtpcc:="DSP"
      elseIF tw1->c7_tpcc=="M"
         vtpcc:="MPR"
      else
         vtpcc:="OUT"
      endif
      if unilin
         @nlin,064 psay transform(tw1->c7_quant ,"@E 99,999.9999")
         @nlin,079 psay transform(tw1->c7_preco ,"@E 999,999.99")
         @nlin,093 psay transform(tw1->c7_ipi ,"99.99")
         @nlin,102 psay transform(tw1->c7_total ,"@E 999,999,999.99")
         @nlin,116 psay posicione("SB1",1,xFilial("SB1")+tw1->c7_produto,"B1_POSIPI")
         nlin++
         nomesol:=alltrim(LEFT(posicione("SC1",1,xFilial("SC1")+TW1->C7_NUMSC,"C1_SOLICIT"),20))
         if empty(nomesol)
            nomesol:=alltrim(LEFT(TW1->C7_USUASOL,20))
         endif
         @nlin,015 psay nomesol
         @NLIN,060 PSAY LEFT(TW1->C7_CC,6)+" "+vTPCC+"  "+LEFT(posicione("CTT",1,xFilial("CTT")+tw1->c7_cc,"CTT_DESC01"),24)
         @nlin,102 psay tw1->c7_obra
         VTOTCC +=TW1->C7_TOTAL
         VTOTPC +=TW1->C7_TOTAL
         nValFre +=tw1->c7_valfre
         nValDes +=tw1->c7_despesa
         vTotIp +=tw1->c7_valipi
         vtotds +=tw1->C7_vldesc
         vIcmsSt +=tw1->C7_IcmsRet
         OBRAPOS:=ASCAN(AOBRAS,{|B|B[1]==TW1->C7_OBRA})
         IF OBRAPOS==0
            AADD(AOBRAS,{TW1->C7_OBRA, POSICIONE("ZOB",1,TW1->C7_FILIAL+TW1->C7_OBRA,"ZOB_DESC"),0})
         ENDIF
      else
         if primvez
            primvez:=.f.
            //nlin++
         else
            primvez:=.t.
            @nlin,015 psay substr(tw1->c7_descri,41,40)
            @nlin,064 psay transform(tw1->c7_quant,"@E 99,999.9999")
            @nlin,079 psay transform(tw1->c7_preco,"@E 999,999.99")
            @nlin,093 psay transform(tw1->c7_ipi,"99.99")
            @nlin,102 psay transform(tw1->c7_total,"@E 999,999,999.99")
            @nlin,116 psay posicione("SB1",1,xFilial("SB1")+tw1->c7_produto,"B1_POSIPI")
            nlin++
            @nlin,015 psay LEFT(posicione("SC1",1,xFilial("SC1")+TW1->C7_NUMSC,"C1_SOLICIT"),20)
            @NLIN,060 PSAY LEFT(TW1->C7_CC,5)+" "+vTPCC+"  "+LEFT(posicione("CTT",1,xFilial("CTT")+tw1->c7_cc,"CTT_DESC01"),25)
            VTOTCC +=TW1->C7_TOTAL
            VTOTPC +=TW1->C7_TOTAL
            nValFre +=tw1->c7_valfre
            nValDes +=tw1->c7_despesa
            VTOTdS +=tw1->c7_VLDESC
            vIcmsSt +=tw1->C7_IcmsRet
            vTotIp +=tw1->c7_valipi
            UNILIN:=.T.
         endif
      ENDIF
      dbselectarea("TW1")
      if unilin
         dbskip()
         IF TW1->C7_CC<>CCTRCC
            @nlin,116 psay transform(vTotCC,"@E 9,999,999.99")
            vtotcc:=0
            cctrcc:=tw1->c7_cc
         endif
      endif
      nlin++
      if nlin>=55
         if eof()
            dbgotop()
            continua()
            nlin++
            exit
         else
            continua()
            nlin++
         endif
      endif
   enddo
   @nlin,000 psay replicate("-",129);nlin++
   dbselectarea("TW1") // fica em bottom para montar os cabecarios se necessarios
   dbgotop()
   ncol:=18
   if nlin<35
      For e:=nlin to 34
         @e,ncol psay "*                  *                    *"
      next
      nlin:=35
   endif
   @nlin,000 psay if(ImpFinal,replicate("=",129),padc("[ NAO VALE COMO PEDIDO DE COMPRA ]",129,"="));nlin++
   @nlin,000 psay "TOTAL DE MERCADORIAS.: R$ " +transform(vTotPc,"@E 999,999,999.99")
   @nlin,048 psay "DESCONTO...: R$ "    +transform(vTotDs,"@E 999,999.99")+" (-)"
   @nlin,089 psay "TOTAL DA COMPRA...: R$ "  +transform(nValFre+vTotPc+vTotIp-vTotDs+vIcmsSt+NVALdES,"@E 999,999,999.99")+" (=)"
   nlin++
   @nlin,000 psay "DESPESAS ACESSORIAS..: R$ " +transform(nValDes,"@E 999,999.99")+" (+)"
   @nlin,048 psay "ICMS ST....: R$ "    +transform(vIcmsSt,"@E 999,999.99")+" (+)"
   nlin++
   @nlin,000 psay "IPI................. : R$ " +transform(vTotIp,"@E 999,999.99")+" (+)"
   @nlin,048 psay "FRETE..... : R$ "    +transform(nValFre,"@E 999,999.99")+" (.)"
   nlin++
   @nlin,000 psay if(ImpFinal,replicate("=",129),padc("[ NAO VALE COMO PEDIDO DE COMPRA ]",129,"="));nlin++
   @nlin,000 psay "OBSERVACOES:"
   if len(aobras)>0
      for e:=1 to len(aobras)
         aadd(aMens,AOBRAS[e][1]+"-"+AOBRAS[e][2])
      next
   endif
   ncol:=013
   if Len(aMens)>0
      for e:=1 to len(aMens)
         @nlin,ncol psay aMens[e]+" /"
         ncol+=58
         if ncol>75
            ncol:=013
            nlin++
            IF NLIN>55
               CONTINUA()
               NLIN++
               NCOL:=13
               @nlin,000 psay "OBSERVACOES: (Cont)"
               NLIN++
            ENDIF
         endif
      next
   else
      nlin++
   endif
   IF NCOL>13 .and. NCOL<72
      NLIN++
   ENDIF
   @nlin,000 psay replicate("=",129);nlin++
   IF ImpFinal
      // bloqueia o pedido para que nao seja mais alterado - Walter 08/08/17
      dbselectarea("TW1")
      dbgotop()
      dbselectarea("SC7")
      dbsetorder(1) // filial+num
      vc7:=xFilial("SC7")+tw1->c7_num
      dbseek(vc7)
      do while ((vc7==SC7->C7_FILIAL+SC7->C7_NUM) .AND. !EOF())
         reclock("SC7",.f.)
         SC7->C7_EMITIDO:="S"
         msunlock()
         dbskip()
      enddo
   endif
   dbselectarea("TW1")
   dbclosearea()
   If aReturn[5] == 1
      Set Printer TO
      dbCommitAll()
      ourspool(wnrel)
   Endif
   MS_FLUSH()
Return .T.
static function piccgc(sCgc)
   local temp:=alltrim(scgc)
   if len(temp)==11
      temp:=left(temp,3)+"."+substr(temp,4,3)+"."+substr(temp,7,3)+"-"+right(temp,2)
   elseif len(temp)==14
      temp:=left(temp,2)+"."+substr(temp,3,3)+"."+substr(temp,6,3)+"/"+substr(temp,9,4)+"-"+substr(temp,13,2)
   else
      temp:="xx.xxx.xxx/xxxx-xx"
   endif
return temp
static function continua
   @nlin,20 psay "Continua na proxima pagina....."
   CABEC("PEDIDO DE COMPRAS",CABEC1,CABEC2,"C110PC",TAMANHO,NTIPO) // MACHADO 12/05/14
   nlin:=8
   @nlin,000 psay "....CONTINUACAO"
   nlin++
   @nlin,000 psay "ORDEM DE COMPRA NUMERO: "+PADL(TW1->C7_NUM,6,"0")
   @nlin,053 psay "DATA....: "+dtoc(STOD(tw1->c7_emissao))
   @nlin,097 psay "HORA.: "+time()
   nlin++
   @nlin,000 psay "COMPRADOR RESPONSAVEL.: " + UsrFullName(tw1->C7_USER)
   @nlin,053 psay "COND.PAG: "+se4->e4_descri
   @nlin,097 psay "FRETE: "+IF( tw1->C7_TPFRETE $ "F","FOB",IF(tw1->C7_TPFRETE $ "C","CIF"," " ))
   nlin++
   @nlin,000 psay replicate("=",129)
   nlin++
   @nlin,000 psay "DADOS DO CLIENTE:"
   @nlin,053 psay "| DADOS DO FORNECEDOR:"
   nlin++
   @nlin,000 psay alltrim(SM0->M0_NOMECOM)
   @nlin,053 psay "|"
   nlin++
   @nlin,000 psay alltrim(SM0->M0_ENDENT)
   @nlin,053 psay "| "+sa2->a2_cod+"-"+sa2->a2_nome
   nlin++
   @nlin,000 psay "CEP :"+SM0->M0_CEPENT+" - "+Trim(SM0->M0_CIDENT)+" - "+SM0->M0_ESTENT
   @nlin,053 psay "| "+alltrim(sa2->a2_end)
   nlin++
   @nlin,000 psay "TEL : "+SM0->M0_TEL
   @NLIN,053 psay "| "+alltrim(sa2->a2_mun)+"-"+sa2->a2_est
   nlin++
   @nlin,000 psay "CNPJ: "+piccgc(SM0->M0_CGC) +"   INSC.EST.:"+substr(SM0->M0_INSC,1,3)+"/"+substr(SM0->M0_INSC,4,7)
   @nlin,053 psay "| CNPJ: "+piccgc(sa2->a2_cgc)
   nlin++
   @nlin,000 psay replicate("=",129)
   nlin++
   @nlin,000 psay "ITEM  CODIGO   DESCRICAO DO MATERIAL                        UN  QUANTIDADE     VLR UNITAR    % IPI    VLR TOTAL     NCM"
   nlin++
   @nlin,015 psay "SOLICITANTE                                  CENTRO DE CUSTO                           OBRA          ACUM"
   nlin++
   @nlin,000 psay replicate("-",129)
return
static function C110PCT
   //=====================================================//
   //MODULO: COM
   //NOMEAR: RL_PEDCOM.PRW
   //NOMEFU: C110PCT
   //INICIO: 31/12/2013
   //APL001: Imprime pedido de compras em impressora t?mica.
   //TABELA:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local e
   cCGCPict:=PesqPict("SA2","A2_CGC")
   cQuery:="SELECT C7_ITEM, C7_PRODUTO, C7_DESCRI, C7_UM, C7_QUANT, C7_PRECO, C7_TOTAL, C7_VLDESC, C7_ICMSRET, C7_DESPESA,"
   cQuery+=" C7_IPI, C7_FORNECE, C7_CC, C7_CONTA, C7_COND, C7_EMISSAO, C7_TPFRETE, "
   cQuery+=" C7_OBS, C7_USER, C7_TPFRETE, C7_NUM, C7_NUMSC, C7_VALFRE, C7_VALIPI"
   cQuery+=" FROM SC7010 C7 WHERE C7.D_E_L_E_T_=' ' "
   cQuery+=" AND C7_NUM='"+MV_PAR01+"' AND C7_FILIAL='"+SC7->C7_FILIAL+"'"
   cQuery+=" ORDER BY C7_CC, C7_ITEM"
   cQuery:= ChangeQuery( cQuery )
   dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW1', .t., .t. )
   SetRegua(RecCount())
   dbGoTop()
   dbselectarea("SA2")
   dbsetorder(1)
   dbseek(xFilial("SA2")+tw1->c7_fornece)
   dbselectarea("SE4")
   dbsetorder(1)
   dbseek(xFilial("SE4")+tw1->c7_cond)
   dbselectarea("TW1")
   nlin:=0
   @nlin,000 psay chr(27)+chr(116)+chr(1); nlin++
   @nlin,000 psay left(SM0->M0_NOMECOM,42)         ;nlin++
   @nlin,000 psay left(SM0->M0_ENDENT,27)+"-"+left(SM0->M0_CIDENT,13);nlin++
   @nlin,000 psay "CNPJ : "+piccgc(SM0->M0_CGC) +"   IE:"+Transform(SM0->M0_INSC,"999/9999999");nlin++
   @nlin,000 psay replicate("=",42)            ;nlin++
   @nlin,000 psay "DATA : "+dtoc(STOD(tw1->c7_emissao))+"   ORDEM DE COMPRA : "+PADL(TW1->C7_NUM,6,"0");nlin++
   @nlin,000 psay replicate("=",42)            ;nlin++
   @nlin,000 psay "COMPRADOR: "+LEFT(UsrFullName(tw1->C7_USER),15)
   @nlin,031 psay "FRETE: "+IF( tw1->C7_TPFRETE $ "F","FOB",IF(tw1->C7_TPFRETE $ "C","CIF"," " )); nlin++
   @nlin,000 psay "COND PGTO: "+se4->e4_descri        ;nlin++
   @nlin,000 psay "FORNECEDO: "+sa2->a2_cod
   @nlin,019 psay "CNPJ: "+piccgc(sa2->a2_cgc)        ;nlin++
   @nlin,000 psay left(sa2->a2_nome,42)          ;nlin++
   @nlin,000 psay left(sa2->a2_end,42)           ;nlin++
   @nlin,000 psay alltrim(sa2->a2_mun)+"-"+sa2->a2_est     ;nlin++
   @nlin,000 psay replicate("=",42)            ;nlin++
   aMens  :={}
   aCCT   :={}
   cctrCC :=TW1->C7_CC
   vTotCC :=0
   VTOTPC :=0
   vtotds :=0
   primvez:=.t.
   nValFre:=0
   nValDes:=0
   vTotIp:=0
   vIcmsSt:=0
   do while !eof()
      @nlin,000 psay "ITEM "+tw1->c7_item
      @nlin,011 psay "CODIGO "+left(tw1->c7_produto,7)
      @nlin,030 psay "NCM "+posicione("SB1",1,xFilial("SB1")+tw1->c7_produto,"B1_POSIPI");nlin++
      @nlin,000 psay left(tw1->c7_descri,42);nlin++
      @nlin,000 psay " QUANTIDADE  VLR.UNIT.  VLR. TOTAL  IPI %";nlin++
      @nlin,000 psay transform(tw1->c7_quant,"@E 99,999.9999")
      @nlin,013 psay transform(tw1->c7_preco,"@E 99999.99")
      @nlin,024 psay transform(tw1->c7_total,"@E 999999.99")
      @nlin,035 psay transform(tw1->c7_ipi,"99.99");nlin++
      VTOTCC +=TW1->C7_TOTAL
      VTOTPC +=TW1->C7_TOTAL
      nValFre +=tw1->c7_valfre
      nValDes +=tw1->c7_despesa
      vTotIp +=tw1->c7_valipi
      vtotds +=tw1->C7_vldesc
      vIcmsSt +=tw1->C7_IcmsRet
      IF !EMPTY(TW1->C7_OBS)
         AADD(AMENS,tw1->c7_item+"-"+TW1->C7_OBS)
      ENDIF
      accpos:=ascan(acct,{|el|el[1]==tw1->c7_cc})
      if accpos==0
         aadd(acct,{tw1->c7_cc,LEFT(posicione("CTT",1,xFilial("CTT")+tw1->c7_cc,"CTT_DESC01"),25),0})
         accpos:=len(acct)
      endif
      acct[accpos][3]+= (TW1->C7_TOTAL+tw1->c7_valfre+tw1->c7_despesa+tw1->c7_valipi-tw1->C7_vldesc+tw1->C7_IcmsRet)
      dbselectarea("TW1")
      dbskip()
      if eof()
         @nlin,000 psay replicate("=",42);nlin++
      else
         @nlin,000 psay replicate("-",42);nlin++
      endif
   enddo
   @nlin,000 psay "TOTAL DE MERCADORIAS.......: R$ "+transform(vTotPc ,"@E 999,999,999.99");nlin++
   @nlin,000 psay "(+)DESPESAS ACESSORIAS.....: R$ "+transform(nValDes ,"@E 999,999.99");nlin++
   @nlin,000 psay "(+)IPI.....................: R$ "+transform(vTotIp ,"@E 999,999.99");nlin++
   @nlin,000 psay "(-)DESCONTOS...............: R$ "+transform(vTotDs ,"@E 999,999.99");nlin++
   @nlin,000 psay "(+)ICMS ST.................: R$ "+transform(vIcmsSt ,"@E 999,999.99");nlin++
   @nlin,000 psay "   FRETE...................: R$ "+transform(nValFre ,"@E 999,999.99");nlin++
   @nlin,000 psay "(=)TOTAL DA ORDEM DE COMPRA: R$ "+transform(nValFre+vTotPc+vTotIp-vTotDs+vIcmsSt+NVALdES,"@E 999,999,999.99");nlin++
   @nlin,000 psay replicate("=",42);nlin++
   @nlin,000 psay "ATENCAO : HORARIO DE RECEBIMENTO DAS MERCA";nlin++
   @nlin,000 psay "DORIAS : 08:00 AS 11:00 E 14:00 AS 17:00HS";nlin+=2
   @nlin,000 psay "NAO RECEBEMOS MERCADORIAS                 ";nlin++
   @nlin,000 psay "  COM EMBALAGEM DANIFICADA, VIOLADA, UMIDA";nlin++
   @nlin,000 psay "OU MOLHADA.  COM VALORES OU QUANTIDADES EM";nlin++
   @nlin,000 psay "DESACORDO COM O PEDIDO. SEM O NUMERO DO PE";nlin++
   @nlin,000 psay "DIDO IMPRESSO NA NOTA FISCAL.             ";nlin++
   @nlin,000 psay replicate("=",42);nlin++
   @nlin,000 psay "TOTAIS POR CENTRO DE CUSTO";nlin++
   for e:=1 to len(acct)
      @nlin,000 psay left(acct[e][1],4)+" - "+acct[e][2]+transform(acct[e][3],"@E 999,999.99");nlin++
   next
   @nlin,000 psay replicate("-",42);nlin++
   @nlin,126 psay "SOLICITANTE: "+LEFT(posicione("SC1",1,xFilial("SC1")+TW1->C7_NUMSC,"C1_SOLICIT"),20)
   @nlin,000 psay "OBSERVACOES"
   FOR E:=1 TO LEN(aMens)
      @nlin,000 psay aMens[e]
   NEXT
   @nlin,000 psay replicate("=",42);nlin++
   dbselectarea("TW1")
   dbclosearea()
   If aReturn[5] == 1
      Set Printer TO
      dbCommitAll()
      ourspool(wnrel)
   Endif
   MS_FLUSH()
return
