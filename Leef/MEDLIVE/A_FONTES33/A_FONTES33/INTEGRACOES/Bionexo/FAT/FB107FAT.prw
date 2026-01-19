//{IX} ================================================================================
//{IX} 000028 = User Function FB107FAT(cClasse, cSubClas, nQuant, cCgc, pOrigem)
//{IX} 000124 = Static Function fClassifica(aDados, cCodSeg)
//{IX} ================================================================================
#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"
#INCLUDE "fileio.ch"
#define STR0001 If( cPaisLoc $ "ANG|PTG", " folha de cálculo ", " Planilha " )
#define STR0002 If( cPaisLoc $ "ANG|PTG", " - custo ", " - Custo " )
#define STR0003 If( cPaisLoc $ "ANG|PTG", "Cél", "Cel" )
#define STR0004 If( cPaisLoc $ "ANG|PTG", "Nív", "Niv" )
#define STR0005 If( cPaisLoc $ "ANG|PTG", "Descrição", "Descriçäo" )
#define STR0006 If( cPaisLoc $ "ANG|PTG", "Código", "Codigo" )
#define STR0007 "Quantd"
#define STR0008 "Valor Total"
#define STR0009 If( cPaisLoc $ "ANG|PTG", "%part", "%Part" )
#define STR0010 If( cPaisLoc $ "ANG|PTG", "Na estrutura deste artigo existem produtos com o campo B1_TIPO = 'SE', a palavra 'SE' e reservada para fórmulas", "Na estrutura deste produto existem produtos com o campo B1_TIPO = 'SE', a palavra 'SE' e reservada para formulas " )
#define STR0011 "internas da planilha de formacao de precos, por favor, altere o conteudo do campo tipo de produto ('B1_TIPO')"
#define STR0012 "Aguarde"
#define STR0013 If( cPaisLoc $ "ANG|PTG", "A processar estrutura do produto", "Processando estrutura do produto" )
#define STR0014 If( cPaisLoc $ "ANG|PTG", "Actualizar", "Atualizar" )
#define STR0015 If( cPaisLoc $ "ANG|PTG", "Actualizar SIGACUSB.PRX !!!", "Atualizar SIGACUSB.PRX !!!" )
#define STR0016 "Planilha já cadastrada, informe outro nome ou realize um recalculo para alterar a revisão."
#Define STR_PULA    Chr(13)+Chr(10)
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ?FB107FAT ?Autor ?Maurício C.Dani             ?Data ?25/05/15  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ?TRS              ³Contato ? mauricio.dani@totvs.com.br           ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ?Seleção de melhor produto.                                        ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?Especifico para cliente Medilar                                   ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ? Data  ?Manutencao Efetuada                                      ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±?         ? /  /  ?                                                         ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function FB107FAT(cClasse, cSubClas, nQuant, cCgc, pOrigem)   // 21/12/21
   Local aTRB     := GetArea()
   Local aSelecao := {}
   Local aSldLote := {}
   Local cCodSeg  := ''
   Local aArea  := {}
   Local i
   Local cFunBkp     := FunName()
   //local lAuto       := .f.
   Private cAvisos:=""   // variavel utilizada pelo CalcVals
   Private lPrivado:=.T. // CH 53897
   default pOrigem:="B"  // bionexo
   //
   //lAuto:=FWIsInCallStack("FB108WS")  // chamada do schedule Bionexo. Quando lAuto, respeita B5_RAUTO e A1_RAUTO
   //
   SetFunName("FB107FAT")
   // alert("Atualizacao planilhas")
   // -- padroniza preenchimento com tamnho da x3
   cClasse  := padr(cClasse ,tamsx3('B1_MCLASSE')[1])
   cSubClas := padr(cSubClas,tamsx3('B1_MSUBCLA')[1])
   dbselectarea("SA1")
   dbSetOrder(3) // FILIAL+CGC
   dbseek(xFilial("SA1")+cCgc)
   lPrivado:= (SA1->A1_SATIV1=='000002')  // CH 53897
   //if lAuto
   //   if alltrim(sa1->a1_rauto)<>"SIM"
   //      // cliente não permite resposta automatica Bionexo
   //      cProdPr  := ""
   //      nMenorV  := 0
   //      aProduto := {}
   //      RestArea(aTRB)
   //      dbselectarea("SB1")
   //      dbSetOrder(1)
   //      SetFunName(cFunBkp)
   //      return aProduto
   //   endif
   //endif
   dbselectarea("SZ9")
   DbSetOrder(2)
   DBSeek(XFILIAL("SZ9") + pOrigem)  // machado 24/11/21
   cCgc := StrTran(cCgc, "/", "")
   cCgc := StrTran(cCgc, "-", "")
   cCgc := StrTran(cCgc, ".", "")
   // -- busca primeiro produto com a classe e subclasse do cadastrogenerico de produtos
   dbselectarea("SB1")
   dbSetOrder(16) // novo indice na SB1 com classe + subclasse
   If dbSeek(xFilial("SB1")+cClasse+cSubClas)
      DO While !SB1->(EOF()) .AND. xFilial("SB1") + cClasse + cSubClas ==  SB1->(B1_FILIAL + B1_MCLASSE + B1_MSUBCLA )
         //Incluida validação B1_MTISS (fhelfer - 27/05/2021)
         if lPrivado .and. ("P"$SB1->B1_COD) .And. SB1->B1_MTISS == "N"
            // privado nao cota itens "P" // CH 53897
            dbskip()
            loop
         endif
         //if lAuto
         //   DbSelectArea("SB5")
         //   dbsetorder(1)
         //   dbseek(sb1->b1_filial+SB1->B1_COD)
         //   if alltrim(sb5->b5_rauto)<>"SIM"
         //      // produto não permite resposta automatica Bionexo
         //      dbselectarea("SB1")
         //      dbskip()
         //      loop
         //   endif
         //   dbselectarea("SB1")
         //endif      
         aArea := SB1->(GetArea())
         // -- verifica se produto pode entrar na escolha de melhor produto
         if allTrim(SB1->B1_MBIOMP) != 'N'
            dbselectarea("SB2")
            dbSetOrder(1)
            dbSeek(xFilial("SB2") + SB1->B1_COD + SB1->B1_LOCPAD )
            If SaldoSB2() >= nQuant
               If SB1->B1_RASTRO $ "SL"  //Rastro(SB1->B1_COD)
                  _nRecno := SB1->(RECNO())
                  aSldLote := SldPorLote(SB1->B1_COD,SB1->B1_LOCPAD,nQuant,nil,,,,,,,,.F.,,,dDataBase,.T.,.F.)
                  SB1->(dbGoto(_nRecno))
                  If Len(aSldLote) > 0
                     For i := 1 to Len(aSldLote)
                        If (aSldLote[i,7]) > (dDataBase + (30 * SZ9->Z9_VALLOTE))
                           AADD(aSelecao,{SB1->B1_COD, SB1->B1_DESC, SB1->B1_UM, u_calcvals(.t.,.f.,SB1->B1_COD, SZ7->Z7_CLIENTE,SZ7->Z7_LOJA, SZ7->Z7_TPCLIEN, SZ7->Z7_UFCLI)[1]})  // 13/07/20 - machado
                           aSelecao := fClassifica(aSelecao, cCodSeg)
                           If Len(aSelecao) > 0
                              Exit
                           EndIf
                        EndIf
                     Next
                  EndIf
               Else
                  AADD(aSelecao,{SB1->B1_COD, SB1->B1_DESC, SB1->B1_UM, u_calcvals(.t.,.f.,SB1->B1_COD, SZ7->Z7_CLIENTE,SZ7->Z7_LOJA, SZ7->Z7_TPCLIEN, SZ7->Z7_UFCLI)[1]})  // 13/07/20 - machado
               EndIf
            EndIf
         endIf
         RestArea(aArea)
         SB1->(DbSkip())
      EndDO
   EndIf
   cProdPr := ""
   nMenorV := 0
   aProduto := {}
   aSelecao := fClassifica(aSelecao, cCodSeg)
   If Len(aSelecao) >= 1
      nMenorV := aSelecao[1,4]
      aProduto := {aSelecao[1,1],aSelecao[1,2],aSelecao[1,3],aSelecao[1,4]}
      For i := 2 to Len(aSelecao)
         If aSelecao[i,4] < nMenorV
            aProduto := {aSelecao[i,1],aSelecao[i,2],aSelecao[i,3],aSelecao[i,4]}
            nMenorV := aSelecao[i,4]
         EndIf
      Next
   EndIf
   // -- restaura tabelas anteriores
   RestArea(aTRB)
   dbselectarea("SB1")
   dbSetOrder(1)
   SetFunName(cFunBkp)
Return aProduto
// Função responsável por eliminar produtos da busca pelo melhor produto, baseado no segmento do cliente (instituição
// pública ou privada)
// Rhyan Macedo
// 071102018
// aDados[1] => Cod.
// aDados[2] => Desc.
// aDados[3] => Und.
// aDados[4] => Prc. Venda
Static Function fClassifica(aDados, cCodSeg)
   Local aRet   := {}
   Local nN   := 0
   Local lPublico := IIf(AllTrim(cCodSeg) == '000001', .T., .F.)
   For nN := 1 To Len(aDados)
      If lPublico
         If Right(AllTrim(aDados[nN, 1]), 1) == 'P'
            AADD(aRet, aDados[nN])
         EndIf
      ElseIf !lPublico
         // -- validacoes apenas para bionexo
         If FWIsInCallStack("U_FB103WS") .or. FWIsInCallStack("U_FA103WS")  // machado 24/11/21
            If Right(AllTrim(aDados[nN, 1]), 1) != 'P' .And. Right(AllTrim(aDados[nN, 1]), 1) != 'C' .And. Right(AllTrim(aDados[nN, 1]), 2) != 'OL' .And. Right(AllTrim(aDados[nN, 1]), 2) != 'AV' .And. Right(AllTrim(aDados[nN, 1]), 1) != 'F'
               AADD(aRet, aDados[nN])
            endif
         Else
            If Right(AllTrim(aDados[nN, 1]), 1) != 'P' .And. Right(AllTrim(aDados[nN, 1]), 1) != 'C' .And. Right(AllTrim(aDados[nN, 1]), 2) != 'OL' // .And. Right(AllTrim(aDados[nN, 1]), 1) != 'I'
               AADD(aRet, aDados[nN])
            EndIf
         EndIf
      EndIf
   Next
Return aRet
///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³MC010Forma³ Autor ³ Eveli Morasco         ³ Data ³ 22/06/92 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Mostra toda estrutura de um item selecionado com todos seus³±±
//±±³          ³ custos , permitindo simulacoes diversas                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ MC010Forma(ExpC1,ExpN1,ExpN2,ExpN3,ExpN4,ExpL1,ExpC2)      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
//±±³          ³ ExpN1 = Numero do registro                                 ³±±
//±±³          ³ ExpN2 = Numero da opcao selecionada. Se neste campo estiver³±±
//±±³          ³         o valor 99 , significa que esta funcao foi chamada ³±±
//±±³          ³         pela rotina de impressao da planilha (MATR430) ,se ³±±
//±±³          ³         estiver o valor 98 ,significa que foi chamada pela ³±±
//±±³          ³         rotina de atualizacao de precos (MATA420)          ³±±
//±±³          ³ ExpN3 = Quantidade Basica (Somente ExpN2 == 99)            ³±±
//±±³          ³ ExpN4 =                                                    ³±±
//±±³          ³ ExpL1 = Exibir mensagem de processamento                   ³±±
//±±³          ³ ExpC2 = Revisao passada pelo MATR430                    ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ MATC010                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
User Function MC010Forma(cAlias,nReg,nOpcx,nQtdBas,nTipo,lMostra,cRevExt)
   Local nSavRec,cPictQuant,nX
   Local cArq:=Trim(cArqMemo)+".PDV"
   Local cPictVal, cOpc
   Local nUltNivel,cProduto,nMatPrima,nQuant := nNivel := 1
   Local nTamReg:=143,nHdl1,nTamArq,nRegs,cBuffer,cLayout,nIni,nFim,nY,nDif,aFormulas:={}
   Local cTitulo,aPreco, nTamDif
   Local xIdent, xNivel, xDesc, xCod, xQuant, xCusto, xPart, xAlt, xTipo, xDigit, xSz
   Local nOrder:=IndexOrd()
   Local cNivInv
   Local nTamFormula
   Local i := 0
   Local nQuantPe := 1
   Local aMC010Alt := {}
   Local cCarac := ""
   local filsb1:=xfilial("SB1")
   local cb1cod:=sb1->b1_cod
   PRIVATE aInv:={} //Array usado para calculo do custo de reposicao
   PRIVATE nOldCusto:=nQualcusto
   PRIVATE cProdPai:=""
   DEFAULT nTipo   := 1
   DEFAULT lMostra := .T.
   DEFAULT cRevExt := ""
   //
   dbselectarea("SB1")
   dbsetorder(1)
   dbseek(filsb1+cb1cod)
   aArray := {}
   aHeader:={}
   aTotais:={}
   If nQualcusto == 8
      cArqMemo := "STANDARD"
      cArq := Trim(cArqMemo)+".PDV"
      nQualCusto := 1
   EndIf
   If nOpcx >= 90
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Esta variavel devera' ficar com .F. quando esta funcao for cha-³
      //³ mada de um programa que nao seja a propria consulta. Ela inibi-³
      //³ ra' as mensagens de help.                                      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      lExibeHelp := .F.
      lConsNeg := If(nOpcx = 98 .or. Type("lConsNeg") # "L", .T., lConsNeg)
   Else
      lConsNeg := mv_par03 = 1
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se existe algum dado no arquivo                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea( cAlias )
   If RecCount() == 0
      Return .T.
   EndIf
   If cAlias <> "SB1"
      dbSelectArea("SB1")
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se esta' na filial correta                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   SX2->( Dbseek("SB1"))
   If SX2->X2_MODO <> "C" .and. cFilAnt != SB1->B1_FILIAL
      Help(" ",1,"A000FI")
      Return .T.
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Tenta abrir o arquivo de memorias de calculo                   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nHdl1 := FOpen(cArq,FO_READWRITE+FO_SHARED)
   If nHdl1 < 0
      Help(" ",1,"MC010FORMU_PM")
      Return .T.
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pega a primeira posicao do arquivo que identifica o NOVO Lay-Out ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   FSeek(nHdl1,0,0)
   cLayout := Space(1)
   Fread(nHdl1,@cLayout,1)
   If .Not. (cLayout == "P")
      If .Not. (cLayout == "N")
         nHdl1 := MC010Conv(nHdl1, cArq)
         If nHdl1 < 0
            Return .F.
         EndIf
      EndIf
      FSeek(nHdl1,0,0)
      cBuffer := Space(3)
      Fread(nHdl1,@cBuffer,3)
      cLayout := Left(cBuffer,1)
      If Val(Right(cBuffer,1)) < 8  // So' ha' conversao para layout "P" caso nao seja arq. binario
         nHdl1 := MC010ConvP(nHdl1, cArq)
         If nHdl1 < 0
            Return .F.
         EndIf
      EndIf
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pega o tamanho do arquivo e o numero de registros              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nTamArq := Fseek(nHdl1,0,2)
   nRegs   := Int((nTamArq-5)/nTamReg)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pega a segunda posicao do arquivo que identifica a direcao do calculo ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Fseek(nHdl1,0,0)
   cBuffer := Space(2)
   Fread(nHdl1,@cBuffer,2)
   lDirecao := .T.
   If Subst(cBuffer,2,1) == "1"
      lDirecao := .F.
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pega a terceira posicao do arquivo que identifica o custo selecionado ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cBuffer := Space(1)
   Fread(nHdl1,@cBuffer,1)
   nQualCusto := Val(cBuffer)
   If nQualCusto < 1 .Or. nQualCusto > 8
      nQualCusto := 1
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Pega a 4a e a 5a posicao do arquivo se a planilha possuir ateh 99    ³
   //³ linhas de totais. Se possuir 100 ou mais linhas de Totais, obtem-se a³
   //³ 4a, 5a e 6a posicoes                                                 |
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cBuffer := Space(8)
   Fread(nHdl1,@cBuffer,8)
   Fseek(nHdl1,0) // Reposicionamento do cursor do arquivo
   Fseek(nHdl1,3)
   cCarac := SubStr(cBuffer,8,8)
   // Se o ultimo caracter da selecao eh uma letra, significa que a planilha
   // contem menos de 100 linhas Totais
   If !(cCarac $ "0123456789")
      cBuffer := Space(2)
      Fread(nHdl1,@cBuffer,2)
   Else
      // Se o ultimo caracter nao for uma letra, significa que a planilha contem
      // 100 ou mais linhas Totais. Assim, eh preciso fazer a leitura de 3 digitos
      cBuffer := Space(3)
      Fread(nHdl1,@cBuffer,3)
   EndIf
   nQtdTotais := Val(cBuffer)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Inicializa o nome do custo                                   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nQualCusto     == 1
      cCusto := "STANDARD"
   ElseIf nQualCusto == 2
      cCusto := "MEDIO "+MV_MOEDA1
   ElseIf nQualCusto == 3
      cCusto := "MEDIO "+MV_MOEDA2
   ElseIf nQualCusto == 4
      cCusto := "MEDIO "+MV_MOEDA3
   ElseIf nQualCusto == 5
      cCusto := "MEDIO "+MV_MOEDA4
   ElseIf nQualCusto == 6
      cCusto := "MEDIO "+MV_MOEDA5
   ElseIf nQualCusto == 7
      cCusto := "ULT PRECO"
   ElseIf nQualCusto == 8
      cCusto := "PLANILHA"
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Recupera a tela de formacao de precos                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cTitulo := STR0001+cArqMemo+STR0002+cCusto+" "  //" Planilha "###" - Custo "
   nSavRec := RecNo()
   If nQualCusto < 8
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Recuperacao padrao de arquivos                              ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cProduto  := SB1->B1_COD
      cProdPai  := SB1->B1_COD
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Trabalha com a Quantidade Basica do mv_par07 (MATR430)      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If nOpcx==99 .Or. nTipo == 2
         nQuant := nQtdBas
      EndIf
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Ponto de Entrada para manipular a quantidade basica         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If (ExistBlock('MC010QTD'))
         nQuantPe := ExecBlock('MC010QTD',.F.,.F.,{SB1->B1_COD})
         If ValType(nQuantPe) == "N"
            nQuant := nQuantPe
         Endif
      Endif
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Adiciona o primeiro elemento da estrutura , ou seja , o Pai  ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      AddArray(nQuant,nNivel,.F.,.T.,NIL)
      AAdd(aInv,{SB1->B1_COD,"100",1,0,0,"0",Len(aInv)+1})
      If mv_par12 == 1
         cOpc := SeleOpc(4,"MATC010",SB1->B1_COD,,,,,,nQuant,dDataBase,If(Empty(mv_par04),SB1->B1_REVATU,mv_par04),mv_par09==2)
      Else
         cOpc := RetFldProd(SB1->B1_COD,"B1_OPC")
      EndIf
      If lMostra
         MsAguarde( {|lEnd| MontStru(cProduto,nQuant,nNivel+1,cOpc,If(nOpcx==99,If(Empty(cRevExt),SB1->B1_REVATU,cRevExt),If(Empty(mv_par04),SB1->B1_REVATU,mv_par04))) }, ;
         STR0012, STR0013, .F. )
      Else
         MontStru(cProduto,nQuant,nNivel+1,cOpc,If(nOpcx==99,If(Empty(cRevExt),SB1->B1_REVATU,cRevExt),If(Empty(mv_par04),SB1->B1_REVATU,mv_par04)),,lMostra,cRevExt)
      EndIf
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Validacao utilizada para nao permitir B1_TIPO = 'SE', porque ³
      //³ 'SE' e uma palavra reservada utilizada nas formulas.   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      For nX:= 1 to Len(aArray)
         If aArray[nX,9] $ "SE"
            Aviso("MATC010",STR0010+STR0011,{"Ok"})
            aArray := {}
            Return (aArray)
         EndIf
      Next nX
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ ExecBlock Para Inserir Elementos na Estrutura - MC010Add ³
      //³ Retorno: 1 - Nivel (C/6)                                 ³
      //³          2 - Codigo (C/6)                                ³
      //³          3 - Descricao (C/50)                            ³
      //³          4 - Quantidade (N)                              ³
      //³          5 - Tipo do Produto (C/2)                       ³
      //³          6 - G1_TRT - Sequencia (C/3)                    ³
      //³          7 - "F"ixo ou "V"ariavel                        ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If (ExistBlock('MC010ADD'))
         aMC010Add := ExecBlock('MC010ADD',.F.,.F.,cProduto)
         If ValType(aMC010Add) == "A" .And. (Len(aMC010Add)>0)
            For nX := 1 To Len(aMC010Add)
               AAdd(aArray, { Len(aArray)+1,;
               aMC010Add[nX][1],;      // 1 - Nivel
               SubStr(aMC010Add[nX][3],1,38),;   // 3 - B1_DESC
               aMC010Add[nX][2],;      // 2 - B1_COD
               aMC010Add[nX][4],;      // 4 - Quantidade
               0,;
               0,;
               .T.,;
               aMC010Add[nX][5],;      // 5 - B1_TIPO
               .F.,;
               aMC010Add[nX][6],;      // 6 - G1_TRT
               IIF(Subs(cAcesso,39,1) != "S",.F.,.T.),;
               aMC010Add[nX][7]})      // 7 - G1_FIXVAR
            Next
         EndIf
      EndIf
      // Ponto de entrada para permitir alteração na estrutura do produto através do array aArray
      If (ExistBlock('MC010ALT'))
         aMC010Alt := ExecBlock ('MC010ALT',.F.,.F.,{aArray})
         If ValType(aMC010Alt) == "A"
            aArray := aClone(aMC010Alt)
         EndIf
      EndIf
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Este vetor (aAuxCusto) deve ser declarado somente no MATR430 ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If nOpcx==99
         aAuxCusto := Array(Len(aArray))
         AFill(aAuxCusto, 0)
      EndIf
      cPictQuant := x3Picture(If(mv_par09==1,"G1_QUANT","GG_QUANT"))
      If Subs(cPictQuant,1,1) == "@"
         cPictQuant := Subs(cPictQuant,1,1)+""+Subs(cPictQuant,2,Len(cPictQuant))
      Else
         cPictQuant := "@E "+cPictQuant
      EndIf
      If nQualCusto     == 2
         cPictVal := x3Picture('B2_CM1')
      ElseIf nQualCusto == 3
         cPictVal := x3Picture('B2_CM2')
      ElseIf nQualCusto == 4
         cPictVal := x3Picture('B2_CM3')
      ElseIf nQualCusto == 5
         cPictVal := x3Picture('B2_CM4')
      ElseIf nQualCusto == 6
         cPictVal := x3Picture('B2_CM5')
      ElseIf nQualCusto == 7
         cPictVal := x3Picture('B1_UPRC')
      Else
         cPictVal := x3Picture('B1_CUSTD')
      EndIf
      If Subs(cPictVal,1,1) == "@"
         cPictVal := Subs(cPictVal,1,1)+""+Subs(cPictVal,2,Len(cPictVal))
      Else
         cPictVal := "@E "+cPictVal
      EndIf
      AAdd(aHeader,{STR0003    , "99999"})   //"Cel"
      AAdd(aHeader,{STR0004    , "@9" })   //"Niv"
      AAdd(aHeader,{STR0005    , "@X" })   //"Descri‡„o"
      AAdd(aHeader,{STR0006    , "@!" })   //"Codigo"
      AAdd(aHeader,{STR0007    , cPictQuant })   //"Quantd"
      AAdd(aHeader,{STR0008  , cPictVal })  //"Valor Total"
      AAdd(aHeader,{STR0009      , "@E 999.99" })  //"%Part"
      AAdd(aArray,{   (Len(aArray)+1),;
      "------",;
      Replicate("-",30),;
      Replicate("-",Len(SB1->B1_COD)),;
      0,0,0,.F.,"  ",.F.," ",.T.," " } )
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Define a primeira linha com formulas                         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      nMatPrima := Len(aArray)+1
      For nX := 1 To nQtdTotais
         cBuffer := Space(nTamReg)
         Fread(nHdl1,@cBuffer,nTamReg)
         AAdd(aTotais,SubStr(cBuffer,36,100))
         AAdd(aArray, { Len(aArray)+1,;        //[01]
         "------",;          //[02]
         SubStr(cBuffer,6,30),;      //[03]
         Replicate(".",Len(SB1->B1_COD)),;  //[04]
         0,;            //[05]
         0,;            //[06]
         0,;            //[07]
         .F.,;            //[08]
         "MP",;           //[09]
         .F.,;            //[10]
         " ",;            //[11]
         .T.,;            //[12]
         " ",;            //[13]
         " " } )           //[14]
         // Projeto Precificacao
         // incluir os novos campos mesmo que seja leitura direto do arquivo Standard.pdv
         aSize(aArray[Len(aArray)],15)
         aArray[Len(aArray)][15] := { Space(Len(SCO->CO_INTPV)), Space(Len(SCO->CO_INTPUB)) }
      Next nX
      AAdd(aArray,{  Len(aArray)+1,;        // [01]
      "------",;          // [02]
      Replicate("-",30),;       // [03]
      Replicate("-",Len(SB1->B1_COD)),;  // [04]
      0,;            // [05]
      0,;            // [06]
      0,;            // [07]
      .F.,;            // [08]
      "  ",;           // [09]
      .F.,;            // [10]
      " ",;            // [11]
      .T.,;            // [12]
      " ",;            // [13]
      " " } )           // [14]
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Le as formulas do arquivo (PDV)                              ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      nQtdFormula := nRegs-nQtdTotais
      For nX := 1 To nQtdFormula
         cBuffer := Space(nTamReg)
         Fread(nHdl1,@cBuffer,nTamReg)
         If nDif == NIL
            nDif := nMatPrima - (Val(SubStr(cBuffer,1,5)) - (nQtdTotais+1))
         EndIf
         AAdd(aFormulas,{SubStr(cBuffer,36,100),Substr(cBuffer,136,6)})
         If AT("#",aFormulas[nX,1]) > 0
            nTamFormula := Len(aFormulas[nX,1])
            For nY := 1 To Len(aFormulas[nX,1])
               If SubStr(aFormulas[nX,1],nY,1) == "#"
                  nFim := nIni := nY+1
                  While (IsDigit(SubStr(aFormulas[nX,1],nFim,1)))
                     nFim++
                  EndDo
                  cNum := AllTrim(Str(Val(SubStr(aFormulas[nX,1],nIni,nFim-nIni))+nDif,5))
                  aFormulas[nX,1]:=SubStr(aFormulas[nX,1],1,nIni-1)+cNum+SubStr(aFormulas[nX,1],nFim)
                  //Ajusta Tamanho do Campo para 100 posicoes.
                  If Len(aFormulas[nX,1]) < 100
                     nTamDif := 100 - len(aFormulas[nX,1])
                     aFormulas[nX,1] := aFormulas[nX,1] + Space(nTamDif)
                  ElseIf Len(aFormulas[nX,1]) > 100
                     aFormulas[nX,1] := Substr(aFormulas[nX,1],1,100)
                  EndIf
               EndIf
            Next nY
         EndIf
         If AT("#",aFormulas[nX,2]) > 0
            nTamFormula := Len(aFormulas[nX,2])
            For nY := 1 To Len(Trim(aFormulas[nX,2]))
               If SubStr(aFormulas[nX,2],nY,1) == "#"
                  nFim := nIni := nY+1
                  While (IsDigit(SubStr(aFormulas[nX,2],nFim,1)))
                     nFim++
                  EndDo
                  cNum := AllTrim(Str(Val(SubStr(aFormulas[nX,2],nIni,nFim-nIni))+nDif,5))
                  aFormulas[nX,2]:=SubStr(aFormulas[nX,2],1,nIni-1)+cNum+SubStr(aFormulas[nX,2],nFim)
                  aFormulas[nx,2]:=aFormulas[nx,2]+Space(6-Len(aFormulas[nx,2]))
                  //Ajusta Tamanho do Campo para 6 posicoes.
                  If Len(aFormulas[nX,2]) < 6
                     nTamDif := 6 - len(aFormulas[nX,2])
                     aFormulas[nX,2] := aFormulas[nX,2] + Space(nTamDif)
                  ElseIf Len(aFormulas[nX,2]) > 6
                     aFormulas[nX,2] := Substr(aFormulas[nX,2],1,6)
                  EndIf
               EndIf
            Next nY
         EndIf
         AAdd(aArray, { Len(aArray)+1,;        //[01]
         "------",;          //[02]
         SubStr(cBuffer,6,30),;      //[03]
         Replicate(".",Len(SB1->B1_COD)),;  //[04]
         0,;            //[05]
         0,;            //[06]
         0,;            //[07]
         .T.,;            //[08]
         "  ",;           //[09]
         .F.,;            //[10]
         " ",;            //[11]
         .T.,;            //[12]
         " ",;            //[13]
         " " } )           //[14]
         // Projeto Precificacao
         // incluir os novos campos mesmo que seja leitura direto do arquivo Standard.pdv
         aSize(aArray[Len(aArray)],15)
         aArray[Len(aArray)][15] := { Posicione("SX3",2,"CO_INTPV","X3_RELACAO"), Posicione("SX3",2,"CO_INTPUB","X3_RELACAO") }
      Next nX
      //FClose(nHdl1)
      AAdd(aArray, { Len(aArray)+1,;        // [01]
      "------",;          // [02]
      Replicate("-",30),;       // [03]
      Replicate("-",Len(SB1->B1_COD)),;  // [04]
      0,;            // [05]
      0,;            // [06]
      0,;            // [07]
      .F.,;            // [08]
      "  ",;             // [09]
      .F.,;              // [10]
      " ",;              // [11]
      .T.,;             // [12]
      " ",;            // [13]
      " " } )           // [14]
   Else
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Recuperacao de Arquivos tipo PLANILHA            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cBuffer := Space(2)
      FRead(nHdl1,@cBuffer,2)
      nLen := Bin2I(cBuffer)
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Montagem do array aArray                         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      For i:= 1 To nLen
         cBuffer := Space(2)
         FRead(nHdl1,@cBuffer,2)
         xIdent := Bin2I(cBuffer)
         xNivel := Space(6)
         FRead(nHdl1,@xNivel,6)
         cBuffer := Space(2)
         FRead(nHdl1,@cBuffer,2)
         xSz := Bin2I(cBuffer)
         xDesc := Space(xSz)
         FRead(nHdl1,@xDesc,xSz)
         cBuffer := Space(2)
         FRead(nHdl1,@cBuffer,2)
         xSz := Bin2I(cBuffer)
         xCod := Space(xSz)
         FRead(nHdl1,@xCod,xSz)
         cBuffer := Space(2)
         FRead(nHdl1,@cBuffer,2)
         xSz := Bin2I(cBuffer)
         cBuffer := Space(xSz)
         FRead(nHdl1,@cBuffer,xSz)
         xQuant := Val(cBuffer)
         cBuffer := Space(2)
         FRead(nHdl1,@cBuffer,2)
         xSz := Bin2I(cBuffer)
         cBuffer := Space(xSz)
         FRead(nHdl1,@cBuffer,xSz)
         xCusto := Val(cBuffer)
         cBuffer := Space(2)
         FRead(nHdl1,@cBuffer,2)
         xSz := Bin2I(cBuffer)
         cBuffer := Space(xSz)
         FRead(nHdl1,@cBuffer,xSz)
         xPart := Val(cBuffer)
         cBuffer := Space(1)
         FRead(nHdl1,@cBuffer,1)
         xAlt := if(cBuffer=="T",.T.,.F.)
         cBuffer := Space(2)
         FRead(nHdl1,@cBuffer,2)
         xSz := Bin2I(cBuffer)
         xTipo := Space(xSz)
         FRead(nHdl1,@xTipo,xSz)
         cBuffer := Space(1)
         FRead(nHdl1,@cBuffer,1)
         xDigit := if(cBuffer=="T",.T.,.F.)
         AAdd(aArray,{xIdent,xNivel,xDesc,xCod,xQuant,xCusto,xPart,xAlt,xTipo,xDigit,criavar(If(mv_par09==1,"G1_TRT","GG_TRT")), (Subs(cAcesso,39,1)=='S'), CriaVar(If(mv_par09==1,"G1_FIXVAR","GG_FIXVAR"))})
         If xNivel != Replicate("-",Len(xNivel))
            cNivInv:=StrZero(101-Val(Alltrim(xNivel)),3,0)
            AAdd(aInv,{xCod,cNivInv,xQuant,xCusto,0,"0",Len(aInv)+1})
         EndIf
      Next
      cBuffer := Space(2)
      FRead(nHdl1,@cBuffer,2)
      nMatPrima := Bin2I(cBuffer)
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Monta o array aTotais                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cBuffer := Space(2)
      FRead(nHdl1,@cBuffer,2)
      nLen := Bin2I(cBuffer)
      For i:= 1 To nLen
         cBuffer := Space(100)
         FRead(nHdl1,@cBuffer,100)
         AAdd(aTotais,cBuffer)
      Next
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Monta o array aFormulas                          ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cBuffer := Space(2)
      FRead(nHdl1,@cBuffer,2)
      nLen        := Bin2I(cBuffer)
      nQtdFormula := nLen
      For i:= 1 To nLen
         cBuffer := Space(If(cLayout=="P",106,105))
         FRead(nHdl1,@cBuffer,If(cLayout=="P",106,105))
         If cLayout=="P"
            AAdd(aFormulas,{Left(cBuffer,100), Right(cBuffer,6)})
         Else
            AAdd(aFormulas,{Left(cBuffer,100), Right(cBuffer,5)+" "})
         EndIf
      Next
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Montagem do array aHeader                        ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      cPictQuant := x3Picture(If(mv_par09==1,"G1_QUANT","GG_QUANT"))
      If Subs(cPictQuant,1,1) == "@"
         cPictQuant := Subs(cPictQuant,1,1)+""+Subs(cPictQuant,2,Len(cPictQuant))
      Else
         cPictQuant := "@E "+cPictQuant
      EndIf
      If nQualCusto     == 2
         cPictVal := x3Picture('B2_CM1')
      ElseIf nQualCusto == 3
         cPictVal := x3Picture('B2_CM2')
      ElseIf nQualCusto == 4
         cPictVal := x3Picture('B2_CM3')
      ElseIf nQualCusto == 5
         cPictVal := x3Picture('B2_CM4')
      ElseIf nQualCusto == 6
         cPictVal := x3Picture('B2_CM5')
      ElseIf nQualCusto == 7
         cPictVal := x3Picture('B1_UPRC')
      Else
         cPictVal := x3Picture('B1_CUSTD')
      EndIf
      If Subs(cPictVal,1,1) == "@"
         cPictVal := Subs(cPictVal,1,1)+""+Subs(cPictVal,2,Len(cPictVal))
      Else
         cPictVal := "@E "+cPictVal
      EndIf
      AAdd(aHeader,{STR0003 , "99999" })  //"Cel"
      AAdd(aHeader,{STR0004 , "@9" })   //"Niv"
      AAdd(aHeader,{STR0005 , "@X" })   //"Descri‡„o"
      AAdd(aHeader,{STR0006 , "@!" })   //"Codigo"
      AAdd(aHeader,{STR0007 , cPictQuant })  //"Quantd"
      AAdd(aHeader,{STR0008 , cPictVal })  //"Valor Total"
      AAdd(aHeader,{STR0009 , "@E 999.99" }) //"%Part"
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Este vetor (aAuxCusto) deve ser declarado somente no MATR430 ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If nOpcx==99
         aAuxCusto := Array(Len(aArray))
         AFill(aAuxCusto, 0)
      EndIf
   EndIf
   FClose(nHdl1)
   nUltNivel := CalcUltNiv()
   CalcTot(nMatPrima,nUltNivel,aFormulas,, nOpcx)
   RecalcTot(nMatPrima)
   CalcForm(aFormulas,nMatPrima)
   IF FWIsInCallStack( "U_T11" )
      // posições conforme mcmedilardin-a.PDV em 30/04/20 - machado
      if aarray[31,6]>0 .or. aarray[03,6]>0
         if empty(t11memcalc)
            aadd(t11memcalc," TOTAL DE MATERIA PRIMA.="+str(aarray[03,6], 12,4))
            aadd(t11memcalc," % ICMS SAIDA  902EST_1 ="+str(aarray[12,6], 12,4))
            aadd(t11memcalc," % CSLL.... FS_CSLLPRO  ="+str(aarray[14,6], 12,4))
            aadd(t11memcalc," % IR.....  FS_IRPROJE  ="+str(aarray[18,6], 12,4))
            aadd(t11memcalc," % COFINS SAIDA 902EST_3="+str(aarray[19,6], 12,4))
            aadd(t11memcalc," % PIS SAIDA    902EST_2="+str(aarray[21,6], 12,4))
            aadd(t11memcalc," Custo Operacion  901EST="+str(aarray[23,6], 12,4))
            aadd(t11memcalc," B1_FATOR               ="+str(sb1->b1_fator, 12,4))
            aadd(t11memcalc,"-------------")
            aadd(t11memcalc," % LUCRO PADRAO ="+str(aarray[16,6], 12,4))
            aadd(t11memcalc," @PRECO DE VENDA="+str(aarray[31,6], 12,4))
            aadd(t11memcalc,"-------------")
         else
            aadd(t11memcalc," % LUCRO PADRAO ="+str(aarray[16,6], 12,4))
            aadd(t11memcalc," @PRECO DE VENDA="+str(aarray[31,6], 12,4))
            aadd(t11memcalc,"-------------")
         endif
      endif
   endif
   If nOpcx < 90 .Or. nTipo == 2
      Browplanw(nMatPrima,@aFormulas,nTipo)
   EndIf
   If nOpcx == 99
      aPreco := {cCusto,aArray,nMatPrima}
      Return (aPreco)
   ElseIf nOpcx == 98
      Return aArray
   EndIf
   dbSelectArea(cAlias)
   dbSetOrder(nOrder)
   MsGoTo(nSavRec)
return
///*
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³ Fun‡…o   ³ MontStru ³ Autor ³ Ary Medeiros          ³ Data ³ 19/10/93 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Descri‡…o³ Monta um array com a estrutura do produto                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Sintaxe  ³ MontStru(ExpC1,ExpN1,ExpN2,ExpC2,ExpC3,ExpL1,ExpL2,ExpC4)  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Parametros³ ExpC1 = Codigo do produto a ser explodido                  ³±±
//±±³          ³ ExpN1 = Quantidade base a ser explodida                    ³±±
//±±³          ³ ExpN2 = Contador de niveis da estrutura                    ³±±
//±±³          ³ ExpC2 = String com os opcionais default do produto pai     ³±±
//±±³          ³ ExpC3 =                                                    ³±±
//±±³          ³ ExpL1 =                                                    ³±±
//±±³          ³ ExpL2 = Exibir mensagem de processamento                   ³±±
//±±³          ³ ExpC4 = Revisao passada pelo MATR430                       ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³ MATC010                                                    ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function MontStru(cProduto,nQuant,nNivel,cOpcionais,cRevisao,lSomouComp,lMostra,cRevExt)
   Local nReg,nQuantItem, lAcesso := .T.,cRoteiro:=""
   Local lRel        :=If(cProg$"R430A420",.T.,.F.)
   Local aArea       :=GetArea()
   Local aAreaSG2    :=SG2->(GetArea())
   Local aAreaSB1    :=SB1->(GetArea())
   Local aAreaSH1    :=SH1->(GetArea())
   Local lOkExec     :=ExistBlock("MC010PR")
   Local nRetorno    :=0
   Local nPosOri     :=0,nPosOriInv:=0
   Local lPassaComp  :=.F.
   Local cWhile      :=IF(mv_par09==1,"G1_FILIAL+G1_COD","GG_FILIAL+GG_COD")
   Local cAliasWhile :=IF(mv_par09==1,"SG1","SGG")
   Local cAliasComp  :=""
   Local cAliasCod   :=""
   Local cAliasTRT   :=""
   Local cAliasNivInv:=""
   Local cProdMod    :=""
   Local lMc010Est   :=ExistBlock("MC010EST")
   Local lRetPE      := .T.
   Local lFilSG2     := .F.
   Local lVConsNeg   := Type("lConsNeg") == "L"
   Local lMCFILSG2  := ExistBlock('MCFILSG2')
   Static nI := 0
   PRIVATE cTipoTemp :=SuperGetMV("MV_TPHR")
   DEFAULT lMostra := .T.
   DEFAULT cRevExt := ""
   lAcesso   :=IIf(Subs(cAcesso,39,1) != "S",.F.,.T.) // Forma‡Æo de pre‡os todos n¡veis
   cRevisao  :=IIf(cRevisao==NIL,"",IIF((cProdPai == cProduto),cRevisao,""))
   cOpcionais:=IIf(cOpcionais==NIL,"",cOpcionais)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ - Messagem de Processamento - ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lMostra
      nI := (nI+1) % 4
      MsProcTxt(STR0013+Replicate(".",nI+1))
      ProcessMessage()
   EndIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Posiciona no produto desejado                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea(cAliasWhile)
   dbSeek(xFilial(cAliasWhile)+cProduto)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se o produto MOD deve ser considerado  ³
   //³ do roteiro de operacoes.                        ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If mv_par05 == 2 .Or. mv_par05 == 3
      dbSelectArea("SB1")
      dbSetOrder(1)
      If dbSeek(xFilial("SB1")+cProduto)
         If !Empty(mv_par06)
            cRoteiro:=mv_par06
         ElseIf !Empty(SB1->B1_OPERPAD)
            cRoteiro:=SB1->B1_OPERPAD
         EndIf
         dbSelectArea("SG2")
         dbSetOrder(1)
         dbSeek(xFilial("SG2")+cProduto+If(Empty(cRoteiro),"01",cRoteiro))
         While !Eof() .And. xFilial("SG2")+cProduto+If(Empty(cRoteiro),"01",cRoteiro) == G2_FILIAL+G2_PRODUTO+G2_CODIGO
            If lMCFILSG2
               lFilSG2 := ExecBlock("MCFILSG2",.F.,.F.,)
               If Valtype(lRetPE) == "L" .And. !lFilSG2
                  dbSkip()
                  Loop
               EndIf
            EndIf
            dbSelectArea("SH1")
            dbSetorder(1)
            If dbSeek(xFilial("SH1")+SG2->G2_RECURSO)
               // Calcula Tempo de Dura‡„o baseado no Tipo de Operacao
               If SG2->G2_TPOPER $ " 1"
                  nTemp := Round((nQuant * ( If(mv_par07 == 3,A690HoraCt(SG2->G2_SETUP) / IIf( SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD ), 0) + IIf( SG2->G2_TEMPAD == 0, 1,A690HoraCt(SG2->G2_TEMPAD)) / IIf( SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD ))+If(mv_par07 == 2, A690HoraCt(SG2->G2_SETUP), 0) ),5)
                  If SH1->H1_MAOOBRA # 0
                     nTemp :=Round( nTemp / SH1->H1_MAOOBRA,5)
                  EndIf
               ElseIf SG2->G2_TPOPER == "4"
                  nQuantAloc:=nQuant % IIf(SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD)
                  nQuantAloc:=Int(nQuant)+If(nQuantAloc>0,IIf(SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD)-nQuantAloc,0)
                  nTemp := Round(nQuantAloc * ( IIf( SG2->G2_TEMPAD == 0, 1,A690HoraCt(SG2->G2_TEMPAD)) / IIf( SG2->G2_LOTEPAD == 0, 1, SG2->G2_LOTEPAD ) ),5)
                  If SH1->H1_MAOOBRA # 0
                     nTemp :=Round( nTemp / SH1->H1_MAOOBRA,5)
                  EndIf
               ElseIf SG2->G2_TPOPER == "2" .Or. SG2->G2_TPOPER == "3"
                  nTemp := IIf( SG2->G2_TEMPAD == 0 , 1 ,A690HoraCt(SG2->G2_TEMPAD) )
               EndIf
               nTemp:=nTemp*If(Empty(SG2->G2_MAOOBRA),1,SG2->G2_MAOOBRA)
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Posiciona no produto da Mao de Obra.             ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               cProdMod:=APrModRec(SH1->H1_CODIGO)
               dbselectarea("SB1")
               dbSetOrder(1)
               If dbSeek(xFilial("SB1")+cProdMod)
                  // Inclui componente no array
                  AddArray(nTemp,nNivel,.F.,lAcesso,SG2->G2_OPERAC)
                  AAdd(aInv,{ SB1->B1_COD,PADL(99,3,"0"),;
                  nTemp,QualCusto(SB1->B1_COD),0, "0",Len(aInv)+1,lAcesso})
                  aArray[Len(aArray)][8]:=.T.
                  aInv[Len(aInv),6]:= "1"
               EndIf
            EndIf
            dbSelectArea("SG2")
            dbSkip()
         End
      EndIf
      RestArea(aAreaSG2)
      RestArea(aAreaSB1)
      RestArea(aAreaSH1)
   EndIf
   If (cAliasWhile)->(Eof())
      aArray[1][8] := .T.
   Else
      dbSelectArea(cAliasWhile)
      While !Eof() .And. &(cWhile) == xFilial(cAliasWhile)+cProduto
         cAliasComp  :=If(mv_par09==1,SG1->G1_COMP,SGG->GG_COMP)
         cAliasCod   :=If(mv_par09==1,SG1->G1_COD,SGG->GG_COD)
         cAliasTRT   :=If(mv_par09==1,SG1->G1_TRT,SGG->GG_TRT)
         cAliasNivInv:=If(mv_par09==1,SG1->G1_NIVINV,SGG->GG_NIVINV)
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Funcao que devolve a quantidade utilizada do componente ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         nQuantItem := ExplEstr(nQuant,NIL,cOpcionais,cRevisao,NIL,mv_par09==2,mv_par10==1)
         If lVConsNeg .And. (!lConsNeg) .and. QtdComp(nQuantItem,.T.) < QtdComp(0)
            dbSelectArea(cAliasWhile)
            dbSkip()
            Loop
         EndIf
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Verifica se o produto MOD deve ser considerado  ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If mv_par05 == 2 .And. IsProdMod(cAliasComp)
            dbSelectArea(cAliasWhile)
            dbSkip()
            Loop
         EndIf
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Executa ponto de Entrada para filtrar componentes da estrutura ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If lMc010Est
            lRetPE := ExecBlock("MC010EST",.F.,.F.,{cAliasWhile,cAliasCod,cAliasComp})
            If Valtype(lRetPE) == "L" .And. !lRetPE
               dbSelectArea(cAliasWhile)
               dbSkip()
               Loop
            Endif
         Endif
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Posiciona SB1                          ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         dbSelectArea("SB1")
         dbSeek(xFilial("SB1")+cAliasComp)
         dbSelectArea(cAliasWhile)
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Executa P.E.                           ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         If lOkExec .And. (QtdComp(nQuantItem,.T.) == QtdComp(0))
            nRetorno:=ExecBlock("MC010PR",.F.,.F.,{cAliasCod,cAliasComp,cAliasTRT,nQuant,Recno()})
            If Valtype(nRetorno) == "N"
               nQuantItem:=nRetorno
            EndIf
         EndIf
         If (QtdComp(nQuantItem,.T.) != QtdComp(0))
            dbSelectArea(cAliasWhile)
            nReg := Recno()
            If RetFldProd(SB1->B1_COD,"B1_FANTASM") $ " N" .Or. (RetFldProd(SB1->B1_COD,"B1_FANTASM") == "S" .And. mv_par08 == 1) // Projeto Implementeacao de campos MRP e FANTASM no SBZ
               lSomouComp:=.T.
               AddArray(nQuantItem,nNivel,.F.,lAcesso,NIL)
               AAdd(aInv,{cAliasComp,;
               PADL(cAliasNivInv,3,"0"),;
               nQuantItem,;
               QualCusto(cAliasComp),;
               0,;
               "0",;
               Len(aInv)+1,;
               lAcesso   })
            EndIf
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Verifica se o filho tem estrutura               ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dbSeek(xFilial(cAliasWhile)+cAliasComp)
            If Eof()
               aArray[Len(aArray)][8]:= .T.
               aInv[Len(aInv),6]    := "1"
            Else
               nPosOri:=Len(aArray)
               nPosOriInv:=Len(aArray)
               lPassaComp:=.F.
               MontStru(cAliasComp,nQuantItem,nNivel+1,cOpcionais,If(lRel,If(Empty(cRevExt),SB1->B1_REVATU,cRevExt),If(Empty(mv_par04),SB1->B1_REVATU,mv_par04)),@lPassaComp,lMostra,cRevExt)
               If !lPassaComp
                  aArray[nPosOri][8]:= .T.
                  aInv[nPosOriInv,6]:= "1"
               EndIf
            EndIf
            MsGoTo(nReg)
         EndIf
         dbSkip()
      EndDo
   EndIf
   RestArea(aArea)
Return
