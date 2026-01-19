#include "rwmake.ch"
#include "TbiConn.ch"
#include "TopConn.ch"
     
User Function Mta410t()        // incluido pelo assistente de conversao do AP5 IDE em 20/04/00
     
if FunName() == "MATA410"

	dbSelectarea("SC5")
	RecLock("SC5",.F.)
		
	If inclui 
		 SC5->C5_WF   := "1"
	EndIf

	If altera
		 SC5->C5_WF   := "2"
	EndIf
    
	SC5->C5_TIPLIB:="2"
	SC5->C5_VDOBSEX:=Criavar("C5_VDOBSEX",.F.)
	
	SC5->(MsUnlock())
	
endif

Return