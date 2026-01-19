#INCLUDE "PROTHEUS.CH"       
#include "FWMVCDEF.CH"

User Function FINA460A()
Local aParam := PARAMIXB
Local xRet := .T.
Local oObj := ''
Local cIdPonto := ''
Local cIdModel := ''
Local nLinha := 0
Local nQtdLinhas:= 0
Local cMsg := ''
Local cClasse := ""

If aParam <> NIL
    oObj := aParam[1]
    cIdPonto := aParam[2]
    cIdModel := aParam[3]

    If cIdPonto == 'MODELPOS' // Bloco substitui o ponto de entrada F460TOK e FA460CON
        cMsg := 'Chamada na validação total do formulário (MODELPOS).' + CRLF
        cMsg += 'ID ' + cIdModel + CRLF
        	
       
        If cClasse == 'FWFORMGRID' // Bloco substitui o ponto de entrada FA460LOK, validação do Grid, utilizar o ID de Model 'TITGERFO2'
            nQtdLinhas := oObj:Length()
             nLinha := oObj:GetLine()

            cMsg += 'É um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + CRLF
            cMsg += 'Posicionado na linha ' + Alltrim( Str( nLinha ) ) + CRLF

        EndIf
        /*
        If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
            Help( ,, 'Help',, 'O MODELPOS retornou .F.', 1, 0 )
        EndIf   */
    ElseIf cIdPonto == 'MODELCANCEL' // Bloco substitui os pontos de entrada F460CAN, F460CON e F460SAID no cancelamento da tela de geração de liquidação.
        cMsg := 'Chamada no Botão Cancelar (MODELCANCEL).' + CRLF + 'Deseja Realmente Sair ?'
        /*If !( xRet := ApMsgYesNo( cMsg ) )
            Help( ,, 'Help',, 'O MODELCANCEL retornou .F.', 1, 0 )
        EndIf */
    ElseIf cIdPonto == 'FORMLINEPRE' // Bloco substitui o ponto de entrada A460VALLIN.
        If cIdModel == 'TITSELFO1'
        	oField:= oObj:GetModel("MASTERFO0")
        	If Empty(oField:GetValue("MASTERFO0","FO0_VENCRE")) .AND. !Empty(oField:GetValue("MASTERFO0","FO0_COND")) .AND. !Empty(oField:GetValue("MASTERFO0","FO0_TIPO")) 
		       MsgInfo("Por favor, preencha a data de renegociacao")
		       xRet:=.F.
	        EndIf
        EndIf
        If cIdModel == 'TITGERFO2'
            nQtdLinhas := oObj:Length()
            nLinha := oObj:GetLine()
            If aParam[5] == 'DELETE' // Deleção de Linha do Grid
                cMsg := 'Chamada na pre validação da linha do formulário (FORMLINEPRE).' + CRLF
                cMsg += 'Onde esta se tentando deletar uma linha' + CRLF
                cMsg += 'É um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + CRLF
                cMsg += 'Posicionado na linha ' + Alltrim( Str( nLinha ) ) + CRLF
                cMsg += 'ID ' + cIdModel + CRLF
                /*
                If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
                    Help( ,, 'Help',, 'O FORMLINEPRE retornou .F.', 1, 0 )
                EndIf*/
            EndIf
        EndIf 
    ElseIf cIdPonto == 'FORMPRE' // Bloco substitui o ponto de entrada A460VALLIN.
        If cIdModel == 'TITSELFO1'
        	nQtdLinhas := oObj:Length()
            nLinha := oObj:GetLine()
        EndIf
        If cIdModel == 'TITGERFO2'
        	oField:= oObj:GetModel("MASTERFO0")
        	If Empty(oField:GetValue("MASTERFO0","FO0_VENCRE")) .AND. !Empty(oField:GetValue("MASTERFO0","FO0_COND")) .AND. !Empty(oField:GetValue("MASTERFO0","FO0_TIPO")) 
		       MsgInfo("Por favor, preencha a data de renegociacao")
		       xRet:=.F.
	        EndIf
	        
            nQtdLinhas := oObj:Length()
            nLinha := oObj:GetLine()
            nCalc  := 0
            nCalcJur  := 0
            nValJur:= 0
            nValMult:= 0
            nValImp:= 0
            oField := oObj:GetModel("TITSELFO1")
            lOK	   := .F.
            lOK2	   := .F.
            lOK3	   := .F.
            lOK4	   := .F.
            lOK5	   := .F.
            lOK6	   := .F.
            oField2:= oObj:GetModel("MASTERFO0")
            oField3:= oObj:GetModel("TITGERFO2")
            
	        If !Empty(oObj:GetValue('FO2_NUM'))
	        	If (Empty(oField2:GetValue("MASTERFO0","FO0_CALAUT")) .OR. oField2:GetValue("MASTERFO0","FO0_CALAUT")=="1") .AND. oField2:GetValue("MASTERFO0","FO0_VENCRE")>oField:GetValue("TITSELFO1","FO1_VENCTO") 
		        	oObj:GoLine(nQtdLinhas)        
		        	If oField2:GetValue("MASTERFO0","FO0_VENCRE")<oField:GetValue("TITSELFO1","FO1_VENCTO")
		        		MsgInfo("Data de renegociação inferior a data do vencimento do titulo")
			       		xRet:=.F.	
		        	EndIf
		        	//BUSCO OS IMPOSTOS
		        	dbselectarea("SE1")
			        dbsetorder(1)
			        If dbseek(xFilial("SE1")+oField:GetValue("TITSELFO1","FO1_PREFIX")+oField:GetValue("TITSELFO1","FO1_NUM")+oField:GetValue("TITSELFO1","FO1_PARCEL")+oField:GetValue("TITSELFO1","FO1_TIPO"))
		           		nValImp:= SE1->E1_CSLL+SE1->E1_COFINS+SE1->E1_PIS+SE1->E1_IRRF	
		           	EndIf
		           	//FIM IMPOSTOS
		           	nCalc:=round((oField:GetValue("TITSELFO1","FO1_SALDO"))*0.02,2)
		           	nCalcJur:=(GETMV("MV_TXPER")*(oField:GetValue("TITSELFO1","FO1_SALDO"))*(oField2:GetValue("MASTERFO0","FO0_VENCRE")-oField:GetValue("TITSELFO1","FO1_VENCTO")))//*(E1_VENCREN-E1_VENCTO)
		           	If oField:GetValue("TITSELFO1","FO1_MARK")
		           		If oField:GetValue("TITSELFO1","FO1_MARK") .AND. oField:GetValue("TITSELFO1","FO1_ZENMUL")==0 .OR. oField:GetValue("TITSELFO1","FO1_ZENJUR")==0 
			           		lOK := oField:LoadValue("TITSELFO1","FO1_ZENMUL",nCalc)
			           		lOK := oField2:LoadValue("MASTERFO0","FO0_VLMULT",oField2:GetValue("MASTERFO0","FO0_VLMULT")+oField:GetValue("TITSELFO1","FO1_ZENMUL"))//oField2:GetValue("MASTERFO0","FO0_VENCRE")
			           		lOK2 := oField:LoadValue("TITSELFO1","FO1_ZENJUR",nCalcJur)
			           		lOK2 := oField2:LoadValue("MASTERFO0","FO0_VLJUR",oField2:GetValue("MASTERFO0","FO0_VLJUR")+oField:GetValue("TITSELFO1","FO1_ZENJUR"))
		           		Else
		           			If oObj:GetValue('FO2_VLMULT')==0
		           				lOK := oField:LoadValue("TITSELFO1","FO1_ZENMUL",nCalc)
			           			lOK := oObj:LoadValue('FO2_VLMULT',oField2:GetValue("MASTERFO0","FO0_VLMULT")+oField:GetValue("TITSELFO1","FO1_ZENMUL"))
		           			EndIf
		           			If oObj:GetValue('FO2_VLJURO')==0
			           			lOK2 := oField:LoadValue("TITSELFO1","FO1_ZENJUR",nCalcJur)
				           		lOK2 := oObj:LoadValue('FO2_VLJURO',oField2:GetValue("MASTERFO0","FO0_VLJUR")+oField:GetValue("TITSELFO1","FO1_ZENJUR"))	
		           			EndIf	
		           		EndIf
		           	Else
		           		lOK := oField:LoadValue("TITSELFO1","FO1_ZENMUL",oField:GetValue("TITSELFO1","FO1_ZENMUL")-nCalc)
		           		lOK := oObj:LoadValue('FO2_VLMULT',oObj:GetValue('FO2_VLMULT')-oField:GetValue("TITSELFO1","FO1_ZENMUL"))
		           		lOK2 := oField:LoadValue("TITSELFO1","FO1_ZENJUR",oField:GetValue("TITSELFO1","FO1_ZENJUR")-nCalcJur)
		           		lOK2 := oObj:LoadValue('FO2_VLJURO',oObj:GetValue('FO2_VLJURO')-oField:GetValue("TITSELFO1","FO1_ZENJUR"))		
		           	EndIf 
		           	
		        	//lOK2 := oObj:LoadValue('FO2_VLJUR',2/*nCalcJur*/)
		        	/*If Empty(oField2:GetValue("MASTERFO0","FO0_VENCRE"))
		        		MsgInfo("Por favor, preencha a data de renegociacao")
		        	Else  */
		        	
		        	lOK2:= oObj:LoadValue('FO2_VLJURO',oField2:GetValue("MASTERFO0","FO0_VLJUR"))
		        	lOK := oObj:LoadValue('FO2_VLMULT',oField2:GetValue("MASTERFO0","FO0_VLMULT"))
		        	//lOK2 := oObj:LoadValue('FO2_VLJURO',((oObj:GetValue('FO2_VLJURO'))+nCalcJur))
		        	lOK2 := oObj:LoadValue('FO2_VLJUR',oObj:GetValue('FO2_VLJURO'))
		        	lOK3 := oObj:LoadValue('FO2_VENCTO',oField2:GetValue("MASTERFO0","FO0_VENCRE"))
		        	nValJur := oField2:GetValue("MASTERFO0","FO0_VLJUR")//oObj:GetValue('FO2_VLJURO')
		        	nValMult := oField2:GetValue("MASTERFO0","FO0_VLMULT")//oObj:GetValue('FO2_VLMULT')                                        
		        	lOK4 := oObj:LoadValue('FO2_VLPARC',(oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJUR')+oObj:GetValue('FO2_VLMULT'))-nValImp)
		        	lOK5 := oObj:LoadValue('FO2_TOTAL',(oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJUR')+oObj:GetValue('FO2_VLMULT'))-nValImp)
		        	If nQtdLinhas>1
		        		For i:=1 to nQtdLinhas
		        			oObj:GoLine(i)
		        			lOK := oObj:LoadValue('FO2_VLMULT',nValMult/nQtdLinhas)//(oObj:GetValue('FO2_VLMULT')*nQtdLinhas)+
		        			lOK2:= oObj:LoadValue('FO2_VLJURO',nValJur/nQtdLinhas)//(oObj:GetValue('FO2_VLMULT')*nQtdLinhas)+ 
		        			lOK2:= oObj:LoadValue('FO2_VLJUR',oObj:GetValue('FO2_VLJURO'))
		        			lOK3 := oObj:LoadValue('FO2_VENCTO',DataValida(oField2:GetValue("MASTERFO0","FO0_VENCRE")+(30*(i-1))))
		        			If nValImp>0
			        			lOK4 := oObj:LoadValue('FO2_VLPARC',(oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJUR')+oObj:GetValue('FO2_VLMULT'))-(nValImp/nQtdLinhas))
			        			lOK5 := oObj:LoadValue('FO2_TOTAL',(oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJUR')+oObj:GetValue('FO2_VLMULT'))-(nValImp/nQtdLinhas))
		        			else
			        			lOK4 := oObj:LoadValue('FO2_VLPARC',oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJUR')+oObj:GetValue('FO2_VLMULT'))
			        			lOK5 := oObj:LoadValue('FO2_TOTAL',oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJUR')+oObj:GetValue('FO2_VLMULT'))
		        			EndIf
		        		Next  
		        	EndIf
					U_GATFIN460(nValJur,nValMult)

		        Else
		        	/*oObj:GoLine(nQtdLinhas)
		        	*/dbselectarea("SE1")
				    dbsetorder(1)
				    If dbseek(xFilial("SE1")+oField:GetValue("TITSELFO1","FO1_PREFIX")+oField:GetValue("TITSELFO1","FO1_NUM")+oField:GetValue("TITSELFO1","FO1_PARCEL")+oField:GetValue("TITSELFO1","FO1_TIPO"))
			        	nValImp:= SE1->E1_CSLL+SE1->E1_COFINS+SE1->E1_PIS+SE1->E1_IRRF	
			        EndIf
			        /*
		        	If nQtdLinhas>1
		        		For i:=1 to nQtdLinhas
		        			oObj:GoLine(i)
		        			//lOK3 := oObj:LoadValue('FO2_VENCTO',DataValida(oField2:GetValue("MASTERFO0","FO0_VENCRE")+(30*(i-1))))
		        			lOK2 := oObj:LoadValue('FO2_VLJURO',oObj:GetValue('FO2_VLJUR'))
		        			lOK2 := oObj:LoadValue('FO2_VLJUR',oObj:GetValue('FO2_VLJURO'))
		        			If nValImp>0
			        			lOK4 := oObj:LoadValue('FO2_VLPARC',(oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJUR')+oObj:GetValue('FO2_VLMULT'))-(nValImp/nQtdLinhas))
			        			lOK5 := oObj:LoadValue('FO2_TOTAL',(oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJUR')+oObj:GetValue('FO2_VLMULT'))-(nValImp/nQtdLinhas))
		        			else
			        			lOK4 := oObj:LoadValue('FO2_VLPARC',oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJUR')+oObj:GetValue('FO2_VLMULT'))
			        			lOK5 := oObj:LoadValue('FO2_TOTAL',oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJUR')+oObj:GetValue('FO2_VLMULT'))
		        			EndIf
		        		Next  
		        	Else */
		        		//lOK2 := oObj:LoadValue('FO2_VLJURO',oObj:GetValue('FO2_VLJUR'))
		        		//lOK2 := oObj:LoadValue('FO2_VLJUR',oObj:GetValue('FO2_VLJURO'))              
		        		lOK3 := oObj:LoadValue('FO2_VENCTO',oField2:GetValue("MASTERFO0","FO0_VENCRE"))
		        		
			        	If oField2:GetValue("MASTERFO0","FO0_VENCRE")==oField:GetValue("TITSELFO1","FO1_VENCTO")
				        	lOK := oField2:LoadValue("MASTERFO0","FO0_VLMULT",0)
			        		lOK2:= oField2:LoadValue("MASTERFO0","FO0_VLJUR",0)
			        		lOK := oField:LoadValue("TITSELFO1","FO1_ZENMUL",0)
			        		lOK := oField:LoadValue("TITSELFO1","FO1_ZENJUR",0)
		        		EndIf                                     
		        		lOK := oField:LoadValue("TITSELFO1","FO1_ZENMUL",0)
			        	lOK := oField:LoadValue("TITSELFO1","FO1_ZENJUR",0)
		        		nValJur := oField2:GetValue("MASTERFO0","FO0_VLJUR")//oObj:GetValue('FO2_VLJURO')
		        		nValMult := oField2:GetValue("MASTERFO0","FO0_VLMULT")//oObj:GetValue('FO2_VLMULT') 
			        	lOK2:= oObj:LoadValue('FO2_VLJURO',nValJur)
			        	lOK2:= oObj:LoadValue('FO2_VLJUR',oObj:GetValue('FO2_VLJURO')) 
			        	lOK2:= oObj:LoadValue('FO2_VLMULT',nValMult)
			        	lOK4 := oObj:LoadValue('FO2_VLPARC',(oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLMULT')+oObj:GetValue('FO2_VLJUR'))-(nValImp/nQtdLinhas))
		        		lOK5 := oObj:LoadValue('FO2_TOTAL',(oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLMULT')+oObj:GetValue('FO2_VLJUR'))-(nValImp/nQtdLinhas)) 
			        	If nQtdLinhas>1
			        		For i:=1 to nQtdLinhas
			        			oObj:GoLine(i)
			        			//lOK := oObj:LoadValue('FO2_VLMULT',oField2:GetValue("MASTERFO0","FO0_VLMULT"))//(oObj:GetValue('FO2_VLMULT')*nQtdLinhas)+
			        			If oField2:GetValue("MASTERFO0","FO0_VENCRE")==oField:GetValue("TITSELFO1","FO1_VENCTO")
				        			lOK2:= oObj:LoadValue('FO2_VLJURO',oField2:GetValue("MASTERFO0","FO0_VLJUR"))//(oObj:GetValue('FO2_VLMULT')*nQtdLinhas)+
				        			lOK2:= oObj:LoadValue('FO2_VLJUR',oObj:GetValue('FO2_VLJURO')) 
				        			//lOK2:= oObj:LoadValue('FO2_VLJUR',oObj:GetValue('FO2_VLJURO'))
				        		Else
				        			lOK := oObj:LoadValue('FO2_VLMULT',nValMult/nQtdLinhas)//(oObj:GetValue('FO2_VLMULT')*nQtdLinhas)+
		        					lOK2:= oObj:LoadValue('FO2_VLJURO',nValJur/nQtdLinhas)//(oObj:GetValue('FO2_VLMULT')*nQtdLinhas)+ 
				        			lOK2:= oObj:LoadValue('FO2_VLJUR',oObj:GetValue('FO2_VLJURO'))
				        		EndIf
				        			
				        		lOK3 := oObj:LoadValue('FO2_VENCTO',DataValida(oField2:GetValue("MASTERFO0","FO0_VENCRE")+(30*(i-1))))
				        			
			        			If nValImp>0
				        			lOK4 := oObj:LoadValue('FO2_VLPARC',(oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJURO')+oObj:GetValue('FO2_VLMULT'))-(nValImp/nQtdLinhas))
				        			lOK5 := oObj:LoadValue('FO2_TOTAL',(oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJURO')+oObj:GetValue('FO2_VLMULT'))-(nValImp/nQtdLinhas))
			        			else
				        			lOK4 := oObj:LoadValue('FO2_VLPARC',oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJURO')+oObj:GetValue('FO2_VLMULT'))
				        			lOK5 := oObj:LoadValue('FO2_TOTAL',oObj:GetValue('FO2_VALOR')+oObj:GetValue('FO2_VLJURO')+oObj:GetValue('FO2_VLMULT'))
			        			EndIf
			        		Next  
		        		EndIf  
		        		
		        	//EndIf				
	        	EndIf 	        		        	      
	        EndIf
	        
            If aParam[5] == 'DELETE' // Deleção de Linha do Grid
                cMsg := 'Chamada na pre validação da linha do formulário (FORMLINEPRE).' + CRLF
                cMsg += 'Onde esta se tentando deletar uma linha' + CRLF
                cMsg += 'É um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + CRLF
                cMsg += 'Posicionado na linha ' + Alltrim( Str( nLinha ) ) + CRLF
                cMsg += 'ID ' + cIdModel + CRLF
                /*
                If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
                    Help( ,, 'Help',, 'O FORMLINEPRE retornou .F.', 1, 0 )
                EndIf*/
            EndIf
        EndIf    
    ElseIf cIdPonto == 'FORMLINEPOS' // Substitui o ponto de entrada FA460LOK
    	lOK	   := .F.
        lOK2   := .F.
        nMulta   := 0
        nJuros   := 0
        nTotal   := 0
        If cIdModel == 'TITSELFO1'
        	//If oObj:GetValue("FO1_MARK")
        	   
        		/*	lOK2:=oObj:LoadValue('FO1_VLMUL',0)
        		If dbseek(xFilial("FO1")+oObj:GetValue("FO1_PROCES")+oObj:GetValue("FO1_VERSAO")+oObj:GetValue("FO1_IDDOC"))
	        		RecLock("FO1",.F.)
		        		FO1->FO1_VLJUR:=0
		        		FO1->FO1_VLMUL:=0
	        		MsUnlock()
        		EndIf*/
        		/*dbselectarea("SE1")
		        dbsetorder(1)
		        If dbseek(xFilial("SE1")+oObj:GetValue("FO1_PREFIX")+oObj:GetValue("FO1_NUM")+oObj:GetValue("FO1_PARCEL")+oObj:GetValue("FO1_TIPO")) 	
	        		nMulta   := SE1->E1_MULTA
	        		nJuros   := SE1->E1_JUROS
	        		nTotal	 := nMulta+nJuros
	        		RecLock("SE1",.F.)
	        			SE1->E1_MULTA:=0
	        			SE1->E1_JUROS:=0
	        			If SE1->E1_SALDO>0 
	        				SE1->E1_SALDO:=SE1->E1_SALDO-nTotal
	        			EndIf		
	        		MsUnlock()
	        	EndIf*/
        	//EndIf
        EndIf
        If cIdModel == 'TITGERFO2'
            nQtdLinhas := oObj:Length()
            nLinha := oObj:GetLine()
            oField := oObj:GetModel("TITSELFO1")
            oField2:= oObj:GetModel("MASTERFO0")
	        dbselectarea("SE1")
	        dbsetorder(1)
	        If dbseek(xFilial("SE1")+oField:GetValue("TITGERFO2","FO2_PREFIX")+oField:GetValue("TITGERFO2","FO2_NUM")+oField:GetValue("TITGERFO2","FO2_PARCEL")+oField:GetValue("TITGERFO2","FO2_TIPO")) 
	        	RecLock("SE1",.F.)	
					SE1->E1_ZENMULT := oField:GetValue("TITGERFO2","FO2_VLMULT") 
					SE1->E1_ZENJUR	:= round(oField:GetValue("TITGERFO2","FO2_VLJUR"),2) 
					//SE1->E1_ACRESC  := oField:GetValue("TITGERFO2","FO2_VLMULT")+round(oField:GetValue("TITGERFO2","FO2_VLJUR"),2)//FERNANDA
					//SE1->E1_SALDO  := oField:GetValue("TITGERFO2","FO2_VALOR"),2)
					SE1->E1_SALDO  := oField:GetValue("TITGERFO2","FO2_VALOR")+oField:GetValue("TITGERFO2","FO2_VLMULT")+round(oField:GetValue("TITGERFO2","FO2_VLJUR"),2)
					//SE1->E1_VALOR  := oField:GetValue("TITGERFO2","FO2_VALOR"),2)
					SE1->E1_VALOR  := oField:GetValue("TITGERFO2","FO2_VALOR")+oField:GetValue("TITGERFO2","FO2_VLMULT")+round(oField:GetValue("TITGERFO2","FO2_VLJUR"),2)
					//SE1->E1_VLCRUZ := oField:GetValue("TITGERFO2","FO2_VALOR"),2)
					SE1->E1_VLCRUZ := oField:GetValue("TITGERFO2","FO2_VALOR")+oField:GetValue("TITGERFO2","FO2_VLMULT")+round(oField:GetValue("TITGERFO2","FO2_VLJUR"),2)   
				MsUnlock()
			EndIf
            cMsg := 'Chamada na validação da linha do formulário (FORMLINEPOS).' + CRLF
            cMsg += 'ID ' + cIdModel + CRLF
            cMsg += 'É um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + CRLF
            cMsg += 'Posicionado na linha ' + Alltrim( Str( nLinha ) ) + CRLF
              /*
            If !( xRet := ApMsgYesNo( cMsg + 'Continua ?' ) )
                Help( ,, 'Help',, 'O FORMLINEPOS retornou .F.', 1, 0 )
            EndIf*/
        EndIf 
    ElseIf cIdPonto == 'MODELCOMMITNTTS' // Bloco substitui o ponto de entrada F460GRV.
        //ApMsgInfo('Chamada apos a gravação total do modelo e fora da transação (MODELCOMMITNTTS).' + CRLF + 'ID ' + cIdModel)
    ElseIf cIdPonto == 'BUTTONBAR' // Bloco substitui o ponto de entrada F460BOT.
        /*ApMsgInfo('Adicionando Botao na Barra de Botoes (BUTTONBAR).' + CRLF + 'ID ' + cIdModel )
        xRet := { {'Salvar', 'SALVAR', { || Alert( 'Salvou' ) }, 'Este botao Salva' } }       */
    EndIf
EndIf

Return xRet
