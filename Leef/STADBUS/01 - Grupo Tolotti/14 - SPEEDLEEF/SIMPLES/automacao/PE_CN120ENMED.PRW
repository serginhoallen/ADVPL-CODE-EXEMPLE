//{IX} ================================================================================
//{IX} 000016 = user function CN120ENMED
//{IX} 000076 = Static Function GERADOC(cNumPed, aItens )    // Função gera Nota Fiscal
//{IX} ================================================================================
#INCLUDE "Protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'XMLXFUN.CH'
#INCLUDE "RWMAKE.CH"
#Define  CRLF Chr(13)+Chr(10)
//***************************************
// Ponto executado após o encerramento da medição FORA DA TRANSAÇÃO
// Leef - Machado - 04/09/20
//***************************************
user function CN120ENMED
   LOCAL AREA120:=GETAREA()
   local alinha
   Local cQuery    := ''
   Local aItens    := {}
   Local cDoc      := ""
   Local cMsgErr   := ""
   Local cNotasOk  := ""
   Local cDtEmissa := DtoS(dDataBase)
   Private lJob    := iSBlind()
   Private bProcess:= Nil
   PRIVATE lMsErroAuto := .F.
   Private cSerie := AllTrim( SuperGetMV( "ES_SERNF",.F.,"1" ) ) // Parametro com a Serie da NF
   cquery:="SELECT C5_FILIAL, C5_NUM, C5_CLIENTE, C5_LOJACLI "
   cquery+=" ,C6_ITEM,C6_PRODUTO,C6_QTDVEN,C6_PRCVEN,C6_PRUNIT,C6_VALOR,C6_TES,C6_CONTRT,C6_TPCONTR,C6_ITEMED "
   cquery+=" FROM "+retsqlname("SC5")+" C5"
   cquery+=" INNER JOIN "+RETSQLNAME("SC6")+" C6 ON (C5_FILIAL=C6_FILIAL AND C5_NUM=C6_NUM AND C6.D_E_L_E_T_=' ')"
   cquery+=" WHERE C5.D_E_L_E_T_=' '"
   cquery+=" AND C5_CLIENTE='"+CND->CND_CLIENT+"'"
   cquery+=" AND C5_MDCONTR='"+CND->CND_CONTRA+"'"
   cquery+=" AND C5_MDNUMED='"+CND->CND_NUMMED+"'"
   cquery+=" AND C5_MDPLANI='"+CND->CND_NUMERO+"'"
   TCQUERY cQuery NEW ALIAS 'XSC5'
   DBGOTOP()
   IF !EMPTY(XSC5->C5_NUM)
      cdoc:=xsc5->c5_num
      aItens:={}
      do while !eof()
         alinha:={}
         aadd(aLinha,{"C6_ITEM"      , XSC5->C6_ITEM   ,Nil})
         aadd(aLinha,{"C6_PRODUTO"   , XSC5->C6_PRODUTO,Nil})
         aadd(aLinha,{"C6_QTDVEN"    , XSC5->C6_QTDVEN ,Nil})
         aadd(aLinha,{"C6_PRCVEN"    , XSC5->C6_PRCVEN ,Nil})
         aadd(aLinha,{"C6_PRUNIT"    , XSC5->C6_PRUNIT ,Nil})
         aadd(aLinha,{"C6_VALOR"     , XSC5->C6_VALOR  ,Nil})
         aadd(aLinha,{"C6_TES"       , XSC5->C6_TES    ,Nil})
         aadd(aLinha,{"C6_CONTRT"    , XSC5->C6_CONTRT ,Nil})
         aadd(aLinha,{"C6_TPCONTR"   , XSC5->C6_TPCONTR,Nil})
         aadd(aLinha,{"C6_ITEMED"    , XSC5->C6_ITEMED ,Nil})
         AADD(aItens, aLinha)
         dbskip()
      enddo
      cDoc := GERADOC(cDoc, aItens)
      
      If !Empty(cDoc) // ## Prep. Doc
         // Msgalert("O Documento de Saída NF:" + cDoc + " Serie:"+cSerie+" foi incluído.", "INFO")
         MsgBox('Documento Gerado'+  CRLF + 'NF:' + cDoc + ' Serie:'+cSerie+' foi incluído.',"SPEED Leef", 'INFO')
         //MsgAlert('Documento Gerado'+  CRLF + 'NF:' + cDoc + 'Serie:'+cSerie+' foi incluído.', 'Atenção')
         U_SPEED09(cSerie, cDoc, cDoc, cDtEmissa, cDtEmissa, @cNotasOk, @cMsgErr, lJob) // ## Transmissão NFse SpeedLeef
         If Empty(cNotasOk)
            MsgBox("Nota não foi transmitida SpeedLeef." + CRLF + cMsgErr,"SPEED Leef","ALERT")
         Else
            MSgBox(cNotasOk,"SPEED Leef", 'INFO')
         EndIf
      EndIf
   ENDIF
   DBSELECTAREA("XSC5")
   DBCLOSEAREA()
   RESTAREA(AREA120)
RETURN
//************************************************
Static Function GERADOC(cNumPed, aItens )    // Função gera Nota Fiscal
   // Retorna Numero Nota caso a mesma seja criada
   Local aPvlNfs := {}
   Local nI      := 0
   Local cNota   := ""
   Begin Transaction
      For nI := 1 to Len( aItens )
         dbSelectArea("SC6")
         dbSetOrder(1)
         If !dbSeek(xFilial("SC6") + cNumPed + aItens[nI][1][2])
            Loop
         EndIf
         MaLibDoFat(SC6->(RecNo()),SC6->C6_QTDVEN,.F.,.F.,.F.,.F.,.F.,.F.)
         SC9->(dbSetOrder(1))
         SC9->(dbSeek(xFilial("SC9") + cNumPed + aItens[nI][1][2]) )           //FILIAL+NUMERO+ITEM
         SC5->(dbSetOrder(1))
         SC5->(dbSeek(xFilial("SC5") + cNumPed ) )                             //FILIAL+NUMERO
         SC6->(dbSetOrder(1))
         SC6->(dbSeek(xFilial("SC6") + cNumPed + aItens[nI][1][2]) )           //FILIAL+NUMERO+ITEM
         SE4->(dbSetOrder(1))
         SE4->(dbSeek(xFilial("SE4") + SC5->C5_CONDPAG) )                      //FILIAL+CONDPAG
         SB1->(dbSetOrder(1))
         SB1->(dbSeek(xFilial("SB1") + aItens[nI][2][2]) )                     //FILIAL+PRODUTO
         SB2->(dbSetOrder(1))
         SB2->(dbSeek(xFilial("SB2") + aItens[nI][2][2] + SC6->C6_LOCAL) )     //FILIAL+PRODUTO+LOCAL
         SF4->(dbSetOrder(1))
         SF4->(dbSeek(xFilial("SF4") + SC6->C6_TES ))                          //FILIAL+CODIGO
         aAdd( aPvlNfs , { cNumPed      ,;       //NUMERO PEDIDO
         aItens[nI][1][2] ,; //ITEM PEDIDO
         aItens[nI][1][2] ,; //SEQUENCIA
         aItens[nI][3][2] ,; //QUANTIDADE
         aItens[nI][4][2] ,; //PRECO VENDA
         aItens[nI][2][2] ,; //PRODUTO
         .F.              ,;
         SC9->(RecNo())   ,;
         SC5->(RecNo())   ,;
         SC6->(RecNo())   ,;
         SE4->(RecNo())   ,;
         SB1->(RecNo())   ,;
         SB2->(RecNo())   ,;
         SF4->(RecNo()) })
      Next nI
      If Len(aPvlNfs) > 0
         cNota := MaPvlNfs(aPvlNfs,cSerie,.F.,.F.,.F.,.F.,.F.,0,0,.F.,.F.)
      Endif
   End Transaction
Return( cNota )
//************************************************
