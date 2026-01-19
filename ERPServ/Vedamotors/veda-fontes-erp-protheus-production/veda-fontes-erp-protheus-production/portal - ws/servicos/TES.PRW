#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"  
#INCLUDE "TOPCONN.CH"

WSSERVICE  TES
	WSDATA BRWTES							AS ARRAY OF TESVIEW
	WSDATA PAGELEN      					AS INTEGER OPTIONAL
   	WSDATA PAGEFIRST   					AS INTEGER OPTIONAL
   	WSDATA DESCRILIKE  					AS STRING  OPTIONAL
   	WSDATA CODELIKE    						As STRING  OPTIONAL
   	WSDATA CODTES							AS STRING
	WSDATA F3SEL								AS STRING
	WSDATA WsNull  								AS STRING OPTIONAL
	WSMETHOD GETTES
ENDWSSERVICE    

WSSTRUCT TESVIEW
	WSDATA CODIGO			AS STRING 
	WSDATA NOME	  		AS STRING	
	WSDATA CF			  		AS STRING 
ENDWSSTRUCT  

WSMETHOD GETTES WSRECEIVE CODTES,CODELIKE,DESCRILIKE,PAGELEN,PAGEFIRST,F3SEL  WSSEND BRWTES WSSERVICE TES 

    	Local nX       := 0
		Local nY       := 0
		DEFAULT ::PAGELEN  		:= 0
		DEFAULT ::PAGEFIRST		:= 0
		
		::BRWTES:=setF3Sel(::F3SEL)          
        nX:=Len(::BRWTES)
        cQuery	:= "SELECT F4_CODIGO, F4_TEXTO2, F4_CF "
		cQuery	+= "FROM "+RetSqlName("SF4")+" F4 "
		cQuery	+= "WHERE "
		if !Empty(::CODELIKE)
			cQuery  += "F4_CODIGO LIKE '%"+::CODELIKE+"%' AND "
		EndIf		
		If !Empty(::DESCRILIKE)
			cQuery  += "F4_TEXTO2 LIKE '%"+::DESCRILIKE+"%' AND "
		EndIf		  
		if !Empty(::CODTES) 
			cQuery  += "F4_CODIGO = '"+::CODTES+"' AND "
		EndIf	 
		if !Empty(::F3SEL)           
			cQuery  += "F4_CODIGO <> '"+::F3SEL+"' AND "
		EndIf	
		cQuery	+= "F4_FILIAL  = '"+XFILIAL("SF4")+"' AND  "
		cQuery	+= "F4_CODIGO  >=  '500' AND F4_PORTAL = '1' "
		cQuery	+= "ORDER BY F4_CODIGO " 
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
				Aadd(::BRWTES,WsClassNew("TESVIEW"))
				nX++
				::BRWTES[nX]:CODIGO:=QRY->F4_CODIGO 
	        	::BRWTES[nX]:NOME:=QRY->F4_TEXTO2	 
	        	::BRWTES[nX]:CF:=QRY->F4_CF	            	
	        	If nX >= ::PAGELEN .And. ::PAGELEN <> 0
					Exit
				EndIf
	        EndIf	
        	QRY->(dbSkip())
        EndDo
	
Return (.T.)  

Static Function setF3Sel(cSel)
 
	BRWTES:={}   
	If Empty(cSel)
		Return BRWTES 
	EndIf
	cQuery	:= "SELECT F4_CODIGO, F4_TEXTO2, F4_CF "
	cQuery	+= "FROM "+RetSqlName("SF4")+" F4 "
	cQuery	+= "WHERE "
	cQuery  += "F4_CODIGO = '"+cSel+"' AND "
	cQuery	+= "F4_FILIAL  = '"+XFILIAL("SF4")+"'  AND "   
	cQuery  += "F4.D_E_L_E_T_  <> '*' "      
	cQuery	:= ChangeQuery(cQuery)      
	If !Empty(Select("QRY"))
 		dbSelectArea("QRY")
   		dbCloseArea()
     EndIf
     TCQuery cQuery NEW ALIAS "QRY"   
     dbSelectArea("QRY")
     dbGotop()  
     If QRY->(!EOF())           
	    Aadd(BRWTES,WsClassNew("TESVIEW"))
		BRWTES[1]:CODIGO:=QRY->F4_CODIGO 
  		BRWTES[1]:NOME:=QRY->F4_TEXTO2	 
        BRWTES[1]:CF:=QRY->F4_CF	 
     EndIf

Return BRWTES