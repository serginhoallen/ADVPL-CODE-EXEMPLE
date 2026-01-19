#Include 'Protheus.ch'
#Include 'tmka274.ch'

User Function FA740BRW()
	
	Local aBotao := {}
	
	aAdd(aBotao, {'Histórico Cobrança',"U_DW_HISTCALL()",   0 , 3    })
	
Return(aBotao)



//Chama consulta de Histórico
User Function DW_HISTCALL()
	
	Local oEnchTlc
	Local oFolderTLC
	Local lHabilita  := .F.
	Local cCliente := SE1->E1_CLIENTE
	Local cLoja    := SE1->E1_LOJA
	aRdpTlc	:= Array(12,2)
	lRet := .T.
	nOpc := 2
	
	DbSelectarea( "ACF" )
	DbSetorder(2)
	If ! DbSeek(xFilial("ACF") + cCliente + cLoja)
		Help(" ",1,"SEMDADOS" )
		Return(lRet)
	Endif
	
	U_Tk274HTLC(@nOpc,@lHabilita,@oFolderTlc,@oEnchTlc)
	
	
	
Return lRet



User Function Tk274Htlc(nOpc,lHabilita,oFolderTlc,oEnchTlc)
	
	Local aArea		:= GetArea()						// Salva a area atual
	Local oDlgHist                                      // Tela
	Local oObsMemo										// Objeto Memo da observacao
	Local cObsMemo 	:= ""								// Variavel com a descricao da observacao
	Local oEnceMemo										// Objeto Memo da observacao
	Local cEnceMemo	:= ""								// Variavel com a descricao da observacao
	Local oCancMemo										// Objeto Memo da observacao
	Local cCancMemo	:= ""								// Variavel com a descricao da observacao
	Local oMonoAs  	:= TFont():New( "Courier New",6,0)	// Fonte para o campo Memo
	Local aHeadACF	:= {}								// aHeader do ACF 	- CABECALHO
	Local aColsACF	:= {}								// aCols do ACF
	Local oGetACF										// NewGet do ACF
	
	Local aHeadACG	:= {}								// aHeader do ACG	- ITENS
	Local aColsACG	:= {}								// aCols do ACG
	Local oGetACG										// NewGet do ACG
	
	Local nPCodigo	:= 0								// Codigo do Atendimento
	Local nUsado	:= 0								// Contador para o Acols/Aheader
	
	Local nI		:= 0 								// Contador
	Local lAux		:= INCLUI							// Variavel de auxilio
	
	Local aRdpTlc	:= Array(12,2)
	Local oFolderRdp									// Objeto FOLDER para os totais
	Local nRow 		:= 0								// variavel auxiliar para calculo do tamanho da LINHA
	Local nCol 		:= 0								// variavel auxiliar para calculo do tamanho da COLUNA
	Local nOpcA     := 0 								// Flag para controlar se o Operador clicou em OK ou CANCELA
	Local cPerg		:= "TMKH03"                         // Pergunte exibida para filtrar os atendimentos exibidos no historico
	
	Local cCliente := ACF->ACF_CLIENT
	Local cLoja    := ACF->ACF_LOJA
	
	
	#IFDEF TOP
		Local cQuery	:= ""							// Variavel para composicao do SELECT
		Local aStruct	:= ACF->(DbStruct())			// Array com a estrutura do ACF
	#ENDIF
	
	/*If !Pergunte(cPerg,.T.)
	RestArea(aArea)
Return(.F.)
Endif*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pergunte - TMKH03                                                             ³
//³MV_PAR01 - Da Emissao                                                         ³
//³MV_PAR02 - Ate a Emissão                                                      ³
//³MV_PAR03 - Do Operador                                                        ³
//³MV_PAR04 - Ate o Operador                                                     ³
//³MV_PAR05 - Status: (1-Todos 2-Atendimento 3-Cobranca 4-Encerrado  			 ³
//³MV_PAR06 - Ligacao:(1-Ambos 2-Receptivo 3-Ativo)							     ³
//³MV_PAR07 - Ocorrencia                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

MV_PAR01 := CTOD('01/01/2000')
MV_PAR02 := DATE()
MV_PAR03 := '      '
MV_PAR04 := 'ZZZZZZ'
MV_PAR05 := 1
MV_PAR06 := 1
MV_PAR07 := '      '

CursorWait()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega o aHeader do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(1)
MsSeek("ACF")
Aadd(aHeadACF,	{"","OK","@BMP",20,00,,,"C",,"V" } )
nUsado++
While !Eof() .AND. SX3->X3_ARQUIVO == "ACF"
	If X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .AND. X3_CAMPO <> "ACF_OBS"
		
		Aadd(aHeadACF, {   	AllTrim(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_F3,;
			SX3->X3_CONTEXT } )
		nUsado++
	Endif
	DbSelectArea("SX3")
	DbSkip()
End

If Len(aHeadACF) > 0
	nPCodigo := Ascan(aHeadACF, {|x| AllTrim(x[2])=="ACF_CODIGO"} )
Endif




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega o aHeader do ACG	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(1)
MsSeek("ACG")
nUsadoAcg := 0

While	!Eof() 	.AND. SX3->X3_ARQUIVO == "ACG"

If X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
	Aadd(aHeadACG,{  	TRIM(X3Titulo()),;
		SX3->X3_CAMPO,;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_VALID,;
		SX3->X3_USADO,;
		SX3->X3_TIPO,;
		SX3->X3_F3,;
		SX3->X3_CONTEXT } )
	nUsadoAcg++
Endif
DbSelectArea("SX3")
DbSkip()
End


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa o ACOLS(ACG) baseado nos Itens carregados no Atendimento (ACOLS - PRIVATE)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aColsACG,Array(nUsadoAcg+1))

For nI := 1 TO nUsadoAcg
	aColsACG[1][nI] := CriaVar(aHeadACG[nI][2],.T.) //aCols[nCont][nI-1]
Next nI

aColsACG[Len(aColsACG)][nUsadoAcg+1] := .F.



cPriCodigo := ''
DbSelectArea("ACF")
//DbSetOrder(2)	// ACF_CLIENT+ACF_LOJA
#IFDEF TOP
	cQuery	:=	" SELECT	* " +;
		" FROM " +	RetSqlName("ACF") + " ACF " +;
		" WHERE	ACF.ACF_FILIAL = '" + xFilial("ACF") + "' AND" +;
		"		ACF.ACF_CLIENT = '" + ACF->ACF_CLIENT + "' AND" +;
		"		ACF.ACF_LOJA = '" + ACF->ACF_LOJA + "' AND" +;
		"		ACF.ACF_DATA 	BETWEEN '" + DTOS(MV_PAR01) + "' AND  '" + DTOS(MV_PAR02) + "' AND " +;
		"		ACF.ACF_OPERAD 	BETWEEN '" + MV_PAR03 + "' AND  '" + MV_PAR04 + "' AND "
	If MV_PAR05 <> 1 //Todas
		cQuery += 	"ACF.ACF_STATUS = '" + STR(MV_PAR05-1,1) + "' AND "
	Endif
	
	If MV_PAR06 <> 1 //Todos
		cQuery += 	"ACF.ACF_OPERA = '" + STR(MV_PAR06-1,1) + "' AND "
	Endif
	
	If !Empty(MV_PAR07)//Ocorrencia
		cQuery += 	"ACF.ACF_MOTIVO = '"+ MV_PAR07 + "' AND "
	Endif
	
	cQuery +=" ACF.D_E_L_E_T_ = ' '"
	cQuery +=" ORDER BY " + SqlOrder(IndexKey())
	
	cQuery	:= ChangeQuery(cQuery)
	// MemoWrite("TK274HTLC.SQL", cQuery)
	DbSelectArea("ACF")
	DbCloseArea()
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'ACF', .F., .T.)
	
	For nI := 1 To Len(aStruct)
		If aStruct[nI][2] $ "NDL"
			TCSetField("ACF", aStruct[nI][1], aStruct[nI][2], aStruct[nI][3], aStruct[nI][4])
		Endif
	Next nI
#ELSE
	MsSeek(xFilial("ACF") + cCliente +cLoja)
#ENDIF

INCLUI := .F.

While	!Eof()								.AND.;
	ACF->ACF_FILIAL == xFilial("ACF")	.AND.;
	ACF->ACF_CLIENT == cCliente	.AND.;
	ACF->ACF_LOJA 	== cLoja


#IFNDEF TOP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o intervalo de datas do atendimento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ACF->ACF_DATA < MV_PAR01 .OR. ACF->ACF_DATA > MV_PAR02
		Dbselectarea("ACF")
		Dbskip()
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o intervalo de codigos do operador ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ACF->ACF_OPERAD < MV_PAR03 .OR. ACF->ACF_OPERAD > MV_PAR04
		Dbselectarea("ACF")
		Dbskip()
		Loop
	Endif
	
	If MV_PAR05 <> 1 //Todas (Status)
		If ACF->ACF_STATUS <> STR(MV_PAR05-1,1)
			Dbselectarea("ACF")
			Dbskip()
			Loop
		Endif
	Endif
	
	If MV_PAR06 <> 1 //Ambas
		If MV_PAR06 == 2 .AND. ACF->ACF_OPERA <> "1" //Receptivo
			Dbselectarea("ACF")
			Dbskip()
			Loop
		ElseIf MV_PAR06 == 3 .AND. ACF->ACF_OPERA <> "2"//Ativo
			Dbselectarea("ACF")
			Dbskip()
			Loop
		Endif
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra a ocorrencia informada no parametro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(MV_PAR07)
		If ACF->ACF_MOTIVO <> MV_PAR07
			DbSelectarea("ACF")
			Dbskip()
			Loop
		Endif
	Endif
#ENDIF

If Empty(cPriCodigo)	
	cPriCodigo := ACF->ACF_CODIGO
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa o ACOLS do ACF - Cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aColsACF,Array(nUsado+1))
For nI := 1 TO nUsado
	If nI <> 1
		If Alltrim(aHeadACF[nI][2]) == 'ACF_DESC'
			aColsACF[Len(aColsACF)][nI] := TkDCliente(ACF->ACF_CLIENT,ACF->ACF_LOJA)
		Else
			If ( aHeadACF[nI][10] <>  "V" )
				aColsACF[Len(aColsACF)][nI] := FieldGet(FieldPos(aHeadACF[nI][2]))
			Else
				aColsACF[Len(aColsACF)][nI] := CriaVar(aHeadACF[nI][2],.T.)
				
			Endif
		Endif
	Else
		Do Case
		Case (EMPTY(ACF->ACF_CCANC) .AND. VAL(ACF->ACF_STATUS) == 1)
			aColsACF[Len(aColsACF)][nI] := "BR_AZUL"
			
		Case (EMPTY(ACF->ACF_CCANC) .AND. VAL(ACF->ACF_STATUS) == 2)
			aColsACF[Len(aColsACF)][nI] := "BR_VERDE"
			
		Case (EMPTY(ACF->ACF_CCANC) .AND. VAL(ACF->ACF_STATUS) == 3)
			aColsACF[Len(aColsACF)][nI] := "BR_VERMELHO"
			
		Case (!EMPTY(ACF->ACF_CCANC))
			aColsACF[Len(aColsACF)][nI] := "BR_CINZA"
		EndCase
	Endif
Next nI

aColsACF[Len(aColsACF)][nUsado+1] := .F.




DbSelectArea("ACF")
DbSkip()
End
INCLUI := lAux

#IFDEF TOP
	DbSelectArea("ACF")
	DbCloseArea()
	ChkFile("ACF")
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se nao houver Historico anterior de atendimento exibe a tela vazia³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aColsACF)
	//	Help( " ",1,"VAZIO")
	
	Aadd(aColsACF,Array(nUsado+1))
	For nI := 1 To nUsado
		If nI <> 1
			If Alltrim(aHeadACF[nI][2]) == 'ACF_DESC'
				aColsACF[Len(aColsACF)][nI] := TkDCliente(ACF->ACF_CLIENT,ACF->ACF_LOJA)
			Else
				aColsACF[Len(aColsACF)][nI] := CriaVar(aHeadACF[nI,2],.F.)
			Endif
		Else
			aColsACF[Len(aColsACF)][nI] := "BR_VERDE"
		Endif
	Next nI
	aColsACF[Len(aColsACF)][nUsado+1] := .F.
Endif

CursorArrow()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra dados do Produto.								     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgHist FROM 0,0 TO 550,750 TITLE STR0001  PIXEL  //"Historico"

EnchoiceBar(oDlgHist,{|| (nOpcA := 1,oDlgHist:End())},{|| oDlgHist:End()} ) //  Botao de OK , Botao de CANCELA

// Cabecalho
oGetACF := MsNewGetDados():New(17,05,72,375,0,,,,,,4096,,,,oDlgHist,aHeadACF,aColsACF)
oGetACF:bChange := {|| Tk274HACG(aHeadACG, aColsACG, oGetACF:aCols[oGetACF:nAt][nPCodigo], @cObsMemo, @cEnceMemo, @cCancMemo, @aRdpTlc),;
	oObsMemo:Refresh(),;
	oEnceMemo:Refresh(),;
	oCancMemo:Refresh(),;
	oGetACG:Refresh() }

// Itens do Cabecalho
Tk274HACG(@aHeadACG, @aColsACG, cPriCodigo)
oGetACG := MsNewGetDados():New(75,05,130,370,0,,,,,,4096,,,,oDlgHist,aHeadACG,aColsACG)

@ 135,05 FOLDER oFolderRdp ITEMS STR0104,STR0105 OF oDlgHist SIZE 365,60 PIXEL //"Variações"###"Saldos"
nRow := (oFolderRdp:nHeight*.9)/2
nCol := oFolderRdp:nWidth/2

For nI := 1 To Len(aRdpTlc)
	aRdpTlc[nI][2] := 0
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VARIACOES                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nRow*.10,nCol*.02  SAY STR0106 OF oFolderRdp:aDialogs[1] PIXEL //"Abatimentos"
@ nRow*.10,nCol*.22  MSGET aRdpTlc[1][1] VAR aRdpTlc[1][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[1] PIXEL READONLY SIZE 70 ,9

@ nRow*.35,nCol*.02 SAY STR0107 OF oFolderRdp:aDialogs[1] PIXEL //"Correções Monetária"
@ nRow*.35,nCol*.22 MSGET aRdpTlc[2][1] VAR aRdpTlc[2][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[1] PIXEL READONLY SIZE 70 ,9

@ nRow*.60,nCol*.02 SAY STR0108 OF oFolderRdp:aDialogs[1] PIXEL //"Juros"
@ nRow*.60,nCol*.22 MSGET aRdpTlc[3][1] VAR aRdpTlc[3][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[1] PIXEL READONLY SIZE 70 ,9

@ nRow*.10,nCol*.52  SAY STR0109 OF oFolderRdp:aDialogs[1] PIXEL //"Acréscimos"
@ nRow*.10,nCol*.72  MSGET aRdpTlc[4][1] VAR aRdpTlc[4][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[1] PIXEL READONLY SIZE 70 ,9

@ nRow*.35,nCol*.52 SAY STR0110 OF oFolderRdp:aDialogs[1] PIXEL //"Decréscimos"
@ nRow*.35,nCol*.72 MSGET aRdpTlc[5][1] VAR aRdpTlc[5][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[1] PIXEL READONLY SIZE 70 ,9

@ nRow*.60,nCol*.52 SAY STR0111 OF oFolderRdp:aDialogs[1] PIXEL //"Descontos"
@ nRow*.60,nCol*.72 MSGET aRdpTlc[6][1] VAR aRdpTlc[6][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[1] PIXEL READONLY SIZE 70 ,9

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SALDOS                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nRow*.10,nCol*.02  SAY STR0112 OF oFolderRdp:aDialogs[2] PIXEL //"Valores Originais"
@ nRow*.10,nCol*.22  MSGET aRdpTlc[7][1] VAR aRdpTlc[7][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[2] PIXEL READONLY SIZE 70 ,9

@ nRow*.35,nCol*.02 SAY STR0113 OF oFolderRdp:aDialogs[2] PIXEL //"Saldos Moeda Titulo"
@ nRow*.35,nCol*.22 MSGET aRdpTlc[8][1] VAR aRdpTlc[8][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[2] PIXEL READONLY SIZE 70 ,9

@ nRow*.60,nCol*.02 SAY STR0114 OF oFolderRdp:aDialogs[2] PIXEL //"Saldos Moeda Corrente"
@ nRow*.60,nCol*.22 MSGET aRdpTlc[9][1] VAR aRdpTlc[9][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[2] PIXEL READONLY SIZE 70 ,9

@ nRow*.10,nCol*.52  SAY STR0115 OF oFolderRdp:aDialogs[2] PIXEL //"Pagamentos Parciais"
@ nRow*.10,nCol*.72  MSGET aRdpTlc[10][1] VAR aRdpTlc[10][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[2] PIXEL READONLY SIZE 70 ,9

@ nRow*.35,nCol*.52 SAY STR0116 OF oFolderRdp:aDialogs[2] PIXEL COLOR CLR_RED //"Dívida Moeda Título"
@ nRow*.35,nCol*.72 MSGET aRdpTlc[11][1] VAR aRdpTlc[11][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[2] PIXEL READONLY SIZE 70 ,9 COLOR CLR_RED

@ nRow*.60,nCol*.52 SAY STR0117 OF oFolderRdp:aDialogs[2] PIXEL COLOR CLR_RED //"Dívida Moeda Corrente"
@ nRow*.60,nCol*.72 MSGET aRdpTlc[12][1] VAR aRdpTlc[12][2] Picture "@E 999,999,999.99" OF oFolderRdp:aDialogs[2] PIXEL READONLY SIZE 70 ,9 COLOR CLR_RED

//Observacao da ligacao
@ 202,02 TO 248,122 LABEL STR0118 OF oDlgHist PIXEL //"Observação da ligação"
@ 210,05 GET oObsMemo VAR cObsMemo OF oDlgHist MEMO SIZE 114,35 PIXEL READONLY
oObsMemo:oFont := oMonoAs
oObsMemo:bRClicked := {|| AllwaysTrue() }

//Motivo do Encerramento - Se a liga‡„o for encerrada
@ 202,125 TO 248,245 LABEL STR0119 OF oDlgHist PIXEL //"Motivo do Encerramento"
@ 210,128 GET oEnceMemo VAR cEnceMemo OF oDlgHist MEMO SIZE 114,35 PIXEL READONLY
oEnceMemo:oFont := oMonoAs
oEnceMemo:bRClicked := {|| AllwaysTrue() }

//Motivo do Cancelamento - Se a liga‡„o for cancelada
@ 202,249 TO 248,373 LABEL STR0120 OF oDlgHist PIXEL //"Motivo do Cancelamento"
@ 210,252 GET oCancMemo VAR cCancMemo OF oDlgHist MEMO SIZE 114,35 PIXEL READONLY
oCancMemo:oFont := oMonoAs
oCancMemo:bRClicked := {|| AllwaysTrue() }

// Legendas da Tela
@ 255,05 BITMAP ResName "BR_AZUL" OF oDlgHist Size 10,10 NoBorder Pixel
@ 255,15 SAY STR0121 OF oDlgHist Color CLR_BLUE,CLR_WHITE PIXEL //"Atendimento"

@ 255,60 BITMAP ResName "BR_VERDE" OF oDlgHist Size 10,10 NoBorder Pixel
@ 255,70 SAY STR0122 OF oDlgHist Color CLR_GREEN,CLR_WHITE PIXEL //"Cobrança"

@ 255,115 BITMAP ResName "BR_VERMELHO" OF oDlgHist Size 10,10 NoBorder Pixel
@ 255,125 SAY STR0123 OF oDlgHist Color CLR_RED,CLR_WHITE PIXEL //"Encerrada"

@ 255,170 BITMAP ResName "BR_CINZA" OF oDlgHist Size 10,10 NoBorder Pixel
@ 255,180 SAY STR0124 OF oDlgHist Color CLR_GRAY,CLR_WHITE PIXEL //"Cancelado"

ACTIVATE MSDIALOG oDlgHist CENTER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o Operador confirmou a alteracao do Historico³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*If nOpcA == 1
cNumTlc:= ACF->ACF_CODIGO
U_Tk274NumTlc(@nOpc,cNumTlc,@lHabilita,@oFolderTlc,@oEnchTlc)
Endif*/

RestArea(aArea)
Return(.T.)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk274HACG ºAutor  ³Armando Tessaroli   º Data ³  18/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega os itens do ACG de acordo com o ACF selecionado     º±±
±±º          ³na consulta de historico de cobranca                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SOMENTE TELECOBRANCA                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                   	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAndrea F. ³24/04/04³811   ³- Posicoes 4 e 5 do array Avalores substi-  º±±
±±º          ³        ³      ³tuidas pelos campos E1_SDACRES e E1_SDDECRE º±±
±±º          ³        ³      ³                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tk274HACG(	aHeadNew,	aColsNew,	cCodigo,	cObsMemo,;
		cEnceMemo,	cCancMemo,	aRdpTlc)
	
	Local nUsado	:= 0
	Local nI		:= 0
	Local lAux		:= INCLUI
	Local aValores	:= {}
	Local nPPrefix	:= 0
	Local nPTitulo	:= 0
	Local nPParcel	:= 0
	Local nPTipo	:= 0
	Local nPFilOrig := 0
	Local cFilOrig	:= ""
	
	#IFDEF TOP
		Local cQuery	:= ""
		Local aStruct	:= ACG->(DbStruct())
	#ENDIF
	
	// Limpa os dados carregados no aCols
	aColsNew	:= {}
	
	// Limpa os dados do rodape
	If aRdpTlc <> Nil
		For nI := 1 To Len(aRdpTlc)
			aRdpTlc[nI][2] := 0
		Next nI
	Endif
	
	If Empty(aHeadNew)
		DbSelectArea("SX3")
		DbSetOrder(1)
		MsSeek("ACG")
		While !Eof() .AND. SX3->X3_ARQUIVO == "ACG"
			If X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL
				Aadd(aHeadNew, {   	AllTrim(X3Titulo()),;
					SX3->X3_CAMPO,;
					SX3->X3_PICTURE,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_TIPO,;
					SX3->X3_F3,;
					SX3->X3_CONTEXT } )
				nUsado++
			Endif
			DbSelectArea("SX3")
			DbSkip()
		End
	Else
		nUsado := Len(aHeadNew)
	Endif
	nPPrefix	:= Ascan(aHeadNew, {|x| x[2] == "ACG_PREFIX"} )
	nPTitulo	:= Ascan(aHeadNew, {|x| x[2] == "ACG_TITULO"} )
	nPParcel	:= Ascan(aHeadNew, {|x| x[2] == "ACG_PARCEL"} )
	nPTipo		:= Ascan(aHeadNew, {|x| x[2] == "ACG_TIPO  "} )
	
	If (ACG->(FieldPos("ACG_FILORI"))  > 0)
		nPFilOrig	:= Ascan(aHeadNew, {|x| x[2] == "ACG_FILORI"} )
	Endif
	If !Empty(cCodigo)
		DbSelectArea("ACG")
		DbSetOrder(1)
		#IFDEF TOP
			cQuery	:=	" SELECT	* " +;
				" FROM " +	RetSqlName("ACG") + " ACG " +;
				" WHERE	ACG.ACG_FILIAL = '" + xFilial("ACG") + "' AND" +;
				"		ACG.ACG_CODIGO = '" + cCodigo + "' AND" +;
				"		ACG.D_E_L_E_T_ = ' '" +;
				" ORDER BY " + SqlOrder(IndexKey())
			
			cQuery	:= ChangeQuery(cQuery)
			// MemoWrite("TK280ACG.SQL", cQuery)
			DbSelectArea("ACG")
			DbCloseArea()
			DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'ACG', .F., .T.)
			
			For nI := 1 To Len(aStruct)
				If aStruct[nI][2] $ "NDL"
					TCSetField("ACG", aStruct[nI][1], aStruct[nI][2], aStruct[nI][3], aStruct[nI][4])
				Endif
			Next nI
		#ELSE
			MsSeek(xFilial("ACG")+cCodigo)
		#ENDIF
		
		INCLUI := .F.
		While	!Eof() 								.AND.;
			ACG->ACG_FILIAL == xFilial("ACG")	.AND.;
			ACG->ACG_CODIGO == cCodigo
		
		Aadd(aColsNew,Array(nUsado+1))
		For nI := 1 To nUsado
			If ( aHeadNew[nI,10] !=  "V" )
				aColsNew[Len(aColsNew)][nI] := FieldGet(FieldPos(aHeadNew[nI,2]))
			Else
				aColsNew[Len(aColsNew)][nI] := CriaVar(aHeadNew[nI,2],.T.)
			Endif
		Next nI
		aColsNew[Len(aColsNew)][nUsado+1] := .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valido a existencia do campo ACG_FILORI criado. Caso nao exista, assumo a filial corrente do SE1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPFilOrig > 0
			cFilOrig	:= aColsNew[Len(aColsNew)][nPFilOrig]
		Else
			cFilOrig	:= xFilial("SE1")
		Endif
		If aRdpTlc <> Nil
			DbSelectArea("SE1")
			DbSetOrder(1)
			If MsSeek(cFilOrig+	aColsNew[Len(aColsNew)][nPPrefix] + ;
					aColsNew[Len(aColsNew)][nPTitulo] + ;
					aColsNew[Len(aColsNew)][nPParcel] + ;
					aColsNew[Len(aColsNew)][nPTipo];
					)
				aValores := FaVlAtuCr()
				// [1]  Abatimentos
				// [2]  Correcao Monetaria
				// [3]  Juros
				// [4]  Acrescimo    - E1_SDACRES
				// [5]  Decrescimo   - E1_SDDECRE
				// [6]  Desconto
				// [7]  Valor Original do Titulo
				// [8]  Saldo do Titulo na Moeda do Titulo
				// [9]  Saldo do Titulo na Moeda Corrente
				// [10] Pagto Parcial
				// [11] Valor a ser Recebido na moeda do titulo
				// [12] Valor a ser Recebido na moeda corrente
				
				aRdpTlc[1][2]	:= aRdpTlc[1][2] + aValores[2]
				aRdpTlc[2][2]	:= aRdpTlc[2][2] + aValores[10]
				aRdpTlc[3][2]	:= aRdpTlc[3][2] + aValores[8]
				aRdpTlc[4][2]	:= aRdpTlc[4][2] + SE1->E1_SDACRES
				aRdpTlc[5][2]	:= aRdpTlc[5][2] + SE1->E1_SDDECRE
				aRdpTlc[6][2]	:= aRdpTlc[6][2] + aValores[9]
				aRdpTlc[7][2]	:= aRdpTlc[7][2] + aValores[1]
				aRdpTlc[8][2]	:= aRdpTlc[8][2] + aValores[6]
				aRdpTlc[9][2]	:= aRdpTlc[9][2] + aValores[7]
				aRdpTlc[10][2]	:= aRdpTlc[10][2] + aValores[3]
				aRdpTlc[11][2]	:= aRdpTlc[11][2] + aValores[11]
				aRdpTlc[12][2]	:= aRdpTlc[12][2] + aValores[12]
			Endif
		Endif
		
		DbSelectArea("ACG")
		DbSkip()
	End
	INCLUI := lAux
	
	#IFDEF TOP
		DbSelectArea("ACG")
		DbCloseArea()
		ChkFile("ACG")
	#ENDIF
Endif

If Empty(aColsNew)
	Aadd(aColsNew,Array(nUsado+1))
	For nI := 1 To nUsado
		aColsNew[Len(aColsNew)][nI] := CriaVar(aHeadNew[nI,2],.F.)
	Next nI
	aColsNew[Len(aColsNew)][nUsado+1] := .F.
Endif

// Faz um refresh no rodape
If aRdpTlc <> Nil
	For nI := 1 To Len(aRdpTlc)
		aRdpTlc[nI][1]:Refresh()
	Next nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrego a observa‡„o da cobranca.						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cObsMemo	:= ""
cEnceMemo	:= ""
cCancMemo	:= ""
DbSelectArea("ACF")
DbSetOrder(1)
If MsSeek(xFilial("ACF") + cCodigo)
	cObsMemo	:= MSMM(ACF->ACF_CODOBS,TamSx3("ACF_OBS")[1])
	cEnceMemo	:= MSMM(ACF->ACF_CODMOT,TamSx3("ACF_OBSMOT")[1])
	cCancMemo	:= MSMM(ACF->ACF_CCANC,TamSx3("ACF_OBSCAN")[1])
Endif

Return(.T.)
