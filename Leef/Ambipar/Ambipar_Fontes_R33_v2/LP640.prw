#INCLUDE "Protheus.ch"
#INCLUDE "Totvs.ch"

/*
Nome       			: LP640
Descricao           : Retornar as entidades contabeis do documento de origem
Ponto	   			: Executado nos campos de centro de custo, item contábil e classe de valor dos LP 640
Nota       			: -
Ambiente   			: SIGACTB/SIGACOM
Cliente				: Ambipar
Autor      			: Cleverson - Logithink
Data Criacao 		: 21/10/2020
Param. Pers 		: -
Campos Pers.		: -
N. Revisao			: -
Data Revisao		: -
Revisor				: -                 
Nota				: 
*/


User Function LP640 (_cPAR1)
	Local aSD2 := SD2->(GetArea())
	Local cRetorno 	:= ""
	_cPar1 := Upper(Alltrim(_cPar1)) // Tipo de Dado a ser retornado.
	Posicione("SD2",3,xFilial("SD2") + SD1->(D1_NFORI+D1_SERIORI+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEMORI),"")
	If _cPar1 == "CC" // Retorna Centro de Custo da NF original.
		cRetorno 	:= SD2->D2_CCUSTO
	ElseIf _cPar1 == "IT" // Retorna Item Contábil da NF original.
		cRetorno 	:= SD2->D2_ITEMCC
	ElseIf _cPar1 == "CL" // Retorna Classe de Valor da NF original.
		cRetorno 	:= SD2->D2_CLVL 
	EndIf
	SD2->(RestArea(aSD2))
Return cRetorno

