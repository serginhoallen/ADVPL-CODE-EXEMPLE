//{HT} ================================================================================
//{HT} 000006 = USER FUNCTION C7NUM
//{HT} 000052 = User Function HELP010()
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
USER FUNCTION C7NUM
   //=====================================================//
   //NOMEAR: SC7.PRW
   //NOMEFU: C7NUM
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   local minharea:=getarea()
   cQuery :="SELECT MAX(C7_NUM) C7_NUM"
   cQuery +=" FROM SC7010 WHERE C7_FILIAL='"+xfilial("SC7")+"' AND D_E_L_E_T_=' ' "
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TC7",.T.,.T.)
   dbgotop()
   nret:=padl(val(TC7->C7_NUM)+1,6,"0")
   DBCLOSEAREA()
   restarea(minharea)
RETURN NRET
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ HELP010  ³ Autor ³ Fabio Briddi          ³ Data ³06/05/2009³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Locacao   ³ Sigasul          ³Contato ³ sigapoa.suporte@totvs.com.br   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Gatilho Campo C7_QUANT (Quantidade - Autorizacao Entrega)  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ Nenhum                                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Retorno   ³ Novo Conteudo C7_QUANT - Quantidade Corrigida              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Aplicacao ³ Compras                                                    ³±±
//±±³          ³ Aplica Formulas do Produto para Correcao da Quantidade     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Helmut                                                     ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³              ³  /  /  ³      ³                                        ³±±
//±±³              ³  /  /  ³      ³                                        ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function HELP010()
   //=====================================================//
   //NOMEAR: SC7.PRW
   //NOMEFU: HELP010()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Salvo a Area Geral e as Areas que serao movimentadas ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Local aArea      := GetArea()
   Local aAreaSB1   := SB1->(GetArea())
   // Variaveis Locais da Funcao
   Local cVar       := ""
   Local aDescontos := {}
   Local cTipoForn := Posicione("SA2",1,xFilial("SA2")+cCodFor+cLojFor,"A2_TIPO")
   For x := 1 To Len(aHeader)
      cVar := "nPos"+AllTrim(SubStr(aHeader[x,02],4))
      Private &cVar := x
   Next
   aCols := oGetDados1:aCols
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciono no SB1 (Cadastro de Produtos           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   SB1->(DbSetOrder(1)) ; SB1->(DbSeek(xFilial("SB1")+cProduto))
   For x := 1 To Len(aCols)
      nMedicao := aCols[x,nPosMedicao]   //-- Pego a Medicao do Item do Desconto (Digitado).
      DbSelectArea("SZ6") ; DBOrderNickname("SZ601")
      If SZ6->(DbSeek(xFilial("SZ6")+cProduto+aCols[x,nPosItem]))
         Do While !EOF() .And. SZ6->Z6_FILIAL + SZ6->Z6_PRODUTO + SZ6->Z6_ITEM = ;
            xFilial("SZ6") + cProduto        + aCols[x,nPosItem]
            If !Empty(SZ6->Z6_TITULO)
               nFator  := SZ6->Z6_FATOR
               nDesconta := 0
               nIndice  := 0
               If SZ6->Z6_TABELA = "1"
                  DbSelectArea("SZ7") ; DBOrderNickname("SZ701")
                  If SZ7->(DbSeek(xFilial("SZ7")+cProduto+aCols[x,nPosItem]))
                     Do While !EOF() .And. SZ7->Z7_FILIAL + SZ7->Z7_PRODUTO + SZ7->Z7_DSCIT = ;
                        xFilial("SZ7") + cProduto        + aCols[x,nPosItem]
                        If aCols[x,nPosMedicao] >= SZ7->Z7_DAMED .And.;
                           aCols[x,nPosMedicao] <= SZ7->Z7_ATEMED
                           nIndice := SZ7->Z7_DESCONT
                           //        ALERT("Indice SZ7:" + Str(nIndice))
                           Exit
                        EndIf
                        DbSkip()
                     EndDo
                  EndIf
               Else
                  If DbSelectArea("SZ8") ; DBOrderNickname("SZ801")

                     If  SZ8->Z8_MODO = "1"
                        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                        //³Se o Modo de Aplicacao do Acerto for igual a 1 (==):³
                        //³Desconta a Tolerancia do Contrato.                  ³
                        //³Ex.: Tolerancia Contrato.: 13,0%                    ³
                        //³     Vlr Apurado.........: 14,5%                    ³
                        //³     Desconta............: 13,0%                    ³
                        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                        nDesconta := SZ8->Z8_TOLERAN
                     ElseIf SZ8->Z8_MODO = "2"
                        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                        //³Se o Modo de Aplicacao do Acerto for igual a 2 (>T):³
                        //³Desconta a Diferenca entre o Valor Apurado e a      ³
                        //³Tolerancia do Contrato                              ³
                        //³Ex.: Tolerancia Contrato.: 13,0%                    ³
                        //³     Vlr Apurado.........: 14,5%                    ³
                        //³     Desconta............:  1,5%                    ³
                        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                        If nMedicao > SZ8->Z8_TOLERAN
                           nDesconta := (nMedicao - SZ8->Z8_TOLERAN)
                        EndIf
                     ElseIf SZ8->Z8_MODO = "3"
                        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                        //³Se o Modo de Aplicacao do Acerto for igual a 3 (T>):³
                        //³Desconta o Maior Valor entre o Valor Apurado e a    ³
                        //³Tolerancia do Contrato                              ³
                        //³Ex.: Tolerancia Contrato.: 13,0%                    ³
                        //³     Vlr Apurado.........: 14,5%                    ³
                        //³     Desconta............: 14,5%                    ³
                        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                        nDesconta := Max(nMedicao,SZ8->Z8_TOLERAN)
                     EndIf
                     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                     //³Multiplica o Percentual a ser Descontado pelo       ³
                     //³Fator de Multiplicacao do Produto, especie de Multa,³
                     //³deve ser pelo menos 1,0 no cadastro.                ³
                     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                     nIndice := (nDesconta * nFator)
                     //      ALERT("Fator:" + Str(nFator))
                     //      ALERT("desconta:" + Str(nDesconta))
                  ELSE
                     Alert("A tabela de descontos no contrato não foi gravada.")
                  EndIf
               EndIf
               AAdd(aDescontos,{SZ6->Z6_ITEM,SZ6->Z6_TITULO,SZ6->Z6_TABELA,SZ6->Z6_FBASE,SZ6->Z6_FORMULA,nIndice,0})
            EndIf
            DbSelectArea("SZ6") ; DBOrderNickname("SZ601")
            DbSkip()
         EndDo
      EndIf
   Next
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Variaveis Disponibilizadas para Uso nos Campos Formula:                                      ³
   //³                                                                                              ³
   //³ nBase....: Valor da Base para o desconto.                                                    ³
   //³            E atualizada antes da execucao da Formula do Desconto em cada Item de Desconto.   ³
   //³                                                                                              ³
   //³ nIndice..: Indice a ser aplicado no Desconto. Pelas Regras do Produto e/ou Contrato.         ³
   //³            E atualizada antes da execucao da Formula do Desconto em cada Item de Desconto.   ³
   //³                                                                                              ³
   //³ nQtdeCorr: Valor do Peso do Produto Corrigido.                                               ³
   //³            E atualizada apos a execucao da Formula do Desconto em cada Item de Desconto.     ³
   //³                                                                                              ³
   //³ nQtdeOrig: Valor do Peso do Produto Original. Informado no Item da Autorizacao de Entrega.   ³
   //³                                                                                              ³
   //³ nTotDsc..: Valor Total dos Descontos.                                                        ³
   //³            E atualizada apos a execucao da Formula do Desconto em cada Item de Desconto.     ³
   //³                                                                                              ³
   //³ nDsc??...: Valor do Desconto do Item. (?? posicao do Item que se faz referencia (de 01 a 10))³
   //³            E atualizada apos a execucao da Formula do Item de Desconto representado no ??.   ³
   //³                                                                                              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Private nBase := nIndice := nQtdeCorr  := nQtdeOrig := nTotDsc := 0
   For x := 1 To Len(aCols)
      cVar := "nDsc"+StrZero(x,02)
      Private &cVar := 0
   Next
   Private nDsc01 := nIndice := nQtdeCorr  := nQtdeOrig := nTotDsc := 0
   nQtdeCorr := nQtdeOrig := _aCols2[_n2,nPosQtdEnt]
   For x := 1 To Len(aCols)
      nBase     := &(aDescontos[x,04])  //-- Aplica a Formula da Base para o Desconto
      aCols[x,nPosIndApl]  := aDescontos[x,06]  //-- Carrega o Indice a ser aplicado no aCols
      nIndice     := aDescontos[x,06]  //-- Carrega o Indice a ser aplicado no Variavel da Formula
      aCols[x,nPosDescont] := &(aDescontos[x,05])  //-- Aplica a Formula do Desconto
      nDsc&(StrZero(x,2))  := aCols[x,nPosDescont] //-- Valor do Desconto apurado com Aplicacao da Formula
      nQtdeCorr    -= nDsc&(StrZero(x,2))  //-- Atualiza a Qtde
      nTotDsc     += nDsc&(StrZero(x,2))  //-- Atualiza a Total de Descontos
   Next
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Atualizo o Conteudo dos Campos com Quantidade e Total   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If  cTipoForn = "J"
      _aCols2[_n2,nPosQtdCor] := nQtdeCorr //-- Atualiza Quantidade Corrigida no Quantidade do aCols
      M->C7_QTDCOR   := nQtdeCorr //-- Atualiza Quantidade Corrigida no Quantidade do aCols
   Else
      _aCols2[_n2,nPosQtdCor] := nQtdeCorr //-- Atualiza Quantidade Corrigida no Quantidade do aCols
      _aCols2[_n2,nPosQuant] := nQtdeCorr //-- Atualiza Quantidade Corrigida no Quantidade do aCols
      _aCols2[_n2,nPosTotal] := NoRound(_aCols2[_n2,nPosPreco]*nQtdeCorr,TamSX3("C7_TOTAL")[2]) //-- Atualiza Valor Total no aCols
      M->C7_QUANT    := nQtdeCorr //-- Atualiza Quantidade Corrigida no Quantidade do aCols
      M->C7_TOTAL    := NoRound(_aCols2[_n2,nPosPreco]*nQtdeCorr,TamSX3("C7_TOTAL")[2]) //-- Atualiza Valor Total no aCols
      M->C7_QTDCOR   := nQtdeCorr //-- Atualiza Quantidade Corrigida no Quantidade do aCols
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Restauro a Area Geral e as Areas que foram movimentadas ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   RestArea(aArea)
   RestArea(aAreaSB1)
Return(.T.)
