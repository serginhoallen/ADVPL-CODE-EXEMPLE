//{IX} ================================================================================
//{IX} 000028 = User Function PE01NFESEFAZ()
//{IX} 000403 = Static Function _MSG(_cObs, _nTam)
//{IX} 000433 = Static Function NoAcento(cString)
//{IX} ================================================================================
#Include "protheus.ch"
#include "rwmake.ch"
#include "topconn.ch"
#DEFINE MAXMENLIN  090                                                 // Máximo de caracteres por linha de dados adicionais
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³PE01NFESEFAZ  ºAutor ³Claudio H. Ferreira|Data ³  03/07/13  º±±       COMPATIVEL COM
//±±³Unidade   ³ TRS              ³ Contato ³ claudio.henrique@totvs.com.br ³±±       PACOTE_DE_CORRECAO_10512091_DSERTSS1-15988_12.1.27.ZIP  
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ/Í¹±±      LEEF - MACHADO - 28/09/21
//±±ºDesc.     ³PE para customizacoes na NFe                                º±±       NFESEFAZ.PRW DE 31/08/21
//±±º          ³                                                            º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³Totvs                                                       º±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
//           1     2        3        4     5     6         7     8       9        10        11       12       13         14      15      16      17       18       19   20
//aParam := {aProd,cMensCli,cMensFis,aDest,aNota,aInfoItem,aDupl,aTransp,aEntrega,aRetirada,aVeiculo,aReboque,aNfVincRur,aEspVol,aNfVinc,aDetPag,aObsCont,aProcRef,aMed,aLote}
User Function PE01NFESEFAZ()
   Local aProd  := PARAMIXB[1]
   Local cMensCli := PARAMIXB[2]
   Local cMensFis := PARAMIXB[3]
   Local aDest  := PARAMIXB[4]
   Local aNota    := PARAMIXB[5]
   Local aInfoItem := PARAMIXB[6]
   Local aDupl  := PARAMIXB[7]
   Local aTransp := PARAMIXB[8]
   Local aEntrega := PARAMIXB[9]
   Local aRetirada := PARAMIXB[10]
   Local aVeiculo := PARAMIXB[11]
   Local aReboque := PARAMIXB[12]
   Local aNfVincRur:= PARAMIXB[13]
   Local aEspVol := PARAMIXB[14]
   Local aNfVinc  := PARAMIXB[15]
   Local aDetPag := PARAMIXB[16]
   Local aObsCont := PARAMIXB[17]
   Local aProcRef := PARAMIXB[18]
   Local aMed  := PARAMIXB[19]
   Local aLote  := PARAMIXB[20]
   Local _aAux  := {}
   Local _lMsg  := .T.
   Local _CENTREG  := ""
   Local aRetorno := {}
   Local _cImport := ""
   Local cEmpenho := ""
   Local cContrato := ""
   local _x
   local _i
   private _cTipoNfe:= iif(aNota[4] == "0", "E","S")
   // Inclui Mensagens adicionais
   dbSelectArea("SF4")
   SF4->(dbSetOrder(1))
   dbSelectArea("SB1")
   SB1->(dbSetOrder(1))
   dbSelectArea("SC5")
   SC5->(dbSetOrder(1))
   dbSelectArea("SC6")
   SC6->(dbSetOrder(1))
   dbSelectArea("SA3")
   SA3->(dbSetOrder(1))
   dbSelectArea("SA1")
   SA1->(dbSetOrder(1))
   dbSelectArea("SA4")
   SA4->(dbSetOrder(1))
   dbSelectArea("SA6")
   SA6->(dbSetOrder(1))
   dbSelectArea("SD2")
   SD2->(dbSetOrder(3))
   _cMensCli  := Alltrim (cMensCli) + " "
   _cMensAdi  := ""
   _cMensPCli  := ""
   _aFormulas  := {}
   _cRedesp := ""
   _cVend1  := ""
   _cPortador := ""
   _cRedesp := ""
   _nD2AlqPis := 0
   _nD2ValPis := 0
   _nD2AlqCof := 0
   _nD2ValCof := 0
   _nF2ValPis := 0
   _nF2ValCof := 0
   For _i := 1 to Len(aInfoItem)
      SF4->(DbSeek(xFilial("SF4") + aInfoItem[_i][3] ))
      SC5->(DbSeek(xFilial("SC5") + aInfoItem[_i][1] ))
      SC6->(DbSeek(xFilial("SC6") + aInfoItem[_i][1] + aInfoItem[_i][2] ))
      SB1->(DbSeek(xFilial("SB1") + SC6->C6_PRODUTO ))
      SA4->(DbSeek(xFilial("SA4") + SF2->F2_REDESP ))
      SA3->(DbSeek(xFilial("SA3") + SC5->C5_VEND1))
      SA6->(DbSeek(xFilial("SA6") + SC5->C5_BANCO))
      SA1->(DbSeek(xFilial("SA1") + SC5->C5_CLIENTE +SC5->C5_LOJACLI))
      SD2->(DbSeek(xFilial("SD2") + SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA) + aProd[_i,02] + aInfoItem[_i][04] ))
      // Numero do Pedido
      If !(aInfoItem[_i,01] $ _cMensAdi)
         If !("Pedido"  $ _cMensAdi)
            _cMensAdi  := "Pedido(s): "
         endif
         _cMensAdi += aInfoItem[_i,01] + "| "
      Endif
      IF ALLTRIM(SF4->F4_FORMULA) != "999"
         // Mensagens das Formulas da TES
         If SF4->(FieldPos("F4_FORMULA")) > 0 .AND. !Empty(SF4->F4_FORMULA) .AND. aScan(_aFormulas, SF4->(Formula(F4_FORMULA))) == 0
            AADD(_aFormulas, SF4->(Formula(F4_FORMULA)))
         Endif
      else
         // Mensagens das Formulas do produto
         If !Empty(SB1->B1_MENSAG) .AND. aScan(_aFormulas,(Formula(SB1->B1_MENSAG))) == 0
            AADD(_aFormulas, SB1->(Formula(B1_MENSAG)))
         Endif
      endIF
      If SF4->(FieldPos("F4_EMENS1")) > 0 .AND. !Empty(SF4->F4_EMENS1) .AND. aScan(_aFormulas, SF4->(Formula(F4_EMENS1))) == 0
         AADD(_aFormulas, SF4->(Formula(F4_EMENS1)))
      Endif
      If SF4->(FieldPos("F4_EMENS2")) > 0 .AND. !Empty(SF4->F4_EMENS2) .AND. aScan(_aFormulas, SF4->(Formula(F4_EMENS2))) == 0
         AADD(_aFormulas, SF4->(Formula(F4_EMENS2)))
      Endif
      If SF4->(FieldPos("F4_EMENS3")) > 0 .AND. !Empty(SF4->F4_EMENS3) .AND. aScan(_aFormulas, SF4->(Formula(F4_EMENS3))) == 0
         AADD(_aFormulas, SF4->(Formula(F4_EMENS3)))
      Endif
      If SF4->(FieldPos("F4_EMENS4")) > 0 .AND. !Empty(SF4->F4_EMENS4) .AND. aScan(_aFormulas, SF4->(Formula(F4_EMENS4))) == 0
         AADD(_aFormulas, SF4->(Formula(F4_EMENS4)))
      Endif
      // Inclui a Referencia do Produto na Descricao, quando houver
      IF !empty(SC6->C6_NUMPCOM)
         aProd[_i,25] := Alltrim(aProd[_i,25]) + " - O.C.: " + Alltrim(SC6->C6_NUMPCOM)
      endif
      _cFabric := ""
      _cMedic  := ""
      _cNomFab := ""
      // -- Autor: alisson r. teles   inclui informacoes de fabricante e produto em informacoes adicionais de produto
      if Sb1->b1_DESCNF<>"G" // leef - machado - 09/04/20 - chamado 47698
         //-------------------------------
         // chamado 55094 - leef - machado
         //IF !empty(SB1->B1_CODFAB)
         //   _cFabric :=  chr(13) + chr(10) + " - COD.PROD.FABR.: "
         //   _cFabric += alltrim(SB1->B1_CODFAB) + " " + chr(13) + chr(10)
         //endif
         IF !empty(SB1->B1_CODGTIN)
            _cFabric :=  chr(13) + chr(10) + " - GTIN.: "
            _cFabric += alltrim(SB1->B1_CODGTIN) + " " + chr(13) + chr(10)
         endif
         //-------------------------------
         IF !empty(SB1->B1_REGMS)
            _cMedic  := " - REG. M. S.: "
            _cMedic  += alltrim(SB1->B1_REGMS) + chr(13) + chr(10)
         endif
         IF !empty(SB1->B1_MCODF)
            _cNomFab  := " - FABRICANTE: "
            _cNomFab  += Alltrim(FBuscaCPO("SA2",1,xFilial("SA2")+SB1->B1_MCODF + "01","A2_NOME")) + chr(13) + chr(10)
         endif
      endif
      //-- grava novos dados na posicao de dados adicionais
      aProd[_i,25] := alltrim(aProd[_i,25]) + _cFabric
      aProd[_i,25] := alltrim(aProd[_i,25]) + _cMedic
      aProd[_i,25] := alltrim(aProd[_i,25]) + _cNomFab
      ///*
      //Inicio de customizacao
      //Dados da segunda unidade para alguns clientes especificos
      //*/
      if SA1->A1_MUMFAT == '2'
         aProd[_i,08] := SD2->D2_SEGUM
         aProd[_i,09] := SD2->D2_QTSEGUM
         aProd[_i,11] := SD2->D2_SEGUM
         aProd[_i,12] := SD2->D2_QTSEGUM
         aMED[_i,2]   := SD2->D2_QTSEGUM
      endif
      ///*
      //Fim de customizacao
      //*/
      //Redespacho
      IF !empty(SF2->F2_REDESP) .and. Empty(_cRedesp)
         _cRedesp := "Redespacho efetuado por: " + Alltrim(SA4->A4_NOME)
         _cRedesp += " End.: " + Alltrim(SA4->A4_END) + " - " + Alltrim (SA4->A4_BAIRRO) + " - "
         _cRedesp += Alltrim (SA4->A4_BAIRRO) + " - "
         _cRedesp += Alltrim (SA4->A4_MUN) + "-" + SA4->A4_EST + " - "
         _cRedesp += "Cep: " + Transform (SA4->A4_CEP,"@R 99999-999") + " - "
         _cRedesp += "Fone: ("+Alltrim(SA4->A4_DDD)+") " + Transform (SA4->A4_TEL,"@R 9999-9999")
      endif
      // Empenho
      IF !Empty(SC5->C5_EMPENH)
         cEmpenho := SC5->C5_EMPENH
      Endif
      IF !Empty(SC5->C5_LCEMPE)
         cEmpenho := SC5->C5_LCEMPE  // MACHADO 23/08/22
      Endif
      // Contrato
      IF !Empty(SC5->C5_MDCONTR)
         cContrato := SC5->C5_MDCONTR
      Endif
      IF !Empty(SC5->C5_LCCONT)
         cContrato := SC5->C5_LCCONT  // MACHADO 23/08/22
      Endif
   Next
   _nD2ValPis += SF2->F2_VALIMP6
   _nD2ValCof += SF2->F2_VALIMP5
   _nF2ValPis += SF2->F2_VALPIS
   _nF2ValCof += SF2->F2_VALCOFi
   // -- validação de placa e uf de transportadora
   if !empty(SF2->F2_PLACA)
      if len(aVeiculo) >01
         aVeiculo[1] := StrTran(SF2->F2_PLACA,"-","")
         aVeiculo[2] := SF2->F2_UFPLACA
         aVeiculo[3] := ""
      else
         aAdd(aVeiculo,StrTran(SF2->F2_PLACA,"-",""))
         aAdd(aVeiculo,SF2->F2_UFPLACA)
         aAdd(aVeiculo,"")
      endIf
   endIf
   // Mensagens Adicionais para a nota fiscal de importação
   if aNota[4] == "0"
      if SA2->A2_EST == "EX"
         If SF1->(fieldpos ("F1_MENNF1")) > 0 .And. !Empty(SF1->F1_MENNF1)
            _aAux2  := _Msg(SF1->F1_MENNF1,MAXMENLIN)
            For _x := 1 to Len(_aAux2)
               aADD(_aAux,_aAux2[_x])
            next
         Endif
         If SF1->(fieldpos ("F1_MENNF2")) > 0 .And. !Empty(SF1->F1_MENNF2)
            _aAux2  := _Msg(SF1->F1_MENNF2,MAXMENLIN)
            For _x := 1 to Len(_aAux2)
               aADD(_aAux,_aAux2[_x])
            next
         Endif
         If SF1->(fieldpos ("F1_MENNF3")) > 0 .And. !Empty(SF1->F1_MENNF3)
            _aAux2  := _Msg(SF1->F1_MENNF3,MAXMENLIN)
            For _x := 1 to Len(_aAux2)
               aADD(_aAux,_aAux2[_x])
            next
         Endif
         If SF1->(fieldpos ("F1_MENNF4")) > 0 .And. !Empty(SF1->F1_MENNF4)
            _aAux2  := _Msg(SF1->F1_MENNF4,MAXMENLIN)
            For _x := 1 to Len(_aAux2)
               aADD(_aAux,_aAux2[_x])
            next
         Endif
         If SF1->(fieldpos ("F1_MENNF5")) > 0 .And. !Empty(SF1->F1_MENNF5)
            _aAux2  := _Msg(SF1->F1_MENNF5,MAXMENLIN)
            For _x := 1 to Len(_aAux2)
               aADD(_aAux,_aAux2[_x])
            next
         Endif
         If SF1->(fieldpos ("F1_MENNF6")) > 0 .And. !Empty(SF1->F1_MENNF6)
            _aAux2  := _Msg(SF1->F1_MENNF6,MAXMENLIN)
            For _x := 1 to Len(_aAux2)
               aADD(_aAux,_aAux2[_x])
            next
         Endif
      endif
   endif
   cBanco := ""
   If Empty(AllTrim(SA1->A1_BCO1))
      If !empty(SA6->A6_AGENCIA)
         cBanco :=  "DADOS BANCARIOS:"  + allTrim(SA6->A6_NOME)
         cBanco += " AG: "+ allTrim(SA6->(A6_AGENCIA + A6_DVAGE))
         cBanco += " CONTA: "  + allTrim(SA6->(A6_NUMCON + A6_DVCTA))
      EndIf
      //Mensagem para Nota
      If aScan(_aAux,"BANCARIOS") == 0
         _aAux2  := _Msg(cBanco,MAXMENLIN)
         For _x := 1 to Len(_aAux2)
            aADD(_aAux,_aAux2[_x])
         next
      EndIf
   EndIf
   // Vendedor
   If aScan(_aAux,"Vendedor") == 0
      _aAux2  := _Msg("Vendedor: " +  Alltrim(SA3->A3_NOME),MAXMENLIN)
      For _x := 1 to Len(_aAux2)
         aADD(_aAux,_aAux2[_x])
      next
   EndIf
   ///*
   ////Mensagem para Nota
   //If !AllTrim(SC5->C5_MENNOTA) $ _cMensCli
   //If Len(_cMensCli) > 0 .And. SubStr(_cMensCli, Len(_cMensCli), 1) <> " "
   //_cMensCli += " "
   //EndIf
   //_cMensCli += AllTrim(SC5->C5_MENNOTA)
   //EndIf
   //*/
   //Mensagem para Nota
   If !AllTrim(SC5->C5_MENNOT1) $ _cMensCli
      If Len(_cMensCli) > 0 .And. SubStr(_cMensCli, Len(_cMensCli), 1) <> " "
         _cMensCli += " "
      EndIf
      _cMensCli += AllTrim(SC5->C5_MENNOT1)
   EndIf
   //Mensagem Padrão
   If !Empty(SC5->C5_MENPAD) .And. !AllTrim(FORMULA(SC5->C5_MENPAD)) $ _cMensAdi
      If Len(_cMensAdi) > 0 .And. SubStr(_cMensAdi, Len(_cMensAdi), 1) <> " "
         _cMensAdi += " "
      EndIf
      _cMensAdi += AllTrim(Formula(SC5->C5_MENPAD))
   EndIf
   cMensagem :=  AllTrim(formula(SF4->F4_MENS1))
   //Mensagem para Nota
   If !AllTrim(cMensagem) $ _cMensCli
      If Len(_cMensCli) > 0 .And. SubStr(_cMensCli, Len(_cMensCli), 1) <> " "
         _cMensCli += " "
      EndIf
      _cMensCli += AllTrim(cMensagem)
   EndIf
   cMensagem :=  AllTrim(formula(SF4->F4_MENS2))
   //Mensagem para Nota
   If !AllTrim(cMensagem) $ _cMensCli
      If Len(_cMensCli) > 0 .And. SubStr(_cMensCli, Len(_cMensCli), 1) <> " "
         _cMensCli += " "
      EndIf
      _cMensCli += cMensagem
   EndIf
   // Empenho
   If !Empty(cEmpenho)
      If Len(_cMensCli) > 0 .And. SubStr(_cMensCli, Len(_cMensCli), 1) <> " "
         _cMensCli += " "
      EndIf
      _cMensCli += "Numero do Empenho: " + cEmpenho
   EndIf
   If !Empty(cContrato)
      If Len(_cMensCli) > 0 .And. SubStr(_cMensCli, Len(_cMensCli), 1) <> " "
         _cMensCli += " "
      EndIf
      _cMensCli += "Contrato: " + cContrato
   EndIf
   If !Empty(_cMensCli)
      _aAux2 := _Msg(_cMensCli,MAXMENLIN)
      For _x := 1 to Len(_aAux2)
         aADD(_aAux,_aAux2[_x])
      Next
   Endif
   // Número do Pedido
   _cMensAdi := Left(Alltrim(_cMensAdi),Len(Alltrim(_cMensAdi))-1)
   _aAux2 := _Msg(_cMensAdi,MAXMENLIN)
   For _x := 1 to Len(_aAux2)
      aADD(_aAux,_aAux2[_x])
   Next
   // Pedido do Cliente
   _cMensPCli := Left(Alltrim(_cMensPCli),Len(Alltrim(_cMensPCli))-1)
   _aAux2 := _Msg(_cMensPCli,MAXMENLIN)
   For _x := 1 to Len(_aAux2)
      aADD(_aAux,_aAux2[_x])
   Next
   For _i := 1 to Len(_aFormulas)
      _aAux2 := _Msg(_aFormulas[_i],MAXMENLIN)
      For _x := 1 to Len(_aAux2)
         aADD(_aAux,_aAux2[_x])
      Next
   Next
   If !Empty(_cRedesp)
      _aAux2 := _Msg(_cRedesp,MAXMENLIN)
      For _x := 1 to Len(_aAux2)
         aADD(_aAux,_aAux2[_x])
      Next
   Endif
   If !Empty(_cEntreg)
      _aAux2 := _Msg(_cEntreg,MAXMENLIN)
      For _x := 1 to Len(_aAux2)
         aADD(_aAux,_aAux2[_x])
      Next
   Endif
   If !Empty(_cVend1)
      _aAux2 := _Msg(_cVend1,MAXMENLIN)
      For _x := 1 to Len(_aAux2)
         aADD(_aAux,_aAux2[_x])
      Next
   Endif
   If !Empty(_cPortador)
      _aAux2  := _Msg(_cPortador,MAXMENLIN)
      For _x := 1 to Len(_aAux2)
         aADD(_aAux,_aAux2[_x])
      Next
   Endif
   cMensCli := ""
   For _i := 1 to Len(_aAux)
      cMensCli += _aAux[_i]
   Next
   // Assis 10/11/22 16:30  - Chamado ->  63113
   cMensCli :=FwNoAccent(cMensCli)
   cMensCli :=NoAcento(cMensCli)

   //O retorno deve ser exatamente nesta ordem e passando o conteúdo completo dos arrays
   //pois no rdmake nfesefaz é atribuido o retorno completo para as respectivas variáveis
   //Ordem:
   //  aRetorno[1] -> aProd
   //  aRetorno[2] -> cMensCli
   //  aRetorno[3] -> cMensFis
   //  aRetorno[4] -> aDest
   //  aRetorno[5] -> aNota
   //  aRetorno[6] -> aInfoItem
   //  aRetorno[7] -> aDupl
   //  aRetorno[8] -> aTransp
   //  aRetorno[9] -> aEntrega
   //  aRetorno[10] -> aRetirada
   //  aRetorno[11] -> aVeiculo
   //  aRetorno[11] -> aReboque
   aadd(aRetorno,aProd)
   aadd(aRetorno,cMensCli)
   aadd(aRetorno,cMensFis)
   aadd(aRetorno,aDest)
   aadd(aRetorno,aNota)
   aadd(aRetorno,aInfoItem)
   aadd(aRetorno,aDupl)
   aadd(aRetorno,aTransp)
   aadd(aRetorno,aEntrega)
   aadd(aRetorno,aRetirada)
   aadd(aRetorno,aVeiculo)
   aadd(aRetorno,aReboque)
   aadd(aRetorno,aNfVincRur)
   aadd(aRetorno,aEspVol)
   aadd(aRetorno,aNfVinc)
   aadd(aRetorno,aDetPag)
   aadd(aRetorno,aObsCont)
   aadd(aRetorno,aProcRef)
   aadd(aRetorno,aMED)
   aadd(aRetorno,aLote)
Return aRetorno
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ _MSG     ³ Autor ³ TOTVS Serra Gaúcha           ³ Data ³ 19/03/09 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Função auxiliar para tratamento de quebra dos dados adicionais p/ ³±±
//±±³          ³ não ultrapassar o limite definido no layout.                      ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ NFESEFAZ                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function _MSG(_cObs, _nTam)
   Local _aMsg := {}
   Local _i    := 0
   Default _cObs:=""
   Default _nTam:=1
   _cObs := StrTran(_cObs, " ", ";")
   Do While At(";;", _cObs) != 0
      _cObs := StrTran(_cObs, ";;", ";")
   EndDo
   _aObs := {}
   Do While Len(_cObs) > 0
      If At(";", _cObs) != 0
         AADD(_aObs, SubStr(_cObs, 1, At(";", _cObs) -1))
         _cObs := Stuff(_cObs, 1, At(";", _cObs), "")
      Else
         AADD(_aObs, AllTrim(_cObs))
         _cObs := ""
      EndIf
   EndDo
   _cObs := ""
   For _i := 1 To Len(_aObs)
      If Len(_cObs + cValToChar(_aObs[_i])) > _nTam
         AADD(_aMsg, Padr(_cObs,_nTam))
         _cObs := _aObs[_i] + " "
      Else
         _cObs := _cObs + _aObs[_i] + " "
      EndIf
   Next _i
   If AllTrim(_cObs) != ""
      // AADD(_aMsg, Padr(_cObs,_nTam))
      AADD(_aMsg, alltrim(left(_cObs,_nTam))+" ")  // leef - machado - ch 58535
   EndIf
Return _aMsg
Static Function NoAcento(cString)
   Local cChar  := ""
   Local nX     := 0
   Local nY     := 0
   Local cVogal := "aeiouAEIOUoa"
   Local cAgudo := "áéíóú"+"ÁÉÍÓÚºª"
   Local cCircu := "âêîôû"+"ÂÊÎÔÛºª"
   Local cTrema := "äëïöü"+"ÄËÏÖÜºª"
   Local cCrase := "àèìòù"+"ÀÈÌÒÙºª"
   Local cTio   := "ãõÃÕ"
   Local cCecid := "çÇ"
   Local cMaior := "&lt;"
   Local cMenor := "&gt;"
   For nX:= 1 To Len(cString)
      cChar:=SubStr(cString, nX, 1)
      IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
         nY:= At(cChar,cAgudo)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
         EndIf
         nY:= At(cChar,cCircu)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
         EndIf
         nY:= At(cChar,cTrema)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
         EndIf
         nY:= At(cChar,cCrase)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
         EndIf
         nY:= At(cChar,cTio)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr("aoAO",nY,1))
         EndIf
         nY:= At(cChar,cCecid)
         If nY > 0
            cString := StrTran(cString,cChar,SubStr("cC",nY,1))
         EndIf
      Endif
   Next
   If cMaior$ cString
      cString := strTran( cString, cMaior, "" )
   EndIf
   If cMenor$ cString
      cString := strTran( cString, cMenor, "" )
   EndIf
   cString := StrTran( cString, CRLF, " " )
Return cString
