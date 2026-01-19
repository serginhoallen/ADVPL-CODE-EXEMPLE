//{IX} ================================================================================
//{IX} 000023 = User Function GQREENTR()
//{IX} ================================================================================
#Include"Protheus.ch"


///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³GQREENTR  ºAutor  ³Diego Peruzzo       º Data ³  15/06/2015 º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDesc.     ³P.E. para gravar os IV's na SFT e CD2                       º±±
//±±º          ³                                                            º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ Medilar                                                    º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/


User Function GQREENTR()
   Local aArea := GetArea()
   local filcd2:=xFilial("CD2")

   DbSelectArea("SFC")
   DbSetOrder(1)

   DbSelectArea("SFB")
   DbSetOrder(1)

   DbSelectArea("SD1")
   DbSetOrder(1)

   DbSelectArea("CD2")
   DbSetOrder(2) // Por Fornecedor

   DbSelectArea("SF3")
   DbSetOrder(1)

   DbSelectArea("SF4")
   DbSetOrder(1)

   DbSelectArea("SFT")
   DbSetOrder(1)
   MsSeek(xFilial("SFT") + "E" + SF1->(F1_SERIE+F1_DOC+F1_FORNECE+F1_LOJA))
   //FT_FILIAL, FT_TIPOMOV, FT_SERIE, FT_NFISCAL, FT_CLIEFOR, FT_LOJA, FT_ITEM, FT_PRODUTO
   While !SFT->(Eof()) .and.  SFT->(FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA) == ;
      xFilial("SFT") + "E" + SF1->(F1_SERIE+F1_DOC+F1_FORNECE+F1_LOJA)

      IF SD1->(MsSeek(xFilial("SD1") + SFT->(FT_NFISCAL+FT_SERIE+FT_CLIEFOR+FT_LOJA+FT_PRODUTO+FT_ITEM)))

         //SF4->(xFilial("SF4") + SD1->D1_TES)
         SF4->(MsSeek(xFilial("SF4") + SD1->D1_TES))

         IF SFC->(MsSeek(xFilial("SFC") + SD1->D1_TES))
            While !SFC->(Eof()) .and. SFC->(FC_FILIAL+FC_TES) == xFilial("SFC") + SD1->D1_TES

               If SFB->(MsSeek(xFilial("SFB") + SFC->FC_IMPOSTO))
                  RecLock("SFT",.F.)
                  &("SFT->FT_BASIMP"+SFB->FB_CPOLVRO) := &("SD1->D1_BASIMP"+SFB->FB_CPOLVRO)
                  &("SFT->FT_ALQIMP"+SFB->FB_CPOLVRO) := &("SD1->D1_ALQIMP"+SFB->FB_CPOLVRO)
                  &("SFT->FT_VALIMP"+SFB->FB_CPOLVRO) := &("SD1->D1_VALIMP"+SFB->FB_CPOLVRO)
                  MsUnLock()

                  // F3_FILIAL, F3_ENTRADA, F3_NFISCAL, F3_SERIE, F3_CLIEFOR, F3_LOJA, F3_CFO, F3_ALIQICM, R_E_C_N_O_, D_E_L_E_T_
                  //RecLock("SF3",!SF3->(MsSeek(xFilial("SF3") + DtoS(SF1->F1_EMISSAO) + SF1->(F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA) + SD1->D1_CF )))
                  RecLock("SF3",!SF3->(MsSeek(xFilial("SF3") + DtoS(SF1->F1_DTDIGIT) + SF1->(F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA) + SD1->D1_CF )))
                  &("SF3->F3_BASIMP"+SFB->FB_CPOLVRO) += &("SD1->D1_BASIMP"+SFB->FB_CPOLVRO)
                  &("SF3->F3_VALIMP"+SFB->FB_CPOLVRO) += &("SD1->D1_VALIMP"+SFB->FB_CPOLVRO)
                  MsUnLock()

                  Do Case
                        //Case SFB->FB_CPOLVRO $ "7"
                     Case SFB->FB_CPOLVRO $ "3"
                        RecLock("SFT",.F.)
                        SFT->FT_BASERET := &("SFT->FT_BASIMP"+SFB->FB_CPOLVRO)
                        SFT->FT_ALIQSOL := &("SFT->FT_ALQIMP"+SFB->FB_CPOLVRO)
                        SFT->FT_ICMSRET := &("SFT->FT_VALIMP"+SFB->FB_CPOLVRO)
                        MsUnLock()
                        RecLock("SF3",.F.)
                        SF3->F3_BASERET := &("SF3->F3_BASIMP"+SFB->FB_CPOLVRO)
                        SF3->F3_ICMSRET := &("SF3->F3_VALIMP"+SFB->FB_CPOLVRO)
                        MsUnLock()

                        RecLock("SF1",.F.)
                        //Alterado 23/10/2015 - Bruno Silva - TRS
                        &("SF1->F1_BASIMP"+SFB->FB_CPOLVRO) := &("SF3->F3_BASIMP"+SFB->FB_CPOLVRO)
                        SF1->F1_BRICMS := &("SF1->F1_BASIMP"+SFB->FB_CPOLVRO)
                        SF1->F1_ICMSRET := &("SF1->F1_VALIMP"+SFB->FB_CPOLVRO)


                        MsUnLock()
                        RecLock("SD1",.F.)
                        SD1->D1_BRICMS := &("SD1->D1_BASIMP"+SFB->FB_CPOLVRO)
                        SD1->D1_ALIQSOL := &("SD1->D1_ALQIMP"+SFB->FB_CPOLVRO)
                        SD1->D1_ICMSRET := &("SD1->D1_VALIMP"+SFB->FB_CPOLVRO)
                        MsUnLock()

                  endcase

                  IF !Empty(SFB->FB_MCOD)
                     dbSelectArea("CD2")
                     dbSetOrder(2)  // CD2_FILIAL+CD2_TPMOV+CD2_SERIE+CD2_DOC+CD2_CODFOR+CD2_LOJFOR+CD2_ITEM+CD2_CODPRO+CD2_IMP
                     // CHAVE UNICA
                     //                      CD2_FILIAL+CD2_TPMOV      +CD2_SERIE    +CD2_DOC        +CD2_CODCLI     +CD2_LOJCLI  +CD2_CODFOR     +CD2_LOJFOR  +CD2_ITEM    +CD2_CODPRO     +CD2_IMP
                     //--------------------------------------------------------------
                     //IF !EXISTUNICO("CD2",   filcd2    +SFT->FT_TIPOMOV+SFT->FT_SERIE+SFT->FT_NFISCAL+                            +SFT->FT_CLIEFOR+SFT->FT_LOJA+SFT->FT_ITEM+SFT->FT_PRODUTO+SFB->FB_MCOD
                     
                     
                     
                     
                     DbSeek(filcd2 + SFT->FT_TIPOMOV+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR+SFT->FT_LOJA+SFT->FT_ITEM+SFT->FT_PRODUTO+SFB->FB_MCOD)
                     RecLock("CD2",!found())
                     CD2->CD2_FILIAL := filcd2
                     CD2->CD2_TPMOV  := SFT->FT_TIPOMOV
                     CD2->CD2_DOC    := SFT->FT_NFISCAL
                     CD2->CD2_SERIE  := SFT->FT_SERIE

                     // Alterado para gravar no campo CLIENTE para notas tipo D/B - Bruno - TOTVS RS Serra - 10/09/2015
                     If SD1->D1_TIPO $ "D/B"
                        CD2->CD2_CODCLI := SFT->FT_CLIEFOR
                        CD2->CD2_LOJCLI := SFT->FT_LOJA
                     Else
                        CD2->CD2_CODFOR := SFT->FT_CLIEFOR
                        CD2->CD2_LOJFOR := SFT->FT_LOJA
                     EndIf

                     CD2->CD2_ITEM  := SFT->FT_ITEM
                     CD2->CD2_CODPRO  := SFT->FT_PRODUTO
                     CD2->CD2_IMP  := SFB->FB_MCOD
                     CD2->CD2_ORIGEM  := SubStr(SFT->FT_CLASFIS,1,1)

                     do case
                        Case SFB->FB_MCOD == "ICM"
                           CD2->CD2_CST := SubStr(SFT->FT_CLASFIS,2,2)
                           CD2->CD2_MODBC := "3"
                        Case SFB->FB_MCOD == "IPI"
                           CD2->CD2_CST := SF4->F4_CTIPI
                        Case SFB->FB_MCOD == "PS2"
                           CD2->CD2_CST := SF4->F4_CSTPIS
                        Case SFB->FB_MCOD == "CF2"
                           CD2->CD2_CST := SF4->F4_CSTCOF
                     endcase
                     CD2->CD2_BC   := &("SD1->D1_BASIMP"+SFB->FB_CPOLVRO)
                     CD2->CD2_ALIQ  := &("SD1->D1_ALQIMP"+SFB->FB_CPOLVRO)
                     CD2->CD2_VLTRIB  := &("SD1->D1_VALIMP"+SFB->FB_CPOLVRO)
                     CD2->CD2_QTRIB  := SFT->FT_QUANT
                     CD2->CD2_FORMU  := SF1->F1_FORMUL
                     MsUnLock()
                  endif

               endif

               SFC->(DbSkip())
            end
         endif

      endif

      SFT->(DbSkip())
   End

   RestArea(aArea)
Return
