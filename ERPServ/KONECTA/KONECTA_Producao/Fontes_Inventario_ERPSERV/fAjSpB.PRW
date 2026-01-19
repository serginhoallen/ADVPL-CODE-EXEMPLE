#INCLUDE "RWMAKE.CH"
#Include "Protheus.ch"
#include "topconn.ch"

User function fAjSpB()

Local cUpd__	:= ""
Private aRegs 	:= {}
Private cPerg 	:= Substr("AJUSTSP8"+Space(10),1,10)


If MsgYesNo("Confirma a execucao do Ajuste de Saldo de Banco de Horas?")	

	Aviso( "Atencao", "Realizar backup integral da tabela SPB - Resultados !", { "OK" } )  
	
	cUpd__	:= ""			
	cUpd__	:= "UPDATE " + RETSQLNAME("SPB") + " SET D_E_L_E_T_ = '*' "
	cUpd__	+= "WHERE PB_PD = '' OR PB_HORAS = 0 "  
	cUpd__  += "AND D_E_L_E_T_ <> '*' "	
	TcSqlExec(cUpd__) 
	
	aAdd(aRegs,{cPerg,"01","Verba Credito:"	,"","","mv_chf","C",003,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SRV"})
	aAdd(aRegs,{cPerg,"02","Verba Debito:"	,"","","mv_chf","C",003,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SRV"})	
	aAdd(aRegs,{cPerg,"03","Data:"			,"","","mv_chm","D",008,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","   "})	
	AjustaSx1(aRegs)   
	
	ContProc()
	Aviso( "Atencao", "Rotina concluida!", { "OK" } ) 
EndIf                                  

Return

Static Function ContProc()
	Processa({|lEnd| RunCont()}, 'Processando...')
Return


Static Function RunCont()     

Private _aSpB 			:= {}  
Private cQuery_ 		:= ""
Private cPd__			:= "" //1 POSITIVO - 2 NEGATIVO
Private nSalP			:= 0 
Private nSalN			:= 0
Private nSalF			:= 0    
Private nn				:= 1   
Private lPl__			:= .T. 
Private cVrbC 			:= ""
Private cVrbD 			:= ""
Private cDta_			:= ""
Private cChv__			:= ""  

Pergunte("AJUSTSP8")
cVrbC := AllTrim(Mv_par01)
cVrbD := AllTrim(Mv_par02)
cDta_ := AllTrim(DtoS(Mv_par03))

If Empty(cVrbC) .Or. Empty(cVrbD)
	MsgAlert("Rotina cancelada por falta de definicao de verba!")
	Return
EndIf
             
cQuery_ := " "
cQuery_ += " SELECT PB_FILIAL, PB_MAT, PB_PD, P9_TIPOCOD, PB_DATA, SUM(PB_HORAS) PB_HORAS FROM " + RETSQLNAME("SPB") + " A, " + RETSQLNAME("SP9") + " B "
cQuery_ += " WHERE (A.PB_PD = '" + cVrbC + "' OR A.PB_PD = '" + cVrbD + "') "
cQuery_ += " AND A.PB_PD = B.P9_CODFOL "
cQuery_ += " AND A.PB_DATA = '" + cDta_ + "' "
cQuery_ += " AND A.PB_XABH <> 'S' "
cQuery_ += " AND A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' "
cQuery_ += " GROUP BY PB_FILIAL, PB_MAT, PB_PD, P9_TIPOCOD, PB_DATA "
cQuery_ += " ORDER BY PB_FILIAL, PB_MAT, P9_TIPOCOD, PB_PD " 
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF())

		cPd__	:= "" 
		lPl__	:= .F.
		//If (ARQTRB->PB_FILIAL + ARQTRB->PB_MAT) == "01013637"
		//	XXX:=""
		//EndIf
       
        If nn == 2 .And. nSalP > 0 .And. nSalN = 0 .And. (cChv__ == ARQTRB->PB_FILIAL + ARQTRB->PB_MAT)
	
			If ARQTRB->PB_PD == cVrbC
			  	nSalP	:= ARQTRB->PB_HORAS
			EndIf
			                         
			If ARQTRB->PB_PD == cVrbD
				nSalN	:= ARQTRB->PB_HORAS
			EndIf    
				
			If nSalP > nSalN
				nSalF 	:= Round((nSalP - nSalN),2)
				cPd__   := cVrbC
			EndIf
				
			If nSalN > nSalP
				nSalF 	:= Round((nSalN - nSalP),2)
				cPd__   := cVrbD
			EndIf
			
			If nSalP > 0 .And. nSalN > 0             
				aADd(_aSpB,{ARQTRB->PB_FILIAL, ARQTRB->PB_MAT, "ARQTRB->PB_CC",cPd__,nSalF, ARQTRB->PB_DATA})			
			EndIf

			nSalP	:= 0 
			nSalN	:= 0
			nSalF	:= 0
			nn		:= 0   
			
		ElseIf nn == 2 .And. nSalP = 0 .And. nSalN > 0 .And. (cChv__ <> ARQTRB->PB_FILIAL + ARQTRB->PB_MAT)  		    			

			nSalP	:= 0 
			nSalN	:= 0
			nSalF	:= 0
			nn		:= 1   
			lPl__	:= .T.
			
			If ARQTRB->PB_PD == cVrbC
			  	nSalP	:= ARQTRB->PB_HORAS
			EndIf
			                         
			If ARQTRB->PB_PD == cVrbD
				nSalN	:= ARQTRB->PB_HORAS
			EndIf   
		
		ElseIf nn == 2 .And. (cChv__ <> ARQTRB->PB_FILIAL + ARQTRB->PB_MAT)

			nn		:= 1  
			nSalP	:= 0 
			nSalN	:= 0
			nSalF	:= 0
			
		EndIf
		
		If nn == 1 .And. !lPl__
		
			If ARQTRB->PB_PD == cVrbC
			  	nSalP	:= ARQTRB->PB_HORAS
			EndIf
			                         
			If ARQTRB->PB_PD == cVrbD
				nSalN	:= ARQTRB->PB_HORAS
			EndIf   
			
		Endif

nn++
cChv__ := (ARQTRB->PB_FILIAL + ARQTRB->PB_MAT)
ARQTRB->(dbSkip())   
EndDo          

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
	dbCloseArea()
EndIf 

If Len(_aSpB) > 0 
	fGrvSpB__()
EndIf

Return
               
Static Function fGrvSpB__()               

Local xnx		:= 0 
Local cUpd__    := ""  
Local cFil__	:= ""
Local cMat__	:= ""
Local cDta__	:= ""
Local cCc__		:= ""
Local cPd_		:= ""
Local nHrs		:= 0
                                                                                  
DBSelectArea("SPB")   
dbSetOrder(1)
dbGoTop()    

For xnx := 1 To Len(_aSpB)
               
	cFil__			:= ""
	cMat__			:= ""
	cDta__			:= ""
	cCc__			:= ""
	cPd_			:= ""
	nHrs			:= 0
	
	cFil__	:= _aSpB[xnx,1]
	cMat__	:= _aSpB[xnx,2]
	cCc__	:= AllTrim(GetAdvFVal( "SRA", "RA_CC" , cFil__ + cMat__,1 )) //_aSpB[xnx,3]
	cPd_	:= _aSpB[xnx,4]	
	nHrs	:= _aSpB[xnx,5]	
	cDta__	:= _aSpB[xnx,6]		                   
		
	cUpd__	:= ""			
	cUpd__	:= "UPDATE " + RETSQLNAME("SPB") + " SET D_E_L_E_T_ = '*' "
	cUpd__	+= "WHERE PB_FILIAL = '" + cFil__ + "' "
	cUpd__	+= "AND PB_MAT = '" + cMat__ + "' "  
	cUpd__  += "AND (PB_PD = '" + cVrbC + "' OR PB_PD = '" + cVrbD + "') "
	cUpd__  += "AND PB_DATA = '" + cDta_ + "' "	
	cUpd__  += "AND PB_XABH <> 'S' " 
    cUpd__  += "AND D_E_L_E_T_ <> '*' "
	TcSqlExec(cUpd__)  			
       
	If !(SPB->(dbSeek(cFil__+cMat__+cPd_+cCc__))) //PB_FILIAL+PB_MAT+PB_PD+PB_CC+PB_DEPTO+PB_POSTO+PB_CODFUNC
				
		SPB->(RecLock("SPB",.T.))
                                                                                         
			SPB->PB_FILIAL	:= cFil__
			SPB->PB_MAT     := cMat__
			SPB->PB_DATA    := StoD(cDta__)
			SPB->PB_CC 		:= cCc__
			SPB->PB_PD 		:= cPd_			
			SPB->PB_HORAS 	:= nHrs
			SPB->PB_TIPO1 	:= "H"
			SPB->PB_TIPO2 	:= "G"			
			SPB->PB_XABH 	:= "S"
                                                                        
		SPB->(MsUnLock())
			
	EndIf  
                                                                                       
Next 

SPB->(dbCloseArea())   

cUpd__	:= ""			
cUpd__	:= "UPDATE " + RETSQLNAME("SPB") + " SET D_E_L_E_T_ = '*' "
cUpd__	+= "WHERE PB_PD = '' OR PB_HORAS = 0 "  
cUpd__  += "AND D_E_L_E_T_ <> '*' "	
TcSqlExec(cUpd__) 
Return

//* AJUSATNDO GRUPO DE PERGUNTAS *//
Static Function AjustaSx1(_aPerg)

Local _n,_aCampos,_nLimite,_x

DbSelectArea("SX1")
DbSetOrder(1)

_aCampos := DbStruct()
_nLimite := Iif(Len(_aPerg[1])<Len(_aCampos), Len(_aPerg[1]), Len(_aCampos))

FOR _n:=1 TO Len(_aPerg)

	IF !DbSeek(_aPerg[_n, 1] + _aPerg[_n, 2], .f.)
		RecLock("SX1", .T.)
			FOR _x:=1 TO _nLimite
				FieldPut(FieldPos(_aCampos[_x, 1]), _aPerg[_n, _x])
			NEXT
		MsUnlock()
	ENDIF  
	
NEXT

RETURN
