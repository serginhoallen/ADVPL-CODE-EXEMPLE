#include "Protheus.ch" 
#include "RwMake.ch"

#Define C_QTDMULTNAT 4


User Function MA410MNU()

aAdd(aRotina, {"Alt Data Entrega", "U_TELA410", 0, 5, 0, .F.})

Return( aRotina )

User Function TELA410()

Local oCancela
Local oConfirma
Local oDtEntre
Local dDtEntre := dDataBase
Local oSay1
Local lCont		:= .F.

Static oDlg

DEFINE MSDIALOG oDlg TITLE "Alteracao campo Data Entrega" FROM 000, 000  TO 200, 400 COLORS 0, 16777215 PIXEL

@ 020, 029 SAY 		oSay1 		PROMPT "Data: " 	SIZE 021, 007 OF oDlg PIXEL
@ 019, 058 MSGET 	oDtEntre	VAR dDtEntre 		SIZE 041, 010 OF oDlg PIXEL

@ 060, 045 BUTTON	oConfirma	PROMPT "Confirma"	SIZE 037, 012 OF oDlg ACTION {|| lCont := .T., oDlg:end() } PIXEL
@ 060, 137 BUTTON	oCancela	PROMPT "Cancela"	SIZE 037, 012 OF oDlg ACTION {|| lCont := .F., oDlg:end() } PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

If lCont
	
	If MSGBOX("Deseja Alterar a Data de Entrega do Pedido "+SC5->C5_NUM +" ?","Confirma Alteração ?","YESNO")
		
		cPedido := SC5->C5_NUM
		
		dbSelectArea("SC6")
		dbSetOrder(1)
		dbSeek(xFilial("SC6")+cPedido,.T.)
		
		nDifData := 0
		
		While !eof().and.xFilial("SC6")+cPedido == C6_FILIAL+C6_NUM

			If ( (Sc6->C6_QTDVEN - Sc6->C6_QTDENT) > 0 .and. SC6->C6_NOTA = " " )
				RecLock("SC6",.F.)
				SC6->C6_ENTANT := SC6->C6_ENTREG
				SC6->C6_ENTREG := dDtEntre
				MsUnlock()
			Endif
			
			dbSelectArea("SC6")
			DbSkip()
		End
		

        //tarasconi em 23.05.2014 - tratamento multiplas naturezas
	    For nI := 1 to C_QTDMULTNAT    
	           	 
	        cNatureza := &("SC5->C5_NATUR"+Alltrim(Str(nI)))
	        nDias     := &("SC5->C5_DIAS"+Alltrim(Str(nI)))
	       	
	       	If !Empty(cNatureza)
				SC5->( RecLock( 'SC5', .f. ) )
				&( 'SC5->C5_DATA' + Alltrim(Str(nI)) )	:= dDtEntre + nDias 
				SC5->( MsUnlock() )
		 	Endif        
	    Next

	Endif
Endif

Return