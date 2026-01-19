/*
Funcao		==	CVPRCORC
Autor		==	Alexandre Antunes de Lima
Data		==	26.04.2004
Descricao	==	Programa carrega tabela de preco no orcamento.
*/

#Include "RwMake.Ch"

User Function CVPRCORC

Local _nTabPrec:=0
Local _nMoeda:=0

dbSelectArea("SZD")
dbSeek(xFilial("SZD")+M->CJ_CLIENTE+M->CJ_LOJA)
While M->CJ_CLIENTE+M->CJ_LOJA == SZD->ZD_CLIENTE+SZD->ZD_LOJA
	If M->CK_PRODUTO == SZD->ZD_CODPROD .And. SZD->ZD_DTAENT == CTOD("  /  /    ")
		If SZD->ZD_MOEDA == 2
			_nTabPrec:=SZD->ZD_QUANT
			dbSelectArea("SM2")
			dbSeek(dDataBase)
			If !Eof()
				_nTabPrec:=_nTabPrec * SM2->M2_MOEDA2
			EndIf
		Else
			_nTabPrec:=SZD->ZD_QUANT
		EndIf
	EndIf
	dbSkip()
	If Eof()
		Exit
	EndIf
End
Return(_nTabPrec)