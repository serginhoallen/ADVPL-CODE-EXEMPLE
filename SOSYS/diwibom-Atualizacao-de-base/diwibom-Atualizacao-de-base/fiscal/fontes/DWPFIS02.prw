#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"    

User Function DWPFIS02()                           
	Local aParam  := array(11)
	Local lRotAut := .t.    

	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00" MODULO "FIS"
	
	conout("Início reprocessamento Fiscal dia:" + DToC(Date()))

	aParam[1]  := DToC(Date())	//Data Inicial
	aParam[2]  := DToC(Date())	//Data Final
	aParam[3]  := 3				//1-Entrada 2-Saída 3-Ambos
	aParam[4]  := ''			//Nota Fiscal Incial
	aParam[5]  := 'ZZZZZZ'		//Nota Fiscal Final
	aParam[6]  := ''        	//Série Incial
	aParam[7]  := 'ZZZ'      	//Série Final
	aParam[8]  := ''         	//Cli/For Inicial
	aParam[9]  := 'ZZZZZZ'   	//Cli/For Final
	aParam[10] := ''         	//Loja Incial
	aParam[11] := 'ZZ'       	//Loja Final

	MATA930(lRotAut,aParam)
	
	conout("Fim reprocessamento Fiscal dia:" + DToC(Date()))

	RESET ENVIRONMENT
	
Return