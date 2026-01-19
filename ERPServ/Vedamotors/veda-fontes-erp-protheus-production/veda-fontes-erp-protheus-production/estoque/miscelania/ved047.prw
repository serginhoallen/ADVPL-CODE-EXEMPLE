#INCLUDE "rwmake.ch"

User Function VED047
********************
_nCusto	:= 0.0000

@ 96, 009 TO 310, 592 DIALOG oDlg TITLE OemToAnsi('Acerto dos Custos Entrada')
@ 18, 006 TO 066, 287
@ 29, 015 SAY OemToAnsi('Este programa tem o objetivo de Acertar os Custos dos Saldos dos Produtos no SD1(itens NFE),') SIZE 268, 8
@ 38, 015 SAY OemToAnsi('SD3(Mov.Interno), SC2(Ordens de Producao).') SIZE 268, 8
@ 80, 224 BMPBUTTON TYPE 1 ACTION _EXEACECUS()// Substituido pelo assistente de conversao do AP5 IDE em 21/02/01 ==> 		@ 80, 224 BMPBUTTON TYPE 1 ACTION Execute(_EXEACESAL)
@ 80, 252 BMPBUTTON TYPE 2 ACTION Close(oDlg)
ACTIVATE DIALOG oDlg

Return

Static Function _EXEACECUS()
****************************
Close(oDlg)
Processa({|| _EXEACESD1()}, 'Acerto do SD1.')
Processa({|| _EXEACESD3()}, 'Acerto do SD3.')
Processa({|| _EXEACESC2()}, 'Acerto do SC2.')
Processa({|| _EXEACESD2()}, 'Acerto do SD2.')

Return

Static Function _EXEACESD1()
****************************
dbSelectArea("SD1")
dbSetOrder(1)
dbGoTop()

While !Eof()
	If subs(sd1->d1_cod,1,3) == "MOD"
		dbSelectArea("SD1")
		dbSkip()
		Loop
	Endif
	
	If sd1->d1_DTDIGIT > DDATABASE
		dbSelectArea("SD1")
		dbSkip()
		Loop
	EndIf
	
	IncProc('Corrigindo Produto: '+ SD1->D1_COD)
	
	dbSelectArea("SB5")
	dbSetOrder(1)
	dbGoTop()
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbGoTop()
	
	dbSelectArea("SB2")
	dbSetOrder(1)
	dbGoTop()
	
	_nCusto	:= 0.0000
	
	//  **************************************
	//  Busca custo nos saldos iniciais no SB9
	//  **************************************
	dbSelectArea("SB9")
	dbSetOrder(1)
	dbGoTop()
	IF dbSeek(xFilial("SB9")+SD1->D1_COD,.F.)
		If SB9->B9_DATA==CTOD("31/07/01")
			_nCusto	:= NoRound(sb9->b9_VINI1/SB9->B9_QINI,5)
		EndIf
	Endif
	//  ******************************************************************************
	//  Caso o custo nao for zero Busca custo no complemento produto preco 6 calculado
	//  ******************************************************************************
	If _nCusto == 0.00
		dbSelectArea("SB5")
		dbSetOrder(1)
		dbGoTop()
		IF dbSeek(xFilial("SB5")+SD1->D1_COD,.F.)
			_nCusto	:= NoRound(sb5->b5_prv6,5)
		EndIf
	EndIf
	
	// caso nao encontre o produto no SB5 busca custo standat no SB1
	If _nCusto == 0.00
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbGoTop()
		if dbSeek(xFilial("SB1")+SD1->D1_COD,.F.)
			_nCusto	:= NoRound(sb1->b1_CUSTD,5)
		EndIf
	EndIf
	
	//	caso nao encontre nada nas anteriores mantem o custo na movimentacao
	If _nCusto == 0.00
		_nCusto	:= NoRound(sd1->d1_custo,5)
	EndIf
	
	dbSelectArea("SD1")
	If SD1->D1_LOCAL >="AA"
		RecLock('SD1',.F.)
		SD1->D1_CUSTO	:= _nCusto * SD1->D1_QUANT
		SD1->D1_CUSTO2	:= 0.00
		MsUnLock('SD1')
		
		dbSelectArea("SB2")
		dbSetOrder(1)
		dbGoTop()
		IF dbSeek(xFilial("SB2")+SD1->D1_COD+SD1->D1_LOCAL,.F.)
			RecLock('SB2',.F.)
			SB2->B2_CM1 	:= _nCusto
			SB2->B2_VATU1	:= _nCusto * SB2->B2_qatu
			SB2->B2_VFIM1	:= _nCusto * SB2->B2_qatu
			MsUnLock('SB2')
		EndIf
	Endif
	dbSelectArea("SD1")
	dbSkip()
	Loop
EndDo
Return

Static Function _EXEACESD3()
****************************
dbSelectArea("SD3")
dbSetOrder(1)
dbGoTop()

While !Eof()
	If subs(sd3->d3_cod,1,3) == "MOD"
		dbSkip()
		Loop
	EndIf
	
	If sd3->d3_EMISSAO > DDATABASE
		dbSelectArea("SD3")
		dbSkip()
		Loop
	EndIf
	
	IncProc('Corrigindo Produto: '+ SD3->D3_COD)
	
	dbSelectArea("SB5")
	dbSetOrder(1)
	dbGoTop()
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbGoTop()
	
	_nCusto := 0.00
	
	dbSelectArea("SB9")
	dbSetOrder(1)
	dbGoTop()
	IF dbSeek(xFilial("SB9")+SD3->D3_COD,.F.)
		If SB9->B9_DATA==CTOD("31/07/01")
			_nCusto	:= NoRound(sb9->b9_VINI1/SB9->B9_QINI,5)
		EndIf
	Endif
	//  ******************************************************************************
	//  Caso o custo nao for zero Busca custo no complemento produto preco 6 calculado
	//  ******************************************************************************
	If _nCusto == 0.00
		dbSelectArea("SB5")
		dbSetOrder(1)
		dbGoTop()
		IF dbSeek(xFilial("SB5")+SD3->D3_COD,.F.)
			_nCusto	:= NoRound(sb5->b5_prv6,5)
		EndIf
	EndIf
	//caso nao encontre o produto no SB5 busca custo standat no SB1
	If _nCusto == 0.00
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbGoTop()
		if dbSeek(xFilial("SB1")+SD3->D3_COD,.F.)
			_nCusto	:= NoRound(sb1->b1_CUSTD,5)
		EndIf
	EndIf
	//	caso nao encontre nada nas anteriores mantem o custo na movimentacao
	If _nCusto == 0.00
		_nCusto	:= NoRound(sd3->d3_custo1,5)
	EndIf
	
	
	dbSelectArea("SD3")
	iF SD3->D3_LOCAL >= "AA"
		RecLock('SD3',.F.)
		SD3->D3_CUSTO1	:= _nCusto * sd3->d3_quant
		SD3->D3_CUSTO2	:= 0.00
		MsUnLock('SD3')
		
		dbSelectArea("SB2")
		dbSetOrder(1)
		dbGoTop()
		IF dbSeek(xFilial("SB2")+SD3->D3_COD+SD3->D3_LOCAL,.F.)
			RecLock('SB2',.F.)
			SB2->B2_CM1 	:= _nCusto
			SB2->B2_VATU1	:= _nCusto * SB2->B2_qatu
			SB2->B2_VFIM1	:= _nCusto * SB2->B2_qatu
			MsUnLock('SB2')
		EndIf
	Endif
	dbSelectArea("SD3")
	dbSkip()
	Loop
EndDo
Return

Static Function _EXEACESC2()
****************************
dbSelectArea("SC2")
dbSetOrder(1)
dbGoTop()

While !Eof()
	If subs(sc2->c2_produto,1,3) == "MOD"
		dbSelectArea("SC2")
		dbSkip()
		Loop
	EndIf
	
	If sc2->c2_DATRF > DDATABASE
		dbSelectArea("SC2")
		dbSkip()
		Loop
	EndIf
	
	IncProc('Corrigindo Produto: '+ SC2->C2_PRODUTO)
	
	dbSelectArea("SB5")
	dbSetOrder(1)
	dbGoTop()
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbGoTop()
	
	dbSelectArea("SB2")
	dbSetOrder(1)
	dbGoTop()
	
	_nCusto	:= 0.0000
	
	dbSelectArea("SB9")
	dbSetOrder(1)
	dbGoTop()
	IF dbSeek(xFilial("SB9")+Sc2->c2_produto,.F.)
		If SB9->B9_DATA==CTOD("31/07/01")
			_nCusto	:= NoRound(sb9->b9_VINI1/SB9->B9_QINI,5)
		EndIf
	Endif
	//  ******************************************************************************
	//  Caso o custo nao for zero Busca custo no complemento produto preco 6 calculado
	//  ******************************************************************************
	If _nCusto == 0.00
		dbSelectArea("SB5")
		dbSetOrder(1)
		dbGoTop()
		IF dbSeek(xFilial("SB5")+SC2->C2_PRODUTO,.F.)
			_nCusto	:= NoRound(sb5->b5_prv6,5)
		EndIf
	EndIf
	//	caso nao encontre o produto no SB5 busca custo standat no SB1
	If _nCusto == 0.00
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbGoTop()
		if dbSeek(xFilial("SB1")+SC2->C2_PRODUTO,.F.)
			_nCusto	:= NoRound(sb1->b1_CUSTD,5)
		EndIf
	EndIf
	// caso nao encontre nada nas anteriores mantem o custo na movimentacao
	If _nCusto == 0.00
		_nCusto	:= NoRound(sC2->C2_VATU1,5)
	EndIf
	
	dbSelectArea("SC2")
	If SC2->C2_LOCAL >= "AA"
		RecLock('SC2',.F.)
		SC2->C2_VATU1	:= _nCusto * SC2->C2_QUANT
		SC2->C2_VINI1 	:= _nCusto * SC2->C2_QUANT
		SC2->C2_VFIM1 	:= _nCusto * SC2->C2_QUANT
		MsUnLock('SC2')
		
		dbSelectArea("SB2")
		dbSetOrder(1)
		dbGoTop()
		IF dbSeek(xFilial("SB2")+SC2->C2_PRODUTO+SC2->C2_LOCAL,.F.)
			RecLock('SB2',.F.)
			SB2->B2_CM1 	:= _nCusto
			SB2->B2_VATU1	:= _nCusto * SB2->B2_qatu
			SB2->B2_VFIM1	:= _nCusto * SB2->B2_qatu
			MsUnLock('SB2')
		EndIf
	Endif
	dbSelectArea("SC2")
	dbSkip()
	Loop
EndDo
Return


Static Function _EXEACESD2()
****************************
dbSelectArea("SD2")
dbSetOrder(1)
dbGoTop()

While !Eof()
	If sd2->d2_EMISSAO > DDATABASE
		dbSelectArea("SD2")
		dbSkip()
		Loop
	EndIf
	
	IncProc('Corrigindo Produto: '+ SD2->D2_COD)
	
	dbSelectArea("SB5")
	dbSetOrder(1)
	dbGoTop()
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbGoTop()
	
	dbSelectArea("SB2")
	dbSetOrder(1)
	dbGoTop()
	
	_nCusto	:= 0.0000
	
	dbSelectArea("SB9")
	dbSetOrder(1)
	dbGoTop()
	IF dbSeek(xFilial("SB9")+SD2->D2_COD,.F.)
		If SB9->B9_DATA==CTOD("31/07/01").and.SB9->B9_LOCAL >= "AA"
			_nCusto	:= NoRound(sb9->b9_VINI1/SB9->B9_QINI,5)
		EndIf
	Endif
	//  ******************************************************************************
	//  Caso o custo nao for zero Busca custo no complemento produto preco 6 calculado
	//  ******************************************************************************
	If _nCusto == 0.00
		dbSelectArea("SB5")
		dbSetOrder(1)
		dbGoTop()
		IF dbSeek(xFilial("SB5")+SD2->D2_COD,.F.)
			_nCusto	:= NoRound(sb5->b5_prv6,5)
		EndIf
	EndIf
	//	caso nao encontre o produto no SB5 busca custo standat no SB1
	If _nCusto == 0.00
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbGoTop()
		if dbSeek(xFilial("SB1")+SD2->D2_COD,.F.)
			_nCusto	:= NoRound(sb1->b1_CUSTD,5)
		EndIf
	EndIf
	// 	caso nao encontre nada nas anteriores mantem o custo na movimentacao
	If _nCusto == 0.00
		_nCusto	:= NoRound(sC2->C2_VATU1,5)
	EndIf
	
	dbSelectArea("SD2")
	//	If SD2->D2_LOCAL >= "AA"
	RecLock('SD2',.F.)
	SD2->D2_CUSTO1	:= _nCusto * SD2->D2_QUANT
	MsUnLock('SD2')
	
	dbSelectArea("SB2")
	dbSetOrder(1)
	dbGoTop()
	IF dbSeek(xFilial("SB2")+SD2->D2_COD+SD2->D2_LOCAL,.F.)
		RecLock('SB2',.F.)
		SB2->B2_CM1 	:= _nCusto
		SB2->B2_VATU1	:= _nCusto * SB2->B2_qatu
		SB2->B2_VFIM1	:= _nCusto * SB2->B2_qatu
		MsUnLock('SB2')
	EndIf
	
	dbSelectArea("SD2")
	dbSkip()
	Loop
EndDo
Return
