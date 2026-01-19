#INCLUDE "RWMAKE.CH"

User Function AjustaTES()

Local cCod := ""

cCod := GetCliTes(M->C5_CLIENTE,M->C5_LOJACLI)
If Empty(cCod)
	cCod := GetProTes(M->C6_PRODUTO)
EndIf	

Return(cCod)


Static Function GetCliTes(cCliente,cLoja)
Local _cTes := ""

_cTes := POSICIONE("SA1",1,xFilial("SA1")+cCliente+cLoja,"A1_TESSAID")

Return(_cTes)



Static Function GetProTes(cProd) 
Local _cProd :=  ""

_cProd := POSICIONE("SB1",1,xFilial("SB1")+cProd,"B1_TS")

Return(_cProd) 