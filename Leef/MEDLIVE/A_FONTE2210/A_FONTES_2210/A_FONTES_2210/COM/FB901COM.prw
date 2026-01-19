//{IX} ================================================================================
//{IX} 000023 = User Function FB901COM()
//{IX} 000130 = Static Function _GetICMS()
//{IX} ================================================================================
#Include 'Protheus.ch'
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ FB901COM ³ Autor ³ Felipe S. Raota             ³ Data ³ 11/06/15  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ³ TRS              ³Contato ³ felipe.raota@totvs.com.br             ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Cálculo de ICMS-ST para PMC - Entradas.                           ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
// Atualizações Feitas:
// Nícolas Chinellato - 15/06/2016 - Problemas com as converções dos valores (B1_EDICONV)
// Leef - Machado - CH 62079 - Inclusao do PMPF - 05/01/2023
// Leef - Machado - CH 64979 - Inclusao do MVA - 21/11/23
User Function FB901COM()
   // utilizado nos IMPOSTOS VARIAVEIS - MATA995
   Local aArea  := GetArea()
   Local cCalculo  := ParamIXB[1]
   Local nItem     := ParamIXB[2]
   Local xRet   := 0
   Local cZFranca  := ""
   Local nAliqIcms := 0
   Local nRedST  := 0
   Local cTes   := ""
   Local nQtd   := 0
   Local cProduto  := 0
   Local nVIcmProp := 0
   Local nVlrBase  := 0
   Local nMBase    := 0
   Local nValMerc  := 0
   Local cA1Cod    := ""
   Local cA1Loja   := ""
   Local cUFOrigem := ""
   Local cUFDestin := ""
   //
   local cLFUsaPMPF:=ALLTRIM(GetMV("LF_USAPMPF"))  // Estados que usam PMPF separados por ;
   local lUsaPmPf  :=sa1->a1_est$cLFUsaPMPF
   local lUsaMVA   := .f.
   Private MVESTICM  :=getmv("MV_ESTICM")
   //
   nQtd       := MafisRet(nItem,"IT_QUANT")
   cProduto   := MafisRet(nItem,"IT_PRODUTO")
   nVIcmProp  := MafisRet(nItem,"IT_VALICM")
   ////
   nValMerc   := MafisRet(nItem,"IT_VALMERC")
   cA1Cod     := MafisRet(,"NF_CODCLIFOR")
   cA1Loja    := MafisRet(,"NF_LOJA")
   cUfOrigem  := MafisRet(,"NF_UFORIGEM")
   cUfDestin  := MafisRet(,"NF_UFDEST")
   ////
   cTes       := MafisRet(nItem,"IT_TES")
   nAliqIcms  := _GetICMS()
   If MaFisRet(,"NF_OPERNF") == "E"
      cZFranca := "N" // Entradas não precisa tratar Zona Franca
   Else
      cZFranca := IIF(Empty(SA1->A1_SUFRAMA),"N","S")
   Endif
   DbSelectArea("SB1")
   SB1->(dbSetOrder(1))
   If SB1->(MsSeek(xFilial("SB1") + cProduto))
      //
      dbSelectArea("SF4")
      SF4->(dbSetOrder(1))
      dbSeek(xFilial("SF4") + cTes)
      // Caso exista Perc de Redução em Impostos variaveis SFC, utiliza o campo FC_BASE senão B1_MBASE
      dbSelectArea("SFC")
      SFC->(dbSetOrder(2)) // FC_TES + FC_IMPOSTO
      If SFC->(dbSeek(xFilial("SF4") + cTes + "ST ")) .And. SFC->FC_BASE > 0
         nMBase := SFC->FC_BASE
      Else
         nMBase := SB1->B1_MBASE
      EndIf
      //
      nVlrBase:=0
      // ---------------------
      // ABAIXO
      // trocado busca para B1_CODGTIN (era B1_CODBAR) em 29/08/23 
      // Leef - Mauricio / Machado
      // ---------------------
      //dbselectarea("SA1")
      //dbsetorder(1)
      //dbseek(xFilial("SA1")+cA1Cod+cA1Loja)
      IF lUsaPmPf
         // tabela PMPF
         DbSelectArea("SZS")
         dbsetorder(1)  // ZS_FILIAL+ZS_GTIN
         dbseek(xFilial("SZS")+sb1->B1_CODGTIN)
         nVlrBase := SZS->ZS_PMPF / SB1->B1_EDICONV
         IF nVlrBase==0
            lUsaPmpf:=.f.
         endif   
      endif
      if nVlrBase==0
         // tabela PMC
         dbSelectArea("SZA")
         dbSetOrder(1)  // ZA_FILIAL+ZA_EAN+ZA_ZFRANCA+ZA_PERCENT
         DBSeek( xFilial("SZA") + SB1->B1_CODGTIN + cZFranca + Alltrim(Str(nAliqIcms)) )
         nVlrBase := SZA->ZA_VALOR / SB1->B1_EDICONV
      endif
      //----------------------
      if nVlrBase==0
         // tabela MVA
         aSF7:=u_BuscaSF7(cProduto, cA1Cod, cA1Loja, cUfOrigem, cUfDestin, nValMerc)  // base, aliquota, valor
         nVlrBase :=aSF7[1] 
         nAliqIcms:=aSF7[2]
         lUsaMva:=(nVlrBase>0)
      endif
      ////----------------------
      If nVlrBase>0
         Do Case
               //*************************
               // 1 - Aliquota do Imposto
               //*************************
            Case cCalculo == "A"
               //Alterado 22/10/2015 - Bruno Silva - TRS
               if nVlrBase > 0
                  xRet := nAliqIcms
               Else
                  xRet := 0
               EndIf
               //*********************
               // 2 - Base do imposto
               //*********************
            Case cCalculo == "B"
               if lUsaPmPf
                  nRedST := 0
               else    
                  nRedST := nVlrBase * (nMBase / 100)
               endif
               if lUsaMVA
                  xRet := (nVlrBase - nRedST)
               else   
                  xRet := (nVlrBase - nRedST)* nQtd
               endif   
               //**********************
               // 3 - Valor do Imposto
               //**********************
            Case cCalculo == "V"
               if lUsaPmPf
                  nRedST := 0
               else    
                  nRedST := nVlrBase * (nMBase / 100)
               endif
               if lUsaMva
                  xRet  := Round(((((nVlrBase - nRedST) * (nAliqIcms / 100)) ) - nVIcmProp),2)  //
               else   
                  xRet  := Round(((((nVlrBase - nRedST) * (nAliqIcms / 100)) * nQtd) - nVIcmProp),2)  //
               endif   
               //Alterado 23/10/2015 - Bruno Silva - TRS
               if nVlrBase == 0
                  xRet := 0
               EndIf
               if xret<0
                  xret:=0
               endif   
         EndCase
      Endif
   Endif
   restArea(aArea)
Return xRet
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ³ _GetICMS   ³ Autor ³ Felipe S. Raota            ³ Data ³ 12/06/15 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ³ Busca % de ICMS de acordo com o estado.                           ³±±
//±±³          ³                                                                   ³±±
//±±³          ³                                                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ FB901COM                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function _GetICMS()
   Local cEst   := MafisRet(,"NF_UFDEST")
   Local nIcms  := 0
   Local cParIcm := GetMV("MV_ESTICM")
   Local nLen  := 2
   IF MaFisRet(,"NF_OPERNF") == "E"
      nIcms := Val(SubStr(cParIcm,AT(cEst,cParIcm)+2,2))
   else
      //if AllTrim(cEst) $ "RS-RO" // machado ch 58929 - 24/01/22
      if AllTrim(cEst) $ "RO"
         nLen := 4
      endif
      nIcms := Val(SubStr(cParIcm, At(cEst,cParIcm)+2, nLen))
   endif
Return nIcms
//************************************************************
user function BuscaSF7(cB1Cod, cA1Cod, cA1Loja, cUfOrigem, cUfDestin, nValMerc)
   local aRetSF7 :={0,0,0}  // base, aliquota, valor
   local aSf7Area:=getarea()
   local cFilSF7 :=xFilial("SF7")
   local cFilSA1 :=xFilial("SA1")
   local cFilSB1 :=xFilial("SB1")
   //--------------
   DbSelectArea("SB1")
   dbSetOrder(1)
   DbSeek(cFilSB1 + cB1Cod)
   //--------------
   dbselectarea("SA1")
   dbsetorder(1)
   dbseek(cFilSA1+cA1Cod+cA1Loja)
   //--------------
   dbSelectArea("SF7")
   dbsetorder(1)  // FILIAL+GRTRIB+GRPCLI+SEQUEN
   //--------------
   // primeira busca = exata
   dbseek(cFilSF7+sb1->b1_grtrib+sa1->a1_grptrib)
   do while !eof() .and. sb1->b1_grtrib==sf7->f7_grtrib .and. sa1->a1_grptrib==sf7->f7_grpcli
      if cUfDestin==sf7->f7_est .and. sf7->f7_tipocli==sa1->a1_tipo
         aRetSF7[1]:= nValMerc*(1+(sf7->f7_margem/100))
         if cUfOrigem==cUfDestin
            aRetSF7[2]:= sf7->f7_aliqint
         else    
            aRetSF7[2]:= sf7->f7_aliqext
         endif   
         if aRetSF7[2]==0
            aRetSF7[2] := Val(Subs(MVESTICM ,AT(cUfDestin, MVESTICM)+2,2))
         endif
         aRetSF7[3]:=aRetSF7[1]*(aRetSF7[2]/100)
         exit
      endif
      dbskip()
   enddo
   //--------------------
   if aRetSF7[1]==0
      // segunda busca, geral
      dbseek(cFilSF7+sb1->b1_grtrib+sa1->a1_grptrib)
      do while !eof() .and. sb1->b1_grtrib==sf7->f7_grtrib .and. sa1->a1_grptrib==sf7->f7_grpcli
         if cUfDestin==sf7->f7_est .and. sf7->f7_tipocli=='*'
            aRetSF7[1]:= nValMerc*(1+(sf7->f7_margem/100))
            if cUfOrigem==cUfDestin
               aRetSF7[2]:= sf7->f7_aliqint
            else    
               aRetSF7[2]:= sf7->f7_aliqext
            endif  
            if aRetSF7[2]==0
               aRetSF7[2] := Val(Subs(MVESTICM ,AT(cUfDestin, MVESTICM)+2,2))
            endif 
            aRetSF7[3]:=aRetSF7[1]*(aRetSF7[2]/100)
            exit
         endif
         dbskip()
      enddo
   endif   
   restarea(aSF7Area)
return aRetSf7  // base, aliquota, valor
//************************************************************
