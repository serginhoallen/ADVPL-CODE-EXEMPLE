#include "tbiconn.ch"
#include "topconn.ch"
#Include "Protheus.ch" 

/*
* Funcao			: JOBATCCT
* Autor			: DANIEL TORNISIELO
* Data			: 21/09/2015
* Descrição		: Job que atualiza o Centro de Custo no Título
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/
USER FUNCTION JOBATCCT()
	Local aParam 	:= {}
	Local nI		:= 0
		
	Private 	lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"
	
	aAdd(aParam , { "00" , "02020" })
		
	If	lIsBlind
		
		For nI := 1 To Len(aParam)
			Prepare Environment Empresa aParam[nI,01] Filial aParam[nI,02]

			SetModulo("SIGAFAT","FAT")
		
			ConOut("                                     ")
			ConOut("-- Iniciando o Job de Atualização Centro de Curto do Título -- ")
			ConOut("                                     ")
			ConOut(DtoC(Date()))
			ConOut(Time())
			ConOut("JOBATCCT - Empresa: " + aParam[nI,01] + " - Filial: " + aParam[nI,02])
			
			fRodaAtu()
			fRodaAtu2()
			
			ConOut("                                     ")
			ConOut("-- Finalizar o Job de Atualização Centro de Curto do Título -- ")
			ConOut("                                     ")
		                                               
			Reset Environment
		Next nI
	Else
		Processa( { || CursorWait() , fRodaAtu() , fRodaAtu2() , CursorArrow() } )
	EndIf
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fRodaAtu - Roda atualização do E1_CCC
//+-------------------------------------------
STATIC FUNCTION fRodaAtu()
	Local cAlias 	:= GetNextAlias()
	Local nCount	:= 0
	Local aArray	:= {}
	Local nY			:= 0
	
	BeginSQL Alias cAlias
		SELECT DISTINCT
			E1_FILORIG,
			E1_NUM, 
			C6_XCC,
			SE1.R_E_C_N_O_ AS RECNOE1
		FROM 
			%table:SE1% SE1
			INNER JOIN %table:SC6% SC6 ON SC6.%notdel% AND C6_NUM = SE1.E1_PEDIDO AND C6_FILIAL = SE1.E1_FILORIG AND C6_XCC <> ' '
		WHERE
			SE1.%notdel% AND 
			SE1.E1_CCC = ' ' AND
			SE1.E1_TIPO IN('NF','RA')
		ORDER BY 
			E1_FILORIG, E1_NUM ASC
	EndSQL
	
	(cAlias)->(DbGoTop())
	Count To nCount
	(cAlias)->(DbGoTop())
	
	If !lIsBlind
		ProcRegua(nCount)
	EndIf
	
	While (cAlias)->(!Eof())
		
		If !lIsBlind
			IncProc('Coletando informações...')
		EndIf
		
		If aScan(aArray,{|x| x[1]+x[2] == (cAlias)->E1_FILORIG + (cAlias)->E1_NUM  }) == 0
			aAdd(aArray , { (cAlias)->E1_FILORIG , (cAlias)->E1_NUM , (cAlias)->C6_XCC , (cAlias)->RECNOE1 })
	   EndIf
		
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())
	                  
	If !lIsBlind
		ProcRegua(Len(aArray))
	EndIf
	
	For nY := 1 To Len(aArray)
	
		If !lIsBlind
			IncProc('Atualizando Centro de Custo: ' + aArray[nY,03] + ' no Título: ' + aArray[nY,01] + '/' + aArray[nY,02])
		Else
			ConOut("Filial: " + aArray[nY,01] + " Título: " + aArray[nY,02] + " Centro de Custo: " + aArray[nY,03])
		EndIf
	
		SE1->(dbgoto(aArray[nY,04]))
		Reclock("SE1",.F.)
			SE1->E1_CCC := aArray[nY,03]
		MsUnLock("SE1")
	Next nY     
Return()
	
***************************************************************
//+-------------------------------------------
//|Função: fRodaAtu2 - Roda atualização E5_CCC
//+-------------------------------------------
STATIC FUNCTION fRodaAtu2() 
	Local cAlias 	:= GetNextAlias()
	Local nCount	:= 0
	Local aArray	:= {}
	Local nY			:= 0

	BeginSQL Alias cAlias
		SELECT DISTINCT
			E1_NUM,
			E1_PREFIXO,
			E1_PARCELA,
			E1_CCC,
			SE5.R_E_C_N_O_ AS RECNOE5
		FROM 
			%table:SE1% SE1
			INNER JOIN %table:SE5% SE5 ON SE5.%notdel% AND 
													E5_NUMERO = E1_NUM AND 
													E5_FILIAL = E1_FILIAL AND 
													E5_PREFIXO = E1_PREFIXO AND 
													E5_CLIENTE = E1_CLIENTE AND 
													E5_LOJA = E1_LOJA AND 
													E5_CCC = ' '
		WHERE
			SE1.%notdel% AND 
			SE1.E1_CCC <> ' ' 
			//AND SE1.E1_TIPO IN('NF','RA')
	EndSQL
	
	(cAlias)->(DbGoTop())
	Count To nCount
	(cAlias)->(DbGoTop())
	
	If !lIsBlind
		ProcRegua(nCount)
	EndIf
	
	While (cAlias)->(!Eof())
		
		If !lIsBlind
			IncProc('Coletando informações...')
		EndIf
		
		aAdd(aArray , { (cAlias)->E1_PREFIXO , (cAlias)->E1_NUM , (cAlias)->E1_PARCELA , (cAlias)->E1_CCC , (cAlias)->RECNOE5 })
		
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())
	                  
	If !lIsBlind
		ProcRegua(Len(aArray))
	EndIf
	
	For nY := 1 To Len(aArray)
		If !lIsBlind
			IncProc('Atualizando Centro de Custo ' + AllTrim(aArray[nY,4]) + ' do Título ' + aArray[nY,2] + ' Prefixo ' + aArray[nY,1] + ' Parcela ' + aArray[nY,3])
		Else
			ConOut('Atualizando Centro de Custo ' + AllTrim(aArray[nY,4]) + ' do Título ' + aArray[nY,2] + ' Prefixo ' + aArray[nY,1] + ' Parcela ' + aArray[nY,3])
		EndIf
	
		SE5->(dbgoto(aArray[nY,05]))
		Reclock("SE5",.F.)
			SE5->E5_CCC := aArray[nY,04]
		MsUnLock("SE5")
	Next nY           
	    
Return()