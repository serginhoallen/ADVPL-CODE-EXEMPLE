#include "rwmake.ch"

User Function VED120()

/**********************************************************************************************************************************************************
Data...........: 16.05.2006
Descricao…: GATILHO PARA ALIMENTAR C6_ENTREG E CK_ENTREG
***********************************************************************************************************************************************************/
Local i
cFuncao := FunName()

if cFuncao = "MATA415"
	
	cEntrega := M->CJ_ENTREGA
	
	DbSelectArea("TMP1")
	DbGotop()
	
	While !EOF()
		TMP1->CK_ENTREG := M->CJ_ENTREGA
		DbSelectArea("TMP1")
		DbSkip()
	End 
	
	DbSelectArea("TMP1")
	DbGotop()
	
elseif cFuncao = "MATA410" .OR. cFuncao = "VED911" .OR.cFuncao = "MATA416"
	cEntrega := M->C5_ENTREG 
	nPDtEnt	:= ASCAN(aHeader, {|x| ALLTRIM(x[2])=="C6_ENTREG"})	
	For i:=1 to len(aCols)
		aCols[i,15] := cEntrega
	Next i                                          
    If cFuncao == "MATA410"
    	SetFocus(oGetDad:oBrowse:hWnd)
		GETDREFRESH()
		oGetDad:refresh()
    Endif
ElseIf cFuncao != "RPC"
	cEntrega := M->UA_ENTREG 
	nPDtEnt	:= ASCAN(aHeader, {|x| ALLTRIM(x[2])=="UB_DTENTRE"})	
    For i:=1 to len(aCols)
	    aCols[i,nPDtEnt] := cEntrega
    Next i 
endif

Return(cEntrega)