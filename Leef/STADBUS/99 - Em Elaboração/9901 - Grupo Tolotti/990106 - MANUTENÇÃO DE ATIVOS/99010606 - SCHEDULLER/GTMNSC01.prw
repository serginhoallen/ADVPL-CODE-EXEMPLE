#Include "Protheus.ch"
#Include "TopConn.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE "rwmake.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma	ณ				บAutor	ณ	Dario Jr		บ Data ณ17/02/20	บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบ			ณ	GRUPO TOLOTTI-MANUTENCAO DE ATIVOS-SCHEDULLE-01				บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDesc.	ณ	PROCESSO AUTOMมTICO PARA IMPORTAวรO DE XML DE ABASTECIMENTO	บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso		ณ	PROTHEUS - SIGAMNT											บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบLISTA DE	ณ01 - Importa็ใo de XML de abastecimentos para a tabela TR6		บฑฑ
ฑฑบFUNวีES	ณ																บฑฑ
ฑฑ			ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบChamada	ณ01 -	CONFIGURADOR - SCHEDULE - U_GTMNSC01					บฑฑ
ฑฑบ			ณ		IMPORTAวรO DE ABASTECIMENTOS							บฑฑ
ฑฑบ			ณ		PONTO DE ENTRADA										บฑฑ
ฑฑบ			ณ																บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/


USER FUNCTION GTMNSC01
//	Processamento p/ Stadtbus
/*
For n = 1	To	14
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' + StrZero(n,2) MODULO 'MNT' TABLES 'ST9,TR6'
	Conout( DtoC( Date() ) + " - " + Time() + " - Inicio da Execucao da fun็ใo U_FB002MNT, para a Filial: " + '0101' + StrZero(n,2))
	U_FB002MNT()
	Conout( DtoC( Date() ) + " - " + Time() + " - Fim da Execucao da fun็ใo U_FB002MNT, para a Filial: " + '0101' + StrZero(n,2))
	RESET ENVIRONMENT
Next
*/
//	Processamento p/ Conesul
For n = 1	To	2
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0201' + StrZero(n,2) MODULO 'MNT' TABLES 'ST9,TR6'
	Conout( DtoC( Date() ) + " - " + Time() + " - Inicio da Execucao da fun็ใo U_FB002MNT, para a Filial: " + '0201' + StrZero(n,2))
	U_FB002MNT()
	Conout( DtoC( Date() ) + " - " + Time() + " - Fim da Execucao da fun็ใo U_FB002MNT, para a Filial: " + '0201' + StrZero(n,2))
	RESET ENVIRONMENT
Next

RETURN


