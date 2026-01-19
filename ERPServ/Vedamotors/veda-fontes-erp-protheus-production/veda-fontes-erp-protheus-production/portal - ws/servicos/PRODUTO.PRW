#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"  
#INCLUDE "TOPCONN.CH"

WSSERVICE  VDPRODUTO
	WSDATA BRWPRODUTO	AS ARRAY OF PRODUTOVIEW
	WSDATA PAGELEN      	AS INTEGER OPTIONAL
   	WSDATA PAGEFIRST   	AS INTEGER OPTIONAL
   	WSDATA DESCRILIKE  	AS STRING  OPTIONAL
   	WSDATA CODELIKE    		As STRING  OPTIONAL
   	WSDATA CODTAB			AS STRING
	WSDATA CODPRODUTO	AS STRING
	WSDATA F3SEL				AS STRING
	WSDATA WsNull  				AS STRING OPTIONAL
	WSMETHOD GETPRODUTO   
ENDWSSERVICE    

WSSTRUCT PRODUTOVIEW
	WSDATA CODIGO			AS STRING 
	WSDATA CODIGOALT	AS STRING OPTIONAL 
	WSDATA DESCRI   		AS STRING  
	WSDATA DESCRIALT	AS STRING OPTIONAL  
	WSDATA UNIDADE  		AS STRING 
	WSDATA UNIDADEALT	AS STRING OPTIONAL
	WSDATA PRCLIST 		AS FLOAT 
	WSDATA PRCLISTALT	AS FLOAT OPTIONAL 
	WSDATA QE			 		AS FLOAT
	WSDATA QEALT	 		AS FLOAT OPTIONAL
	WSDATA TES				AS STRING 
	WSDATA TESALT			AS STRING OPTIONAL 
	WSDATA CF			 		AS STRING 
	WSDATA CFALT	 		AS STRING OPTIONAL	
	WSDATA PRDIMP			AS STRING OPTIONAL
ENDWSSTRUCT  

WSMETHOD GETPRODUTO WSRECEIVE CODTAB,CODPRODUTO,CODELIKE,DESCRILIKE,PAGELEN,PAGEFIRST,F3SEL  WSSEND BRWPRODUTO WSSERVICE VDPRODUTO 

    	Local nX       := 0
		Local nY       := 0
		DEFAULT ::PAGELEN  		:= 0
		DEFAULT ::PAGEFIRST		:= 0
		
		::BRWPRODUTO:=setF3Sel(::F3SEL,::CODTAB)          
        nX:=Len(::BRWPRODUTO)
        cQuery	:= "SELECT B1_COD, B1_DESC, B1_UM,  B1_TS, B1_QE, B1_ALTER "
		cQuery	+= "FROM "+RetSqlName("SB1")+" B1, "+RetSqlName("SBM")+" BM "
		cQuery	+= "WHERE B1_GRUPO = BM_GRUPO AND "
		if !Empty(::CODELIKE)
			cQuery  += "B1_COD LIKE '%"+::CODELIKE+"%' AND "
		EndIf		
		If !Empty(::DESCRILIKE)
			cQuery  += "B1_DESC LIKE '%"+::DESCRILIKE+"%' AND "
		EndIf		  
		if !Empty(::CODPRODUTO)
			cQuery  += "B1_COD = '"+::CODPRODUTO+"' AND "
		EndIf	   
		if !Empty(::F3SEL)           
			cQuery  += "B1_COD <> '"+::F3SEL+"' AND "
		EndIf		
		cQuery	+= "B1_FILIAL  = '"+XFILIAL("SB1")+"'  AND BM_PORTAL = '1' AND "
		//Adriana solicitou para retirar o controle de produtos por lista negra
		//cQuery	+= "(B1_LN = 'N' OR B1_LN = '') AND "   
		cQuery  += "(B1_MSBLQL = '2' OR B1_MSBLQL = '') AND "
		cQuery  += "(CASE WHEN B1_ALTER <> '' THEN B1_COD ELSE CASE WHEN B1_TIPO = 'PX' THEN '' ELSE B1_COD END END) <> '' AND "
		cQuery  += "B1.D_E_L_E_T_  <> '*' AND BM.D_E_L_E_T_  <> '*' ORDER BY B1_COD"	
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
				Aadd(::BRWPRODUTO,WsClassNew("PRODUTOVIEW"))
				nX++
				::BRWPRODUTO[nX]:CODIGO:=QRY->B1_COD
				::BRWPRODUTO[nX]:DESCRI:=StrTran(StrTran(QRY->B1_DESC,";",""),"'","")
	        	::BRWPRODUTO[nX]:UNIDADE:=QRY->B1_UM      
	        	::BRWPRODUTO[nX]:PRCLIST:=Posicione("DA1",1,xFilial("DA1")+::CODTAB+QRY->B1_COD,"DA1_PRCVEN")   
	        	::BRWPRODUTO[nX]:QE:=QRY->B1_QE
	        	::BRWPRODUTO[nX]:TES:=QRY->B1_TS
	        	::BRWPRODUTO[nX]:CF:=Posicione("SF4",1,xFilial("SF4")+QRY->B1_TS,"F4_CF")  
	        	::BRWPRODUTO[nX]:PRDIMP:=getPrdImp(QRY->B1_COD)  
	        	If !Empty(QRY->B1_ALTER)   
	        		dbSelectArea("SB1")
	        		dbSetOrder(1)
	        		dbSeek(xFilial("SB1")+QRY->B1_ALTER)
	        		::BRWPRODUTO[nX]:CODIGOALT:=QRY->B1_ALTER
		        	::BRWPRODUTO[nX]:DESCRIALT:=StrTran(StrTran(SB1->B1_DESC,";",""),"'","")
		        	::BRWPRODUTO[nX]:UNIDADEALT:=SB1->B1_UM      
		        	::BRWPRODUTO[nX]:PRCLISTALT:=Posicione("DA1",1,xFilial("DA1")+::CODTAB+QRY->B1_ALTER,"DA1_PRCVEN")   
		        	::BRWPRODUTO[nX]:QEALT:=SB1->B1_QE
		        	::BRWPRODUTO[nX]:TESALT:=SB1->B1_TS
		        	::BRWPRODUTO[nX]:CFALT:=Posicione("SF4",1,xFilial("SF4")+SB1->B1_TS,"F4_CF")
		        	::BRWPRODUTO[nX]:PRDIMP:=getPrdImp(QRY->B1_ALTER)   
		        EndIf
	        	If nX >= ::PAGELEN .And. ::PAGELEN <> 0
					Exit
				EndIf
	        EndIf	
        	QRY->(dbSkip())
        EndDo
	
Return (.T.)  

Static Function getPrdImp(cRet)
                 
	bImp:="N"
	DbSelectArea("DA1")
	DbSetOrder(1)
	if DbSeek(xFilial("DA1")+"3  "+cRet)  
		bImp:="S"
	EndIf   
	
Return bImp       

Static Function setF3Sel(cSel, CODTAB)
 
	BRWPRODUTO:={}   
	If Empty(cSel)
		Return BRWPRODUTO 
	EndIf
	cQuery	:= "SELECT B1_COD, B1_DESC, B1_UM,  B1_TS, B1_QE, B1_ALTER "
	cQuery	+= "FROM "+RetSqlName("SB1")+" B1 "
	cQuery	+= "WHERE "    
	cQuery  += "B1_COD = '"+cSel+"' AND "
	cQuery	+= "B1_FILIAL  = '"+XFILIAL("SB1")+"'  AND "   
	cQuery  += "B1.D_E_L_E_T_  <> '*' "      
	cQuery	:= ChangeQuery(cQuery)      
	If !Empty(Select("QRY"))
 		dbSelectArea("QRY")
   		dbCloseArea()
     EndIf
     TCQuery cQuery NEW ALIAS "QRY"   
     dbSelectArea("QRY")
     dbGotop()  
     If QRY->(!EOF())           
	    Aadd(BRWPRODUTO,WsClassNew("PRODUTOVIEW"))
		BRWPRODUTO[1]:CODIGO:=QRY->B1_COD
		BRWPRODUTO[1]:DESCRI:=StrTran(StrTran(QRY->B1_DESC,";",""),"'","")
        BRWPRODUTO[1]:UNIDADE:=QRY->B1_UM      
        BRWPRODUTO[1]:PRCLIST:=Posicione("DA1",1,xFilial("DA1")+CODTAB+QRY->B1_COD,"DA1_PRCVEN")   
        BRWPRODUTO[1]:QE:=QRY->B1_QE
        BRWPRODUTO[1]:TES:=QRY->B1_TS
        BRWPRODUTO[1]:CF:=Posicione("SF4",1,xFilial("SF4")+QRY->B1_TS,"F4_CF")  
        BRWPRODUTO[1]:PRDIMP:=getPrdImp(QRY->B1_COD)
     EndIf

Return BRWPRODUTO