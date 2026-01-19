#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³NOVO2     º Autor ³ AP6 IDE            º Data ³  30/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MA650TOk()

	Local aArea     := GetArea()
	Local cOP     := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
	Local cProdEmp:= ""
	Local cProduto:= SC2->C2_PRODUTO
	Local cRot    := SC2->C2_ROTEIRO
	Local CFORNEC := M->C2_FORNEC
	Local CLOJA   := M->C2_LOJA


	//alert("PE A650TudoOk Forn("+cOP+") Prd-> "+CFORNEC)
	if  SC2->C2_TPOP == 'P'.AND.Empty(SC2->C2_FORNEC).AND.!Empty(M->C2_FORNEC)

		IF u_valProdRot(cProduto,cRot,CFORNEC,CLOJA)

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
							SB2->B2_QEMPPRE += nQtdEmp
							MsUnlock()
						EndIf
					//Alert("antes do SKIP "+SD4->D4_COD+" COM LOCAL "+SD4->D4_LOCAL)
					SD4->(DBSKIP())
				end
			EndIf

		EndIF

	Endif
RestArea(aArea)
return .T.
