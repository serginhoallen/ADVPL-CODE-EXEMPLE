 #INCLUDE 'PROTHEUS.CH'
 #include "topconn.ch"

/*
* Funcao				: TMA050GRV
* Autor				: DANIEL TORNISIELO
* Data				: 26/06/2015
* Descrição			: Este Ponto de Entrada, localizado no TMSA050 (Notas-Fiscais do Cliente), é executado após gravação de cada Nota-Fiscal(DTC).
*
* Parametros		: n/a
*
* Observacoes		: n/a
*/
USER FUNCTION TMA050GRV()
	Local cAlias 	:= GetNextAlias()
	Local nI 		:= 0
	Local cLoteDET	:= ""
	Local aDet		:= {} 
	
	If Empty(DTC->DTC_NUMSOL) .And. SubStr(cFilAnt,1,2) $ "14"
	
		//Feito para Oxiteno para gerar NFSe quando for do mesmo municipio, durante a leitura do EDI
		If DTC->DTC_CDRORI == DTC->DTC_CDRDES .and. DTC->DTC_CDRORI == DTC->DTC_CDRCAL
			Reclock("DTC",.F.)
				DTC->DTC_SERVIC := SuperGetMV("ZZ_TMSSMUN",,"153")
			MsUnLock("DTC")
			
			Reclock("DTP",.F.)
				DTP->DTP_TIPLOT := SuperGetMV("ZZ_TMSNFSE",,"1")
			MsUnLock("DTP") 
		EndIf
		
		//Epecífico da Oxiteno para importar os componentes vindos do EDI para validar o XML ao subir no Portal deles
		SA1->(dbSetOrder(1))
		SA1->(dbSeek(xFilial('SA1') + DTC->DTC_CLIREM + DTC->DTC_LOJREM ))
		
		DE5->(dbSetOrder(1))
		If DE5->(dbSeek(xFilial('DE5') + SA1->A1_CGC + DTC->DTC_NUMNFC + DTC->DTC_SERNFC))
			cLoteDET := DE5->DE5_LOTEDI
		   
			BeginSQL Alias cAlias
				SELECT 
					DET_CODPAS,
					DET_VALOR
				FROM
					%TABLE:DET% DET
				WHERE 
					DET.%NOTDEL% AND
					DET.DET_LOTEDI = %Exp:cLoteDET%
				ORDER BY 
					DET.DET_ITEM ASC
			EndSQL
		
			(cAlias)->(DbGoTop())
			While (cAlias)->(!Eof())
	 			aAdd(aDet , { (cAlias)->DET_CODPAS, (cAlias)->DET_VALOR })
	    		(cAlias)->(dbSkip())
			EndDo
			(cAlias)->(dbCloseArea())
		EndIf
	  
	 	For nI := 1 To Len(aDet) 		
			Reclock("DVR",.T.)
				DVR->DVR_FILIAL := xFilial("DVR")
				DVR->DVR_FILORI := DTC->DTC_FILORI
				DVR->DVR_LOTNFC := DTC->DTC_LOTNFC
				DVR->DVR_CLIREM := DTC->DTC_CLIREM
				DVR->DVR_LOJREM := DTC->DTC_LOJREM
				DVR->DVR_CLIDES := DTC->DTC_CLIDES
				DVR->DVR_LOJDES := DTC->DTC_LOJDES                            	
				DVR->DVR_SERVIC := DTC->DTC_SERVIC
				DVR->DVR_NUMNFC := DTC->DTC_NUMNFC
				DVR->DVR_SERNFC := DTC->DTC_SERNFC
				DVR->DVR_CODPRO := DTC->DTC_CODPRO
				DVR->DVR_CODPAS := aDet[nI,01]
				DVR->DVR_VALOR	:= aDet[nI,02]
				DVR->DVR_CODNEG := "01"
			MsUnLock("DVR")
		Next nI
		
		fSolCol()
	EndIf 
RETURN()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao: fSolCol - 	Monta tela para que o usuário selecione a Solicitação de Coleta
//³ Autor : DANIEL TORNISIELO - EXXEMPLO											³
//³ Data  : 02/07/2015																	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function fSolCol()
	Local oFont    	:=	NIL 
	Local nOpc			:=	0 
	Local oNo			:= LoadBitmap(GetResources() , "LBNO")
	Local oOk	   	:= LoadBitmap(GetResources() , "LBOK")
	Local cAliasDT5 	:= GetNextAlias()
	Local aButtons		:= {}
	Local nI 			:= 0

	Private aRet		:=	{}
	Private oRet		:=	NIL
	Private oDlgSolC	:=	NIL   
	Private dDtCol		:= DTC->DTC_DATCOL
	Private cHrCol		:= DTC->DTC_HORCOL
	Private dDtEnt		:= DTC->DTC_DTENTR
	Private cHrEnt		:= DTC->DTC_HORENT
	Private oSay1, oGet1, oSay2, oGet2, oSay3, oGet3, oSay4, oGet4	   

	BeginSQL Alias cAliasDT5
		SELECT
			DT5_FILIAL,
			DT5_NUMSOL,
			DT5_CLIDES,
			DT5_LOJDES,
			A1_NOME,
			DT5_DATSOL,
			DT5_CDRORI AS ORIGEM
		FROM
			%TABLE:DT5% DT5
			INNER JOIN %TABLE:SA1% SA1 ON SA1.%NOTDEL% AND SA1.A1_COD = DT5.DT5_CLIDES AND SA1.A1_LOJA = DT5.DT5_LOJDES
		WHERE
			DT5.%NOTDEL% AND
			DT5.DT5_FILIAL = %EXP:DTC->DTC_FILORI% AND
			DT5.DT5_CLIDES = %EXP:DTC->DTC_CLIDES% AND
			DT5.DT5_LOJDES = %EXP:DTC->DTC_LOJDES% AND
			DT5.DT5_STATUS IN('1','2','3')
		ORDER BY DT5_DATSOL ASC
	EndSQL
	
	While (cAliasDT5)->(!Eof())
		aAdd(aRet , { 	.F. ,; 
							(cAliasDT5)->DT5_FILIAL,;
							(cAliasDT5)->DT5_NUMSOL,; 
							AllTrim((cAliasDT5)->DT5_CLIDES) + ' ' + AllTrim((cAliasDT5)->DT5_LOJDES) + ' - ' + AllTrim((cAliasDT5)->A1_NOME)  ,; 
							DtoC(StoD((cAliasDT5)->DT5_DATSOL)),; 
							(cAliasDT5)->ORIGEM })  		
		(cAliasDT5)->(dbSkip())
  EndDo
  (cAliasDT5)->(dbCloseArea()) 
 
 	If Len(aRet) == 0
 		Return()
 	EndIf
 	
	Define Font oFont  Name "Tahoma" Size 0,-11 Bold	

	Setapilha()	  		
	Define DIALOG oDlgSolC Title "Solicitação de Coleta - Nota: " + DTC->DTC_NUMNFC From 000,000 To 350,620 Of oMainWnd Pixel

		@ 005,005 To 120,306 Label "Seleção de Solicitação de Coleta"	Of oDlgSolC Pixel Color CLR_RED

		oRet := TcBrowse():New(015,010,290,100,,,,oDlgSolC,,,,,,,,,,,,.f.,,.t.,,.f.,,,,)

		oRet:AddColumn( TcColumn():New( "  "    			,{ || iif(aRet[oRet:nAt,01],oOk,oNo) 	}	, "@!"	,,,"CENTER"	,015,.t.,.f.,,,,.f.,) )     						
		oRet:AddColumn( TcColumn():New( "Filial"			,{ || aRet[oRet:nAt,02]  					}	, "@!"	,,,"LEFT"	,035,.f.,.f.,,,,.f.,) )     						
		oRet:AddColumn( TcColumn():New( "Num. Sol."  	,{ || aRet[oRet:nAt,03]  					}	, "@!"	,,,"LEFT"	,040,.f.,.f.,,,,.f.,) )
		oRet:AddColumn( TcColumn():New( "Cliente"  		,{ || aRet[oRet:nAt,04]  					}	, "@!"	,,,"LEFT"	,150,.f.,.f.,,,,.f.,) )   
		oRet:AddColumn( TcColumn():New( "Data"  			,{ || aRet[oRet:nAt,05]  					}	, "@!"	,,,"LEFT"	,040,.f.,.f.,,,,.f.,) )   
		oRet:AddColumn( TcColumn():New( "Origem"  		,{ || aRet[oRet:nAt,06]  					}	, "@!"	,,,"LEFT"	,080,.f.,.f.,,,,.f.,) )
		
		@ 128, 005 SAY oSay1 PROMPT "Data Coleta:" SIZE 040, 007 OF oDlgSolC COLORS 0, 16777215 PIXEL 
	   @ 125, 050 MSGET oGet1 VAR dDtCol SIZE 050, 010 OF oDlgSolC COLORS 0, 16777215 PIXEL 
	   
	   @ 128, 105 SAY oSay2 PROMPT "Hora Coleta:" SIZE 040, 007 OF oDlgSolC COLORS 0, 16777215 PIXEL 
	   @ 125, 150 MSGET oGet2 VAR cHrCol SIZE 050, 010 OF oDlgSolC Picture "@r 99:99" COLORS 0, 16777215 PIXEL
	   
	   @ 148, 005 SAY oSay3 PROMPT "Data Entrega:" SIZE 040, 007 OF oDlgSolC COLORS 0, 16777215 PIXEL 
	   @ 145, 050 MSGET oGet3 VAR dDtEnt SIZE 050, 010 OF oDlgSolC COLORS 0, 16777215 PIXEL
	   
	   @ 148, 105 SAY oSay4 PROMPT "Hora Entrega:" SIZE 040, 007 OF oDlgSolC COLORS 0, 16777215 PIXEL 
	   @ 145, 150 MSGET oGet4 VAR cHrEnt SIZE 050, 010 OF oDlgSolC Picture "@r 99:99" COLORS 0, 16777215 PIXEL
		
		oRet:SetArray(aRet)              								
		oRet:bLDblClick		:= { || fSel(oRet:nAt) }

	Activate DIALOG oDlgSolC CENTERED ON INIT EnchoiceBar(oDlgSolC,{|| nOpc:=1, If(fValida(),oDlgSolC:End(),nOpc:=0) },{|| nOpc:=0, oDlgSolC:End() } , , aButtons)
	Setapilha()		

	If	nOpc == 1
		For nI := 1 To Len(aRet)
			If aRet[nI,01]
				Reclock("DTC",.F.)
					DTC->DTC_FILCFS := aRet[nI,02]
					DTC->DTC_NUMSOL := aRet[nI,03]
					DTC->DTC_DATCOL := dDtCol
					DTC->DTC_HORCOL := cHrCol		 
					DTC->DTC_DTENTR := dDtEnt		 
					DTC->DTC_HORENT := cHrEnt		
				MsUnLock("DTC")
			EndIf
		Next nI
	EndIf
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: fSel - Seleção do Array
//+------------------------------------------- 
STATIC FUNCTION fSel(nLinha)
	Local nI := 0
		
	For nI := 1 To Len(aRet)
		If nLinha != nI
			aRet[nI,01] := .F.
		EndIf
	Next nI
	
	aRet[nLinha,01] := !aRet[nLinha,01]
	
	oRet:SetArray(aRet)
	oRet:Refresh()
	oDlgSolC:Refresh()
RETURN() 

***************************************************************
//+-------------------------------------------
//|Função: fValida - Validação
//+------------------------------------------- 
STATIC FUNCTION fValida()
	Local nI 	:= 0
	Local lRet 	:= .F.
	
	For nI := 1 To Len(aRet)
		If aRet[nI,01]
			lRet := .T.
		EndIf
	Next nI
	
	If lRet .And. Empty(dDtCol)
		lRet := .F.
	EndIf
	
	If lRet .And. Empty(cHrCol)
		lRet := .F.
	EndIf 
	
	If lRet .And. Empty(dDtEnt)
		lRet := .F.
	EndIf 
	
	If lRet .And. Empty(cHrEnt)
		lRet := .F.
	EndIf  
RETURN(lRet)