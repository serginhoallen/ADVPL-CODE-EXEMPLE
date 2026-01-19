#include 'protheus.ch'
#include 'TopConn.ch'
//{Protheus.doc} MA651GTV
//Rotina de beneficiamento via OPs previstas JP 18/01



user function MA651GRV

	Local aArea     := GetArea()
	Local cOP     := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
	Local cProdEmp:= ""
	Local cProduto:= SC2->C2_PRODUTO
	Local cRot    := SC2->C2_ROTEIRO
	Local CFORNEC := SC2->C2_FORNEC
	Local CLOJA   := SC2->C2_LOJA



//Alert(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN + " " + SC2->C2_FORNEC)
	If !Empty(SC2->C2_FORNEC)

		IF u_valProdRot(cProduto,cRot,CFORNEC,CLOJA)
            //Alert(cProduto)
			//   alert("PE MTAGRSD4 Forn("+cFornG2+") Prd-> "+cProdEmp)
			SA2->(DbSetOrder(1))
			SA2->(dbSeek(xFilial('SA2')+CFORNEC+CLOJA))
			if !Empty(SA2->A2_LOCBN)

				SD4->(DbSetOrder(2))
				SD4->(dbSeek(xFilial('SD4')+cOP))

				do while SD4->D4_FILIAL+SD4->D4_OP = xFilial('SD4')+cOP
					If !Empty(CFORNEC)
						//Alert("estou no "+SD4->D4_COD+" COM LOCAL "+SD4->D4_LOCAL)
						RecLock('SD4',.f.)
						SD4->D4_LOCAL:=SA2->A2_LOCBN
						msunlock()
					EndIf

					//Alert("saido do "+SD4->D4_COD+" COM LOCAL "+SD4->D4_LOCAL)
					cProdEmp  := SD4->D4_COD
					nQtdEmp   := SD4->D4_QUANT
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

					dbSelectArea('SB2')
					dbSetOrder(1)
					If dbSeek(xFilial('SB2')+cProdEmp+SA2->A2_LOCBN,.f.)
						RecLock('SB2',.f.)
						SB2->B2_QEMP += nQtdEmp
						MsUnlock()
					EndIf
					//Alert("antes do SKIP "+SD4->D4_COD+" COM LOCAL "+SD4->D4_LOCAL)
					SD4->(DBSKIP())
				end
            
			EndIf
        u_MA650EMP()
		EndIF

		
	EndIf
RestArea(aArea)
return
