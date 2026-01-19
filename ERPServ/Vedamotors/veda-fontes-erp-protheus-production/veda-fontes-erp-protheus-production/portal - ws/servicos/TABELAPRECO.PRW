#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"  
#INCLUDE "TOPCONN.CH"

WSSERVICE  TABELAPRECO
	WSDATA BRWTABELAPRECO	AS ARRAY OF TABELAPRECOVIEW
	WSDATA PAGELEN      					AS INTEGER OPTIONAL
   	WSDATA PAGEFIRST   					AS INTEGER OPTIONAL
   	WSDATA DESCRILIKE  					AS STRING  OPTIONAL
   	WSDATA CODELIKE    						As STRING  OPTIONAL
   	WSDATA CODTABELAPRECO	AS STRING
	WSDATA F3SEL								AS STRING
	WSDATA WsNull  								AS STRING OPTIONAL
	WSMETHOD GETTABELAPRECO   
ENDWSSERVICE    

WSSTRUCT TABELAPRECOVIEW
	WSDATA CODIGO			AS STRING 
	WSDATA NOME	  		AS STRING	 
ENDWSSTRUCT  

WSMETHOD GETTABELAPRECO WSRECEIVE CODTABELAPRECO,CODELIKE,DESCRILIKE,PAGELEN,PAGEFIRST,F3SEL  WSSEND BRWTABELAPRECO WSSERVICE TABELAPRECO 

    	Local nX       := 0
		Local nY       := 0
		DEFAULT ::PAGELEN  		:= 0
		DEFAULT ::PAGEFIRST		:= 0
		
		::BRWTABELAPRECO:=setF3Sel(::F3SEL)          
        nX:=Len(::BRWTABELAPRECO)
        cQuery	:= "SELECT DA0_CODTAB, DA0_DESCRI "
		cQuery	+= "FROM "+RetSqlName("DA0")+" DA0 "
		cQuery	+= "WHERE "
		if !Empty(::CODELIKE)
			cQuery  += "DA0_CODTAB LIKE '%"+::CODELIKE+"%' AND "
		EndIf		
		If !Empty(::DESCRILIKE)
			cQuery  += "DA0_DESCRI LIKE '%"+::DESCRILIKE+"%' AND "
		EndIf		  
		if !Empty(::CODTABELAPRECO) 
			cQuery  += "DA0_CODTAB = '"+::CODTABELAPRECO+"' AND "
		EndIf	    
		if !Empty(::F3SEL)           
			cQuery  += "DA0_CODTAB <> '"+::F3SEL+"' AND "
		EndIf	
		cQuery	+= "DA0_FILIAL  = '"+XFILIAL("DA0")+"'  AND DA0_PORTAL = '1' "
		cQuery	+= "ORDER BY DA0_CODTAB " 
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
				Aadd(::BRWTABELAPRECO,WsClassNew("TABELAPRECOVIEW"))
				nX++
				::BRWTABELAPRECO[nX]:CODIGO:=QRY->DA0_CODTAB 
	        	::BRWTABELAPRECO[nX]:NOME:=QRY->DA0_DESCRI	            	
	        	If nX >= ::PAGELEN .And. ::PAGELEN <> 0
					Exit
				EndIf
	        EndIf	
        	QRY->(dbSkip())
        EndDo
	
Return (.T.)      

Static Function setF3Sel(cSel)
 
	BRWTABELAPRECO:={}   
	If Empty(cSel)
		Return BRWTABELAPRECO 
	EndIf
	cQuery	:= "SELECT DA0_CODTAB, DA0_DESCRI "
	cQuery	+= "FROM "+RetSqlName("DA0")+" DA0 "
	cQuery	+= "WHERE "
	cQuery  += "DA0_CODTAB = '"+cSel+"' AND "
	cQuery	+= "DA0_FILIAL  = '"+XFILIAL("DA0")+"'  AND "   
	cQuery  += "DA0.D_E_L_E_T_  <> '*' "      
	cQuery	:= ChangeQuery(cQuery)      
	If !Empty(Select("QRY"))
 		dbSelectArea("QRY")
   		dbCloseArea()
     EndIf
     TCQuery cQuery NEW ALIAS "QRY"   
     dbSelectArea("QRY")
     dbGotop()  
     If QRY->(!EOF())           
	    Aadd(BRWTABELAPRECO,WsClassNew("TABELAPRECOVIEW"))
		BRWTABELAPRECO[1]:CODIGO:=QRY->DA0_CODTAB 
	    BRWTABELAPRECO[1]:NOME:=QRY->DA0_DESCRI
     EndIf

Return BRWTABELAPRECO