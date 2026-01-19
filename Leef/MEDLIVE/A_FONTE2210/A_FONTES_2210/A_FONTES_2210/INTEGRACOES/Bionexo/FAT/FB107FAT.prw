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
   Local cEst        := '' //CH66085 - Leef-Douglas
   Local cCodProd    := '' //CH66085 - Leef-Douglas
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
   cEst    := SA1->A1_EST //CH66085 - Leef-Douglas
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

         //Leef - Douglas - CH66085
         cCodProd := SB1->B1_COD
		   If !(u_vregiao(cEst,cCodProd))
		   	dbskip()
		   	loop
		   endif
         
         aArea := SB1->(GetArea())
         // -- verifica se produto pode entrar na escolha de melhor produto
         if allTrim(SB1->B1_MBIOMP) != 'N'
            dbselectarea("SB2")
            dbSetOrder(1)
            dbSeek(xFilial("SB2") + SB1->B1_COD + SB1->B1_LOCPAD )
            If SaldoSB2() >= nQuant
               //--------------------------
               nPreco:=u_calcvals(.t.,.f.,SB1->B1_COD, SZ7->Z7_CLIENTE,SZ7->Z7_LOJA, SZ7->Z7_TPCLIEN, SZ7->Z7_UFCLI)[1]
               //--------------------------
               If SB1->B1_RASTRO $ "SL"  //Rastro(SB1->B1_COD)
                  _nRecno := SB1->(RECNO())
                  aSldLote := SldPorLote(SB1->B1_COD,SB1->B1_LOCPAD,nQuant,nil,,,,,,,,.F.,,,dDataBase,.T.,.F.)
                  SB1->(dbGoto(_nRecno))
                  If Len(aSldLote) > 0
                     For i := 1 to Len(aSldLote)
                        If (aSldLote[i,7]) > (dDataBase + (30 * SZ9->Z9_VALLOTE))
                           AADD(aSelecao,{SB1->B1_COD, SB1->B1_DESC, SB1->B1_UM, nPreco})  // 13/07/20 - machado
                           aSelecao := fClassifica(aSelecao, cCodSeg)
                           If Len(aSelecao) > 0
                              Exit
                           EndIf
                        EndIf
                     Next
                  EndIf
               Else
                  AADD(aSelecao,{SB1->B1_COD, SB1->B1_DESC, SB1->B1_UM, nPreco })  // 13/07/20 - machado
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
//********************************************************************
