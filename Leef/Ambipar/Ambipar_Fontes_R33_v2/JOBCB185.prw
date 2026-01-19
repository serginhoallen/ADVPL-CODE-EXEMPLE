#include "tbiconn.ch"
#include "topconn.ch"
#Include "Protheus.ch" 

/*
* Funcao		: JOBCB185
* Autor			: DANIEL TORNISIELO
* Data			: 22/09/2015
* Descrição		: Job para alimentação da tabela SK1 - Call Center
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/
USER FUNCTION JOBCB185()
	Local aParam 	:= {}
	Local nI		:= 0
	
	aAdd(aParam , { "00" , "02020" })
	aAdd(aParam , { "00" , "02021" })
	aAdd(aParam , { "00" , "02022" })
	aAdd(aParam , { "00" , "02023" })
	aAdd(aParam , { "00" , "02024" })
	aAdd(aParam , { "00" , "02029" })
	aAdd(aParam , { "00" , "02040" })
	aAdd(aParam , { "00" , "02041" })
	aAdd(aParam , { "00" , "02042" })
	aAdd(aParam , { "00" , "02046" })
	aAdd(aParam , { "00" , "02049" })
	aAdd(aParam , { "00" , "02050" })
	aAdd(aParam , { "00" , "02051" })
	aAdd(aParam , { "00" , "03030" })
	aAdd(aParam , { "00" , "03031" })
	aAdd(aParam , { "00" , "03032" })
	aAdd(aParam , { "00" , "04040" })
	aAdd(aParam , { "00" , "05050" })
	aAdd(aParam , { "00" , "05051" })
	aAdd(aParam , { "00" , "06060" })
	aAdd(aParam , { "00" , "07070" })
	aAdd(aParam , { "00" , "08080" })
	aAdd(aParam , { "00" , "09090" })
	aAdd(aParam , { "00" , "14140" })
	aAdd(aParam , { "00" , "14141" })
	aAdd(aParam , { "00" , "14142" })
	aAdd(aParam , { "00" , "14143" })
	aAdd(aParam , { "00" , "14144" })
	aAdd(aParam , { "00" , "14145" })
	aAdd(aParam , { "00" , "14146" })
	aAdd(aParam , { "00" , "16160" })
	aAdd(aParam , { "00" , "15150" })
		
	For nI := 1 To Len(aParam)
		Prepare Environment Empresa aParam[nI,01] Filial aParam[nI,02]

		SetModulo("SIGATMK","TMK")
		
		ConOut("                          ")
		ConOut("---- Iniciando o Job ---- ")
		ConOut("                          ")
		ConOut(DtoC(Date()))
		ConOut(Time())
		ConOut("JOBCB185 - Job para alimentação da tabela SK1.")
		ConOut("Empresa: " + aParam[nI,01] + " Filial: " + aParam[nI,02] + ".")
			
		fRoda()
			
		ConOut("                          ")
		ConOut("---- Finalizar o Job ---- ")
		ConOut("                          ")
		                                               
		Reset Environment
	Next nI
RETURN()	

//+-------------------------------------------
//|Função: fRoda 
//+-------------------------------------------     
STATIC FUNCTION fRoda()
	Local nB

	Private cPerg	 	:= "TMK180"  	// Pergunte para filtrar as filiais do SE1
	Private cArqLog 	:= "" 			// controle do anexo (arquivo de Log)  

	Pergunte(cPerg,    .F., Nil,    Nil,     Nil, .F.)

	aVetPar := {{mv_par01	, '     '		},; 	// 01	Filial De ?
				{mv_par02	, 'ZZZZZ' 		},; 	// 02	Filial Ate?
				{mv_par03	, '2'			}} 		// 03	Gera Log ?

	SX1->( dbSetORder(1))
	For nB := 1 to Len(aVetPar)
		If SX1->( DbSeek(PadR( cPerg, Len(SX1->X1_GRUPO)) +Strzero(nB,2)))
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := aVetPar[nB,2]
			if SX1->X1_GSC == "C"
				SX1->X1_PRESEL := Val(aVetPar[nB,2])
			Endif	
	
			SX1->( MsUnlock() )
	    EndIf
	Next

	aMsgSch := {}
	Tk180atu(.F.,@cArqLog)
RETURN()