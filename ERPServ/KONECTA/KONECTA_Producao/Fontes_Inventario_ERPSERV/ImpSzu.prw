#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpSzu     ³ Autor ³ EQUIPE TOTVS        ³ Data ³ 01/2010  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ImpSzu()

setprvt("cInd,cArqInd,lEnd")
lEnd := .f.

//Montagem da tela
@ 0,0 TO 130,200 DIALOG oDlg TITLE "Importa Advertencias/Suspensao" 
@ 10,10 SAY OemtoAnsi('Este programa importa')
@ 18,10 SAY OemtoAnsi('Advertencias/Supensoes.')
@ 45,10 BMPBUTTON TYPE 01 ACTION ContProc()
@ 45,45 BMPBUTTON TYPE 02 ACTION Close(oDlg)

ACTIVATE DIALOG oDlg CENTER

Return

////////////////////////////
Static Function ContProc()
////////////////////////////
Processa({|lEnd| RunCont()}, 'Processando...')
Close(oDlg)
Return           

////////////////////////////
Static Function RunCont()
////////////////////////////   
Local cQry_ := ""
Local cSeq__ := 0
Private aRegs_ := {}       

cQry_ :=" SELECT * FROM " + RETSQLNAME("SRA")
cQry_ +=" WHERE D_E_L_E_T_ <> '*' "
cQry_ +=" AND (RA_XADVER1 <> '' OR RA_XSUSPEN <> '') "
cQry_ := ChangeQuery(cQry_)

If Select("ARQ") >0
	dbSelectArea("ARQ")
    dbCloseArea()
EndIf

TcQuery cQry_ New Alias "ARQ"

DbSelectArea("ARQ")
DbGotop()
While ARQ->(!Eof())
                                                                             
   		cSeq__ := 0
   		
   		If !Empty(ARQ->RA_XADVER1)
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA1,ARQ->RA_XADVER1,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVER1,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVER2)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA2,ARQ->RA_XADVER2,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVER2,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVER3)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA3,ARQ->RA_XADVER3,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVER3,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		endIf
		If !Empty(ARQ->RA_XADVER4)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA44,ARQ->RA_XADVER4,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVER4,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVER5)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA5,ARQ->RA_XADVER5,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVER5,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVER6)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA6,ARQ->RA_XADVER6,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVER6,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVER7)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA7,ARQ->RA_XADVER7,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVER7,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVER8)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA8,ARQ->RA_XADVER8,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVER8,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVER9)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA9,ARQ->RA_XADVER9,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVER9,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVE10)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA10,ARQ->RA_XADVE10,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVE10,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVE11)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA11,ARQ->RA_XADVE11,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVE11,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVE12)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA12,ARQ->RA_XADVE12,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVE12,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVE13)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA13,ARQ->RA_XADVE13,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVE13,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVE14)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA14,ARQ->RA_XADVE14,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVE14,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVE15)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA15,ARQ->RA_XADVE15,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVE15,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVE16)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA16,ARQ->RA_XADVE16,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVE16,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVE17)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA17,ARQ->RA_XADVE17,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVE17,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVE18)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA18,ARQ->RA_XADVE18,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVE18,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVE19)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA19,ARQ->RA_XADVE19,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVE19,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
		If !Empty(ARQ->RA_XADVE20)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA20,ARQ->RA_XADVE20,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XADVE20,"Z6_DESC"),StrZero(cSeq__,10),"2"})
		EndIf
			         
		cSeq__ := 0
		                                                                                          
		If !Empty(ARQ->RA_XSUSPEN)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDATA4,ARQ->RA_XSUSPEN,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XSUSPEN,"Z6_DESC"),StrZero(cSeq__,10),"3"})
		EndIf
		If !Empty(ARQ->RA_XSUSPE2)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDSUSP2,ARQ->RA_XSUSPE2,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XSUSPE2,"Z6_DESC"),StrZero(cSeq__,10),"3"})		
		EndIf
		If !Empty(ARQ->RA_XSUSPE3)   		                                                  
	   		cSeq__ ++
			AaDd(aRegs_,{ARQ->RA_FILIAL,ARQ->RA_MAT,ARQ->RA_NOME,ARQ->RA_XDSUSP3,ARQ->RA_XSUSPE3,POSICIONE("SZ6",1,xFILIAL("SZ6") + ARQ->RA_XSUSPE3,"Z6_DESC"),StrZero(cSeq__,10),"3"})		
		EndIf							
			
						
ARQ->(dbSkip())

EndDo

If Select("ARQ") >0
	dbSelectArea("ARQ")
    dbCloseArea()
EndIf 

fGrvSzu()

Return

Static Function fGrvSzu()

Local aArea := GetArea()

dbSelectArea("SZU")
dbSetOrder(1)
dbGoTop()   

For x:=1 To Len(aRegs_)

	IF !SZU->(dbSeek(aRegs_[x,1]+aRegs_[x,2]+aRegs_[x,4]))
		RecLock("SZU",.T.)
	ELSE
		RecLock("SZU",.F.)
	ENDIF
	
	SZU->ZU_FILIAL	:= aRegs_[x,1]
	SZU->ZU_MAT		:= aRegs_[x,2]
	SZU->ZU_NOME	:= aRegs_[x,3]
	SZU->ZU_DTANOTA := STOD(aRegs_[x,4])
	SZU->ZU_TPANOTA := aRegs_[x,8]
	SZU->ZU_NRANOTA	:= aRegs_[x,7]
	SZU->ZU_DESANOT	:= aRegs_[x,6]
	SZU->ZU_COD	    := aRegs_[x,5]         
	SZU->(MsUnLock())

Next

RestArea(aArea)
Return