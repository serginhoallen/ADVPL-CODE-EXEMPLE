#INCLUDE "RWMAKE.CH"
#INCLUDE "MATR110.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"

Static aTamSxg

//Funcao	==	MATR110
//Autor		==	Alexandre Antunes de Lima
//Data		==	23 de janeiro de 2004
//Descricao	==	Emissao do Pedido de Compras
//Uso		==	Generico
//ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.
//PROGRAMADOR	==	DATA	==	BOPS	==	MOTIVO DA ALTERACAO
//-------------------------------------------------------------

User Function MATR110S()

LOCAL wnrel		:= "MATR110"
LOCAL cDesc1	:= "Emissao dos pedidos de compras ou autorizacoes de entrega"
LOCAL cDesc2	:= "cadastradados e que ainda nao foram impressos"
LOCAL cDesc3	:= " "
LOCAL cString	:= "SC7"

PRIVATE nReg        := Nil
PRIVATE lAuto		:= (nReg!=Nil)
PRIVATE Tamanho		:= "M"
PRIVATE titulo	 	:= "Emissao dos Pedidos de Compras ou Autorizacoes de Entrega"
PRIVATE aReturn 	:= {"Zebrado", 1,"Administracao", 2, 2, 1, "",0 }
PRIVATE nomeprog	:="MATR110"
PRIVATE nLastKey	:= 0
PRIVATE nBegin		:= 0
PRIVATE aLinha		:= {}
PRIVATE aSenhas		:= {}
PRIVATE aUsuarios	:= {}
PRIVATE M_PAG	:= 1

If Type("lPedido") != "L"
	lPedido := .F.
Endif

//Variaveis utilizadas para parametros
//mv_par01		==	Do Pedido
//mv_par02		==	Ate o Pedido
//mv_par03		==	A partir da data de emissao
//mv_par04		==	Ate a data de emissao
//mv_par05		==	Somente os Novos
//mv_par06		==	Campo Descricao do Produto
//mv_par07		==	Unidade de Medida:Primaria ou Secund.
//mv_par08		==	Imprime ? Pedido Compra ou Aut. Entreg
//mv_par09		==	Numero de vias
//mv_par10		==	Pedidos ? Liberados Bloqueados Ambos
//mv_par11		==	Impr. SC's Firmes, Previstas ou Ambas
//mv_par12		==	Qual a Moeda ?

//AjustaSX1()
Pergunte("MTR110",.F.)

wnrel:=SetPrint(cString,wnrel,If(lAuto,Nil,"MTR110"),@Titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho,,!lAuto)

If nLastKey == 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter to
	Return
Endif

//Verif. conteudo da variavel C. Custo (004)

aTamSXG  := If(aTamSXG  == NIL, TamSXG("004"), aTamSXG)

If lAuto
	mv_par08 := SC7->C7_TIPO
EndIf

If lPedido
	mv_par12 := SC7->C7_MOEDA
Endif

If mv_par08 == 1
	RptStatus({|lEnd| C110PC(@lEnd,wnRel,cString,nReg)},titulo)
Else
	RptStatus({|lEnd| C110AE(@lEnd,wnRel,cString,nReg)},titulo)
EndIf

lPedido := .F.

Return


//Funcao	==	C110PC
//Autor		==	Alexandre Antunes de Lima
//Data		==	23 de janeiro de 2004.
//Descricao	==	Chamada do Relatorio
//Uso		==	MATR110

Static Function C110PC(lEnd,WnRel,cString,nReg)

Local nReem
Local nOrder
Local cCondBus
Local nSavRec
Local i := 0 
Local aSavRec := {}
Local ncw := 0
Private cCGCPict, cCepPict

//Definir as pictures

cCepPict:=PesqPict("SA2","A2_CEP")
cCGCPict:=PesqPict("SA2","A2_CGC")

limite   := 132
li       := 80
nDescProd:= 0
nTotal   := 0
NumPed   := Space(6)
_adriver:=Readdriver()
If lAuto
	dbSelectArea("SC7")
	dbGoto(nReg)
	SetRegua(1)
	mv_par01 := C7_NUM
	mv_par02 := C7_NUM
	mv_par03 := C7_EMISSAO
	mv_par04 := C7_EMISSAO
	mv_par05 := 2
	mv_par08 := C7_TIPO
	mv_par09 := 1
	mv_par10 := 3
	mv_par11 := 3
EndIf

If ( cPaisLoc$"ARG|POR|EUA" )
	cCondBus	:=	"1"+strzero(val(mv_par01),6)
	nOrder	:=	10
	nTipo		:= 1
Else
	cCondBus	:=mv_par01
	nOrder	:=	1
EndIf

dbSelectArea("SC7")
dbSetOrder(nOrder)
SetRegua(RecCount())
dbSeek(xFilial("SC7")+cCondBus,.T.)

//Faz manualmente porque nao chama a funcao Cabec()

@ 0,0 PSay AvalImp(Limite)

While !Eof() .And. C7_FILIAL = xFilial("SC7") .And. C7_NUM >= mv_par01 .And. ;
	C7_NUM <= mv_par02
	
	//Cria as variaveis para armazenar os valores do pedido

	nOrdem   := 1
	nReem    := 0
	cObs01   := " "
	cObs02   := " "
	cObs03   := " "
	cObs04   := " "
	
	If C7_EMITIDO == "S" .And. mv_par05 == 1
		dbSkip()
		Loop
	Endif
	If (C7_CONAPRO == "B" .And. mv_par10 == 1) .Or.;
		(C7_CONAPRO != "B" .And. mv_par10 == 2)
		dbSkip()
		Loop
	Endif
	If (C7_EMISSAO < mv_par03) .Or. (C7_EMISSAO > mv_par04)
		dbSkip()
		Loop
	Endif
	If C7_TIPO == 2
		dbSkip()
		Loop
	EndIf
	
	//Filtra Tipo de SCs Firmes ou Previstas

	If !MtrAValOP(mv_par11, 'SC7')
		dbSkip()
		Loop
	EndIf
	
	MaFisEnd()
	R110FIniPC(SC7->C7_NUM,,,'')
	
	For ncw := 1 To mv_par09		// Imprime o numero de vias informadas
		
		ImpCabec(ncw)
		
		nTotal   := 0
		nDescProd:= 0
		nReem    := SC7->C7_QTDREEM + 1
		nSavRec  := SC7->(Recno())
		NumPed   := SC7->C7_NUM
		
		While !Eof() .And. C7_FILIAL = xFilial("SC7") .And. C7_NUM == NumPed
			
			If Ascan(aSavRec,Recno()) == 0		// Guardo recno p/gravacao
				AADD(aSavRec,Recno())
			Endif
			If lEnd
				@PROW()+1,001 PSAY "CANCELADO PELO OPERADOR"
				Goto Bottom
				Exit
			Endif
			
			IncRegua()
			
			//Verifica se havera salto de formulario

			If li > 56
				nOrdem++
				ImpRodape()			// Imprime rodape do formulario e salta para a proxima folha
				ImpCabec(ncw)
			Endif
			
			li++
			
			@ li,001 PSAY "|"
			@ li,002 PSAY C7_ITEM  		Picture PesqPict("SC7","c7_item")
			@ li,005 PSAY "|"
			@ li,006 PSAY C7_PRODUTO	Picture PesqPict("SC7","c7_produto")

			//Pesquisa Descricao do Produto

			ImpProd()
			
			If SC7->C7_DESC1 != 0 .or. SC7->C7_DESC2 != 0 .or. SC7->C7_DESC3 != 0
				nDescProd+= CalcDesc(SC7->C7_TOTAL,SC7->C7_DESC1,SC7->C7_DESC2,SC7->C7_DESC3)
			Else
				nDescProd+=SC7->C7_VLDESC
			Endif

			//Inicializacao da Observacao do Pedido.

			If SC7->C7_ITEM < "05"
				cVar:="cObs"+SC7->C7_ITEM
				Eval(MemVarBlock(cVar),SC7->C7_OBS)
			Endif
			
			dbSkip()
		EndDo
		
		dbGoto(nSavRec)
		
		If li>38
			nOrdem++
			ImpRodape()		// Imprime rodape do formulario e salta para a proxima folha
			ImpCabec(ncw)
		Endif
		
		FinalPed(nDescProd)		// Imprime os dados complementares do PC
		
	Next
	
	MaFisEnd()
	
	If Len(aSavRec)>0
		For i:=1 to Len(aSavRec)
			dbGoto(aSavRec[i])
			RecLock("SC7",.F.)  //Atualizacao do flag de Impressao
			Replace C7_QTDREEM With (C7_QTDREEM+1)
			Replace C7_EMITIDO With "S"
			MsUnLock()
		Next
		dbGoto(aSavRec[Len(aSavRec)])		// Posiciona no ultimo elemento e limpa array
	Endif
	
	aSavRec := {}
	
	dbSkip()
End

dbSelectArea("SC7")
Set Filter To
dbSetOrder(1)

dbSelectArea("SX3")
dbSetOrder(1)

//Se em disco, desvia para Spool

If aReturn[5] == 1    // Se Saida para disco, ativa SPOOL
	Set Printer TO
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

lPedido := .F.

Return

//Funcao	==	C110AE
//Autor		==	Alexandre Antunes de Lima
//Data		==	23 de janeiro de 2004
//Descricao	==	Chamada do Relatorio
//Uso		==	MATR110

Static Function C110AE(lEnd,WnRel,cString,nReg)

Local nReem

Local i := 0 
Local nSavRec,aSavRec := {}
Local ncw := 0
Private cCGCPict, cCepPict

//Definir as pictures

cCepPict:=PesqPict("SA2","A2_CEP")
cCGCPict:=PesqPict("SA2","A2_CGC")

limite   := 132
li       := 80
nDescProd:= 0
nTotal   := 0
NumPed   := Space(6)

If !lAuto
	dbSelectArea("SC7")
	dbSetOrder(10)
	dbSeek(xFilial("SC7")+"2"+mv_par01,.T.)
Else
	dbSelectArea("SC7")
	dbGoto(nReg)
	mv_par01 := C7_NUM
	mv_par02 := C7_NUM
	mv_par03 := C7_EMISSAO
	mv_par04 := C7_EMISSAO
	mv_par05 := 2
	mv_par08 := C7_TIPO
	mv_par09 := 1
	mv_par10 := 3
	mv_par11 := 3
	dbSelectArea("SC7")
	dbSetOrder(10)
	dbSeek(xFilial("SC7")+"2"+mv_par01,.T.)
EndIf

SetRegua(Reccount())

//Faz manualmente porque nao chama a funcao Cabec()

@ 0,0 PSay AvalImp(Limite)

While !Eof().And.C7_FILIAL = xFilial("SC7") .And. C7_NUM >= mv_par01 .And. C7_NUM <= mv_par02
	
	dbSelectArea("SC7")
	
	//Cria as variaveis para armazenar os valores do pedido

	nOrdem   := 1
	nReem    := 0
	cObs01   := " "
	cObs02   := " "
	cObs03   := " "
	cObs04   := " "
	
	If C7_EMITIDO == "S" .And. mv_par05 == 1
		dbSelectArea("SC7")
		dbSkip()
		Loop
	Endif
	If (C7_CONAPRO == "B" .And. mv_par10 == 1) .Or.;
		(C7_CONAPRO != "B" .And. mv_par10 == 2)
		dbSelectArea("SC7")
		dbSkip()
		Loop
	Endif
	If (SC7->C7_EMISSAO < mv_par03) .Or. (SC7->C7_EMISSAO > mv_par04)
		dbSelectArea("SC7")
		dbSkip()
		Loop
	Endif
	If SC7->C7_TIPO != 2
		dbSelectArea("SC7")
		dbSkip()
		Loop
	EndIf
	
	//Filtra Tipo de SCs Firmes ou Previstas

	If !MtrAValOP(mv_par11, 'SC7')
		dbSelectArea("SC7")
		dbSkip()
		Loop
	EndIf
	
	MaFisEnd()
    R110FIniPC(SC7->C7_NUM,,,cFiltro)	

	For ncw := 1 To mv_par09		// Imprime o numero de vias informadas
		
		ImpCabec(ncw)
		
		nTotal   := 0
		nDescProd:= 0
		nReem    := SC7->C7_QTDREEM + 1
		nSavRec  := SC7->(Recno())
		NumPed   := SC7->C7_NUM
		
		While !Eof() .And. C7_FILIAL = xFilial("SC7") .And. C7_NUM == NumPed
			
			If Ascan(aSavRec,Recno()) == 0		// Guardo recno p/gravacao
				AADD(aSavRec,Recno())
			Endif
			
			If lEnd
				@PROW()+1,001 PSAY "CANCELADO PELO OPERADOR"
				Goto Bottom
				Exit
			Endif
			
			IncRegua()
			
			//Verifica se havera salto de formulario

			If li > 56
				nOrdem++
				ImpRodape()		// Imprime rodape do formulario e salta para a proxima folha
				ImpCabec(ncw)
			Endif
			li++
			@ li,001 PSAY "|"
			@ li,002 PSAY SC7->C7_ITEM  	Picture PesqPict("SC7","C7_ITEM")
			@ li,005 PSAY "|"
			@ li,006 PSAY SC7->C7_PRODUTO	Picture PesqPict("SC7","C7_PRODUTO")

			//Pesquisa Descricao do Produto

			ImpProd()		// Imprime dados do Produto
			
			If SC7->C7_DESC1 != 0 .or. SC7->C7_DESC2 != 0 .or. SC7->C7_DESC3 != 0
				nDescProd+= CalcDesc(SC7->C7_TOTAL,SC7->C7_DESC1,SC7->C7_DESC2,SC7->C7_DESC3)
			Else
				nDescProd+=SC7->C7_VLDESC
			Endif

			//Inicializacao da Observacao do Pedido.

			If SC7->C7_ITEM < "05"
				cVar:="cObs"+SC7->C7_ITEM
				Eval(MemVarBlock(cVar),SC7->C7_OBS)
			Endif
			dbSelectArea("SC7")
			dbSkip()
		EndDo
		
		dbGoto(nSavRec)
		If li>38
			nOrdem++
			ImpRodape()		// Imprime rodape do formulario e salta para a proxima folha
			ImpCabec(ncw)
		Endif
		
		FinalAE(nDescProd)		// dados complementares da Autorizacao de Entrega
	Next
	
	MaFisEnd()
	
	If Len(aSavRec)>0
		dbGoto(aSavRec[Len(aSavRec)])
		For i:=1 to Len(aSavRec)
			dbGoto(aSavRec[i])
			RecLock("SC7",.F.)  //Atualizacao do flag de Impressao
			Replace C7_EMITIDO With "S"
			Replace C7_QTDREEM With (C7_QTDREEM+1)
			MsUnLock()
		Next
	Endif
	aSavRec := {}
	
	dbSelectArea("SC7")
	dbSkip()
End

dbSelectArea("SC7")
Set Filter To
dbSetOrder(1)

dbSelectArea("SX3")
dbSetOrder(1)

//Se em disco, desvia para Spool

If aReturn[5] == 1    // Se Saida para disco, ativa SPOOL
	Set Printer TO
	Commit
	ourspool(wnrel)
Endif

MS_FLUSH()

lPedido := .F.

Return

//Funcao	==	ImpProd
//Autor		==	Alexandre Antunes de Lima
//Data		==	23 de janeiro de 2004
//Descricao	==	Pesquisar e imprimir  dados Cadastrais do Produto.
//Sintaxe	==	ImpProd(Void)
//Uso		==	MatR110

Static Function ImpProd()

LOCAL cDesc, nLinRef := 1, nBegin := 0, cDescri := "", nLinha:=0,;
nTamDesc := 28, aColuna := Array(8)

If Empty(mv_par06)
	mv_par06 := "B1_DESC"
EndIf

//Impressao da descricao generica do Produto.

If AllTrim(mv_par06) == "B1_DESC"
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek( xFilial()+SC7->C7_PRODUTO )
	cDescri := Alltrim(SB1->B1_DESC)
	dbSelectArea("SC7")
EndIf

//Impressao da descricao cientifica do Produto.

If AllTrim(mv_par06) == "B5_CEME"
	dbSelectArea("SB5")
	dbSetOrder(1)
	If dbSeek( xFilial()+SC7->C7_PRODUTO )
		cDescri := Alltrim(B5_CEME)
	EndIf
	dbSelectArea("SC7")
EndIf

dbSelectArea("SC7")
If AllTrim(mv_par06) == "C7_DESCRI"
	cDescri := Alltrim(SC7->C7_DESCRI)
EndIf

dbSelectArea("SA5")
dbSetOrder(1)
If dbSeek(xFilial()+SC7->C7_FORNECE+SC7->C7_LOJA+SC7->C7_PRODUTO).And. !Empty(SA5->A5_CODPRF)
	cDescri := cDescri + " ("+Alltrim(A5_CODPRF)+")"
EndIf
dbSelectArea("SC7")
aColuna[1] :=  51
aColuna[2] :=  54
aColuna[3] :=  68
aColuna[4] :=  83
aColuna[5] :=  87
aColuna[6] := 106
aColuna[7] := 115
acoluna[8] := 134

//Imprime da descricao selecionada

If aTamSxg[1] != aTamSxg[3]
	nTamDesc   := 38
	aColuna[1] :=  61
	aColuna[2] :=  64
	aColuna[3] :=  78
	aColuna[4] :=  93
	aColuna[5] :=  97
	aColuna[6] := 114
	aColuna[7] := 125
	aColuna[8] := 134
Endif
nLinha:= MLCount(cDescri,nTamDesc)

@ li,021 PSAY "|"
@ li,022 PSAY MemoLine(cDescri,nTamDesc,1)

ImpCampos()
For nBegin := 2 To nLinha
	li++
	@ li,001 PSAY "|"
	@ li,005 PSAY "|"
	@ li,021 PSAY "|"
	@ li,022 PSAY Memoline(cDescri,nTamDesc,nBegin)
	@ li,aColuna[1] PSAY "|"
	@ li,acoluna[2] PSAY "|"
	@ li,aColuna[3] PSAY "|"
	@ li,aColuna[4] PSAY "|"
	If mv_par08 == 1
		If cPaisLoc<>"BRA"
			@ li,aColuna[5] PSAY " "
		Else
			@ li,aColuna[5] PSAY "|"
		EndIf
		
		@ li,aColuna[6] PSAY "|"
		If aTamSxg[1] == aTamSxg[3]
			@ li,117 PSAY "|"
			@ li,127 PSAY "|"
		Else
			@ li,aColuna[7] PSAY "|"
		Endif
		@ li,aColuna[8] PSAY "|"
	Else
		@ li,100 PSAY "|"
		@ li,111 PSAY "|"
		@ li,134 PSAY "|"
	EndIf
Next nBegin

Return

//Funcao	==	ImpCampos
//Autor		==	Alexandre Antunes de Lima
//Data		==	23 de janeiro de 2004
//Descricao	==	Imprimir dados Complementares do Produto no Pedido.
//Sintaxe	==	ImpCampos(Void)
//Uso		==	MatR110

Static Function ImpCampos()

LOCAL aColuna[6]
dbSelectArea("SC7")
If aTamSxg[1] != aTamSxg[3]
	aColuna[1] :=  61
	aColuna[2] :=  64
	aColuna[3] :=  78
	aColuna[4] :=  93
	aColuna[5] :=  96
	aColuna[6] := 114
Else
	aColuna[1] :=  51
	aColuna[2] :=  54
	aColuna[3] :=  68
	aColuna[4] :=  83
	aColuna[5] :=  89
	aColuna[6] := 106
Endif

@ li,aColuna[1] PSAY "|"
If MV_PAR07 == 2 .And. !Empty(SC7->C7_SEGUM)
	@ li,PCOL() PSAY SC7->C7_SEGUM Picture PesqPict("SC7","C7_UM")
Else
	@ li,PCOL() PSAY SC7->C7_UM    Picture PesqPict("SC7","C7_UM")
EndIf
@ li,aColuna[2] PSAY "|"
If MV_PAR07 == 2 .And. !Empty(SC7->C7_QTSEGUM)
	@ li,PCOL()	PSAY SC7->C7_QTSEGUM Picture PesqPictQt("C7_QUANT",13)
Else
	@ li,PCOL()	PSAY SC7->C7_QUANT   Picture PesqPictQt("C7_QUANT",13)
EndIf
@ li,aColuna[3] PSAY "|"
If MV_PAR07 == 2 .And. !Empty(SC7->C7_QTSEGUM)
	@ li,PCOL()	PSAY xMoeda((SC7->C7_TOTAL/SC7->C7_QTSEGUM),SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture PesqPict("SC7","C7_PRECO",14, mv_par12)
Else
	@ li,PCOL()	PSAY xMoeda(SC7->C7_PRECO,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture PesqPict("SC7","C7_PRECO",14,mv_par12)
EndIf
@ li,aColuna[4] PSAY "|"

If mv_par08 == 1
	If cPaisLoc == "BRA"
		@ li,    PCOL() PSAY SC7->C7_IPI Picture PesqPictQt("C7_IPI",5)
		@ li,    aColuna[5] PSAY "|"
	Else
		@ li,    PCOL() PSAY " "
		@ li,aColuna[5]-1 PSAY " "
		@ li,    PCOL() PSAY " "
	EndIf
	@ li,    PCOL() PSAY xMoeda(SC7->C7_TOTAL,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture PesqPict("SC7","C7_TOTAL",16,mv_par12)
	@ li,aColuna[6] PSAY "|"
	@ li,    PCOL() PSAY SC7->C7_DATPRF  				 Picture PesqPict("SC7","C7_DATPRF")
	If aTamSxg[1] == aTamSxg[3]
		@ li,117 PSAY "|"
		@ li,PCOL() PSAY SC7->C7_CC      				 Picture PesqPict("SC7","C7_CC")
		@ li,127 PSAY "|"
	Else
		@ li,125 PSAY "|"
	Endif
	@ li,  PCOL() PSAY SC7->C7_NUMSC
	@ li,     134 PSAY "|"
Else
	@ li,  PCOL() PSAY xMoeda(SC7->C7_TOTAL,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture PesqPict("SC7","C7_TOTAL",16,mv_par12)
	@ li,     100 PSAY "|"
	@ li,  PCOL() PSAY SC7->C7_DATPRF  				 Picture PesqPict("SC7","C7_DATPRF")
	@ li,     111 PSAY "|"
	@ li,  PCOL() PSAY SC7->C7_OP
	@ li,     134 PSAY "|"
EndIf

nTotal  :=nTotal+SC7->C7_TOTAL

Return

//Funcao	==	FinalPed
//Autor		==	Alexandre Antunes de Lima
//Data		==	23 de janeiro de 2004
//Descricao	==	Imprime os dados complementares do Pedido de Compra
//Sintaxe	==	FinalPed(Void)
//Uso		==	MatR110

Static Function FinalPed(nDescProd)

Local nk 		:= 1,nG
Local nQuebra	:= 0
Local nTotDesc	:= nDescProd
Local lNewAlc	:= .F.
Local lLiber 	:= .F.
Local lImpLeg	:= .T.
Local cComprador:=""
LOcal cAlter	:=""
Local cAprov	:=""
Local nTotIpi	:= MaFisRet(,'NF_VALIPI')
Local nTotIcms	:= MaFisRet(,'NF_VALICM')
Local nTotDesp	:= MaFisRet(,'NF_DESPESA')
Local nTotFrete:= MaFisRet(,'NF_FRETE')
Local nTotalNF	:= MaFisRet(,'NF_TOTAL')
Local nTotSeguro:= MaFisRet(,'NF_SEGURO')
Local aValIVA  := MaFisRet(,"NF_VALIMP")
Local nValIVA  :=0
Local aColuna 	:= Array(8), nTotLinhas
Local nX := 0

If cPaisLoc <> "BRA" .And. !Empty(aValIVA)
	For nG:=1 to Len(aValIVA)
		nValIVA+=aValIVA[nG]
	Next
Endif

cMensagem:= Formula(C7_MSG)

If !Empty(cMensagem)
	li++
	@ li,001 PSAY "|"
	@ li,002 PSAY Padc(cMensagem,129)
	@ li,134 PSAY "|"
Endif
li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"
li++

aColuna[1] :=  51
aColuna[2] :=  54
aColuna[3] :=  68
aColuna[4] :=  83
aColuna[5] :=  89
aColuna[6] := 106
acoluna[7] := 117
aColuna[8] := 134
nTotLinhas :=  39
If aTamSxg[1] != aTamSxg[3]
	aColuna[1] :=  61
	aColuna[2] :=  64
	aColuna[3] :=  78
	aColuna[4] :=  93
	aColuna[5] := 100
	aColuna[6] := 117
	aColuna[7] := 128
	aColuna[8] := 136
	nTotLinhas :=  49
Endif

While li<nTotLinhas
	@ li,001 PSAY "|"
	@ li,005 PSAY "|"
	@ li,021 PSAY "|"
	@ li,021 + nk PSAY "*"
	nk := IIf( nk == 42 , 1 , nk + 1 )
	@ li,aColuna[1] PSAY "|"
	@ li,aColuna[2] PSAY "|"
	@ li,aColuna[3] PSAY "|"
	@ li,aColuna[4] PSAY "|"
	If cPaisLoc == "BRA"
		@ li,aColuna[5] PSAY "|"
	EndIf
	@ li,aColuna[6] PSAY "|"
	If aTamSxg[1] == aTamSxg[3]
		@ li,117 PSAY "|"
		@ li,127 PSAY "|"
	Else
		@ li, aColuna[7] PSAY "|"
	Endif
	@ li,aColuna[8] PSAY "|"
	li++
EndDo
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,015 PSAY "D E S C O N T O S -->"
@ li,037 PSAY C7_DESC1 Picture "999.99"
@ li,046 PSAY C7_DESC2 Picture "999.99"
@ li,055 PSAY C7_DESC3 Picture "999.99"

@ li,068 PSAY xMoeda(nTotDesc,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture PesqPict("SC7","C7_VLDESC",14, mv_par12)

@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"

//Acessar o Endereco para Entrega do Arquivo de Empresa SM0.

cAlias := Alias()
dbSelectArea("SM0")
dbSetOrder(1)   // forca o indice na ordem certa
nRegistro := Recno()
dbSeek(SUBS(cNumEmp,1,2)+SC7->C7_FILENT)
li++
@ li,001 PSAY "|"
@ li,003 PSAY "Local de Entrega  : " + AllTrim(SM0->M0_ENDENT)
@ li,057 PSAY "-"
@ li,061 PSAY AllTrim(SM0->M0_CIDENT)
@ li,083 PSAY "-"
@ li,085 PSAY AllTrim(SM0->M0_ESTENT)
@ li,088 PSAY "-"
@ li,090 PSAY "CEP :"
@ li,096 PSAY Trans(Alltrim(SM0->M0_CEPENT),cCepPict)
@ li,134 PSAY "|"
dbGoto(nRegistro)

dbSelectArea( cAlias )
li++
@ li,001 PSAY "|"
@ li,003 PSAY "Local de Cobranca : " + AllTrim(SM0->M0_ENDCOB)
@ li,057 PSAY "-"
@ li,061 PSAY AllTrim(SM0->M0_CIDCOB)
@ li,083 PSAY "-"
@ li,085 PSAY AllTrim(SM0->M0_ESTCOB)
@ li,088 PSAY "-"
@ li,090 PSAY "CEP :"
@ li,096 PSAY Trans(Alltrim(SM0->M0_CEPCOB),cCepPict)
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"

dbSelectArea("SE4")
dbSetOrder(1)
dbSeek(xFilial()+SC7->C7_COND)
dbSelectArea("SC7")
li++
@ li,001 PSAY "|"
@ li,003 PSAY "Condicao de Pagto "+SubStr(SE4->E4_COND,1,15)
@ li,038 PSAY "|Data de Emissao|"
@ li,056 PSAY "Total das Mercadorias : "
@ li,094 PSAY xMoeda(nTotal,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture tm(nTotal,14,MsDecimais(MV_PAR12))
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,003 PSAY SubStr(SE4->E4_DESCRI,1,34)
@ li,038 PSAY "|"
@ li,043 PSAY SC7->C7_EMISSAO
@ li,054 PSAY "|"
If cPaisLoc<>"BRA"
	@ li,056 PSAY OemtoAnsi("Total dos Impostos:    ")
	@ li,094 PSAY xMoeda(nValIVA,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture tm(nValIVA,14,MsDecimais(MV_PAR12))
Endif
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",52)
@ li,054 PSAY "|"
@ li,055 PSAY Replicate("-",79)
@ li,134 PSAY "|"
li++
dbSelectArea("SM4")
dbSetOrder(1)
dbSeek(xFilial()+SC7->C7_REAJUST)
dbSelectArea("SC7")

@ li,001 PSAY "|"
@ li,003 PSAY "Reajuste :"
@ li,014 PSAY SC7->C7_REAJUST Picture PesqPict("SC7","c7_reajust",,mv_par12)
@ li,018 PSAY SM4->M4_DESCR

If cPaisLoc == "BRA"
	@ li,054 PSAY "| IPI   :"
	@ li,064 PSAY xMoeda(nTotIPI,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture tm(nTotIpi,14,MsDecimais(MV_PAR12))
	@ li,088 PSAY "| ICMS   : "
	@ li,100 PSAY xMoeda(nTotIcms,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture tm(nTotIcms,14,MsDecimais(MV_PAR12))
	@ li,134 PSAY "|"
Else
	@ li,054 PSAY "|"
	@ li,134 PSAY "|"
EndIf

li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",52)
@ li,054 PSAY "| Frete :"
@ li,064 PSAY xMoeda(nTotFrete,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture tm(nTotFrete,14,MsDecimais(MV_PAR12))
@ li,088 PSAY "| Despesas :"
@ li,100 PSAY xMoeda(nTotDesp,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture tm(nTotDesp,14,MsDecimais(MV_PAR12))
@ li,134 PSAY "|"

//Inicializar campos de Observacoes.

If Empty(cObs02)
	If Len(cObs01) > 50
		cObs := cObs01
		cObs01 := Substr(cObs,1,50)
		For nX := 2 To 4
			cVar  := "cObs"+StrZero(nX,2)
			&cVar := Substr(cObs,(50*(nX-1))+1,50)
		Next
	EndIf
Else
	cObs01:= Substr(cObs01,1,IIf(Len(cObs01)<50,Len(cObs01),50))
	cObs02:= Substr(cObs02,1,IIf(Len(cObs02)<50,Len(cObs01),50))
	cObs03:= Substr(cObs03,1,IIf(Len(cObs03)<50,Len(cObs01),50))
	cObs04:= Substr(cObs04,1,IIf(Len(cObs04)<50,Len(cObs01),50))
EndIf

dbSelectArea("SC7")
If !Empty(C7_APROV)
	lNewAlc := .T.
	cComprador := UsrFullName(SC7->C7_USER)
	If C7_CONAPRO != "B"
		lLiber := .T.
	EndIf
	dbSelectArea("SCR")
	dbSetOrder(1)
	dbSeek(xFilial()+SC7->C7_NUM)
	While !Eof() .And. SCR->CR_FILIAL+SCR->CR_NUM==xFilial("SCR")+SC7->C7_NUM
		cAprov += AllTrim(UsrFullName(SCR->CR_USER))+" ["+IF(SCR->CR_STATUS=="03","Ok",IF(SCR->CR_STATUS=="04","BLQ","??"))+"] - "
		dbSelectArea("SCR")
		dbSkip()
	Enddo
	If !Empty(SC7->C7_GRUPCOM)
		dbSelectArea("SAJ")
		dbSetOrder(1)
		dbSeek(xFilial()+SC7->C7_GRUPCOM)
		While !Eof() .And. SAJ->AJ_FILIAL+SAJ->AJ_GRCOM == xFilial("SAJ")+SC7->C7_GRUPCOM
			If SAJ->AJ_USER != SC7->C7_USER
				cAlter += AllTrim(UsrFullName(SAJ->AJ_USER))+"/"
			EndIf
			dbSelectArea("SAJ")
			dbSkip()
		End
	EndIf
EndIf

li++
@ li,001 PSAY "| Observacoes"
@ li,054 PSAY "| Grupo :"
@ li,088 PSAY "| SEGURO :"
@ li,100 PSAY xMoeda(nTotSeguro,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture tm(nTotSeguro,14,MsDecimais(MV_PAR12))
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,003 PSAY cObs01
@ li,054 PSAY "|"+Replicate("-",79)
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,003 PSAY cObs02
@ li,054 PSAY "| Total Geral : "


If !lNewAlc
	@ li,094 PSAY xMoeda(nTotalNF,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture tm(nTotalNF,14,MsDecimais(MV_PAR12))
Else
	If lLiber
		@ li,094 PSAY xMoeda(nTotalNF,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture tm(nTotalNF,14,MsDecimais(MV_PAR12))
	Else
		@ li,080 PSAY ("     P E D I D O   B L O Q U E A D O ")
	EndIf
EndIf

@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,003 PSAY cObs03
@ li,054 PSAY "|"+Replicate("-",79)
@ li,134 PSAY "|"
li++

If !lNewAlc
	@ li,001 PSAY "|"
	@ li,003 PSAY cObs04
	@ li,054 PSAY "|"
	@ li,061 PSAY "|           Liberacao do Pedido"
	@ li,102 PSAY "| Obs. do Frete: "
	@ li,119 PSAY IF( SC7->C7_TPFRETE $ "F","FOB",IF(SC7->C7_TPFRETE $ "C","CIF"," " ))
	@ li,134 PSAY "|"
	li++
	@ li,001 PSAY "|"+Replicate("-",59)
	@ li,061 PSAY "|"
	@ li,102 PSAY "|"
	@ li,134 PSAY "|"
	
	li++
	cLiberador := ""
	nPosicao := 0
	@ li,001 PSAY "|"
	@ li,007 PSAY "Comprador"
	@ li,021 PSAY "|"
	@ li,028 PSAY "Gerencia"
	@ li,041 PSAY "|"
	@ li,046 PSAY "Diretoria"
	@ li,061 PSAY "|     ------------------------------"
	@ li,102 PSAY "|"
	@ li,134 PSAY "|"
	li++
	@ li,001 PSAY "|"
	@ li,021 PSAY "|"
	@ li,041 PSAY "|"
	@ li,061 PSAY "|     " + R110Center(cLiberador) // 30 posicoes
	@ li,102 PSAY "|"
	@ li,134 PSAY "|"
	li++
	@ li,001 PSAY "|"
	@ li,002 PSAY Replicate("-",limite)
	@ li,134 PSAY "|"
	li++
	@ li,001 PSAY "|   NOTA: So aceitaremos a mercadoria se na sua Nota Fiscal constar o numero do nosso Pedido de Compras."
	@ li,134 PSAY "|"
	li++
	@ li,001 PSAY "|"
	@ li,002 PSAY Replicate("-",limite)
	@ li,134 PSAY "|"
Else
	@ li,001 PSAY "|"
	@ li,003 PSAY cObs04
	@ li,054 PSAY "|"
	@ li,059 PSAY IF(lLiber,"     P E D I D O   L I B E R A D O","|     P E D I D O   B L O Q U E A D O !!!")
	@ li,102 PSAY "| Obs. do Frete: "
	@ li,119 PSAY IF( SC7->C7_TPFRETE $ "F","FOB",IF(SC7->C7_TPFRETE $ "C","CIF"," " ))
	@ li,134 PSAY "|"
	li++
	@ li,001 PSAY "|"+Replicate("-",99)
	@ li,102 PSAY "|"
	@ li,134 PSAY "|"
	li++
	@ li,001 PSAY "|"
	@ li,003 PSAY "Comprador Responsavel :"
	@ li,027 PSAY Substr(cComprador,1,60)
	@ li,088 PSAY "|"
	@ li,089 PSAY "BLQ:Bloqueado"
	@ li,102 PSAY "|"
	@ li,134 PSAY "|"
	li++
	nAuxLin := Len(cAlter)
	@ li,001 PSAY "|"
	@ li,003 PSAY "Compradores Alternativos :"
	While nAuxLin > 0 .oR. lImpLeg
		@ li,029 PSAY Substr(cAlter,Len(cAlter)-nAuxLin+1,60)
		@ li,088 PSAY "|"
		If lImpLeg
			@ li,089 PSAY "Ok:Liberado"
			lImpLeg := .F.
		EndIf
		@ li,102 PSAY "|"
		@ li,134 PSAY "|"
		nAuxLin -= 60
		li++
	EndDo
	nAuxLin := Len(cAprov)
	lImpLeg := .T.
	@ li,001 PSAY "|"
	@ li,003 PSAY "Aprovador(es) :"
	While nAuxLin > 0	.Or. lImpLeg
		@ li,019 PSAY Substr(cAprov,Len(cAprov)-nAuxLin+1,70)
		@ li,088 PSAY "|"
		If lImpLeg
			@ li,089 PSAY "??:Aguar.Lib"
			lImpLeg := .F.
		EndIf
		@ li,102 PSAY "|"
		@ li,134 PSAY "|"
		nAUxLin -=70
		li++
	EndDo
	If nAuxLin == 0
		li++
	EndIf
	@ li,001 PSAY "|"
	@ li,002 PSAY Replicate("-",limite)
	@ li,134 PSAY "|"
	li++
	@ li,001 PSAY "|   NOTA: So aceitaremos a mercadoria se na sua Nota Fiscal constar o numero do nosso Pedido de Compras."
	@ li,134 PSAY "|"
	li++
	@ li,001 PSAY "|"
	@ li,002 PSAY Replicate("-",limite)
	@ li,134 PSAY "|"
EndIf

Return

//Funcao	==	FinalAE
//Autor		==	Alexandre Antunes de Lima
//Data		==	23 de janeiro de 2004
//Descricao	==	Imprime os dados complementares da Autorizacao de Entrega
//Sintaxe	==	FinalAE(Void)
//Uso		==	MatR110

Static Function FinalAE(nDescProd)

Local nk := 1
Local nX := 0
Local nTotDesc:= nDescProd
Local nTotNF	:= MaFisRet(,'NF_TOTAL')
cMensagem:= Formula(C7_MSG)

If !Empty(cMensagem)
	li++
	@ li,001 PSAY "|"
	@ li,002 PSAY Padc(cMensagem,129)
	@ li,134 PSAY "|"
Endif
li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"
li++
While li<39
	@ li,001 PSAY "|"
	@ li,005 PSAY "|"
	@ li,021 PSAY "|"
	@ li,021 + nk PSAY "*"
	nk := IIf( nk == 32 , 1 , nk + 1 )
	@ li,051 PSAY "|"
	@ li,054 PSAY "|"
	@ li,068 PSAY "|"
	@ li,083 PSAY "|"
	@ li,100 PSAY "|"
	@ li,111 PSAY "|"
	@ li,134 PSAY "|"
	li++
EndDo
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"

//Acessar o Endereco para Entrega do Arquivo de Empresa SM0.

cAlias := Alias()
dbSelectArea("SM0")
dbSetOrder(1)   // forca o indice na ordem certa
nRegistro := Recno()
dbSeek(SUBS(cNumEmp,1,2)+SC7->C7_FILENT)
li++
@ li,001 PSAY "|"
@ li,003 PSAY "Local de Entrega  : " + AllTrim(SM0->M0_ENDENT)
@ li,057 PSAY "-"
@ li,061 PSAY AllTrim(SM0->M0_CIDENT)
@ li,083 PSAY "-"
@ li,085 PSAY AllTrim(SM0->M0_ESTENT)
@ li,088 PSAY "-"
@ li,090 PSAY "CEP :"
@ li,096 PSAY Trans(Alltrim(SM0->M0_CEPENT),cCepPict)
@ li,134 PSAY "|"
dbGoto(nRegistro)

dbSelectArea(cAlias)
li++
@ li,001 PSAY "|"
@ li,003 PSAY "Local de Cobranca : " + AllTrim(SM0->M0_ENDCOB)
@ li,057 PSAY "-"
@ li,061 PSAY AllTrim(SM0->M0_CIDCOB)
@ li,083 PSAY "-"
@ li,085 PSAY AllTrim(SM0->M0_ESTCOB)
@ li,088 PSAY "-"
@ li,090 PSAY "CEP :"
@ li,096 PSAY Trans(Alltrim(SM0->M0_CEPCOB),cCepPict)
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"

dbSelectArea("SE4")
dbSetOrder(1)
dbSeek(xFilial()+SC7->C7_COND)
dbSelectArea("SC7")
li++
@ li,001 PSAY "|"
@ li,003 PSAY "Condicao de Pagto "+SubStr(SE4->E4_COND,1,15)
@ li,038 PSAY "|Data de Emissao|"
@ li,056 PSAY "Total das Mercadorias : "
@ li,094 PSAY xMoeda(nTotal,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF) Picture tm(nTotal,14,MsDecimais(MV_PAR12))
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,003 PSAY SubStr(SE4->E4_DESCRI,1,34)
@ li,038 PSAY "|"
@ li,043 PSAY SC7->C7_EMISSAO
@ li,054 PSAY "|"
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",52)
@ li,054 PSAY "|"
@ li,055 PSAY Replicate("-",79)
@ li,134 PSAY "|"
li++
dbSelectArea("SM4")
dbSeek(xFilial()+SC7->C7_REAJUST)
dbSelectArea("SC7")
@ li,001 PSAY "|"
@ li,003 PSAY "Reajuste :"
@ li,014 PSAY SC7->C7_REAJUST Picture PesqPict("SC7","c7_reajust",,mv_par12)
@ li,018 PSAY SM4->M4_DESCR
@ li,054 PSAY "| Total Geral : "
@ li,094 PSAY xMoeda(nTotNF,SC7->C7_MOEDA,MV_PAR12,SC7->C7_DATPRF)      Picture tm(nTotNF,14,MsDecimais(MV_PAR12))
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"

//Inicializar campos de Observacoes.

If Empty(cObs02)
	If Len(cObs01) > 50
		cObs 	:= cObs01
		cObs01:= Substr(cObs,1,50)
		For nX := 2 To 4
			cVar  := "cObs"+StrZero(nX,2)
			&cVar := Substr(cObs,(50*(nX-1))+1,50)
		Next
	EndIf
Else
	cObs01:= Substr(cObs01,1,IIf(Len(cObs01)<50,Len(cObs01),50))
	cObs02:= Substr(cObs02,1,IIf(Len(cObs02)<50,Len(cObs01),50))
	cObs03:= Substr(cObs03,1,IIf(Len(cObs03)<50,Len(cObs01),50))
	cObs04:= Substr(cObs04,1,IIf(Len(cObs04)<50,Len(cObs01),50))
EndIf

li++
@ li,001 PSAY "| Observacoes"
@ li,054 PSAY "| Comprador    "
@ li,070 PSAY "| Gerencia     "
@ li,085 PSAY "| Diretoria    "
@ li,134 PSAY "|"

li++
@ li,001 PSAY "|"
@ li,003 PSAY cObs01
@ li,054 PSAY "|"
@ li,070 PSAY "|"
@ li,085 PSAY "|"
@ li,134 PSAY "|"

li++
@ li,001 PSAY "|"
@ li,003 PSAY cObs02
@ li,054 PSAY "|"
@ li,070 PSAY "|"
@ li,085 PSAY "|"
@ li,134 PSAY "|"

li++
@ li,001 PSAY "|"
@ li,003 PSAY cObs03
@ li,054 PSAY "|"
@ li,070 PSAY "|"
@ li,085 PSAY "|"
@ li,134 PSAY "|"

li++
@ li,001 PSAY "|"
@ li,003 PSAY cObs04
@ li,054 PSAY "|"
@ li,070 PSAY "|"
@ li,085 PSAY "|"
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|   NOTA: So aceitaremos a mercadoria se na sua Nota Fiscal constar o numero da Autorizacao de Entrega."
@ li,134 PSAY "|"
li++
@ li,001 PSAY  "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"

Return

//Funcao	==	ImpRodape
//Autor		==	Alexandre Antunes de Lima
//Data		==	23 de janeiro de 2004
//Descricao	==	Imprime o rodape do formulario e salta para a proxima folha
//Sintaxe	==	ImpRodape(Void)
//Parametros
//Uso		==	MatR110

Static Function ImpRodape()

li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,070 PSAY "Continua ..."
@ li,134 PSAY "|"
li++
@ li,001 PSAY "|"
@ li,002 PSAY Replicate("-",limite)
@ li,134 PSAY "|"
li:=0
Return


//Funcao	==	ImpCabec
//Autor		==	Alexandre Antunes de Lima
//Data		==	23 de janeiro de 2004
//Descricao	==	Imprime o Cabecalho do Pedido de Compra
//Sintaxe	==	ImpCabec(Void)
//Uso		==	MatR110

Static Function ImpCabec(ncw)
Local nOrden, cCGC
LOCAL cMoeda

cMoeda := Iif(mv_par12<10,Str(mv_par12,1),Str(mv_par12,2))

if areturn[4]==1
	@ 00,00 PSAY _adriver[3]
else
	@ 00,00 PSAY _adriver[4]
endif

@ 01,001 PSAY "|"
@ 01,002 PSAY Replicate("-",limite)
@ 01,134 PSAY "|"
@ 02,001 PSAY "|"
@ 02,029 PSAY IIf(nOrdem>1,(" - continuacao")," ")

If mv_par08 == 1
	@ 02,045 PSAY ("| P E D I D O  D E  C O M P R A S")+" - "+GetMV("MV_MOEDA"+cMoeda)
Else
	@ 02,045 PSAY ("| A U T. D E  E N T R E G A     ")+" - "+GetMV("MV_MOEDA"+cMoeda)
EndIf

If ( Mv_PAR08==2 )
	@ 02,090 PSAY "|"
	@ 02,093 PSAY SC7->C7_NUMSC + "/" + SC7->C7_NUM  //    Picture PesqPict("SC7","c7_num")
Else
	@ 02,096 PSAY "|"
	@ 02,101 PSAY SC7->C7_NUM      Picture PesqPict("SC7","c7_num")
EndIf

@ 02,107 PSAY "/"+Str(nOrdem,1)
@ 02,112 PSAY IIf(SC7->C7_QTDREEM>0,Str(SC7->C7_QTDREEM+1,2)+"a.Emissao "+Str(ncw,2)+"a.VIA","")
@ 02,134 PSAY "|"
@ 03,001 PSAY "|"
@ 03,003 PSAY AllTrim(SM0->M0_NOMECOM)
@ 03,045 PSAY "|"+Replicate("-",86)
@ 03,134 PSAY "|"
@ 04,001 PSAY "|"
@ 04,003 PSAY AllTrim(SM0->M0_ENDENT)
dbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial()+SC7->C7_FORNECE+SC7->C7_LOJA)
@ 04,045 PSAY "|"
If ( cPaisLoc$"ARG|POR|EUA" )
	@ 04,047 PSAY Substr(SA2->A2_NOME,1,35)+"-"+SA2->A2_COD
Else
	@ 04,047 PSAY Substr(SA2->A2_NOME,1,35)+"-"+SA2->A2_COD+(" I.E.: ")+" " + SA2->A2_INSCR
EndIf
@ 04,134 PSAY "|"
@ 05,001 PSAY "|"
@ 05,003 PSAY ("CEP :")+Trans(SM0->M0_CEPENT,cCepPict)+" - "+Trim(SM0->M0_CIDENT)+" - "+SM0->M0_ESTENT
@ 05,045 PSAY "|"
@ 05,047 PSAY SA2->A2_END    		Picture PesqPict("SA2","A2_END")
@ 05,089 PSAY "-  "+Trim(SA2->A2_BAIRRO)	Picture "@!"
@ 05,134 PSAY "|"
@ 06,001 PSAY "|"
@ 06,003 PSAY "TEL: "+SM0->M0_TEL
@ 06,023 PSAY "FAX: "+SM0->M0_FAX
@ 06,045 PSAY "|"
@ 06,047 PSAY Trim(SA2->A2_MUN)  Picture "@!"
@ 06,069 PSAY SA2->A2_EST    		Picture PesqPict("SA2","A2_EST")
@ 06,074 PSAY "CEP :"
@ 06,081 PSAY SA2->A2_CEP    		Picture PesqPict("SA2","A2_CEP")

dbSelectArea("SX3")
nOrden = IndexOrd()
dbSetOrder(2)
dbSeek("A2_CGC")
cCGC := Alltrim(X3TITULO())
@ 06,093 PSAY cCGC //"CGC: "
dbSetOrder(nOrden)

dbSelectArea("SA2")
@ 06,103 PSAY SA2->A2_CGC    		Picture PesqPict("SA2","A2_CGC")
@ 06,134 PSAY "|"
@ 07,001 PSAY "|"
@ 07,002 PSAY (cCGC) + " "+ Transform(SM0->M0_CGC,cCgcPict)		//"CGC: "
If cPaisLoc == "BRA"
	@ 07,027 PSAY ("IE:")+ InscrEst()
EndIf
@ 07,045 PSAY "|"
@ 07,047 PSAY SC7->C7_CONTATO Picture PesqPict("SC7","C7_CONTATO")
@ 07,069 PSAY "FONE: "
@ 07,075 PSAY Substr(SA2->A2_TEL,1,15)
@ 07,095 PSAY "FAX: "
@ 07,101 PSAY SA2->A2_FAX     Picture PesqPict("SA2","A2_FAX")
@ 07,134 PSAY "|"
@ 08,001 PSAY "|"
@ 08,002 PSAY Replicate("-",limite)
@ 08,134 PSAY "|"

If mv_par08 == 1
	@ 09,001 PSAY "|"
	@ 09,002 PSAY "Itm|"
	@ 09,009 PSAY "Codigo      "
	If aTamSxg[1] != aTamSxg[3]
		@ 09,021 PSAY "|Descricao do Material          "+SPACE(10)
	Else
		@ 09,021 PSAY "|Descricao do Material"
	Endif
	If aTamSxg[1] != aTamSxg[3] // Centro de custo maior que o tamanho minimo (9), nao
		// Imprime o C.Custo
		@ 09,061 PSAY "|UM|  Quant."
		If cPaisLoc <> "BRA"
			@ 09,078 PSAY "|Valor Unitario|      Valor Total   |Entrega   | S.C. |"
		Else
			@ 09,078 PSAY "|Valor Unitario|IPI|  Valor Total   |Entrega   | S.C. |"
		EndIf
	Else
		@ 09,051 PSAY "|UM|  Quant."
		If cPaisLoc <> "BRA"
			@ 09,068 PSAY "|Valor Unitario|      Valor Total   |Entrega   |  C.C.   | S.C. |"
		Else
			@ 09,068 PSAY "|Valor Unitario|IPI% |  Valor Total   | Entrega  |  C.C.   | S.C. |"
		EndIf
	Endif
	@ 10,001 PSAY "|"
	@ 10,002 PSAY Replicate("-",limite)
	@ 10,134 PSAY "|"
Else
	@ 09,001 PSAY "|"
	@ 09,002 PSAY "Itm|"
	@ 09,009 PSAY "Codigo      "
	@ 09,021 PSAY "|Descricao do Material"
	@ 09,051 PSAY "|UM|  Quant."
	@ 09,068 PSAY "|Valor Unitario|  Valor Total   |Entrega | Numero da OP  "
	@ 09,134 PSAY "|"
	@ 10,001 PSAY "|"
	@ 10,002 PSAY Replicate("-",limite)
	@ 10,134 PSAY "|"
EndIf
dbSelectArea("SC7")
li := 10
Return

//Funcao	==	R110Center
//Autor		==	Alexandre Antunes de Lima
//Data		==	23 de janeiro de 2004
//Descricao	==	Centralizar o Nome do Liberador do Pedido.
//Sintaxe	==	ExpC1 := R110CenteR(ExpC2)
//Parametros==	ExpC1 := Nome do Liberador
//Parametros==	ExpC2 := Nome do Liberador Centralizado
//Uso		==	MatR110

Static Function R110Center(cLiberador)

Return( Space((30-Len(AllTrim(cLiberador)))/2)+AllTrim(cLiberador) )

//Funcao	==	AjustaSX1
//Autor		==	Alexandre Antunes de Lima
//Data		==	23 de janeiro de 2004
//Descricao	==	Ajusta perguntas do SX1

Static Function AjustaSX1()
Local j,i := 0
Local cAlias := Alias()
Local aRegistros:={}

Aadd(aRegistros,{"MTR110","12","Qual a Moeda       ?"," Cual Moneda       ?","Which Currency     ?","mv_chc","N",1,0,1,"C","","mv_par12" ;
,"Moeda 1","Moneda 1","Currency 1","","","Moeda 2","Moneda 2","Currency 2","","" ;
,"Moeda 3","Moneda 3","Currency 3","","","Moeda 4","Moneda 4","Currency 4","","" ;
,"Moeda 5","Moneda 5","Currency 5","","",""})

dbSelectArea("SX1")
For i:=1 to Len(aRegistros)
	If !dbSeek(aRegistros[i,1]+aRegistros[i,2])
		RecLock("SX1",.T.)
		For j:=1 to Len(aRegistros[i])
			FieldPut(j,aRegistros[i,j])
		Next j
		MsUnlock()
	EndIf
Next I
dbSelectArea(cAlias)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R110FIniPC³ Autor ³ Edson Maricate        ³ Data ³20/05/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicializa as funcoes Fiscais com o Pedido de Compras      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R110FIniPC(ExpC1,ExpC2)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Numero do Pedido                                  ³±±
±±³          ³ ExpC2 := Item do Pedido                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR110,MATR120,Fluxo de Caixa                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R110FIniPC(cPedido,cItem,cSequen,cFiltro)

Local aArea		:= GetArea()
Local aAreaSC7	:= SC7->(GetArea())
Local cValid	:= ""
Local nPosRef	:= 0
Local nItem		:= 0
Local cItemDe	:= IIf(cItem==Nil,'',cItem)
Local cItemAte	:= IIf(cItem==Nil,Repl('Z',Len(SC7->C7_ITEM)),cItem)
Local cRefCols	:= ''
Local cFilSC7		:= xFilial("SC7")

Local nX
Static aStru	:= FWFormStruct(3,"SC7")[1]


DEFAULT cSequen	:= ""
DEFAULT cFiltro	:= ""

dbSelectArea("SC7")
dbSetOrder(1)
If dbSeek(cFilSC7+cPedido+cItemDe+Alltrim(cSequen))
	MaFisEnd()
	MaFisIni(SC7->C7_FORNECE,SC7->C7_LOJA,"F","N","R",{})
	While !Eof() .AND. SC7->C7_FILIAL+SC7->C7_NUM == cFilSC7+cPedido .AND. ;
			SC7->C7_ITEM <= cItemAte .AND. (Empty(cSequen) .OR. cSequen == SC7->C7_SEQUEN)

		// Nao processar os Impostos se o item possuir residuo eliminado  
		If &cFiltro
			SC7->(dbSkip())
			Loop
		EndIf
            
		// Inicia a Carga do item nas funcoes MATXFIS  
		nItem++
		MaFisIniLoad(nItem)

		For nX := 1 To Len(aStru)
			cValid	:= StrTran(UPPER(GetCbSource(aStru[nX][7]))," ","")
			cValid	:= StrTran(cValid,"'",'"')
			If "MAFISREF" $ cValid .And. !(aStru[nX][14]) //campos que não são virtuais
				nPosRef  := AT('MAFISREF("',cValid) + 10
				cRefCols := Substr(cValid,nPosRef,AT('","MT120",',cValid)-nPosRef )
				// Carrega os valores direto do SC7.           
				MaFisLoad(cRefCols,&("SC7->"+ aStru[nX][3]),nItem)
			EndIf
		Next nX		

		MaFisEndLoad(nItem,2)
		
		SC7->(dbSkip())
	End
EndIf

RestArea(aAreaSC7)
RestArea(aArea)

Return .T.
