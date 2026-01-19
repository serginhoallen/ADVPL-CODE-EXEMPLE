#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma	ณSTLJX301		บAutor	ณDario Jr	บ Data ณ	04/07/13		บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบ			ณ	STADTBUS-CONTROLE DE LOJAS-DICIONARIO DE CAMPOS-01			บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.	ณ	FUNวีES PARA TRATAMENTO DO DICIONมRIO DE CAMPOS				บฑฑ
ฑฑบ			ณ	DA EMPRESA STADTBUS, MำDULO CONTROLE DE LOJAS				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso		ณ	PROTHEUS - SIGALOJA											บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบObs:      ณ PARยMETRO 'cRotina', DEFINE A AวรO DESSA FUNวรO				บฑฑ
ฑฑบ          ณ           PARA CADA PROCESSO, INCREMENTAR O COMANDO 'DO CASE'บฑฑ
ฑฑบ          ณ           COM O ITEM A VERIFICAR PARA EXECUTAR O PROCESSO,	บฑฑ
ฑฑบ          ณ           E NA CHAMADA PARA EXECUวรO DESSA FUNวรO,			บฑฑ
ฑฑบ          ณ           INFORMAR O CONTEฺDO DO 'cRotina'					บฑฑ
ฑฑบ		     ณ PARยMETRO 'cPar01', PARA TRATAMENTO ESPECอFICO POR PROCESSO	บฑฑ
ฑฑบ          ณ           													บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบLISTA DE  ณ01 - SX3_WHEN_SZ5 - DEFINE MODO DE EDIวรO DA TABELA SZ5		บฑฑ
ฑฑบFUNวีES   ณ																บฑฑ
ฑฑ           ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบChamada	ณ01 - SX3 - INICIALIZAวรO DA TABELA SZ5							บฑฑ
ฑฑ           ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบINF.		ณ01 -	SX3_WHEN_SZ5 - MODO DE EDIวรO DOS CAMPOS DA TABELA SZ5	บฑฑ
ฑฑบSOLICIT.	ณ	SOLICITAวรO	: STLJ001										บฑฑ
ฑฑบ			ณ	MำDULO		: CONTROLE DE LOJAS								บฑฑ
ฑฑบ			ณ	SOLICITANTE	: HARLEI PRANKE									บฑฑ
ฑฑบ			ณ	DATA		: (NรO DEFINIDA)								บฑฑ
ฑฑบ			ณ	DEFINIวรO DE REGRAS PARA ATIVAวรO DOS CAMPOS DO FECHAMENTO	บฑฑ
ฑฑบ			ณ	DE CAIXA - URBANO											บฑฑ
ฑฑบ			ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
USER FUNCTION	STLJX301(cRotina,cPar01)

//	VALIDA EMPRESA
If	cEmpAnt	<>	"01"	//	EMPRESA 01 - STADTBUS
	Return
EndIf

DO CASE
	CASE	cRotina	==	'SX3_WHEN_SZ5'	//	DICIONมRIO DE CAMPO, DEFINIวรO DO MODO DE EDIวรO
		//	01 - SX3_WHEN_SZ5
		//////////////////////////////////////////////////////////////////////////
		/////	SX3_WHEN_SZ5 - DEFINE MODO DE EDIวรO DA TABELA SZ5			//////
		/////	SOLICITAวรO: STLJ001 DATA: (A DEFINIR) SOLICITANTE: HARLEI	//////
		//////////////////////////////////////////////////////////////////////////
		//FUNวรO EXECUTADA NA INICIALIZAวรO										//
		//DA TABELA SZ5 - FECHAMENTO DE CAIXA - URBANO,	CHAMADA PELO MำDULO		//
		//SIGALOJA - CONTROLE DE LOJAS											//
		//MENU:	ATUALIZAวีES -> STADTBUS - URBANO -> FECHAMENTO DE CAIXA		//
		//																		//
		//FUNวรO DEPENDENTE DA EXISTสNCIA DE:									//
		//(A DEFINIR - CADASTRO DE LINHAS)										//
		//																		//
		//ESSA FUNวรO															//
		//DEFINE O CONTEฺDO DO CAMPO 'MODO DE EDIวรO' DO DICIONมRIO DE CAMPOS	//
		//																		//
		//FUNวรO RELACIONADA A:													//
		//(A DEFINIR - FECHAMENTO DE CAIXA)										//
		//////////////////////////////////////////////////////////////////////////
    	
		Private	lWhen	:=	.F.
    	
	Do Case
		Case	cPar01	==	'Z5_VLRARR'		//	!((CFILANT$"03").AND.(SZ3->Z3_COD="104"))
			If	!(CFILANT $ "010103" .AND. SZ3->Z3_COD = "104;")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_VT'			//	!((CFILANT$"03".AND.M->Z5_TLINHA="3").OR.CFILANT$"09|10")
			If		!(	(CFILANT $ "010103" .AND. M->Z5_TLINHA = "3")	.OR.;
						(CFILANT $ "010100|010107|010110")	)			.OR.;
						(CFILANT $ "010109")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_PE'			//	!((CFILANT$"03".AND.M->Z5_TLINHA="3").OR.CFILANT$"09|10")
			If	!(	(CFILANT $ "010103" .AND. M->Z5_TLINHA = "3")		.OR.;
					(CFILANT $ "010100|010107|010110")	)				.OR.;
				  	(CFILANT $ "010109")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_VTTC'		//	!(CFILANT$"04|05|09").And.(M->Z5_TLINHA<>'3')
			If	!(	(CFILANT $ "010103" .And. M->Z5_TLINHA <> '3')		.OR.;
					(CFILANT $ "010100|010101|010102|010104|010105|010107|010109|010110|170100|")	)
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_PETC'		//	!(CFILANT$'04|05|06|09').And.(M->Z5_TLINHA<>'3')
			If	!(	(CFILANT $ "010103" .And. M->Z5_TLINHA <> '3')		.OR.;
					(CFILANT $ "010100|010101|010102|010104|010105|010107|010109|010110|170100|")	)	.OR.;
				  	(CFILANT $ "010103")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_VT_ELET'	//	(CFILANT$"00|07|09|10")
			If	(CFILANT $ "010100|010107|010109|010110")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_PE_ELET'	//	(CFILANT$"00|07|10")
			If	(CFILANT $ "010100|010107")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_VTURC'		//	(CFILANT$"03").AND.(SZ3->Z3_COD="104")
			If	(CFILANT $ "010103" .AND. SZ3->Z3_COD = "104")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_PEURC'		//	(CFILANT$"03").AND.(SZ3->Z3_COD="104")
			If	(CFILANT $ "010103" .AND. SZ3->Z3_COD = "104")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_URCINT'		//	(CFILANT$"03").AND.(SZ3->Z3_COD="104")
			If	(CFILANT $ "010103" .AND. SZ3->Z3_COD = "104")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_INTEGR'		//	(CFILANT$"03|04|05|06")
			If	!((CFILANT $ "010100|010104|010105|010110|170100|"))			.OR.;
				  (CFILANT $ "010103|010106")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_PETC2'		//	(CFILANT$"06")
			If	(CFILANT $ "010106")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_ID_100X'	//	(CFILANT$"05|07").AND.(SZ3->Z3_TIPO=="U")
			If	(CFILANT $ "010101|010105|010107|170100|") .AND. (SZ3->Z3_TIPO = "U")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_PE_100X'	//	(CFILANT$"05".AND.SZ3->Z3_TIPO=="U").OR.(CFILANT$"04")
			If	(CFILANT $ "010105|170100|" .AND. SZ3->Z3_TIPO = "U")	.OR.;
				(CFILANT $ "010104")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_ISENTOS'	//	(CFILANT$"04|06")
			If	(CFILANT $ "010100|010103|010104|010105|010106|010107|010109|010110|170100|")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_QTRUR0'		//	!(CFILANT$"09").AND.M->Z5_TLINHA="3".AND.SZ3->Z3_COD<>'104'
			If	(CFILANT $ "010103"	.AND.	M->Z5_TLINHA = "3"	.AND.	SZ3->Z3_COD <> '104')
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_QTRUR30'	//	!(CFILANT$"09").AND.M->Z5_TLINHA="3".AND.SZ3->Z3_COD<>'104'
			If	(CFILANT $ "010103"	.AND.	M->Z5_TLINHA = "3"	.AND.	SZ3->Z3_COD <> '104')
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_TRECHO1'	//	CFILANT$"09".AND.M->Z5_TLINHA="3".AND.M->Z5_QTDSEC >= "04"
			If	(CFILANT $ "010109"	.AND.	M->Z5_TLINHA = "3"	.AND.	M->Z5_QTDSEC >= "01")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_TRECHO2'	//	CFILANT$"09".AND.M->Z5_TLINHA="3".AND.M->Z5_QTDSEC >= "02"
			If	(CFILANT $ "010109"	.AND.	M->Z5_TLINHA = "3"	.AND.	M->Z5_QTDSEC >= "02")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_TRECHO3'	//	CFILANT$"09".AND.M->Z5_TLINHA="3".AND.M->Z5_QTDSEC >= "03"
			If	(CFILANT $ "010109"	.AND.	M->Z5_TLINHA = "3"	.AND.	M->Z5_QTDSEC >= "03")
				lWhen	:=	.T.
			EndIf
		Case	cPar01	==	'Z5_TRECHO4'	//	CFILANT$"09".AND.M->Z5_TLINHA="3".AND.M->Z5_QTDSEC >= "04"
			If	(CFILANT $ "010109"	.AND.	M->Z5_TLINHA = "3"	.AND.	M->Z5_QTDSEC >= "04")
				lWhen	:=	.T.
			EndIf
	End Case

	RETURN(lWhen)
/////////////////////////////////////////////////////////////////////////////////////////////////////////////

END CASE

RETURN()