#include "protheus.ch"
#include "topconn.ch"

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ACOMG002  ¦ Autor ¦      ¦ Data ¦ 2020/01/09 	          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Gatilho para os campos D1_COD, D1_CC, C7_PRODUT, C7_CC      ¦¦¦
¦¦¦C1_PRODUTO, C1_CC, CX_CC, C7_CC, DE_CC, N1_GRUPO,  					  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function ACOMG002()
	Local aArea     := GetArea()

	local nPosConta   :=  0
	local nPosCod     :=  0
	local nPosCc      :=  0
	local nPosItem    :=  0
	local nPosRateio  :=  0
	local nPosClVl    :=  0
	local nPosItCtb   :=  0
	
	Local cVar
	
	local cGprProdCtb := ""
	local cGrpCcCtb := ""
	
	cVar := ReadVar()
	
	//WS_Contrutora
	if (FWIsInCallStack("MATA140") .OR. FWIsInCallStack("MATA103"))	

		nPosConta   :=  fScan(aAutoItens[1],"D1_CONTA")//9
		nPosCod     :=  fScan(aAutoItens[1],"D1_COD") 
		nPosCc      :=  fScan(aAutoItens[1],"D1_CC") //13
		nPosItem    :=  fScan(aAutoItens[1],"D1_ITEM")
		nPosRateio  :=  fScan(aAutoItens[1],"D1_RATEIO")
		nPosClVl    :=  fScan(aAutoItens[1],"D1_CLVL")
		nPosItCtb   :=  fScan(aAutoItens[1],"D1_ITEMCTA")
		
	endif

	if ! ( funname() $ 'CNTA300/CNTA121' ) .And. ! ( AllTrim(cVar) $ 'M->CNZ_CC/M->CNZ_CLVL'  )

		aAutoItens[n,nPosConta,2] := SPACE(20)

		// Busca Classificacao Contabil do Produto
		if ! empty(aAutoItens[n,nPosCod,2])
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1") + aAutoItens[n,nPosCod,2],.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		// Busca Classificacao Contabil do Centro de Custo
		if ! empty(aAutoItens[n,nPosCc,2])
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("CTT")+aAutoItens[n,nPosCc,2],.F.))
				cGrpCcCtb   := CTT->CTT_XCLCTB
			endif
		endif   

	endif

	if 'D1_CC' $ cVar .And. AllTrim(funname()) $ 'MATA103/MATA116/MATA140'

		if ! empty(aAutoItens[n,nPosCod,2]) .and. ! empty(M->D1_CC) .And. nPosRateio > 0 .And. aAutoItens[n,nPosRateio,2] <> '1' // Não tem rateio

			if ! empty(alltrim(M->D1_CC))
				DbSelectArea("CTT")
				CTT->(DbSetOrder(1))
				if CTT->(DbSeek(xFilial("SB1")+M->D1_CC,.F.))
					cGrpCcCtb   	   := CTT->CTT_XCLCTB

					if Empty(CTT->CTT_XCONTA)

						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1") + cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
							aAutoItens[n,nPosConta,2] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aAutoItens[n,nPosClVl,2]  )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)								
						endif

						aAutoItens[n,nPosConta,2] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aAutoItens[n,nPosItCtb,2],aAutoItens[n,nPosClVl,2]) // Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")

					else
						aAutoItens[n,nPosConta,2] := CTT->CTT_XCONTA
					endif

				endif
			endif

		endif

		if ! empty(aAutoItens[n,nPosCod,2]) .and. ! empty(M->D1_CC) .and. empty(alltrim(aAutoItens[n,nPosConta,2])) .and. funname() != "MATA140" .And. nPosRateio > 0 .And. aAutoItens[n,nPosRateio,2] <> '1' // Não tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif

	elseif 'D1_COD' $ cVar .And. AllTrim(funname()) $ 'MATA103/MATA116/MATA140'

		if ! empty(M->D1_COD) .and. ! empty(aAutoItens[n,nPosCc,2]) .And. nPosRateio > 0 .And. aAutoItens[n,nPosRateio,2] <> '1' // Não tem rateio

			// Busca Classificacao Contabil do Produto
			if ! empty(M->D1_COD)
				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1")+M->D1_COD,.F.))
					cGprProdCtb 	   := SB1->B1_XCLACTB

					if Empty(CTT->CTT_XCONTA)

						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if !Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.))  .And. !Empty(SZ1->Z1_CONTA)
							aAutoItens[n,nPosConta,2] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aAutoItens[n,nPosClVl,2]  )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)								
						endif

						aAutoItens[n,nPosConta,2] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aAutoItens[n,nPosItCtb,2],aAutoItens[n,nPosClVl,2] )
					else
						aAutoItens[n,nPosConta,2] := CTT->CTT_XCONTA
					endif

				endif
			endif

		endif

		if  ! empty(M->D1_COD) .and. ! empty(aAutoItens[n,nPosCc,2]) .and. empty(alltrim(aAutoItens[n,nPosConta,2])) .and. funname() != "MATA140" .And. nPosRateio > 0 .And. aAutoItens[n,nPosRateio,2] <> '1' // Não tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif

	elseif 'D1_CLVL' $ cVar .And. AllTrim(funname()) $ 'MATA103/MATA116/MATA140'

		if !empty(M->D1_CLVL) .and. ! empty(aAutoItens[n,nPosCc,2]) .And.  ! empty(aAutoItens[n,nPosCod,2]) .And. nPosRateio > 0 .And. aAutoItens[n,nPosRateio,2] <> '1' // Não tem rateio

			// Busca Classificacao Contabil do Produto
			if ! empty(aAutoItens[n,nPosCod,2])
				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1") + aAutoItens[n,nPosCod,2],.F.))
					cGprProdCtb 	   := SB1->B1_XCLACTB

					if Empty(CTT->CTT_XCONTA)

						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if !Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.))  .And. ! Empty(SZ1->Z1_CONTA)
							aAutoItens[n,nPosConta,2] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->D1_CLVL)
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)								
						endif

						aAutoItens[n,nPosConta,2] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aAutoItens[n,nPosItCtb,2],M->D1_CLVL ) //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					else
						aAutoItens[n,nPosConta,2] := CTT->CTT_XCONTA
					endif

				endif
			endif

		endif

		if  ! empty(M->D1_CLVL) .and. ! empty(aAutoItens[n,nPosCc,2]) .and. ! empty(aAutoItens[n,nPosCod,2]) .and. empty(alltrim(aAutoItens[n,nPosConta,2])) .and. funname() != "MATA140" .And. nPosRateio > 0 .And. aAutoItens[n,nPosRateio,2] <> '1' // Não tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif
	endif

	RestArea(aArea)
return (.T.)


static function fScan(aArray,cBusca)
	local nPos := 0
	local xCount := 1
	
	for xCount := 1 to len(aArray)
		if aArray[xCount][1] == cBusca
			nPos := xCount
		endif
	next xCount
	
return nPos