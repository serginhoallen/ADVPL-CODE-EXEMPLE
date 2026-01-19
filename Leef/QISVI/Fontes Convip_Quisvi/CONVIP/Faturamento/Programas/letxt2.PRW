#include "rwmake.ch"

User Function TXTDBF()
Local cArq := ""
/*
±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TXTDBF ³ Autor ³ Alexandre A. Lima      ³ Data ³ 07/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ PROGRAMA que importa o arquivo TXT da Azaleia para P.Venda³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/

//Cabecalho do Pedido de Vendas
_dEMISSAO	:=	""
_cMENNOTA	:=	""

//Itens do Pedido de Vendas

_cPRODUTOSc6	:= {}
_cUMSc6			:= {}
_nQTDVENSc6		:= {}
_nPRCVENSc6		:= {}
_dENTREGSc6		:= {}
_cPEDCLISc6		:= {}
_cDESCRISc6		:= {}

cArq    := cGetFile()

ft_fuse(cArq)

While ! ft_feof()

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Neste momento, ja temos uma linha lida. Gravamos os valores ³
    //³ obtidos retirando-os da linha lida.                         ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
     cBuff := ft_freadln()
     _cCnpj	:=	Subs(cBuff,01,14)					// CNPJ do Cliente
	AADD(_cPEDCLISc6,Subs(cBuff,15,10))				// Numero do Pedido do Cliente
     _cSeq	:=	Subs(cBuff,25,02)
     _cPlano:=	Subs(cBuff,27,06)					// Plano da Fabrica Azaleia
	_dEMISSAO	:=	Stod(Subs(cBuff,33,08))			// Data de Emissao do Pedido de Vendas
     _cTOper:=	Subs(cBuff,41,01)
	AADD(_dENTREGSc6,Stod(Subs(cBuff,42,08)))		// Data de Entrega do Produto
     _cLocEn:=	Subs(cBuff,50,02)
     _cFabri:=	Subs(cBuff,52,04)					// Fabrica Azaleia
	AADD(_cPRODUTOSc6,Subs(cBuff,56,15))			// Codigo do Produto da Azaleia
	AADD(_nQTDVENSc6,Val(Subs(cBuff,71,09))/1000)	// Qtd de Vendas
	AADD(_cUMSc6,Subs(cBuff,80,03))					// Unidade de Medida
     _nIcms	:=	Val(Subs(cBuff,83,03))
	AADD(_nPRCVENSc6,Val(Subs(cBuff,86,14))/10000)	// Preco Unitario do Produto
     _cMoeda:=	Subs(cBuff,100,03)
     _cCondP:=	Subs(cBuff,103,15)
     _cDraBa:=	Subs(cBuff,118,01)
     _cUsoCl:=	Subs(cBuff,119,20)
	_cMENNOTA	:=	Subs(cBuff,139,60)				// Mensagem da Nota Fiscal
     _cCnpjF:=	Subs(cBuff,199,14)
     _cReser:=	Subs(cBuff,213,44)
//     alert(cBuff)
     ft_fskip()
End

For I:=1 to Len(_cProdutoSc6)
	dbSelectArea("SB1")
	dbSetOrder(9)
	dbSeek(xFilial("SB1")+_cProdutoSc6[I])
	If Eof()
		Alert("Nao existe este produto Azaleia no Sistema "+_cProdutoSc6[I])
		Return
	EndIf
Next

dbSelectArea("SA1")
dbSetOrder(3)
dbSeek(xFilial("SA1")+_cCnpj)

_cNumPed:= getsxenum("SC5")
confirmsx8()
If empty(_cNumPed)
	dbSelectArea("SC5")
	dbSetOrder(1)
	dbseek(strzero(val(xFilial("SC5"))+1,2),.t.)
	dbskip(-1)
	If _cNumPed < C5_NUM
		ALERT("SX8 com problemas. Avise Administrador do Sistema")
		return
	Endif
Endif

dbSelectArea("SC5")

RecLock("SC5",.T.)
	SC5->C5_FILIAL	:= xFilial("SC5")
	SC5->C5_NUM		:= _cNumPed
	SC5->C5_TIPO	:= "N"
	SC5->C5_CLIENTE	:= SA1->A1_COD
	SC5->C5_LOJACLI	:= SA1->A1_LOJA
	SC5->C5_LOJAENT	:= SA1->A1_LOJA
	SC5->C5_TRANSP	:= ""
	SC5->C5_TIPOCLI	:= SA1->A1_TIPO
	SC5->C5_CONDPAG	:= ""
	SC5->C5_TABELA	:= "1"
	SC5->C5_VEND1	:= SA1->A1_VEND
	SC5->C5_COMIS1	:= 0
	SC5->C5_EMISSAO	:= _dEmissao
	SC5->C5_TPFRETE	:= "F"
	SC5->C5_MOEDA	:= 1
	SC5->C5_MENNOTA	:= _cMENNOTA
MsUnLock()

dbSelectArea("SC6")

_nItem	:=	1
I:=1
For I:=1 to Len(_cProdutoSc6)
	dbSelectArea("SB1")
	dbSetOrder(9)
	dbSeek(xFilial("SB1")+_cProdutoSc6[I])
	dbSelectArea("SC6")
	RecLock("SC6",.T.)
		SC6->C6_FILIAL	:=	xFilial("SC6")
		SC6->C6_ITEM	:=	StrZero(_nItem,2)
		SC6->C6_PRODUTO	:=	SB1->B1_COD
		SC6->C6_UM		:=	"KG"
		SC6->C6_QTDVEN	:=	_nQTDVENSc6[I]
		SC6->C6_PRCVEN	:=	_nPRCVENSc6[I]
		SC6->C6_Valor	:=	_nQtdVenSc6[I] * _nPrcVenSc6[I]
		SC6->C6_TES		:=	""
		SC6->C6_LOCAL	:=	"01"
		SC6->C6_CF		:=	""
		SC6->C6_CLI		:=	SA1->A1_COD
		SC6->C6_ENTREG	:=	_dENTREGSc6[I]
		SC6->C6_LOJA	:=	SA1->A1_LOJA
		SC6->C6_NUM		:=	_cNumPed
		SC6->c6_PEDCLI	:=	_cPEDCLISc6[I]
		SC6->C6_DESCRI	:=	SB1->B1_DESC
		SC6->C6_PRUNIT	:=	_nPrcVenSc6[I]
		SC6->C6_CVPLANO	:=	_cPlano
		SC6->C6_CVFABRI	:=	_cFabri
	MsUnLock()
	_nItem += 1
Next

ft_fuse()

Return