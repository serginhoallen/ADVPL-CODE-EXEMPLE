#INCLUDE "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PE2     º Autor ³ Márcio C. Furtado    º Data ³  13/04/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³                                                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function MTASF2

Private nPpalets := 0                                        

//Private cString  := GETAREA()
Private nPesoTot := 0

// dbSelectArea("SF2") // dbSetOrder(1)     
IF SF2->F2_PBRUTO > 0
 
	DEFINE MSDIALOG oDlg TITLE "PESO EXTRA" FROM 0,0 TO 240,500 PIXEL
	@ 50,20 SAY "Peso Extra:" 
	@ 50,100 get nPpalets PICTURE "@E 999,999.999"  SIZE 100,010  Object oGet

	ObjectMethod(oGet,"Refresh()")

	@ 80,25 BMPBUTTON TYPE 01 ACTION Pesok(nPpalets)
	@ 80,65 BMPBUTTON TYPE 02 ACTION Close(oDlg)

	ACTIVATE MSDIALOG oDlg CENTER                              
ENDIF

Return 

Static Function Pesok(nPpalets)

Close(oDlg)

nPesoTot := SF2->F2_PBRUTO + nPpalets
  
RecLock('SF2', .f.) 
   SF2->F2_PBRUTO := nPesoTot
MsUnlock()

//RESTAREA(cString)

Return 
                     