//USER FUNCTION FLP53097()

//Local nRet  := 0

                                            
//IF !((SE5->E5_TIPODOC $ "FOL/RES/FER/FGT/JR").OR.(SE5->E5_TIPO $ "PA ").OR.(SE5->E5_SITUACA $ "C") .OR.(EMPTY(SE5->E5_NUMERO)).OR.(EMPTY(SE5->E5_BANCO)).OR.(SE2->E2_FLAGFAT == "S").OR.(SE5->E5_PREFIXO=="ICM"))
//	nRet:=(SD2->D2_TOTAL+SD2->D2_VALIPI+SD2->D2_DESCON+SD2->D2_SEGURO+SD2->D2_VALFRE+SD2->D2_DESPESA-SD2->D2_DESCON)   
//EndIf																			


 //Return nRET   
 
 
 USER FUNCTION FLP53097()

Local nRet  := 0


 IF(SE5->E5_TIPODOC $ "FOL/RES/FER/FGT/PA/JR")
	nRET:=0
	
ELSE
 IF(ALLTRIM(SE5->E5_TIPO)$"PA" .and. ALLTRIM(SE5->E5_RECPAG)$"R")
	nRET:=0
 ELSE
	IF(SE5->E5_SITUACA $ "C") 
		nRET:=0
	Else
		IF(EMPTY(SE5->E5_BANCO))
			nRET:=0
		else
			IF(SE2->E2_FLAGFAT == "S")
				nRET:=0
		    else
		    	IF(EMPTY(SE5->E5_NUMERO))
		    		nRET:=0  
		    		
		    		else
		    	   		IF(SE5->E5_PREFIXO=="ICM")
		    	   			nRET:=0
		    		else 
		    		
		    			IF(SE5->E5_TIPO$"CID/ISS/PIS/COF")
		    		   		nRET:=0
							
						
		    		   	   	else
		    		   		   //IF(ALLTRIM(SE5->E5_NATUREZ=="21001")) alterado para linha abaixo - vanessa limana (leef)01/10/19 43888
							   //IF(ALLTRIM(SE5->E5_NATUREZ=="21005")) alterado para linha abaixo - isaura pacheco (leef)03/03/20 45161
		    		   		   	IF (ALLTRIM(SE5->E5_NATUREZ) $ "21001/21007/20605/21005/20907/21102/21101")
		    		   				nRET:=0
			
			   					Else
			   				nRET:=(SE5->E5_VALOR - SE5->E5_VLJUROS - SE5->E5_VLMULTA + SE5->E5_VLDESCO)	
			EndIf
		endIf
	EndIf
 EndIF 
 Endif  
 Endif  
 Endif     
 Endif
 Endif
 
 
  Return nRET
                                                                                                                                                                                                                                                                                     



                                                                                                                                                                                                                                                                                                                                                                                                                                                                             