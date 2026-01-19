#Include "Ctbr040.Ch"
#Include "PROTHEUS.Ch"

#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_CONTA 			2
#DEFINE 	COL_SEPARA2			3
#DEFINE 	COL_DESCRICAO		4
#DEFINE 	COL_SEPARA3			5
#DEFINE 	COL_SALDO_ANT    	6
#DEFINE 	COL_SEPARA4			7
#DEFINE 	COL_VLR_DEBITO   	8
#DEFINE 	COL_SEPARA5			9
#DEFINE 	COL_VLR_CREDITO  	10
#DEFINE 	COL_SEPARA6			11
#DEFINE 	COL_MOVIMENTO 		12
#DEFINE 	COL_SEPARA7			13
#DEFINE 	COL_SALDO_ATU 		14
#DEFINE 	COL_SEPARA8			15

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr040	³ Autor ³ Pilar S Albaladejo	³ Data ³ 12.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Analitico Sintetico Modelo 1			 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctbr040()                               			 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function Ctbcust()

// **********************************************
// Cria o arquivo de trabalho
// **********************************************
aCampos := {}
AADD(aCampos, { "CONTA"  , "C", 20 , 0 })
AADD(aCampos, { "DESCRI" , "C", 25 , 0 })
AADD(aCampos, { "SLDAN"  , "N", 14 , 2 })
AADD(aCampos, { "DEB01"  , "N", 14 , 2 })
AADD(aCampos, { "CRE01"  , "N", 14 , 2 })
AADD(aCampos, { "DEB02"  , "N", 14 , 2 })
AADD(aCampos, { "CRE02"  , "N", 14 , 2 })
AADD(aCampos, { "DEB03"  , "N", 14 , 2 })
AADD(aCampos, { "CRE03"  , "N", 14 , 2 })
AADD(aCampos, { "DEB04"  , "N", 14 , 2 })
AADD(aCampos, { "CRE04"  , "N", 14 , 2 })
AADD(aCampos, { "DEB05"  , "N", 14 , 2 })
AADD(aCampos, { "CRE05"  , "N", 14 , 2 })
AADD(aCampos, { "DEB06"  , "N", 14 , 2 })
AADD(aCampos, { "CRE06"  , "N", 14 , 2 })
AADD(aCampos, { "DEB07"  , "N", 14 , 2 })
AADD(aCampos, { "CRE07"  , "N", 14 , 2 })
AADD(aCampos, { "DEB08"  , "N", 14 , 2 })
AADD(aCampos, { "CRE08"  , "N", 14 , 2 })
AADD(aCampos, { "DEB09"  , "N", 14 , 2 })
AADD(aCampos, { "CRE09"  , "N", 14 , 2 })
AADD(aCampos, { "DEB10"  , "N", 14 , 2 })
AADD(aCampos, { "CRE10"  , "N", 14 , 2 })
AADD(aCampos, { "DEB11"  , "N", 14 , 2 })
AADD(aCampos, { "CRE11"  , "N", 14 , 2 })
AADD(aCampos, { "DEB12"  , "N", 14 , 2 })
AADD(aCampos, { "CRE12"  , "N", 14 , 2 })

cArqTra := CriaTrab(aCampos)
dbusearea( .T. ,, cArqtra, cArqtra, .T. , .F. )
cArqTra1:=Substr(cArqTra,1,7) + "1"

dbselectarea(cArqtra)
index on CONTA to &cArqtra1

// **********************************************
// Final da rotina
// **********************************************

wnrel   	:= "CTBR040"            //Nome Default do relatorio em Disco
m_pag       := 2
cNomeArq    :=""
aSetOfBook  :=""

aCtbMoeda	:= {}
cDesc1 		:= OemToAnsi(STR0001)	//"Este programa ira imprimir o Balancete de Verificacao Modelo 1 (80 Colunas), a"
cDesc2 		:= OemToansi(STR0002)   //"conta eh impressa limitando-se a 20 caracteres e sua descricao 30 caracteres,"
cDesc3		:= OemToansi(STR0016)   //"os valores impressao sao saldo anterior, debito, credito e saldo atual do periodo."
cString		:= "CT1"
titulo 		:= OemToAnsi(STR0003) 	//"Balancete de Verificacao"
lRet		:= .T.
nDivide		:= 1
lExterno 	:= .t. //wnRel <> Nil

Tamanho		:="M"
nLastKey 	:= 0
cPerg	 	:= "CTR040"
aReturn 	:= { OemToAnsi(STR0013), 1,OemToAnsi(STR0014), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
aLinha		:= {}
nomeProg  	:= "CTBR040"

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

li	:= 80

//CTR040SX1()

aQuadro := { "","","","","","","",""}

For nQuadro :=1 To Len(aQuadro)
	aQuadro[nQuadro] := Space(Len(CriaVar("CT1_CONTA")))
Next

CtbCarTxt()

Pergunte("CTR040",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros								  ³
//³ mv_par01				// Data Inicial                  	  		  ³
//³ mv_par02				// Data Final                        		  ³
//³ mv_par03				// Conta Inicial                         	  ³
//³ mv_par04				// Conta Final  							  ³
//³ mv_par05				// Imprime Contas: Sintet/Analit/Ambas   	  ³
//³ mv_par06				// Set Of Books				    		      ³
//³ mv_par07				// Saldos Zerados?			     		      ³
//³ mv_par08				// Moeda?          			     		      ³
//³ mv_par09				// Pagina Inicial  		     		    	  ³
//³ mv_par10				// Saldos? Reais / Orcados	/Gerenciais   	  ³
//³ mv_par11				// Quebra por Grupo Contabil?		    	  ³
//³ mv_par12				// Filtra Segmento?					    	  ³
//³ mv_par13				// Conteudo Inicial Segmento?		   		  ³
//³ mv_par14				// Conteudo Final Segmento?		    		  ³
//³ mv_par15				// Conteudo Contido em?				    	  ³
//³ mv_par16				// Imprime Coluna Mov ?				    	  ³
//³ mv_par17				// Salta linha sintetica ?			    	  ³
//³ mv_par18				// Imprime valor 0.00    ?			    	  ³
//³ mv_par19				// Imprimir Codigo? Normal / Reduzido  		  ³
//³ mv_par20				// Divide por ?                   			  ³
//³ mv_par21				// Imprimir Ate o segmento?			   		  ³
//³ mv_par22				// Posicao Ant. L/P? Sim / Nao         		  ³
//³ mv_par23				// Data Lucros/Perdas?                 		  ³
//ª mv_par24				// Imprime Quadros Contábeis?						  ª
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//If ! lExterno
wnrel	:= "CTBR040"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)
//Endif

If nLastKey == 27
	Set Filter To
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par06)
	lRet := .F.
Else
	aSetOfBook := CTBSetOf(mv_par06)
Endif

If mv_par20 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par20 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par20 == 4		// Divide por milhao
	nDivide := 1000000
EndIf

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par08,nDivide)
	If Empty(aCtbMoeda[1])
		Help(" ",1,"NOMOEDA")
		lRet := .F.
	Endif
Endif

If !lRet
	Set Filter To
	Return
EndIf

If mv_par16 == 1 //.And. ! lExterno	// Se imprime saldo movimento do periodo -> tamanho relatorio = 220
	tamanho := "G"
EndIf

//If ! lExterno
SetDefault(aReturn,cString,,,Tamanho,If(Tamanho="G",2,1))
//Endif

If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| CTR040Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,nDivide,lExterno)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR040IMP ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relatorio -> Balancete Verificacao Modelo 1        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR040Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd       - A‡ao do Codeblock                             ³±±
±±³          ³ WnRel      - T¡tulo do relat¢rio                           ³±±
±±³          ³ cString    - Mensagem                                      ³±±
±±³          ³ aSetOfBook - Matriz ref. Config. Relatorio                 ³±±
±±³          ³ aCtbMoeda  - Matriz ref. a moeda                           ³±±
±±³          ³ nDivide    - Valor para divisao de valores                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR040Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda,nDivide,lExterno)


dbselectarea("SZ6")   // PERIODOS CONTABEIS
dbgotop()
store mv_par01 to _ano1
dbseek(xFilial("SZ6")+dtos(mv_par01))
mv_par02g := mv_par02

_PrimVez := 1
do while !eof() .And. SZ6->Z6_FILIAL == xFilial("SZ6") .AND. SZ6->Z6_DATAF <= mv_par02g
	cPicture    :=""
	cDescMoeda  :=""
	cCodMasc    :=""
	cMascara    :=""
	nDecimais   := 0
	
	aColunas	:= {}
	CbTxt		:= Space(10)
	CbCont		:= 0
	limite		:= 132
	cabec1   	:= ""
	cabec2   	:= ""
	cSeparador	:= ""
	cGrupo		:= ""
	cArqTmp     := "cArqTmp"
	//dDataIni 	:= mv_par01
	//dDataFim 	:= mv_par02
	
	dDataIni 	:= Z6_DATAI   //mv_par01
	dDataFim 	:= Z6_DATAF   //mv_par02
	mv_par01    := dDataIni
	mv_par02    := dDataFim
	
	lFirstPage	:= .T.
	lJaPulou	   := .F.
	lPrintZero	:= Iif(mv_par18==1,.T.,.F.)
	lPula		:= Iif(mv_par17==1,.T.,.F.)
	lNormal		:= Iif(mv_par19==1,.T.,.F.)
	lVlrZerado	:= Iif(mv_par07==1,.T.,.F.)
	l132		   := .T.
	nTotDeb		:= 0
	nTotCrd		:= 0
	nTotMov		:= 0
	nGrpDeb		:= 0
	nGrpCrd		:= 0
	cSegAte   	:= mv_par21
	nDigitAte	:= 0
	lImpAntLP	:= Iif(mv_par22 == 1,.T.,.F.)
	dDataLP		:= mv_par23
	
	cDescMoeda 	:= Alltrim(aCtbMoeda[2])
	nDecimais 	:= DecimalCTB(aSetOfBook,mv_par08)
	
	If Empty(aSetOfBook[2])
		cMascara := GetMv("MV_MASCARA")
	Else
		cMascara 	:= RetMasCtb(aSetOfBook[2],@cSeparador)
	EndIf
	cPicture 		:= aSetOfBook[4]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega titulo do relatorio: Analitico / Sintetico			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF mv_par05 == 1
		Titulo:=	OemToAnsi(STR0009)	//"BALANCETE DE VERIFICACAO SINTETICO DE "
	ElseIf mv_par05 == 2
		Titulo:=	OemToAnsi(STR0006)	//"BALANCETE DE VERIFICACAO ANALITICO DE "
	ElseIf mv_par05 == 3
		Titulo:=	OemToAnsi(STR0017)	//"BALANCETE DE VERIFICACAO DE "
	EndIf
	
	Titulo += 	DTOC(mv_par01) + OemToAnsi(STR0007) + Dtoc(mv_par02) + ;
	OemToAnsi(STR0008) + cDescMoeda + CtbTitSaldo(mv_par10)
	
	If nDivide > 1
		Titulo += " (" + OemToAnsi(STR0021) + Alltrim(Str(nDivide)) + ")"
	EndIf
	
	If mv_par16 == 1 //.And. ! lExterno		// Se imprime saldo movimento do periodo
		cabec1 := Iif (cPaisLoc<>"MEX" ,OemToAnsi(STR0004),OemToAnsi(STR0022))  //"|  CODIGO              |   D  E  S  C  R  I  C  A  O    |   SALDO ANTERIOR  |    DEBITO     |    CREDITO   | MOVIMENTO DO PERIODO |   SALDO ATUAL    |"
		tamanho := "G"
		limite	:= 220
		l132	:= .F.
	Else
		cabec1 := Iif (cPaisLoc<>"MEX" ,OemToAnsi(STR0005),OemToAnsi(STR0023))  //"|  CODIGO               |   D  E  S  C  R  I  C  A  O    |   SALDO ANTERIOR  |      DEBITO    |      CREDITO   |   SALDO ATUAL     |"
	Endif
	
	If l132
		aColunas := { 000,001, 024, 025, 057,058, 077, 078, 094, 095, 111, , , 112, 131 }
	Else
		aColunas := { 000,001, 030, 032, 080,082, 112, 114, 131, 133, 151, 153, 183,185,219}
	Endif
	
	//If ! lExterno
	m_pag := mv_par09
	//Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Arquivo Temporario para Impressao							  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
	CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
	mv_par01,mv_par02,"CT7","",mv_par03,mv_par04,,,,,,,mv_par08,;
	mv_par10,aSetOfBook,mv_par12,mv_par13,mv_par14,mv_par15,;
	l132,.F.,mv_par11,,lImpAntLP,dDataLP,nDivide,lVlrZerado)},;
	OemToAnsi(OemToAnsi(STR0015)),;  //"Criando Arquivo Tempor rio..."
	OemToAnsi(STR0003))  				//"Balancete Verificacao"
	
	// Verifica Se existe filtragem Ate o Segmento
	If !Empty(cSegAte)
		For n := 1 to Val(cSegAte)
			nDigitAte += Val(Subs(cMascara,n,1))
		Next
	EndIf
	
	
	dbSelectArea("cArqTmp")
	//dbSetOrder(1)
	dbGoTop()
	
	SetRegua(RecCount())
	
	cGrupo := GRUPO
	
	While !Eof()
		
		If lEnd
			@Prow()+1,0 PSAY OemToAnsi(STR0010)   //"***** CANCELADO PELO OPERADOR *****"
			Exit
		EndIF
		
		IncRegua()
		
		******************** "FILTRAGEM" PARA IMPRESSAO *************************
		
		If mv_par05 == 1					// So imprime Sinteticas
			If TIPOCONTA == "2"
				dbSkip()
				Loop
			EndIf
		ElseIf mv_par05 == 2				// So imprime Analiticas
			If TIPOCONTA == "1"
				dbSkip()
				Loop
			EndIf
		EndIf
		
		//Filtragem ate o Segmento ( antigo nivel do SIGACON)
		If !Empty(cSegAte)
			If Len(Alltrim(CONTA)) > nDigitAte
				dbSkip()
				Loop
			Endif
		EndIf
		
		
		************************* ROTINA DE IMPRESSAO *************************
		
		If mv_par11 == 1							// Grupo Diferente - Totaliza e Quebra
			If cGrupo != GRUPO
				@li,00 PSAY REPLICATE("-",limite)
				li+=2
				@li,00 PSAY REPLICATE("-",limite)
				li++
				@li,aColunas[COL_SEPARA1] PSAY "|"
				@li,39 PSAY OemToAnsi(STR0020) + cGrupo + ") : "  		//"T O T A I S  D O  G R U P O: "
				@li,aColunas[COL_SEPARA4] PSAY "|"
				ValorCTB(nGrpDeb,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1", , , , , ,lPrintZero)
				@li,aColunas[COL_SEPARA5] PSAY "|"
				ValorCTB(nGrpCrd,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2", , , , , ,lPrintZero)
				@li,aColunas[COL_SEPARA6] PSAY "|"
				@li,aColunas[COL_SEPARA8] PSAY "|"
				li++
				li			:= 60
				cGrupo	:= GRUPO
				nGrpDeb	:= 0
				nGrpCrd	:= 0
			EndIf
		Else
			If NIVEL1				// Sintetica de 1o. grupo
				li 	:= 60
			EndIf
		EndIf
		
		IF li > 58
			If !lFirstPage
				@Prow()+1,00 PSAY	Replicate("-",limite)
			EndIf
			CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
			lFirstPage := .F.
		End
		
		@ li,aColunas[COL_SEPARA1] 		PSAY "|"
		If lNormal
			If TIPOCONTA == "2" 		// Analitica -> Desloca 2 posicoes
				If l132
					EntidadeCTB(CONTA,li,aColunas[COL_CONTA]+2,21,.F.,cMascara,cSeparador)
				Else
					EntidadeCTB(CONTA,li,aColunas[COL_CONTA]+2,27,.F.,cMascara,cSeparador)
				EndIf
			Else
				If l132
					EntidadeCTB(CONTA,li,aColunas[COL_CONTA],23,.F.,cMascara,cSeparador)
				Else
					EntidadeCTB(CONTA,li,aColunas[COL_CONTA],29,.F.,cMascara,cSeparador)
				EndIf
			EndIf
		Else
			If TIPOCONTA == "2"		// Analitica -> Desloca 2 posicoes
				@li,aColunas[COL_CONTA] PSAY Alltrim(CTARES)
			Else
				@li,aColunas[COL_CONTA] PSAY Alltrim(CTARES)
			EndIf
		EndIf
		@ li,aColunas[COL_SEPARA2] 		PSAY "|"
		If !l132
			@ li,aColunas[COL_DESCRICAO] 	PSAY Substr(DESCCTA,1,60)
		Else
			@ li,aColunas[COL_DESCRICAO] 	PSAY Substr(DESCCTA,1,31)
		Endif
		@ li,aColunas[COL_SEPARA3]		PSAY "|"
		ValorCTB(SALDOANT,li,aColunas[COL_SALDO_ANT],17,nDecimais,.T.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA4]		PSAY "|"
		ValorCTB(SALDODEB,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA5]		PSAY "|"
		ValorCTB(SALDOCRD,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA6]		PSAY "|"
		If !l132
			ValorCTB(MOVIMENTO,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,NORMAL, , , , , ,lPrintZero)
			@ li,aColunas[COL_SEPARA7] PSAY "|"
		Endif
		ValorCTB(SALDOATU,li,aColunas[COL_SALDO_ATU],17,nDecimais,.T.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA8] PSAY "|"
		
		
		lJaPulou := .F.
		
		If lPula .And. TIPOCONTA == "1"				// Pula linha entre sinteticas
			li++
			@ li,aColunas[COL_SEPARA1] PSAY "|"
			@ li,aColunas[COL_SEPARA2] PSAY "|"
			@ li,aColunas[COL_SEPARA3] PSAY "|"
			@ li,aColunas[COL_SEPARA4] PSAY "|"
			@ li,aColunas[COL_SEPARA5] PSAY "|"
			@ li,aColunas[COL_SEPARA6] PSAY "|"
			If !l132
				@ li,aColunas[COL_SEPARA7] PSAY "|"
				@ li,aColunas[COL_SEPARA8] PSAY "|"
			Else
				@ li,aColunas[COL_SEPARA8] PSAY "|"
			EndIf
			li++
			lJaPulou := .T.
		Else
			li++
		EndIf
		
		************************* FIM   DA  IMPRESSAO *************************
		
		// **********************************************
		// Alimenta o arquivo de trabalho
		// **********************************************
		
		_CONTA   := Alltrim(CONTA)
		_DESCC   := Substr(DESCCTA,1,31)
		_SLDAN   := SALDOANT
		do case
			case month(dDataIni) == 1 .and. (year(dDataIni)==year(_ano1))
				_DEB01   := SALDODEB
				_CRE01   := SALDOCRD
			case month(dDataIni) == 2 .and. (year(dDataIni)==year(_ano1))
				_DEB02   := SALDODEB
				_CRE02   := SALDOCRD
			case month(dDataIni) == 3 .and. (year(dDataIni)==year(_ano1))
				_DEB03   := SALDODEB
				_CRE03   := SALDOCRD
			case month(dDataIni) == 4 .and. (year(dDataIni)==year(_ano1))
				_DEB04   := SALDODEB
				_CRE04   := SALDOCRD
			case month(dDataIni) == 5 .and. (year(dDataIni)==year(_ano1))
				_DEB05   := SALDODEB
				_CRE05   := SALDOCRD
			case month(dDataIni) == 6 .and. (year(dDataIni)==year(_ano1))
				_DEB06   := SALDODEB
				_CRE06   := SALDOCRD
			case month(dDataIni) == 7 .and. (year(dDataIni)==year(_ano1))
				_DEB07   := SALDODEB
				_CRE07   := SALDOCRD
			case month(dDataIni) == 8 .and. (year(dDataIni)==year(_ano1))
				_DEB08   := SALDODEB
				_CRE08   := SALDOCRD
			case month(dDataIni) == 9 .and. (year(dDataIni)==year(_ano1))
				_DEB09   := SALDODEB
				_CRE09   := SALDOCRD
			case month(dDataIni) == 10 .and. (year(dDataIni)==year(_ano1))
				_DEB10   := SALDODEB
				_CRE10   := SALDOCRD
			case month(dDataIni) == 11 .and. (year(dDataIni)==year(_ano1))
				_DEB11   := SALDODEB
				_CRE11   := SALDOCRD
			case month(dDataIni) == 12 .and. (year(dDataIni)==year(_ano1))
				_DEB12   := SALDODEB
				_CRE12   := SALDOCRD
		endcase
		
		dbselectarea(cArqtra)
		
		if dbseek(TRIM(_CONTA))
			RecLock(cArqTra,.F.)
		else
			RecLock(cArqTra,.T.)
		endif
		
		CONTA   := _CONTA
		DESCRI  := _DESCC
		If _PrimVez == 1
   		   SLDAN   := _SLDAN
        Endif
		
		do case
			case month(dDataIni) == 1  .and. (year(dDataIni)==year(_ano1))

				DEB01  := _DEB01
				CRE01  := _CRE01
			case month(dDataIni) == 2  .and. (year(dDataIni)==year(_ano1))
				DEB02  := _DEB02
				CRE02  := _CRE02
			case month(dDataIni) == 3  .and. (year(dDataIni)==year(_ano1))
				DEB03  := _DEB03
				CRE03  := _CRE03
			case month(dDataIni) == 4  .and. (year(dDataIni)==year(_ano1))
				DEB04  := _DEB04
				CRE04  := _CRE04
			case month(dDataIni) == 5  .and. (year(dDataIni)==year(_ano1))
				DEB05  := _DEB05
				CRE05  := _CRE05
			case month(dDataIni) == 6  .and. (year(dDataIni)==year(_ano1))
				DEB06  := _DEB06
				CRE06  := _CRE06
			case month(dDataIni) == 7  .and. (year(dDataIni)==year(_ano1))
				DEB07  := _DEB07
				CRE07  := _CRE07
			case month(dDataIni) == 8  .and. (year(dDataIni)==year(_ano1))
				DEB08  := _DEB08
				CRE08  := _CRE08
			case month(dDataIni) == 9  .and. (year(dDataIni)==year(_ano1))
				DEB09  := _DEB09
				CRE09  := _CRE09
			case month(dDataIni) == 10 .and. (year(dDataIni)==year(_ano1))
				DEB10  := _DEB10
				CRE10  := _CRE10
			case month(dDataIni) == 11 .and. (year(dDataIni)==year(_ano1))
				DEB11  := _DEB11
				CRE11  := _CRE11
			case month(dDataIni) == 12 .and. (year(dDataIni)==year(_ano1))
				DEB12  := _DEB12
				CRE12  := _CRE12
		endcase
		MsUnLock()
		
//		u_showtrb(cArqTra)
		
		
		dbSelectArea("cArqTmp")
		
		
		
		// **********************************************
		// Fim da rotina
		// **********************************************
		
		If mv_par05 == 1					// So imprime Sinteticas - Soma Sinteticas
			If TIPOCONTA == "1"
				If NIVEL1
					nTotDeb += SALDODEB
					nTotCrd += SALDOCRD
					nGrpDeb += SALDODEB
					nGrpCrd += SALDOCRD
				EndIf
			EndIf
		Else									// Soma Analiticas
			If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
				If TIPOCONTA == "2"
					nTotDeb += SALDODEB
					nTotCrd += SALDOCRD
					nGrpDeb += SALDODEB
					nGrpCrd += SALDOCRD
				EndIf
			Else							//Se tiver filtragem, somo somente as sinteticas
				If TIPOCONTA == "1"
					If NIVEL1
						nTotDeb += SALDODEB
						nTotCrd += SALDOCRD
						nGrpDeb += SALDODEB
						nGrpCrd += SALDOCRD
					EndIf
				EndIf
			Endif
		EndIf
		
		dbSkip()
		If lPula .And. TIPOCONTA == "1" 			// Pula linha entre sinteticas
			If !lJaPulou
				@ li,aColunas[COL_SEPARA1] PSAY "|"
				@ li,aColunas[COL_SEPARA2] PSAY "|"
				@ li,aColunas[COL_SEPARA3] PSAY "|"
				@ li,aColunas[COL_SEPARA4] PSAY "|"
				@ li,aColunas[COL_SEPARA5] PSAY "|"
				@ li,aColunas[COL_SEPARA6] PSAY "|"
				If !l132
					@ li,aColunas[COL_SEPARA7] PSAY "|"
					@ li,aColunas[COL_SEPARA8] PSAY "|"
				Else
					@ li,aColunas[COL_SEPARA8] PSAY "|"
				EndIf
				li++
			EndIf
		EndIf
		
	EndDO
	
	IF li != 80 .And. !lEnd
		IF li > 58
			@Prow()+1,00 PSAY	Replicate("-",limite)
			CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
			li++
		End
		If mv_par11 == 1							// Grupo Diferente - Totaliza e Quebra
			If cGrupo != GRUPO
				@li,00 PSAY REPLICATE("-",limite)
				li++
				@li,aColunas[COL_SEPARA1] PSAY "|"
				@li,39 PSAY OemToAnsi(STR0020) + cGrupo + ") : "  		//"T O T A I S  D O  G R U P O: "
				@li,aColunas[COL_SEPARA4] PSAY "|"
				ValorCTB(nGrpDeb,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1", , , , , ,lPrintZero)
				@li,aColunas[COL_SEPARA5] PSAY "|"
				ValorCTB(nGrpCrd,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2", , , , , ,lPrintZero)
				@li,aColunas[COL_SEPARA6] PSAY "|"
				If !l132
					nTotMov := nTotMov + (nGrpCrd - nGrpDeb)
					If Round(NoRound(nTotMov,3),2) < 0
						ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
					ElseIf Round(NoRound(nTotMov,3),2) > 0
						ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
					EndIf
					@ li,aColunas[COL_SEPARA7] PSAY "|"
				Endif
				@li,aColunas[COL_SEPARA8] PSAY "|"
				li++
				@li,00 PSAY REPLICATE("-",limite)
				li+=2
			EndIf
		EndIf
		
		@li,00 PSAY REPLICATE("-",limite)
		li++
		@li,aColunas[COL_SEPARA1] PSAY "|"
		@li,39 PSAY OemToAnsi(STR0011)  		//"T O T A I S  D O  M E S : "
		@li,aColunas[COL_SEPARA4] PSAY "|"
		ValorCTB(nTotDeb,li,aColunas[COL_VLR_DEBITO],16,nDecimais,.F.,cPicture,"1", , , , , ,lPrintZero)
		@li,aColunas[COL_SEPARA5] PSAY "|"
		ValorCTB(nTotCrd,li,aColunas[COL_VLR_CREDITO],16,nDecimais,.F.,cPicture,"2", , , , , ,lPrintZero)
		@li,aColunas[COL_SEPARA6] PSAY "|"
		If !l132
			nTotMov := nTotMov + (nTotCrd - nTotDeb)
			If Round(NoRound(nTotMov,3),2) < 0
				ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"1", , , , , ,lPrintZero)
			ElseIf Round(NoRound(nTotMov,3),2) > 0
				ValorCTB(nTotMov,li,aColunas[COL_MOVIMENTO],17,nDecimais,.T.,cPicture,"2", , , , , ,lPrintZero)
			EndIf
			@li,aColunas[COL_SEPARA7] PSAY "|"
		EndIf
		@li,aColunas[COL_SEPARA8] PSAY "|"
		li++
		@li,00 PSAY REPLICATE("-",limite)
		li++
		@li,0 PSAY " "
		If ! lExterno
			roda(cbcont,cbtxt,"M")
		Endif
		Set Filter To
	EndIF
	
	If mv_par24 ==1
		ImpQuadro(Tamanho,X3USO("CT2_DCD"),dDataFim,mv_par08,aQuadro,cDescMoeda,nomeprog,(If (lImpAntLP,dDataLP,cTod(""))),cPicture,nDecimais,lPrintZero,mv_par10)
	EndIf
	
	dbSelectArea("cArqTmp")
	Set Filter To
	dbCloseArea()
	If Select("cArqTmp") == 0
		FErase(cArqTmp+GetDBExtension())
		FErase(cArqTmp+OrdBagExt())
	EndIF
	
	_PrimVez := 2
	
	dbselectarea("SZ6")
	dbskip()
	
enddo


// **********************************************
// Imprime arquivo de trabalho
// **********************************************
li:=0
WorkImp()

// ************************************************
// Final da rotina de impressao
// ************************************************

If aReturn[5] = 1 //.And. ! lExterno
	Set Printer To
	Commit
	Ourspool(wnrel)
EndIf

/*/
dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
If Select("cArqTmp") == 0
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIF
dbselectArea("CT2")
/*/


//If ! lExterno
MS_FLUSH()
//Endif


Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CT040Valid³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 24.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Perguntas                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct040Valid(cSetOfBook)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Config. Relatorio                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function Ct040Valid(cSetOfBook)

aSaveArea:= GetArea()
lRet		:= .T.

If !Empty(cSetOfBook)
	dbSelectArea("CTN")
	dbSetOrder(1)
	If !dbSeek(xfilial()+cSetOfBook)
		aSetOfBook := ("","",0,"","")
		Help(" ",1,"NOSETOFB")
		lRet := .F.
	EndIf
EndIf

RestArea(aSaveArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³     ³Autor ³  Lucimara Soares     ³Data³ 04/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas do relatório                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTR040SX1()

aArea 	:= GetArea()

//Grupo de perguntas do relatorio Balancete Modelo 1(CTR040)

aPergs 		:= {}

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe se deseja imprimir os")
Aadd(aHelpPor,"Quadros contábeis, ao final do ")
Aadd(aHelpPor,"Relatorio")

Aadd(aHelpEng,"Inform if you wish to print")
Aadd(aHelpEng,"the Statement table at the end of")
Aadd(aHelpEng,"the report.")

Aadd(aHelpSpa,"Informe se desea imprimir los")
Aadd(aHelpSpa,"cuadros contabiles, después")
Aadd(aHelpspa,"del informe.")

Aadd(aPergs,{"Imp Quadros Contabeis?","Imp Cuadros Contabiles?","Print Statement?","mv_chp","N",1,0,0,"C","CTBOpQuad(mv_par24==1)","mv_par24","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})

AjustaSx1("CTR040",aPergs)

return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBCUST   ºAutor  ³Microsiga           º Data ³  05/14/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao auxiliar para a impressao de informacoes contabeis   º±±
±±º          ³para a importacao pelo pessoal da Assecont                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function workimp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o cabecalho.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_xvez  := 1
cabec1 :="Codigo      Descricao                    Saldo Anter.        Jan           Fev            Mar             Abr           Mai             Jun            Jul            Ago            Set            Out            Nov           Dez         Acumulado"
cabec2 :="                                                                                                                                                                                                                                                     "
*****     XXXXXXXXXXX X------------------------X  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX
*****               1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0          1         2         3         4         5         6
*****     0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
   
// Solicitacao no dia 03/julho da Marta para considerar o saldo anterior no acumulado do periodo (ultima coluna)

dbselectarea(cArqTra)
dbgotop()
do while ! eof()
	IncRegua()              // Termometro de Impressao
	
	If _xvez == 1
		li++
		@ li, 000 PSAY cabec1
		li++
		_xvez := 2
	Endif
	_sm01 := (DEB01 - CRE01)
	_sm02 := (DEB02 - CRE02)
	_sm03 := (DEB03 - CRE03)
	_sm04 := (DEB04 - CRE04)
	_sm05 := (DEB05 - CRE05)
	_sm06 := (DEB06 - CRE06)
	_sm07 := (DEB07 - CRE07)
	_sm08 := (DEB08 - CRE08)
	_sm09 := (DEB09 - CRE09)
	_sm10 := (DEB10 - CRE10)
	_sm11 := (DEB11 - CRE11)
	_sm12 := (DEB12 - CRE12)
	_totm := _sm01+_sm02+_sm03+_sm04+_sm05+_sm06+_sm07+_sm08+_sm09+_sm10+_sm11+_sm12
	
	_wCONTA := CONTA
	@ li, 000 PSAY  Left(CONTA,11)
	@ li, 012 PSAY  Left(DESCRI,25)
	If Left(CONTA,1) $ "34"
    	@ li, 039 PSAY 0.00         Picture "@E 999,999,999.99"
    	_xsldant := 0
   Else
  	   @ li, 039 PSAY SLDAN * (-1) Picture "@E 999,999,999.99"
  	   _xsldant := SLDAN * (-1)
   Endif

	/*/
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Saldo do exercicio anterior       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	sldexerc()
	
	dbselectarea("SZ7")
	dbsetorder(1)
	if !dbseek(xFilial("SZ7")+str(year(_ano1)-1,4)+_wCONTA)
		@ li, 039 PSAY  0.00           Picture "@E 99,999,999.99"
	else
		IF LEFT(_wCONTA,1) $ "34"
			// Receita/Despesa
			@ li, 039 PSAY  0.00           Picture "@E 99,999,999.99"
		ELSE
			@ li, 039 PSAY SZ7->Z7_SALDO   Picture "@E 99,999,999.99"
		ENDIF
	endif
	/*/
	dbselectarea(cArqTra) 
	

	@ li, 055 PSAY  (DEB01-CRE01)       Picture "@E 999,999,999.99"
	@ li, 070 PSAY  (DEB02-CRE02)       Picture "@E 999,999,999.99"
	@ li, 085 PSAY  (DEB03-CRE03)       Picture "@E 999,999,999.99"
	@ li, 100 PSAY  (DEB04-CRE04)       Picture "@E 999,999,999.99"
	@ li, 115 PSAY  (DEB05-CRE05)       Picture "@E 999,999,999.99"
	@ li, 130 PSAY  (DEB06-CRE06)       Picture "@E 999,999,999.99"
	@ li, 145 PSAY  (DEB07-CRE07)       Picture "@E 999,999,999.99"
	@ li, 160 PSAY  (DEB08-CRE08)       Picture "@E 999,999,999.99"
	@ li, 175 PSAY  (DEB09-CRE09)       Picture "@E 999,999,999.99"
	@ li, 190 PSAY  (DEB10-CRE10)       Picture "@E 999,999,999.99"
	@ li, 205 PSAY  (DEB11-CRE11)       Picture "@E 999,999,999.99"
	@ li, 219 PSAY  (DEB12-CRE12)       Picture "@E 999,999,999.99"
 //@ li, 223 PSAY  (_totm)             Picture "@E 999,999,999.99"
	@ li, 235 PSAY  _xsldant + (_totm)  Picture "@E 9,999,999,999.99"
	
	li:=li+1
	
	DbSelectArea(cArqTra)
	DbSkip()
	
Enddo

return


/*/
Static function sldexerc

dbselectarea("SZ7")
dbsetorder(1)
if dbseek(xFilial("SZ7")+str(year(_ano1),4)+_wCONTA)
	reclock("SZ7",.F.)
else
	reclock("SZ7",.T.)
endif
SZ7->Z7_FILIAL := xFilial("SZ7")
SZ7->Z7_ANO    := str(year(_ano1),4)
SZ7->Z7_CONTA  := _wCONTA
SZ7->Z7_SALDO  := _totm
msunlock()

return
/*/
