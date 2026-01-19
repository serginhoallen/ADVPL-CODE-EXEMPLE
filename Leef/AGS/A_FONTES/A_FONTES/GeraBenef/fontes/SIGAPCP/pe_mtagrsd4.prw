#Include 'rwmake.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³PE_MTAGRSD4 ºAutor ³Microsiga           º Data ³  11/02/13  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE para alteracao do empenho da OP de Beneficamento         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11                                                      º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MTAGRSD4()

	Local aArea     := GetArea()
	Local aAreaSA2  := SA2->(GetArea())
	Local aAreaSG2  := SG2->(GetArea())
	Local aAreaSB2  := SB2->(GetArea())
	Local aAreaSB1  := SB1->(GetArea())
	Local aAreaSD4  := SD4->(GetArea())
	Local aAreaSC2  := SC2->(GetArea())
	Local lEhOPBN   := .F.
	Local cProdEmp  := SD4->D4_COD
	Local cLocEmp   := SD4->D4_LOCAL
	Local nQtdEmp   := SD4->D4_QUANT
	Local cFornG2   := SC2->C2_FORNEC
	Local cLojaG2   := SC2->C2_LOJA
	Local cNum      := SC2->C2_NUM
	Local cProd	    := SC2->C2_PRODUTO
	Local cRot      := SC2->C2_ROTEIRO


	If !Empty(SC2->C2_FORNEC)

		if (u_valProdRot(cProd,cRot,@cFornG2,@cLojaG2))
			SA2->(DbSetOrder(1))
			SA2->(dbSeek(xFilial('SA2')+cFornG2+cLojaG2,.f.))
			if !Empty(SA2->A2_LOCBN)
				If !Empty(cFornG2)
					lEhOPBN   := .T.
					RecLock('SD4',.f.)
					SD4->D4_LOCAL:=SA2->A2_LOCBN
					msunlock()
				endif
	  /*      if Empty(SC2->C2_FORNEC)
		  		RecLock('SC2',.f.)
				SC2->C2_FORNEC := cFornG2
				SC2->C2_LOJA   := cLojaG2
				MsUnlock()
				EndIf]
	  */
			EndIf
		endif
		//Apos trocar o SD4, preciso atualizar o SB2, SB8, SBF, pois ele ja havia atualizado os saldos antes deste PE
		cLocAtu := ''
		dbSelectArea('SB1')
		dbSetOrder(1)
		dbSeek(xFilial('SB1')+cProdEmp,.f.)
		If SB1->B1_APROPRI == 'I'
			cLocAtu := GetMv('MV_LOCPROC')
		Else
			cLocAtu := SB1->B1_LOCPAD
		EndIf
		if lEhOPBN
			If SC2->C2_TPOP == 'F' //Firme
				dbSelectArea('SB2')
				dbSetOrder(1)
				If dbSeek(xFilial('SB2')+cProdEmp+cLocEmp,.f.)
					RecLock('SB2',.f.)
					SB2->B2_QEMP -= nQtdEmp
					MsUnlock()
				EndIf
				dbSelectArea('SB2')
				dbSetOrder(1)
				If dbSeek(xFilial('SB2')+cProdEmp+SA2->A2_LOCBN,.f.)
					RecLock('SB2',.f.)
					SB2->B2_QEMP += nQtdEmp
					MsUnlock()
				EndIf

			ElseIf SC2->C2_TPOP == 'P' //Prevista

				dbSelectArea('SB2')
				dbSetOrder(1)
				If dbSeek(xFilial('SB2')+cProdEmp+cLocEmp,.f.)
					RecLock('SB2',.f.)
					SB2->B2_QEMPPRE -= nQtdEmp
					MsUnlock()
				EndIf

				dbSelectArea('SB2')
				dbSetOrder(1)
				If dbSeek(xFilial('SB2')+cProdEmp+SA2->A2_LOCBN,.f.)
					RecLock('SB2',.f.)
					SB2->B2_QEMPPRE += nQtdEmp
					MsUnlock()
				EndIf

			EndIf
		endif



	Endif

	RestArea(aAreaSC2)
	RestArea(aAreaSD4)
	RestArea(aAreaSB1)
	RestArea(aAreaSB2)
	RestArea(aAreaSG2)
	RestArea(aAreaSA2)
	RestArea(aArea)
Return
