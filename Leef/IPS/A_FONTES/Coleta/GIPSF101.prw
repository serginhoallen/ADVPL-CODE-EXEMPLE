#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GIPSF101  ºAutor  ³DENIS TSUCHIYA      º Data ³  09/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³GATILHO PARA CALCULO DOS PERCENTUAIS INFORMADOS NA COLETA   º±±
±±º          ³COM BASE NOS VALORES INFORMADOS PESQUISAR O RANGE UMIDADE   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION GIPSFUMI(cTIPO)

LOCAL cCODPRO 	:= M->ZF5_CODPRO
LOCAL nQLIQ		:= M->ZF5_BSCALC //IF(M->ZF5_QLIQUI==0  ,M->ZF5_BSCALC,M->ZF5_QLIQUI) //QUANTIDADE LIQUIDA NA MEMORIA, SEMPRE SERÁ ATUALIZADA A CADA CALCULO!!
LOCAL nBSCALC 	:= M->ZF5_BSCALC
LOCAL cTRANSP	:= M->ZF5_CODTRA //CODIGO DO TRANSPORTADORA
LOCAL cFORNEC	:= POSICIONE("SA4",1,xFILIAL("SA4")+cTRANSP,"A4_FORNECE")
                   
nQLiq := Atu_QLiq(cTipo)


//Testo se foi digitado o produto!
//Se estiver vazio...
IF EMPTY(cCODPRO)
    //...Aviso o user!
	MSGBOX("Deve-se informar primeiro o produto.","Gatilho GIPSFUMI","INFO")
	RETURN()
ELSE //Se não estiver vazio...
	//...Inicio o calculo! 
	//Verifico qual o percentual informado
	DO CASE
		CASE cTIPO == "1"
			nPERCINFO 	:= M->ZF5_PERUMI
		CASE cTIPO == "2"
			nPERCINFO 	:= M->ZF5_PERDIL
		CASE cTIPO == "3"
			nPERCINFO 	:= M->ZF5_PERBOR
		CASE cTIPO == "4"
			nPERCINFO 	:= M->ZF5_PERVEG
	END CASE			
			
	cCLASSE		:= M->ZF5_CLASSE
    lTem := .f.

	dBsELECTaREA("ZF4")
	//Monto uma Query para trazer o registro do cálculo
	cQuery := "SELECT 	*   "
	cQuery += "FROM " + RetSQLName("ZF4") + " ZF4 "
	cQuery += "	WHERE 	ZF4_PRODUT = '" + cCODPRO + "' AND "     
	cQuery += "         ZF4_CODFOR = '" + cFORNEC + "' AND "
	cQuery += "  ZF4_REGDE  <= " + CVALTOCHAR(nPERCINFO)+"  AND "
	cQuery += "  ZF4_REGATE >= " + CVALTOCHAR(nPERCINFO)+"  AND "
	cQuery += "  ZF4_TPCALC = '" + cTIPO   + "' AND " 
	cQuery += "  ZF4_CLASSE = '" + cCLASSE + "' AND "
	cQuery += "  ZF4_BLOQ = '2' AND "
	cQuery += "  ZF4.D_E_L_E_T_ <> '*' " 
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB2",.F.,.T.)                       
	DbGoTop()
    If !Eof()
		nTOLERA := TB2->ZF4_TOLER
		nQUEBRA := TB2->ZF4_APLIC 
		cINDIC	:= TB2->ZF4_INDIC	//INDICADOR DE DECRESCIMO=1 OU ACRESCIMO=2
    	lTem := .t.
    EndIf
 	TB2->( DBCLOSEAREA() )
 	
	If !lTem    //Nao achou calculo especifico do fornecedor para o produto, entao procura  sem fornecedor
	                                                       
		dBsELECTaREA("ZF4")
		//Monto uma Query para trazer o registro do cálculo
		cQuery := "SELECT 	*   "
		cQuery += "FROM " + RetSQLName("ZF4") + " ZF4 "
		cQuery += "	WHERE 	ZF4_PRODUT = '" + cCODPRO + "' AND "     
		cQuery += "  ZF4_CODFOR = '" + Space(Len(ZF4_CODFOR)) + "' AND "
		cQuery += "  ZF4_REGDE <= "+CVALTOCHAR(nPERCINFO)+"  AND "
		cQuery += "  ZF4_REGATE >= "+CVALTOCHAR(nPERCINFO)+"  AND "
		cQuery += "  ZF4_TPCALC = '" + cTIPO   + "' AND " 
		cQuery += "  ZF4_CLASSE = '"+cCLASSE+"' AND "
		cQuery += "  ZF4_BLOQ = '2' AND "
		cQuery += "  ZF4.D_E_L_E_T_ <> '*' " 
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB1",.F.,.T.)                       
		DbGoTop()
	
		//TESTO SE A QUERY RETORNOU NULA
		IF !EOF()
			nTOLERA := TB1->ZF4_TOLER
			nQUEBRA := TB1->ZF4_APLIC 
			cINDIC	:= TB1->ZF4_INDIC	//INDICADOR DE DECRESCIMO=1 OU ACRESCIMO=2
			lTem    := .t.
		EndIf
		TB1->( DbClosearea() )
		
	ENDIF	

	If !lTem
    	MSGBOX("Não foi possível realizar o cálculo.","Sem Calculo","INFO")
		
		DO CASE
			CASE cTIPO == "1"
				M->ZF5_TOLUMI := 0
				M->ZF5_QBUMI  := 0
				M->ZF5_LIQUMI := 0
				M->ZF5_INDUMI := ""
			CASE cTIPO == "2"
				M->ZF5_TOLDIL := 0
				M->ZF5_QBDIL  := 0
				M->ZF5_LIQDIL := 0
				M->ZF5_INDDIL := ""

			CASE cTIPO == "3"
				M->ZF5_TOLBOR := 0
				M->ZF5_QBBOR  := 0
				M->ZF5_LIQBOR := 0
				M->ZF5_INDBOR := ""

			CASE cTIPO == "4"
		 		M->ZF5_TOLVEG := 0
				M->ZF5_QBVEG  := 0
				M->ZF5_LIQOIL := 0
				M->ZF5_INDOIL := ""

		END CASE			
	
		DBSELECTAREA("SX7")
		RETURN(nPERCINFO)
	ENDIF
    

	**********************************
	********* FAZ O CALCULO 
	**********************************
	
	If cTIPO $ "1" //1=UMIDADE
	    
		If nPERCINFO > nTolera
		               
			nDif :=  ( nPercInfo - Int( nPercInfo ) )		               
		                    
		    If cINDIC == '1' //SE DESCONTA COLOCA OS DECIMAIS                              
		 	                
		 	    If ( AllTrim( cCodPro ) == "OUT000000"  .Or.  AllTrim( cCodPro ) == "OUH000000"  )  .And. cClasse $ "12"      
	 	         	nQuebra += nDif	
		 	    Else
			 		If nPercInfo > 6
				 		nQuebra += nDif	
					EndIf	 	                 
				EndIf	
		 	EndIf
		 	
   		    If nQuebra >= 1       
   		    
	   		    If cINDIC == '1' //SE DESCONTA faz pela BASE DE CALCULO CHEIA
					nQLIQdig := Round(( nBSCALC *(nQUEBRA/100)),0)   	
				ELSE //Se acrecenta , pega a base menos os descontos
					nQLIQdig := Round(( nQLiq *(nQUEBRA/100)),0)   	
				EndIF
			Else
				nQLIQdig := 0
			EndIF	
			//Inicio o calculo da quantidade liquida
			If cINDIC == '1' //DECRESCIMO
				nQLIQ -= nQLiqDig
			EndIf
		Else     
		
			nQLIQdig := 0
			cINDIC   := ' '
			nQUEBRA  := 0 

		EndIf				
	
	ElseIf cTIPO $ "4" //4=OLEO VEGETAL 	
	    
		If nPERCINFO > nTolera
		
			nQLIQdig := Round(( nBSCALC*(nQUEBRA/100)),0)   	
		
			//Inicio o calculo da quantidade liquida
			If cINDIC == '1' //DECRESCIMO
				nQLIQ -= nQLIQdig
			Else //SE FOR ARESCIMO
				nQLIQ += nQLIQdig
			EndIf
		Else     
		
			nQLIQdig := 0
			cINDIC   := ' '
			nQUEBRA  := 0 

		EndIf				
		
	ElseIf cTipo $ "23"		
		//Se for tipo 2 e 3 //2=Diluente ; 3=Borra
                
	    If nPERCINFO <= nTolera 
	
			nQLIQdig := 0
			cINDIC   := ' '
			nQUEBRA  := 0 
		            
		Else
		    
			nReg    := nPercInfo - nTolera
			nQuebra := ( nReg * nQUEBRA ) /100
			
			nQLIQdig :=  Round( ( nBSCALC*( nQUEBRA/100)) , 0 )  	
		
			//Inicio o calculo da quantidade liquida
			If cINDIC == '1' //DECRESCIMO
				nQLIQ -= nQLiqDig
			Else //SE FOR ARESCIMO
				nQLIQ += nQLiqDig
			EndIf   
			
		EndIf				
    
	EndIf
	
	DO CASE
		CASE cTIPO == "1"
			
			M->ZF5_TOLUMI := nTOLERA
			M->ZF5_QBUMI  := nQUEBRA
			M->ZF5_LIQUMI := nQLIQdig
			M->ZF5_INDUMI := CINDIC
				
		CASE cTIPO == "2"
			
			M->ZF5_TOLDIL := nTOLERA
			M->ZF5_QBDIL  := nQUEBRA
			M->ZF5_LIQDIL := nQLIQDIG
			M->ZF5_INDDIL := cINDIC
				
		CASE cTIPO == "3"
			M->ZF5_TOLBOR := nTOLERA
			M->ZF5_QBBOR  := nQUEBRA
			M->ZF5_LIQBOR := nQLIQDIG
			M->ZF5_INDBOR := cINDIC
		CASE cTIPO == "4"
			M->ZF5_TOLVEG := nTOLERA
			M->ZF5_QBVEG  := nQUEBRA
			M->ZF5_LIQOIL := nQLIQDIG
			M->ZF5_INDOIL := cINDIC
	END CASE			

ENDIF	
    
                 
nQLiq := Atu_QLiq(cTipo)

M->ZF5_QLIQUI := nQLIQ    
M->ZF5_QTOTAL := nQLIQ   

//If M->ZF5_INDUMI == "2"
//	M->ZF5_QTOTAL	+= M->ZF5_LIQUMI 
//EndIf



DBSELECTAREA("SX7")

RETURN(nPERCINFO)	
                          
                                   
//Calcula na hora o saldo
Static Function Atu_QLiq(_cTipo)
				 
	Local nRet := M->ZF5_BSCALC
                         
	//If _cTipo <> "2"  //DILUENTE		
		If M->ZF5_INDDIL == "1"
			nRet -= M->ZF5_LIQDIL
		ElseIf M->ZF5_INDDIL == "2"
			nRet += M->ZF5_LIQDIL
		EndIf       
	//EndIf
			
    //If _cTipo <> "3" //BORRA
		If M->ZF5_INDBOR == "1"
			nRet -= M->ZF5_LIQBOR
		ElseIf M->ZF5_INDDIL == "2"
			nRet += M->ZF5_LIQBOR
		EndIf       
	//EndIf	
	
	If GetMv("IP_CALCVEG") //Adicionado por fernando 
	
	//If _cTipo <> "4" //OLEO VEGETAL
		If M->ZF5_INDOIL == "1"
			nRet -= M->ZF5_LIQOIL
		ElseIf M->ZF5_INDDIL == "2"
			nRet += M->ZF5_LIQOIL
		EndIf       
	//EndIf	
	                      
	EndIf
	
	//If _cTipo <> "1" //Umidade
		If M->ZF5_INDUMI == "1" //.And. M->ZF5_QBUMI >= 1
			nRet -= M->ZF5_LIQUMI 
		EndIf
	//EndIf					
Return( nRet )