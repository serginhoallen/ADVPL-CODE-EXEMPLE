#Include "TopConn.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'


/*/{Protheus.doc} M460Fim
//Ponto de entrada na geracao da nota fiscal de saida 
@author celso.junior
@since 07/06/2019
@version 1.0
@type function
/*/
User Function M460Fim()

	Local _aArea	:= GetArea()
	Local aAreaSC6	:= SC6->(GetArea())
	Local aAreaSD2	:= SD2->(GetArea())
	Local aAreaSB1	:= SB1->(GetArea())
	Local aAreaCD7	:= CD7->(GetArea())
	Local _nPosSD2  := SD2->(Recno())
	Local lGrvCD7
    
	// #28587 Limpa campos de lote quando faturamento parcial. Mauro - Solutio. 20/11/2020.
	DbSelectArea("SD2")
	DbSetOrder(3)	// D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	If dbSeek( xFilial("SD2") + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA)
    
		Do While !SD2->(Eof()) .And. SD2->D2_DOC + SD2->D2_SERIE + SD2->D2_CLIENTE + SD2->D2_LOJA = SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA

			DbSelectArea("SC6")
			DbSetOrder(1) // C6_FILIAL, C6_NUM, C6_ITEM, C6_PRODUTO, R_E_C_N_O_, D_E_L_E_T_
			If DbSeek(xFilial("SC6") + SD2->D2_PEDIDO + SD2->D2_ITEMPV + SD2->D2_COD)
				If SC6->C6_QTDENT > 0
					RecLock("SC6",.F.)
					SC6->C6_LOTECTL := ""
					SC6->C6_LOCALIZ := ""
					MsUnlock()
				EndIf
			Endif
			//------ Leef - Douglas - CH 60212 - 08/07/2022 --------------------
			If cFilAnt $ SuperGetMV("LF_FILANV")
				DbSelectArea("SB1")
				DbSetOrder(1)
				DbSeek(xFilial("SB1") + SC6->C6_PRODUTO)
				If Substr(SB1->B1_POSIPI,1,4) $ SuperGetMV("LF_NCMANV")
					lGrvCD7:=.T.
					DbSelectArea("CD7")
					DbSetOrder(1)

					If DbSeek(xFilial("CD7") + "S" + SD2->D2_SERIE + SD2->D2_DOC + SD2->D2_CLIENTE + SD2->D2_LOJA + SD2->D2_ITEM + SD2->D2_COD)
						lGrvCD7:=.f.
					endif
					RecLock("CD7",lGrvCD7)
					if lGrvCD7
						CD7->CD7_FILIAL   := SD2->D2_FILIAL
						CD7->CD7_TPMOV    := "S"
						CD7->CD7_SDOC     := SD2->D2_SERIE
						CD7->CD7_DOC      := SD2->D2_DOC
						CD7->CD7_SERIE    := SD2->D2_SERIE
						CD7->CD7_CLIFOR   := SD2->D2_CLIENTE
						CD7->CD7_LOJA     := SD2->D2_LOJA
						CD7->CD7_ITEM     := SD2->D2_ITEM
						CD7->CD7_COD      := SD2->D2_COD
						CD7->CD7_FABRIC   := SD2->D2_DFABRIC
						CD7->CD7_QTDLOT   := SD2->D2_QUANT
					endif
					CD7->CD7_LOTE     := SD2->D2_LOTECTL
					CD7->CD7_VALID    := SD2->D2_DTVALID
					If !Empty(SC6->C6_CODANV)
					   If Len(alltrim(SC6->C6_CODANV)) == 11
					      CD7->CD7_CODANV   := '00'+SC6->C6_CODANV
					   else
					      CD7->CD7_CODANV := SC6->C6_CODANV
					   EndIf
					Else 
                       If Len(alltrim(SB1->B1_RMS)) == 11
					      CD7->CD7_CODANV   := '00'+SB1->B1_RMS
					   else
					      CD7->CD7_CODANV := SB1->B1_RMS
					   EndIf
					Endif
					CD7->(Msunlock())

					DbSelectArea("SB1")
					DbSetOrder(1)
					DbSeek(xFilial("SB1") + SD2->D2_COD)

					If EMPTY(SB1->B1_RMS)
						RecLock("SB1",.F.)
						SB1->B1_RMS := SC6->C6_CODANV
						SB1->(Msunlock())
					endif
				EndIf
			Endif
			//------------------------------------------------------------------
			DbSelectArea("SD2")
			DbSkip()

		EndDo
	EndIf

	RestArea(aAreaSB1)
	RestArea(aAreaCD7)
	RestArea(aAreaSC6)
	RestArea(aAreaSD2)
	RestArea(_aArea)
	sd2->(dbGoto(_nPosSD2))
Return()
