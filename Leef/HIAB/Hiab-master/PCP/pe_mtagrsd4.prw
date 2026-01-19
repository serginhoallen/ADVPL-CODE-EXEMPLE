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
Local cFornec   := ''
Local cLoja     := ''
Local cProdEmp  := SD4->D4_COD
Local cLocEmp   := SD4->D4_LOCAL
Local nQtdEmp   := SD4->D4_QUANT


//Verificar se pelo roteiro de operações existe o fornecedor BN
dbSelectArea('SG2')
dbSetOrder(1)
If dbSeek(xFilial('SG2')+SC2->C2_PRODUTO+SC2->C2_ROTEIRO,.f.)
	
	While !EOF() .and. SG2->(G2_FILIAL+G2_PRODUTO+G2_CODIGO) == SC2->(C2_FILIAL+C2_PRODUTO+C2_ROTEIRO)
		
		If !Empty(SG2->G2_FORNEC) .and. !Empty(SG2->G2_LOJA)
			lEhOPBN := .T.
			cFornec := SG2->G2_FORNEC
			cLoja   := SG2->G2_LOJA
			Exit
		EndIf
		
		dbSkip()
	End
	
EndIf

//Se OP tem fornecedor é pq deverá ser beneficiado pelo mesmo. Neste caso, deverá ser feito empenho
//do local dele.
If (!Empty(SC2->C2_FORNEC) .and. !Empty(SC2->C2_LOJA)) .or. lEhOPBN
	
	If (!Empty(SC2->C2_FORNEC) .and. !Empty(SC2->C2_LOJA))
		cFornec := SC2->C2_FORNEC
		cLoja   := SC2->C2_LOJA
	EndIf
	
	dbSelectArea('SA2')
	dbSetOrder(1)
	If dbSeek(xFilial('SA2')+cFornec+cLoja,.f.)
		If !Empty(SA2->A2_LOCBN)
			dbSelectArea('SD4')
			Replace D4_LOCAL   With SA2->A2_LOCBN
		EndIf
	EndIf
	
	If lEhOPBN
		
		If dbSeek(xFilial('SA2')+cFornec+cLoja,.f.)
			If !Empty(SA2->A2_LOCBN)
				dbSelectArea('SD4')
				Replace D4_LOCAL   With SA2->A2_LOCBN
			EndIf
		EndIf
		
		
		RecLock('SC2',.f.)
		SC2->C2_FORNEC := cFornec
		SC2->C2_LOJA   := cLoja
		MsUnlock()
		
	EndIf
	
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

	
EndIf

//Alert('MTAGRSD4')

RestArea(aAreaSC2)
RestArea(aAreaSD4)
RestArea(aAreaSB1)
RestArea(aAreaSB2)
RestArea(aAreaSG2)
RestArea(aAreaSA2)
RestArea(aArea)
Return
