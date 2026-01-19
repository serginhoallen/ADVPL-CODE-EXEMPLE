#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFB101FIN บAutor ณClaudio H. Ferreira	   ณData ณ  28/10/15  บฑฑ
ฑฑณUnidade   ณ TRS              ณ Contato ณclaudio.henrique@totvs.com.br  ณฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao de Fatura CR na integraco                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao                                                  บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

user function FB101FIN(aDados)
Local _aSE2 := {}
Local _lRet := .T.
Local _l	:= 0
Local nValOri	:= _nValTot
Local nValSom	:= 0
Local nParc		:= len(aDados)
Local nValTit	:= 0
Private cErro     := ""
lMsHelpAuto := .F.
lMsErroAuto := .F.



For _l := 1 to len(aDados)

	_aSE2 := {}
	AADD(_aSE2,{"E2_FILIAL",	xFilial("SE1"),NIL})
	AADD(_aSE2,{"E2_PREFIXO",	aDados[_l,1],NIL})
	AADD(_aSE2,{"E2_NUM",		aDados[_l,2],NIL})
	AADD(_aSE2,{"E2_PARCELA",	aDados[_l,3],NIL})
	AADD(_aSE2,{"E2_TIPO",		aDados[_l,4],NIL})
	AADD(_aSE2,{"E2_FORNECE",	aDados[_l,5],NIL})
	AADD(_aSE2,{"E2_LOJA",		aDados[_l,6],NIL})
	AADD(_aSE2,{"E2_EMISSAO",	aDados[_l,7],NIL})
	AADD(_aSE2,{"E2_VALOR",		aDados[_l,8],NIL})
	AADD(_aSE2,{"E2_VENCTO",	aDados[_l,9],NIL})
	AADD(_aSE2,{"E2_NATUREZ",	aDados[_l,10],NIL})

	AADD(_aSE2,{"E2_FLAGFAT","S",NIL})
	AADD(_aSE2,{"E2_FATURA","NOTFAT",NIL})
	AADD(_aSE2,{"E2_ORIGEM","FINA290",NIL})	// Grava como FINA290 para que o sistema bloqueie a exclusao do titulo automaticamente.

	_aSE2:= aClone(u_OrdAuto(_aSE2))

	lMsHelpAuto := .F.
	lMsErroAuto := .F.

	DbSelectArea("SE2")
	MsExecAuto({|x, y| FINA050(x, y)}, _aSE2, 3)
	if lMsErroAuto
		MostraErro("\LogIntg\","FB101FIN.txt")
		//MostraErro()
		_lRet := .F.
	Endif
	if !_lRet
		EXIT
	Endif

Next _l



Return _lRet
