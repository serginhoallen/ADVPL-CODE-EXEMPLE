#INCLUDE "PROTHEUS.CH"
#INCLUDE "report.ch"
   
#define EX_LEFT		001                                                                      
#define EX_CENTER		002
#define EX_RIGHT		003

#define EX_GENERAL 	001
#define EX_NUMBER		002
#define EX_MONETARY	003                                                                                        
#define EX_DATETIME	004 

/*
* Funcao				: GPEM570Z 
* Autor				: DANIEL TORNISIELO
* Data				: 12/02/2016
* Descrição			: Relatório da Dirf.
* Observacoes		: 
*/
User Function GPEM570Z()
	Private aArray		:= {}
	
	GPEM570R3Z()
Return()
         
***************************************************************
//+-------------------------------------------
//|Função: GPEM570R3Z
//+-------------------------------------------
Static Function GPEM570R3Z()
	Private LI       := 0
	Private cAno	 := ""
   
	If Pergunte("GPM570", .T.)
		cFilDe 		:= MV_PAR01
		cFilAte		:= MV_PAR02
		cCGCDe 		:= MV_PAR03
		cCGCAte		:= MV_PAR04
		cMatDe		:= MV_PAR05
		cMatAte		:= MV_PAR06
		nApenasIr	:= MV_PAR07 
		cNomeDe		:= MV_PAR08
		cNomeAte		:= MV_PAR09
		nApValNeg	:= MV_PAR10
		nAnoComp		:= MV_PAR11  
		nValAcima	:= MV_PAR12
		
		cAno		:= Strzero(nAnoComp,4)
		
		GM570Imp()
	EndIf
Return()
  
***************************************************************
//+-------------------------------------------
//|Função: GM570Imp
//+-------------------------------------------
Static Function GM570Imp()
	Local aDirfv[14,3]
	Local aMes   := { "Janeiro  ","Fevereiro","Marco    ","Abril    ","Maio     ","Junho    ","Julho    ","Agosto   ","Setembro ","Outubro  ","Novembro ","Dezembro ","13o.Sal. ","Total    "}                               			
	Local aArea := GetArea()
	Local lValorIR
	Local lFirst	:= .T. 
	Local M
	Local n
	Local nFunc := 0
	Local nValRend := 0
	Local nI := 0
	Local lRateio   := IIF(mv_par13 == 1,.T.,.F.)
	Local aRateio := {}

	Private cAcessaSRL	:= &( " { || " + ChkRH( "GPEM570" , "SRL" , "2" ) + " } " )
	Private cAcessaSR4	:= &( " { || " + ChkRH( "GPEM570" , "SR4" , "2" ) + " } " )
	
	Private wCabec1	:= " Mes       Moeda    Rend. Tributavel             Deducoes       Imposto Retido" 
	
	dbSelectArea( "SRL" )
	dbSetOrder(1)
	dbSeek(cFilDe + cMatDe,.T.)
	cInicio  := "SRL->RL_FILIAL + SRL->RL_MAT"
	cFim     := cFilAte + cMatAte
	
	cFilAnterior := Replicate("!", 5)
	
	dbSelectArea( "SRL" )
	
	While !SRL->( Eof() ) .And. &cInicio <= cFim
			
		If SRL->RL_FILIAL # cFilAnterior
			If cFilAnterior # Replicate("!", 5)
				IMPR(" ","F")
			Endif
			cFilAnterior := SRL->RL_FILIAL
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consiste Parametrizacao do Intervalo de Impressao            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SRL->RL_FILIAL   < cFilDe) .Or. (SRL->RL_FILIAL   > cFilAte) .Or.;	
		   (SRL->RL_CGCFONT  < cCGCDe) .Or. (SRL->RL_CGCFONT  > cCGCAte) .Or.;
	 	   (SRL->RL_MAT      < cMatDe) .Or. (SRL->RL_MAT      > cMatAte) .Or.;	   	
		   (SRL->RL_BENEFIC  < cNomeDe) .Or. (SRL->RL_BENEFIC  > cNomeAte)
		    dbSelectArea( "SRL" )
			DbSkip()
			Loop
		EndIf
	
		dbSelectArea( "SRL" )
		cChave := SRL->RL_FILIAL + SRL->RL_MAT
		While !Eof() .And. SRL->RL_FILIAL + SRL->RL_MAT = cChave
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Consiste controle de acessos e filiais validas               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !(SRL->RL_FILIAL $ fValidFil()) .Or. !Eval(cAcessaSRL)
				SRL->( DbSkip() )
				Loop
			EndIf
			
			For M = 1 to 14
				For N = 1 TO 3
					aDirfv[M,N] := 000000000000.00
				Next N
			Next M
			lValorIr 	:= .F.
			lNegativo   := .F.
			nTemVl		:= 0
			nValRend	:= 0
			
			dbSelectArea( "SR4" )
			dbSeek( SRL->RL_FILIAL+ SRL->RL_MAT + SRL->RL_CPFCGC + SRL->RL_CODRET + cAno )
			While ! Eof() .And. SRL->RL_FILIAL + SRL->RL_MAT + SRL->RL_CPFCGC + SRL->RL_CODRET + cAno;
					+ SRL->RL_PAIS + SRL->RL_NIFEX == SR4->R4_FILIAL + SR4->R4_MAT + SR4->R4_CPFCGC; 
					+ SR4->R4_CODRET + SR4->R4_ANO + SR4->R4_PAIS + SR4->R4_NIFEX 
	
		        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Consiste controle de acessos                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !(SR4->R4_FILIAL $ fValidFil()) .Or. !Eval( cAcessaSR4 )
					SR4->( DbSkip() )
					Loop
				EndIf
			    
			    If Len(Alltrim(SR4->R4_TIPOREN)) == 1
					If Alltrim(SR4->R4_TIPOREN) $ 'AxBxCxDxJxKxLxTxM'
						nMes   := Val(SR4->R4_MES)
						If Alltrim(SR4->R4_TIPOREN) $ 'AxJ'
							nElem  := 1
							nMes   := If (Alltrim(SR4->R4_TIPOREN) = "A",Val(SR4->R4_MES),13)
		                Elseif Alltrim(SR4->R4_TIPOREN) $ 'BxCxKxTxM'
							nElem  := 2
							nMes   := If (Alltrim(SR4->R4_tiporen) # "K",Val(SR4->R4_MES),13)
						Elseif Alltrim(SR4->R4_TIPOREN) $ 'DxL'
							nElem  := 3
							nMes   := If (Alltrim(SR4->R4_TIPOREN) # "L",Val(SR4->R4_MES),13)
		
							//--Seta Variavel que tem IR 
							If Alltrim(SR4->R4_TIPOREN) == 'D'
								lValorIR := .T.						
							Endif	
						Endif
		
						nMesUf := Val(SR4->R4_MES)
						aDirfv[nMes,nElem] +=  SR4->R4_VALOR
						aDirfv[14,nElem]   +=  SR4->R4_VALOR
						nTemVl	+=  SR4->R4_VALOR
						If nElem == 1
							nValRend += SR4->R4_VALOR
						EndIf		
						//--Verifica se Tem Valores Negativos
						If SR4->R4_VALOR < 0.00
							lNegativo := .T.
						Endif
							
					Endif
				ElseIf Len(Alltrim(SR4->R4_TIPOREN)) == 2            
					nMes := 13
					If Alltrim(SR4->R4_TIPOREN) $ 'B1xC1xK1xT1xM1'
						nElem  := 2
				    EndIf
	
					nMesUf := 13
					aDirfv[nMes,nElem] +=  SR4->R4_VALOR
					aDirfv[14,nElem]   +=  SR4->R4_VALOR
					nTemVl	+=  SR4->R4_VALOR
					If nElem == 1
						nValRend += SR4->R4_VALOR
					EndIf		
				Endif
		
				dbSkip()
			Enddo
	
			If nValRend < nValAcima .and. nApValNeg # 1
				SRL->( DbSkip() )
				Loop
			EndIf
	
			If nTemVl = 0    // se houver valor, dezpreza o funcionario
			    dbSelectArea( "SRL" )
				dbSkip()
				loop
			Endif
	
			If nApValNeg # 1 .or. (nApValNeg==1 .And. lNegativo )
	
				If nApenasIr # 1  .Or. (nApenasIr == 1  .And. lValorIr) 
	
					For M = 1 to 14
						aAdd(aArray , {aMes[M], "Real", aDirfv[M,1], aDirfv[M,2], aDirfv[M,3], SRL->RL_CODRET, SRL->RL_CPFCGC, SRL->RL_BENEFIC })
					Next M
	
				Endif	
	
	    	Endif
	
			dbSelectArea( "SRL" )
			dbSkip()
	
		Enddo
	Enddo
	
	Processa( { || CursorWait() , fGeraExc() , CursorArrow() } , "Carregando" )
	
	RestArea(aArea)
Return()    

***************************************************************
//+-------------------------------------------
//|Função: fGeraExc
//+-------------------------------------------
STATIC FUNCTION fGeraExc()
	Local w
	Local oExcel 	:= 	FwMsExcel():New()
	
	oExcel:AddworkSheet("Parametros")
	oExcel:AddTable("Parametros","Parâmetros")
	oExcel:AddColumn("Parametros","Parâmetros","Parâmetro"						, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Parametros","Parâmetros","Valor"								, EX_LEFT		, EX_GENERAL	)
	
	oExcel:AddRow("Parametros","Parâmetros",{ "Relatório: " 			  			, "GPEM570Z" })
	oExcel:AddRow("Parametros","Parâmetros",{ "Emissão: " 				  		, DtoC(date()) })
	oExcel:AddRow("Parametros","Parâmetros",{ "Hora: " 				  			, time() })
	oExcel:AddRow("Parametros","Parâmetros",{ "Filial De: " 					  	, MV_PAR01 })
	oExcel:AddRow("Parametros","Parâmetros",{ "Filial Até: " 					, MV_PAR02 })
	oExcel:AddRow("Parametros","Parâmetros",{ "CNPJ De: " 					  	, MV_PAR03 })
	oExcel:AddRow("Parametros","Parâmetros",{ "CNPJ Até: " 					  	, MV_PAR04 })
	oExcel:AddRow("Parametros","Parâmetros",{ "Matrícula De : " 				, MV_PAR05 })
	oExcel:AddRow("Parametros","Parâmetros",{ "Matrícula Até: " 				, MV_PAR06 })
	oExcel:AddRow("Parametros","Parâmetros",{ "Apenas I.R. Retido: " 			, iif(MV_PAR07==1,"Sim","Não") })
	oExcel:AddRow("Parametros","Parâmetros",{ "Nome De: " 					  	, MV_PAR08 })
	oExcel:AddRow("Parametros","Parâmetros",{ "Nome Até: " 					  	, MV_PAR09 })
	oExcel:AddRow("Parametros","Parâmetros",{ "Apenas Valores Negativos: "  , iif(MV_PAR10==1,"Sim","Não") })
	oExcel:AddRow("Parametros","Parâmetros",{ "Ano-calendário: " 				, MV_PAR11 })
	oExcel:AddRow("Parametros","Parâmetros",{ "Redimento Acima De: " 			, AllTrim(Str(MV_PAR12)) })
	 	 
	oExcel:AddworkSheet("Relatório")
	oExcel:AddTable("Relatório","Relatório")
	oExcel:AddColumn("Relatório","Relatório","Mês"			   			, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Moeda"			   		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Red. Tributável"  		, EX_RIGHT		, EX_MONETARY	)
	oExcel:AddColumn("Relatório","Relatório","Deduções"  					, EX_RIGHT		, EX_MONETARY	)
	oExcel:AddColumn("Relatório","Relatório","Imposto Retido"  			, EX_RIGHT		, EX_MONETARY	)
	oExcel:AddColumn("Relatório","Relatório","Cod. Retenção"  	 		, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","CNPJ/CPF"  	   			, EX_LEFT		, EX_GENERAL	)
	oExcel:AddColumn("Relatório","Relatório","Nome"   						, EX_LEFT		, EX_GENERAL	)
	
	ProcRegua(Len(aArray))
	
	For w := 1 to Len(aArray)
		IncProc("Montando Excel...")
				
		oExcel:AddRow("Relatório","Relatório" ,	{ 	aArray[w,01], ;																										   
														   		aArray[w,02], ;
														   		aArray[w,03], ;														   
																	aArray[w,04], ;													   
																	aArray[w,05], ;
																	aArray[w,06], ;													   												
																	aArray[w,07], ;																
																	aArray[w,08]} )	
  	Next w

	oExcel:Activate()
	
	if	File("c:\windows\temp\GPEM570Z.xml")	
		fErase("c:\windows\temp\GPEM570Z.xml")
	endif
	
	oExcel:GetXMLFile("c:\windows\temp\GPEM570Z.xml")
	ShellExecute("open","excel.exe","c:\windows\temp\GPEM570Z.xml","",5)
RETURN()  