#INCLUDE "Protheus.ch"

User Function NomCliFor(cTabela, cTp)

Local aArea	:= GetArea()
Local cRet 	:= ""

/*
 * C = Cadastro (M->)
 * B = Browse (TAB->)
 */

if cTabela == "SF1"
	if SF1->F1_TIPO $ "D/B"
		cRet := fBuscaCPO("SA1", 1, Left(SF1->F1_FILIAL,2) + Space(4) + SF1->F1_FORNECE + SF1->F1_LOJA, "A1_NOME")
	else
		cRet := fBuscaCPO("SA2", 1, Left(SF1->F1_FILIAL,2) + Space(4) + SF1->F1_FORNECE + SF1->F1_LOJA, "A2_NOME")
	endIf
elseif cTabela == "SF2"
	if SF2->F2_TIPO $ "D/B"
		cRet := fBuscaCPO("SA2", 1, Left(SF2->F2_FILIAL,2) + Space(4) + SF2->F2_CLIENTE + SF2->F2_LOJA, "A2_NOME")
	else
		cRet := fBuscaCPO("SA1", 1, Left(SF2->F2_FILIAL,2) + Space(4) + SF2->F2_CLIENTE + SF2->F2_LOJA, "A1_NOME")
	endIf
elseif cTabela == "SC5"
	
	If cTp == "C"
		if M->C5_TIPO $ "D/B"
			cRet := fBuscaCPO("SA2", 1, xFilial("SA2") + M->C5_CLIENTE + M->C5_LOJACLI, "A2_NOME")
		else
			cRet := fBuscaCPO("SA1", 1, xFilial("SA1") + M->C5_CLIENTE + M->C5_LOJACLI, "A1_NOME")
		endIf
	Else
		if SC5->C5_TIPO $ "D/B"
			cRet := fBuscaCPO("SA2", 1, Left(SC5->C5_FILIAL,2) + Space(4) + SC5->C5_CLIENTE + SC5->C5_LOJACLI, "A2_NOME")
		else
			cRet := fBuscaCPO("SA1", 1, Left(SC5->C5_FILIAL,2) + Space(4) + SC5->C5_CLIENTE + SC5->C5_LOJACLI, "A1_NOME")
		endIf
	Endif
	
elseif cTabela == "SC9"
	SC5->(DbSetOrder(1))
	SC5->(MsSeek(xFilial("SC5") + SC9->C9_PEDIDO))
	if SC5->C5_TIPO $ "D/B"
		cRet := fBuscaCPO("SA2", 1, xFilial("SA2" ) + SC5->C5_CLIENTE + SC5->C5_LOJACLI, "A2_NOME")
	else
		cRet := fBuscaCPO("SA1", 1, xFilial("SA1" ) + SC5->C5_CLIENTE + SC5->C5_LOJACLI, "A1_NOME")
	endIf
endIf

RestArea(aArea)
Return cRet

