//USER FUNCTION LP650253()

//Local nRet  := 0

                                            
																		
 //Return nRET   
 
 
 USER FUNCTION LP650253()

Local nRet  := 0


 IF(SF4->F4_CONTAB == "N")
	nRET:=0
 ELSE
    IF(!SA2->A2_EST $ "EX")
		nRET:=0
	Else
		IF(!SF4->F4_PISCRED == "1")
			nRET:=0
		else
			IF (SF4->F4_ATUATF=="S")
				nRET:=0
		    else
		    	IF(SUBSTR(SD1->D1_CF,2,3) $'551')
		    		nRET:=0  
		    		
		    		else
		    	   		IF(SD1->D1_TIPO $ "N/C") 
		    	   		
		    	   	  
		    	   		   //alert(SD1->D1_VALIMP5-POSICIONE("SFT",1,XFILIAL("SFT")+"E"+SD1->D1_SERIE+SD1->D1_DOC,"FT_MVALCOF"))
		    	   			//alert(SD1->D1_SERIE)
		    	   		//alert(SD1->D1_DOC)
		    	   			//alert(SD1->D1_VALIMP5)			    	   		
		    	nRET:=(SD1->D1_VALIMP5-POSICIONE("SFT";
		    										,1;
		    										,XFILIAL("SFT")+"E"+SD1->D1_SERIE+SD1->D1_DOC+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_ITEM+SD1->D1_COD;
		    										,"FT_MVALCOF")) 
		    		
		    		   		  
		    		   	   	
		
			   				
					EndIf
			endIf
		EndIf
						 
	Endif 
Endif 
endif	
   

 
  Return nRET
                                                                                                                                                                                                                                                                                     



                                                                                                                                                                                                                                                                                                                                                                                                                                                                             