#include "rwmake.ch"
#Include "TOPCONN.CH"

User Function fComplEnc()

Local aArea 	:= GetArea()
Local nValCmp_ 	:= 0
Local lVrbSal_	:= .F.                 	
Local lVrbIrF_  := .F.
Local lVrbIr13  := .F.
Local nBsIn_	:= 0
Local nBsIr_	:= 0   
Local nBsIr13_	:= 0 
Local nBsIrFe_	:= 0
Local lCmpl__	:= .F.
Local lFol__	:= .F.
Local lResc__	:= .F.

If c__Roteiro == "FOL"

	fCarVrbI_()
	fCarVrbIR_()
	
ElseIf 	c__Roteiro == "RES"

	fRescVrbI_()
	fRescVrbR_()

EndIf

RestArea(aArea)
Return

*---------------------------------------------------------------*
//FUNCAO -> CARREGANDO VALORES NO MNEUMONICO (MV_XVRBS) - INSS //
*---------------------------------------------------------------*
Static Function fCarVrbI_()

Local _aArea 	:= GetArea()
Local nVxl_P	:= 0	//VALOR DE PROVENTOS 
Local nVxl_D	:= 0 	//VALOR DE DESCONTOS
Local nVxl_C	:= 0	//VALOR DE COMPLEMENTO
Local nx 		:= 0 
Local cCodx_	:= ""
Local nPos		:= 0 

For nx := 1 To Len(Apd)

	//CONDICAO PARA GARANTIR QUE A VERBA DELETADA NAO SEJA SOMADA
	If Apd[nx,9] <> "D"
	
		cCodx_ := Apd[nx,1]
		
			If (nPos := Ascan(M_XVRBS, { |x| cCodx_ = X[1] .And. X[2] == "S" .And. X[4] == "1" })) > 0 //VERBA DE PROVENTO
				nVxl_P += Apd[nx,5]
			EndIf
			
			If (nPos := Ascan(M_XVRBS, { |x| cCodx_ = X[1] .And. X[2] == "S" .And. X[4] == "2" })) > 0 //VERBA DE DESCONTO
				nVxl_D += Apd[nx,5]
			EndIf
	EndIf
		
Next

// ANALISANDO SE DEVERA SER GERADO O VALOR DE COMPLEMENTO DE BASE DE INSS
If nVxl_D > nVxl_P
	nVxl_C := (nVxl_D - nVxl_P) 
	
	If nVxl_C > 0 
		FGeraVerba("821",Round(nVxl_C,2),,,,,,,,,.T.) //821
	EndIf
EndIf

RestArea(_aArea)
Return

*-------------------------------------------------------------*
//FUNCAO -> CARREGANDO VALORES NO MNEUMONICO (MV_XVRBS) - IR //
*-------------------------------------------------------------*

Static Function fCarVrbIR_()

Local _aArea 	:= GetArea()
Local nIRVxl_P	:= 0	//VALOR DE PROVENTOS 
Local nIRVxl_D	:= 0 	//VALOR DE DESCONTOS
Local nIRVxl_C	:= 0	//VALOR DE COMPLEMENTO   
Local nIRVxl_C13:= 0	//VALOR DE COMPLEMENTO
Local nxn 		:= 0 
Local cCodx_	:= ""
Local nPos		:= 0      
Local nVlrBS__	:= 0 
Local nIRVxl_P13:= 0
Local nIRVxl_D13:= 0 
//Local lIRNormal_	:= If(fBuscApd("704") > 0, .T.,.F.)  
//Local lIFerias_		:= If(fBuscApd("705") > 0, .T.,.F.)  
//Local lIR13s_  		:= If(fBuscApd("706") > 0, .T.,.F.)


For nxn := 1 To Len(Apd)

	If Apd[nxn,9] <> "D"
	
		cCodx_ := Apd[nxn,1]    
		
			If cCodx_ $ ('704/705/711/712')
				nVlrBS__ += Apd[nxn,5]
			EndIf
		

			If !(cCodx_== "434" .And. Apd[nxn,7] == 'K')
	        
				If (nPos := Ascan(M_XVRBS, { |x| cCodx_ = X[1] .And. X[3] == "S" .And. X[4] == "1" })) > 0 //VERBA DE PROVENTO
					nIRVxl_P += Apd[nxn,5]
				EndIf
				
				If (nPos := Ascan(M_XVRBS, { |x| cCodx_ = X[1] .And. X[3] == "S" .And. X[4] == "2" })) > 0 //VERBA DE DESCONTO
					nIRVxl_D += Apd[nxn,5]
				EndIf  
					
			EndIf
			
	EndIf
		
Next 

If nVlrBS__ > 0 

	If nVlrBS__ >  nIRVxl_P
	   	
		If nIRVxl_P > nIRVxl_D
			nIRVxl_C := (nVlrBS__ - (nIRVxl_P-nIRVxl_D)) 
			FGeraVerba("822",Round(nIRVxl_C,2),,,,,,,,,.T.) //822 - PROVENTO
		EndIf
	
	ElseIf nVlrBS__ <  nIRVxl_P
		
		If nIRVxl_P > nIRVxl_D
//			nIRVxl_C := ((nIRVxl_P - nIRVxl_D) - nVlrBS__) 
			nIRVxl_C := (nIRVxl_P - nIRVxl_D) 
			If nIRVxl_C > 0 
				FGeraVerba("824",Round(nIRVxl_C,2),,,,,,,,,.T.) //824 - DESCONTO
			EndIf
		EndIf
		
	ElseIf nVlrBS__ =  nIRVxl_P
   		FGeraVerba("824",Round(nVlrBS__,2),,,,,,,,,.T.) //824 - DESCONTO
	EndIf  

EndIf

RestArea(_aArea)
Return

*---------------------------------------------------------------*
//					NO MOMENTO DA RESCISAO					   //
//FUNCAO -> CARREGANDO VALORES NO MNEUMONICO (MV_XVRBS) - INSS //
*---------------------------------------------------------------*
Static Function fRescVrbI_()

Local _aArea 	:= GetArea()
Local nVxl_P	:= 0	//VALOR DE PROVENTOS 
Local nVxl_D	:= 0 	//VALOR DE DESCONTOS
Local nVxl_C	:= 0	//VALOR DE COMPLEMENTO   

Local nVxl_P13	:= 0	//VALOR DE PROVENTOS 13
Local nVxl_D13	:= 0 	//VALOR DE DESCONTOS 13
Local nVxl_C13	:= 0	//VALOR DE COMPLEMENTO 13

Local nx 		:= 0 
Local cCodx_	:= ""
Local nPos		:= 0 
Local nVlrBs	:= 0

/*
ARRAY - M_XVRBS / M_XVRB13
[01] - CODIGO 
[02] - INCIDE INSS ?
[03] - INCIDE IR ?
[04] - TIPO CODIGO (1-PROVENTO / 2-DESCONTO)
*/


For nx := 1 To Len(Apd)

	//CONDICAO PARA GARANTIR QUE A VERBA DELETADA NAO SEJA SOMADA
	If Apd[nx,9] <> "D"
	
		cCodx_ := Apd[nx,1]        		
			
			//COMPONDO BASE DE INSS FOLHA E INSS FERIAS
			
			If (nPos := Ascan(M_XVRBS, { |x| cCodx_ = X[1] .And. X[2] == "S" .And. X[4] == "1"  })) > 0 //VERBA DE PROVENTO
				nVxl_P += Apd[nx,5]
			EndIf
			
			If (nPos := Ascan(M_XVRBS, { |x| cCodx_ = X[1] .And. X[2] == "S" .And. X[4] == "2" })) > 0 //VERBA DE DESCONTO
				nVxl_D += Apd[nx,5]
			EndIf
			
			//COMPONDO BASE DE INSS 13 SALARIO
		
			If (nPos := Ascan(M_XVRB13, { |x| cCodx_ = X[1] .And. X[2] == "S" .And. X[4] == "1" })) > 0 //VERBA DE PROVENTO
				nVxl_P13 += Apd[nx,5]
			EndIf
			
			If (nPos := Ascan(M_XVRB13, { |x| cCodx_ = X[1] .And. X[2] == "S" .And. X[4] == "2" })) > 0 //VERBA DE DESCONTO
				nVxl_D13 += Apd[nx,5]
			EndIf
	EndIf
		
Next

// ANALISANDO SE DEVERA SER GERADO O VALOR DE COMPLEMENTO DE BASE DE INSS
If nVxl_D > nVxl_P
	nVxl_C := (nVxl_D - nVxl_P) 
	
	If nVxl_C > 0 
		FGeraVerba("821",Round(nVxl_C,2),,,,,,,,,.T.)
	EndIf     

EndIf   

If nVxl_D13 > nVxl_P13
	nVxl_C := (nVxl_D13 - nVxl_P13) 
	
	If nVxl_C > 0 
		FGeraVerba("820",Round(nVxl_C,2),,,,,,,,,.T.)
	EndIf      

EndIf

RestArea(_aArea)
Return

*-------------------------------------------------------------*  
//					NO MOMENTO DA RESCISAO					 //
//FUNCAO -> CARREGANDO VALORES NO MNEUMONICO (MV_XVRBS) - IR //
*-------------------------------------------------------------*

Static Function fRescVrbR_()

Local _aArea 		:= GetArea()
Local nIRVxl_P		:= 0	//VALOR DE PROVENTOS 
Local nIRVxl_D		:= 0 	//VALOR DE DESCONTOS
Local nIRVxl_C		:= 0	//VALOR DE COMPLEMENTO  

Local nIRVxl_P13	:= 0	//VALOR DE PROVENTOS 13
Local nIRVxl_D13	:= 0 	//VALOR DE DESCONTOS 13
Local nIRVxl_C13	:= 0	//VALOR DE COMPLEMENTO 13
Local nx	 		:= 0 
Local cCodx_		:= ""
Local nPos			:= 0    
LOcal nVlrBS__		:= 0  
//Local lIRNormal_	:= If(fBuscApd("704") > 0, .T.,.F.)
//Local lIR13s_  		:= If(fBuscApd("706") > 0, .T.,.F.)
/*
ARRAY - M_XVRBS / M_XVRB13
[01] - CODIGO 
[02] - INCIDE INSS ?
[03] - INCIDE IR ?
[04] - TIPO CODIGO (1-PROVENTO / 2-DESCONTO)
*/


For nx := 1 To Len(Apd)

	//CONDICAO PARA GARANTIR QUE A VERBA DELETADA NAO SEJA SOMADA
	If Apd[nx,9] <> "D"
	
		cCodx_ := Apd[nx,1]  
		
			If cCodx_ $ ('704/712/711/706/713/705/')
				nVlrBS__ += Apd[nx,5]
			EndIf		
			
			If cCodx_ $ ('249') .Or. (cCodx_ $ ('180/182/187') .And.  Apd[nx,7] == 'K')
				If (nPos := Ascan(M_XVRBS, { |x| cCodx_ = X[1] .And. X[3] == "S" .And. X[4] == "1"  })) > 0 //VERBA DE PROVENTO
					nIRVxl_P += Apd[nx,5]
				EndIf
				
				If (nPos := Ascan(M_XVRBS, { |x| cCodx_ = X[1] .And. X[3] == "S" .And. X[4] == "2" })) > 0 //VERBA DE DESCONTO
					nIRVxl_D += Apd[nx,5]
				EndIf 
	
			
				If (nPos := Ascan(M_XVRB13, { |x| cCodx_ = X[1] .And. X[3] == "S" .And. X[4] == "1" })) > 0 //VERBA DE PROVENTO
					nIRVxl_P13 += Apd[nx,5]
				EndIf
				
				If (nPos := Ascan(M_XVRB13, { |x| cCodx_ = X[1] .And. X[3] == "S" .And. X[4] == "2" })) > 0 //VERBA DE DESCONTO
					nIRVxl_D13 += Apd[nx,5]
				EndIf  
			EndIf
		
	EndIf
		
Next

// ANALISANDO SE DEVERA SER GERADO O VALOR DE COMPLEMENTO DE BASE DE IR

If nVlrBS__ >  (nIRVxl_P+nIRVxl_P13)  

	nIRVxl_C := (nVlrBS__ - ((nIRVxl_P+nIRVxl_P13) - (nIRVxl_D+nIRVxl_D13))) 
	FGeraVerba("823",Round(nIRVxl_C,2),,,,,,,,,.T.) //822

ElseIf (nIRVxl_D+nIRVxl_D13) > (nIRVxl_P +nIRVxl_P13)

	nIRVxl_C := ((nIRVxl_D+nIRVxl_D13) - (nIRVxl_P +nIRVxl_P13)) 
	
	If nIRVxl_C > 0 
		FGeraVerba("823",Round(nIRVxl_C,2),,,,,,,,,.T.) //822
	EndIf

EndIf     

RestArea(_aArea)
Return

*-----------------------------------*
//CARREGANDO MNEUMONICO (MV_XVRBS) //
*-----------------------------------*
User Function fCarXVrbs()

Local _aArea 	:= GetArea()
Local cQry 		:= ""

cQry := "SELECT * FROM " + RETSQLNAME("SRV") 
cQry += " WHERE D_E_L_E_T_ <> '*' AND (RV_INSS = 'S' OR RV_IR = 'S')  "   
//cQry += " AND RV_COD NOT IN ('434') "
cQry := ChangeQuery(cQry)			
				
If Select("ARQ") > 0
	dbSelectArea("ARQ")
	dbCloseArea("ARQ")
EndIf
	
TcQuery cQry new Alias "ARQ"

DbSelectArea("ARQ")
DbGotop()	
While ARQ->(!eof())

	If ARQ->RV_REF13 == 'S' 
		aaDd(M_XVRB13,{ARQ->RV_COD,ARQ->RV_INSS,ARQ->RV_IR,ARQ->RV_TIPOCOD})
	Else
		aaDd(M_XVRBS,{ARQ->RV_COD,ARQ->RV_INSS,ARQ->RV_IR,ARQ->RV_TIPOCOD})
	EndIf

	ARQ->(dbSkip()) 
EndDo      

If Select("ARQ") > 0 
	dbSelectArea("ARQ")
	dbCloseArea("ARQ")
EndIf
	
RestArea(_aArea)
Return
