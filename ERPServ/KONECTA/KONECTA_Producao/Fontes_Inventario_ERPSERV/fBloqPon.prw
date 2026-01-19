#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"

*-------------------------------------------------------------------------------------------------------------------------------*
// FONTE RESPONSAVEL POR BLOQUEAR ACESSOS AS ROTINAS (MARCACOES E APONTAMENTOS) PARA EVITAR MANUTENCAO APOS INTEGRACAO DOS RESULATDOS COM A FOLHA //
*-------------------------------------------------------------------------------------------------------------------------------*

User Function fBlqMarc_()

Local dPpIni 	
Local dPpFim
Local dPaIni
Local dPaFim      
Local cPer_		:= GetMv("MV_PONMES") 
Local cxUsers_	:= GetMv("MV_XBLOQPO")  
Local dPerIni	
Local dPerFim      
Local cQry		:= ""      
Local lOk__		:= .F.    
Local nHora		:= Val(Substr(Time(),1,2)) 

If (__cUserId) $ cxUsers_  
	lRh__ := .T.
EndIf

dPerIni	:= CtoD(SubsTr(cPer_,7,2) + "/" +  SubsTr(cPer_,5,2) + "/" +SubsTr(cPer_,1,4))
dPerFim	:= CtoD(SubsTr(cPer_,16,2) + "/" +  SubsTr(cPer_,14,2) + "/"+ SubsTr(cPer_,10,4))   

cQry := "SELECT * FROM " + RETSQLNAME("SZ2")
cQry += " WHERE D_E_L_E_T_ <> '*' "
cQry += " AND Z2_PPINI = '" + DTOS(dPerIni) + "' AND Z2_PPFIM = '" + DTOS(dPerFim) + "' "  
cQry += " AND Z2_FIL = '" + cFilAnt + "' "
cQry := CHANGEQUERY(cQry)     

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf 

TcQuery cQry New alias "SZNEW"

DbSelectArea("SZNEW")
While SZNEW->(!eof())
    
    lOk__	:= .F.
    
	*-----------------*
	//PERIODO DE PONTO //
	*-----------------*
	dPpIni 	:= STOD(SZNEW->Z2_PPINI)
	dPpFim	:= STOD(SZNEW->Z2_PPFIM)
	
	*----------------------*
	//PERIODO DE APONTAMENTO //
	*----------------------*
	dPaIni	:= STOD(SZNEW->Z2_PAINI)
	If lRh__
		dPaFim	:= STOD(SZNEW->Z2_PAFIMRH)
	Else
		dPaFim	:= STOD(SZNEW->Z2_PAFIM)
	EndIf
	
	
    If (dDataBase >= dPpIni .And. dDataBase <= dPpFim) .And. SZNEW->Z2_STATUS == "1"  .And. Date() <= dPaFim  
    	lOk__	:= .T.
    	
    	If Date() = dPaFim  .And. nHora > SZNEW->Z2_HORA
	    	lOk__	:= .F.
	    EndIf
	    
	EndIf
	
	If (dDataBase > dPpFim)
    	lOk__	:= .T.
	EndIf  
		

SZNEW->(dbSkip()) 
EndDo 

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf    

If lOk__     
	*------------------------*
	//ROTINA PADRAO - MARCACOES //
	*------------------------*
 	PONA040() 	
Else
	
	MsgStop("Manutencao nao permitida, consultar marcaoes utilizando o Espelho de Ponto !")
	RETURN 
EndIf

User Function fBlqInteg_()

Local dPpIni 	
Local dPpFim
Local dPaIni
Local dPaFim      
Local cPer_		:=  GetMv("MV_PONMES") 
Local cxUsers_	:= GetMv("MV_XBLOQPO")  
Local dPerIni	
Local dPerFim      
Local cQry		:= ""      
Local lOk__		:= .F.    
Local nHora		:= Val(Substr(Time(),1,2)) 

If (__cUserId) $ cxUsers_  
	lRh__ := .T.
EndIf

dPerIni	:= CtoD(SubsTr(cPer_,7,2) + "/" +  SubsTr(cPer_,5,2) + "/" +SubsTr(cPer_,1,4))
dPerFim	:= CtoD(SubsTr(cPer_,16,2) + "/" +  SubsTr(cPer_,14,2) + "/"+ SubsTr(cPer_,10,4))   

cQry := "SELECT * FROM " + RETSQLNAME("SZ2")
cQry += " WHERE D_E_L_E_T_ <> '*' "
cQry += " AND Z2_PPINI = '" + DTOS(dPerIni) + "' AND Z2_PPFIM = '" + DTOS(dPerFim) + "' "  
cQry += " AND Z2_FIL = '" + cFilAnt + "' "
cQry := CHANGEQUERY(cQry)     

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf 

TcQuery cQry New alias "SZNEW"

DbSelectArea("SZNEW")
While SZNEW->(!eof())
    
    lOk__	:= .F.
    
	*-----------------*
	//PERIODO DE PONTO //
	*-----------------*
	dPpIni 	:= STOD(SZNEW->Z2_PPINI)
	dPpFim	:= STOD(SZNEW->Z2_PPFIM)
	
	*----------------------*
	//PERIODO DE APONTAMENTO //
	*----------------------*
	dPaIni	:= STOD(SZNEW->Z2_PAINI)
	If lRh__
		dPaFim	:= STOD(SZNEW->Z2_PAFIMRH)
	Else
		dPaFim	:= STOD(SZNEW->Z2_PAFIM)
	EndIf
	
	
    If (dDataBase >= dPpIni .And. dDataBase <= dPpFim) .And. SZNEW->Z2_STATUS == "1"  .And. Date() <= dPaFim  
    	lOk__	:= .T.
    	
    	If Date() = dPaFim  .And. nHora > SZNEW->Z2_HORA
	    	lOk__	:= .F.
	    EndIf
	    
	EndIf
	
	If (dDataBase > dPpFim)
    	lOk__	:= .T.
	EndIf  
		

SZNEW->(dbSkip()) 
EndDo 

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf    

If lOk__     
	*------------------------*
	//ROTINA PADRAO - INTEGRADOS //
	*------------------------*
 	PONA280() 	
Else
	
	MsgStop("Manutencao nao permitida, consultar marcaoes utilizando o Espelho de Ponto !")
	RETURN 
EndIf


Return 

User Function fBlqApo_()

Local dPpIni 	
Local dPpFim
Local dPaIni
Local dPaFim      
Local cPer_		:=  GetMv("MV_PONMES") 
Local cxUsers_	:= GetMv("MV_XBLOQPO")  
Local dPerIni	
Local dPerFim      
Local cQry		:= ""      
Local lOk__		:= .F.  
Local nHora		:= Val(Substr(Time(),1,2)) 

If (__cUserId) $ cxUsers_  
	lRh__ := .T.
EndIf

dPerIni	:= CtoD(SubsTr(cPer_,7,2) + "/" +  SubsTr(cPer_,5,2) + "/" +SubsTr(cPer_,1,4))
dPerFim	:= CtoD(SubsTr(cPer_,16,2) + "/" +  SubsTr(cPer_,14,2) + "/"+ SubsTr(cPer_,10,4))   

cQry := "SELECT * FROM " + RETSQLNAME("SZ2")
cQry += " WHERE D_E_L_E_T_ <> '*' "
cQry += " AND Z2_PPINI = '" + DTOS(dPerIni) + "' AND Z2_PPFIM = '" + DTOS(dPerFim) + "' "  
cQry += " AND Z2_FIL = '" + cFilAnt + "' "
cQry := CHANGEQUERY(cQry)     

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf 

TcQuery cQry New alias "SZNEW"

DbSelectArea("SZNEW")
While SZNEW->(!eof())
    
    lOk__	:= .F.
    
	*-----------------*
	//PERIODO DE PONTO //
	*-----------------*
	dPpIni 	:= STOD(SZNEW->Z2_PPINI)
	dPpFim	:= STOD(SZNEW->Z2_PPFIM)
	
	*----------------------*
	//PERIODO DE APONTAMENTO //
	*----------------------*
	dPaIni	:= STOD(SZNEW->Z2_PAINI)
	If lRh__
		dPaFim	:= STOD(SZNEW->Z2_PAFIMRH)
	Else
		dPaFim	:= STOD(SZNEW->Z2_PAFIM)
	EndIf
	
	
    If (dDataBase >= dPpIni .And. dDataBase <= dPpFim) .And. SZNEW->Z2_STATUS == "1"  .And. Date() <= dPaFim 
    	
    	lOk__	:= .T.  
    	
    	If Date() = dPaFim  .And. nHora > SZNEW->Z2_HORA
	    	lOk__	:= .F.
	    EndIf
	    
	EndIf
	
	If (dDataBase > dPpFim)
    	lOk__	:= .T.
	EndIf  
		

SZNEW->(dbSkip()) 
EndDo 

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf    

If lOk__     
	*---------------------------*
	//ROTINA PADRAO - APONTAMENTOS //
	*---------------------------*
 	PONA130() 	

Else
	
	MsgStop("Manutencao nao permitida, consultar apontamentos utilizando o Espelho de Ponto !")
	RETURN 
EndIf

Return    

User Function fBlqExce_()

Local dPpIni 	
Local dPpFim
Local dPaIni
Local dPaFim      
Local cPer_		:=  GetMv("MV_PONMES") 
Local cxUsers_	:= GetMv("MV_XBLOQPO")  
Local dPerIni	
Local dPerFim      
Local cQry		:= ""      
Local lOk__		:= .F.  
Local nHora		:= Val(Substr(Time(),1,2)) 

If (__cUserId) $ cxUsers_  
	lRh__ := .T.
EndIf

dPerIni	:= CtoD(SubsTr(cPer_,7,2) + "/" +  SubsTr(cPer_,5,2) + "/" +SubsTr(cPer_,1,4))
dPerFim	:= CtoD(SubsTr(cPer_,16,2) + "/" +  SubsTr(cPer_,14,2) + "/"+ SubsTr(cPer_,10,4))   

cQry := "SELECT * FROM " + RETSQLNAME("SZ2")
cQry += " WHERE D_E_L_E_T_ <> '*' "
cQry += " AND Z2_PPINI = '" + DTOS(dPerIni) + "' AND Z2_PPFIM = '" + DTOS(dPerFim) + "' "  
cQry += " AND Z2_FIL = '" + cFilAnt + "' "
cQry := CHANGEQUERY(cQry)     

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf 

TcQuery cQry New alias "SZNEW"

DbSelectArea("SZNEW")
While SZNEW->(!eof())
    
    lOk__	:= .F.
    
	*-----------------*
	//PERIODO DE PONTO //
	*-----------------*
	dPpIni 	:= STOD(SZNEW->Z2_PPINI)
	dPpFim	:= STOD(SZNEW->Z2_PPFIM)
	
	*----------------------*
	//PERIODO DE APONTAMENTO //
	*----------------------*
	dPaIni	:= STOD(SZNEW->Z2_PAINI)
	If lRh__
		dPaFim	:= STOD(SZNEW->Z2_PAFIMRH)
	Else
		dPaFim	:= STOD(SZNEW->Z2_PAFIM)
	EndIf
	
	
	
    If (dDataBase >= dPpIni .And. dDataBase <= dPpFim) .And. SZNEW->Z2_STATUS == "1"  .And. Date() <= dPaFim 
    	
    	lOk__	:= .T.  
    	
    	If Date() = dPaFim  .And. nHora > SZNEW->Z2_HORA
	    	lOk__	:= .F.
	    EndIf
	    
	EndIf
	
	If (dDataBase > dPpFim)
    	lOk__	:= .T.
	EndIf  
		

SZNEW->(dbSkip()) 
EndDo 

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf    

If lOk__     
	*--------------------------------------------*
	//ROTINA PADRAO - Exceções Por Funcionários //
	*--------------------------------------------*
 	PONA140() 	

Else
	
	MsgStop("Manutencao nao permitida, consultar apontamentos utilizando o Espelho de Ponto !")
	RETURN 
EndIf

Return

USER FUNCTION AXCADSZ2()
	AXCADASTRO("SZ2", "Controle de Bloqueio de Ponto") 
RETURN NIL
