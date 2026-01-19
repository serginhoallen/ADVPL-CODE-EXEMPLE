#include "tbiconn.ch"
#include "topconn.ch"
#Include "Protheus.ch" 

/*
* Funcao			: JOBATCLI
* Autor			: DANIEL TORNISIELO
* Data			: 21/09/2015
* Descrição		: Job que atualiza o status do cliente
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/

USER FUNCTION JOBATCLI()
	Local aParam 	:= {}
	Local nI		:= 0
		
	Private 	lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"
	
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
		
	If	lIsBlind
		
		For nI := 1 To Len(aParam)
			Prepare Environment Empresa aParam[nI,01] Filial aParam[nI,02]

			SetModulo("SIGAFAT","FAT")
		
			ConOut("                                     ")
			ConOut("-- Iniciando o Job Status Cliente -- ")
			ConOut("                                     ")
			ConOut(DtoC(Date()))
			ConOut(Time())
			ConOut("JOBATCLI - Empresa: " + aParam[nI,01] + " - Filial: " + aParam[nI,02])
			
			fRodaAtu()
			
			ConOut("                                     ")
			ConOut("-- Finalizar o Job Status Cliente -- ")
			ConOut("                                     ")
		                                               
			Reset Environment
		Next nI
	Else
		Processa( { || CursorWait() , fRodaAtu() , CursorArrow() } )
	EndIf
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fRodaAtu - Roda atualização
//+-------------------------------------------
STATIC FUNCTION fRodaAtu()
	Local cAlias 	:= GetNextAlias()
	Local nCount	:= 0
	Local aArray	:= {}
	Local cDtVenc	:= DtoS(DaySub(date(), GetMV("ZZ_QTDDCOB")))
	Local nY			:= 0
	
	//Verifica se existe algum título vencido a mais de X dias e atualiza o cliente com o Status Inadinplente bloqueando o mesmo. 
	BeginSQL Alias cAlias
		SELECT DISTINCT
			SA1.R_E_C_N_O_ AS RECNOA1
		FROM 
			%TABLE:SE1% SE1
			INNER JOIN %TABLE:SA1% SA1 ON SA1.%NOTDEL% AND SA1.A1_COD = SE1.E1_CLIENTE AND SA1.A1_LOJA = SE1.E1_LOJA
		WHERE
	  		SE1.%NOTDEL% AND
	  		SE1.E1_VENCREA < %Exp:cDtVenc% AND 
	  		SE1.E1_SALDO > 0 AND
	  		SA1.A1_ZZSTAT = 'N'
	EndSQL
	
	(cAlias)->(DbGoTop())
	Count To nCount
	(cAlias)->(DbGoTop())
	
	If !lIsBlind
		ProcRegua(nCount)
	EndIf
	
	While (cAlias)->(!Eof())
		
		If !lIsBlind
			IncProc('Atualizando...')
		EndIf
		
		aAdd(aArray , { (cAlias)->RECNOA1 })
	
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())
	
	For nY := 1 To Len(aArray)
		SA1->(dbgoto(aArray[nY,01]))
		Reclock("SA1",.F.)
			SA1->A1_ZZSTAT 	:= 'I'
			If GetMV("ZZ_BLQCLIC")
				SA1->A1_MSBLQL 	:= '1'   
			EndIf
		MsUnLock("SA1")
	Next nY
	
	aArray := {}
	
	//Verifica se o cliente inadimplente tem algum título vencido a mais de X dias 
	BeginSQL Alias cAlias
		SELECT 
			A1_COD,
			A1_LOJA,
			R_E_C_N_O_ AS RECNOA1
		FROM 
			%TABLE:SA1% SA1
		WHERE
	  		SA1.%NOTDEL% AND
	  		SA1.A1_ZZSTAT = 'I'
	EndSQL
	
	(cAlias)->(DbGoTop())
	Count To nCount
	(cAlias)->(DbGoTop())
	
	If !lIsBlind
		ProcRegua(nCount)
	EndIf
	
	While (cAlias)->(!Eof())
		
		If !lIsBlind
			IncProc('Atualizando...')
		EndIf
	
		aAdd(aArray , { (cAlias)->A1_COD, (cAlias)->A1_LOJA, (cAlias)->RECNOA1 })
		
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())
	
	If !lIsBlind
		ProcRegua(Len(aArray))
	EndIf
	
	For nY := 1 To Len(aArray)
		
		If !lIsBlind
			IncProc('Atualizando...')
		EndIf
		
		BeginSQL Alias cAlias
			SELECT TOP 1 
				E1_NUM
			FROM 
				%TABLE:SE1% SE1
			WHERE
	  			SE1.%NOTDEL% AND
	  			SE1.E1_CLIENTE = %Exp:aArray[nY,01]% AND
	  			SE1.E1_LOJA = %Exp:aArray[nY,02]% AND
	  			SE1.E1_SALDO > 0 AND
	  			SE1.E1_VENCREA < %Exp:cDtVenc%  
		EndSQL
	
		(cAlias)->(DbGoTop())
		If (cAlias)->(Eof()) .And. (cAlias)->(Bof())
			SA1->(dbgoto(aArray[nY,03]))
			Reclock("SA1",.F.)
				SA1->A1_ZZSTAT 	:= 'N'
				If GetMV("ZZ_BLQCLIC")
					SA1->A1_MSBLQL 	:= '2'   
				EndIf
			MsUnLock("SA1")	
		EndIf
		(cAlias)->(dbCloseArea())
	Next nY
RETURN()	