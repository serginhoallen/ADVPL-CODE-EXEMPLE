#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ CN121ENC  ¦ Autor ¦            ¦ Data ¦ 2022/02/08     	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao¦Possibilita ao desenvolvedor realizar operações após o       ¦¦¦
¦¦¦encerramento da medição.												  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Executado uma vez ao fim do encerramento ainda dentro da transação e   ¦¦¦
¦¦¦mais uma vez após o fim da transação.								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Ponto de entrada validacao medicao						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦PARAMIXB[1]	Lógico Verdadeiro caso seja dentro da transação, Falso    ¦¦¦
¦¦¦fora da transação                                                      ¦¦¦  
¦¦¦PARAMIXB[2]	Lógico Verdadeiro caso encerramento tenha ocorrido com    ¦¦¦
¦¦¦sucesso, falso caso tenha falhado por algum motivo                     ¦¦¦ 
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


#DEFINE SOMENTE_PEDIDO  1
#DEFINE APENAS_TITULO   2
#DEFINE PEDIDO_E_TITULO 3

User Function CN121ENC()
	local lTransacao := PARAMIXB[1]
	local lSucesso := PARAMIXB[2]
	Local aArea    := getArea()
	Local cGwPrefixo := AllTrim( GetMv("MV_CNPREMD",,"CTC") )
	Local cGwFornece := ''
	Local cGwLoja	 := ''
	Local cGwTitulo  := ''
	Local nGwValorMed:= 0
	Local nGwValorTit:= 0
	Local aGwValParc := {}
	Local aGwRateios := {}
	Local aGwIteMed  := {}

	Local lHouveRateioAnterior := .F.

	Local gwFilial := SC7->C7_FILIAL
	Local gwTpDoc  := 'PC'
	Local gwNum	   := SC7->C7_NUM

	local nGw
	local nGy
	local nI

	//Fora da transacao e com sucesso
	if !lTransacao .and. lSucesso

		lRet := U_fLibSCR(gwFilial,gwTpDoc,gwNum)

		if GetMv("MV_XCN120E",,.T.) // Se P.E. esta habilitado

			if U_CN121VerDoc(CND->CND_NUMMED) == APENAS_TITULO

				cGwFornece := CND->CND_FORNEC
				cGwLoja	   := CND->CND_LJFORN
				cGwTitulo  := StrZero ( Val( CND->CND_NUMMED ) , 9 )

				DbSelectArea("CNE")
				CNE->(DbSetOrder(1)) //CNE_FILIAL+CNE_CONTRA+CNE_REVISA+CNE_NUMERO+CNE_NUMMED+CNE_ITEM
				If CNE->( DbSeek( CND->CND_FILIAL + CND->CND_CONTRA + CND->CND_REVISA + CND->CND_NUMERO + CND->CND_NUMMED   ) )

					While ! CNE->(EOF()) ;
							.And. CNE->( CNE_FILIAL + CNE_CONTRA + CNE_REVISA + CNE_NUMERO + CNE_NUMMED ) == CND->( CND_FILIAL + CND_CONTRA + CND_REVISA + CND_NUMERO + CND_NUMMED )

						nGwValorMed += CNE->CNE_VLTOT
						aAdd( aGwIteMed, {  CNE->(CNE_FILIAL+CNE_CONTRA+CNE_REVISA+CNE_NUMERO+CNE_NUMMED+CNE_ITEM), 0, CNE->CNE_VLTOT, CNE->CNE_CC } )

						DbSelectArea("CNZ")
						CNZ->(DbSetOrder(2)) //CNZ_FILIAL+CNZ_CONTRA+CNZ_REVISA+CNZ_NUMMED+CNZ_ITCONT  //+CNZ_ITEM
						If CNZ->( DbSeek( CNE->( CNE_FILIAL + CNE_CONTRA + CNE_REVISA + CNE_NUMMED + CNE_ITEM ) ) )

							While ! CNZ->(EOF()) ;
									.And. CNE->( CNE_FILIAL + CNE_CONTRA + CNE_REVISA + CNE_NUMMED + CNE_ITEM ) == CNZ->( CNZ_FILIAL + CNZ_CONTRA + CNZ_REVISA + CNZ_NUMMED + CNZ_ITCONT)

								if ( CNZ->CNZ_PERC > 0 .And. CNZ->CNZ_VALOR1 > 0 )
									aAdd( aGwRateios, { CNZ->(CNZ_FILIAL+CNZ_CONTRA+CNZ_REVISA+CNZ_CODPLA+CNZ_NUMMED+CNZ_ITCONT), 0 , CNE->CNE_VLTOT, CNZ->CNZ_PERC, CNZ->CNZ_VALOR1, ;
										CNZ->CNZ_ITEM,CNZ->CNZ_CC,CNZ->CNZ_CONTA,CNZ->CNZ_ITEMCT,CNZ->CNZ_CLVL  } )
								endif

								CNZ->(DbSkip())
							End

						Endif

						CNE->(DbSkip())
					End
				Endif

				DbSelectArea("SE2")
				SE2->(DbSetOrder(6)) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
				if SE2->( DbSeek( xFilial("SE2") + cGwFornece + cGwLoja + cGwPrefixo + cGwTitulo  )  )
					While xFilial("SE2") + cGwFornece + cGwLoja + cGwPrefixo + cGwTitulo == SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM)

						nGwValorTit += SE2->E2_SALDO

						aAdd(aGwValParc,  SE2->(Recno())  )

						if Empty(SE2->E2_CCD) .And. Len(aGwIteMed) == 1

							RecLock("SE2",.F.)
							SE2->E2_CCD := 	aGwIteMed[1,4]
							SE2->(MsUnlock())

						endif

						SE2->(DbSkip())
					End

				Endif

				if Len( aGwIteMed ) > 1 .Or. Len(aGwRateios) > 0 // Se ha mais de um Item na medicao e Rateio em algum item da Medicao, replicar na CV4

					For nGw := 1 to Len(aGwIteMed)
						aGwIteMed[nGw,2] := Round( aGwIteMed[nGw,3] * 100 / nGwValorMed , 2 )  // Percentual deste item medicao sobre o total da Medicao

						//aAdd( aGwRateios, { CNZ->(CNZ_FILIAL+CNZ_CONTRA+CNZ_REVISA+CNZ_CODPLA+CNZ_NUMMED+CNZ_ITCONT),
						//					  0 ,
						//					CNE->CNE_VLTOT,
						//					CNZ->CNZ_PERC,
						//					CNZ->CNZ_VALOR1,
						//					CNZ->CNZ_ITEM,CNZ->CNZ_CC,CNZ->CNZ_CONTA,CNZ->CNZ_ITEMCT,CNZ->CNZ_CLVL  } )

						itemComRateio := .F.
						For nGy := 1 to Len(aGwRateios)
							//	nColItemMed := aScan(aGwIteMed, { |x| x[1] == aGwRateios[nGy,1] })

							if  aGwIteMed[nGw,1] == aGwRateios[nGy,1] // Se rateio deste item de medicao
								aGwRateios[nGy,2] := aGwIteMed[nGw,3] * IIF( aGwRateios[nGy,5] > 0 , aGwRateios[nGy,5] ,  aGwIteMed[nGw,2] )  /  aGwRateios[nGy,3]

								If Empty(aGwRateios[nGy,7])
									aGwRateios[nGy,7] := aGwIteMed[nGw,4]
								endif

								itemComRateio := ( aGwRateios[nGy,2] > 0 )
								if itemComRateio
									lHouveRateioAnterior := .T.
								endif
							endif

						Next

						if ! itemComRateio .And. ( lHouveRateioAnterior  .Or. Len(aGwIteMed) > 1 )
							//  aGwIteMed ==> {  CNE->(CNE_FILIAL+CNE_CONTRA+CNE_REVISA+CNE_NUMERO+CNE_NUMMED+CNE_ITEM), 0, CNE->CNE_VLTOT, CNE->CNE_CC } )
							aAdd( aGwRateios, { aGwIteMed[nGw,1], aGwIteMed[nGw,2] , aGwIteMed[nGw,3], aGwIteMed[nGw,2] ,aGwIteMed[nGw,3], ;
						/*CNZ->CNZ_ITEM*/,aGwIteMed[nGw,4],/*CNZ->CNZ_CONTA*/,/*CNZ->CNZ_ITEMCT*/,/*CNZ->CNZ_CLVL*/  } )				
							endif
					Next
				endif

				// Grava os rateios finais
				lGrava := .F.
				For nGw := 1 to Len(aGwRateios)
					if aGwRateios[nGw,2] > 0
						lGrava := .T.
						exit
					endif
				Next

				If lGrava

					For nGw := 1 to Len(aGwValParc)

						cSeqCv4 := GetSxENum("CV4", "CV4_SEQUEN")
						nSaveSx8 := GetSX8Len()
						WHILE .T.
							IF CV4->( ! DbSeek(xFilial("CV4")+cSeqCv4))
								WHILE (GetSx8Len() > nSaveSx8)
									ConfirmSX8()
								END
								EXIT
							ENDIF
							cSeqCv4 := GetSXENum("SZ2", "Z2_IDMOV")
						ENDDO

						DbSelectArea("SE2")
						DbGoTo(aGwValParc[nGw])

						RecLock("SE2",.F.)
						SE2->E2_RATEIO := 'S'
						SE2->E2_ARQRAT := SE2->E2_FILORIG + DtoS(dDataBase) + cSeqCv4
						SE2->(MsUnlock())

						For nI := 1 to Len(aGwRateios)
							DbSelectArea("CV4")
							RecLock("CV4",.T.)
							CV4->CV4_FILIAL := xFilial("CV4")
							CV4->CV4_SEQUEN := cSeqCv4
							CV4->CV4_DTSEQ  := ddatabase
							CV4->CV4_DEBITO := u_GetCtaNat(SE2->E2_NATUREZ,aGwRateios[nI,7])
							CV4->CV4_CREDIT := ""
							CV4->CV4_PERCEN := aGwRateios[nI,2]
							CV4->CV4_VALOR  := Round( SE2->E2_VALOR * aGwRateios[nI,2] / 100, TamSX3("CV4_VALOR")[2])  //aGwRateios[nI,5]
							CV4->CV4_HIST   := "Rateio calculado na integracao SIGAGCT"
							CV4->CV4_CCC    := ""
							CV4->CV4_CCD    := aGwRateios[nI,7]
							CV4->CV4_ITEMD  := aGwRateios[nI,9]
							CV4->CV4_ITEMC  := ""
							CV4->CV4_CLVLDB := aGwRateios[nI,10]
							CV4->CV4_CLVLCR := ""
							CV4->CV4_ITSEQ  := StrZero(nI,6)
							CV4->CV4_EC05DB := ""
							CV4->CV4_EC05CR := ""
							CV4->(MsUnlock())

							//aAdd( aGwRateios, { CNZ->(CNZ_FILIAL+CNZ_CONTRA+CNZ_REVISA+CNZ_CODPLA+CNZ_NUMMED+CNZ_ITCONT),
							//					  0 ,
							//					CNE->CNE_VLTOT,
							//					CNZ->CNZ_PERC,
							//					CNZ->CNZ_VALOR1,
							//					CNZ->CNZ_ITEM,CNZ->CNZ_CC,CNZ->CNZ_CONTA,CNZ->CNZ_ITEMCT,CNZ->CNZ_CLVL  } )

						Next
					Next
				Endif
			Endif



		Endif



	endif

	RestArea(aArea)
Return(NIL)




//-------------------------------------------------------------------
/*{Protheus.doc} CN121VerDoc
Verifica quais documentos devem ser gerados no Gestao de Contratos e Servicos
1 - Pedido
2 - Titulo
3 - Pedido/Titulo
@author leonardo.quintania
@since 22/11/2013
@version P11.90
*/
//-------------------------------------------------------------------
user Function CN121VerDoc(cMedicao)
	Local nRet		:= 1
	Local aArea	:= GetArea()

	/* SE P12

	BeginSql Alias "CNETMP"

	SELECT * FROM
	(SELECT COUNT(*) PEDTIT1
	FROM %Table:CNE% CNE
	WHERE CNE.CNE_FILIAL = %xFilial:CNE%
	AND CNE.CNE_NUMMED = %Exp:cMedicao%
	AND CNE.CNE_PEDTIT = '1' 
	AND CNE.%NotDel% ) PEDTIT1,		
	(SELECT COUNT(*) PEDTIT2
	FROM %Table:CNE% CNE
	WHERE CNE.CNE_FILIAL = %xFilial:CNE%
	AND CNE.CNE_NUMMED = %Exp:cMedicao%
	AND CNE.CNE_PEDTIT = '2' 
	AND CNE.%NotDel% ) PEDTIT2		

	EndSql
	*
	*
	* Se P11 */


	BeginSql Alias "CNETMP"

		SELECT * FROM
		(SELECT COUNT(*) PEDTIT1
		FROM %Table:CNE% CNE
		WHERE CNE.CNE_FILIAL = %xFilial:CNE%
		AND CNE.CNE_NUMMED = %Exp:cMedicao%
		AND CNE.CNE_PEDIDO <> ' ' 
		AND CNE.%NotDel% ) PEDTIT1				
	EndSql

	If CNETMP->PEDTIT1 > 0
		nRet:= 1	//-- Medicao com pedido, somente
	Else
		nRet:= 2	//-- Medicao com titulo, somente
	EndIf

	CNETMP->(dbCloseArea())


	RestArea(aArea)
Return nRet
