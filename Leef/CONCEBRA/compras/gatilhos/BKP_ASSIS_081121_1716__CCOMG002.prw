#include "protheus.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  CCOMG002    บAutor  ณ Diego Bueno        บ Data ณ  19/04/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gatilho para os campos D1_COD, D1_CC, C7_PRODUT, C7_CC     บฑฑ
ฑฑบ          ณ C1_PRODUTO, C1_CC, CX_CC, C7_CC, DE_CC, N1_GRUPO,          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTBA030                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function CCOMG002()

	Local nPosConta := 0     //oGetDados:aHeader
	Local nPosCod   := 0
	Local nPosCc    := 0
	Local nPosLinha := 0
	Local nPosRateio := 0
	Local cVar
	Local cGprProdCtb := space(06)
	Local cGrpCcCtb   := space(06)
	Local lMt103Rte	:= GetMV('MV_XMT103R',,.T.)
	Local oModel
	Local oView
	Local nOperation
	Local oCN9Master
	Local oModelCNA
	Local oModelCNB
	Local cNewConta := ""
	Local aArea     := GetArea()

	IF "INFXML01" $ funname()
		Return(.T.)
	Endif

	cVar := ReadVar()

	if 'DE_CC' $ cVar	.And. AllTrim(funname()) $ 'MATA103'

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CONTA"})//9
		nPosItem    :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_ITEMNFE"}) //2
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CC"}) //13
		nPosCod     :=  ascan(aHeadD1,{|x|Alltrim(x[2])=="D1_COD"}) //2
		nPosItD1    :=  ascan(aHeadD1,{|x|Alltrim(x[2])=="D1_ITEM"}) //2
		nPosRateio  :=  ascan(aHeadD1,{|x|Alltrim(x[2])=="D1_RATEIO"})
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_ITEMCTA"})

		aCols[n,nPosConta] := SPACE(20)

		// Busca Classificacao Contabil do Produto
		if ! Empty(aColsD1[oGetDados:oBrowse:nAt,nPosCod])
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+aColsD1[oGetDados:oBrowse:nAt,nPosCod],.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		if ! empty(M->DE_CC)
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("SB1")+M->DE_CC,.F.))
				cGrpCcCtb   	   := CTT->CTT_XCLCTB

				if Empty(CTT->CTT_XCONTA)
					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					// TROCASO POR ASSIS 011121 - 1623
					aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl])//Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					// SZ5  primeiro
					if empty(aCols[n,nPosConta]) // assis
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aCols[n,nPosClVl]  )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif
					endif //assis
				else
					aCols[n,nPosConta] := CTT->CTT_XCONTA
				endif
			endif
		endif

		if ! Empty(aColsD1[oGetDados:oBrowse:nAt,nPosCod]) .and. ! empty(M->DE_CC) .and. empty(alltrim(aCols[n,nPosConta]))
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		else
			return(.T.)
		endif

	Elseif 'DE_CLVL' $ cVar	.And. AllTrim(funname()) $ 'MATA103'

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CONTA"})//9
		nPosItem    :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_ITEMNFE"}) //2
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CC"}) //13
		nPosCod     :=  ascan(aHeadD1,{|x|Alltrim(x[2])=="D1_COD"}) //2
		nPosItD1    :=  ascan(aHeadD1,{|x|Alltrim(x[2])=="D1_ITEM"}) //2
		nPosRateio  :=  ascan(aHeadD1,{|x|Alltrim(x[2])=="D1_RATEIO"})
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_ITEMCTA"})

		aCols[n,nPosConta] := SPACE(20)

		// Busca Classificacao Contabil do Produto
		if ! Empty(aColsD1[oGetDados:oBrowse:nAt,nPosCod])
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+aColsD1[oGetDados:oBrowse:nAt,nPosCod],.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		if ! empty(aCols[n,nPosCC])
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("SB1") + aCols[n,nPosCC],.F.))
				cGrpCcCtb   	   := CTT->CTT_XCLCTB

				if Empty(CTT->CTT_XCONTA)
					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],M->DE_CLVL)//Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					// SZ5  primeiro
					if empty(aCols[n,nPosConta]) // assis
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->DE_CLVL  )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif
					endif
				else
					aCols[n,nPosConta] := CTT->CTT_XCONTA
				endif
			endif
		endif

		if ! Empty(aColsD1[oGetDados:oBrowse:nAt,nPosCod]) .And. ! Empty(aCols[n,nPosCc]) .and. ! empty(M->DE_CLVL) .and. empty(alltrim(aCols[n,nPosConta]))
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		else
			return(.T.)
		endif

	elseif 'DE_CC' $ cVar	.And. AllTrim(funname()) $ 'MATA116'

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CONTA"})//9
		nPosItem    :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_ITEMNFE"}) //2
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CC"}) //13
		nPosCod     :=  ascan(aOrigHeader,{|x|Alltrim(x[2])=="D1_COD"}) //2
		nPosItD1    :=  ascan(aOrigHeader,{|x|Alltrim(x[2])=="D1_ITEM"}) //2
		nPosRateio  :=  ascan(aOrigHeader,{|x|Alltrim(x[2])=="D1_RATEIO"})
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_ITEMCTA"})

		aCols[n,nPosConta] := SPACE(20)

		// Busca Classificacao Contabil do Produto
		if !empty(aOrigAcols[nOrigN,nPosCod])
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+aOrigAcols[nOrigN,nPosCod],.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		if !empty(M->DE_CC)
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("SB1")+M->DE_CC,.F.))
				cGrpCcCtb   	   := CTT->CTT_XCLCTB

				if Empty(CTT->CTT_XCONTA)
					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl]) //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					if empty(aCols[n,nPosConta])

						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. !Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aCols[n,nPosClVl]  )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif
					endif
				else
					aCols[n,nPosConta] := CTT->CTT_XCONTA
				endif
			endif
		endif

		if ! Empty(aOrigAcols[nOrigN,nPosCod]) .and. ! empty(M->DE_CC) .and. empty(alltrim(aCols[n,nPosConta]))
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		else
			return(.T.)
		endif

	elseif 'DE_CLVL' $ cVar	.And. AllTrim(funname()) $ 'MATA116'

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CONTA"})//9
		nPosItem    :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_ITEMNFE"}) //2
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CC"}) //13
		nPosCod     :=  ascan(aOrigHeader,{|x|Alltrim(x[2])=="D1_COD"}) //2
		nPosItD1    :=  ascan(aOrigHeader,{|x|Alltrim(x[2])=="D1_ITEM"}) //2
		nPosRateio  :=  ascan(aOrigHeader,{|x|Alltrim(x[2])=="D1_RATEIO"})
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_ITEMCTA"})

		aCols[n,nPosConta] := SPACE(20)

		// Busca Classificacao Contabil do Produto
		if ! empty(aOrigAcols[nOrigN,nPosCod])
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+aOrigAcols[nOrigN,nPosCod],.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		if ! empty(aCols[n,nPosCC])
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("SB1") + aCols[n,nPosCC],.F.))
				cGrpCcCtb   	   := CTT->CTT_XCLCTB

				if Empty(CTT->CTT_XCONTA)
					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,Acols[n,nPosItCtb],M->DE_CLVL) //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					if empty(aCols[n,nPosConta])

						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->DE_CLVL  )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif
					ENDIF

				else
					aCols[n,nPosConta] := CTT->CTT_XCONTA
				endif
			endif
		endif

		if ! Empty(aOrigAcols[nOrigN,nPosCod]) .and. ! empty(aCols[n,nPosCC]).aND. ! eMPTY(M->DE_CLVL) .and. empty(alltrim(aCols[n,nPosConta]))
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		else
			return(.T.)
		endif

	elseif 'C103TIPO' $ cVar .And. AllTrim(funname()) $ 'MATA103' .And. lMt103Rte // P.E. MT103RTE

		nPosConta   :=  ascan(aHeaderDE,{|x|Alltrim(x[2])=="DE_CONTA"})//9
		nPosCtaAlt  :=  ascan(aHeaderDE,{|x|Alltrim(x[2])=="DE_XCTALTE"}) //2
		nPosCc      :=  ascan(aHeaderDE,{|x|Alltrim(x[2])=="DE_CC"}) //13
		nPosCod     :=  ascan(aHeadD1,{|x|Alltrim(x[2])=="D1_COD"}) //2
		nPosItD1    :=  ascan(aHeadD1,{|x|Alltrim(x[2])=="D1_ITEM"}) //2
		nPosClVl    :=  ascan(aHeaderDE,{|x|Alltrim(x[2])=="DE_CLVL"})
		nPosItCtb   :=  ascan(aHeaderDE,{|x|Alltrim(x[2])=="DE_ITEMCTA"})
		nPosRateio  :=  ascan(aHeadD1,{|x|Alltrim(x[2])=="D1_RATEIO"})

		//aCols[nGwX,2,nGwY,nPosConta] := SPACE(20) no P.E. nao limpar, apenas re-preencher
		// Busca Classificacao Contabil do Produto
		nPosLinha    := ascan(aColsD1,{|x|Alltrim(x[nPosItD1]) == aColsDE[nGwX,1] })  //aColsDE[nGwX,1] => Item da NF no Rateio

		if AllTrim(aColsDE[nGwX,2,nGwY,nPosCtaAlt]) == AllTrim(aColsDE[nGwX,1])
			return(.T.)		// Conta alterada manualmente pelo usuario , pois tem um gatilho DE_CONTA que preenche DE_XCTALTE com o item da Nota
		elseif nPosLinha > 0 .And. nPosCod > 0 .And. nPosCtaAlt > 0 .And. nPosConta > 0 .And. ! empty(aColsD1[nPosLinha,nPosCod])  // Caso a Conta Contabil nao foi manipulada, preencher com a regra

			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+aColsD1[nPosLinha,nPosCod],.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif

			if ! empty(aColsDE[nGwX,2,nGwY,nPosCc])
				DbSelectArea("CTT")
				CTT->(DbSetOrder(1))
				if CTT->(DbSeek(xFilial("CTT")+aColsDE[nGwX,2,nGwY,nPosCc],.F.))
					cGrpCcCtb   	   := CTT->CTT_XCLCTB

					if Empty(CTT->CTT_XCONTA)

						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						aColsDE[nGwX,2,nGwY,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aColsDE[nGwX,2,nGwY,nPosItCtb],aColsDE[nGwX,2,nGwY,nPosClVl])
						if empty(aColsDE[nGwX,2,nGwY,nPosConta])
							DbSelectArea("SZ1")
							SZ1->(DbSetOrder(1))
							if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
								aColsDE[nGwX,2,nGwY,nPosConta] := SZ1->Z1_CONTA
								return(.T.)
							endif

							if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aColsDE[nGwX,2,nGwY,nPosClVl]  )
								MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
								return(.F.)
							endif

							If ! Empty(cNewConta)
								aColsDE[nGwX,2,nGwY,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aColsDE[nGwX,2,nGwY,nPosItCtb],aColsDE[nGwX,2,nGwY,nPosClVl])
							endif
						endif

					else
						aColsDE[nGwX,2,nGwY,nPosConta] := CTT->CTT_XCONTA
					endif

				endif
			endif
		else
			MsgInfo("Falha na regra de preenchimento das contas de rateio!","MV_XMT103R - CCOMG002")
		endif

		Return(.T.) // Quando executado pelo P.E. ira sempre retornar aqui pois a NF ja foi lancada

	elseif AllTrim(funname()) $ 'MATA103/MATA116'

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CONTA"})//9
		nPosCod     :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_COD"}) //2
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CC"}) //13
		nPosRateio  :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_RATEIO"})
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_ITEMCTA"})


	elseif 'CH_CC' $ cVar	.And. ( funname() $ 'MATA121' .Or. PROCNAME(5) =='MATA120' )

		if !Empty(AAUTOITENS)
			return .T.
		endif

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CH_CONTA"})//9
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="CH_CC"}) //13
		nPosCod     :=  ascan(_aHeadSC7,{|x|Alltrim(x[2])=="C7_PRODUTO"}) //2
		nPosItem    :=  ascan(_aHeadSC7,{|x|Alltrim(x[2])=="C7_ITEM"}) //2
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="CH_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CH_ITEMCTA"})

		nPosRateio  :=  ascan(aHeader,{|x|Alltrim(x[2])=="C7_RATEIO"})

		aCols[n,nPosConta] := SPACE(20)

		// Busca Classificacao Contabil do Produto
		if !empty(_aColsSC7[_nLinhaCod,nPosCod])
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+_aColsSC7[_nLinhaCod,nPosCod],.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		if ! Empty(M->CH_CC)
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("SB1")+M->CH_CC,.F.))
				cGrpCcCtb   	   := CTT->CTT_XCLCTB

				if Empty(CTT->CTT_XCONTA)

					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl]) //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					IF EMPTY(aCols[n,nPosConta])
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aCols[n,nPosClVl] )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif
					ENDIF

				else
					aCols[n,nPosConta] := CTT->CTT_XCONTA
				endif

			endif
		endif

		if ! empty(_aColsSC7[_nLinhaCod,nPosCod]) .and. ! empty(M->CH_CC) .and. empty(alltrim(aCols[n,nPosConta]))
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		else
			return(.T.)
		endif

	elseif 'CH_CLVL' $ cVar	.And. ( funname() $ 'MATA121' .Or. PROCNAME(5) =='MATA120' )

		if !Empty(AAUTOITENS)
			return .T.
		endif

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CH_CONTA"})//9
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="CH_CC"}) //13
		nPosCod     :=  ascan(_aHeadSC7,{|x|Alltrim(x[2])=="C7_PRODUTO"}) //2
		nPosItem    :=  ascan(_aHeadSC7,{|x|Alltrim(x[2])=="C7_ITEM"}) //2
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="CH_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CH_ITEMCTA"})

		nPosRateio  :=  ascan(aHeader,{|x|Alltrim(x[2])=="C7_RATEIO"})

		aCols[n,nPosConta] := SPACE(20)

		// Busca Classificacao Contabil do Produto
		if ! empty(_aColsSC7[_nLinhaCod,nPosCod])
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1") + _aColsSC7[_nLinhaCod,nPosCod],.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		if ! Empty(aCols[n,nPosCC])
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("SB1") + aCols[n,nPosCC],.F.))
				cGrpCcCtb   	   := CTT->CTT_XCLCTB

				if Empty(CTT->CTT_XCONTA)

					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],M->CH_CLVL) //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					IF EMPTY(aCols[n,nPosConta])
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->CH_CLVL )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif
					ENDIF

				else
					aCols[n,nPosConta] := CTT->CTT_XCONTA
				endif

			endif
		endif

		if ! empty(_aColsSC7[_nLinhaCod,nPosCod]) .and. ! empty(M->CH_CC) .and. empty(alltrim(aCols[n,nPosConta]))
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		else
			return(.T.)
		endif

	elseif funname() $ 'MATA121' .Or. PROCNAME(5) =='MATA120'

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="C7_CONTA"})
		nPosCod     :=  ascan(aHeader,{|x|Alltrim(x[2])=="C7_PRODUTO"})
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="C7_CC"})
		nPosRateio  :=  ascan(aHeader,{|x|Alltrim(x[2])=="C7_RATEIO"})
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="C7_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="C7_ITEMCTA"})

	elseif funname() $ 'CNTA120'

		if 'CNZ_' $ cVar

			//Customizado por Tracํsio, 22/07/2017 -> Para pegar os campos do rateio
			nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNZ_CONTA"})
			nPosCod     :=  ascan(oGetDados:aHeader,{|x|Alltrim(x[2])=="CNE_PRODUT"})
			nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNZ_CC"})
			nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNZ_CLVL"})
			nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNZ_ITEMCT"})
			nPosRateio  :=  ascan(oGetDados:aHeader,{|x|Alltrim(x[2])=="CNE_RATEIO"}) // CAMPO NAO EXISTE

		else

			nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNE_CONTA"})
			nPosCod     :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNE_PRODUT"})
			nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNE_CC"})
			nPosRateio  :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNE_RATEIO"}) // CAMPO NAO EXISTE
			nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNE_CLVL"})
			nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNE_ITEMCT"})

		endif

	elseif funname() $ 'CNTA200/CNTA100'

		if 'CNZ_' $ cVar

			//Customizado por Tracํsio, 22/07/2017 -> Para pegar os campos do rateio
			nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNZ_CONTA"})
			nPosCod     :=  ascan(oGetDados:aHeader,{|x|Alltrim(x[2])=="CNB_PRODUT"})
			nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNZ_CC"})
			nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNZ_CLVL"})
			nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNZ_ITEMCT"})
			nPosRateio  :=  ascan(oGetDados:aHeader,{|x|Alltrim(x[2])=="CNB_RATEIO"}) // CAMPO NAO EXISTE

		else

			nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNB_CONTA"})
			nPosCod     :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNB_PRODUT"})
			nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNB_CC"})
			nPosRateio  :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNB_RATEIO"}) // CAMPO NAO EXISTE
			nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNB_CLVL"})
			nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CNB_ITEMCT"})

		endif

	elseif funname() == 'MATA140'

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CONTA"})
		nPosCod     :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_COD"})
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CC"})
		nPosRateio  :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_RATEIO"})
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_ITEMCTA"})

	elseif 'CX_CC' $ cVar	.And. funname() == 'MATA110'

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CX_CONTA"})//9
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="CX_CC"}) //13
		nPosCod     :=  ascan(aOrigHeader,{|x|Alltrim(x[2])=="C1_PRODUTO"}) //2
		nPosItem    :=  ascan(aOrigHeader,{|x|Alltrim(x[2])=="C1_ITEM"}) //2
		nPosRateio  :=  ascan(aHeader,{|x|Alltrim(x[2])=="C1_RATEIO"})
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="CX_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CX_ITEMCTA"})

		aCols[n,nPosConta] := SPACE(20)

		// Busca Classificacao Contabil do Produto
		if ! empty(aOrigAcols[nOrigN,nPosCod])
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+aOrigAcols[nOrigN,nPosCod],.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		if ! empty(M->CX_CC)
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("SB1")+M->CX_CC,.F.))
				cGrpCcCtb   	      := CTT->CTT_XCLCTB
				if Empty(CTT->CTT_XCONTA)

					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl])  //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					IF EMPTY(aCols[n,nPosConta])
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. !Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aCols[n,nPosClVl] )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif
					ENDIF

				else
					aCols[n,nPosConta] := CTT->CTT_XCONTA
				endif

			endif
		endif

		if ! empty(aOrigAcols[nOrigN,nPosCod]) .and. ! empty(M->CX_CC) .and. empty(alltrim(aCols[n,nPosConta]))
			msgalert("Conta contabil vazia!" + CRLF + "Favor informar a area contabil/controladoria!")
			return(.F.)
		else
			return(.T.)
		endif

	elseif 'CX_CLVL' $ cVar	.And. funname() == 'MATA110'

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CX_CONTA"})//9
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="CX_CC"}) //13
		nPosCod     :=  ascan(aOrigHeader,{|x|Alltrim(x[2])=="C1_PRODUTO"}) //2
		nPosItem    :=  ascan(aOrigHeader,{|x|Alltrim(x[2])=="C1_ITEM"}) //2
		nPosRateio  :=  ascan(aHeader,{|x|Alltrim(x[2])=="C1_RATEIO"})
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="CX_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="CX_ITEMCTA"})

		aCols[n,nPosConta] := SPACE(20)

		// Busca Classificacao Contabil do Produto
		if ! empty(aOrigAcols[nOrigN,nPosCod])
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+aOrigAcols[nOrigN,nPosCod],.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		if ! empty(aCols[n,nPosCC])
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("SB1")+aCols[n,nPosCC],.F.))
				cGrpCcCtb   	      := CTT->CTT_XCLCTB
				if Empty(CTT->CTT_XCONTA)

					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],M->CX_CLVL)  //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					IF EMPTY(aCols[n,nPosConta] )
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. !Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->CX_CLVL )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif
					ENDIF

				else
					aCols[n,nPosConta] := CTT->CTT_XCONTA
				endif

			endif
		endif

		if ! empty(aOrigAcols[nOrigN,nPosCod]) .AND. ! empty(alltrim(aCols[n,nPosCC])) .and. ! empty(M->CX_CLVL) .and. empty(alltrim(aCols[n,nPosConta]))
			msgalert("Conta contabil vazia!" + CRLF + "Favor informar a area contabil/controladoria!")
			return(.F.)
		else
			return(.T.)
		endif

	elseif funname() == 'MATA110'

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="C1_CONTA"})
		nPosCod     :=  ascan(aHeader,{|x|Alltrim(x[2])=="C1_PRODUTO"})
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="C1_CC"})
		nPosItem    :=  ascan(aHeader,{|x|Alltrim(x[2])=="C1_ITEM"}) //2
		nPosRateio  :=  ascan(aHeader,{|x|Alltrim(x[2])=="C1_RATEIO"})
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="C1_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="C1_ITEMCTA"})

	elseif funname() $ 'MATA103/MATA140'

		nPosConta   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CONTA"})//9
		nPosCod     :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_COD"}) //2
		nPosCc      :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CC"}) //13
		nPosItem    :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_ITEM"})
		nPosRateio  :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_RATEIO"})
		nPosClVl    :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_CLVL"})
		nPosItCtb   :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_ITEMCTA"})

	elseif funname() $ 'CNTA300'

		oModel		:= FWModelActive()
		oView		:= FWViewActive()
		nOperation 	:= oModel:GetOperation()
		oCN9Master  := oModel:GetModel('CN9MASTER')
		oModelCNA 	:= oModel:GetModel("CNADETAIL")
		oModelCNB 	:= oModel:GetModel("CNBDETAIL")
		oModelCNZ 	:= oModel:GetModel("CNZDETAIL")



	elseif funname() $ 'CNTA121'

		oModel		:= FWModelActive()
		oView		:= FWViewActive()
		nOperation 	:= oModel:GetOperation()
		oModelCNE 	:= oModel:GetModel("CNEDETAIL")
		oModelCNZ 	:= oModel:GetModel("CNZDETAIL")

		//TRATAR EXECAUTO CUSTOMIZADO (WS_COSTRUTORA EDI)
	elseif funname() $ 'RPC'
		return u_ACOMG002()
	endif

	if ! ( funname() $ 'CNTA300/CNTA121' ) .And. ! ( AllTrim(cVar) $ 'M->CNZ_CC/M->CNZ_CLVL'  )

		aCols[n,nPosConta] := SPACE(20)

		// Busca Classificacao Contabil do Produto
		if ! empty(aCols[n,nPosCod])
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1") + aCols[n,nPosCod],.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		// Busca Classificacao Contabil do Centro de Custo
		if ! empty(aCols[n,nPosCc])
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("CTT")+aCols[n,nPosCc],.F.))
				cGrpCcCtb   := CTT->CTT_XCLCTB
			endif
		endif

	endif

	dbselectarea("SZ5")

	if 'CNB_CC' $ cVar

		oModelCNB:SetValue("CNB_CONTA", SPACE(20) )
		nX	:= oModelCNB:GetLine()

		// Busca Classificacao Contabil do Produto
		if ! empty(oModelCNB:GetValue("CNB_PRODUT", nX))
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+oModelCNB:GetValue("CNB_PRODUT", nX),.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		// Busca Classificacao Contabil do Centro de Custo
		if ! empty(M->CNB_CC)
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("CTT")+M->CNB_CC,.F.))
				cGrpCcCtb   := CTT->CTT_XCLCTB
			endif
		endif

		if ! empty(oModelCNB:GetValue("CNB_PRODUT", nX)) .And. ! empty(M->CNB_CC)

			if Empty(CTT->CTT_XCONTA)

				// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
				oModelCNB:SetValue("CNB_CONTA", u_C02RetCta(cGprProdCtb,cGrpCcCtb,oModelCNB:GetValue("CNB_ITEMCT", nX),oModelCNB:GetValue("CNB_CLVL", nX)) )
				IF empty(oModelCNB:GetValue("CNB_CONTA", nX))
					DbSelectArea("SZ1")
					SZ1->(DbSetOrder(1))
					if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
						oModelCNB:SetValue("CNB_CONTA", SZ1->Z1_CONTA )
						return(.T.)
					endif

					if SZ1->Z1_OBGCLVL == 'S' .And. Empty( oModelCNB:GetValue("CNB_CLVL", nX) )
						MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
						return(.F.)
					endif
				ENDIF

				//oModelCNB:SetValue("CNB_CONTA", Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA") )

			else

				oModelCNB:SetValue("CNB_CONTA", CTT->CTT_XCONTA )

			endif

		endif

		if ! empty(M->CNB_CC) .and. ! empty(oModelCNB:GetValue("CNB_PRODUT", nX)) .and. empty(alltrim(oModelCNB:GetValue("CNB_CONTA", nX)))
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif

	Elseif 'CNB_CLVL' $ cVar

		oModelCNB:SetValue("CNB_CONTA", SPACE(20) )
		nX	:= oModelCNB:GetLine()

		// Busca Classificacao Contabil do Produto
		if ! empty(oModelCNB:GetValue("CNB_PRODUT", nX))
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+oModelCNB:GetValue("CNB_PRODUT", nX),.F.))
				cGprProdCtb := SB1->B1_XCLACTB
			endif
		endif

		// Busca Classificacao Contabil do Centro de Custo
		if ! empty(oModelCNB:GetValue("CNB_CC", nX))
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("CTT") + oModelCNB:GetValue("CNB_CC", nX),.F.))
				cGrpCcCtb   := CTT->CTT_XCLCTB
			endif
		endif

		if ! empty(oModelCNB:GetValue("CNB_PRODUT", nX)) .And. ! empty(oModelCNB:GetValue("CNB_CC", nX))

			if Empty(CTT->CTT_XCONTA)

				// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
				oModelCNB:SetValue("CNB_CONTA", u_C02RetCta(cGprProdCtb,cGrpCcCtb,oModelCNB:GetValue("CNB_ITEMCT", nX),M->CNB_CLVL ) )
				IF empty(oModelCNB:GetValue("CNB_CONTA", nX))

					DbSelectArea("SZ1")
					SZ1->(DbSetOrder(1))
					if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
						oModelCNB:SetValue("CNB_CONTA", SZ1->Z1_CONTA )
						return(.T.)
					endif

					if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->CNB_CLVL )
						MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
						return(.F.)
					endif
				ENDIF
				//oModelCNB:SetValue("CNB_CONTA", Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA") )

			else

				oModelCNB:SetValue("CNB_CONTA", CTT->CTT_XCONTA )

			endif

		endif

		if ! empty(M->CNB_CLVL) .and. ! empty(oModelCNB:GetValue("CNB_PRODUT", nX)) .and. ! empty(oModelCNB:GetValue("CNB_CC", nX)) .and. empty(alltrim(oModelCNB:GetValue("CNB_CONTA", nX)))
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif

	elseif 'CNB_PRODUT' $ cVar

		oModelCNB:SetValue("CNB_CONTA", SPACE(20) )
		nX	:= oModelCNB:GetLine()

		// Busca Classificacao Contabil do Produto
		if ! empty(M->CNB_PRODUT)
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+M->CNB_PRODUT,.F.))   //.And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
				cGprProdCtb 	   := SB1->B1_XCLACTB
			endif
		endif

		// Busca Classificacao Contabil do Centro de Custo
		if ! empty(oModelCNB:GetValue("CNB_CC", nX))
			DbSelectArea("CTT")
			CTT->(DbSetOrder(1))
			if CTT->(DbSeek(xFilial("CTT")+oModelCNB:GetValue("CNB_CC", nX),.F.))
				cGrpCcCtb   := CTT->CTT_XCLCTB
			endif
		endif

		if ! empty(oModelCNB:GetValue("CNB_CC", nX)) .And. ! empty(M->CNB_PRODUT)

			if Empty(CTT->CTT_XCONTA)
				// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
				oModelCNB:SetValue("CNB_CONTA", u_C02RetCta(cGprProdCtb,cGrpCcCtb,oModelCNB:GetValue("CNB_ITEMCT", nX),oModelCNB:GetValue("CNB_CLVL", nX)) )
				IF empty(oModelCNB:GetValue("CNB_CONTA", nX))
					DbSelectArea("SZ1")
					SZ1->(DbSetOrder(1))
					if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
						oModelCNB:SetValue("CNB_CONTA", SZ1->Z1_CONTA )
						return(.T.)
					Endif

					if SZ1->Z1_OBGCLVL == 'S' .And. Empty( oModelCNB:GetValue("CNB_CLVL", nX) )
						MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
						return(.F.)
					endif
				ENDIF
				//oModelCNB:SetValue("CNB_CONTA", Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA") )
			Else
				oModelCNB:SetValue("CNB_CONTA", CTT->CTT_XCONTA )
			Endif

		endif

		if ! Empty(M->CNB_PRODUT) .and. ! empty(oModelCNB:GetValue("CNB_CC", nX)) .and. empty(alltrim( oModelCNB:GetValue("CNB_CONTA", nX) ))
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif


	elseif 'CNZ_CC' $ cVar

		if funname() $ 'CNTA300'

			oModelCNZ:SetValue("CNZ_CONTA", SPACE(20) )
			nX	:= oModelCNB:GetLine()
			nGw	:= oModelCNZ:GetLine()

			if ! empty(oModelCNB:GetValue("CNB_PRODUT", nX)) .And. ! empty(M->CNZ_CC)

				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1") + oModelCNB:GetValue("CNB_PRODUT", nX),.F.))
					cGprProdCtb := SB1->B1_XCLACTB
				endif

				if ! empty(M->CNZ_CC)
					DbSelectArea("CTT")
					CTT->(DbSetOrder(1))
					if CTT->(DbSeek(xFilial("SB1")+M->CNZ_CC,.F.))
						cGrpCcCtb   	   := CTT->CTT_XCLCTB

						if Empty(CTT->CTT_XCONTA)

							// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
							oModelCNZ:LoadValue("CNZ_CONTA",  u_C02RetCta(cGprProdCtb,cGrpCcCtb,oModelCNZ:GetValue("CNZ_ITEMCT", nGw),oModelCNZ:GetValue("CNZ_CLVL", nGw) ) )

							IF empty(oModelCNZ:LoadValue("CNZ_CONTA", NgW))
								DbSelectArea("SZ1")
								SZ1->(DbSetOrder(1))
								//Problema na validacao, equanto aguarda reposta da totvs modificado para LOADVALUE
								if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
									oModelCNZ:LoadValue("CNZ_CONTA", SZ1->Z1_CONTA )
									return(.T.)
								endif

								if SZ1->Z1_OBGCLVL == 'S' .And. Empty( oModelCNZ:GetValue("CNZ_CLVL", nGw) )
									MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
									return(.F.)
								endif

								//oModelCNZ:SetValue("CNZ_CONTA", Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA") )
								//Problema na validacao, equanto aguarda reposta da totvs modificado para LOADVALUE
							ENDIF

						else
							//Problema na validacao, equanto aguarda reposta da totvs modificado para LOADVALUE
							oModelCNZ:LoadValue("CNZ_CONTA", CTT->CTT_XCONTA )
						endif

					endif
				endif

			endif

			if ! empty(M->CNZ_CC) .and. ! empty(oModelCNB:GetValue("CNB_PRODUT")) .and. empty(alltrim(oModelCNZ:GetValue("CNZ_CONTA")))
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif

		elseif funname() $ 'CNTA121'

			oModelCNZ:SetValue("CNZ_CONTA", SPACE(20) )
			nX	:= oModelCNE:GetLine()
			nGw	:= oModelCNZ:GetLine()

			if ! empty(oModelCNE:GetValue("CNE_PRODUT", nX)) .And. ! empty(M->CNZ_CC)

				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1") + oModelCNE:GetValue("CNE_PRODUT", nX),.F.))
					cGprProdCtb := SB1->B1_XCLACTB
				endif

				if ! empty(M->CNZ_CC)
					DbSelectArea("CTT")
					CTT->(DbSetOrder(1))
					if CTT->(DbSeek(xFilial("SB1")+M->CNZ_CC,.F.))
						cGrpCcCtb   	   := CTT->CTT_XCLCTB

						if Empty(CTT->CTT_XCONTA)

							// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
							oModelCNZ:SetValue("CNZ_CONTA",  u_C02RetCta(cGprProdCtb,cGrpCcCtb,oModelCNZ:GetValue("CNZ_ITEMCT", nGw),oModelCNZ:GetValue("CNZ_CLVL", nGw) ) )
							IF empty(oModelCNZ:LoadValue("CNZ_CONTA", nGw))
								DbSelectArea("SZ1")
								SZ1->(DbSetOrder(1))
								if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
									oModelCNZ:SetValue("CNZ_CONTA", SZ1->Z1_CONTA )
									return(.T.)
								endif

								if SZ1->Z1_OBGCLVL == 'S' .And. Empty( oModelCNZ:GetValue("CNZ_CLVL", nGw) )
									MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
									return(.F.)
								endif
							endif
							//oModelCNZ:SetValue("CNZ_CONTA", Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA") )

						else
							oModelCNZ:SetValue("CNZ_CONTA", CTT->CTT_XCONTA )
						endif

					endif
				endif

			endif

			if ! empty(M->CNZ_CC) .and. ! empty(oModelCNE:GetValue("CNE_PRODUT")) .and. empty(alltrim(oModelCNZ:GetValue("CNZ_CONTA")))
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif


		else // Rotina de Medicao sem MVC

			if ! empty(oGetDados:aCols[oGetDados:nAt,nPosCod]) .And. ! empty(M->CNZ_CC)

				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1")+oGetDados:aCols[oGetDados:nAt,nPosCod],.F.))
					cGprProdCtb := SB1->B1_XCLACTB
				endif

				if ! empty(M->CNZ_CC)
					DbSelectArea("CTT")
					CTT->(DbSetOrder(1))
					if CTT->(DbSeek(xFilial("SB1")+M->CNZ_CC,.F.))
						cGrpCcCtb   	   := CTT->CTT_XCLCTB

						if Empty(CTT->CTT_XCONTA)

							// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
							aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl])  //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
							if empty(aCols[n,nPosConta])
								DbSelectArea("SZ1")
								SZ1->(DbSetOrder(1))
								if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. !Empty(SZ1->Z1_CONTA)
									aCols[n,nPosConta] := SZ1->Z1_CONTA
									return(.T.)
								endif

								if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aCols[n,nPosClVl] )
									MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
									return(.F.)
								endif
							endif


						else
							aCols[n,nPosConta] := CTT->CTT_XCONTA
						endif

					endif
				endif

			endif

			if ! empty(M->CNZ_CC) .and. ! empty(oGetDados:aCols[oGetDados:nAt,nPosCod]) .and. empty(alltrim(aCols[n,nPosConta])) //.And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif

		endif

	elseif 'CNZ_CLVL' $ cVar

		if funname() $ 'CNTA300'

			oModelCNZ:SetValue("CNZ_CONTA", SPACE(20) )
			nX	:= oModelCNB:GetLine()
			nGw	:= oModelCNZ:GetLine()

			if ! empty(oModelCNB:GetValue("CNB_PRODUT", nX)) .And. ! empty(M->CNZ_CLVL) .And.  ! empty(oModelCNZ:GetValue("CNZ_CC", nGw))

				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1") + oModelCNB:GetValue("CNB_PRODUT", nX),.F.))
					cGprProdCtb := SB1->B1_XCLACTB
				endif

				if ! empty(oModelCNZ:GetValue("CNZ_CC", nGw))
					DbSelectArea("CTT")
					CTT->(DbSetOrder(1))
					if CTT->(DbSeek(xFilial("SB1") + oModelCNZ:GetValue("CNZ_CC", nGw),.F.))
						cGrpCcCtb   	   := CTT->CTT_XCLCTB

						if Empty(CTT->CTT_XCONTA)

							// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
							oModelCNZ:SetValue("CNZ_CONTA",  u_C02RetCta(cGprProdCtb,cGrpCcCtb,oModelCNZ:GetValue("CNZ_ITEMCT", nGw),  M->CNZ_CLVL ) )
							IF empty(oModelCNZ:LoadValue("CNZ_CONTA", nGw))
								DbSelectArea("SZ1")
								SZ1->(DbSetOrder(1))
								if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
									oModelCNZ:SetValue("CNZ_CONTA", SZ1->Z1_CONTA )
									return(.T.)
								endif

								if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->CNZ_CLVL )
									MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
									return(.F.)
								endif
							endif
							//oModelCNZ:SetValue("CNZ_CONTA", Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA") )

						else
							oModelCNZ:SetValue("CNZ_CONTA", CTT->CTT_XCONTA )
						endif

					endif
				endif

			endif

			if ! empty(M->CNZ_CLVL) .and. ! empty(oModelCNZ:GetValue("CNZ_CC")) .and. ! empty(oModelCNB:GetValue("CNB_PRODUT")) .and. empty(alltrim(oModelCNZ:GetValue("CNZ_CONTA")))
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif

		elseif funname() $ 'CNTA121'
			oModelCNZ:SetValue("CNZ_CONTA", SPACE(20) )
			nX	:= oModelCNE:GetLine()
			nGw	:= oModelCNZ:GetLine()

			if ! empty(oModelCNE:GetValue("CNE_PRODUT", nX)) .And. ! empty(M->CNZ_CLVL) .And.  ! empty(oModelCNZ:GetValue("CNZ_CC", nGw))

				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1") + oModelCNE:GetValue("CNE_PRODUT", nX),.F.))
					cGprProdCtb := SB1->B1_XCLACTB
				endif

				if ! empty(oModelCNZ:GetValue("CNZ_CC", nGw))
					DbSelectArea("CTT")
					CTT->(DbSetOrder(1))
					if CTT->(DbSeek(xFilial("SB1") + oModelCNZ:GetValue("CNZ_CC", nGw),.F.))
						cGrpCcCtb   	   := CTT->CTT_XCLCTB

						if Empty(CTT->CTT_XCONTA)

							// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
							oModelCNZ:SetValue("CNZ_CONTA",  u_C02RetCta(cGprProdCtb,cGrpCcCtb,oModelCNZ:GetValue("CNZ_ITEMCT", nGw),  M->CNZ_CLVL ) )
							IF empty(oModelCNZ:LoadValue("CNZ_CONTA", nGw))

								DbSelectArea("SZ1")
								SZ1->(DbSetOrder(1))
								if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
									oModelCNZ:SetValue("CNZ_CONTA", SZ1->Z1_CONTA )
									return(.T.)
								endif

								if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->CNZ_CLVL )
									MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
									return(.F.)
								endif

								//oModelCNZ:SetValue("CNZ_CONTA", Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA") )
							endif
						else
							oModelCNZ:SetValue("CNZ_CONTA", CTT->CTT_XCONTA )
						endif

					endif
				endif

			endif

			if ! empty(M->CNZ_CLVL) .and. ! empty(oModelCNZ:GetValue("CNZ_CC")) .and. ! empty(oModelCNE:GetValue("CNE_PRODUT")) .and. empty(alltrim(oModelCNZ:GetValue("CNZ_CONTA")))
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif


		elseif !(funname() $ 'CNTA121') // Rotina de Medicao sem MVC

			if ! Empty(M->CNZ_CLVL) .And. ! empty(oGetDados:aCols[oGetDados:nAt,nPosCod]) .And. ! empty(aCols[n,nPosCC])

				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1")+oGetDados:aCols[oGetDados:nAt,nPosCod],.F.))
					cGprProdCtb := SB1->B1_XCLACTB
				endif

				if ! empty(aCols[n,nPosCC])
					DbSelectArea("CTT")
					CTT->(DbSetOrder(1))
					if CTT->(DbSeek(xFilial("SB1") + aCols[n,nPosCC],.F.))
						cGrpCcCtb   	   := CTT->CTT_XCLCTB

						if Empty(CTT->CTT_XCONTA)

							// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
							aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb], M->CNZ_CLVL )  //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
							if empty(aCols[n,nPosConta])
								DbSelectArea("SZ1")
								SZ1->(DbSetOrder(1))
								if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
									aCols[n,nPosConta] := SZ1->Z1_CONTA
									return(.T.)
								endif

								if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->CNZ_CLVL )
									MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
									return(.F.)
								endif
							endif

						else
							aCols[n,nPosConta] := CTT->CTT_XCONTA
						endif

					endif
				endif

			endif

			if ! empty( M->CNZ_CLVL) .aND. ! Empty( aCols[n,nPosCC] ) .and. ! empty(oGetDados:aCols[oGetDados:nAt,nPosCod]) .and. empty(alltrim(aCols[n,nPosConta])) //.And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif

		endif



	elseif 'CNE_PRODUT' $ cVar

		if funname() $ 'CNTA121'

			oModelCNE:SetValue("CNE_CONTA", SPACE(20) )
			nX	:= oModelCNE:GetLine()

			// Busca Classificacao Contabil do Produto
			if ! empty(M->CNE_PRODUT)
				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1")+M->CNE_PRODUT,.F.))   //.And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
					cGprProdCtb 	   := SB1->B1_XCLACTB
				endif
			endif

			// Busca Classificacao Contabil do Centro de Custo
			if ! empty(oModelCNE:GetValue("CNE_CC", nX))
				DbSelectArea("CTT")
				CTT->(DbSetOrder(1))
				if CTT->(DbSeek(xFilial("CTT")+oModelCNE:GetValue("CNE_CC", nX),.F.))
					cGrpCcCtb   := CTT->CTT_XCLCTB
				endif
			endif

			if ! empty(oModelCNE:GetValue("CNE_CC", nX)) .And. ! empty(M->CNE_PRODUT)

				if Empty(CTT->CTT_XCONTA)
					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					oModelCNE:SetValue("CNE_CONTA", u_C02RetCta(cGprProdCtb,cGrpCcCtb,oModelCNE:GetValue("CNE_ITEMCT", nX),oModelCNE:GetValue("CNE_CLVL", nX)) )
					if  empty(oModelCNE:GetValue("CNE_CONTA", nX))
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
							oModelCNE:SetValue("CNE_CONTA", SZ1->Z1_CONTA )
							return(.T.)
						Endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( oModelCNE:GetValue("CNE_CLVL", nX) )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif
					endif
					//oModelCNB:SetValue("CNB_CONTA", Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA") )
				Else
					oModelCNE:SetValue("CNE_CONTA", CTT->CTT_XCONTA )
				Endif

			endif

			if ! Empty(M->CNE_PRODUT) .and. ! empty(oModelCNE:GetValue("CNE_CC", nX)) .and. empty(alltrim( oModelCNE:GetValue("CNE_CONTA", nX) ))
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif

		endif

		if funname() $ 'CNTA120'
			// Busca Classificacao Contabil do Produto
			if ! empty(M->CNE_PRODUT)
				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1")+M->CNE_PRODUT,.F.))   //.And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
					cGprProdCtb 	   := SB1->B1_XCLACTB

					if Empty(CTT->CTT_XCONTA)
						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if !Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. !Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						Endif

						aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl]) // Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					Else
						aCols[n,nPosConta] := CTT->CTT_XCONTA
					Endif

				endif
			endif

			if ! empty(M->CNE_PRODUT) .and.! empty(aCols[n,nPosCc]) .and. empty(alltrim(aCols[n,nPosConta])) //.And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif
		endif

	elseif 'CNE_CC' $ cVar

		if funname() $ 'CNTA121'

			oModelCNE:SetValue("CNE_CONTA", SPACE(20) )
			nX	:= oModelCNE:GetLine()

			// Busca Classificacao Contabil do Produto
			if ! empty(oModelCNE:GetValue("CNE_PRODUT", nX))
				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1")+oModelCNE:GetValue("CNE_PRODUT", nX),.F.))
					cGprProdCtb := SB1->B1_XCLACTB
				endif
			endif

			// Busca Classificacao Contabil do Centro de Custo
			if ! empty(M->CNE_CC)
				DbSelectArea("CTT")
				CTT->(DbSetOrder(1))
				if CTT->(DbSeek(xFilial("CTT")+M->CNE_CC,.F.))
					cGrpCcCtb   := CTT->CTT_XCLCTB
				endif
			endif

			if ! empty(oModelCNE:GetValue("CNE_PRODUT", nX)) .And. ! empty(M->CNE_CC)

				if Empty(CTT->CTT_XCONTA)

					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					oModelCNE:SetValue("CNE_CONTA", u_C02RetCta(cGprProdCtb,cGrpCcCtb,oModelCNE:GetValue("CNE_ITEMCT", nX),oModelCNE:GetValue("CNE_CLVL", nX)) )
					if  empty(oModelCNE:GetValue("CNE_CONTA", nX))
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
							oModelCNE:SetValue("CNE_CONTA", SZ1->Z1_CONTA )
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( oModelCNE:GetValue("CNE_CLVL", nX) )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif

					endif
					//oModelCNB:SetValue("CNB_CONTA", Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA") )

				else

					oModelCNE:SetValue("CNE_CONTA", CTT->CTT_XCONTA )

				endif

			endif

			if ! empty(M->CNE_CC) .and. ! empty(oModelCNE:GetValue("CNE_PRODUT", nX)) .and. empty(alltrim(oModelCNE:GetValue("CNE_CONTA", nX)))
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif
		endif

		if funname() $ 'CNTA120'

			if ! empty(aCols[n,nPosCod]) .And. ! empty(M->CNE_CC)

				if ! empty(M->CNE_CC)
					DbSelectArea("CTT")
					CTT->(DbSetOrder(1))
					if CTT->(DbSeek(xFilial("SB1")+M->CNE_CC,.F.))
						cGrpCcCtb   	   := CTT->CTT_XCLCTB

						if Empty(CTT->CTT_XCONTA)

							// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
							aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl])//Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")  //Colocar Alltrim
							if empty(aCols[n,nPosConta])
								DbSelectArea("SZ1")
								SZ1->(DbSetOrder(1))
								if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
									aCols[n,nPosConta] := SZ1->Z1_CONTA
									return(.T.)
								endif

								if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aCols[n,nPosClVl] )
									MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
									return(.F.)
								endif
							endif
						else
							aCols[n,nPosConta] := CTT->CTT_XCONTA
						endif

					endif
				endif

			endif

			if ! empty(M->CNE_CC) .and. ! empty(aCols[n,nPosCod]) .and. empty(alltrim(aCols[n,nPosConta])) //.And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif
		endif

	elseif 'CNE_CLVL' $ cVar

		if funname() $ 'CNTA121'

			oModelCNE:SetValue("CNE_CONTA", SPACE(20) )
			nX	:= oModelCNE:GetLine()

			// Busca Classificacao Contabil do Produto
			if ! empty(oModelCNE:GetValue("CNE_PRODUT", nX))
				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1")+oModelCNE:GetValue("CNE_PRODUT", nX),.F.))
					cGprProdCtb := SB1->B1_XCLACTB
				endif
			endif

			// Busca Classificacao Contabil do Centro de Custo
			if ! empty(oModelCNE:GetValue("CNE_CC", nX))
				DbSelectArea("CTT")
				CTT->(DbSetOrder(1))
				if CTT->(DbSeek(xFilial("CTT") + oModelCNE:GetValue("CNE_CC", nX),.F.))
					cGrpCcCtb   := CTT->CTT_XCLCTB
				endif
			endif

			if ! empty(oModelCNE:GetValue("CNE_PRODUT", nX)) .And. ! empty(oModelCNE:GetValue("CNE_CC", nX))

				if Empty(CTT->CTT_XCONTA)

					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					oModelCNE:SetValue("CNE_CONTA", u_C02RetCta(cGprProdCtb,cGrpCcCtb,oModelCNE:GetValue("CNE_ITEMCT", nX),M->CNE_CLVL ) )
					if  empty(oModelCNE:GetValue("CNE_CONTA", nX))
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
							oModelCNE:SetValue("CNE_CONTA", SZ1->Z1_CONTA )
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->CNE_CLVL )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif

					endif					//oModelCNB:SetValue("CNB_CONTA", Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA") )

				else

					oModelCNE:SetValue("CNE_CONTA", CTT->CTT_XCONTA )

				endif

			endif

			if ! empty(M->CNE_CLVL) .and. ! empty(oModelCNE:GetValue("CNE_PRODUT", nX)) .and. ! empty(oModelCNE:GetValue("CNE_CC", nX)) .and. empty(alltrim(oModelCNE:GetValue("CNE_CONTA", nX)))
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif
		endif
		if funname() $ 'CNTA120'
			// Busca Classificacao Contabil do Produto
			if ! empty(aCols[n,nPosCod])
				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1") + aCols[n,nPosCod],.F.))   //.And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
					cGprProdCtb 	   := SB1->B1_XCLACTB

					if Empty(CTT->CTT_XCONTA)
						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if !Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						Endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->CNE_CLVL )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif

						aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],M->CNE_CLVL) // Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					Else
						aCols[n,nPosConta] := CTT->CTT_XCONTA
					Endif

				endif
			endif

			if ! empty(M->CNE_CLVL) .and. ! empty(aCols[n,nPosCod]) .and. ! empty(aCols[n,nPosCc]) .and. empty(alltrim(aCols[n,nPosConta])) //.And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
				msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
				return(.F.)
			endif
		endif
	elseif 'C7_CC' $ cVar

		if !Empty(AAUTOITENS)
			return .T.
		endif

		if ! empty(aCols[n,nPosCod]) .And. ! empty(M->C7_CC) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio

			if ! empty(M->C7_CC)
				DbSelectArea("CTT")
				CTT->(DbSetOrder(1))
				if CTT->(DbSeek(xFilial("SB1")+M->C7_CC,.F.))
					cGrpCcCtb   	   := CTT->CTT_XCLCTB

					if Empty(CTT->CTT_XCONTA)

						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if !Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. !Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aCols[n,nPosClVl] )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif

						aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl]) //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					else
						aCols[n,nPosConta] := CTT->CTT_XCONTA
					endif

				endif
			endif

		endif

		if ! empty(M->C7_CC) .and. ! empty(aCols[n,nPosCod]) .and. empty(alltrim(aCols[n,nPosConta])) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif

	elseif 'C7_PRODUTO' $ cVar

		if !Empty(AAUTOITENS)
			return .T.
		endif

		// Busca Classificacao Contabil do Produto
		if ! empty(M->C7_PRODUTO)
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1")+M->C7_PRODUTO,.F.)) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
				cGprProdCtb 	   := SB1->B1_XCLACTB

				if Empty(CTT->CTT_XCONTA)
					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					DbSelectArea("SZ1")
					SZ1->(DbSetOrder(1))
					if !Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. !Empty(SZ1->Z1_CONTA)
						aCols[n,nPosConta] := SZ1->Z1_CONTA
						return(.T.)
					Endif

					aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl])  //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
				Else
					aCols[n,nPosConta] := CTT->CTT_XCONTA
				Endif

			endif
		endif

		if ! empty(M->C7_PRODUTO) .and. ! empty(aCols[n,nPosCc]) .and. empty(alltrim(aCols[n,nPosConta])) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif

	elseif 'C7_CLVL' $ cVar

		if !Empty(AAUTOITENS)
			return .T.
		endif

		// Busca Classificacao Contabil do Produto
		if ! empty(M->C7_CLVL)
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			if SB1->(DbSeek(xFilial("SB1") + aCols[n,nPosCod] ,.F.)) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
				cGprProdCtb 	   := SB1->B1_XCLACTB

				if Empty(CTT->CTT_XCONTA)
					// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
					DbSelectArea("SZ1")
					SZ1->(DbSetOrder(1))
					if !Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
						aCols[n,nPosConta] := SZ1->Z1_CONTA
						return(.T.)
					Endif

					if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->C7_CLVL )
						MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
						return(.F.)
					endif

					aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],M->C7_CLVL)  //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
				Else
					aCols[n,nPosConta] := CTT->CTT_XCONTA
				Endif

			endif
		endif

		if ! empty(M->C7_CLVL) .and. ! empty(aCols[n,nPosCod]) .and. ! empty(aCols[n,nPosCc]) .and. empty(alltrim(aCols[n,nPosConta])) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif

	elseif 'C1_CC' $ cVar

		if ! empty(aCols[n,nPosCod]) .and.! empty(M->C1_CC) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio

			if ! empty(M->C1_CC)
				DbSelectArea("CTT")
				CTT->(DbSetOrder(1))
				if CTT->(DbSeek(xFilial("SB1")+M->C1_CC,.F.))
					cGrpCcCtb   	   := CTT->CTT_XCLCTB

					if Empty(CTT->CTT_XCONTA)

						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl])//Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")  //Colocar Alltrim
						if empty(aCols[n,nPosConta])
							DbSelectArea("SZ1")
							SZ1->(DbSetOrder(1))
							if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
								aCols[n,nPosConta] := SZ1->Z1_CONTA
								return(.T.)
							endif

							if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aCols[n,nPosClVl] )
								MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
								return(.F.)
							endif
						endif
					else
						aCols[n,nPosConta] := CTT->CTT_XCONTA
					endif
				endif
			endif

		endif

		// Diego Bueno - 01/05/2017 - restaurado trecho do fonte que havia sido apagado ( rooback do GitHub de 22-03-2017)
		if ! empty(aCols[n,nPosCod]) .and. ! empty(M->C1_CC) .and. empty(alltrim(aCols[n,nPosConta])) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif

	elseif 'C1_PRODUTO' $ cVar

		if ! empty(M->C1_PRODUTO) .and. ! empty(aCols[n,nPosCc]) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio

			// Busca Classificacao Contabil do Produto
			if !empty(M->C1_PRODUTO)
				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1")+M->C1_PRODUTO,.F.))
					cGprProdCtb 	   := SB1->B1_XCLACTB
					if Empty(CTT->CTT_XCONTA)

						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl]) // Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
						if empty(aCols[n,nPosConta])
							DbSelectArea("SZ1")
							SZ1->(DbSetOrder(1))
							if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
								aCols[n,nPosConta] := SZ1->Z1_CONTA
								return(.T.)
							endif

							if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aCols[n,nPosClVl] )
								MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
								return(.F.)
							endif
						endif
					else
						aCols[n,nPosConta] := CTT->CTT_XCONTA
					endif

				endif
			endif

		endif

		if ! empty(M->C1_PRODUTO) .and.! empty(aCols[n,nPosCc]) .and. empty(alltrim(aCols[n,nPosConta])) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif


	elseif 'C1_CLVL' $ cVar

		if ! empty(M->C1_CLVL) .and. ! empty(aCols[n,nPosCod]) .and. ! empty(aCols[n,nPosCc]) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio

			// Busca Classificacao Contabil do Produto
			if ! empty(aCols[n,nPosCod])
				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1") + aCols[n,nPosCod],.F.))
					cGprProdCtb 	   := SB1->B1_XCLACTB
					if Empty(CTT->CTT_XCONTA)

						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],M->C1_CLVL) // Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
						if empty(aCols[n,nPosConta])
							DbSelectArea("SZ1")
							SZ1->(DbSetOrder(1))
							if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
								aCols[n,nPosConta] := SZ1->Z1_CONTA
								return(.T.)
							endif

							if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->C1_CLVL )
								MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
								return(.F.)
							endif
						endif
					else
						aCols[n,nPosConta] := CTT->CTT_XCONTA
					endif

				endif
			endif

		endif

		if ! Empty(M->C1_CLVL) .And. ! Empty(aCols[n,nPosCc]) .And. ! Empty(aCols[n,nPosCod]) .And. Empty(alltrim(aCols[n,nPosConta])) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif


	elseif 'D1_CC' $ cVar .And. AllTrim(funname()) $ 'MATA103/MATA116'

		if ! empty(aCols[n,nPosCod]) .and. ! empty(M->D1_CC) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio

			if ! empty(alltrim(M->D1_CC))
				DbSelectArea("CTT")
				CTT->(DbSetOrder(1))
				if CTT->(DbSeek(xFilial("SB1")+M->D1_CC,.F.))
					cGrpCcCtb   	   := CTT->CTT_XCLCTB

					if Empty(CTT->CTT_XCONTA)

						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						aCols[n,ascan(aHeader,{|x|Alltrim(x[2])=="D1_CONTA"})] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl]) // Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
						if empty(aCols[n,ascan(aHeader,{|x|Alltrim(x[2])=="D1_CONTA"})])
							DbSelectArea("SZ1")
							SZ1->(DbSetOrder(1))
							if ! Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1") + cGprProdCtb,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
								aCols[n,ascan(aHeader,{|x|Alltrim(x[2])=="D1_CONTA"})] := SZ1->Z1_CONTA
								return(.T.)
							endif

							if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aCols[n,nPosClVl]  )
								MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
								return(.F.)
							endif
						endif

					else
						aCols[n,ascan(aHeader,{|x|Alltrim(x[2])=="D1_CONTA"})] := CTT->CTT_XCONTA
					endif

				endif
			endif

		endif

		if ! empty(aCols[n,nPosCod]) .and. ! empty(M->D1_CC) .and. empty(alltrim(aCols[n,nPosConta])) .and. funname() != "MATA140" .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif

	elseif 'D1_COD' $ cVar .And. AllTrim(funname()) $ 'MATA103/MATA116'

		if ! empty(M->D1_COD) .and. ! empty(aCols[n,nPosCc]) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio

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
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( aCols[n,nPosClVl]  )
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif

						aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],aCols[n,nPosClVl] )
					else
						aCols[n,nPosConta] := CTT->CTT_XCONTA
					endif

				endif
			endif

		endif

		if  ! empty(M->D1_COD) .and. ! empty(aCols[n,nPosCc]) .and. empty(alltrim(aCols[n,nPosConta])) .and. funname() != "MATA140" .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif

	elseif 'D1_CLVL' $ cVar .And. AllTrim(funname()) $ 'MATA103/MATA116'

		if ! empty(M->D1_CLVL) .and. ! empty(aCols[n,nPosCc]) .And.  ! empty(aCols[n,nPosCod]) .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio

			// Busca Classificacao Contabil do Produto
			if ! empty(aCols[n,nPosCod])
				DbSelectArea("SB1")
				SB1->(DbSetOrder(1))
				if SB1->(DbSeek(xFilial("SB1") + aCols[n,nPosCod],.F.))
					cGprProdCtb 	   := SB1->B1_XCLACTB

					if Empty(CTT->CTT_XCONTA)

						// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
						DbSelectArea("SZ1")
						SZ1->(DbSetOrder(1))
						if !Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.))  .And. ! Empty(SZ1->Z1_CONTA)
							aCols[n,nPosConta] := SZ1->Z1_CONTA
							return(.T.)
						endif

						if SZ1->Z1_OBGCLVL == 'S' .And. Empty( M->D1_CLVL)
							MsgAlert("Classe Valor Contabil obrigatoria para Classificacao Contabil " + SZ1->Z1_COD + " - " + AllTrim(SZ1->Z1_DESC) + "!"+CRLF+"Favor informar Classe Valor!")
							return(.F.)
						endif

						aCols[n,nPosConta] := u_C02RetCta(cGprProdCtb,cGrpCcCtb,aCols[n,nPosItCtb],M->D1_CLVL ) //Posicione("SZ5",1,xFilial("SZ5")+cGprProdCtb+cGrpCcCtb,"Z5_CONTA")
					else
						aCols[n,nPosConta] := CTT->CTT_XCONTA
					endif

				endif
			endif

		endif

		if  ! empty(M->D1_CLVL) .and. ! empty(aCols[n,nPosCc]) .and. ! empty(aCols[n,nPosCod]) .and. empty(alltrim(aCols[n,nPosConta])) .and. funname() != "MATA140" .And. nPosRateio > 0 .And. aCols[n,nPosRateio] <> '1' // Nใo tem rateio
			msgalert("Conta contabil vazia!"+CRLF+"Favor informar a area contabil/controladoria!")
			return(.F.)
		endif

	endif

	RestArea(aArea)
return(.T.)


/*
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma   CCOMG02A   บAutor  ณ Diego Bueno       บ Data ณ  22/09/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gatilho sobre o campo DE_XCTAALTE.                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA103                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function CCOMG02A()
	Local nPosConta  :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_CONTA"})
	Local nPosCtaAlt :=  ascan(aHeader,{|x|Alltrim(x[2])=="DE_XCTALTE"})

	if nPosConta > 0 .And. nPosCtaAlt > 0 .And. AllTrim(M->DE_CONTA) <> AllTrim(aCols[n,nPosConta])
		aCols[n,nPosCtaAlt] := cItNfEntr // Item da NF de Entrada
	endif

Return(.T.)

/*
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma   C02RetCta   บAutor  ณ Diego Bueno      บ Data ณ  31/12/17   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna a Conta Contabil conforme.                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATA103                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function C02RetCta(cClaProd,cClaCusto,cItemCtb,cClValor)
	Local cQuery := ""
	Local cConta := space(20)
	local aArea := getArea()
	Default cClaProd  := ""
	Default cClaCusto := ""
	Default cItemCtb  := ""
	Default cClValor  := ""

	cQuery := "SELECT TOP 1 Z5_FILIAL, Z5_CLAPROD, Z5_CLACCUS, Z5_ITEMCTB, Z5_CLVLCTB, Z5_CONTA "
	cQuery += " FROM " + RetSQLName("SZ5")+ " SZ5  "
	cQuery += " 	 WHERE D_E_L_E_T_ <> '*'  "
	cQuery += " 		AND Z5_CLAPROD = '" + cClaProd  + "'  "
	cQuery += " 		AND Z5_CLACCUS = '" + cClaCusto + "'  "
	cQuery += " 		AND ( Z5_ITEMCTB + Z5_CLVLCTB = ' ' OR  "
	cQuery += " 			( ( Z5_ITEMCTB = ' ' OR  Z5_ITEMCTB = '" + cItemCtb + "' ) AND ( Z5_CLVLCTB = ' ' OR  Z5_CLVLCTB = '" + cClValor + "' ) ) ) "
	cQuery += " 	 ORDER BY Z5_CLAPROD DESC, Z5_CLACCUS DESC, Z5_ITEMCTB DESC, Z5_CLVLCTB DESC "

	MemoWrite("C:\temp\Cbr14RetCta.sql",cQuery)

	cQry := ChangeQuery(cQuery)

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	TcQuery cQry New Alias "TRB"
	cConta := TRB->Z5_CONTA
	dbSelectArea("TRB")
	TRB->(dbCloseArea())

	restArea(aArea)
Return(cConta)
