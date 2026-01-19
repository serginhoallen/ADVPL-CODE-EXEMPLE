#include "tbiconn.ch"
#include "topconn.ch"
#Include "Protheus.ch" 

/*
* Funcao				: INSA1AC8
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 24/09/2015
* Descrição			: Fonte utilizado para criar o vinculo entre o cliente (SA1) e o Contato do Cliente (S)
*
* Parametros		: n/a
*
* Observacoes		: n/a
*/
USER FUNCTION INSA1AC8()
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
		ConOut("INSA1AC8 - Job para alimentação da tabela AC8.")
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
	Local cAlias := GetNextAlias()
	Local nCount := 0
	Local aArray := {}
	Local nI		 := 0

	BeginSQL Alias cAlias
		SELECT
			SA1.A1_FILIAL, 
			SA1.A1_COD,
			SA1.A1_LOJA
		FROM 
			%TABLE:SA1% SA1
			LEFT JOIN %TABLE:AC8% AC8 ON AC8.%notdel% AND AC8.AC8_FILENT = SA1.A1_FILIAL AND AC8.AC8_CODENT = SA1.A1_COD+SA1.A1_LOJA AND AC8_ENTIDA = 'SA1'
		WHERE 
			SA1.%notdel% AND
			AC8.AC8_CODENT IS NULL
	EndSQL
	
	(cAlias)->(DbGoTop())
	While (cAlias)->(!Eof())
		aAdd(aArray , { (cAlias)->A1_FILIAL , (cAlias)->A1_COD + (cAlias)->A1_LOJA })
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())
   
	For nI := 1 To Len(aArray)
	   Reclock("AC8",.T.)  
		   AC8->AC8_FILIAL := aArray[nI,01] 
		   AC8->AC8_FILENT := aArray[nI,01] 
		   AC8->AC8_ENTIDA := "SA1"
		   AC8->AC8_CODENT := aArray[nI,02] 
		   AC8->AC8_CODCON := "000001"
	   MsUnLock("AC8")	
	Next nI
RETURN()