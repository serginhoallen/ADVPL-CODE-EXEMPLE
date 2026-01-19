//{IX} ================================================================================
//{IX} 000014 = User Function CRIASDBD()
//{IX} ================================================================================
#Include 'Protheus.ch'
// Descrição: Localização.: Function CriaSDB - Cria registro de movimentação por Localização (SDB).
// Finalidade...: Ponto de entrada utilizado para complementar a gravação de dados na tabela SDB.
// Leef - Paulo Machado - 17/08/19
// Revisei o codigo para cAliasOrig  == "SC9"
//  - mseek + dbseek
//  - alias->  + dbselectarea
//  esplicitei ordens de busca
// corrgi tamnaho do documento e item
//------------------------------------------------
//MACHADO 05/05/21
User Function xCRIASDBD()
   Local aArea     := GetArea()
   Local cAliasOrig:= SDB->DB_ORIGEM
   Local cDoc      := SDB->DB_DOC    // c 9
   Local cSerie    := SDB->DB_SERIE  // c 3
   Local cCliFor   := SDB->DB_CLIFOR
   Local cLoja     := SDB->DB_LOJA
   Local cProduto  := SDB->DB_PRODUTO
   Local cArmazem  := SDB->DB_LOCAL
   Local cLote     := SDB->DB_LOTECTL
   Local _cEnder   := ""
   Local cUFCid    := ""
   Local cTransp   := ""
   Local nDiasVld  := 0
   local filsb1    :=xfilial("SB1")
   local filsc9    :=xfilial("SC9")
   local filcn9    :=xfilial("CN9")
   local filsa1    :=xfilial("SA1")
   local filsa2    :=xfilial("SA2")
   local filsc5    :=xfilial("SC5")
   local filsbf    :=xfilial("SBF")
   local filsa4    :=xfilial("SA4")
   LOCAL ENTER:=CHR(13)+CHR(10)
   
   dbselectarea("SB1")
   DbSetOrder(1)
   dbSeek(filsb1 + cProduto )
   cDescP := SB1->B1_DESC      
   do Case
      Case cAliasOrig  == "SC9"
         dbselectarea("SC9")
         dbsetorder(1)  // filial+pedido+item+sequen+produto+blest+blcred
         cDoc   := PadR(cDoc  , Len(SC9->C9_PEDIDO))   // c 6
         cSerie := PadR(cSerie, Len(SC9->C9_ITEM)  )   // c 2
         dbSeek( filSC9 + cDoc + cSerie )
         if !found()
            alert("Erro na localização em SC9")
         endif
         dbselectarea("SC5")
         DbSetOrder(1)
         dbSeek(filsc5 + cDoc)
         IF SC5->C5_TIPO $ "DB"
            DBSELECTAREA("SA2")
            DbSetOrder(1)
            DBSeek(filsa2 + cCliFor + cLoja)
            cUFCid := SA2->A2_EST + " - " + Alltrim(SA2->A2_MUN)
         else
            DBSELECTAREA("SA1")
            DbSetOrder(1)
            DBSeek(filsa1 + cCliFor + cLoja)
            cUFCid := SA1->A1_EST + " - " + Alltrim(SA1->A1_MUN)
            nDiasVld := SA1->A1_MDIAVLT //adicionado por Everson da Costa Almeida 24/05/2017
            DBSELECTAREA("CN9")
            dbSetOrder( 1 )  // filial+numero+revisa
            dbseek(filCN9 + SC5->C5_MDCONTR)
            //If found()
            //   nDiasVld := Iif( Val( CN9->CN9_MPZVAL ) > 0, Val( CN9->CN9_MPZVAL ), nDiasVld )
            //Endif
            dbselectarea("SC9")
            While !SC9->(Eof()) .and. SC9->(C9_FILIAL+C9_PEDIDO+C9_PRODUTO) == (filsc9 + cDoc+ cProduto) .AND. EMPTY(SC9->C9_NFISCAL)
               IF !EMPTY(DCF->DCF_LOTECT)
                  cLote := DCF->DCF_LOTECT
                  DbSelectArea("SBF")
                  DbSetOrder(2) // filial+produto+local+lotectl+numlote+prior+localiz+numseri
                  dbseek(filSBF+cProduto+cArmazem+cLote)
                  IF found() .and. ALLTRIM(SBF->BF_LOCALIZ) <> "SAIDA"
                     If SBF->BF_QUANT > 0
                        _cEnder   := SBF->BF_LOCALIZ
                     EndIf
                  EndIF
               EndIf
               dbselectarea("SC9")
               DbSkip()
            EndDo
         endif
         IF !Empty(SC5->C5_TRANSP)
            dbselectarea("SA4")
            DbSetOrder(1)
            dbSeek(filSA4 + SC5->C5_TRANSP)
            cTransp := SA4->A4_NREDUZ
         endif
         cMAviso := SC5->C5_MAVISO
      Case cAliasOrig  == "SD1"
         cDoc   := PadR(cDoc, Len(SD1->D1_DOC))
         cSerie := PadR(cSerie, Len(SD1->D1_SERIE))
         SF1->(DbSetOrder(1))
         SF1->(MsSeek(filSC5 + cDoc + cSerie + cCliFor + cLoja))
         IF SF1->F1_TIPO $ "DB"
            SA2->(DbSetOrder(1))
            SA2->(MsSeek(xFilial("SA2") + cCliFor + cLoja))
            cUFCid := SA2->A2_EST + " - " + Alltrim(SA2->A2_MUN)
         else
            SA1->(DbSetOrder(1))
            SA1->(MsSeek(xFilial("SA1") + cCliFor + cLoja))
            cUFCid := SA1->A1_EST + " - " + Alltrim(SA1->A1_MUN)
         endif
         IF !Empty(SF1->F1_TRANSP)
            SA4->(DbSetOrder(1))
            SA4->(MsSeek(xFilial("SA4") + SF1->F1_TRANSP))
            cTransp := SA4->A4_NREDUZ
         endif
      Case cAliasOrig  == "SDA"
      Case cAliasOrig  == "SD3"
      Case cAliasOrig  == "SDB"
      Case cAliasOrig  == "SD2"
      Case cAliasOrig  == "DCF"
   End Case
   IF Empty(SDB->DB_MUFCID)
      RecLock("SDB",.F.)
      SDB->DB_MUFCID := cUFCid
      SDB->DB_MTRANS := cTransp
      MsUnLock()
   endif
   //adicionado por Everson da Costa Almeida 24/05/2017
   //If !Empty( cLote ) .AND. nDiasVld > 0
   //   RecLock("SDB",.F.)
   //   SDB->DB_LOTECTL := cLote   comentado por machado em 10/10/19
   //   SDB->DB_LOCALIZ := _cEnder
   //   SDB->( MsUnLock() )
   //Endif
   RestArea(aArea)     
Return       
