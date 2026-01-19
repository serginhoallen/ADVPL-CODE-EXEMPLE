//Atualiza o valor e baixa do cheque no contas a receber - baixa.

User Function WlCheque

_cBanco		:=	aCols[n][1]	// BANCO
_cAgencia	:=	aCols[n][2]	// AGENCIA
_cConta		:=	aCols[n][3]	// CONTA
_cCheque	:=	aCols[n][4]	// NUMERO DO CHEQUE
_nValorCh	:=	aCols[n][5]	// VALOR NOMINAL
_nValorBx	:=	aCols[n][6]	// VALOR DA BAIXA DO CHEQUE

dbSelectArea("SEF")
dbSetOrder(1)
dbSeek(xFilial("SEF")+_cBanco+_cAgencia+_cConta+_cCheque)

RecLock("SEF",.F.)
	SEF->EF_VALORBX	:=	_nValorBx
	SEF->EF_WLDTBX	:=	dDataBase
MsUnLock()

Return(NIl)

// Busca o Cliente e Devolve a Descricao do Nome Reduzido do Cliente

User Function WLCLIEST(cNat,AteData,nMoeda)

Local _cDescric:=""

dbSelectArea("SA1")
dbSeek(xFilial("SA1")+Alltrim(cNat))
_cDescric:= SA1->A1_EST
             
Return(_cDescric)

//=======================================================================================================

User Function WLCLIMUN(cNat,AteData,nMoeda)

Local _cDescric:=""

dbSelectArea("SA1")
dbSeek(xFilial("SA1")+Alltrim(cNat))
_cDescric:= SA1->A1_MUN
             
Return(_cDescric)

//=======================================================================================================

User Function WLCLIVEN(cNat,AteData,nMoeda)

Local _cDescric:=""

dbSelectArea("SA1")
dbSeek(xFilial("SA1")+Alltrim(cNat))
_cDescric:= SA1->A1_VEND
             
Return(_cDescric)

//=======================================================================================================

User Function WLCLITIP(cNat,AteData,nMoeda)

Local _cDescric:=""

dbSelectArea("SA1")
dbSeek(xFilial("SA1")+Alltrim(cNat))
_cDescric:= SA1->A1_TIPO
             
Return(_cDescric)

//=======================================================================================================

User Function WLCLIREGIAO(cNat,AteData,nMoeda)

Local _cDescric:=""

dbSelectArea("SA1")
dbSeek(xFilial("SA1")+Alltrim(cNat))
_cDescric:= SA1->A1_REGIAO
             
Return(_cDescric)

//=======================================================================================================

User Function WLCLIENTE(cNat,AteData,nMoeda)

Local _cDescric:=""

dbSelectArea("SA1")
dbSeek(xFilial("SA1")+Alltrim(cNat))
_cDescric:= SA1->A1_NREDUZ
             
Return(_cDescric)

//================================

User Function CVTOTAL(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SZ3")
dbSetOrder(1)
dbSeek("01"+AllTrim(cNat))

Dedata:=Firstday(Atedata)

While AllTrim(SZ3->Z3_TIPO) == AllTrim(cNat)
	If SZ3->Z3_DATA >= DeData .And. SZ3->Z3_DATA <= AteData
		_nValor += SZ3->Z3_VLRTOT
	EndIf
	dbSkip()
End

Return(_nValor)

dbSelectArea("SZ3")
dbSetOrder(1)
dbSeek("02"+AllTrim(cNat))

Dedata:=Firstday(Atedata)

While AllTrim(SZ3->Z3_TIPO) == AllTrim(cNat)
	If SZ3->Z3_DATA >= DeData .And. SZ3->Z3_DATA <= AteData
		_nValor += SZ3->Z3_VLRTOT
	EndIf
	dbSkip()
End

Return(_nValor)

dbSelectArea("SZ3")
dbSetOrder(1)
dbSeek("03"+AllTrim(cNat))

Dedata:=Firstday(Atedata)

While AllTrim(SZ3->Z3_TIPO) == AllTrim(cNat)
	If SZ3->Z3_DATA >= DeData .And. SZ3->Z3_DATA <= AteData
		_nValor += SZ3->Z3_VLRTOT
	EndIf
	dbSkip()
End

Return(_nValor)

//=============================TOPPER==========================================================================

User Function WLQTOPPER(cNat,AteData,nMoeda)

Local _nQuant:=0

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,5,1) == "T"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,5,1) == "T"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,5,1) == "T"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End


dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,5,1)=="T"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("01"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,5,1)=="T"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("02"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End
dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,5,1)=="T"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("03"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nQuant)

//====================FILME===================================================================================

User Function WLQFILME(cNat,AteData,nMoeda)

Local _nQuant:=0

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,2) $ "21,22,23,24,25"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,2) $ "21,22,23,24,25"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,2) $ "21,22,23,24,25"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,2) $ "21,22,23,24,25"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("01"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,2) $ "21,22,23,24,25"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("02"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End
dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,2) $ "21,22,23,24,25"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("03"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nQuant)


//====================PAPEL VEGETAL=================================================================================

User Function WQPAPVEG(cNat,AteData,nMoeda)

Local _nQuant:=0

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,2) $ "28"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,2) $ "28"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,2) $ "28"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,2) $ "28"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("01"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,2) $ "28"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("02"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End
dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,2) $ "28"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("03"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nQuant)

//====================LASER FILME===================================================================================

User Function WQLASFIL(cNat,AteData,nMoeda)

Local _nQuant:=0

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,2) $ "29"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,2) $ "29"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,2) $ "29"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,2) $ "29"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("01"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,2) $ "29"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("02"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End
dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,2) $ "29"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("03"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nQuant)

//====================BLANQUETA===================================================================================

User Function WLQBLANQUETA(cNat,AteData,nMoeda)

Local _nQuant:=0

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,1) $ "3"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,1) $ "3"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,1) $ "3"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,1) $ "3"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("01"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,1) $ "3"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("02"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End
dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,1) $ "3"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("03"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nQuant)

//====================QUIMICOS===================================================================================

User Function WLQQUIMICO(cNat,AteData,nMoeda)

Local _nQuant:=0

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,1) $ "5"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,1) $ "5"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,1) $ "5"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,1) $ "5"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("01"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,1) $ "5"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("02"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End
dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,1) $ "5"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("03"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nQuant)

//====================TINTAS===================================================================================

User Function WLQTINTA(cNat,AteData,nMoeda)

Local _nQuant:=0

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,1) $ "4"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,1) $ "4"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If Subs(SD2->D2_COD,1,1) $ "4"
		If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
			dbSelectArea("SF4")
			dbSeek(xFilial("SF4")+SD2->D2_TES)
			dbSelectArea("SD2")
			If SF4->F4_DUPLIC == "S"
				_nQuant:= SD2->D2_QUANT + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,1) $ "4"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("01"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,1) $ "4"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("02"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If Subs(SC6->C6_PRODUTO,1,1) $ "4"
		If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
			dbSelectArea("SC5")
			dbSeek("03"+SC6->C6_NUM)
			dbSelectArea("SC6")
			If AllTrim(SC5->C5_WLNATUR) $ "1007"
				_nQuant:= SC6->C6_QTDVEN + _nQuant
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nQuant)

//=======================================================================================================

User Function WLVENC2(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
			_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
			_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
			_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
		dbSelectArea("SC5")
		dbSeek("01"+SC6->C6_NUM)
		dbSelectArea("SC6")
		If AllTrim(SC5->C5_WLNATUR) $ "1007"
			If AllTrim(SC6->C6_PRODUTO) == "9999"
				_nValor += SC6->C6_VALOR
			Else
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
		dbSelectArea("SC5")
		dbSeek("02"+SC6->C6_NUM)
		dbSelectArea("SC6")
		If AllTrim(SC5->C5_WLNATUR) $ "1007"
			If AllTrim(SC6->C6_PRODUTO) == "9999"
				_nValor += SC6->C6_VALOR
			Else
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(5)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_CLI) == AllTrim(cNat)
	If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
		dbSelectArea("SC5")
		dbSeek("03"+SC6->C6_NUM)
		dbSelectArea("SC6")
		If AllTrim(SC5->C5_WLNATUR) $ "1007"
			If AllTrim(SC6->C6_PRODUTO) == "9999"
				_nValor += SC6->C6_VALOR
			Else
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida============================================================================================

User Function WLVENLIQ(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"
			_nValor:= SD2->D2_TOTAL + _nValor
		EndIf
	EndIf
	dbSkip()
End
             
dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"
			_nValor:= SD2->D2_TOTAL + _nValor
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"
			_nValor:= SD2->D2_TOTAL + _nValor
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Konita Matriz==============================================================================

User Function WVLMTKONITA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,5,1) =="K"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Topper Matriz==============================================================================

User Function WVLMTTOPPER(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,5,1) =="T"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End
             
Return(_nValor)

//=========Venda Liquida Filme Matriz=====================================================================================

User Function WVLMTFILME(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,2) $"21,22,23,24,25"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)


//=========Venda Liquida PAPEL VEGETAL=====================================================================================

User Function WVLMTPAPVE(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,2) $ "28"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)
//=========Venda Liquida Laser Filme Matriz=====================================================================================

User Function WVLMTLASFI(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,2) $ "29"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Blanqueta Matriz=====================================================================================

User Function WVLMTBLANQUETA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,1) =="3"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Tinta Matriz=====================================================================================

User Function WVLMTTINTA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,1) =="4"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Quimico Matriz=====================================================================================

User Function WVLMTQUIMICO(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,1) =="5"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 Konita Matriz================================================================================

User Function WC2MTKONITA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,5,1) =="K"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "01"
		If Subs(SC6->C6_PRODUTO,5,1) =="K"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek(xFilial("SC5")+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 Topper Matriz================================================================================

User Function WC2MTTOPPER(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,5,1) =="T"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "01"
		If Subs(SC6->C6_PRODUTO,5,1) =="T"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek(xFilial("SC5")+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 FILME Matriz================================================================================

User Function WC2MTFILME(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,2) $ "21,22,23,24,25"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "01"
		If Subs(SC6->C6_PRODUTO,1,2) $ "21,22,23,24,25"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek(xFilial("SC5")+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 PAPEL VEGETAL Matriz================================================================================

User Function WC2MTPAPVE(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,2) $ "28"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "01"
		If Subs(SC6->C6_PRODUTO,1,2) $ "28"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek(xFilial("SC5")+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)
//============Venda C2 LASE FILME Matriz================================================================================

User Function WC2MTLASFI(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,2) $ "29"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "01"
		If Subs(SC6->C6_PRODUTO,1,2) $ "29"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek(xFilial("SC5")+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 BLANQUETA Matriz================================================================================

User Function WC2MTBLANQUETA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,1) =="3"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "01"
		If Subs(SC6->C6_PRODUTO,1,1) =="3"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek(xFilial("SC5")+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 TINTA Matriz================================================================================

User Function WC2MTTINTA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,1) =="4"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "01"
		If Subs(SC6->C6_PRODUTO,1,1) =="4"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek(xFilial("SC5")+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 QUIMICO Matriz================================================================================

User Function WC2MTQUIMICO(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "01"
		If Subs(SD2->D2_COD,1,1) =="5"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("01")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "01"
		If Subs(SC6->C6_PRODUTO,1,1) =="5"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek(xFilial("SC5")+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=============================================================================================================

User Function WLVENIPI(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"
			_nValor:= SD2->D2_VALIPI + _nValor
		EndIf
	EndIf
	dbSkip()
End
             
dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"
			_nValor:= SD2->D2_VALIPI + _nValor
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"
			_nValor:= SD2->D2_VALIPI + _nValor
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//===========================================================================================================

User Function WLVENICMS(cNat,AteData,nMoeda)

Local _nValor:=0
Local _cCodigo:=""

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"
			_nValor:= SD2->D2_VALICM + _nValor
		EndIf
	EndIf
	dbSkip()
End
             
dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"
			_nValor:= SD2->D2_VALICM + _nValor
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(9)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_CLIENTE) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"
			_nValor:= SD2->D2_VALICM + _nValor
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=============================================================================================================

User Function WLQTDPROD(cNat,AteData,nMoeda)

Local _nQuant:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_COD) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"   //SD2->D2_TES $ "501502503"
			_nQuant:= SD2->D2_QUANT + _nQuant
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_COD) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"   //SD2->D2_TES $ "501502503"
			_nQuant:= SD2->D2_QUANT + _nQuant
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SD2->D2_COD) == AllTrim(cNat)
	If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
		dbSelectArea("SF4")
		dbSeek(xFilial("SF4")+SD2->D2_TES)
		dbSelectArea("SD2")
		If SF4->F4_DUPLIC == "S"   //SD2->D2_TES $ "501502503"
			_nQuant:= SD2->D2_QUANT + _nQuant
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(2)
dbSeek("01"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_PRODUTO) == AllTrim(cNat)
	If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
		dbSelectArea("SC5")
		dbSeek(xFilial("SC5")+SC6->C6_NUM)
		dbSelectArea("SC6")
		If AllTrim(SC5->C5_WLNATUR) $ "1007"
			_nQuant:= SC6->C6_QTDVEN + _nQuant
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(2)
dbSeek("02"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_PRODUTO) == AllTrim(cNat)
	If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
		dbSelectArea("SC5")
		dbSeek(xFilial("SC5")+SC6->C6_NUM)
		dbSelectArea("SC6")
		If AllTrim(SC5->C5_WLNATUR) $ "1007"
			_nQuant:= SC6->C6_QTDVEN + _nQuant
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(2)
dbSeek("03"+Alltrim(cNat))
Dedata:=Firstday(Atedata)
While AllTrim(SC6->C6_PRODUTO) == AllTrim(cNat)
	If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
		dbSelectArea("SC5")
		dbSeek(xFilial("SC5")+SC6->C6_NUM)
		dbSelectArea("SC6")
		If AllTrim(SC5->C5_WLNATUR) $ "1007"
			_nQuant:= SC6->C6_QTDVEN + _nQuant
		EndIf
	EndIf
	dbSkip()
End

Return(_nQuant)

//=========Venda Liquida Konita RS==============================================================================

User Function WVLRSKONITA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,5,1) =="K"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Topper RS==============================================================================

User Function WVLRSTOPPER(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,5,1) =="T"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End
             
Return(_nValor)

//=========Venda Liquida Filme RS=====================================================================================

User Function WVLRSFILME(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,2) $ "21,22,23,24,25"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida PAPEL VEGETAL RS=====================================================================================

User Function WVLRSPAPVE(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,2) $ "28"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida LASER Filme RS=====================================================================================

User Function WVLRSLASFI(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,2) $ "29"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Blanqueta RS=====================================================================================

User Function WVLRSBLANQUETA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,1) =="3"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Tinta RS=====================================================================================

User Function WVLRSTINTA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,1) =="4"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Quimico RS=====================================================================================

User Function WVLRSQUIMICO(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbGoTop()

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,1) =="5"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 Konita RS================================================================================

User Function WC2RSKONITA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,5,1) =="K"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "02"
		If Subs(SC6->C6_PRODUTO,5,1) =="K"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("02"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 Topper RS================================================================================

User Function WC2RSTOPPER(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,5,1) =="T"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "02"
		If Subs(SC6->C6_PRODUTO,5,1) =="T"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("02"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 FILME RS================================================================================

User Function WC2RSFILME(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,2) $ "21,22,23,24,25"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "02"
		If Subs(SC6->C6_PRODUTO,1,2) $ "21,22,23,24,25"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("02"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 PAPEL VEGETAL RS================================================================================

User Function WC2RSPAPVE(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,2) $ "28"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "02"
		If Subs(SC6->C6_PRODUTO,1,2) $ "28"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("02"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 LASER FILME RS================================================================================

User Function WC2RSLASFI(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,2) $ "29"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "02"
		If Subs(SC6->C6_PRODUTO,1,2) $ "29"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("02"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 BLANQUETA RS================================================================================

User Function WC2RSBLANQUETA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,1) =="3"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "02"
		If Subs(SC6->C6_PRODUTO,1,1) =="3"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("02"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 TINTA RS================================================================================

User Function WC2RSTINTA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,1) =="4"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "02"
		If Subs(SC6->C6_PRODUTO,1,1) =="4"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("02"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 QUIMICO RS================================================================================

User Function WC2RSQUIMICO(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "02"
		If Subs(SD2->D2_COD,1,1) =="5"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("02")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "02"
		If Subs(SC6->C6_PRODUTO,1,1) =="5"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("02"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Konita PR==============================================================================

User Function WVLPRKONITA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,5,1) =="K"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Topper PR==============================================================================

User Function WVLPRTOPPER(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,5,1) =="T"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Filme PR=====================================================================================

User Function WVLPRFILME(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,2) $ "21,22,23,24,25"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida PAPEL VEGETAL PR=====================================================================================

User Function WVLPRPAPVE(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,2) $ "28"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Filme PR=====================================================================================

User Function WVLPRLASFI(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,2) $ "29"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Blanqueta PR=====================================================================================

User Function WVLPRBLANQUETA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,1) =="3"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Tinta PR=====================================================================================

User Function WVLPRTINTA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,1) =="4"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=========Venda Liquida Quimico PR=====================================================================================

User Function WVLPRQUIMICO(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")

Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,1) =="5"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				dbSelectArea("SF4")
				dbSeek(xFilial("SF4")+SD2->D2_TES)
				dbSelectArea("SD2")
				If SF4->F4_DUPLIC == "S"
					_nValor += SD2->D2_TOTAL
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 Konita PR================================================================================

User Function WC2PRKONITA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,5,1) =="K"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "03"
		If Subs(SC6->C6_PRODUTO,5,1) =="K"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("03"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 Topper PR================================================================================

User Function WC2PRTOPPER(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,5,1) =="T"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "03"
		If Subs(SC6->C6_PRODUTO,5,1) =="T"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("03"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 FILME PR================================================================================

User Function WC2PRFILME(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,2) $ "21,22,23,24,25"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "03"
		If Subs(SC6->C6_PRODUTO,1,2) $ "21,22,23,24,25"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("03"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 PAPEL VEGETAL PR================================================================================

User Function WC2PRPAPVE(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,2) $ "28"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "03"
		If Subs(SC6->C6_PRODUTO,1,2) $ "28"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("03"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 LASER FILME PR================================================================================

User Function WC2PRLASFI(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,2) $ "29"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "03"
		If Subs(SC6->C6_PRODUTO,1,2) $ "29"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("03"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf

			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 BLANQUETA PR================================================================================

User Function WC2PRBLANQUETA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,1) =="3"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "03"
		If Subs(SC6->C6_PRODUTO,1,1) =="3"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("03"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 TINTA PR================================================================================

User Function WC2PRTINTA(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,1) =="4"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "03"
		If Subs(SC6->C6_PRODUTO,1,1) =="4"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("03"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//============Venda C2 QUIMICO PR================================================================================

User Function WC2PRQUIMICO(cNat,AteData,nMoeda)

Local _nValor:=0

dbSelectArea("SD2")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SD2->D2_FILIAL == "03"
		If Subs(SD2->D2_COD,1,1) =="5"
			If SD2->D2_EMISSAO >= DeData .And. SD2->D2_EMISSAO <= AteData
				If AllTrim(SD2->D2_WLNATUR) $ "1002/1003/1005/1006"
					_nValor += (SD2->D2_TOTAL+SD2->D2_VALIPI)
				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek("03")
Dedata:=Firstday(Atedata)
While !Eof()
	If SC6->C6_FILIAL == "03"
		If Subs(SC6->C6_PRODUTO,1,1) =="5"
			If SC6->C6_ENTREG >= DeData .And. SC6->C6_ENTREG <= AteData
				dbSelectArea("SC5")
				dbSeek("03"+SC6->C6_NUM)
				dbSelectArea("SC6")
				If AllTrim(SC5->C5_WLNATUR) $ "1007"
				dbSelectArea("SB1")
				dbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
				dbSelectArea("SC6")
				If Subs(SC6->C6_PRODUTO,1,1)=="1"
					If SC6->C6_ENTREG <= CTOD("08/05/06")
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*5)/100) + _nValor
					Else
						_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
					EndIf
				Else
					_nValor := SC6->C6_VALOR + ((SC6->C6_VALOR*SB1->B1_IPI)/100) + _nValor
				EndIf

				EndIf
			EndIf
		EndIf
	EndIf
	dbSkip()
End

Return(_nValor)

//=====================Controle de Despesas por Natureza============================================================

User Function WDEPNAT(cNat,AteData,nMoeda)

Local _nQuant:=0

dbSelectArea("SE5")
dbSetOrder(4)
dbSeek(xFilial("SE5")+cNat)

Dedata:=Firstday(Atedata)

While AllTrim(SE5->E5_NATUREZ) == AllTrim(cNat)
	If SE5->E5_DATA >= DeData .And. SE5->E5_DATA <= AteData
		If SE5->E5_RECPAG == "P"
			_nQuant += SE5->E5_VALOR
		EndIf
	EndIf
	dbSkip()
	If Eof()
		Exit
	EndIf
End

Return(_nQuant)

//----------------Rotina de calculo do financeiro para a Planilha de Fluxo---------------------------------------

User Function WRECEB(cNat,AteData,nMoeda)

Local _nReceb:= 0

dbSelectArea("SE5")
dbGoTop()

Dedata:=Firstday(Atedata)

While !Eof()
	If SE5->E5_RECPAG == "R"
		If SE5->E5_DATA >= DeData .And. SE5->E5_DATA <= AteData
			_nReceb += SE5->E5_VALOR
		EndIf
	EndIf
	dbSkip()
End

Return(_nReceb)

User Function WFORNEC(cNat,AteData,nMoeda)

Local _nFornec:= 0

dbSelectArea("SE2")
dbGoTop()

Dedata:=Firstday(Atedata)

While !Eof()
	If SE2->E2_EMISSAO >= DeData .And. SE2->E2_EMISSAO <= AteData
		_nFornec += SE2->E2_VALOR
	EndIf
	dbSkip()
End

Return(_nFornec)

User Function WPGTO(cNat,AteData,nMoeda)

Local _nPgto:= 0

dbSelectArea("SE5")
dbGoTop()

Dedata:=Firstday(Atedata)

While !Eof()
	If SE5->E5_RECPAG == "P"
		If SE5->E5_DATA >= DeData .And. SE5->E5_DATA <= AteData
			_nPgto += SE5->E5_VALOR
		EndIf
	EndIf
	dbSkip()
End

Return(_nPgto)
