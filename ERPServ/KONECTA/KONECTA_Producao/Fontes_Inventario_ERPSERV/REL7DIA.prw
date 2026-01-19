#include "rwmake.ch"      
#include "topconn.ch"

User Function REL7DIA()

Local nOpca := 0
Local aRegs	:={}
Local cPerg := SUBSTR(("1REL7DIAX" + SPACE(10)),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia

Private lAbortPrint := .F.
Private cFilSRA   := ""
	
	cCadastro := OemToAnsi("Conferencia do 7 Dia Trabalhado") 

	Aadd(aRegs,{cPerg,"01","Filial        ?","","","mv_cha","C",002,0,0,"G","","mv_par01","          ","","","","","           ","","","","","","","","","","","","","","","","","","","SM0"})
	aAdd(aRegs,{cPerg,"02","Data Inicial  ?","","","mv_chl","D",008,0,0,"G","","mv_par02","          ","","","","","           ","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs,{cPerg,"03","Data Final    ?","","","mv_chl","D",008,0,0,"G","","mv_par03","          ","","","","","           ","","","","","","","","","","","","","","","","","","",""})
	Aadd(aRegs,{cPerg,"04","Periodo       ?","","","mv_chg","N",001,0,0,"C","","mv_par04","1 - Aberto","","","","","2 - Fechado","","","","","","","","","","","","","","","","","","",""})
	
	AjustaSx1(aRegs)
	
	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("Conferencia do 7 Dia Trabalhado") )  
		
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
	FormBatch( cCadastro, aSays, aButtons )
			
	If nOpca == 1
		Processa({|lEnd| GeraArq__(),"Processando ..."}) 
	Endif	

Return Nil

*------------------------------------------------*
//INICIANDO A GERACAO DO ARQUIVO - ANALITICO    //
*------------------------------------------------*
Static Function GeraArq__()

Private cQry_ 		:= ""          
Private cPatch		:= "C:\TEMP\REL_7DIA.XML"
Private dDtaD_		:= DtoS(mv_par02)
Private dDtaA_		:= DtoS(mv_par03)
Private cFilDe__	:= AllTrim(mv_par01)
Private aDds__ 		:= {}   
Private cPer__		:= AllTrim(Str(mv_par04))
    
	If cPer__ == "1"

		MsAguarde({|lEnd| fSql__(@lEnd)},"7DiaTrab!","Carregando Informacoes...",.T.)  

	ElseIf cPer__ == "2"

		MsAguarde({|lEnd| fSql2__(@lEnd)},"7DiaTrab!","Carregando Informacoes...",.T.)  
	
	EndIf
	
	If Len(aDds__) > 0 
	
		MsAguarde({|lEnd| fGrv__(@lEnd)},"7DiaTrab!","Gerando XML...",.T.) 
		Aviso("Gerado","Arquivo XML gerado no Diretorio C:\TEMP\",{"Ok"})
		
	EndIf

Return

*----------------*
//FILTRANDO DADOS //
*----------------*
Static Function fSql__(lEnd)

Local dDtaX		:= CtoD("//") 
Local dDtaY		:= CtoD("//") 
Local nVz		:= 0 
Local nPos		:= 0 
Local cChv		:= ""  
Local l7Dia		:= .F.  
Local nDias		:= 1
	
	/*
	REALIZANDO A CONSULTA - SCRIPT SQL 
	*/
	cQry_ := ""
	cQry_ := "SELECT  A.P8_FILIAL, A.P8_MAT,B.RA_NOME, b.RA_XAREA, A.P8_DATAAPO, B.RA_CODFUNC,D.RJ_DESC, B.RA_CC, C.CTT_DESC01 "
	cQry_ += " FROM " + RETSQLNAME("SP8") + " A, " + RETSQLNAME("SRA") + " B, " + RETSQLNAME("CTT") + " C, " + RETSQLNAME("SRJ") + " D "
	cQry_ += " WHERE A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' AND C.D_E_L_E_T_ <> '*' AND D.D_E_L_E_T_ <> '*' "
	If !Empty(cFilDe__)
		cQry_ += " AND A.P8_FILIAL = '" + cFilDe__ + "' "
	EndIf
	cQry_ += " AND A.P8_DATAAPO >= '" + dDtaD_ + "' AND A.P8_DATAAPO <= '" + dDtaA_ + "' "
	cQry_ += " AND A.P8_TPMCREP = '' " 
	cQry_ += " AND A.P8_FILIAL = B.RA_FILIAL "
	cQry_ += " AND A.P8_MAT = B.RA_MAT "
	cQry_ += " AND B.RA_FILIAL = C.CTT_FILIAL "
	cQry_ += " AND B.RA_CC = C.CTT_CUSTO "
	cQry_ += " AND B.RA_CODFUNC = D.RJ_FUNCAO "  
	cQry_ += " GROUP BY  A.P8_FILIAL,A.P8_MAT,B.RA_NOME, b.RA_XAREA, A.P8_DATAAPO,B.RA_CODFUNC,D.RJ_DESC,B.RA_CC,C.CTT_DESC01 "
	cQry_ += " ORDER BY A.P8_FILIAL,A.P8_MAT,A.P8_DATAAPO "
	cQry_ := CHANGEQUERY(cQry_)                  
		                                   
	If Select("VRB_1") > 0
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "VRB_1" 
		                                                                   
	DBSelectArea("VRB_1") 
	dbGoTop()          
	While !VRB_1->(EOF()) 		
	    
	    dDtaX 	:= StoD(VRB_1->P8_DATAAPO)	
	    
	   	If nvz > 0 .And. cChv == (VRB_1->P8_FILIAL+VRB_1->P8_MAT)  
	   	
	   		If (dDtaY + 1) == dDtaX
	   			nDias++ 
	   		Else
	   			nDias 	:= 1
	   		EndIf 
	   		
	   		If nDias >= 8
	   			l7Dia := .T.
	   		EndIf	   	
	   
	   	ElseIf nvz > 0 .And. cChv <> (VRB_1->P8_FILIAL+VRB_1->P8_MAT) 
	   	     
	   		nDias 	:= 1
	   		dDtaY	:= CtoD("//")
	   	
		EndIf
	   
		If l7Dia
		
			nDias	:= 1
	   		l7Dia 	:= .F.								     
		    nPos	:= 0 
		    dDtaY 	:= CTOD("//")
		    
		    If (nPos:=Ascan(aDds__,{|x| x[1]+x[2] == cChv})) == 0
		    
				aAdD(aDds__,{	VRB_1->P8_FILIAL,;
								VRB_1->P8_MAT,;
								VRB_1->RA_NOME,;
								VRB_1->RA_CC,;
								VRB_1->CTT_DESC01,;
								VRB_1->RA_CODFUNC,;
								VRB_1->RJ_DESC,;
								STOD(VRB_1->P8_DATAAPO),;
								CTOD("//"),;
								CTOD("//"),;
								VRB_1->RA_XAREA}) 
			Else
				If Empty(aDds__[nPos,9])
					aDds__[nPos,9] := STOD(VRB_1->P8_DATAAPO)
				Else
					aDds__[nPos,10] := STOD(VRB_1->P8_DATAAPO)
				EndIf 
			
			EndIf
	   
	   Else		
		dDtaY 	:= StoD(VRB_1->P8_DATAAPO)	
	   EndIf 
	   
		cChv 	:= (VRB_1->P8_FILIAL+VRB_1->P8_MAT)				
		nVz++			
		VRB_1->(dbSkip())     	
	EndDo
				
	If Select("VRB_1") > 0 
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf 	          
	               

Return 

Static Function fSql2__(lEnd)

Local dDtaX		:= CtoD("//") 
Local dDtaY		:= CtoD("//") 
Local nVz		:= 0 
Local nPos		:= 0 
Local cChv		:= ""  
Local l7Dia		:= .F.  
Local nDias		:= 1
	
	/*
	REALIZANDO A CONSULTA - SCRIPT SQL 
	*/
	cQry_ := ""
	cQry_ := "SELECT  A.PG_FILIAL, A.PG_MAT,B.RA_NOME, B.RA_XAREA, A.PG_DATAAPO, B.RA_CODFUNC,D.RJ_DESC, B.RA_CC, C.CTT_DESC01 "
	cQry_ += " FROM " + RETSQLNAME("SPG") + " A, " + RETSQLNAME("SRA") + " B, " + RETSQLNAME("CTT") + " C, " + RETSQLNAME("SRJ") + " D "
	cQry_ += " WHERE A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' AND C.D_E_L_E_T_ <> '*' AND D.D_E_L_E_T_ <> '*' "
	If !Empty(cFilDe__)
		cQry_ += " AND A.PG_FILIAL = '" + cFilDe__ + "' "
	EndIf
	cQry_ += " AND A.PG_DATAAPO >= '" + dDtaD_ + "' AND A.PG_DATAAPO <= '" + dDtaA_ + "' "
	cQry_ += " AND A.PG_TPMCREP = '' " 
	cQry_ += " AND A.PG_FILIAL = B.RA_FILIAL "
	cQry_ += " AND A.PG_MAT = B.RA_MAT "
	cQry_ += " AND B.RA_FILIAL = C.CTT_FILIAL "
	cQry_ += " AND B.RA_CC = C.CTT_CUSTO "
	cQry_ += " AND B.RA_CODFUNC = D.RJ_FUNCAO "  
	cQry_ += " GROUP BY  A.PG_FILIAL,A.PG_MAT,B.RA_NOME, B.RA_XAREA, A.PG_DATAAPO,B.RA_CODFUNC,D.RJ_DESC,B.RA_CC,C.CTT_DESC01 "
	cQry_ += " ORDER BY A.PG_FILIAL,A.PG_MAT,A.PG_DATAAPO "
	cQry_ := CHANGEQUERY(cQry_)                  
		                                   
	If Select("VRB_1") > 0
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "VRB_1" 
		                                                                   
	DBSelectArea("VRB_1") 
	dbGoTop()          
	While !VRB_1->(EOF()) 		
	    
	    dDtaX 	:= StoD(VRB_1->PG_DATAAPO)	
	    
	   	If nvz > 0 .And. cChv == (VRB_1->PG_FILIAL+VRB_1->PG_MAT)  
	   	
	   		If (dDtaY + 1) == dDtaX
	   			nDias++ 
	   		Else
	   			nDias 	:= 1
	   		EndIf 
	   		
	   		If nDias >= 8
	   			l7Dia := .T.
	   		EndIf	   	
	   
	   	ElseIf nvz > 0 .And. cChv <> (VRB_1->PG_FILIAL+VRB_1->PG_MAT) 
	   	     
	   		nDias 	:= 1
	   		dDtaY	:= CtoD("//")
	   	
		EndIf
	   
		If l7Dia
		
			nDias	:= 1
	   		l7Dia 	:= .F.								     
		    nPos	:= 0 
		    dDtaY 	:= CTOD("//")
		    
		    If (nPos:=Ascan(aDds__,{|x| x[1]+x[2] == cChv})) == 0
		    
				aAdD(aDds__,{	VRB_1->PG_FILIAL,;
								VRB_1->PG_MAT,;
								VRB_1->RA_NOME,;
								VRB_1->RA_CC,;
								VRB_1->CTT_DESC01,;
								VRB_1->RA_CODFUNC,;
								VRB_1->RJ_DESC,;
								STOD(VRB_1->PG_DATAAPO),;
								CTOD("//"),;
								CTOD("//"),;
								VRB_1->RA_XAREA}) 
			Else
				If Empty(aDds__[nPos,9])
					aDds__[nPos,9] := STOD(VRB_1->PG_DATAAPO)
				Else
					aDds__[nPos,10] := STOD(VRB_1->PG_DATAAPO)
				EndIf 
			
			EndIf
	   
	   Else		
		dDtaY 	:= StoD(VRB_1->PG_DATAAPO)	
	   EndIf 
	   
		cChv 	:= (VRB_1->PG_FILIAL+VRB_1->PG_MAT)				
		nVz++			
		VRB_1->(dbSkip())     	
	EndDo
				
	If Select("VRB_1") > 0 
		dbSelectArea("VRB_1")
	    dbCloseArea()
	EndIf 	          
	               

Return 

*---------------------------*
//GRAVANDO INFORMACOES NO XML //
*---------------------------*
Static Function fGrv__(lEnd)

Local xArea01 	:= GetArea()
Local oExcel 	:= FWMSEXCEL():NEW()                                                               
Local nxn		:= 0 
Local cArea_    := ""

fErase(cPatch)

If At(".",Alltrim(cPatch)) > 0 
	cPatch := Substr(cPatch,1,At(".",Alltrim(cPatch))) + "XML"
Else
	cPatch := AllTrim(cPatch) + ".XML"
EndIF

oExcel:ADDWORKSHEET	("7DiaTrab") 
oExcel:ADDTABLE 	("7DiaTrab", "Analítico")
oExcel:ADDCOLUMN	("7DiaTrab", "Analítico",'Filial'		,1,1)
oExcel:ADDCOLUMN	("7DiaTrab", "Analítico",'Matricula'	,1,1)
oExcel:ADDCOLUMN	("7DiaTrab", "Analítico",'Nome' 		,1,1)
oExcel:ADDCOLUMN	("7DiaTrab", "Analítico",'Area' 		,1,1)
oExcel:ADDCOLUMN	("7DiaTrab", "Analítico",'Cod CC'		,1,1)
oExcel:ADDCOLUMN	("7DiaTrab", "Analítico",'Desc CC'		,1,1)
oExcel:ADDCOLUMN	("7DiaTrab", "Analítico",'Cod Funcao'	,1,1)
oExcel:ADDCOLUMN	("7DiaTrab", "Analítico",'Desc Funcao'	,1,1)
oExcel:ADDCOLUMN	("7DiaTrab", "Analítico",'1 Periodo'	,1,1)
oExcel:ADDCOLUMN	("7DiaTrab", "Analítico",'2 Periodo'	,1,1)
oExcel:ADDCOLUMN	("7DiaTrab", "Analítico",'3 Periodo'	,1,1)


aSort( aDds__ , , , { |x,y| x[1]+X[2] < y[1]+Y[2] } )

For nxn := 1 To Len(aDds__)		

	cArea_  := ""

	If AllTrim(aDds__[nxn,11]) == "1"
		cArea_  := "RH"
	ElseIf AllTrim(aDds__[nxn,11]) == "2"
		cArea_  := "OPE"
	ElseIf AllTrim(aDds__[nxn,11]) == "3"
		cArea_  := "PLAN"
	ElseIf AllTrim(aDds__[nxn,11]) == "4"
		cArea_  := "TEC"
	ElseIf AllTrim(aDds__[nxn,11]) == "5"
		cArea_  := "DIR"
	ElseIf AllTrim(aDds__[nxn,11]) == "6"
		cArea_  := "QUALI"
	ElseIf AllTrim(aDds__[nxn,11]) == "7"
		cArea_  := "TREINA"
	ElseIf AllTrim(aDds__[nxn,11]) == "8"
		cArea_  := "APREN"
	ElseIf AllTrim(aDds__[nxn,11]) == "9"
		cArea_  := "FIN"
	ElseIf AllTrim(aDds__[nxn,11]) == "10"
		cArea_  := "CAC"
	ElseIf AllTrim(aDds__[nxn,11]) == "11"
		cArea_  := "MASSO"
	ElseIf AllTrim(aDds__[nxn,11]) == "12"
		cArea_  := "DESENV"
	ElseIf AllTrim(aDds__[nxn,11]) == "13"
		cArea_  := "COMERC"
	ElseIf AllTrim(aDds__[nxn,11]) == "14"
		cArea_  := "ESTAG"
	ElseIf AllTrim(aDds__[nxn,11]) == "15"
		cArea_  := "COMPR"
	ElseIf AllTrim(aDds__[nxn,11]) == "16"
		cArea_  := "JUR"
	ElseIf AllTrim(aDds__[nxn,11]) == "17"
		cArea_  := "ACE"
	EndIf

	oExcel:ADDROW		("7DiaTrab", "Analítico",{ aDds__[nxn,1],;
												  aDds__[nxn,2],;
												  aDds__[nxn,3],;
												  cArea_,;
	                                              aDds__[nxn,4],;
												  aDds__[nxn,5],; 
												  aDds__[nxn,6],;
												  aDds__[nxn,7],;
												  aDds__[nxn,8],;
												  aDds__[nxn,9],;
												  aDds__[nxn,10]})

Next

//CRIANDO E FECHANDO O ARQUIVO XML
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPatch )
oExcel := FreeObj(oExcel) 
	
RestArea(xArea01)
Return 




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
