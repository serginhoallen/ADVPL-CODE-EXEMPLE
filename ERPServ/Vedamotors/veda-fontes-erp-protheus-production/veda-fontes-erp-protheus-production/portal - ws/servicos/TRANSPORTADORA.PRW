#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"  
#INCLUDE "TOPCONN.CH"

WSSERVICE  TRANSPORTADORA
	WSDATA BRWTRANSPORTADORA	AS ARRAY OF TRANSPORTADORAVIEW
	WSDATA PAGELEN      					AS INTEGER OPTIONAL
   	WSDATA PAGEFIRST   					AS INTEGER OPTIONAL
   	WSDATA DESCRILIKE  					AS STRING  OPTIONAL
   	WSDATA CODELIKE    						As STRING  OPTIONAL
   	WSDATA CODTRANSPORTADORA	AS STRING
	WSDATA F3SEL								AS STRING
	WSDATA WsNull  								AS STRING OPTIONAL
	WSMETHOD GETTRANSPORTADORA   
ENDWSSERVICE    

WSSTRUCT TRANSPORTADORAVIEW
	WSDATA CODIGO			AS STRING 
	WSDATA NOME	  		AS STRING	 
ENDWSSTRUCT  

WSMETHOD GETTRANSPORTADORA WSRECEIVE CODTRANSPORTADORA,CODELIKE,DESCRILIKE,PAGELEN,PAGEFIRST,F3SEL  WSSEND BRWTRANSPORTADORA WSSERVICE TRANSPORTADORA 

    	Local nX       := 0
		Local nY       := 0
		DEFAULT ::PAGELEN  		:= 0
		DEFAULT ::PAGEFIRST		:= 0
		
		::BRWTRANSPORTADORA:=setF3Sel(::F3SEL)          
        nX:=Len(::BRWTRANSPORTADORA)
        cQuery	:= "SELECT A4_COD, A4_NOME "
		cQuery	+= "FROM "+RetSqlName("SA4")+" A4 "
		cQuery	+= "WHERE "
		if !Empty(::CODELIKE)
			cQuery  += "A4_COD LIKE '%"+::CODELIKE+"%' AND "
		EndIf		
		If !Empty(::DESCRILIKE)
			cQuery  += "A4_NOME LIKE '%"+::DESCRILIKE+"%' AND "
		EndIf		  
		if !Empty(::CODTRANSPORTADORA) 
			cQuery  += "A4_COD = '"+::CODTRANSPORTADORA+"' AND "
		EndIf	    
		if !Empty(::F3SEL)           
			cQuery  += "A4_COD <> '"+::F3SEL+"' AND "
		EndIf	
		cQuery	+= "A4_FILIAL  = '"+XFILIAL("SA4")+"'  "
		cQuery	+= "ORDER BY A4_COD " 
		cQuery	:= ChangeQuery(cQuery)   
		If !Empty(Select("QRY"))
           dbSelectArea("QRY")
           dbCloseArea()
        EndIf
        TCQuery cQuery NEW ALIAS "QRY"  
        dbSelectArea("QRY")
        dbGotop()         
        While QRY->(!EOF())
        	nY++			
			If ::PAGEFIRST==0 .Or. nY >= ::PAGEFIRST
				Aadd(::BRWTRANSPORTADORA,WsClassNew("TRANSPORTADORAVIEW"))
				nX++
				::BRWTRANSPORTADORA[nX]:CODIGO:=QRY->A4_COD 
	        	::BRWTRANSPORTADORA[nX]:NOME:=QRY->A4_NOME	            	
	        	If nX >= ::PAGELEN .And. ::PAGELEN <> 0
					Exit
				EndIf
	        EndIf	
        	QRY->(dbSkip())
        EndDo
	
Return (.T.)      

Static Function setF3Sel(cSel)
 
	BRWTRANSPORTADORA:={}   
	If Empty(cSel)
		Return BRWTRANSPORTADORA 
	EndIf
	cQuery	:= "SELECT A4_COD, A4_NOME "
	cQuery	+= "FROM "+RetSqlName("SA4")+" A4 "
	cQuery	+= "WHERE "
	cQuery  += "A4_COD = '"+cSel+"' AND "
	cQuery	+= "A4_FILIAL  = '"+XFILIAL("SA4")+"'  AND "   
	cQuery  += "A4.D_E_L_E_T_  <> '*' "      
	cQuery	:= ChangeQuery(cQuery)      
	If !Empty(Select("QRY"))
 		dbSelectArea("QRY")
   		dbCloseArea()
     EndIf
     TCQuery cQuery NEW ALIAS "QRY"   
     dbSelectArea("QRY")
     dbGotop()  
     If QRY->(!EOF())           
	    Aadd(BRWTRANSPORTADORA,WsClassNew("TRANSPORTADORAVIEW"))
		BRWTRANSPORTADORA[1]:CODIGO:=QRY->A4_COD 
	    BRWTRANSPORTADORA[1]:NOME:=QRY->A4_NOME
     EndIf

Return BRWTRANSPORTADORA