/*
Funcao		==	CpCodCli
Autor		==	Alexandre Antunes de Lima
Data		==	07.11.03
Descricao	==	Programa carrega tabela de preco no pedido de vendas.
*/

#Include "RwMake.Ch"

User Function ConvPrec

Local _nTabPrec:=0
Local _nMoeda:=0
_cOk:="S"
dbSelectArea("SZD")
dbSetOrder(1)
dbSeek(xFilial("SZD")+M->C5_CLIENTE+M->C5_LOJACLI)
While M->C5_CLIENTE+M->C5_LOJACLI == SZD->ZD_CLIENTE+SZD->ZD_LOJA
	If M->C6_PRODUTO == SZD->ZD_CODPROD
		If dDataBase >= SZD->ZD_DTAENT
			_nTabPrec:=SZD->ZD_QUANT
			_nMoeda:=SZD->ZD_MOEDA
			If dDataBase <= SZD->ZD_DTFVIGE
				_cOK:="S"
			ElseIf !Empty(SZD->ZD_DTFVIGE)
				_cOK:="N"
			EndIf
		EndIf
	EndIf
	dbSkip()
	If Eof()
		Exit
	EndIf
End
If _cOK == "N"
	Alert("Atencao, Preco fora da Data de Vigencia...",5)
EndIf
If M->C5_MOEDA == 1 .And. _nMoeda == 2
	Alert("Atencao, Moeda do Pedido Diferente da Tabela de Preco",5)
	dbSelectArea("SM2")
	dbSeek(dDataBase)
	If !Eof()
		_nTabPrec:=_nTabPrec * SM2->M2_MOEDA2
	EndIf
EndIf
If M->C5_MOEDA == 1 .And. _nMoeda == 4
	Alert("Atencao, Moeda do Pedido Diferente da Tabela de Preco",5)
	dbSelectArea("SM2")
	dbSeek(dDataBase)
	If !Eof()
		_nTabPrec:=_nTabPrec * SM2->M2_MOEDA4
	EndIf
EndIf

If M->C5_MOEDA == 2 .And. _nMoeda == 1
	Alert("Atencao, Moeda do Pedido Diferente da Tabela de Preco",5)
	dbSelectArea("SM2")
	dbSeek(dDataBase)
	If !Eof()
		_nTabPrec:=_nTabPrec / SM2->M2_MOEDA2
	EndIf
EndIf
If M->C5_MOEDA == 4 .And. _nMoeda == 1
	Alert("Atencao, Moeda do Pedido Diferente da Tabela de Preco",5)
	dbSelectArea("SM2")
	dbSeek(dDataBase)
	If !Eof()
		_nTabPrec:=_nTabPrec / SM2->M2_MOEDA4
	EndIf
EndIf

Return(_nTabPrec)