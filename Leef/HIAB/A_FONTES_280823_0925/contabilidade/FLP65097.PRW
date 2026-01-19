//USER FUNCTION FLP65097()

//Local nRet  := 0

                                            
																		
 //Return nRET   
 
 
 USER FUNCTION FLP65097()

Local nRet  := 0


 IF (SF4->F4_CONTAB == "N")
	nRET:=0
 ELSE
	IF(!SA2->A2_EST $ "EX")
		nRET:=0
	Else
		IF(SF4->F4_DUPLIC=="S")
			nRET:=0
		else
			IF (!SD1->D1_TIPO $ "N/C")
				nRET:=0
		    else
		    	IF(SF4->F4_ATUATF=="S")
		    		nRET:=0  
		    		
		    		else
		    	   		IF(SUBSTR(SD1->D1_CF,2,3) $ "557/922/910/152/153/143/913/910/918/919/917")
		    	   			nRET:=0
		    		
		    		   		  
		    		   	   	
		
			   					Else
			   				nRET:=SD1->((D1_TOTAL+D1_DESPESA+D1_SEGURO+D1_VALFRE+D1_ICMSDIF+D1_VALIPI+D1_ICMSRET+IF(SA2->A2_EST $ "EX",D1_VALICM,0))-(D1_VALDESC+D1_VALPIS+D1_VALCOF+D1_VALCSL+IF(!SA2->A2_RECISS=="N",0,D1_VALISS)+D1_VALIRR+D1_VALINS+D1_VALSES))
			EndIf
		endIf
	EndIf
 EndIF 
 Endif  
 Endif  

 
  Return nRET
                                                                                                                                                                                                                                                                                     



                                                                                                                                                                                                                                                                                                                                                                                                                                                                             