#include "protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GetCtaNat  ºAutor  ³ Diego Bueno      º Data ³  24/09/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Obtem a Conta Contábil da Natureza conforme C.C. utilizado º±±
±±º          ³ no lançamento. Ordem de prioridade: CTT->SED->SZ1->SZ5.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function GetCtaNat(cGwNatureza, cGwCC,cGwItCt,cGwClVl)
	Local aArea		  := GetArea()
	Local cGwConta    := "CTA.NAO CAD."
	Local cGprNatCtb  := space(06)
	Local cGrpCcCtb   := space(06)

	Default cGwNatureza := Space(TamSX3("ED_CODIGO")[1])
	Default cGwCC       := Space(TamSX3("ED_CCD")[1])
	Default cGwItCt := Space(TamSX3("E2_ITEMCTA")[1])
	Default cGwClVl := Space(TamSX3("E2_CLVL")[1])

	if ! Empty(cGwCC)
		DbSelectArea("CTT")
		CTT->(DbSetOrder(1))
		if CTT->(DbSeek(xFilial("CTT") + cGwCC))
			if ! Empty(CTT->CTT_XCONTA)
				cGwConta := CTT->CTT_XCONTA
				RestArea(aArea)
				return(cGwConta)
			else
				cGrpCcCtb := CTT->CTT_XCLCTB
			endif
		endif
	endif

	If ! Empty(cGwNatureza)

		DbSelectArea("SED")
		SED->(DbSetOrder(1))
		if SED->(DbSeek(xFilial("SED") + cGwNatureza))

			if ! Empty(SED->ED_CONTA)
				cGwConta := SED->ED_CONTA
				RestArea(aArea)
				return(cGwConta)
			else

				// Verifica se tem conta priorizada no cadastro Class. Contabil
				DbSelectArea("SZ1")
				SZ1->(DbSetOrder(1))
				if ! Empty(SED->ED_XCLACTB) .And. SZ1->(DbSeek(xFilial("SZ1")+SED->ED_XCLACTB,.F.)) .And. ! Empty(SZ1->Z1_CONTA)
					cGwConta := SZ1->Z1_CONTA
					RestArea(aArea)
					return(cGwConta)
				endif

				/* Alteracao para utilizar funcao Query SQL para pegar a conta do lancamento padrao
				DbSelectArea("SZ5")
				SZ5->(DbSetOrder(1))//Z5_FILIAL, Z5_CLAPROD, Z5_CLACCUS, R_E_C_N_O_, D_E_L_E_T_
				If ! Empty(SED->ED_XCLACTB) .And. ! Empty(cGrpCcCtb) .And. SZ5->(DbSeek( xFilial("SZ5") + SED->ED_XCLACTB + cGrpCcCtb ))
				cGwConta := SZ5->Z5_CONTA
				endif
				*/
				cClaProd := SED->ED_XCLACTB
				cClaCusto := cGrpCcCtb
				cItemCtb := cGwItCt
				cClValor :=  cGwClVl
				cGwConta := u_C02RetCta(cClaProd,cClaCusto,cItemCtb,cClValor)

			endif
		endif
	EndIf
	RestArea(aArea)
Return(cGwConta)