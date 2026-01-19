#INCLUDE "PROTHEUS.CH"

User Function SF2460I()	
	Local aAreaSE1 := SE1->( GetArea() )
	Local aAreaSA1 := SA1->( GetArea() )
	Local lCbrEmis := .F.
	Local nValEmis := GetNewPar("MV_ZVLRCBR", 0)
	
	//adicionado por Everson da Costa Almeida 26/06/2017

	fCalcula()
	
	dbSelectArea("SA1")
	SA1->( dbSetOrder(1) )
	If SA1->( dbSeek(xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA) )
		
		If SA1->( FieldPos("A1_ZCBREMS") ) > 0 .And. SA1->A1_ZCBREMS
			
			lCbrEmis := .T.
			
		EndIf
		
	EndIf
	
	If lCbrEmis .And. nValEmis > 0
		
		dbSelectArea("SE1")
		SE1->( dbSetOrder(2) ) // FILIAL+CLIENTE+LOJA+PREFIXO+NUM+PARCELA+TIPO
		SE1->( dbSeek(xFilial("SE1") + SF2->F2_CLIENTE + SF2->F2_LOJA + SF2->F2_PREFIXO + SF2->F2_DUPL) ) // Posiciona no primeiro título para colocar o valor da emissão do boleto.
		
		While !SE1->( Eof() ) .And. SE1->E1_FILIAL == xFilial("SE1") .And. SE1->E1_CLIENTE == SF2->F2_CLIENTE .And. SE1->E1_LOJA == SF2->F2_LOJA .And. ;
			SE1->E1_PREFIXO == SF2->F2_PREFIXO .And. SE1->E1_NUM == SF2->F2_DUPL
			
			RecLock("SE1", .F.)
				
				SE1->E1_ACRESC  := nValEmis
				SE1->E1_SDACRES := nValEmis
				
				If SE1->( FieldPos("E1_ZTITTAR") ) > 0
					
					SE1->E1_ZTITTAR := .T.
					
				EndIf
				
			SE1->( MSUnlock() )
			
			SE1->( dbSkip() )
			
		EndDo
		
	EndIf
	
	RestArea(aAreaSA1)
	RestArea(aAreaSE1)
	
Return .T.



Static Function fCalcula()

	Local aArea	:= GetArea()

	DbSelectArea("SFC")
	DbSetOrder(1)

	DbSelectArea("SFB")
	DbSetOrder(1)

	DbSelectArea("SD2")
	DbSetOrder(3)

	DbSelectArea("CD2")
	DbSetOrder(1)	// Por Cliente

	DbSelectArea("SF3")
	DbSetOrder(1)

	DbSelectArea("SF4")
	DbSetOrder(1)

	DbSelectArea("SFT")
	DbSetOrder(1)
	MsSeek(xFilial("SFT") + "S" + SF2->(F2_SERIE+F2_DOC+F2_CLIENTE+F2_LOJA))
	//FT_FILIAL, FT_TIPOMOV, FT_SERIE, FT_NFISCAL, FT_CLIEFOR, FT_LOJA, FT_ITEM, FT_PRODUTO
	While !SFT->(Eof()) .and. 	SFT->(FT_FILIAL+FT_TIPOMOV+FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA) == ;
			xFilial("SFT") + "S" + SF2->(F2_SERIE+F2_DOC+F2_CLIENTE+F2_LOJA)
	
		IF SD2->(MsSeek(xFilial("SD2") + SFT->(FT_NFISCAL+FT_SERIE+FT_CLIEFOR+FT_LOJA+FT_PRODUTO+FT_ITEM)))
		
			SF4->(xFilial("SF4") + SD2->D2_TES)
		
			IF SFC->(MsSeek(xFilial("SFC") + SD2->D2_TES))
				While !SFC->(Eof()) .and. SFC->(FC_FILIAL+FC_TES) == xFilial("SFC") + SD2->D2_TES
				
					IF SFB->(MsSeek(xFilial("SFB") + SFC->FC_IMPOSTO))

						RecLock("SFT",.F.)
						&("SFT->FT_BASIMP"+SFB->FB_CPOLVRO) := &("SD2->D2_BASIMP"+SFB->FB_CPOLVRO)
						&("SFT->FT_ALQIMP"+SFB->FB_CPOLVRO) := &("SD2->D2_ALQIMP"+SFB->FB_CPOLVRO)
						&("SFT->FT_VALIMP"+SFB->FB_CPOLVRO) := &("SD2->D2_VALIMP"+SFB->FB_CPOLVRO)
						MsUnLock()
					
					// F3_FILIAL, F3_ENTRADA, F3_NFISCAL, F3_SERIE, F3_CLIEFOR, F3_LOJA, F3_CFO, F3_ALIQICM, R_E_C_N_O_, D_E_L_E_T_
						RecLock("SF3",!SF3->(MsSeek(xFilial("SF3") + DtoS(SF2->F2_EMISSAO) + SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA) + SD2->D2_CF )))
						&("SF3->F3_BASIMP"+SFB->FB_CPOLVRO) += &("SD2->D2_BASIMP"+SFB->FB_CPOLVRO)
						&("SF3->F3_VALIMP"+SFB->FB_CPOLVRO) += &("SD2->D2_VALIMP"+SFB->FB_CPOLVRO)
						MsUnLock()

						Do Case
						//Case SFB->FB_CPOLVRO $ "7"
						Case SFB->FB_CPOLVRO $ "3"
							RecLock("SFT",.F.)
							SFT->FT_BASERET	:= &("SFT->FT_BASIMP"+SFB->FB_CPOLVRO)
							SFT->FT_ALIQSOL	:= &("SFT->FT_ALQIMP"+SFB->FB_CPOLVRO)
							SFT->FT_ICMSRET	:= &("SFT->FT_VALIMP"+SFB->FB_CPOLVRO)
							MsUnLock()
							RecLock("SF3",.F.)
							SF3->F3_BASERET	:= &("SF3->F3_BASIMP"+SFB->FB_CPOLVRO)
							SF3->F3_ICMSRET	:= &("SF3->F3_VALIMP"+SFB->FB_CPOLVRO)
							MsUnLock()
							
							RecLock("SF2",.F.)
							//Alterado 30/10/2015 - Bruno Silva - TRS
							&("SF2->F2_BASIMP"+SFB->FB_CPOLVRO) := &("SF3->F3_BASIMP"+SFB->FB_CPOLVRO)
							SF2->F2_BRICMS	:= &("SF2->F2_BASIMP"+SFB->FB_CPOLVRO)
							SF2->F2_ICMSRET	:= &("SF2->F2_VALIMP"+SFB->FB_CPOLVRO)
							MsUnLock()
							RecLock("SD2",.F.)
							SD2->D2_BRICMS	:= &("SD2->D2_BASIMP"+SFB->FB_CPOLVRO)
							SD2->D2_ALIQSOL	:= &("SD2->D2_ALQIMP"+SFB->FB_CPOLVRO)
							SD2->D2_ICMSRET	:= &("SD2->D2_VALIMP"+SFB->FB_CPOLVRO)
							MsUnLock()
				
						endcase

						If !Empty(SFB->FB_MCOD)
						//CD2_FILIAL, CD2_TPMOV, CD2_SERIE, CD2_DOC, CD2_CODCLI, CD2_LOJCLI, CD2_ITEM, CD2_CODPRO, CD2_IMP
							DbSelectArea("CD2")
							DbSetOrder(1)	// Por Cliente
							RecLock("CD2",!CD2->(MsSeek(xFilial("CD2") + SFT->(FT_TIPOMOV+FT_SERIE+FT_NFISCAL+FT_CLIEFOR+FT_LOJA+FT_ITEM+FT_PRODUTO)+SFB->FB_MCOD)))
							CD2->CD2_FILIAL		:= xFilial("CD2")
							CD2->CD2_TPMOV		:= SFT->FT_TIPOMOV
							CD2->CD2_DOC		:= SFT->FT_NFISCAL
							CD2->CD2_SERIE		:= SFT->FT_SERIE
							
							// Alterado para gravar no campo FORNCECEDOR, para notas tipo D/B - Bruno - TOTVS RS Serra - 10/09/2015
							If SD2->D2_TIPO $ "D/B"
								CD2->CD2_CODFOR		:= SFT->FT_CLIEFOR
								CD2->CD2_LOJFOR		:= SFT->FT_LOJA
							Else
								CD2->CD2_CODCLI		:= SFT->FT_CLIEFOR
								CD2->CD2_LOJCLI		:= SFT->FT_LOJA
							EndIf
							
							CD2->CD2_ITEM		:= SFT->FT_ITEM
							CD2->CD2_CODPRO		:= SFT->FT_PRODUTO
							CD2->CD2_IMP		:= SFB->FB_MCOD
							CD2->CD2_ORIGEM		:= SubStr(SFT->FT_CLASFIS,1,1)
							do case
							Case SFB->FB_MCOD == "ICM"
								CD2->CD2_CST	:= SubStr(SFT->FT_CLASFIS,2,2)
								CD2->CD2_MODBC	:= "3"
							Case SFB->FB_MCOD == "SOL"
								CD2->CD2_CST	:= SubStr(SFT->FT_CLASFIS,2,2)
								CD2->CD2_MODBC	:= "2"
							Case SFB->FB_MCOD == "IPI"
								CD2->CD2_CST	:= SF4->F4_CTIPI
							Case SFB->FB_MCOD == "PS2"
								CD2->CD2_CST	:= SF4->F4_CSTPIS
							Case SFB->FB_MCOD == "CF2"
								CD2->CD2_CST	:= SF4->F4_CSTCOF
							endcase
							CD2->CD2_BC			:= &("SD2->D2_BASIMP"+SFB->FB_CPOLVRO)
							CD2->CD2_ALIQ		:= &("SD2->D2_ALQIMP"+SFB->FB_CPOLVRO)
							CD2->CD2_VLTRIB		:= &("SD2->D2_VALIMP"+SFB->FB_CPOLVRO)
							CD2->CD2_QTRIB		:= SFT->FT_QUANT
							CD2->CD2_FORMU		:= ""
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


