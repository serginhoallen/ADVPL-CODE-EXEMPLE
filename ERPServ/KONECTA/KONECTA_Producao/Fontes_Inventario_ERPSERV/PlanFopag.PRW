#Include "rwmake.ch"
#Include "topconn.ch"

User Function xPlanFopag()

Local nOpca := 0
Local aRegs	:={},aSays := {},aButtons := {}
Local cCadastro := "Relatorio de Geracao de Dados"
cPerg := SUBSTR("3PLANFOPAG"+SPACE(10),1,10)
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando os Parametros       | 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aRegs,{cPerg,"01","Arquivo ?","","","mv_chi","C",030,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","",""})
aAdd(aRegs,{cPerg,'02','Periodo ?','','','mv_chh','N',001,0,0,'C','','mv_par02','Aberto','','','','','Fechado',"","","","","","","","",""})
aAdd(aRegs,{cPerg,'03','Competencia (MM/AAAA)','','','mv_chh','C',006,0,0,'C','','mv_par03','','','','','','',"","","","","","","","",""})

AjustaSx1(aRegs) 
Pergunte(cPerg,.F.)
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando a tela do Programa |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aSays,OemToAnsi("Relatorio de Geracao de Dados") )   
AADD(aSays,OemToAnsi("") ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamando o Programa         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


IF nOpca == 1
		Processa({|lEnd| fGer___(),"Gerando Arquivo ... "})
Endif

Return( Nil )   

Static Function fGer___()

Local nxn			:= 0
Private nPos 	    := 0 
Private cArq_		:= AllTrim(mv_par01)
Private lFec__		:= If (MV_PAR02 == 2,.T.,.F.) 
Private cComp__		:= ""
Private cxEmp 		:= ""
Private	ccxEmp  	:= cEmpAnt + "0"
Private nhrs3Ins_ := 0 
Private cCdLc__		:= ""
Private cDsLc__		:= ""
Private lFez__		:= .F.
Private oExcel 	 	:= FWMSEXCEL():NEW()  

If Len(AllTrim(mv_par03)) == 6
	cComp__		:= AllTrim(Substr(mv_par03,3,4) + Substr(mv_par03,1,2)) 
Else
	Alert("Parametros incorretos !")
	Return
EndIf

If cEmpAnt == "01"
	cxEmp := "URANET"
ElseIf cEmpAnt == "02"
	cxEmp := "KONECTA"
EndIf

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cArq_)

If At(".",Alltrim(cArq_)) > 0 
	cArq_ := Substr(cArq_,1,At(".",Alltrim(cArq_))) + "XML"
Else
	cArq_ := AllTrim(cArq_) + ".XML"
EndIF

OEXCEL:ADDWORKSHEET	("CALCULO_FOLHA") 
OEXCEL:ADDTABLE 	("CALCULO_FOLHA", "CALCULO_FOLHA") 
OEXCEL:ADDCOLUMN	("CALCULO_FOLHA", "CALCULO_FOLHA",'MATRICULA'			,1 ,1)  
OEXCEL:ADDCOLUMN	("CALCULO_FOLHA", "CALCULO_FOLHA",'FILIAL'				,1 ,1)  
OEXCEL:ADDCOLUMN	("CALCULO_FOLHA", "CALCULO_FOLHA",'EMPRESA'		   		,1 ,1)    
OEXCEL:ADDCOLUMN	("CALCULO_FOLHA", "CALCULO_FOLHA",'TIPO PROCESSAMENTO'	,1 ,1)    
OEXCEL:ADDCOLUMN	("CALCULO_FOLHA", "CALCULO_FOLHA",'COMPETENCIA'	   		,1 ,1)
OEXCEL:ADDCOLUMN	("CALCULO_FOLHA", "CALCULO_FOLHA",'COD VERBA'		  	,1 ,1) 
OEXCEL:ADDCOLUMN	("CALCULO_FOLHA", "CALCULO_FOLHA",'DESC VERBA'	  		,1 ,1) 
OEXCEL:ADDCOLUMN	("CALCULO_FOLHA", "CALCULO_FOLHA",'COD CC'		  		,1 ,1)    
OEXCEL:ADDCOLUMN	("CALCULO_FOLHA", "CALCULO_FOLHA",'QUANTIDADE'	  		,1 ,1)
OEXCEL:ADDCOLUMN	("CALCULO_FOLHA", "CALCULO_FOLHA",'VALOR'				,1 ,1)

*--------------------------*
//INICIANDO O PROCESSAMENTO //                                                                              
*--------------------------*

For nxn := 1 To 1
     
    If lFec__                                                                                   
		MsAguarde({|lEnd| _fClcFol2(@lEnd)},"Filtrando...","Selecionando Calculo da Folha...",.T.)
	Else
		MsAguarde({|lEnd| _fClcFol(@lEnd)},"Filtrando...","Selecionando Calculo da Folha...",.T.)
	EndIf	

Next

If lFez__ 

	Aviso("Feito!","Arquivo Gerado no Diretorio " + MV_PAR01,{"OK"}) 

	/*
	CRIANDO E FECHANDO O ARQUIVO XML
	*/                                              
	oExcel:ACTIVATE()
	oExcel:GETXMLFILE( cArq_ )
	

Else

	Alert("Nao existe informacao !") 
	oExcel:ACTIVATE()
	oExcel:GETXMLFILE( cArq_ )
	fErase(cArq_)
	
EndIf

Return
                                        
Static Function _fClcFol(lEnd)

Local cQry 	:= "" 

	cQry := ""
	cQry += " SELECT * FROM SRA" + ccxEmp + " A, SRV" + ccxEmp + " B, SRC" + ccxEmp + " C "
	cQry += " WHERE A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' AND C.D_E_L_E_T_ <> '*' "
	cQry += " AND A.RA_FILIAL = C.RC_FILIAL "
	cQry += " AND A.RA_MAT = C.RC_MAT "
	cQry += " AND B.RV_COD = C.RC_PD  "  
	cQry += " AND A.RA_CATFUNC <> 'A' " 	
	cQry += " AND C.RC_ROTEIR = 'FOL' "
	cQry += " AND C.RC_PERIODO = '" + cComp__ + "' "
	cQry += " ORDER BY RA_FILIAL, RC_ROTEIR, RA_MAT, RV_TIPOCOD, RV_COD"
	cQry := CHANGEQUERY(cQry)
				
	If Select("ASRAXX") > 0
	   ASRAXX->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQry New Alias "ASRAXX"
	
	DbSelectArea("ASRAXX")      
	While !Eof() 
	    
	    lFez__		:= .T.		         
		
		oExcel:ADDROW		("CALCULO_FOLHA", "CALCULO_FOLHA",{ASRAXX->RA_MAT,;
												 			   ASRAXX->RA_FILIAL,;
												 			   cxEmp,;
												 			   "FOLHA",;
												 			   Substr(cComp__,5,2) + "/" + Substr(cComp__,1,4),;
												               ASRAXX->RV_COD,; 
											                   ASRAXX->RV_DESC,; 
															   ASRAXX->RA_CC,;
												               ASRAXX->RC_HORAS,;
										                       ASRAXX->RC_VALOR})									       
	     ASRAXX->(DbSkip())
	EndDO  
   
	If Select("ASRAXX") > 0
	   ASRAXX->(DbCloseArea())
	EndIF

Return  

Static Function _fClcFol2(lEnd)

Local cQry 	:= "" 

	cQry := ""
	cQry += " SELECT * FROM SRA" + ccxEmp + " A, SRV" + ccxEmp + " B, SRD" + ccxEmp + " C "
	cQry += " WHERE A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' AND C.D_E_L_E_T_ <> '*' "
	cQry += " AND A.RA_FILIAL = C.RD_FILIAL "
	cQry += " AND A.RA_MAT = C.RD_MAT "
	cQry += " AND B.RV_COD = C.RD_PD  " 
	cQry += " AND A.RA_CATFUNC <> 'A' " 
	cQry += " AND C.RD_ROTEIR = 'FOL' "
	cQry += " AND C.RD_PERIODO = '" + cComp__ + "' "
	cQry += " ORDER BY RA_FILIAL, RD_ROTEIR, RA_MAT, RV_TIPOCOD, RV_COD"
	cQry := CHANGEQUERY(cQry)
				
	If Select("ASRAXX") > 0
	   ASRAXX->(DbCloseArea())
	EndIF                    	
	   
	tcQuery cQry New Alias "ASRAXX"
	
	DbSelectArea("ASRAXX")      
	While !Eof() 
	    
	    lFez__		:= .T.     
		
		oExcel:ADDROW		("CALCULO_FOLHA", "CALCULO_FOLHA",{ASRAXX->RA_MAT,;
												 			   ASRAXX->RA_FILIAL,;
												 			   cxEmp,;
												 			   "FOLHA",;
												 			   Substr(cComp__,5,2) + "/" + Substr(cComp__,1,4),;
												               ASRAXX->RV_COD,; 
											                   ASRAXX->RV_DESC,; 
															   ASRAXX->RA_CC,;
												               ASRAXX->RD_HORAS,;
										                       ASRAXX->RD_VALOR})									       
	     ASRAXX->(DbSkip())
	EndDO  
   
	If Select("ASRAXX") > 0
	   ASRAXX->(DbCloseArea())
	EndIF

	
Return   

Static FUNCTION AjustaSx1(_aPerg)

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
