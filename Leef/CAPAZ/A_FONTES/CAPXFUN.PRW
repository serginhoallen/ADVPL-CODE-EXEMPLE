//{IX} ================================================================================
//{IX} 000044 = User Function IPC5NUM()
//{IX} 000077 = User Function GatCodProd()
//{IX} 000131 = User Function GrvAA3()
//{IX} 000164 = User Function IPDSTAGE()
//{IX} 000179 = User Function GatAB9NomCli()
//{IX} 000194 = User Function VldAB9NUMOS()
//{IX} 000215 = User Function GatTotFat()
//{IX} 000218 = User Function VldPropCom()
//{IX} 000235 = User Function IPAB9Cap(cCampo)
//{IX} 000255 = User Function GatPrcProp()
//{IX} 000275 = User Function AB9SEQ()
//{IX} 000294 = User Function FILSERV()
//{IX} 000300 = User Function SeqReq()
//{IX} 000326 = User Function RetCbox(cCampo,cOpcao)
//{IX} 000356 = User Function AB8CPZ
//{IX} 000407 = Static Function FechaAb8
//{IX} ================================================================================
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³U_IPC5NUM ³ Autor ³ Expedito Mendonca Jr  ³ Data ³15/01/2015³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Inicializador padrao do campo C5_NUM. Utilizado para       ³±±
//±±³          ³ pegar uma numeracao sequencial alternativa, quando um      ³±±
//±±³          ³ pedido for gerado pela oportunidade de venda.              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ U_IPC5NUM()                                                ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ Nenhum                                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ NIL                                                        ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Especifico para o cliente Capaz                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³                          ULTIMAS ALTERACOES                           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³            ³        ³                                                 ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function IPC5NUM()
   Local cRet
   If Funname() == "FATA300"
      cRet := GetMV("ES_NUMSC5")
      PutMV("ES_NUMSC5",Soma1(cRet))
   Else
      cRet := GetSXENum("SC5","C5_NUM")
   Endif
Return cRet
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³U_GATCODP ³ Autor ³ Expedito Mendonca Jr  ³ Data ³04/03/2015³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Gatilho para preencher codigo do produto no cadsatro de    ³±±
//±±³          ³ produtos, a partir do grupo de produtos.                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ U_GATCODPROD()                                             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ Nenhum                                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ NIL                                                        ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Especifico para o cliente Capaz                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³                          ULTIMAS ALTERACOES                           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³            ³        ³                                                 ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function GatCodProd()
   Local cProxCod, cDigIni, cPrimCod
   Local cAreaAnt := Alias()
   If Left(M->B1_GRUPO,1) == "9"  // Servicos
      cDigIni := "1"
      cPrimCod := "100001"
   Else         // Demais produtos
      cDigIni := "0"
      cPrimCod := "000001"
   Endif
   // Seleciona o proximo codigo de produto
   cQuery := "SELECT MAX(B1_COD) MAXCOD"
   cQuery += " FROM " + RetSQLName("SB1") + " SB1"
   cQuery += " WHERE B1_FILIAL = '" + xFilial("SB1") + "'"
   cQuery += " AND LEN(RTRIM(B1_COD)) = 6"
   cQuery += " AND SUBSTRING(B1_COD,1,1) = '" + cDigIni + "'"
   cQuery += " AND SB1.D_E_L_E_T_ <> '*'"
   dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB",.F.,.T.)
   // Define o proximo codigo
   If Left(TRB->MAXCOD,1) == cDigIni
      cProxCod := Strzero( Val(TRB->MAXCOD)+ 1 , 6 )
   Else
      cProxCod := cPrimCod
   Endif
   TRB->(dbCloseArea())
   // Restaura o ambiente
   If !Empty(cAreaAnt)
      dbSelectArea(cAreaAnt)
   Endif
Return cProxCod
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡„o    ³U_GRVAA3  ³ Autor ³ Expedito Mendonca Jr  ³ Data ³24/03/2015³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡„o ³ Validacao do campo AB6_PROPCO, utilizado para gerar base   ³±±
//±±³          ³ de atendimento.                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ U_GRVAA3()                                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ Nenhum                                            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ .T.                                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ Generico                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³            ³        ³                                                 ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function GrvAA3()
   Local cAreaAnt := alias()
   Local aAreaAA3 := AA3->(Getarea())
   Local cProduto := PadR("100000",Len(SB1->B1_COD))
   Local cCodCli, cLoja
   // Codigo e loja do cliente
   cCodCli := M->AB6_CODCLI
   cLoja := M->AB6_LOJA
   // Se nao tiver preenchido o codigo e a loja, nao faz nada
   If Empty(cCodCli) .or. Empty(cLoja)
      Return .T.
   Endif
   // Se nao existir, cria base instalada
   dbSelectArea("AA3")
   dbSetOrder(1) // AA3_FILIAL+AA3_CODCLI+AA3_LOJA+AA3_CODPRO+AA3_NUMSER
   If !dbSeek(xFilial("AA3")+cCodCli+cLoja+cProduto,.F.)
      Reclock("AA3",.T.)
      AA3->AA3_FILIAL := xFilial("AA3")
      AA3->AA3_CODCLI := cCodCli
      AA3->AA3_LOJA   := cLoja
      AA3->AA3_CODPRO := cProduto
      AA3->AA3_NUMSER := cCodCli+cLoja
      AA3->AA3_DTVEND := dDatabase
      AA3->AA3_STATUS := "01"
      AA3->AA3_HORDIA := 8
      AA3->AA3_DIAOPE := 5
      MsUnlock()
   Endif
   // Restaura o ambiente
   Restarea(aAreaAA3)
   dbSelectArea(cAreaAnt)
Return .T.
// Inicializador padrao da descricao do estagio
User Function IPDSTAGE()
   Local cAreaAnt := alias()
   Local aAreaAC1 := AC1->(Getarea())
   Local aAreaAC2 := AC2->(Getarea())
   Local cDescEstagio
   dbSelectArea("AC2")
   dbSetOrder(1)  // AC2_FILIAL+AC2_PROVEN+AC2_STAGE
   dbSeek(xFilial("AC2")+M->AD1_PROVEN+AD1_STAGE,.F.)
   cDescEstagio := Trim(Posicione("AC1",1,xFilial("AC1")+AC2->AC2_PROVEN,"AC1_DESCRI"))+"/"+AC2->AC2_DESCRI
   // Restaura o ambiente
   Restarea(aAreaAC1)
   Restarea(aAreaAC2)
   dbSelectArea(cAreaAnt)
Return cDescEstagio
// Gatilho para preencher nome do cliente na AB9
User Function GatAB9NomCli()
   Local cAreaAnt := alias()
   Local aAreaAB6 := AB6->(Getarea())
   Local aAreaSA1 := SA1->(Getarea())
   Local cNomCli
   dbSelectArea("AB6")
   dbSetOrder(1)  // AB6_FILIAL+AB6_NUMOS
   dbSeek(xFilial("AB6")+Left(M->AB9_NUMOS,6),.F.)
   cNomCli := POSICIONE("SA1",1,XFILIAL("SA1")+AB6->AB6_CODCLI+AB6->AB6_LOJA,"A1_NOME")
   // Restaura o ambiente
   Restarea(aAreaAB6)
   Restarea(aAreaSA1)
   dbSelectArea(cAreaAnt)
Return cNomCli
// Validacao do campo AB9_NUMOS para buscar dados das prospostas
User Function VldAB9NUMOS()
   Local lRet := .T.
   Local cAreaAnt := alias()
   Local aAreaAB6 := AB6->(Getarea())
   Local aAreaADY := ADY->(Getarea())
   dbSelectArea("AB6")
   dbSetOrder(1)  // AB6_FILIAL+AB6_NUMOS
   dbSeek(xFilial("AB6")+Left(M->AB9_NUMOS,6),.F.)
   dbSelectArea("ADY")
   dbOrderNickName("PROP_REVIS")  // ADY_FILIAL+ADY_PROPOS+ADY_PREVIS
   dbSeek(xFilial("ADY")+AB6->AB6_PROPCO+AB6->AB6_REVPRO,.F.)
   M->AB9_PHE1 := ADY->ADY_PHE1
   M->AB9_PHE2 := ADY->ADY_PHE2
   M->AB9_PADNOT := ADY->ADY_PADNOT
   M->AB9_QTHODI := ADY->ADY_QTHODI
   // Restaura o ambiente
   Restarea(aAreaAB6)
   Restarea(aAreaADY)
   dbSelectArea(cAreaAnt)
Return lRet
// Gatilho para calcular a quantidade de horas faturas no atendimento da OS
User Function GatTotFat()
Return IntToHora(SubtHoras(M->AB9_DTINI,M->AB9_HRINI,M->AB9_DTFIM,M->AB9_HRFIM)+HoraToInt(M->AB9_TRASLA)-HoraToInt(M->AB9_INT))
// Funcao para validacao da proposta comercial na tela de Ordem de Servico
User Function VldPropCom()
   Local cAreaAnt := alias()
   Local aAreaAB8 := AB8->(Getarea())
   Local lRet
   dbSelectArea("AB8")
   dbSetOrder(1) // AB8_FILIAL+AB8_NUMOS+AB8_ITEM+AB8_SUBITE
   If dbSeek(xFilial("AB8")+M->AB6_NUMOS,.F.)
      lRet := .F.
      Alert("Nao é permitido alterar a proposta comercial caso haja apontamento para a OS")
   Else
      lRet := .T.
   Endif
   // Restaura o ambiente
   Restarea(aAreaAB8)
   dbSelectArea(cAreaAnt)
Return lRet
// Inicializador padrao dos campos virtuais especificos do atendimento da OS
User Function IPAB9Cap(cCampo)
   Local nRet
   Local cAreaAnt := alias()
   Local aAreaAB6 := AB6->(Getarea())
   Local aAreaADY := ADY->(Getarea())
   Private cCpoTab
   dbSelectArea("AB6")
   dbSetOrder(1)  // AB6_FILIAL+AB6_NUMOS
   dbSeek(xFilial("AB6")+Left(AB9->AB9_NUMOS,6),.F.)
   dbSelectArea("ADY")
   dbOrderNickName("PROP_REVIS")  // ADY_FILIAL+ADY_PROPOS+ADY_PREVIS
   dbSeek(xFilial("ADY")+AB6->AB6_PROPCO+AB6->AB6_REVPRO,.F.)
   cCpoTab := "ADY->"+cCampo
   nRet := &cCpoTab
   // Restaura o ambiente
   Restarea(aAreaAB6)
   Restarea(aAreaADY)
   dbSelectArea(cAreaAnt)
Return nRet
// Funcao para criar gatilho para atualizar no apontamento da OS o preco da proposta comercial
User Function GatPrcProp()
   Local cAreaAnt := alias()
   Local aAreaADZ := ADZ->(Getarea())
   Local nPrcProp := 0
   dbSelectArea("ADZ")
   dbSetOrder(3) // ADZ_FILIAL+ADZ_PROPOS+ADZ_REVISA+ADZ_FOLDER+ADZ_ITEM
   dbSeek(xFilial("ADZ")+M->AB6_PROPCO+M->AB6_REVPRO,.F.)
   Do While ADZ->ADZ_FILIAL+ADZ->ADZ_PROPOS+ADZ->ADZ_REVISA == xFilial("ADZ")+M->AB6_PROPCO+M->AB6_REVPRO .and. !Eof()
      If ADZ->ADZ_PRODUT == M->AB8_CODPRO
         nPrcProp := ADZ->ADZ_PRCVEN
         Exit
      Endif
      dbSelectArea("ADZ")
      dbSkip()
   Enddo
   // Restaura o ambiente
   Restarea(aAreaADZ)
   dbSelectArea(cAreaAnt)
Return nPrcProp
// Validacao do campo AB9_CODTEC para preencher a sequencia da OS
User Function AB9SEQ()
   Local cAreaAnt := alias()
   Local aAreaAB9 := AB9->(Getarea())
   dbSelectArea("AB9")
   dbSetOrder(1)  // AB9_FILIAL+AB9_NUMOS+AB9_CODTEC+AB9_SEQ
   dbSeek(xFilial("AB9")+M->AB9_NUMOS+M->AB9_CODTEC+"ZZ",.T.)
   dbSkip(-1)
   If AB9->AB9_FILIAL+AB9->AB9_NUMOS+AB9->AB9_CODTEC == xFilial("AB9")+M->AB9_NUMOS+M->AB9_CODTEC
      M->AB9_SEQ := Soma1(AB9->AB9_SEQ)
   Else
      M->AB9_SEQ := "01"
   Endif
   Restarea(aAreaAB9)
   dbSelectArea(cAreaAnt)
Return .T.
//User Function PONM010()
//alert("ponm010")
//Return NIL
// Filtro da consulta SXB de servicos na tela de ordem de servicos (AB8_CODPRO)
User Function FILSERV()
   Local lRet
   ADZ->( dbOrderNickName("PRODUTO") )  // ADZ_FILIAL+ADZ_PROPOS+ADZ_REVISA+ADZ_PRODUT
   lRet := ADZ->( dbSeek(XFILIAL("ADZ")+M->AB6_PROPCO+M->AB6_REVPRO+SB1->B1_COD , .F. ) )
Return lRet .or. SB1->B1_TIPO = "RD"
// Retornar o proximo numero sequencial na tela de requisicao da OS
User Function SeqReq()
   Local cAreaAnt := Alias()
   Local aAreaABF := ABF->(Getarea())
   Local cRet := "01"
   dbSelectArea("ABF")
   dbSetOrder(1)   // ABF_FILIAL+ABF_NUMOS+ABF_ITEMOS+ABF_SEQRC
   dbSeek(xFilial("ABF")+M->ABF_NUMOS+M->ABF_ITEMOS+"99",.T.)
   dbSkip(-1)
   If ABF->ABF_FILIAL+ABF->ABF_NUMOS+ABF->ABF_ITEMOS == xFilial("ABF")+M->ABF_NUMOS+M->ABF_ITEMOS .and. !Bof()
      cRet := Soma1(ABF->ABF_SEQRC)
   Endif
   // Restaura o ambiente
   Restarea(aAreaABF)
   dbSelectArea(cAreaAnt)
Return cRet
///*
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºFun‡„o    ³ RetCbox  º Autor ³Jeferson Dambros    º Data ³   Abr/2014  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescri‡„o ³ Retorna o conteudo do campo Combo Box.                     º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ DELM801                                                    º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//*/
User Function RetCbox(cCampo,cOpcao)
   Local cDescri  := ""
   Local cBox  := ""
   Local aBox  := {}
   Local nPosicao1 := 0
   Local nPosicao2 := 0
   Local cElem1   := ""
   Local cElem2  := ""
   Local cDescCpo := ""
   Local nScan  := 0
   dbSelectArea("SX3")
   dbSetOrder(2)
   If MsSeek(cCampo)
      cBox  := SX3->X3_CBOX
      While ( !Empty(cBox) )
         nPosicao1 := At(";",cBox)
         If ( nPosicao1 == 0 )
            nPosicao1 := Len(cBox)+1
         EndIf
         nPosicao2  := At("=",cBox)
         cElem1   := SubStr(cBox,1,nPosicao2-1)
         cElem2   := SubStr(cBox,nPosicao2+1,nPosicao1-nPosicao2-1)
         aAdd(aBox,{cElem1,Upper(cElem2)})
         cBox := SubStr(cBox,nPosicao1+1)
      EndDo
   EndIf
   If ( nScan := aScan ( aBox, { |x| x[1] == cOpcao } )  ) > 0
      cDescCpo := aBox[nScan,2]
   EndIf
Return(cDescCpo)
User Function AB8CPZ
   // Leef Tecnologia - Paulo Machado - 19/09/18
   // consulta utilizada no F3 do campo AB9_SRVCAP
   // ------------------------------------------
   Local cQuery
   Private b8Area:=getarea()
   if Select("ZB8T")
      dbselectarea("ZB8T")
      dbclosearea()
   endif       
   cQuery:="SELECT AB8_FILIAL, AB8_ITEM, AB8_NUMOS, AB8_CODPRO, B1_DESCEST FROM AB8010 B8"
   cQuery+=" LEFT JOIN SB1010 B1"
   cQuery+=" ON (B1_FILIAL='"+xFilial("SB1")+"' AND AB8_CODPRO=B1_COD)"
   cQuery+=" WHERE B8.D_E_L_E_T_=' ' AND AB8_FILIAL='"+AB9->AB9_FILIAL+"'"
   cQuery+=" AND AB8_NUMOS+AB8_ITEM='"+M->AB9_NUMOS+"'"
   cQuery+=" AND B1.D_E_L_E_T_=' '"
   cQuery+=" GROUP BY AB8_FILIAL, AB8_ITEM, AB8_NUMOS, AB8_CODPRO, B1_DESCEST"
   cQuery+=" ORDER BY B1_DESCEST"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"ZB8Q",.T.,.T.)
   aStru := {}
   AADD(aStru,{ "FILIAL", "C",  LEN(AB8->AB8_FILIAL), 0})
   AADD(aStru,{ "NUMOS" , "C",  LEN(AB8->AB8_NUMOS), 0})
   AADD(aStru,{ "ITEM"  , "C",  LEN(AB8->AB8_ITEM), 0})
   AADD(aStru,{ "CODIGO", "C",  LEN(AB8->AB8_CODPRO), 0})
   AADD(aStru,{ "DESCRI", "C",  LEN(SB1->B1_DESCEST), 0})
   cArqTrab := CriaTrab(aStru, .T.)
   dbUseArea(.t., "DBFCDX", cArqTrab, "ZB8T", .F., .F.)
   DbSelectArea("ZB8Q")
   dbgotop()
   do while !eof()
      DbSelectArea("ZB8T")
      reclock("ZB8T",.t.)
      zb8t->filial:=zb8q->ab8_filial
      zb8t->numos :=zb8q->ab8_numos
      zb8t->item  :=zb8q->ab8_item
      zb8t->codigo:=zb8q->ab8_codpro
      zb8t->descri:=zb8q->b1_descest
      msunlock()
      DbSelectArea("ZB8Q")
      dbskip()
   enddo
   DbSelectArea("ZB8Q")
   dbclosearea()
   DbSelectArea("ZB8T")
   dbgotop()
   SetPrvt("oDlg1","oBrw1","oBtn1")  
   oDlg1:= MSDialog():New( 244,256,630,1174,"Serviços Capaz",,,.F.,,,,,,.T.,,,.T. )                  //          a   l
   oBrw1:= MsSelect():New( "ZB8T","","",{{"NUMOS","","O.S.",""},{"CODIGO","","Codigo",""},{"DESCRI","","Descricao",""}},.F.,,{004,004,160,452},,, oDlg1 )
   oBtn1:= TButton():New( 168,208,"OK",oDlg1,{||FechaAb8()},037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
Return .T.
Static Function FechaAb8
   // Leef Tecnologia - Paulo Machado - 19/09/18
   // antes de sair posiciono o ponteiro em AB8
   DbSelectArea("AB8")
   dbsetorder(5)  // filial+numos+item+codpro
   dbseek(zb8t->filial+zb8t->numos+zb8t->item+zb8t->codigo)
   if !found()
      alert("Erro no posicionamento em AB8")
      alert(zb8t->filial+zb8t->numos+zb8t->item+zb8t->codigo)
   endif
   restarea(b8Area)
   oDlg1:End()
RETURN .T.
//****************************************************