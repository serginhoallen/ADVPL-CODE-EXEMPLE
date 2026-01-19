#Include 'Protheus.ch'


User Function FB905PCP()

Local aarea := getarea()
Local lret := .F.

//IF SB1->B1_SESTRU <> "1"
	DbSelectArea("SG1")
	DbSetOrder(1)
	IF SG1->(MSseek(xFilial("SG1")+SB1->B1_COD))
		lret :=.T.
	Else
		Alert("O produto selecionado nao possui estrutura cadastrada, portanto nao e possivel a inclusao de uma ordem de producao deste produto")
	EndIf
//EndiF

RestArea(aarea)
Return(lret)
