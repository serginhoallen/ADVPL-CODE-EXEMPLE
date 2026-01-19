#Include "Protheus.ch"
#Include "Rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FA100CAN ºAutor  ³ MANOEL MARIANTE    º Data ³ NOV/2018    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ pe executado na opcao "cancelar" mov bancario              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ fina100                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FA100CAN()   

		    RECLOCK("SE5",.F.)
			SE5->E5_CCD   :=M->E5_CCC
			SE5->E5_CLORCD:=M->E5_CLORCC
			SE5->E5_CLVLDB:=M->E5_CLVLCR
		    SE5->E5_EC05DB:=M->E5_EC05CR
			SE5->E5_EC06DB:=M->E5_EC06CR
			SE5->E5_EC07DB:=M->E5_EC07CR
			SE5->E5_EC08DB:=M->E5_EC08CR
			SE5->E5_EC09DB:=M->E5_EC09CR
			SE5->E5_EC10D :=M->E5_EC10C
			SE5->E5_ITEMD :=M->E5_ITEMC
			SE5->E5_OPERD :=M->E5_OPERC
			SE5->E5_UNIORC :=M->E5_UNIORC  
			SE5->E5_CCC   :=M->E5_CCD   
			SE5->E5_CLORCC:=M->E5_CLORCD
			SE5->E5_CLVLCR:=M->E5_CLVLDB
			SE5->E5_EC05CR:=M->E5_EC05DB
			SE5->E5_EC06CR:=M->E5_EC06DB
			SE5->E5_EC07CR:=M->E5_EC07DB
			SE5->E5_EC08CR:=M->E5_EC08DB
			SE5->E5_EC09CR:=M->E5_EC09DB
			SE5->E5_EC10C :=M->E5_EC10D 
			SE5->E5_ITEMC :=M->E5_ITEMD 
			SE5->E5_OPERC :=M->E5_OPERD  
			
			SE5->E5_ITCTB :=M->E5_ITCTB
			
			msunlock()
Return
