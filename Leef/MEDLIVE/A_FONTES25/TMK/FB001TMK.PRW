//{IX} ================================================================================
//{IX} 000024 = User Function FB001TMK(cAtend ,cCliente ,cLoja ,cCodCont ,cCodOper)
//{IX} ================================================================================
#Include 'Protheus.ch'
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ FB001TMK   Autor ³ Mauricio C.Dani            ³ Data ³ 23/09/14   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ³ TRS              ³ Contato ³ mauricio.dani@totvs.com.br           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Rotina para Consulta Ultimas Negociações.                         ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ³  Data   ³ Manutencao Efetuada                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Lucas    ³ 7/10/14 ³ Adicionado condição para origem da execução             ³±±
//±±³ Machado  ³ 10/07/20³ compatibilizado com chamada pelo T1                     ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FB001TMK(cAtend ,cCliente ,cLoja ,cCodCont ,cCodOper)
   Local aTRB       := GetArea()
   Local cGrupo   := ''
   Local cLocal      := ''
   Local cNomeAlter
   Local nSaldo     := 0
   Local nReserva   := 0
   Local nPedVen    := 0
   Local nSalPedi   := 0
   Local nAtu       := 0
   Local nEmp       := 0
   Local aYesFields := {}
   Local aCpos   := {}
   Local nPProd     := 0
   Local nPLocal    := 0
   Local cProduto   := ""
   Local cDatIni    := DtoS(MsDate() - 730)
   Local nPosAnt    := 0
   Local _aHeader   := {}
   LOCAL _X:=0
   Private _aCols      := {}
   SF2->(dbSetOrder(1))
   SC5->(dbSetOrder(1))
   SD2->(dbSetOrder(1))
   SC6->(dbSetOrder(1))
   ///////////////////////////////////////
   // Condição de fonte de origem
   If FunName() == "FATA210"
      nPProd     := GDFieldPos("C6_PRODUTO")
      nPLocal    := GDFieldPos("C6_LOCAL")
      cProduto   := GDFieldGet("C6_PRODUTO")
   elseif FunName() == "FB501TMK"
      aCols        := _oGdSB1:aArray
      aHeader      := _oGdSB1:aHeaders
      n            := _oGdSB1:nAT
      //ALERT(SB1->B1_COD)
      nPProd     := 2
      nPLocal    := 0
      cProduto   := SB1->B1_COD
   ElseIf FunName() == "FB108FAT" .or. FUNNAME()=="T1" .OR. FunName() == "FA108FAT"
      nPProd     := GDFieldPos("Z8_PROD")
      // nPLocal    := GDFieldPos("UB_LOCAL")
      cProduto   := aCols[oGridIt:nAt, nPProd]
   Else
      nPProd     := GDFieldPos("UB_PRODUTO")
      nPLocal    := GDFieldPos("UB_LOCAL")
      cProduto   := GDFieldGet("UB_PRODUTO")
   EndIf
   DEFINE MSDIALOG oDlg FROM 23,181 TO 402,1133 TITLE ("Caracteristicas do produto") PIXEL //"Caracteristicas do produto" 370/410
   aYesFields   := {"F2_EMISSAO","F2_COND","E4_DESCRI","D2_PRUNIT","D2_PRCVEN","D2_QUANT","D2_TOTAL"}
   // monta o _aHeader com campos de tabelas diferentes
   aCpos := {"F2_EMISSAO","F2_COND"}
   aAux := U_GeraHead ("SF2",.T.,,aCpos,.T.)
   For _x:=1 to len(aAux)
      aADD(_aHeader, aAux[_x])
   Next
   aCpos := {"E4_DESCRI"}
   aAux := U_GeraHead ("SE4",.T.,,aCpos,.T.)
   For _x:=1 to len(aAux)
      aADD(_aHeader, aAux[_x])
   Next
   aCpos := {"D2_PRUNIT"}
   aAux := U_GeraHead ("SD2",.T.,,aCpos,.T.)
   For _x:=1 to len(aAux)
      aADD(_aHeader, aAux[_x])
   Next
   aCpos := {"D2_PRCVEN","D2_QUANT","D2_TOTAL"}
   aAux := U_GeraHead ("SD2",.T.,,aCpos,.T.)
   For _x:=1 to len(aAux)
      aADD(_aHeader, aAux[_x])
   Next
   cQuery  = ""
   cQuery += "SELECT SF2.F2_EMISSAO,SF2.F2_COND,SE4.E4_DESCRI,SD2.D2_PRUNIT,SD2.D2_PRCVEN,SD2.D2_QUANT,SD2.D2_TOTAL "
   cQuery += "FROM " + RetSqlName("SD2") + " SD2 "
   cQuery += " INNER JOIN " + RetSqlName("SF2") + " SF2 "
   cQuery += "  ON D2_DOC = F2_DOC "
   cQuery += "  AND D2_SERIE = F2_SERIE "
   cQuery += "  AND SF2.D_E_L_E_T_ <> '*' "
   cQuery += "  AND F2_FILIAL = D2_FILIAL "
   cQuery += " INNER JOIN " + RetSqlName("SC6") + " SC6 "
   cQuery += "  ON C6_NUM = D2_PEDIDO "
   cQuery += "  AND C6_ITEM = D2_ITEMPV "
   cQuery += "  AND SC6.D_E_L_E_T_ <> '*' "
   cQuery += "  AND C6_FILIAL = D2_FILIAL "
   cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 "
   cQuery += "  ON D2_COD = B1_COD "
   cQuery += "  AND SB1.D_E_L_E_T_ <> '*' "
   cQuery += "  AND B1_FILIAL = '"+xFilial("SB1")+"'"
   cQuery += " INNER JOIN " + RetSqlName("SC5") + " SC5 "
   cQuery += "  ON C5_NUM = D2_PEDIDO "
   cQuery += "  AND SC5.D_E_L_E_T_ <> '*' "
   cQuery += "  AND C5_FILIAL = D2_FILIAL "
   cQuery += " INNER JOIN " + RetSqlName("SE4") + " SE4 "
   cQuery += "  ON F2_COND = E4_CODIGO "
   cQuery += "  AND SE4.D_E_L_E_T_ <> '*' "
   cQuery += "  AND E4_FILIAL = '"+xFilial("SE4")+"'"
   cQuery += "WHERE SD2.D_E_L_E_T_ <> '*' "
   cQuery += "   AND D2_FILIAL = '" + xFilial("SD2") + " ' "
   cQuery += "   AND D2_COD = '" + cProduto + "' "
   cQuery += "   AND D2_CLIENTE = '" + cCliente +"' "
   cQuery += "   AND D2_LOJA  = '" + cLoja + "' "
   cQuery += "   AND D2_EMISSAO >= '" + cDatIni + "' "
   cQuery += "   ORDER BY F2_EMISSAO DESC "
   cQuery := ChangeQuery(cQuery)
   if select("TRBMK")>0
      TRBMK->(dbCloseArea())
   endif
   //MemoWrite("C:\temp\FB001TMK.txt", cQuery)
   dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBMK", .F., .T.)
   dbSelectArea("TRBMK")
   //Transorma o campo em Data.
   TCSetField("TRBMK","F2_EMISSAO","D")
   TRBMK->(dbGoTop())
   If !TRBMK->(EoF())
      While !TRBMK->(EoF())
         AADD(_aCols,{TRBMK->F2_EMISSAO,TRBMK->F2_COND,TRBMK->E4_DESCRI,TRBMK->D2_PRUNIT,TRBMK->D2_PRCVEN,TRBMK->D2_QUANT,TRBMK->D2_TOTAL,.F.})
         TRBMK->(dBSkip())
      EndDo
      //caso não crie uma tabela, adiciona uma linha no acols para não trazer informações.
   Else
      AADD(_aCols,{CtoD(""),"","",0,0,0,0,.F.})
   EndIf
   _oGetDados   := MsNewGetDados():New(50,5,150,475,0,,,,aYesFields,,,,,,oDlg,_aHeader,_aCols)
   If nPLocal > 0
      cLocal := aCols[n][nPLocal]
   Endif
   If Empty(cProduto)
      Help(" ",1,"SEM PRODUT" )
      Return
   Endif
   DbSelectArea("SB1")
   DbSetOrder(1)
   If DbSeek(xFilial("SB1") + cProduto)
      cGrupo := SB1->B1_GRUPO
      If Empty(cLocal)
         cLocal := RetFldProd(SB1->B1_COD,"B1_LOCPAD")
      Endif
      nPosAnt := Recno()
      If DbSeek(xFilial("SB1")+SB1->B1_ALTER)
         cNomeAlter := AllTrim(B1_COD + " - "+ AllTrim(B1_DESC))
      Endif
   Endif
   DbSelectArea("SB2")
   DbSetOrder(1)
   If DbSeek(xFilial("SB2") + cProduto + cLocal)
      nAtu    := B2_QATU
      nPedVen := B2_QPEDVEN
      nEmp    := B2_QEMP
      nSalPedi:= B2_SALPEDI
      nReserva:= B2_RESERVA
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Compatibilizacao com o SIGAFAT - Tecla F4 Visualizacao do estoque³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      nSaldo  := SaldoSb2(,GetNewPar("MV_QEMPV",.T.))
   Endif
   DbSelectArea("SB5")
   DbSeek(xFilial("SB5") + cProduto)
   DbSelectArea("SX3")
   DbSetOrder(2)
   If DbSeek("B2_QATU")
      cPictSB2 := SX3->(X3_PICTURE)
   Endif
   DbSelectArea("SX5")
   DbSetOrder(1)
   If DbSeek(xFilial("SX5")+"03"+cGrupo)
      cGrupo := X5DESCRI()
   Endif
   DbSelectArea("SB1")
   DbGoto(nPosAnt)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Dados das caracteristicas do produto                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   @06,02 TO 43,470 LABEL ("Dados do Produto") OF oDlg PIXEL COLOR CLR_BLUE //Dados do Produto
   @13,04  SAY ("Código") SIZE  21,7 OF oDlg PIXEL //"C¢digo"
   @13,29  SAY SB1->B1_COD SIZE  49,8 OF oDlg PIXEL COLOR CLR_BLUE
   @13,75  SAY ("Descrição") SIZE  32, 7 OF oDlg PIXEL //"Descri‡„o"
   @13,105 SAY SB1->B1_DESC SIZE 140, 8 OF oDlg PIXEL COLOR CLR_BLUE
   @23,04  SAY ("Unidade") SIZE  20,7 OF oDlg PIXEL //"Unidade"
   @23,33  SAY SB1->B1_UM SIZE  10,8 OF oDlg PIXEL COLOR CLR_BLUE
   @23,75 SAY ("Grupo") SIZE  18,7 OF oDlg PIXEL //"Grupo"
   @23,100 SAY cGrupo SIZE 40,8 OF oDlg PIXEL COLOR CLR_BLUE
   @23,120 SAY ("Qtd. Embalagem") SIZE  70,7 OF oDlg PIXEL //"Qtd. Embalagem"
   @23,160 SAY Transform(SB1->B1_QE,PesqPict("SB1","B1_QE")) SIZE  35,7 OF oDlg PIXEL COLOR CLR_BLUE
   // Adicionado por Felipe S. Raota - 12/01/2014
   @33,04  SAY ("NCM") SIZE  20,7 OF oDlg PIXEL
   @33,33  SAY SB1->B1_POSIPI SIZE  50,8 OF oDlg PIXEL COLOR CLR_BLUE
   @33,75 SAY ("Aliq. IPI") SIZE  18,7 OF oDlg PIXEL
   @33,100 SAY Transform(SB1->B1_IPI,PesqPict("SB1","B1_IPI")) SIZE 40,8 OF oDlg PIXEL COLOR CLR_BLUE
   // Adicionado por Lucas Maffazioli - 31/03/2015
   @33,120 SAY ("Grupo Trib.") SIZE  70,7 OF oDlg PIXEL
   @33,173 SAY Transform(SB1->B1_GRTRIB,PesqPict("SB1","B1_GRTRIB")) SIZE 40,8 OF oDlg PIXEL COLOR CLR_BLUE
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Saldo do estoque do produto                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   @153,02 TO 188,400 LABEL ("Estoque") OF oDlg PIXEL COLOR CLR_BLUE  // Estoque
   @158, 04 SAY ("Ped. Abertos") SIZE  33, 7 OF oDlg PIXEL //"Ped. Abertos"
   @158, 42 SAY Transform(nPedVen,cPictSB2) SIZE 40, 7 OF oDlg PIXEL COLOR CLR_BLUE
   @168, 04 SAY ("a Entrar") SIZE  33, 7 OF oDlg PIXEL //"a Entrar"
   @168, 42 SAY Transform(nSalPedi,"@E 999,999,999.99") SIZE 40, 7 OF oDlg PIXEL COLOR CLR_BLUE
   @158,155 SAY ("Atual") SIZE  33, 7 OF oDlg PIXEL //"Atual"
   @158,175 SAY Transform(nAtu,"@E 999,999,999.99") SIZE 40, 7 OF oDlg PIXEL COLOR CLR_BLUE
   @158, 93 SAY ("Empenho") SIZE  33, 7 OF oDlg PIXEL //"Empenho"
   @158,115 SAY Transform(nEmp,"@E 999,999,999.99") SIZE 40, 7 OF oDlg PIXEL COLOR CLR_BLUE
   @168, 93 SAY ("Reservado") SIZE  33, 7 OF oDlg PIXEL //"Reservado"
   @168,115 SAY Transform(nReserva,"@E 999,999,999.99") SIZE 40, 7 OF oDlg PIXEL COLOR CLR_BLUE
   @168,155 SAY ("Disponível") SIZE  33, 7 OF oDlg PIXEL //"Dispon¡vel"
   @168,175 SAY Transform(nSaldo,"@E 999,999,999.99") SIZE 40, 7 OF oDlg PIXEL COLOR CLR_BLUE
   @173,420 BUTTON "OK" SIZE 50,15 OF oDlg PIXEL ACTION (lRet := .T.,oDlg:End())
   ACTIVATE MSDIALOG oDlg CENTER
   TRBMK->(dBCloseArea())
   restArea(aTRB)
Return
