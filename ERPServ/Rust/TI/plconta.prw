USER FUNCTION PLCONTA()
LOCAL cCONTA
LOCAL cREC
LOCAL cCtAte  

cCONTA := '211010100100001'
cCtAte := '211010100102499'

//cCONTA:= str(val(cCONTA) + 1,15)

dbSelectArea("CVD")
dbGotop()    
DbSetOrder(1)

DO WHILE cCONTA <= cCtAte
  	IncProc("Importando registros...")
	If !dbseek(xFilial("CVD")+cCONTA,.t.)
		If RecLock("CVD",.T.)  
			CVD->CVD_FILIAL	:= ''
			CVD->CVD_CONTA	:= cCONTA
			CVD->CVD_ENTREF	:= '10'
			CVD->CVD_CODPLA	:= '001'
			CVD->CVD_CTAREF	:= '2.01.01.01.00'                 
			CVD->CVD_CUSTO	:= ''
			CVD->CVD_TPUTIL := 'A'     
			MsUnlock()
        Endif
     ENDIF   
	
    cCONTA:= str(val(cCONTA) + 1,15)	 
 //   cRec  := str(val(cRec) + 1) 
   
ENDDO

DbCloseArea()

RETURN