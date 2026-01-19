//{IX} ================================================================================
//{IX} 000021 = User Function PE01NFESEFAZ()
//{IX} 000447 = Static Function MyGetEnd(cEndereco,cAlias)
//{IX} 000460 = static FUNCTION NoAcen2(cString)
//{IX} ================================================================================
#include 'protheus.ch'
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³PE01NFESEFAZºAutor  ³Maia              º Data ³  04/18/13   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDesc.     ³    pe da nfe                                               º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
// ---------------------------------------------------------
// Leef Tecnologia - Paulo Machado - 16/07/18
// Para: IPS
// compatibilizacao com NFe 4.0 (parametro 16 personalizado)
// ---------------------------------------------------------
User Function PE01NFESEFAZ()
   // ===================================================================================================================================== ***** //
   // ***** ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ***** //
   // Valores passados em PARAMIXB para o P.E. via NFESEFAZ.PRW                                                                             ***** //
   // o NFESEFA.PRW foi ajustado para passar os dados da aDI (Importacao) e da aExp (exportacao) e aTotal (Totalizacoes da Nota)            ***** //
   //                                                                                                                                       ***** //
   // aParam := {aProd,cMensCli,cMensFis,aDest,aNota,aInfoItem,aDupl,aTransp,aEntrega,aRetirada,aVeiculo,aReboque, aTotal, aDI, aExp}       ***** //
   //                                                                                                                                       ***** //
   // ***** ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ***** //
   // ===================================================================================================================================== ***** //
   Local aArea     := GetArea()
   Local aAreaSF2  := SF2->( GetArea() )
   Local aAreaSD2  := SD2->( GetArea() )
   Local aAreaSF1  := SF1->( GetArea() )
   Local aAreaSD1  := SD1->( GetArea() )
   Local aAreaSF4  := SF4->( GetArea() )
   Local nI            := 0
   Local nPos
   Local cTipo         := ''
   Local aMsgTES       := {}
   Local aMsgFormulas  := {}
   Local nValorII      := 0
   Local aPedVen       := {}
   Local aNFOri        := {}
   Local cNum          := ""
   Local cNotasDev     := ""
   Local aDados  := {}
   Local cPlaca1 := ""
   Local cPlaca2 := ""
   Local xLacre  := ""
   Local xPedido := ""
   Local nTotQuant := 0
   Local pBruto := 0
   Local pLiqui := 0
   Private aNCM    := {}
   Private aONU    := {}
   Private aIPS    := {}
   Private aLotes  := {}
   Private aPedObs := {}
   Private aProduto  := PARAMIXB[1]
   Private cMensCli  := PARAMIXB[2]
   Private cMensFis  := PARAMIXB[3]
   Private aDest     := PARAMIXB[4]
   Private aNota     := PARAMIXB[5]
   Private aInfoItem := PARAMIXB[6]
   Private aDupl     := PARAMIXB[7]
   Private aTransp   := PARAMIXB[8]
   Private aEntrega  := PARAMIXB[9]
   Private aRetirada := PARAMIXB[10]
   Private aVeiculo  := PARAMIXB[11]
   Private aReboque  := PARAMIXB[12]
   //Ajustados conforme NFE - P12
   Private aNfVincRur:= PARAMIXB[13]
   Private aEspVol   := PARAMIXB[14]
   Private aNfVinc   := PARAMIXB[15]
   Private aDetPag := PARAMIXB[16]  // nfe40
   Private aObsCont  := PARAMIXB[17]  // nfe40
   ///* maia
   //Local aTotal    := PARAMIXB[13]
   //Local aDI       := PARAMIXB[14]
   //Local aExp      := PARAMIXB[15]
   //*/
   Private aMensF  := {}
   // uso o CFOP para identificar o tipo da nota fiscal (entrada ou saida)
   If aProduto[1,7] >= '5000'
      cTipo := '1'    // saida
   Else
      cTipo := '0'    // entrada
   EndIf
   If cTipo = '1' // saida   SF2 SD2
      SD2->( dbSetOrder(3) )
      SD2->( dbSeek(xFilial('SD2')+SF2->F2_DOC+SF2->F2_SERIE) )
      cMensDev:= ""
      Do While ! SD2->( Eof() ) .and. xFilial('SD2')+SF2->F2_DOC+SF2->F2_SERIE == SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE
         //alert("3")
         dbSelectArea("SB1")
         dbSetOrder(1)
         DbSeek(xFilial("SB1")+ SD2->D2_COD)
         nPos:= aScan(aNCM,SB1->B1_POSIPI)
         If nPos == 0
            aadd(aNCM,SB1->B1_POSIPI)
         Endif
         nPos:= aScan(aONU,SB1->B1_NUMONU)
         If nPos == 0
            aadd(aONU,SB1->B1_NUMONU)
         Endif
         nPos:= aScan(aIPS,SB1->B1_CLAIPS)
         If nPos == 0
            aadd(aIPS,SB1->B1_CLAIPS)
         Endif
         nPos:= aScan(aLotes,SD2->D2_LOTECTL)
         If nPos == 0
            aadd(aLotes,SD2->D2_LOTECTL)
         Endif
         dbSelectArea("SC5")
         dbSetOrder(1)
         MsSeek(xFilial("SC5")+SD2->D2_PEDIDO)
         If !Empty(SC5->C5_MENNOT2)  .And. !AllTrim(SC5->C5_MENNOT2) $ cMensCli
            cMensCli += AllTrim(SC5->C5_MENNOT2)
         EndIf
         dbSelectArea("SC6")
         dbSetOrder(1)
         MsSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD)
         DbSelectArea("SF4")
         DbSetOrder(1)
         DbSeek( xFilial("SF4") + SC6->C6_TES )
         If !Empty(SF4->F4_TXTNOTA) .And. !AllTrim(SF4->F4_TXTNOTA) $ cMensCli
            cMensCli += AllTrim(SF4->F4_TXTNOTA)
         EndIf
         If !Empty(SF4->F4_TXTNOT2) .And. !AllTrim(SF4->F4_TXTNOT2) $ cMensCli
            cMensCli += AllTrim(SF4->F4_TXTNOT2)
         EndIf
         If !Empty(SC5->C5_PLACA) .and. Empty(cPlaca1)
            cPlaca1 := SC5->C5_PLACA
         Endif
         ///*
         //If !Empty(SC5->C5_PLACA1) .and. Empty(cPlaca2)
         //cPlaca2 := SC5->C5_PLACA1
         //Endif
         //*/
         nPos:= aScan(aPedObs,SC5->C5_NUM)
         If nPos == 0
            aadd(aPedObs,SC5->C5_NUM)
            // Impressao dos dados do laudo
            If !Empty(Sc5->c5_laudo)
               cMensCli +=  "     LAUDO: " + AllTrim(Sc5->c5_laudo) + " D: "+ AllTrim(Transform(SC5->C5_Densida,"@E 99.9999"))  + " L20C. "+ AllTrim(Transform(sc5->c5_leigrau,"@E 999,999.9999"))+;
               " F " + AllTrim(Transform(sc5->c5_FATORR,"@E 99.99999"))+ " T " +AllTrim(SC5->C5_Tempera) + " AFE " + AllTrim(SC5->c5_aferica) + " L.AMB. "+ AllTrim(Transform(sc5->c5_leiAMBI,"@E 99,999,999.999"))
            EndIf
            // Impressao dos Lacres
            DbSelectArea("ZZ4")
            DbSetOrder(1)
            If (DbSeek(xFilial("ZZ4")+SC5->C5_NUM))
               xLacre:="  LACRES: "
               Do While !Eof().and. ZZ4_NUM = SC5->C5_NUM
                  xLacre:=xLacre + space(1) + AllTrim(zz4->ZZ4_LACRE)
                  DbSelectArea("ZZ4")
                  DbSkip()
               EndDo
               cMensCli +=  xLacre
            EndIf
            // Dados do Pedido
            xPedido := "  PEDIDO: "+SC5->C5_NUM
            If !Empty(alltrim(SC5->C5_VEND1))
               If Empty(alltrim(SC5->C5_VEND2))
                  xPedido += "  VENDEDOR: "+alltrim(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND1,"A3_NREDUZ"))
               Else
                  xPedido += "  VENDEDORES: "+alltrim(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND1,"A3_NREDUZ"))
               Endif
            Endif
            If !Empty(alltrim(SC5->C5_VEND2))
               xPedido += ", "+alltrim(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND2,"A3_NREDUZ"))
            Endif
            If !Empty(alltrim(SC5->C5_VEND3))
               xPedido += ", "+alltrim(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND3,"A3_NREDUZ"))
            Endif
            If !Empty(alltrim(SC5->C5_VEND4))
               xPedido += ", "+alltrim(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND4,"A3_NREDUZ"))
            Endif
            If !Empty(alltrim(SC5->C5_VEND5))
               xPedido += ", "+alltrim(Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND5,"A3_NREDUZ"))
            Endif
            xPedido += "  COBRANCA: "+alltrim(Posicione("SE4",1,xFilial("SE4")+SC5->C5_CONDPAG,"E4_DESCRI"))
            DbSelectArea("SA1")
            DbSetOrder(1)
            If DbSeek(xFilial("SA1")+SC5->C5_CLIENTE)
               If SC5->C5_TIPO <> "B" .and. SC5->C5_TIPO <> "D"
                  xPedido += "  END.COB.: "+ALLTRIM(SA1->A1_ENDCOB)+" - "+ALLTRIM(SA1->A1_MUNC)+" - "+ALLTRIM(SA1->A1_ESTC)+" - "+ALLTRIM(SA1->A1_CEPC)
                  xPedido += "  PORTADOR: "+alltrim(SA1->A1_BCO1)
               Endif
            Endif
            xPedido += IF(!Empty(alltrim(SC5->C5_MOTORIS)),"  MOTORISTA: " + left(SC5->C5_MOTORIS,30) + Space(2),"") + If(!Empty(alltrim(SC5->C5_RG)),"RG " +SC5->C5_RG,"")
            xPedido += if(!Empty(alltrim(SC5->C5_PLACA )),"  PLACA: " + SC5->C5_PLACA,"")
            xPedido += if(!Empty(alltrim(SC5->C5_Placa1)),"/" + SC5->C5_Placa1 + if(!Empty(alltrim(sc5->c5_placa2)),"/" + sc5->c5_placa2,""),"")
            xPedido += If (!Empty(alltrim(SC5->C5_CRV)),"  CRV: " + SC5->C5_CRV,"")
            cMensCli += xPedido
         Endif
         DbSelectArea("ZZD")//VerIfica se o cliente tem outra unidade de medida especial -ZZD
         DbSetOrder(1)
         If DbSeek(xFilial("ZZD")+ SC5->C5_CLIENTE+SC5->C5_LOJACLI+SD2->D2_COD)
            If ZZD->ZZD_TIPCONV = "M"
               nQuant   :=(SD2->D2_QUANT * ZZD->ZZD_CONV)     // Guarda as quant. da NF
               nPrecVen :=(SD2->D2_PRCVEN / ZZD->ZZD_CONV)
            Else
               nQuant   :=(SD2->D2_QUANT / ZZD->ZZD_CONV)
               nPrecVen :=(SD2->D2_PRCVEN * ZZD->ZZD_CONV)
            EndIf
            cUnid    := ZZD->ZZD_UN
         Else
            nQuant   := SD2->D2_QUANT
            cUnid    := SB1->B1_UM
            nPrecVen := SD2->D2_PRCVEN
         Endif
         nTotQuant += nQuant
         pBruto += ( SD2->D2_QUANT*SB1->B1_PesBru)                     //Peso bruto e liquido do produto
         pLiqui += ( SD2->D2_QUANT*SB1->B1_Peso   )         //Peso Liquido no produto
         SD2->( dbSkip() )
      EndDo
      //ÃšÃ„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Â¿
      //Â³Volumes                                                                 Â³
      //Ã€Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã™
      dbselectarea("SC5")
      If SC5->C5_VOLUME1 > 0
         nTotQuant := SC5->C5_VOLUME1
      EndIf
      cEspecie := "VOLUME" // Fixado por pedido da usuÃ¡ria Silvia
      If SC5->C5_PESOL == 0 .or. SC5->C5_PBRUTO == 0
         aadd(aEspVol,{ cEspecie, nTotQuant , pLiqui , pBruto})
      Else
         aadd(aEspVol,{ cEspecie, nTotQuant , SC5->C5_PESOL , SC5->C5_PBRUTO})
      Endif
      If len(aONU)>0
         cMensCli += "  CL ONU: "
         For n:= 1 to len(aONU)
            If n == 1
               cMensCli += aONU[n]
            Else
               cMensCli += ", "+aONU[n]
            Endif
         Next n
      Endif
      If len(aIPS)>0
         cMensCli += "  CLAS.PROD.: "
         For n:= 1 to len(aIPS)
            If n == 1
               cMensCli += aIPS[n]
            Else
               cMensCli += ", "+aIPS[n]
            Endif
         Next n
      Endif
      If len(aLotes)>1
         cMensCli += "  LOTES: "
         For n:= 1 to len(aLotes)
            If n == 1
               cMensCli += aLotes[n]
            Else
               cMensCli += ", "+aLotes[n]
            Endif
         Next n
      Endif
      //ÃšÃ„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Â¿
      //Â³Posiciona transportador                                                 Â³
      //Ã€Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã™
      If !Empty(SF2->F2_TRANSP)
         dbSelectArea("SA4")
         dbSetOrder(1)
         MsSeek(xFilial("SA4")+SF2->F2_TRANSP)
         aadd(aTransp,AllTrim(SA4->A4_CGC))
         aadd(aTransp,SA4->A4_NOME)
         aadd(aTransp,SA4->A4_INSEST)
         aadd(aTransp,SA4->A4_END)
         aadd(aTransp,SA4->A4_MUN)
         aadd(aTransp,Upper(SA4->A4_EST) )
         If !Empty(cPlaca1)
            dbSelectArea("DA3")
            dbSetOrder(1)
            MsSeek(xFilial("DA3")+cPlaca1)
            aadd(aVeiculo,cPlaca1)
            aadd(aVeiculo,DA3->DA3_ESTPLA)
            aadd(aVeiculo,"")//RNTC
            If !Empty(cPlaca2)
               dbSelectArea("DA3")
               dbSetOrder(1)
               MsSeek(xFilial("DA3")+cPlaca2)
               aadd(aReboque,cPlaca2)
               aadd(aReboque,DA3->DA3_ESTPLA)
               aadd(aReboque,"") //RNTC
            EndIf
         EndIf
      EndIf
      dbSelectArea("SF2")
   Else // entrada  SF1 SD1
      dbSelectArea("SF1")
      //ÃšÃ„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Â¿
      //Â³ INICIO - INFORMACOES DI                                                Â³
      //Ã€Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã™
      If !Empty(SF1->F1_NUMDI)
         cMensCli += ' - NUMERO DI: ' + SF1->F1_NUMDI
         cMensCli += ' - DATA DI: '          + DtoC(SF1->F1_DTDI   )
         cMensCli += ' - LOCAL DESEMBARACO: '+ SF1->F1_LOCDES
         cMensCli += ' - UF DESEMBARACO: '   + SF1->F1_UFDES
         cMensCli += ' - DATA DESEMBARACO: ' + DtoC(SF1->F1_DTDES )
         cMensCli += ' - EXPORTADOR: '       + SF1->F1_EXPORT
         cMensCli += ' - VLR IMPOSTO IMPORTACAO(II): ' + cValToChar( SF1->F1_II )
      EndIf
      //ÃšÃ„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Â¿
      //Â³ FIM - INFORMACOES DI                                                   Â³
      //Ã€Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã™
      If !Empty(alltrim(SF1->F1_CERTIF))
         cMensCli += "Certificados : " + Alltrim(SF1->F1_CERTIF)
      Endif
      If !Empty(SF1->F1_PLACA)
         dbSelectArea("DA3")
         dbSetOrder(1)
         MsSeek(xFilial("DA3")+SF1->F1_PLACA)
         aadd(aVeiculo,SF1->F1_PLACA)
         aadd(aVeiculo,DA3->DA3_ESTPLA)
         aadd(aVeiculo,"")//RNTC
      EndIf
      For nI := 1 to Len(aProduto)
         //..Personaï¿½izaï¿½ï¿½es de Produto
         dbSelectArea("SB1")
         dbSetOrder(1)
         If DbSeek(xFilial("SB1")+AllTrim(aProduto[nI, 2]))
            nPos:= aScan(aNCM,SB1->B1_POSIPI)
            If nPos == 0
               aadd(aNCM,SB1->B1_POSIPI)
            Endif
         endif
      Next
      SD1->( dbSetOrder(1) )
      SD1->( dbSeek(xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA) )
      Do While !Eof() .and. xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA == SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA
         pBruto += ( SD1->D1_QUANT*SB1->B1_PesBru)                          //Peso bruto e liquido do produto
         pLiqui += ( SD1->D1_QUANT*SB1->B1_Peso   )          //Peso Liquido no produto
         nTotQuant += SD1->D1_QUANT
         SF4->( dbSeek(xFilial('SF4') + SD1->D1_TES) )
         nPos:= aScan(aMensF,SD1->D1_TES)
         If nPos == 0
            aadd(aMensF,SD1->D1_TES)
            cMensFis += AllTrim(Posicione("SF4",1,xFilial("SF4")+SD1->D1_TES,"F4_TXTNOTA"))
         Endif
         SD1->( dbSkip() )
      EndDo
      //ÃšÃ„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Â¿
      //Â³Volumes                                                                 Â³
      //Ã€Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã™
      If Len(aEspVol) > 0 //[nScan][2]
         If Empty( aEspVol[1][1] )
            cEspecie := "GRANEL" // Fixado por pedido da usuÃ¡ria Silvia
            aadd(aEspVol,{ cEspecie, nTotQuant , pLiqui , pBruto})
         EndIf
      Else
         cEspecie := "GRANEL" // Fixado por pedido da usuÃ¡ria Silvia
         aadd(aEspVol,{ cEspecie, nTotQuant , pLiqui , pBruto})
      EndIf
      If len(aNCM)>0
         cMensCli += "  CLASSIFICACAO FISCAL: "
         For n:= 1 to len(aNCM)
            If n == 1
               cMensCli += aNCM[n]
            Else
               cMensCli += ", "+aNCM[n]
            Endif
         Next n
      Endif
      //ÃšÃ„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Â¿
      //Â³Posiciona transportador                                                 Â³
      //Ã€Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã™
      If !Empty(SF1->F1_TRANSP)
         dbSelectArea("SA4")
         dbSetOrder(1)
         MsSeek(xFilial("SA4")+SF1->F1_TRANSP)
         aadd(aTransp,AllTrim(SA4->A4_CGC))
         aadd(aTransp,SA4->A4_NOME)
         aadd(aTransp,SA4->A4_INSEST)
         aadd(aTransp,SA4->A4_END)
         aadd(aTransp,SA4->A4_MUN)
         aadd(aTransp,Upper(SA4->A4_EST) )
      EndIf
   Endif
   cMensCli := NoAcen2( cMensCli )//novo 26/02/18
   // atualiza dados para o NFESEFAZ
   PARAMIXB[1]   := aProduto
   PARAMIXB[2]   := cMensCli
   PARAMIXB[3]   := cMensFis
   PARAMIXB[4]   := aDest
   PARAMIXB[5]   := aNota
   PARAMIXB[6]   := aInfoItem
   PARAMIXB[7]   := aDupl
   PARAMIXB[8]   := aTransp
   PARAMIXB[9]   := aEntrega
   PARAMIXB[10]  := aRetirada
   PARAMIXB[11]  := aVeiculo
   PARAMIXB[12]  := aReboque
   ///* vetores incluidos a mais no nfesefaz */
   //Ajustados conforme NFE - P12
   PARAMIXB[13] := aNfVincRur
   PARAMIXB[14] := aEspVol
   PARAMIXB[15] := aNfVinc
   PARAMIXB[16] := aDetPag   // nfe40
   PARAMIXB[17] := aObsCont  // nfe40
   RestArea( aAreaSF2 )
   RestArea( aAreaSD2 )
   RestArea( aAreaSF1 )
   RestArea( aAreaSD1 )
   RestArea( aAreaSF4 )
   RestArea( aArea )
Return( PARAMIXB )
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³MyGetEnd  ³ Autor ³ Liber De Esteban             ³ Data ³ 19/03/09 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Verifica se o participante e do DF, ou se tem um tipo de endereco ³±±
//±±³          ³ que nao se enquadra na regra padrao de preenchimento de endereco  ³±±
//±±³          ³ por exemplo: Enderecos de Area Rural (essa verificção e feita     ³±±
//±±³          ³ atraves do campo ENDNOT).                                         ³±±
//±±³          ³ Caso seja do DF, ou ENDNOT = 'S', somente ira retornar o campo    ³±±
//±±³          ³ Endereco (sem numero ou complemento). Caso contrario ira retornar ³±±
//±±³          ³ o padrao do FisGetEnd                                             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Obs.     ³ Esta funcao so pode ser usada quando ha um posicionamento de      ³±±
//±±³          ³ registro, pois será verificado o ENDNOT do registro corrente      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ SIGAFIS                                                           ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyGetEnd(cEndereco,cAlias)
   Local cCmpEndN := SubStr(cAlias,2,2)+"_ENDNOT"
   Local cCmpEst := SubStr(cAlias,2,2)+"_EST"
   Local aRet  := {"",0,"",""}
   //Campo ENDNOT indica que endereco participante mao esta no formato <logradouro>, <numero> <complemento>
   //Se tiver com 'S' somente o campo de logradouro sera atualizado (numero sera SN)
   If (&(cAlias+"->"+cCmpEst) == "DF") .Or. ((cAlias)->(FieldPos(cCmpEndN)) > 0 .And. &(cAlias+"->"+cCmpEndN) == "1")
      aRet[1] := cEndereco
      aRet[3] := "SN"
   Else
      aRet := FisGetEnd(cEndereco, (&(cAlias+"->"+cCmpEst)))
   EndIf
Return aRet
static FUNCTION NoAcen2(cString)
   Local cChar  := ""
   Local nX     := 0
   Local nY     := 0
   Local cVogal := "aeiouAEIOU"
   Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
   Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
   Local cTrema := "äëïöü"+"ÄËÏÖÜ"
   Local cCrase := "àèìòù"+"ÀÈÌÒÙ"
   Local cTio   := "ãõÃÕ"
   Local cCecid := "çÇ"
   Local cMaior := "&lt;"
   Local cMenor := "&gt;"
   Local cEstra := "&quot;"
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
   If cEstra$ cString //caracter novo
      cString := strTran( cString, cEstra, "" )
   EndIf
   cString := StrTran( cString, CRLF, " " )
Return cString
