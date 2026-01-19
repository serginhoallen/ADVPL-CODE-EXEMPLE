#Include "Ctbr040.Ch"
#Include "PROTHEUS.Ch"

#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_CONTA 			2
#DEFINE 	COL_SEPCUSTO		3
#DEFINE 	COL_CUSTO			4
#DEFINE 	COL_SEPARA2			5
#DEFINE 	COL_DESCRICAO		6
#DEFINE 	COL_SEPARA3			7
#DEFINE 	COL_SALDO_ANT    	8
#DEFINE 	COL_SEPARA4			9
#DEFINE 	COL_VLR_DEBITO   	10
#DEFINE 	COL_SEPARA5			11
#DEFINE 	COL_VLR_CREDITO  	12
#DEFINE 	COL_SEPARA6			13
#DEFINE 	COL_MOVIMENTO 		14
#DEFINE 	COL_SEPARA7			15
#DEFINE 	COL_SALDO_ATU 		16
#DEFINE 	COL_SEPARA8			17


/*/
Balancete Analitico Sintetico Modelo 1	- Centro de Custo
Data: 29/06/2015
/*/
user Function DW_CUSTCC()
	Local aIndice := {}
	aCampos := {}
	AADD(aCampos, { "CONTA"  , "C", 20 , 0 })
	AADD(aCampos, { "CUSTO"  , "C", 09 , 0 })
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
	
	cArqTra := GetNextAlias()//CriaTrab(aCampos)
	//dbusearea( .T. ,, cArqtra, cArqtra, .T. , .F. )
	//cArqTra1:=Substr(cArqTra,1,7) + "1"
	aAdd(aIndice,"CONTA+CUSTO")
	aTmpTable := U_USCriaTMP(aCampos,aIndice,cArqTra)
	oTmpTable := aTmpTable[1]
	dbselectarea(cArqtra)
	//index on CONTA+CUSTO to &cArqtra1
		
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
	lExterno 	:= .t.
	
	Tamanho		:="M"
	nLastKey 	:= 0
	cPerg	 	:= "CTR180"
	aReturn 	:= { OemToAnsi(STR0013), 1,OemToAnsi(STR0014), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
	aLinha		:= {}
	nomeProg  	:= "CTBR040"
	
	If ( !AMIIn(34) )
		Return
	EndIf
	
	li	:= 80
	
	//CTR040SX1()
	
	aQuadro := { "","","","","","","",""}
	
	For nQuadro :=1 To Len(aQuadro)
		aQuadro[nQuadro] := Space(Len(CriaVar("CT1_CONTA")))
	Next
	
	CtbCarTxt()
	
	li 		:= 80
	m_pag	:= 1
	
	Pergunte(cPerg,.T.)
	
	//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?	//?Variaveis utilizadas para parametros					  	   	?	//?mv_par01				// Data Inicial              	       	?	//?mv_par02				// Data Final                          	?	//?mv_par03				// Conta Inicial                       	?	//?mv_par04				// Conta Final  					   	?	//?mv_par05				// Do Centro de Custo                  	?	//?mv_par06				// Ate Centro de Custo                 	?	//?mv_par07				// Imprime Contas: Sintet/Analit/Ambas 	?	//?mv_par08				// Set Of Books				    	   	?	//?mv_par09				// Saldos Zerados?			     	  	?	//?mv_par10				// Moeda?          			     	   	?	//?mv_par11				// Pagina Inicial  		     		   	?	//?mv_par12				// Saldos? Reais / Orcados	/Gerenciais	?	//?mv_par13				// Quebra por Grupo Contabil?		   	?	//?mv_par14				// Imprimir ate o Segmento?			   	?	//?mv_par15				// Filtra Segmento?					   	?	//?mv_par16				// Conteudo Inicial Segmento?		   	?	//?mv_par17				// Conteudo Final Segmento?		       	?	//?mv_par18				// Conteudo Contido em?				   	?	//?mv_par19				// Imprime Coluna Mov ?				   	?	//?mv_par20				// Pula Pagina                         	?	//?mv_par21				// Salta linha sintetica ?			    ?	//?mv_par22				// Imprime valor 0.00    ?			    ?	//?mv_par23				// Imprimir CC?Normal / Reduzido       	?	//?mv_par24				// Divide por ?                   		?	//?mv_par25				// Imprime Cod. Conta ? Normal/Reduzido ?	//?mv_par26				// Posicao Ant. L/P? Sim / Nao         	?	//?mv_par27 				// Data Lucros/Perdas?                	?	//?mv_par28				// C.Custo ate o Segmento?			   	?	//?mv_par29				// Filtra Segmento?					   	?	//?mv_par30				// Conteudo Inicial Segmento?		   	?	//?mv_par31				// Conteudo Final Segmento?		       	?	//?mv_par32				// Conteudo Contido em?				   	?	//?mv_par33				// Imprime C.C: Sintet/Analit/Ambas 	?	//?mv_par34				// Rec./Desp. Anterior Zeradas?			?	//?mv_par35				// Grupo Receitas/Despesas?      		?	//?mv_par36				// Data de Zeramento Receita/Despesas?	?	//?mv_par37				// Selecao de Filiais					?	//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?	
	wnrel	:= "CTBR040"
	wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)
	
	If nLastKey == 27
		Set Filter To
		Return
	Endif
	
	If !ct040Valid(mv_par08)
		lRet := .F.
	Else
		aSetOfBook := CTBSetOf(mv_par08)
	Endif
	
	If mv_par24 == 2			// Divide por cem
		nDivide := 100
	ElseIf mv_par24 == 3		// Divide por mil
		nDivide := 1000
	ElseIf mv_par24 == 4		// Divide por milhao
		nDivide := 1000000
	EndIf
	
	If lRet
		aCtbMoeda  	:= CtbMoeda(mv_par10,nDivide)
		If Empty(aCtbMoeda[1])
			Help(" ",1,"NOMOEDA")
			lRet := .F.
		Endif
	Endif
	
	If mv_par19 == 1
		tamanho := "G"
	EndIf
	
	SetDefault(aReturn,cString,,,Tamanho,If(Tamanho="G",2,1))
	
	If nLastKey == 27
		Set Filter To
		Return
	Endif
	
	RptStatus({|lEnd| CTR040Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,nDivide,lExterno)})
	
Return

/*/
Imprime relatorio -> Balancete Verificacao Modelo 1
Sintaxe   ?TR040Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda)
Parametros?lEnd       - A놹o do Codeblock
?WnRel      - T?ulo do relat?io
?cString    - Mensagem
?aSetOfBook - Matriz ref. Config. Relatorio
?aCtbMoeda  - Matriz ref. a moeda
?nDivide    - Valor para divisao de valores
/*/
Static Function CTR040Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda,nDivide,lExterno)
	Local cArqTmp		:= ""
	Local cFiltro		:= ""
	Local dDataLP		:= mv_par27
	Local dDataFim		:= mv_par02
	Local lVlrZerado	:= Iif(mv_par09==1,.T.,.F.)
	Local lMov			:= IIF(mv_par19 == 1,.T.,.F.)
	Local lPrintZero	:= Iif(mv_par22==1,.T.,.F.)
	Local lImpAntLP		:= Iif(mv_par26==1,.T.,.F.)
	Local lRecDesp0		:= Iif(mv_par34==1,.T.,.F.)
	Local lCttSint 		:= Iif(mv_par33 == 1 .or. mv_par33 == 3,.T.,.F.)
	Local cRecDesp		:= mv_par35
	Local dDtZeraRD		:= mv_par36
	Local cSegAte   	:= mv_par14
	Local aTotCCSup		:= {0,0,0,0,0}	//{Saldo Ant,Debito,Credito,Movimento,Saldo Atual}
	Local nTotDeb		:= 0
	Local nTotCrd		:= 0
	Local nTotMov		:= 0
	Local nCCTMov 		:= 0
	Local nTotCCDeb		:= 0
	Local nTotCCCrd		:= 0
	Local nCCSldAnt		:= 0
	Local nCCSldAtu		:= 0
	Local nTotSldAnt	:= 0
	Local nTotSldAtu	:= 0
	Local nDigitAte		:= 0
	Local nDigCCAte		:= 0
	Local nRegTmp		:= 0
	Local nGrpDeb		:= 0
	Local nGrpCrd		:= 0
	Local nCont    		:= 0
	Local lCNormal		:= Iif(mv_par25==1,.T.,.F.)
	Local aSaldos		:= {}
	Local nPos 			:= 0
	aSelFil				:= {}
	cPicture   			:=""
	cDescMoeda  		:=""
	cCodMasc    		:=""
	cMascara    		:=""
	nDecimais   		:= 0
	aColunas			:= {}
	CbTxt				:= Space(10)
	CbCont				:= 0
	limite				:= 132
	cabec1   			:= ""
	cabec2   			:= ""
	cSeparador			:= ""
	cGrupo				:= ""
	lFirstPage			:= .T.
	lPula				:= Iif(mv_par21==1,.T.,.F.)
	lNormal				:= Iif(mv_par19==1,.T.,.F.)
	l132		   		:= .T.
	nTotDeb				:= 0
	nTotCrd				:= 0
	nTotMov				:= 0
	nGrpDeb				:= 0
	nGrpCrd				:= 0
	nDigitAte			:= 0
	nDecimais 			:= DecimalCTB(aSetOfBook,mv_par08)
	
	If Empty(aSetOfBook[2])
		cMascara := GetMv("MV_MASCARA")
	Else
		cMascara 	:= RetMasCtb(aSetOfBook[2],@cSeparador)
	EndIf
	cPicture 		:= aSetOfBook[4]
	
	//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
	//?Carrega titulo do relatorio: Analitico / Sintetico			  ?	//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
	IF mv_par07 == 1
		Titulo:=	OemToAnsi(STR0009)	//"BALANCETE DE VERIFICACAO SINTETICO DE "
	ElseIf mv_par07 == 2
		Titulo:=	OemToAnsi(STR0006)	//"BALANCETE DE VERIFICACAO ANALITICO DE "Admin
	ElseIf mv_par07 == 3
		Titulo:=	OemToAnsi(STR0017)	//"BALANCETE DE VERIFICACAO DE "
	EndIf
	
	
	Titulo += 	DTOC(mv_par01) + OemToAnsi(STR0007) + Dtoc(mv_par02) + ;
		OemToAnsi(STR0008) + cDescMoeda + CtbTitSaldo(mv_par10)
	
	If nDivide > 1
		Titulo += " (" + OemToAnsi(STR0021) + Alltrim(Str(nDivide)) + ")"
	EndIf
	
	If mv_par19 == 1 //Se imprime saldo movimento do periodo
		//cabec1 := Iif (cPaisLoc<>"MEX" ,OemToAnsi(STR0004)+ "    		C.C" ,OemToAnsi(STR0022)+ "			C.C" )  //"|  CODIGO              |   D  E  S  C  R  I  C  A  O    |   C.C.          |   SALDO ANTERIOR  |    DEBITO     |    CREDITO   | MOVIMENTO DO PERIODO |   SALDO ATUAL    |"
		//cabec1:= "|  CODIGO              |   D  E  S  C  R  I  C  A  O    |   C.C.        |     SALDO ANTERIOR  |    DEBITO        |      CREDITO    | MOVIMENTO DO PERIODO    |   SALDO ATUAL    |"
		cabec1:= "|  CODIGO              |   C.C.        |   D  E  S  C  R  I  C  A  O    |     SALDO ANTERIOR  |    DEBITO        |      CREDITO    | MOVIMENTO DO PERIODO    |   SALDO ATUAL    |"
		//*****               1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0          1         2         3         4         5         6
		//*****     0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
		tamanho := "G"
		limite	:= 220
		l132	:= .F.
	Else
		//cabec1 := Iif (cPaisLoc<>"MEX" ,OemToAnsi(STR0005) + "     		C.C" ,OemToAnsi(STR0023)+ "    			C.C")   //"|  CODIGO               |   D  E  S  C  R  I  C  A  O    |   SALDO ANTERIOR  |      DEBITO    |      CREDITO   |   SALDO ATUAL     |"
		//cabec1:= "|  CODIGO               |   D  E  S  C  R  I  C  A  O    |   C.C.        |    SALDO ANTERIOR  |      DEBITO       |      CREDITO    |     SALDO ATUAL         |"
		cabec1:= "|  CODIGO               |   C.C.        |   D  E  S  C  R  I  C  A  O    |    SALDO ANTERIOR  |      DEBITO       |      CREDITO    |     SALDO ATUAL         |"
		//*****               1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0          1         2         3         4         5         6
		//*****     0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
		
	Endif
	
	If l132
		//aColunas := { 000,001, 024, 025, 057,058, 073, 074, 094, 095, 111, 112, 128, 129, 128, 129, 152}
		aColunas := { 000,001, 024, 025, 040,041, 073, 074, 094, 095, 111, 112, 128, 129, 128, 129, 152}
	Else
		//aColunas := { 000,001, 024, 025, 057,058, 073, 074, 094, 095, 111, 112, 128, 129, 151}
		aColunas := { 000,001, 024, 025, 040,041, 073, 074, 094, 095, 111, 112, 128, 129, 151}
	Endif
	
	dbselectarea("SZ6")   // PERIODOS CONTABEIS
	dbgotop()
	store mv_par01 to _ano1
	dbseek(xFilial("SZ6")+dtos(mv_par01))
	_PrimVez := 1
	do while !eof() .And. SZ6->Z6_FILIAL == xFilial("SZ6")
		dDataIni 	:= Z6_DATAI   //mv_par01
		dDataFim 	:= Z6_DATAF   //mv_par02
		mv_par01    := dDataIni
		mv_par02    := dDataFim
		
		//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
		//?Monta Arquivo Temporario para Impressao							  ?		//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
		
		MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CTGerPlan(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
			mv_par01,mv_par02,"CT3","",mv_par03,mv_par04,mv_par05,mv_par06,,,,,mv_par10,;
			mv_par12,aSetOfBook,mv_par15,mv_par16,mv_par17,mv_par18,;
			!lMov,.T.,,"CTT",lImpAntLP,dDataLP, nDivide,lVlrZerado,,,;
			mv_par29,mv_par30,mv_par31,mv_par32,,,,,,,,,cFiltro,lRecDesp0,;
			cRecDesp,dDtZeraRD,,,,,,,,,aSelFil,,,,,,,,lCttSint)},;
			OemToAnsi(OemToAnsi(STR0015)),;  //"Criando Arquivo Tempor쟲io..."
		OemToAnsi(STR0003))     //"Balancete Verificacao "
		
		//U_ShowTrb("cArqTmp")
		// Verifica Se existe filtragem Ate o Segmento
		If !Empty(cSegAte)
			For n := 1 to Val(cSegAte)
				nDigitAte += Val(Subs(cMascara,n,1))
			Next
		EndIf
		
		dbSelectArea("cArqTmp")
		dbGoTop()
		
		SetRegua(RecCount())
		
		cGrupo := GRUPO
		cCusto := ("cArqTmp")->CUSTO
		
		
		
		While !Eof()
			//CONTA:=	("cArqTmp")->CONTA
			If lEnd
				@Prow()+1,0 PSAY OemToAnsi(STR0010)   //"***** CANCELADO PELO OPERADOR *****"
				Exit
			EndIF
			
			IncRegua()
			
			******************** "FILTRAGEM" PARA IMPRESSAO *************************
			
			If mv_par07 == 1					// So imprime Sinteticas
				If TIPOCONTA == "2"
					dbSkip()
					Loop
				EndIf
			ElseIf mv_par07 == 2				// So imprime Analiticas
				If TIPOCONTA == "1"
					dbSkip()
					Loop
				EndIf
			EndIf
			
			
			//20150706 - desconsidera centros de custos desativados
			_cClasseCC := Posicione("CTT",1,xFilial("CTT")+("cArqTmp")->(CUSTO), "CTT_CLASSE")
			_dDtFimCC := CTT->CTT_DTEXSF 
			_cBloqCC  := CTT->CTT_BLOQ 
			If _cBloqCC == '1' .or. !Empty(_dDtFimCC) .or. _cClasseCC <> '2' //pula
				dbSkip()
				Loop
			Endif
			
			
			************************* ROTINA DE IMPRESSAO *************************
			
			If mv_par13 == 1							// Grupo Diferente - Totaliza e Quebra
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
				//If NIVEL1				// Sintetica de 1o. grupo
				//	li 	:= 60
				//EndIf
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
					@li,aColunas[COL_CONTA] PSAY Alltrim(CONTA)
				Else
					@li,aColunas[COL_CONTA] PSAY Alltrim(CONTA)
				EndIf
			EndIf
			@ li,aColunas[COL_SEPCUSTO]		PSAY "|"
			@ li,aColunas[COL_CUSTO] 	PSAY Alltrim(CUSTO)
			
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
				@ li,aColunas[COL_SEPCUSTO] PSAY "|"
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
			
			_CONTA   := CONTA
			_TIPOCONTA := TIPOCONTA
			_DESCC   := Substr(DESCCTA,1,31)
			_CUSTO	 := Alltrim(CUSTO)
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
			
			If TIPOCONTA == "1"		// Sintetica
				_CUSTO := " "
			Endif
			
			dbselectarea(cArqtra)
			
			if dbseek(_CONTA+_CUSTO)
				RecLock(cArqTra,.F.)
			else
				RecLock(cArqTra,.T.)
			endif
			
			
			CONTA   := _CONTA
			DESCRI  := _DESCC
			CUSTO	:= _CUSTO
			TIPOCONTA:=_TIPOCONTA
			If _PrimVez == 1
				SLDAN   := _SLDAN
			Endif
			
			do case
			case month(dDataIni) == 1  .and. (year(dDataIni)==year(_ano1))
				
				DEB01  += _DEB01
				CRE01  += _CRE01
			case month(dDataIni) == 2  .and. (year(dDataIni)==year(_ano1))
				DEB02  += _DEB02
				CRE02  += _CRE02
			case month(dDataIni) == 3  .and. (year(dDataIni)==year(_ano1))
				DEB03  += _DEB03
				CRE03  += _CRE03
			case month(dDataIni) == 4  .and. (year(dDataIni)==year(_ano1))
				DEB04  += _DEB04
				CRE04  += _CRE04
			case month(dDataIni) == 5  .and. (year(dDataIni)==year(_ano1))
				DEB05  += _DEB05
				CRE05  += _CRE05
			case month(dDataIni) == 6  .and. (year(dDataIni)==year(_ano1))
				DEB06  += _DEB06
				CRE06  += _CRE06
			case month(dDataIni) == 7  .and. (year(dDataIni)==year(_ano1))
				DEB07  += _DEB07
				CRE07  += _CRE07
			case month(dDataIni) == 8  .and. (year(dDataIni)==year(_ano1))
				DEB08  += _DEB08
				CRE08  += _CRE08
			case month(dDataIni) == 9  .and. (year(dDataIni)==year(_ano1))
				DEB09  += _DEB09
				CRE09  += _CRE09
			case month(dDataIni) == 10 .and. (year(dDataIni)==year(_ano1))
				DEB10  += _DEB10
				CRE10  += _CRE10
			case month(dDataIni) == 11 .and. (year(dDataIni)==year(_ano1))
				DEB11  += _DEB11
				CRE11  += _CRE11
			case month(dDataIni) == 12 .and. (year(dDataIni)==year(_ano1))
				DEB12  += _DEB12
				CRE12  += _CRE12
			endcase
			MsUnLock()
			
			dbSelectArea("cArqTmp")
			
			
			
			// **********************************************
			// Fim da rotina
			// **********************************************
			
			If mv_par07 == 1					// So imprime Sinteticas - Soma Sinteticas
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
					@ li,aColunas[COL_SEPCUSTO]		PSAY "|"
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
	CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
	WorkImp()
	
	// ************************************************
	// Final da rotina de impressao
	// ************************************************
	
	If aReturn[5] = 1 //.And. ! lExterno
		Set Printer To
		Commit
		Ourspool(wnrel)
	EndIf
	
	MS_FLUSH()
	
Return .T.


/*/
Valida Perguntas
Sintaxe   Ct040Valid(cSetOfBook)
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

/* CTR040SX1 Cria as perguntas do relat?io  */
Static Function CTR040SX1()
	
	aArea 	:= GetArea()
	
	//Grupo de perguntas do relatorio Balancete Modelo 1(CTR040)
	
	aPergs 		:= {}
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	
	Aadd(aHelpPor,"Informe se deseja imprimir os")
	Aadd(aHelpPor,"Quadros cont?eis, ao final do ")
	Aadd(aHelpPor,"Relatorio")
	
	Aadd(aHelpEng,"Inform if you wish to print")
	Aadd(aHelpEng,"the Statement table at the end of")
	Aadd(aHelpEng,"the report.")
	
	Aadd(aHelpSpa,"Informe se desea imprimir los")
	Aadd(aHelpSpa,"cuadros contabiles, despu?")
	Aadd(aHelpspa,"del informe.")
	
	Aadd(aPergs,{"Imp Quadros Contabeis?","Imp Cuadros Contabiles?","Print Statement?","mv_chp","N",1,0,0,"C","CTBOpQuad(mv_par24==1)","mv_par24","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})
	
	AjustaSx1("CTR040",aPergs)
	
return

/*
CTBCUST   Funcao auxiliar para a impressao de informacoes contabeis
para a importacao pelo pessoal da Assecont
*/
Static function workimp()
	
	//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
	//?ria o cabecalho.                                         ?	//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
	_xvez  := 1
	cabec1 :="Codigo      C.C.        Descricao                      Saldo Anter.        Jan           Fev            Mar             Abr           Mai             Jun            Jul            Ago            Set            Out            Nov           Dez         Acumulado"
	cabec2 :="                                                                                                                                                                                                                                                     "
	*****     XXXXXXXXXXX X------------------------X                 XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX  XX,XXX,XXX.XX
	*****               1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0          1         2         3         4         5         6
	*****     0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
	
	dbselectarea(cArqTra)
	dbgotop()
	//U_ShowTrb(cArqTra)
	do while ! eof()
		IncRegua()              // Termometro de Impressao
		
		//If TIPOCONTA == "1"		// 
						
		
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
			@ li, 012 PSAY  Left(CUSTO,15)
			@ li, 024 PSAY  Left(DESCRI,25)
			
			If Left(CONTA,1) $ "34"
				@ li, 055 PSAY 0.00         Picture "@E 999,999,999.99"
				_xsldant := 0
			Else
				@ li, 055 PSAY SLDAN * (-1) Picture "@E 999,999,999.99"
				_xsldant := SLDAN * (-1)
			Endif
			
			dbselectarea(cArqTra)
			
			@ li, 070 PSAY  (DEB01-CRE01)       Picture "@E 999,999,999.99"
			@ li, 085 PSAY  (DEB02-CRE02)       Picture "@E 999,999,999.99"
			@ li, 100 PSAY  (DEB03-CRE03)       Picture "@E 999,999,999.99"
			@ li, 115 PSAY  (DEB04-CRE04)       Picture "@E 999,999,999.99"
			@ li, 130 PSAY  (DEB05-CRE05)       Picture "@E 999,999,999.99"
			@ li, 145 PSAY  (DEB06-CRE06)       Picture "@E 999,999,999.99"
			@ li, 160 PSAY  (DEB07-CRE07)       Picture "@E 999,999,999.99"
			@ li, 175 PSAY  (DEB08-CRE08)       Picture "@E 999,999,999.99"
			@ li, 190 PSAY  (DEB09-CRE09)       Picture "@E 999,999,999.99"
			@ li, 205 PSAY  (DEB10-CRE10)       Picture "@E 999,999,999.99"
			@ li, 220 PSAY  (DEB11-CRE11)       Picture "@E 999,999,999.99"
			@ li, 235 PSAY  (DEB12-CRE12) 	    Picture "@E 999,999,999.99"
			@ li, 250 PSAY  _xsldant + (_totm)  Picture "@E 9,999,999,999.99"
			li:=li+1
			
		//endif
		DbSelectArea(cArqTra)
		DbSkip()
		
	Enddo
	
return

