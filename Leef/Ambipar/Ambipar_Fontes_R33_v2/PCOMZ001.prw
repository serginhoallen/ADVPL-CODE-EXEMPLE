#include 'protheus.ch'
#include 'parmtype.ch'

user function PCOMZ001()
	Processa( { || fTextProc( ) } )
RETURN()

STATIC FUNCTION fTextProc()
	Local	cArquivo		:=	""
	Local 	nNumLinhas		:= 	0
	Local	cTexLine		:=	""
	Local	aInfos			:=	{}
	Local	nLin			:=	-1 // para usar como item
	Local	nI				:=	0
	Local	cZAB_FILENT 	:= 	''
	Local	cZAB_ANO 		:= 	''
	Local	cZAB_MES 		:= 	''
	Local	cZAB_CONTA 		:= 	''					
	Local	cZAB_VALOR 		:=	''
	Local	cZAB_CC 		:= 	''	
	Local	cZAB_IC 		:=  ''	
	Local	nZAB_VERSAO 	:= 	1
	Local	cZAB_PERMIS 	:= 	'1'
	Local	lGrava 			:= .F.
	Local	lVersao 		:= .F.
	Local	cAliasQ			:=	GetNextAlias()
	Local	nTotRegs		:=	0
	
	cArquivo 	:=	cGetFile("Todos (*.csv)|*.csv|","Pesquisa arquivos",0,,.T., GETF_LOCALHARD + GETF_NETWORKDRIVE)
	
	FT_FUSE(cArquivo)                
	FT_FGOTOP() 
	
	nNumLinhas	:= FT_FLastRec() 	
	ProcRegua( nNumLinhas )
	
	FT_FGOTOP() 
	
	While !FT_FEOF()	
		nLin ++
		IncProc()		
		If nLin > 0
			cTexLine := FT_FREADLN()
			//Realiza o tratamento no texto para que a cada existencia de ",", vire uma posicao de array
			cTexLine := StrTran( cTexLine , "." , "" )
			cTexLine := StrTran( cTexLine , "," , "." )
			cTexLine := StrTran( cTexLine , ";" , " ; " )
			
			lGrava := .F.
		
			If Empty(AllTrim(cTexLine))
				FT_FSKIP()
				Loop
			EndIf
		
			//Retirar espaços em brancos antes e depois dos valores
			aInfos := StrTokArr( cTexLine , ";" )
			For nI := 1 to Len(aInfos)
				aInfos[nI] := Alltrim(aInfos[nI])			
			Next nI
			
			// aInfos[1] //EMPRESA	
			cZAB_FILENT := fGetFil(aInfos[2]) //FILIAL	
			cZAB_ANO := aInfos[3] //ANO	
			cZAB_MES := fGetMes(aInfos[4]) //MES	
			cZAB_CONTA := aInfos[5] + aInfos[6] //CTA DEBITO	x   //CTA CREDITO
			aInfos[8] := Val(aInfos[8])					
			cZAB_VALOR := If(aInfos[8]>=0, aInfos[8], aInfos[8]*-1) //VALOR	
			cZAB_CC := aInfos[9] + aInfos[10] //CC DEBITO	x    //CC CREDITO	
			cZAB_IC :=  aInfos[11] + aInfos[12] //IC DEBITO	x	 //IC CREDITO	
			
			//aInfos[13] //CV DEBITO	
			//aInfos[14] //CV CREDITO
			//aInfos[7] //DESCRICAO
			
			//Validar
			If ! lVersao
				BeginSQL Alias cAliasQ
					SELECT 
						COUNT(*) AS REGISTR 
					FROM 
						%TABLE:ZAB% AS ZAB
					WHERE
						ZAB.%NOTDEL%
						AND ZAB_FILENT = %EXP:cZAB_FILENT%
						AND ZAB_ANO = %EXP:cZAB_ANO%
						AND ZAB_VERSAO = %EXP:nZAB_VERSAO%
				EndSQL
				
				nTotRegs := (cAliasQ)->REGISTR
				
				(cAliasQ)->(dbCloseArea())
			
				If nTotRegs > 0
					If MsgYesNo("Esta versão já exite para esta filial, deseja substituir?")
						BeginSQL Alias cAliasQ
							SELECT 
								R_E_C_N_O_ AS REGISTR 
							FROM 
								%TABLE:ZAB% AS ZAB
							WHERE
								ZAB.%NOTDEL%
								AND ZAB_FILENT = %EXP:cZAB_FILENT%
								AND ZAB_ANO = %EXP:cZAB_ANO%
								AND ZAB_VERSAO = %EXP:nZAB_VERSAO%
						EndSQL
						
						While ! (cAliasQ)->(EOF())	
							ZAB->(dbGoTo( (cAliasQ)->REGISTR ))
								RecLock("ZAB",.f.,.t.)
									ZAB->(dbdelete())
								MsUnlock("ZAB")
							
						
							(cAliasQ)->(dbSkip())	
						EndDo
						
						(cAliasQ)->(dbCloseArea())	
						lVersao := .T.			
					Else
						lVersao := .F.
						Alert("Importe com outra versão. Operação Cancelada!")
						Exit
					EndIf
				Else
					lVersao := .T.
				EndIf
			EndIf			
			
			lGrava := lVersao
			
			
			//Gravar
			If lGrava
				RecLock('ZAB', .T.)
					ZAB_FILENT := cZAB_FILENT
					ZAB_ANO := cZAB_ANO
					ZAB_MES := 	cZAB_MES
					ZAB_CONTA := cZAB_CONTA		
					ZAB_VALOR := cZAB_VALOR
					ZAB_CC := cZAB_CC
					ZAB_IC := cZAB_IC
					ZAB_VERSAO := nZAB_VERSAO
					ZAB_PERMIS := cZAB_PERMIS
				MsUnLock()
			EndIf
			
			
		EndIf
		FT_FSKIP()	
	endDo 
	FT_FUSE()  
	Alert("fim")
Return

Static Function fGetFil(cFilGet)
	Local 	cRet		:=	''

	If cFilGet == '18180' //SUATRANS EMERGENCIA S/A                  
		cRet := '90000'
	ElseIf cFilGet == '19190' //RESI SOLUTION TRANSPORTE E GERENCIAMENTO 
		cRet := '91000'
	ElseIf cFilGet == '21210' //ECOSORB - MATRIZ                         
		cRet := '94000'
	Else
		cRet := cFilGet 
	EndIf
	
Return(cRet)

Static Function fGetMes(cMesGet)
	Local 	cRet		:=	''

	If cMesGet == 'JANEIRO'                 
		cRet := '01'
	ElseIf cMesGet == 'FEVEREIRO' 
		cRet := '02'
	ElseIf cMesGet == 'MARÇO'                         
		cRet := '03'
	ElseIf cMesGet == 'ABRIL'      
		cRet := '04'
	ElseIf cMesGet == 'MAIO'   
	 	cRet := '05'
	ElseIf cMesGet == 'JUNHO'      
		cRet := '06'
	ElseIf cMesGet == 'JULHO' 
	    cRet := '07'
	ElseIf cMesGet == 'AGOSTO'  
		cRet := '08' 
	ElseIf cMesGet == 'SETEMBRO'
		cRet := '09'    
	ElseIf cMesGet == 'OUTUBRO'
		cRet := '10' 
	ElseIf cMesGet == 'NOVEMBRO'  
		cRet := '11'    
	ElseIf cMesGet == 'DEZEMBRO' 
		cRet := '12'          
	Else
		cRet := cFilGet 
	EndIf
	
Return(cRet)
