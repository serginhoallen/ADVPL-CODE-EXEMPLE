#INCLUDE 'TOTVS.CH'
#INCLUDE 'TOPCONN.CH'


//	Programa para efetuar o acerto do Km dos Pneus
//	Criado por Dario Jr em 30/12/2017
//
//	Motivo: O Km dos pneus está incorreto, somando em cada movimentação o Km total do veículo, enquanto deveria somar
//	apenas o Km percorrido.
//
//	Esse programa irá verificar o Km de entrada/saída da estrutura de bens,
//	considerando as O.S. de reforma
//	gerando então o Km total percorrido pelo Pneu em cada vida e acumulado.

USER FUNCTION	GTACKMPN()
Private	cQryInc	:=	""	//	Select	com informações da Inclusão do Pneu no sistema
Private	cQryHis	:=	""	//	Select	com informações do Histórico de Km do Pneu
Private	cQryRef	:=	""	//	Select	com informações das Ordens de Serviço de Reforma do Pneu
Private	cQrEst0	:=	""	//	Select	com informações das Movimentações de Estrutura de Bens (Veículo + Pneu), vida original
Private	cQrEst1	:=	""	//	Select	com informações das Movimentações de Estrutura de Bens (Veículo + Pneu), segunda vida
Private	cQrEst2	:=	""	//	Select	com informações das Movimentações de Estrutura de Bens (Veículo + Pneu), terceira vida
Private	cQrEst3	:=	""	//	Select	com informações das Movimentações de Estrutura de Bens (Veículo + Pneu), quarta vida
Private	cQrEst4	:=	""	//	Select	com informações das Movimentações de Estrutura de Bens (Veículo + Pneu), quinta vida
Private	cHrRef0	:=	""	//	Hora da Primeira Reforma do Pneu
Private	cHrRef1	:=	""	//	Hora da Segunda Reforma do Pneu
Private	cHrRef2	:=	""	//	Hora da Terceira Reforma do Pneu
Private	cHrRef3	:=	""	//	Hora da Quarta Reforma do Pneu
Private nRef	:=	0	//	Número de Reformas do Pneu
Private	nKmmov	:=	0	//	Total de Km percorrido na movimentação
Private	nKmPerc0:=	0	//	Total de Km percorrido na vida original
Private	nKmPerc1:=	0	//	Total de Km percorrido na segunda vida
Private	nKmPerc2:=	0	//	Total de Km percorrido na terceira vida
Private	nKmPerc3:=	0	//	Total de Km percorrido na quarta vida
Private	nKmPerc4:=	0	//	Total de Km percorrido na quinta vida
Private	dDtRef0	:=	StoD("        ")	//	Data da Primeira Reforma do Pneu
Private	dDtRef1	:=	StoD("        ")	//	Data da Segunda Reforma do Pneu
Private	dDtRef2	:=	StoD("        ")	//	Data da Terceira Reforma do Pneu
Private	dDtRef3	:=	StoD("        ")	//	Data da Quarta Reforma do Pneu

//	1 - OBTÉM A RELAÇÃO DE PNEUS
//	1.1 Identifica os Pneus que possuem registro de inclusão na tabela ST9 (Cadstro de Bem - MNT)
cQryInc	:=	"	SELECT		T9_FILIAL	,	T9_CODBEM	,	T9_DTULTAC	,	T9_CONTACU	"
cQryInc	+=	"	FROM		"	+	RetSqlName("ST9")	+		"	"
cQryInc	+=	"	WHERE		T9_CODBEM			LIKE	'PN%'	"
cQryInc	+=	"	AND			T9_CATBEM			=		'3'		"
cQryInc	+=	"	AND			"	+	RetSqlName("ST9")	+		".D_E_L_E_T_	=		''		"
cQryInc	+=	"	ORDER BY	T9_FILIAL,T9_CODBEM	"

//	Cria tabela temporária Baseado no Select cQryInc
If Select("BPN") <> 0
	DbSelectArea("BPN")
	BPN->(dbCloseArea())
EndIf
TCQUERY cQryInc NEW ALIAS "BPN"	
//	Percorre todos os registros da tabela temporária
dbSelectArea("BPN")
BPN->(dbGoTop())	
While ! BPN->(Eof())
	//	2 - OBTÉM O HISTÓRICO DAS REFORMAS DO PNEU
	//	Limpa as variáveis
	cHrRef0	:=	""
	cHrRef1	:=	""
	cHrRef2	:=	""
	cHrRef3	:=	""
	nRef	:=	0
	nKmPerc0:=	0
	nKmPerc1:=	0
	nKmPerc2:=	0
	nKmPerc3:=	0
	nKmPerc4:=	0
	dDtRef0	:=	StoD("        ")
	dDtRef1	:=	StoD("        ")
	dDtRef2	:=	StoD("        ")
	dDtRef3	:=	StoD("        ")

	//	2.1 Identifica as Ordens de Reforma de cada Pneu
	cQryRef	:=	"	SELECT		TJ_FILIAL	,	TJ_CODBEM	,	TJ_DTMRFIM	,	TJ_HOMRFIM	,	TJ_CONTFIM	"			
	cQryRef	+=	"	FROM		"	+	RetSqlName("STJ")	+		"	"
	cQryRef	+=	"	WHERE		TJ_CODBEM			=		'PN01021'	"
	cQryRef	+=	"	AND			TJ_SERVICO			=		'CPNREF'	"
	cQryRef	+=	"	AND			TJ_CODBEM			=		'"	+	BPN->T9_CODBEM	+	"'	"
	cQryRef	+=	"	AND			TJ_TERMINO			=		'S'	"
	cQryRef	+=	"	AND			TJ_SITUACA			=		'L'	"
	cQryRef	+=	"	AND			TJ_FILIAL			<>		''	"
	cQryRef	+=	"	AND			"	+	RetSqlName("STJ")	+	".D_E_L_E_T_	=		''	"
	cQryRef	+=	"	ORDER BY	TJ_CODBEM,TJ_DTMRFIM,TJ_HOMRFIM	"
	
	//	Cria tabela temporária Baseado no Select cQryRef
	If Select("QRE") <> 0
		DbSelectArea("QRE")
		QRE->(dbCloseArea())
	EndIf
	TCQUERY cQryRef NEW ALIAS "QRE"	
	dbSelectArea("QRE")
	QRE->(dbGoTop())	
	While ! QRE->(Eof())
		nRef	++
		
		//	2.2 Identifica as Movimentações de Estrutura para cada Pneu, em cada Reforma
		/*******************************************************************************************/
		If nRef	==	1
		/*******************************************************************************************/
		//	2.2.1	- Vida Original
			cQrEst0	:=	"	SELECT		TZ_FILIAL	,	TZ_CODBEM	,	TZ_DATAMOV	,	TZ_HORAENT	,	TZ_POSCONT	,	"	
			cQrEst0	+=	"				TZ_DATASAI	,	TZ_HORASAI	,	TZ_CONTSAI	"	
			cQrEst0	+=	"	FROM		"	+	RetSqlName("STZ")	+	"	"
			cQrEst0	+=	"	WHERE		TZ_CODBEM			=		'"	+	BPN->T9_CODBEM	+	"'		"
			cQrEst0	+=	"	AND	(	(	TZ_DATASAI			<		'"	+	QRE->TJ_DTMRFIM	+	"'	)	"
			cQrEst0	+=	"		OR	(	TZ_DATASAI			=		'"	+	QRE->TJ_DTMRFIM	+	"'		"
			cQrEst0	+=	"			AND	TZ_HORASAI			<		'"	+	QRE->TJ_HOMRFIM	+	"'	))	"
			cQrEst0	+=	"	AND			"	+	RetSqlName("STZ")	+	".D_E_L_E_T_	=		''	"
			cQrEst0	+=	"	ORDER BY	TZ_DATAMOV,TZ_HORAENT	"
			
			//	Cria tabela temporária Baseado no Select cQrEst0
			If Select("QE0") <> 0
				DbSelectArea("QE0")
				QE0->(dbCloseArea())
			EndIf
			TCQUERY cQrEst0 NEW ALIAS "QE0"
		
			dbSelectArea("QE0")
			QE0->(dbGoTop())	
			While ! QE0->(Eof())
				nKmmov	:=	0
				If !Empty(QE0->TZ_CONTSAI)
					If	QE0->TZ_CONTSAI	<>	0
						nKmmov	:=	(QE0->TZ_CONTSAI	-	QE0->TZ_POSCONT)
					Else
						nKmmov	:=	(QE0->TZ_POSCONT)
					EndIf
				Else
					nKmmov	:=	(QE0->TZ_POSCONT)
				EndIf
				nKmPerc0	+=	nKmmov
				
				dbSelectArea("QE0")
				dbSkip()
			EndDo
			
			//	2.2.1.1 - Ajusta os registros de Movimentações do Pneu
			//	2.2.1.1.1 - TQS - Complemento Cadastro Pneu - Km por vida
			dbSelectArea("TQS")
			dbSetOrder(1)
			dbGoTop()
			If	dbSeek(xFilial("TQS") + BPN->T9_CODBEM,.F.)
				If	TQS->TQS_CODBEM	==	BPN->T9_CODBEM	.And.	TQS->TQS_KMOR	<>	nKmPerc0
					Reclock("TQS",.F.)
						TQS->TQS_ZKMOR	:=	TQS->TQS_KMOR
						TQS->TQS_KMOR	:=	nKmPerc0
					MsUnlock()
				EndIf
			EndIf
			//	2.2.1.1.2 - STP - Histórico de Km na Vida Original
			
			//	2.2.1.2 - Armazena dados da última reforma
			dDtRef0	:=	QRE->TJ_DTMRFIM
			cHrRef0	:=	QRE->TJ_HOMRFIM
		/*******************************************************************************************/
		ElseIf	nRef	==	2
		/*******************************************************************************************/
			//	2.2.2	- Segunda Vida	(KmR1)
			cQrEst1	:=	"	SELECT		TZ_FILIAL	,	TZ_CODBEM	,	TZ_DATAMOV	,	TZ_HORAENT	,	TZ_POSCONT	,	"	
			cQrEst1	+=	"				TZ_DATASAI	,	TZ_HORASAI	,	TZ_CONTSAI	"	
			cQrEst1	+=	"	FROM		"	+	RetSqlName("STZ")	+	"	"
			cQrEst1	+=	"	WHERE		TZ_CODBEM			=		'"	+	BPN->T9_CODBEM	+	"'		"

			cQrEst1	+=	"	AND	(	(	TZ_DATASAI			>		'"	+	dDtRef0			+	"'	)	"
			cQrEst1	+=	"		OR	(	TZ_DATASAI			=		'"	+	dDtRef0			+	"'		"
			cQrEst1	+=	"			AND	TZ_HORASAI			>		'"	+	cHrRef0			+	"'	))	"

			cQrEst1	+=	"	AND	(	(	TZ_DATASAI			<		'"	+	QRE->TJ_DTMRFIM	+	"'	)	"
			cQrEst1	+=	"		OR	(	TZ_DATASAI			=		'"	+	QRE->TJ_DTMRFIM	+	"'		"
			cQrEst1	+=	"			AND	TZ_HORASAI			<		'"	+	QRE->TJ_HOMRFIM	+	"'	))	"
			cQrEst1	+=	"	AND			"	+	RetSqlName("STZ")	+	".D_E_L_E_T_	=		''	"
			cQrEst1	+=	"	ORDER BY	TZ_DATAMOV,TZ_HORAENT	"
			
			//	Cria tabela temporária Baseado no Select cQrEst1
			If Select("QE1") <> 0
				DbSelectArea("QE1")
				QE1->(dbCloseArea())
			EndIf
			TCQUERY cQrEst1 NEW ALIAS "QE1"
			
			dbSelectArea("QE1")
			QE1->(dbGoTop())	
			While ! QE1->(Eof())
				nKmmov	:=	0
				If !Empty(QE1->TZ_CONTSAI)
					If	QE1->TZ_CONTSAI	<>	0
						nKmmov	:=	(QE1->TZ_CONTSAI	-	QE1->TZ_POSCONT)
					Else
						nKmmov	:=	(QE1->TZ_POSCONT)
					EndIf
				Else
					nKmmov	:=	(QE1->TZ_POSCONT)
				EndIf
				nKmPerc1	+=	nKmmov
				
				dbSelectArea("QE1")
				dbSkip()
			EndDo
			
			//	2.2.2.1 - Ajusta os registros de Movimentações do Pneu
			//	2.2.2.1.1 - TQS - Complemento Cadastro Pneu - Km por vida
			dbSelectArea("TQS")
			dbSetOrder(1)
			dbGoTop()
			If	dbSeek(xFilial("TQS") + BPN->T9_CODBEM,.F.)
				If	TQS->TQS_CODBEM	==	BPN->T9_CODBEM	.And.	TQS->TQS_KMR1	<>	nKmPerc1
					Reclock("TQS",.F.)
						TQS->TQS_ZKMR1	:=	TQS->TQS_KMR1
						TQS->TQS_KMR1	:=	nKmPerc1
					MsUnlock()
				EndIf
			EndIf
			//	2.2.2.1.2 - STP - Histórico de Km na Segunda Vida
			//	2.2.2.2 - Armazena dados da última reforma
			dDtRef1	:=	QRE->TJ_DTMRFIM
			cHrRef1	:=	QRE->TJ_HOMRFIM

		/*******************************************************************************************/
		ElseIf	nRef	==	3
		/*******************************************************************************************/
			//	2.2.3	- Terceira Vida	(KmR2)
			cQrEst2	:=	"	SELECT		TZ_FILIAL	,	TZ_CODBEM	,	TZ_DATAMOV	,	TZ_HORAENT	,	TZ_POSCONT	,	"	
			cQrEst2	+=	"				TZ_DATASAI	,	TZ_HORASAI	,	TZ_CONTSAI	"	
			cQrEst2	+=	"	FROM		"	+	RetSqlName("STZ")	+	"	"
			cQrEst2	+=	"	WHERE		TZ_CODBEM			=		'"	+	BPN->T9_CODBEM	+	"'		"

			cQrEst2	+=	"	AND	(	(	TZ_DATASAI			>		'"	+	dDtRef1			+	"'	)	"
			cQrEst2	+=	"		OR	(	TZ_DATASAI			=		'"	+	dDtRef1			+	"'		"
			cQrEst2	+=	"			AND	TZ_HORASAI			>		'"	+	cHrRef1			+	"'	))	"

			cQrEst2	+=	"	AND	(	(	TZ_DATASAI			<		'"	+	QRE->TJ_DTMRFIM	+	"'	)	"
			cQrEst2	+=	"		OR	(	TZ_DATASAI			=		'"	+	QRE->TJ_DTMRFIM	+	"'		"
			cQrEst2	+=	"			AND	TZ_HORASAI			<		'"	+	QRE->TJ_HOMRFIM	+	"'	))	"
			cQrEst2	+=	"	AND			"	+	RetSqlName("STZ")	+	".D_E_L_E_T_	=		''	"
			cQrEst2	+=	"	ORDER BY	TZ_DATAMOV,TZ_HORAENT	"
			
			//	Cria tabela temporária Baseado no Select cQrEst2
			If Select("QE2") <> 0
				DbSelectArea("QE2")
				QE2->(dbCloseArea())
			EndIf
			TCQUERY cQrEst2 NEW ALIAS "QE2"
		
			dbSelectArea("QE2")
			QE2->(dbGoTop())	
			While ! QE2->(Eof())
				nKmmov	:=	0
				If !Empty(QE2->TZ_CONTSAI)
					If	QE2->TZ_CONTSAI	<>	0
						nKmmov	:=	(QE2->TZ_CONTSAI	-	QE2->TZ_POSCONT)
					Else
						nKmmov	:=	(QE2->TZ_POSCONT)
					EndIf
				Else
					nKmmov	:=	(QE2->TZ_POSCONT)
				EndIf
				nKmPerc2	+=	nKmmov
				
				dbSelectArea("QE2")
				dbSkip()
			EndDo
			
			//	2.2.3.1 - Ajusta os registros de Movimentações do Pneu
			//	2.2.3.1.1 - TQS - Complemento Cadastro Pneu - Km por vida
			dbSelectArea("TQS")
			dbSetOrder(1)
			dbGoTop()
			If	dbSeek(xFilial("TQS") + BPN->T9_CODBEM,.F.)
				If	TQS->TQS_CODBEM	==	BPN->T9_CODBEM	.And.	TQS->TQS_KMR1	<>	nKmPerc2
					Reclock("TQS",.F.)
						TQS->TQS_ZKMR1	:=	TQS->TQS_KMR1
						TQS->TQS_KMR1	:=	nKmPerc2
					MsUnlock()
				EndIf
			EndIf
			//	2.2.3.1.2 - STP - Histórico de Km na Terceira Vida
			//	2.2.3.2 - Armazena dados da última reforma
			dDtRef2	:=	QRE->TJ_DTMRFIM
			cHrRef2	:=	QRE->TJ_HOMRFIM
		/*******************************************************************************************/
		ElseIf	nRef	==	4
		/*******************************************************************************************/
			//	2.2.4	- Quarta Vida	(KmR3)
			cQrEst3	:=	"	SELECT		TZ_FILIAL	,	TZ_CODBEM	,	TZ_DATAMOV	,	TZ_HORAENT	,	TZ_POSCONT	,	"	
			cQrEst3	+=	"				TZ_DATASAI	,	TZ_HORASAI	,	TZ_CONTSAI	"	
			cQrEst3	+=	"	FROM		"	+	RetSqlName("STZ")	+	"	"
			cQrEst3	+=	"	WHERE		TZ_CODBEM			=		'"	+	BPN->T9_CODBEM	+	"'		"

			cQrEst3	+=	"	AND	(	(	TZ_DATASAI			>		'"	+	dDtRef2			+	"'	)	"
			cQrEst3	+=	"		OR	(	TZ_DATASAI			=		'"	+	dDtRef2			+	"'		"
			cQrEst3	+=	"			AND	TZ_HORASAI			>		'"	+	cHrRef2			+	"'	))	"

			cQrEst3	+=	"	AND	(	(	TZ_DATASAI			<		'"	+	QRE->TJ_DTMRFIM	+	"'	)	"
			cQrEst3	+=	"		OR	(	TZ_DATASAI			=		'"	+	QRE->TJ_DTMRFIM	+	"'		"
			cQrEst3	+=	"			AND	TZ_HORASAI			<		'"	+	QRE->TJ_HOMRFIM	+	"'	))	"
			cQrEst3	+=	"	AND			"	+	RetSqlName("STZ")	+	".D_E_L_E_T_	=		''	"
			cQrEst3	+=	"	ORDER BY	TZ_DATAMOV,TZ_HORAENT	"
			
			//	Cria tabela temporária Baseado no Select cQrEst3
			If Select("QE3") <> 0
				DbSelectArea("QE3")
				QE3->(dbCloseArea())
			EndIf
			TCQUERY cQrEst3 NEW ALIAS "QE3"
		
			dbSelectArea("QE3")
			QE3->(dbGoTop())	
			While ! QE3->(Eof())
				nKmmov	:=	0
				If !Empty(QE3->TZ_CONTSAI)
					If	QE3->TZ_CONTSAI	<>	0
						nKmmov	:=	(QE3->TZ_CONTSAI	-	QE3->TZ_POSCONT)
					Else
						nKmmov	:=	(QE3->TZ_POSCONT)
					EndIf
				Else
					nKmmov	:=	(QE3->TZ_POSCONT)
				EndIf
				nKmPerc3	+=	nKmmov
				
				dbSelectArea("QE3")
				dbSkip()
			EndDo
			
			//	2.2.4.1 - Ajusta os registros de Movimentações do Pneu
			//	2.2.4.1.1 - TQS - Complemento Cadastro Pneu - Km por vida
			dbSelectArea("TQS")
			dbSetOrder(1)
			dbGoTop()
			If	dbSeek(xFilial("TQS") + BPN->T9_CODBEM,.F.)
				If	TQS->TQS_CODBEM	==	BPN->T9_CODBEM	.And.	TQS->TQS_KMR1	<>	nKmPerc3
					Reclock("TQS",.F.)
						TQS->TQS_ZKMR1	:=	TQS->TQS_KMR1
						TQS->TQS_KMR1	:=	nKmPerc3
					MsUnlock()
				EndIf
			EndIf
			//	2.2.4.1.2 - STP - Histórico de Km na Quarta Vida
			//	2.2.4.2 - Armazena dados da última reforma
			dDtRef3	:=	QRE->TJ_DTMRFIM
			cHrRef3	:=	QRE->TJ_HOMRFIM
		/*******************************************************************************************/
		ElseIf	nRef	==	5
		/*******************************************************************************************/
			//	2.2.5	- Quinta Vida	(KmR4)
			cQrEst4	:=	"	SELECT		TZ_FILIAL	,	TZ_CODBEM	,	TZ_DATAMOV	,	TZ_HORAENT	,	TZ_POSCONT	,	"	
			cQrEst4	+=	"				TZ_DATASAI	,	TZ_HORASAI	,	TZ_CONTSAI	"	
			cQrEst4	+=	"	FROM		"	+	RetSqlName("STZ")	+	"	"
			cQrEst4	+=	"	WHERE		TZ_CODBEM			=		'"	+	BPN->T9_CODBEM	+	"'		"

			cQrEst4	+=	"	AND	(	(	TZ_DATASAI			>		'"	+	dDtRef3			+	"'	)	"
			cQrEst4	+=	"		OR	(	TZ_DATASAI			=		'"	+	dDtRef3			+	"'		"
			cQrEst4	+=	"			AND	TZ_HORASAI			>		'"	+	cHrRef3			+	"'	))	"

			cQrEst4	+=	"	AND	(	(	TZ_DATASAI			<		'"	+	QRE->TJ_DTMRFIM	+	"'	)	"
			cQrEst4	+=	"		OR	(	TZ_DATASAI			=		'"	+	QRE->TJ_DTMRFIM	+	"'		"
			cQrEst4	+=	"			AND	TZ_HORASAI			<		'"	+	QRE->TJ_HOMRFIM	+	"'	))	"
			cQrEst4	+=	"	AND			"	+	RetSqlName("STZ")	+	".D_E_L_E_T_	=		''	"
			cQrEst4	+=	"	ORDER BY	TZ_DATAMOV,TZ_HORAENT	"
			
			//	Cria tabela temporária Baseado no Select cQrEst4
			If Select("QE4") <> 0
				DbSelectArea("QE4")
				QE4->(dbCloseArea())
			EndIf
			TCQUERY cQrEst4 NEW ALIAS "QE4"
		
			dbSelectArea("QE4")
			QE4->(dbGoTop())	
			While ! QE4->(Eof())
				nKmmov	:=	0
				If !Empty(QE4->TZ_CONTSAI)
					If	QE4->TZ_CONTSAI	<>	0
						nKmmov	:=	(QE4->TZ_CONTSAI	-	QE4->TZ_POSCONT)
					Else
						nKmmov	:=	(QE4->TZ_POSCONT)
					EndIf
				Else
					nKmmov	:=	(QE4->TZ_POSCONT)
				EndIf
				nKmPerc4	+=	nKmmov
				
				dbSelectArea("QE2")
				dbSkip()
			EndDo
			
			//	2.2.2.1 - Ajusta os registros de Movimentações do Pneu
			//	2.2.2.1.1 - TQS - Complemento Cadastro Pneu - Km por vida
			dbSelectArea("TQS")
			dbSetOrder(1)
			dbGoTop()
			If	dbSeek(xFilial("TQS") + BPN->T9_CODBEM,.F.)
				If	TQS->TQS_CODBEM	==	BPN->T9_CODBEM	.And.	TQS->TQS_KMR1	<>	nKmPerc4
					Reclock("TQS",.F.)
						TQS->TQS_ZKMR1	:=	TQS->TQS_KMR1
						TQS->TQS_KMR1	:=	nKmPerc4
					MsUnlock()
				EndIf
			EndIf
			//	2.2.2.1.2 - STP - Histórico de Km na Quinta Vida
		/*******************************************************************************************/
		EndIf
		
		dbSelectArea("QRE")
		DbSkip()
	EndDo


	
	dbSelectArea("BPN")
	DbSkip()
EndDo

RETURN



