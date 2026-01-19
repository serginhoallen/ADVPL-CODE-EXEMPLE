#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TM240TUDOKºAutor  ³ Experfite          º Data ³  27/Jun/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PE para alerta de despesas em aberto não lançadas para o(s)º±±
±±º          ³ veiculo(s) da viagem                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Getel Transportes                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function TM240TUDOK()
	Local lRet       := .T.
	Local nOpcx      := PARAMIXB[1]
/* retirado a pedido do Sr. Tercio que solicitou à Maria Rosa que fizesse os descontos manualmente na liberação do saldo do Frete
	Local nCntFor    := 0
	Local nDTR       := 0
	Local cCodVei    := ""
	Local nPosDesp   := 0
	Local lChamaTela := .F.
	Local lAchou     := .F.
	Local nY			  := 0  
	Local nValDesp	  := 0
	Local nI			  := 0 
	Local lDesp		  := .F.
	Local nValSalD	  := 0           

	Private nValSal  := 0                     

	If nOpcx == 3 .Or. nOpcx == 4

		// Não faz descontos em viagens vazias e de estadia
		If AllTrim(Posicione("DTQ",2,xFilial("DTQ")+M->DTR_FILORI+M->DTR_VIAGEM,"DTQ_ZZTPVI")) $ "V/E"
			Return(.T.)
		EndIf

		If Len(aAdtoViag) > 0 .And. Len(aAdtoViag[1,2]) > 0
			For nI := 1 To Len(aAdtoViag[1,2])
				nValDesp += aAdtoViag[1,2,nI,5] //Valor da Despesa
				nValSalD += aAdtoViag[1,2,nI,6]	 // Saldo da Despesa
			Next nI                                                

			aCols[01,GdFieldPos("DTR_ADIFRE")] := nValDesp
		EndIf

		For nDTR := 1 To Len(aCols)
			n := nDTR
			cCodVei    := GDFieldGet("DTR_CODVEI",n)
			nPosDesp   := Ascan(aAdtoViag,{|x| x[1] == cCodVei})
			SaveInter() // Salva variaveis publicas
			//-- Achou despesas lançadas
			If	nPosDesp > 0
				lAchou := .T.

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Montagem do aHeader                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(aHeaderSDG) == 0
					dbSelectArea("SX3")
					dbSetOrder(1)
					MsSeek("SDG")
					While !Eof() .And. (x3_arquivo == "SDG")
						IF X3USO(x3_usado) .And. cNivel >= x3_nivel .And. ;
						AllTrim(x3_campo)$'DG_CODDES.DG_DESCRI.DG_TOTAL.DG_VALCOB.DG_VALBAI.DG_SALDO.DG_DATVENC.DG_NUMSEQ.DG_TIPDES.DG_BANCO.DG_AGENCIA.DG_NUMCON.DG_NUMCHEQ' + cCpo
							AAdd(aHeader,{ TRIM(x3titulo()), x3_campo, x3_picture,;
							x3_tamanho, x3_decimal, x3_valid,;
							x3_usado, x3_tipo, x3_arquivo,x3_context } )
						EndIf
						dbSkip()
					EndDo
					aHeaderSDG := Aclone(aHeader)
				Else
					aHeader := Aclone(aHeaderSDG)
				EndIf

				aCols  := aClone(aAdtoViag[nPosDesp][2])
				For nCntFor := 1 To Len(aCols)
					aCols[nCntFor,Len(aHeader)+1] := .F.
				Next nCntFor
			EndIf                       

			//-- So' considerar os custos do veiculo com status 'Em Aberto' / 'Baixa Parcial', vencidas
			SDG->(dbSetOrder(6))
			SDG->(MsSeek(xFilial('SDG')+cCodVei+StrZero(1,Len(SDG->DG_STATUS)) ,.T.))
			While lRet .And. !SDG->(Eof()) .And. SDG->DG_CODVEI == cCodVei .And. SDG->DG_STATUS <= StrZero(2,Len(SDG->DG_STATUS))
				If SDG->DG_ORIGEM = 'SDG' .And. Empty(SDG->DG_VIAGEM) .And. SDG->DG_DATVENC <= dDatabase
					//-- Verifica se a Despesa ja' foi selecionada
					If !lAchou .Or. (Ascan(aCols, { |x| x[GdFieldPos('DG_NUMSEQ')] == SDG->DG_NUMSEQ} )) == 0
						lRet := .F.
					EndIf

					nValSal += SDG->DG_SALDO 
				EndIf
				SDG->(dbSkip())
			EndDo

			RestInter()  // Restaura variaveis publicas

			If nValSalD == 0 .And. nValSal == nValDesp
				aCols[01,GdFieldPos("DTR_VALFRE")] -= nValDesp
				Return(.T.)    	 
			Else
				lRet := .F.
			EndIf

			If !lRet
				If lAchou
					MsgAlert("Ainda restam despesas em aberto para o veículo. "+Chr(13)+Chr(10)+Chr(13)+Chr(10)+;
					"Obs: Para consultá-las, vá em 'Ações Relacionadas' > 'Desp. Ab.' na tela que se abrir.",'AVISO')
					lChamaTela := .T.   

					//lChamaTela := MsgYesNo("Ainda restam despesas em aberto para o veículo. Deseja adicionar mais despesas?"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+;
					//          "Obs: Para consultá-las, clique em 'Sim' à esta mensagem e depois vá em 'Ações Relacionadas' > 'Desp. Ab.' na tela que se abrir." )
				Else
					MsgAlert("Não foram apontados descontos e existem despesas em aberto para o veículo. "+Chr(13)+Chr(10)+Chr(13)+Chr(10)+;
					"Obs: Para consultá-las, vá em 'Ações Relacionadas' > 'Desp. Ab.' na tela que se abrir.",'AVISO')
					lChamaTela := .T.

					//lChamaTela := MsgYesNo("Não foram apontados descontos e existem despesas em aberto para o veículo. Deseja adicionar mais despesas?"+Chr(13)+Chr(10)+Chr(13)+Chr(10)+;
					//          "Obs: Para consultá-las, clique em 'Sim' à esta mensagem e depois vá em 'Ações Relacionadas' > 'Desp. Ab.' na tela que se abrir." )
				EndIf

				If lChamaTela
					TA240Adto(nOpcx,M->DTR_FILORI, M->DTR_VIAGEM, GDFieldGet("DTR_CODVEI",n))
				Else
					lRet := .T.
				EndIf
				Exit
			EndIf

		Next nDTR
	EndIf     
*/
Return lRet