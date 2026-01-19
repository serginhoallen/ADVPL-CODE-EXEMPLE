//#include "rwmake.ch"   
//#include "protheus.ch"   

//USER FUNCTION FLP61001()

//Local nRet  := 0

                                            
//IF !((SF4->F4_CONTAB=="N").OR.(!SD2->D2_TIPO=="N").OR.(SD2->D2_ORIGLAN $ "LO/VD").OR.(SF4->F4_DUPLIC== "N").OR.(SB1->B1_TIPO$"SV")) ;
  //	.and. (SUBSTR(SD2->D2_CF,2,3)$"101/102/107/108/405/656/122/118") 
	//nRet:=(SD2->D2_TOTAL+SD2->D2_VALIPI+SD2->D2_DESCON+SD2->D2_SEGURO+SD2->D2_VALFRE+SD2->D2_DESPESA-SD2->D2_DESCON)   
//EndIf
USER FUNCTION FLP61001()	 

Local nRet  := 0

IF (SF4->F4_CONTAB=="N")

	nRET:=0
else
	IF (!SD2->D2_TIPO=="N") 
		nRET:=0
		else
			IF (SD2->D2_ORIGLAN $ "LO/VD")
				nRET:=0  
				else
					IF(SF4->F4_DUPLIC== "N")
						nRET:=0
						else
							IF(SB1->B1_TIPO$"SV")
						   		nRET:=0
						   		else
						   			IF (SUBSTR(SD2->D2_CF,2,3)$"101/102/107/108/405/656/122/118")
						   				nRET:=(SD2->D2_TOTAL+SD2->D2_VALIPI+SD2->D2_DESCON+SD2->D2_SEGURO+SD2->D2_VALFRE+SD2->D2_DESPESA-SD2->D2_DESCON)


			EndIf
		endIf
	EndIf
 EndIF 
 Endif  
 Endif
		 						 										   				 
Return nRET
                                                                                