#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"  
#INCLUDE "TOPCONN.CH"

WSSERVICE  CONDPAG
	WSDATA BRWCONDPAG					AS ARRAY OF CONDPAGVIEW
	WSDATA PAGELEN      					AS INTEGER OPTIONAL
   	WSDATA PAGEFIRST   					AS INTEGER OPTIONAL
   	WSDATA DESCRILIKE  					AS STRING  OPTIONAL
   	WSDATA CODELIKE    						As STRING  OPTIONAL
   	WSDATA CODCONDPAG					AS STRING
	WSDATA F3SEL								AS STRING
	WSDATA WsNull  								AS STRING OPTIONAL
	WSMETHOD GETCONDPAG
ENDWSSERVICE    

WSSTRUCT CONDPAGVIEW
	WSDATA CODIGO			AS STRING 
	WSDATA NOME	  		AS STRING	
	WSDATA DESCONT 		AS FLOAT 
ENDWSSTRUCT  

WSMETHOD GETCONDPAG WSRECEIVE CODCONDPAG,CODELIKE,DESCRILIKE,PAGELEN,PAGEFIRST,F3SEL  WSSEND BRWCONDPAG WSSERVICE CONDPAG 

    	Local nX       := 0
		Local nY       := 0
		DEFAULT ::PAGELEN  		:= 0
		DEFAULT ::PAGEFIRST		:= 0
		
		::BRWCONDPAG:=setF3Sel(::F3SEL)          
        nX:=Len(::BRWCONDPAG)
        cQuery	:= "SELECT E4_CODIGO, E4_DESCRI, E4_DESCPED "
		cQuery	+= "FROM "+RetSqlName("SE4")+" E4 "
		cQuery	+= "WHERE "
		if !Empty(::CODELIKE)
			cQuery  += "E4_CODIGO LIKE '%"+::CODELIKE+"%' AND "
		EndIf		
		If !Empty(::DESCRILIKE)
			cQuery  += "E4_DESCRI LIKE '%"+::DESCRILIKE+"%' AND "
		EndIf		  
		if !Empty(::CODCONDPAG) 
			cQuery  += "E4_CODIGO = '"+::CODCONDPAG+"' AND "
		EndIf	      
		if !Empty(::F3SEL)           
			cQuery  += "E4_CODIGO <> '"+::F3SEL+"' AND "
		EndIf	
		cQuery	+= "E4_PORTAL  = '1' AND "
		cQuery	+= "E4_FILIAL  = '"+XFILIAL("SE4")+"' "
		cQuery	+= "ORDER BY E4_CODIGO " 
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
				Aadd(::BRWCONDPAG,WsClassNew("CONDPAGVIEW"))
				nX++
				::BRWCONDPAG[nX]:CODIGO:=QRY->E4_CODIGO 
	        	::BRWCONDPAG[nX]:NOME:=QRY->E4_DESCRI	 
	        	::BRWCONDPAG[nX]:DESCONT:=QRY->E4_DESCPED           	
	        	If nX >= ::PAGELEN .And. ::PAGELEN <> 0
					Exit
				EndIf
	        EndIf	
        	QRY->(dbSkip())
        EndDo
	
Return (.T.)       

Static Function setF3Sel(cSel)
 
	BRWCONDPAG:={}   
	If Empty(cSel)
		Return BRWCONDPAG 
	EndIf
	cQuery	:= "SELECT E4_CODIGO, E4_DESCRI, E4_DESCPED "
	cQuery	+= "FROM "+RetSqlName("SE4")+" E4 "
	cQuery	+= "WHERE "
	cQuery  += "E4_CODIGO = '"+cSel+"' AND "
	cQuery	+= "E4_FILIAL  = '"+XFILIAL("SE4")+"'  AND "   
	cQuery  += "E4.D_E_L_E_T_  <> '*' "      
	cQuery	:= ChangeQuery(cQuery)      
	If !Empty(Select("QRY"))
 		dbSelectArea("QRY")
   		dbCloseArea()
     EndIf
     TCQuery cQuery NEW ALIAS "QRY"   
     dbSelectArea("QRY")
     dbGotop()  
     If QRY->(!EOF())           
	    Aadd(BRWCONDPAG,WsClassNew("CONDPAGVIEW"))
		BRWCONDPAG[1]:CODIGO:=QRY->E4_CODIGO 
	   	BRWCONDPAG[1]:NOME:=QRY->E4_DESCRI	 
	   	BRWCONDPAG[1]:DESCONT:=QRY->E4_DESCPED  
     EndIf

Return BRWCONDPAG