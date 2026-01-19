#INCLUDE "PROTHEUS.CH"
#include "rwmake.ch"     
#include "topconn.ch"

User Function VERIFTURNO()

Local nOpca := 0
Local aRegs	:={}
Local cPerg := Substr("XVERIFTUR"+SPACE(10),1,10)
Local aSays:={ }, aButtons:= { }
Private _aTurn := {}
	
	cCadastro := OemToAnsi("Consultando Horario") 
		
	aAdd(aRegs,{cPerg,"01","1E:","","","mv_ch1","C",05,2,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
	aAdd(aRegs,{cPerg,"02","1S:","","","mv_ch2","C",05,2,0,"G","","mv_par02","","","","","","","","","","","","","","",""})
	aAdd(aRegs,{cPerg,"03","2E:","","","mv_ch3","C",05,2,0,"G","","mv_par03","","","","","","","","","","","","","","",""})
	aAdd(aRegs,{cPerg,"04","2S:","","","mv_ch4","C",05,2,0,"G","","mv_par04","","","","","","","","","","","","","","",""})
		
	ValidPerg(aRegs,cPerg)    
		
	Pergunte(cPerg,.F.)   
		   
	AADD(aSays,OemToAnsi("Consultando Horario"))  
	
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
	FormBatch( cCadastro, aSays, aButtons )
		
	If nOpca == 1
		Processa({|lEnd| GerConsult_(),"Consultando..."})
	Endif
	
Return

Static Function GerConsult_()

Local cQuery_ 
Local _n1E := ""
Local _n1S := ""     
Local _n2E := ""
Local _n2S := ""
Local _Status := ""       

//TRATAMENTO PARA ":"
_n1E := StrTran(MV_PAR01,":",".")
_n1S := StrTran(MV_PAR02,":",".")     
_n2E := StrTran(MV_PAR03,":",".")
_n2S := StrTran(MV_PAR04,":",".")

//TRATAMENTO PARA ","
_n1E := StrTran(_n1E,",",".")
_n1S := StrTran(_n1S,",",".")     
_n2E := StrTran(_n2E,",",".")
_n2S := StrTran(_n2S,",",".")    

If Empty(_n1E) .Or. Empty(_n1S) .Or. Empty(_n2E) .Or. EmpTy(_n2S)
	Aviso( "A L E R T A ", "Nao existe dados a consultar", {"Ok"} )
	Return
EndIf	
                  
cQuery_ := "SELECT DISTINCT(A.PJ_TURNO) CODIGO, B.R6_DESC,B.R6_MSBLQL FROM " + RETSQLNAME("SPJ")  + " A, " + RETSQLNAME("SR6") + " B" 
cQuery_ += " WHERE A.PJ_ENTRA1 = " + _n1E
cQuery_ += " AND A.PJ_SAIDA1 = " + _n1S 
cQuery_ += " AND A.PJ_ENTRA2 = " + _n2E
cQuery_ += " AND A.PJ_SAIDA2 = " + _n2S
cQuery_ += " AND A.PJ_TURNO = B.R6_TURNO "
cQuery_ += " AND A.D_E_L_E_T_ <> '*' "
cQuery_ += " AND B.D_E_L_E_T_ <> '*' "  
cQuery_ += " ORDER BY PJ_TURNO"
cQuery_ := CHANGEQUERY(cQuery_)                  
				                                   
If Select("ARQTRB") >0    
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB"
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          

While !ARQTRB->(EOF())

		If ARQTRB->R6_MSBLQL == "2"
			_Status := "Ativo"
		Else
			_Status := "Bloqueado"
		EndIf

		aAdd(_aTurn,{ARQTRB->CODIGO,AllTrim(ARQTRB->R6_DESC),_Status})   	

  	ARQTRB->(dbSkip()) 
EndDo

				
If Select("ARQTRB") > 0 
	dbSelectArea("ARQTRB")
	dbCloseArea()
EndIf        

If Len(_aTurn) > 0 
	ListTurn_()
Else
	 Aviso( "A L E R T A ", "Nao existe dados a consultar", {"Ok"} )
EndIf

Return     


Static Function ListTurn_()

Local oDlg
Local oLbx
Local aVetor   := {}
Local cTitulo  := "T U R N O S     C A D A S T R A D O S "
Local nChave   := 0
Local cChave   := ""

// Cursor no formato de seta
CursorArrow()

//+-----------------------------------------------+
//| Monta a tela para usuario visualizar consulta |
//+-----------------------------------------------+

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 300,400 TO 540,900 PIXEL

@ 10,10 LISTBOX oLbx FIELDS HEADER "Codigo","Desccricao","Status" SIZE 230,095 OF oDlg PIXEL	
oLbx:SetArray( _aTurn )
oLbx:bLine := {|| {_aTurn[oLbx:nAt,1],_aTurn[oLbx:nAt,2],_aTurn[oLbx:nAt,3]} }
DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg 

Return
