#include "tbiconn.ch"
#include "topconn.ch"
#Include "Protheus.ch" 

/*
* Funcao		: JOBRECOB
* Autor			: DANIEL TORNISIELO
* Data			: 29/04/2016
* Descrição		: Job que atualiza a Regua de Cobranca do Título
*
* Parametros	: n/a
*
* Observacoes	: n/a
*/

USER FUNCTION JOBRECOB()
		
	Private 	lIsBlind	:=	IsBlind() .or. Type("__LocalDriver") == "U"
	
		
	If	lIsBlind		
		Prepare Environment Empresa "00" Filial "02048"

		SetModulo("SIGAFAT","FAT")
	
		ConOut("                                     ")
		ConOut("-- Iniciando o Job Régua Cobrança -- ")
		ConOut("                                     ")
		ConOut(DtoC(Date()))
		ConOut(Time())
		
		fRodaRC()
		
		ConOut("                                     ")
		ConOut("-- Finalizar o Job Régua Cobrança -- ")
		ConOut("                                     ")
	                                               
		Reset Environment

	Else
		Processa( { || CursorWait() , fRodaRC() , CursorArrow() } )
	EndIf
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fRodaAtu - Roda atualização
//+-------------------------------------------
STATIC FUNCTION fRodaRC()
	Local cAlias 	:= GetNextAlias()
	Local nCount	:= 0
	Local aArray	:= {}
	Local nY		:= 0
	Local cStatus	:= ''            
	Local dDataVen 	:= StoD('')
	Local cCC		:= '020120|020121|020122' //Centro de Custo da GG
	Local	lVencido	:=	.F.
	Local	nDias		:=	0
	
	BeginSQL Alias cAlias
		SELECT
			SE1.E1_CCC,
			SE1.E1_CCD,
			SE1.E1_VENCREA,
			SE1.R_E_C_N_O_ AS RECNOE1
		FROM 
			%TABLE:SE1% SE1
		WHERE
	  		SE1.%NOTDEL% AND
	  		SE1.E1_SALDO > 0 AND
	  		SE1.E1_ZZRCCON <> 'N' AND
	  		SE1.E1_TIPO = 'NF'  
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
		   
		dDataVen := StoD((cAlias)->E1_VENCREA)
	
		If (cAlias)->E1_CCC == (cAlias)->E1_CCD .And. AllTrim((cAlias)->E1_CCC) $ cCC   // GG       
			cStatus := ''
			
			lVencido := dDataVen < date()
			
			If lVencido
				nDias := DateDiffDay(dDataVen,date())
			Else
				nDias := DateDiffDay(date(),dDataVen)
			EndIf
					
			If ! lVencido  .and. nDias <= 10 
		    	cStatus	:= '1' // <10		Preventiva
		 	EndIf
 
		    If lVencido .And. nDias >= 3 
				cStatus := '2' // 3>15 	Inadimplente
			EndIf
			
			If lVencido .And. nDias >= 16 
				cStatus := '3' // 16>21 	Comercial
			EndIf
			
			If lVencido .And. nDias >= 22 
				cStatus := '4' // 22>30 		Protesto / Serasa
			EndIf
			
			If lVencido .And. nDias >= 31                  
				cStatus := '5' // 31>90 		Terceirizada
			EndIf
			
			If lVencido .And. nDias >= 190
				cStatus := '6' // >190     Jurídico
			EndIf
		Else
			cStatus := ''
			
			lVencido := dDataVen < date()
			If lVencido
				nDias := DateDiffDay(dDataVen,date())
			Else
				nDias := DateDiffDay(date(),dDataVen)
			EndIf
					
			If ! lVencido .and. nDias <= 15 
		    	cStatus	:= '1' // <15 		Preventiva
		 	EndIf
 
		    If lVencido .And. nDias >= 3 
				cStatus := '2' // 3>30 	Inadimplente
			EndIf
			
			If lVencido .And. nDias >= 31 
				cStatus := '3' // 31>40 	Comercial
			EndIf
			
			If lVencido .And. nDias >= 41 
				cStatus := '4' // >41 		Protesto / Serasa
			EndIf
			
			If lVencido .And. nDias >= 60                  
				cStatus := '5' // >60 		Terceirizada
			EndIf
			
			If lVencido .And. nDias >= 120
				cStatus := '6' // >120     Jurídico
			EndIf
		EndIf
	
		aAdd(aArray , { cStatus , (cAlias)->RECNOE1 })
	
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())
	
	For nY := 1 To Len(aArray)
		SE1->(dbgoto(aArray[nY,02]))
		Reclock("SE1",.F.)
			SE1->E1_ZZRECOB := aArray[nY,01]
		MsUnLock("SE1")
	Next nY
	
RETURN()