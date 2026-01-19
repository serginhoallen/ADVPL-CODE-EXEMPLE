#Include "Protheus.ch"

USER FUNCTION FILTRACTT()
local wret:=.T.
Local wwEmissao:=dDatabase

wproj:=FunName()

if wproj='CTBA102'  
   wwEmissao:=dDataLanc
Endif   

if wproj='MATA121'
   wwEmissao:=DA120EMIS
ENDIF

if wproj='MATA103'
   wwEmissao:=DDEMISSAO
ENDIF

if wproj='MATA410'
   wwEmissao:=M->C5_EMISSAO
ENDIF

/*

if wproj='CTBA102'    .OR.  wproj='MATA103'
   IF dtos(wwEmissao) <='20240331' ////dDataLanc
      IF CTT->CTT_DTEXIS<CTOD('01/04/2024') 
         wret:= .T.
      else
         wret:=.F. 
      ENDIF  
   else 
      IF CTT->CTT_DTEXIS>=CTOD('01/04/2024') 
         wret:= .T.
      else
         wret:=.F. 
      ENDIF
  EndIf   
else
      IF CTT->CTT_DTEXIS>=CTOD('01/04/2024') 
         wret:= .T.
      else
         wret:=.F. 
      ENDIF  
Endif        

*/
 
IF CTT->CTT_CLASSE<>'2'
    wret:=.F. 
ENDIF    


IF CTT->CTT_BLOQ='1'
    wret:=.F. 
ENDIF    

RETURN  wret

 