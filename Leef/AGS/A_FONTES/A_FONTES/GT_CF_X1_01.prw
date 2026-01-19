#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma	ณ	GTCFX101	บAutor	ณDario Jr		บ Data ณ	27/11/14	บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบ			ณ	GRUPO TOLOTTI-CONFIGURADOR-DICIONมRIO DE PERGUNTAS-01		บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.	ณ	FUNวรO DE CONFIGURADOR - DICIONมRIO DE PERGUNTAS			บฑฑ
ฑฑบ			ณ	VALIDA/CRIA PERGUNTAS NO DICIONมRIO DE DADOS				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso		ณ	PROTHEUS - SIGACFG											บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบChamada	ณ	01 - FUNวีES PRINCIPAIS										บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบoBS:		ณ	OBRIGATำRIO NA CHAMADA DA FUNวรO INSERIR ARRAY	CUJO		บฑฑ
ฑฑบ			ณ	CONTEฺDO SERม PASSADO COMO PARยMETRO DA FUNวรO PUTSX1		บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
USER FUNCTION GTCFX101(aPergs)
//////////////////////////////////////////////////////////////////////////
/////	VALIDA/CRIA PERGUNTAS NO DICIONมRIO DE DADOS		 		//////
//////////////////////////////////////////////////////////////////////////
//FUNวรO AUXILIAR EXECUTADA A PARTIR DA CHAMADA DE FUNวีES QUE UTILIZAM	//
//PERGUNTAS PARA O USUมRIO.	O RETORNO DESSAS PERGUNTAS PARAMETRIZAM A	//
//FUNวรO PRINCIPAL														//
//																		//
//ESSA FUNวรO VERIFICA SE A PERGUNTA EXISTE NO DICIONมRIO DE PERGUNTAS 	//
//(SX1) INSERINDO-A, SE NรO EXISTIR										//
//////////////////////////////////////////////////////////////////////////
For nP = 1	To	Len(aPergs)
	dbSelectArea("SX1")
	aPergs[nP,1]	:=	Substr(aPergs[nP,1] + Replicate(" ",Len(X1_GRUPO)),1,Len(X1_GRUPO))
	SET	FILTER TO X1_GRUPO	==	aPergs[nP,1]
	dbSetOrder(1)
	dbGoTop()
	If !dbSeek(aPergs[nP,1] + aPergs[nP,2])
		PutSx1(	aPergs[nP,01],aPergs[nP,02],aPergs[nP,03],aPergs[nP,04],;
				aPergs[nP,05],aPergs[nP,06],aPergs[nP,07],aPergs[nP,08],;
				aPergs[nP,09],aPergs[nP,10],aPergs[nP,11],aPergs[nP,12],;
				aPergs[nP,13],aPergs[nP,14],aPergs[nP,15],aPergs[nP,16],;
				aPergs[nP,17],aPergs[nP,18],aPergs[nP,19],aPergs[nP,20],;
				aPergs[nP,21],aPergs[nP,22],aPergs[nP,23],aPergs[nP,24],;
				aPergs[nP,25],aPergs[nP,26],aPergs[nP,27],aPergs[nP,28],;
				aPergs[nP,29],aPergs[nP,30],aPergs[nP,31],aPergs[nP,32],;
				aPergs[nP,33],aPergs[nP,34],aPergs[nP,35],aPergs[nP,36] )
	EndIf
	dbSelectArea("SX1")
	SET	FILTER TO
Next

RETURN()