#include "rwmake.ch"     
#include "topconn.ch"

User Function fDscVRVA()
 
Local cQry_x 	:= ""     
Local nVlrDia__ := 0  
Local cVrb		:= aCodFol[0050,1]
Local cvrbB_	:= "667"
Local nVlB__	:= 0 
Private cFil__ 	:= ""
Private cMat__ 	:= ""          
Private nDesc__ := 0   
Private nVlr___	:= 0 

//FUNCAO RESPONSAVEL POR AJUSTAR OS CAMPOS DE EMPRESA ORIGINAL - EMPRESA ATUAL
fAjEmp__()   

cFil__ := SRA->RA_FILIAL
cMat__ := SRA->RA_MAT

cQry_x := " SELECT SUM(Z4_VALTOT) VALOR FROM " + RETSQLNAME("SZ4") + " A "
cQry_x += " WHERE A.Z4_FILIAL = '" + cFil__ + "' "
cQry_x += " AND A.Z4_MAT = '" + cMat__ + "' "
cQry_x += " AND A.Z4_UTILDE >= '" + (CANOMES + "01") + "' AND Z4_UTILATE <= '" + (CANOMES + "31") + "' "    
cQry_x += " AND A.Z4_TIPO IN ('1','3') "   //1=Oficial; 2=Simulado; 3=Reembolso;
cQry_x += " AND A.Z4_VALTOT > 0 "
cQry_x += " AND A.D_E_L_E_T_ <> '*' "
cQry_x := CHANGEQUERY(cQry_x)     

If Select("SZLNEW") > 0
   DbSelectArea("SZLNEW")
   DbClosearea()
EndIf

TcQuery cQry_x New alias "SZLNEW"

While SZLNEW->(!eof())  
	
	//GARANTINDO A EXECUCAO SOMENTE EXISTINDO VALOR NA CONSULTA
    If SZLNEW->VALOR > 0 
		
		nVlr___ := 0
		nDesc__ := 0 
		nVlB__	:= 0 
		
		//KONECTA - REGRA PADRAO - BASICA	
		If cEmpAnt == "02" 
			nDesc__	:= Round((SZLNEW->VALOR * 0.10),2)
		EndIf  
		       
		
		//URANET - REGRA PADRAO - BASICA	
		If cEmpAnt == "01" 
			/*
			If SRA->RA_XHRSDIA <= 6.20  
				nDesc__	:= 2.92
			ElseIf SRA->RA_XHRSDIA > 6.20  
				nDesc__	:= 4.94  
			EndIf   
			*/
			nVlr___ :=  getAdvFVal("SR6","R6_VLRVR",xFilial("SR6")+SRA->RA_TNOTRAB,1,0)
			If nVlr___ == 18.62
				nDesc__	:= 6.92
			ElseIf nVlr___ == 11.50
				nDesc__	:= 4.94	
			ElseIf nVlr___ == 8.34
				nDesc__	:= 2.92	   
			EndIf
		EndIf  

        //INICIANDO O TRATAMENTO DAS EXCECOES DOS DESCONTOS
         
		If SRA->RA_XEMPOR == "01" .And. cEmpAnt == "02" .And. SRA->RA_ADMISSA < CTOD("01/01/2021")  
			//FUNCAO PARA BUSCAR O VALOR DO VR QUE O FUNCIONARIO RECEBIA NA EMPRESA ORIGINAL(URANET)
			nVlrDia__ := fBVlr__(cFil__,cMat__,SRA->RA_XEMPOR,SRA->RA_XEMPAT )    
			
			If nVlrDia__ == 0 					
				nDesc__	:= Round((SZLNEW->VALOR * 0.10),2)
			ElseIf nVlrDia__ == 8.34
				nDesc__	:= 2.92
			ElseIf nVlrDia__ == 11.50
				nDesc__	:= 4.94
			ElseIf nVlrDia__ == 18.62
				nDesc__	:= 6.92
			EndIf							
			
		EndIf
	                 
		If cEmpAnt == "01" .And. SRA->RA_ADMISSA >= CTOD("13/10/2020") 
			nDesc__	:= Round((SZLNEW->VALOR * 0.10),2)
		EndIf  
		
		If cEmpAnt == "01" .And. SRA->RA_XEMPOR == "02" .and. SRA->RA_ADMISSA < CTOD("13/10/2020") 
			nDesc__	:= Round((SZLNEW->VALOR * 0.10),2)
		EndIf
	
		//GERANDO A VERBA DE DESCONTO
		iF nDesc__
			FGeraVerba(cVrb,Round(nDesc__,2),,,,,,,,,.T.)
			
			nVlB__	:= 0 
			nVlB__	:= Round((SZLNEW->VALOR - nDesc__),2)
			FGeraVerba(cvrbB_,Round(nVlB__,2),,,,,,,,,.T.)
		EndIf  
		
	EndIf	
	SZLNEW->(dbSkip()) 
EndDo 

If Select("SZLNEW") > 0
   DbSelectArea("SZLNEW")
   DbClosearea()
EndIf   

Return

*---------------------------------*
//AJUSTANDO CAMPOS DE EMPRESAS  //
*---------------------------------*
Static Function fAjEmp__()        

Local cUpdx__	:= ""

cUpdx__	:= "UPDATE " + RETSQLNAME("SRA") + " SET RA_XEMPAT = '" + cEmpAnt + "' WHERE D_E_L_E_T_ <> '*' AND RA_DEMISSA = '' "
TcSqlExec(cUpdx__)

Return 

*--------------------------------------*
//VALOR DE VR USADO NA EMPRESA ORIGEM //
*--------------------------------------*
Static Function fBVlr__(cFil__,cMat__,xEmpOri,xEmpAtu)

Local Filx 		:= cFil__
Local Matx		:= cMat__
Local EmpOx		:= xEmpOri 
Local EmpAx		:= xEmpAtu 
Local cQry_  	:= "" 
Local nVlrOld   := 0   

cQry_ := ""
cQry_ += " SELECT RE_FILIALD, RE_MATD FROM SRE010 WHERE D_E_L_E_T_ <> '*' AND RE_EMPP ='"  + EmpAx +  "' AND RE_EMPD <> RE_EMPP AND RE_FILIALP = '" + Filx + "' AND RE_MATP = '" + Matx + "' "
cQry_ := CHANGEQUERY(cQry_)                  
	                                   
If Select("XSREX") > 0
	dbSelectArea("XSREX")
    dbCloseArea()
EndIf
	
TCQUERY cQry_ NEW ALIAS "XSREX" 

Filx := ""
Matx := ""
	                                                                   
DBSelectArea("XSREX") 
dbGoTop()          
While !XSREX->(EOF()) 
       
		Filx	:= AllTrim(XSREX->RE_FILIALD)
		Matx	:= AllTrim(XSREX->RE_MATD)
	
	XSREX->(dbSkip()) 
EndDo
			
If Select("XSREX") > 0 
	dbSelectArea("XSREX")
    dbCloseArea()
EndIf  

If !Empty(Filx) .And. !Empty(Matx) 
	cQry_ := ""
	cQry_ += " SELECT MAX(Z4_UTILATE) DTA_OLD, Z4_VALUNIT VLR_OLD FROM SZ4" + EmpOx + "0 WHERE D_E_L_E_T_ <> '*' AND Z4_FILIAL = '" + Filx + "' AND Z4_MAT = '" + Matx + "' GROUP BY Z4_VALUNIT "
	cQry_ := CHANGEQUERY(cQry_)                  
		                                   
	If Select("XSZ4X") > 0
		dbSelectArea("XSZ4X")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "XSZ4X" 
		                                                                   
	DBSelectArea("XSZ4X") 
	dbGoTop()          
	While !XSZ4X->(EOF()) 
	     
			nVlrOld := XSZ4X->VLR_OLD
		
		XSZ4X->(dbSkip()) 
	EndDo
				
	If Select("XSZ4X") > 0 
		dbSelectArea("XSZ4X")
	    dbCloseArea()
	EndIf  
EndIf

Return(nVlrOld)
