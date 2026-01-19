#include "rwmake.ch"     
#include "topconn.ch"

User Function RELBSMANAD()

Local nOpca := 0
Local aRegs	:={}
Local cPerg := SUBSTR(("2RELBSMANAD" + SPACE(10)),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia   
	
	cCadastro := OemToAnsi("Relatorio para Conferencia de Base INSS - MANAD") 
	
	Aadd(aRegs,{cPerg,"01","Filial De     ?","","","mv_cha","C",002,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
	aAdd(aRegs,{cPerg,"02","Competencia   ?","","","mv_chl","D",008,0,0,"G","NaoVazio","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aRegs,{cPerg,"03","Arquivo       ?","","","mv_cho","C",030,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","   "})
	
	ValidPerg(aRegs,cPerg) 
	
	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("Relatorio para Conferencia de Base INSS - MANAD") ) 
		
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
	FormBatch( cCadastro, aSays, aButtons )
			
	If nOpca == 1
		Processa({|lEnd| GeraArq__(),"Gerando arquivo ..."}) 
	Endif	

Return Nil

*----------------------------------------------------------------*
//INICIANDO A GERACAO DO ARQUIVO    //
*----------------------------------------------------------------*
Static Function GeraArq__()

Local 	lGer__		:= .F.  
Local 	cComp__		:= GetMv("MV_FOLMES") 
Local 	lSrc_		:= .F.
Local	lSrd_		:= .F.
Private cFilDe		:= MV_PAR01
Private dPerIni		:= MV_PAR02
Private cArq_		:= AllTrim(MV_PAR03)
Private oExcel 		:= FWMSEXCEL():NEW()  
Private aFuncs__	:= {}
Private aAfast_		:= {}  
Private aAfast2_	:= {}  
Private aInsSal_	:= {}           
Private aDem_		:= {}

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cArq_)

If At(".",Alltrim(cArq_)) > 0 
	cArq_ := Substr(cArq_,1,At(".",Alltrim(cArq_))) + "XML"
Else
	cArq_ := AllTrim(cArq_) + ".XML"
EndIF  

If MesAno(dPerIni) < cComp__ 
	lSrd_ := .T.
ElseIf  MesAno(dPerIni) == cComp__ 
	lSrc_ := .T.
EndIf

                                                                              
*--------------------------*
//INICIANDO PROCESSAMENTO//
*--------------------------*

If lSrd_                                                                                      
	
	/*
	//CARREGANDO FUNCIONARIO COM INSUFICIENCIA DE SALDO - SRD
	MsAguarde({|lEnd| fInsSrd_(@lEnd)},"Filtrando...","Carregando as Bases de Insuficiencia Saldo",.T.)    
	
	//CARREGANDO FUNCIONARIO EM FERIAS NA COMPETENCIA SELECIONADA - MES DE SAIDA
	MsAguarde({|lEnd| fVerAfa_(@lEnd)},"Filtrando...","Carregando as Informacoes de Ferias",.T.)      
	
	//CARREGANDO FUNCIONARIO EM FERIAS NA COMPETENCIA SELECIONADA - MES DE RETORNO
	MsAguarde({|lEnd| fVerAfa2_(@lEnd)},"Filtrando...","Carregando as Informacoes de Ferias",.T.)  
	
	//CARREGANDO FUNCIONARIO DEMITIDOS NA COMPETENCIA
	MsAguarde({|lEnd| fVerDem_(@lEnd)},"Filtrando...","Carregando as Informacoes de Demitidos",.T.)  
	*/
	 
	//CARREGANDO AS BASES E REALIZANDO O CALCULO DAS DIFERENCAS
	MsAguarde({|lEnd| _CarBsSRD(@lEnd)},"Filtrando...","Carregando as Bases - Acumulado",.T.)

EndIf


If Len(aFuncs__) > 0 	
	lGer__	:= .T.
EndIf

If lGer__  

	//CALCULANDO AS DIFERENCAS
	MsAguarde({|lEnd| _CalcDif(@lEnd)},"Filtrando...","Calculando os valores dos complementos...",.T.)	                      

	//REALIZANDO GRAVACAO DOS DADOS NO ARQUIVO XML
	MsAguarde({|lEnd| fGrvPl(@lEnd)},"Gravando...","Realizando gravacao no arquivo XML...",.T.)                   

	/*
	CRIANDO E FECHANDO O ARQUIVO XML
	*/
	oExcel:ACTIVATE()
	oExcel:GETXMLFILE( cArq_ )
	
	
	/*
	ABRINDO DIRETAMENTE NO EXCEL
	*/
	oExcelApp:= MsExcel():New()
	oExcelApp:WorkBooks:Open(cArq_)
	oExcelApp:SetVisible(.T.)
	oExcelApp:=oExcelApp:Destroy()
	
	oExcel := FreeObj(oExcel)

EndIf

Return

*-----------------------------------------*
//SELECIONANDO BASES - FICHA FINANCEIRA  //
*-----------------------------------------* 
Static Function _CarBsSRD(lEnd)

Local xArea1	:= GetArea()     
Local cQry0 	:= " "
Local xnx		:= 0 
Local nPos		:= 0             
Local nVal__	:= 0   
Local n2Val_	:= 0  
Local lDem__	:= .F.
Local nVal824	:= 0
Local nVal822	:= 0 
Private cFil_	:= ""
Private cMat_	:= ""    
Private nVlrIr13:= 0 
Private nVlrDesc:= 0 
Private lDifFer_:= .F.
    
    //SOMA DAS VERBAS COM INCIDENCIA DE INSS - FOLHA //
	xnx   := 0 
	nPos  := 0
	cQry0 := ""
	cQry0 := "SELECT PROVENTO.RA_FILIAL, PROVENTO.RD_CC, PROVENTO.RA_MAT, PROVENTO.RA_NOME, "
	cQry0 += "ISNULL(PROVENTO.VALOR_PROVENTO,0) VALOR_PROVENTO ,ISNULL(DESCONTO.VALOR_DESCONTO,0) VALOR_DESCONTO  FROM "
	cQry0 += "("
	cQry0 += "SELECT	SRA.RA_FILIAL,SRD.RD_CC,SRA.RA_MAT,	SRA.RA_NOME,SUM(SRD.RD_VALOR) VALOR_PROVENTO "
	cQry0 += "FROM " + RETSQLNAME("SRA") + " SRA ," + RETSQLNAME("SRD") + " SRD, " + RETSQLNAME("SRV") + " SRV "
	cQry0 += "WHERE  SRA.D_E_L_E_T_ <> '*' AND SRD.D_E_L_E_T_ <> '*' AND SRV.D_E_L_E_T_ <> '*' "
	cQry0 += "AND SRA.RA_FILIAL = SRD.RD_FILIAL "
	cQry0 += "AND SRA.RA_MAT = SRD.RD_MAT "
	cQry0 += "AND SRV.RV_COD = SRD.RD_PD "
	cQry0 += "AND SRV.RV_REF13 <> 'S' "  
	cQry0 += "AND ((SRV.RV_TIPOCOD = '1' AND SRV.RV_INSS = 'S' ) OR SRV.RV_COD IN ('821'))  "
	cQry0 += "AND SRD.RD_FILIAL = '" + cFilDe + "' "
	cQry0 += "AND SRD.RD_DATARQ = '" + MesAno(dPerIni) + "' "
	cQry0 += "GROUP BY SRA.RA_FILIAL,SRD.RD_CC,SRA.RA_MAT,SRA.RA_NOME "
    cQry0 += ") PROVENTO "
	cQry0 += " FULL JOIN " 
	cQry0 += "("
	cQry0 += "SELECT	SRA.RA_FILIAL,SRD.RD_CC,SRA.RA_MAT,	SRA.RA_NOME,SUM(SRD.RD_VALOR) VALOR_DESCONTO "
	cQry0 += "FROM " + RETSQLNAME("SRA") + " SRA ," + RETSQLNAME("SRD") + " SRD, " + RETSQLNAME("SRV") + " SRV "
	cQry0 += "WHERE  SRA.D_E_L_E_T_ <> '*' AND SRD.D_E_L_E_T_ <> '*' AND SRV.D_E_L_E_T_ <> '*' "
	cQry0 += "AND SRA.RA_FILIAL = SRD.RD_FILIAL "
	cQry0 += "AND SRA.RA_MAT = SRD.RD_MAT "
	cQry0 += "AND SRV.RV_COD = SRD.RD_PD "
	cQry0 += "AND SRV.RV_INSS = 'S' "  
	cQry0 += "AND SRV.RV_REF13 <> 'S' "  
	cQry0 += "AND SRV.RV_TIPOCOD = '2'"                        
	cQry0 += "AND SRD.RD_FILIAL = '" + cFilDe + "' "
	cQry0 += "AND SRD.RD_DATARQ = '" + MesAno(dPerIni) + "' "
	cQry0 += "GROUP BY SRA.RA_FILIAL,SRD.RD_CC,SRA.RA_MAT,SRA.RA_NOME "
    cQry0 += ") DESCONTO "
    cQry0 += "ON PROVENTO.RA_FILIAL = DESCONTO.RA_FILIAL "
    cQry0 += "AND PROVENTO.RA_MAT = DESCONTO.RA_MAT "
    cQry0 += "AND PROVENTO.RD_CC = DESCONTO.RD_CC "
    cQry0 += "ORDER BY PROVENTO.RA_FILIAL, PROVENTO.RA_MAT "
	cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_A") > 0
		dbSelectArea("VRB_A")
	    dbCloseArea()
	EndIf
			
	TCQUERY cQry0 NEW ALIAS "VRB_A" 
			                                                                   
	DBSelectArea("VRB_A") 
	dbGoTop()          
	While !VRB_A->(EOF()) 
	
		nVal__	:= 0  
		nVal__	:= Round((VRB_A->VALOR_PROVENTO - VRB_A->VALOR_DESCONTO),2)
	
		aADd(aFuncs__,{	VRB_A->RA_FILIAL,;		//[01] - FILIAL
						VRB_A->RA_MAT,;			//[02] - MATRICULA
						VRB_A->RD_CC,;			//[03] - COD CC
						VRB_A->RA_NOME,;		//[04] - NOME		
						nVal__,;	 			//[05] - SOMA INSS FOLHA
						0,;						//[06] - SOMA INSS FOLHA 13
						0,;						//[07] - VALOR DA VERBA DE BASE DE INSS
						0,;						//[08] - VALOR DA VERBA DE BASE DE INSS 13							
						0,;						//[09] - VALOR COMPLEMENTO INSS
						0})						//[10] - VALOR COMPLEMENTO INSS 13						
						
							 
			
	VRB_A->(dbSkip())
	EndDo
					
	If Select("VRB_A") > 0 
		dbSelectArea("VRB_A")
	    dbCloseArea()
	EndIf   
	
	//VALOR DA VERBA DE BASE DE INSS - FOLHA //
	xnx   := 0    
	nPos  := 0	
	cQry0 := ""
	cQry0 := "SELECT RA_FILIAL, RD_CC, RA_MAT, RA_NOME, SUM(RD_VALOR) VALOR FROM " + RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("SRD") + " SRD, " + RETSQLNAME("SRV") + " SRV "
	cQry0 += "WHERE SRA.D_E_L_E_T_ <> '*' AND SRD.D_E_L_E_T_ <> '*' AND SRV.D_E_L_E_T_ <> '*' "
	cQry0 += "AND SRA.RA_FILIAL = SRD.RD_FILIAL "
	cQry0 += "AND SRA.RA_MAT = SRD.RD_MAT "
	cQry0 += "AND SRV.RV_COD = SRD.RD_PD " 
	cQry0 += "AND SRV.RV_CODFOL IN ('0013','0014','0221') " 
	cQry0 += "AND SRD.RD_FILIAL = '" + cFilDe + "' "
	cQry0 += "AND SRD.RD_DATARQ = '" + MesAno(dPerIni) + "' "
	cQry0 += "GROUP BY RA_FILIAL, RD_CC, RA_MAT, RA_NOME "
	cQry0 += "ORDER BY SRA.RA_FILIAL, SRA.RA_MAT "
	cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_A") > 0
		dbSelectArea("VRB_A")
	    dbCloseArea()
	EndIf
			
	TCQUERY cQry0 NEW ALIAS "VRB_A" 
			                                                                   
	DBSelectArea("VRB_A") 
	dbGoTop()          
	While !VRB_A->(EOF()) 
	
		nPos  := 0 
	
		If ( nPos := Ascan(aFuncs__, { |x| (VRB_A->RA_FILIAL + VRB_A->RA_MAT)  = (X[1] + X[2]) })) > 0 
			aFuncs__[nPos,07] := VRB_A->VALOR
		Else
	
			aADd(aFuncs__,{	VRB_A->RA_FILIAL,;		//[01] - FILIAL
							VRB_A->RA_MAT,;			//[02] - MATRICULA
							VRB_A->RD_CC,;			//[03] - COD CC
							VRB_A->RA_NOME,;		//[04] - NOME		
							0,;						//[05] - SOMA INSS FOLHA
							0,;						//[06] - SOMA INSS FOLHA 13
							VRB_A->VALOR,;			//[07] - VALOR DA VERBA DE BASE DE INSS
							0,;						//[08] - VALOR DA VERBA DE BASE DE INSS 13							
							0,;						//[09] - VALOR COMPLEMENTO INSS
							0})						//[10] - VALOR COMPLEMENTO INSS 13						
	
		EndIf							 
			
	VRB_A->(dbSkip())
	EndDo
					
	If Select("VRB_A") > 0 
		dbSelectArea("VRB_A")
	    dbCloseArea()
	EndIf         	
    	
Return              
*---------------------------------------------------------*
//GRAVANDO DADOS NA PLANILHA //
*---------------------------------------------------------*
Static Function fGrvPl(lEnd)

Local xnx	:= 0  
Local cDesc	:= ""  

/*
CRIANDO O CABECALHO E AS ABAS DA PLANILHA EXCEL
*/

// 1- ABA -> DADOS GERADOS
oExcel:ADDWORKSHEET	("Conf_Base_Manad") 
oExcel:ADDTABLE 	("Conf_Base_Manad", "Analítico")
oExcel:ADDCOLUMN	("Conf_Base_Manad", "Analítico",'Filial'					   			,1 ,1)   
oExcel:ADDCOLUMN	("Conf_Base_Manad", "Analítico",'Matricula'								,1 ,1)   
oExcel:ADDCOLUMN	("Conf_Base_Manad", "Analítico",'Cod Centro de Custo'					,1 ,1)   
oExcel:ADDCOLUMN	("Conf_Base_Manad", "Analítico",'Desc Centro de Custo'					,1 ,1)   
oExcel:ADDCOLUMN	("Conf_Base_Manad", "Analítico",'Nome'									,1 ,1)   
oExcel:ADDCOLUMN	("Conf_Base_Manad", "Analítico",'Valor Verbas INSS'						,1 ,1)  
oExcel:ADDCOLUMN	("Conf_Base_Manad", "Analítico",'Valor Base INSS'						,1 ,1)
oExcel:ADDCOLUMN	("Conf_Base_Manad", "Analítico",'Valor Complento INSS - FOLHA - VB:821'	,1 ,1)
oExcel:ADDCOLUMN	("Conf_Base_Manad", "Analítico",'Valor Complento INSS - 13 - VB:820'	,1 ,1)  

//INICIANDO A GRAVACAO DOS DADOS NA PLANILHA//

Set Century on
aSort(aFuncs__,,,{ |x,y| x[1]+X[2] < y[1]+Y[2] })

For xnx := 1 To Len(aFuncs__)                 

	cDesc	:= ""
	cDesc	:= POSICIONE("CTT",1,xFILIAL("CTT") + aFuncs__[xnx,3], "CTT_DESC01")
	
	oExcel:ADDROW		("Conf_Base_Manad", "Analítico",{   aFuncs__[xnx,1],;
													  		aFuncs__[xnx,2],;
													  		aFuncs__[xnx,3],;
													  		cDesc,;       
													  		aFuncs__[xnx,4],;
													  		aFuncs__[xnx,5],;
													  		aFuncs__[xnx,7],;
												  			aFuncs__[xnx,09],;
															aFuncs__[xnx,10]})												  			
																			  
Next

Set Century Off
Return


*------------------------------------------------------------*
//   FUNCAO AUXILIAR PARA CALCULAR O VALOR DOS COMPLEMENTOS //
*------------------------------------------------------------*
Static Function _CalcDif()   

Local aAreaZ	:= GetArea() 
Local nxn		:= 0
Local nValx		:= 0 

For nxn := 1 To Len(aFuncs__)  
	
	nValx := 0 
	aFuncs__[nxn,09] := Round((aFuncs__[nxn,05]-aFuncs__[nxn,07])*-1,2)
	aFuncs__[nxn,10] := Round((aFuncs__[nxn,06]-aFuncs__[nxn,08]),2)

Next

RestArea(aAreaZ)
Return  


*------------------------------------------------------*
//   FUNCAO AUXILIAR PARA CONSULTAR PERIODO DE FERIAS //
*------------------------------------------------------*
Static Function fVerAfa_()     

Local aAreaXYZ	:= GetArea()
Local cQry0 := ""
 
	cQry0 := "SELECT * FROM " + RETSQLNAME("SRH") + " SRH " 
	cQry0 += "WHERE SRH.D_E_L_E_T_ <> '*' "		
	cQry0 += "AND SRH.RH_FILIAL = '" + cFilDe + "' "
	cQry0 += "AND Substring(SRH.RH_DATAINI,1,6) = '" + MesAno(dPerIni) + "' "
	cQry0 += "ORDER BY SRH.RH_FILIAL, SRH.RH_MAT "
	cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_B") > 0
		dbSelectArea("VRB_B")
	    dbCloseArea()
	EndIf
			
	TCQUERY cQry0 NEW ALIAS "VRB_B" 
			                                                                   
	DBSelectArea("VRB_B") 
	dbGoTop()          
	While !VRB_B->(EOF()) 
								 
		aADd(aAfast_,{VRB_B->RH_FILIAL,VRB_B->RH_MAT})
			
	VRB_B->(dbSkip())
	EndDo
					
	If Select("VRB_B") > 0 
		dbSelectArea("VRB_B")
	    dbCloseArea()
	EndIf   

RestArea(aAreaXYZ)
Return 

*-----------------------------------------------------------------------*
//   FUNCAO AUXILIAR PARA CONSULTAR PERIODO DE FERIAS  - MES DE RETORNO//
*-----------------------------------------------------------------------*
Static Function fVerAfa2_()     

Local aAreaXYZ	:= GetArea()
Local cQry0 := ""
 
	cQry0 := "SELECT * FROM " + RETSQLNAME("SRD") + " SRD, " + RETSQLNAME("SRA") + " SRA "
	cQry0 += "WHERE SRD.D_E_L_E_T_ <> '*' AND SRA.D_E_L_E_T_ <> '*' "		
	cQry0 += "AND SRD.RD_FILIAL = '" + cFilDe + "' "
	cQry0 += "AND SRD.RD_PD IN ('434') "         
	cQry0 += "AND SRD.RD_FILIAL = SRA.RA_FILIAL "
	cQry0 += "AND SRD.RD_MAT = SRA.RA_MAT "
	cQry0 += "AND SRD.RD_DATARQ = '" + MesAno(dPerIni) + "' "
	cQry0 += "ORDER BY SRD.RD_FILIAL, SRD.RD_MAT "
	cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_D") > 0
		dbSelectArea("VRB_D")
	    dbCloseArea()
	EndIf
			
	TCQUERY cQry0 NEW ALIAS "VRB_D" 
			                                                                   
	DBSelectArea("VRB_D") 
	dbGoTop()          
	While !VRB_D->(EOF()) 
								 
		aADd(aAfast2_,{VRB_D->RD_FILIAL,VRB_D->RD_MAT})
			
	VRB_D->(dbSkip())
	EndDo
					
	If Select("VRB_D") > 0 
		dbSelectArea("VRB_D")
	    dbCloseArea()
	EndIf   

RestArea(aAreaXYZ)
Return               

*--------------------------------------------------------------------------*
//   FUNCAO AUXILIAR PARA CONSULTAR FUNCIONARIOS DEMITIDOS NA COMPETENCIA //
*--------------------------------------------------------------------------*
Static Function fVerDem_()     

Local aAreaXYZ	:= GetArea()
Local cQry0 := ""
 
	cQry0 := "SELECT * FROM " + RETSQLNAME("SRA") + " SRA "
	cQry0 += "WHERE SRA.D_E_L_E_T_ <> '*' "		
	cQry0 += "AND SRA.RA_FILIAL = '" + cFilDe + "' "
	cQry0 += "AND Substring(SRA.RA_DEMISSA,1,6) = '" + MesAno(dPerIni) + "' "
	cQry0 += "ORDER BY SRA.RA_FILIAL, SRA.RA_MAT "
	cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_D") > 0
		dbSelectArea("VRB_D")
	    dbCloseArea()
	EndIf
			
	TCQUERY cQry0 NEW ALIAS "VRB_D" 
			                                                                   
	DBSelectArea("VRB_D") 
	dbGoTop()          
	While !VRB_D->(EOF()) 
								 
		aADd(aDem_,{VRB_D->RA_FILIAL,VRB_D->RA_MAT})
			
	VRB_D->(dbSkip())
	EndDo
					
	If Select("VRB_D") > 0 
		dbSelectArea("VRB_D")
	    dbCloseArea()
	EndIf   

RestArea(aAreaXYZ)
Return    

*--------------------------------------------------------------*
//   FUNCAO AUXILIAR PARA CONSULTAR - INSULFICIENCIA DE SALDO //
*--------------------------------------------------------------*
Static Function fInsSrd_()     

Local aAreaXYZ	:= GetArea()
Local cQry0 := ""
 
	cQry0 := "SELECT * FROM " + RETSQLNAME("SRD") + " SRD " 
	cQry0 += "WHERE SRD.D_E_L_E_T_ <> '*' "		
	cQry0 += "AND SRD.RD_PD IN ('109') "
	cQry0 += "AND SRD.RD_FILIAL = '" + cFilDe + "' "
	cQry0 += "AND SRD.RD_DATARQ = '" + MesAno(dPerIni) + "' "
	cQry0 += "ORDER BY SRD.RD_FILIAL, SRD.RD_MAT "
	cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_C") > 0
		dbSelectArea("VRB_C")
	    dbCloseArea()
	EndIf
			
	TCQUERY cQry0 NEW ALIAS "VRB_C" 
			                                                                   
	DBSelectArea("VRB_C") 
	dbGoTop()          
	While !VRB_C->(EOF()) 
								 
		aADd(aInsSal_,{VRB_C->RD_FILIAL,VRB_C->RD_MAT})
			
	VRB_C->(dbSkip())
	EndDo
					
	If Select("VRB_C") > 0 
		dbSelectArea("VRB_C")
	    dbCloseArea()
	EndIf   

RestArea(aAreaXYZ)
Return                 

 
*----------------------------------------------------------------*
//   FUNCAO AUXILIAR PARA CONSULTAR - VERBA DE 13 PROPORCIONAL  //
*----------------------------------------------------------------*
Static Function fBuscIr13()      

Local aAreaXYZ1	:= GetArea()
Local cQry0 := ""
 
	cQry0 := "SELECT * FROM " + RETSQLNAME("SRD") + " SRD " 
	cQry0 += "WHERE SRD.D_E_L_E_T_ <> '*' "		
	cQry0 += "AND SRD.RD_PD IN ('249') "
	cQry0 += "AND SRD.RD_FILIAL = '" + cFil_ + "' AND SRD.RD_MAT = '" + cMat_ + "' "	
	cQry0 += "AND SRD.RD_DATARQ = '" + MesAno(dPerIni) + "' "
	cQry0 += "ORDER BY SRD.RD_FILIAL, SRD.RD_MAT "
	cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_E") > 0
		dbSelectArea("VRB_E")
	    dbCloseArea()
	EndIf
			
	TCQUERY cQry0 NEW ALIAS "VRB_E" 
			                                                                   
	DBSelectArea("VRB_E") 
	dbGoTop()          
	While !VRB_E->(EOF()) 
								 
		nVlrIr13 := VRB_E->RD_VALOR
			
	VRB_E->(dbSkip())
	EndDo
					
	If Select("VRB_E") > 0 
		dbSelectArea("VRB_E")
	    dbCloseArea()
	EndIf   

RestArea(aAreaXYZ1)
Return()            

*---------------------------------------------------------------------------------------------------------------------------*
//   FUNCAO AUXILIAR PARA CONSULTAR - VERBAS DE DESCONTO COM INCIDENCIA DE IR - POREM NAO PODEM TER INCIDENCIAS NAS FERIAS //
*---------------------------------------------------------------------------------------------------------------------------*
Static Function fDescRes()      

Local aAreaXYZ2	:= GetArea()
Local cQry0 := ""
 
	cQry0 += "SELECT SRA.RA_FILIAL,SRA.RA_CC,SRA.RA_MAT, SRA.RA_NOME,SUM(SRD.RD_VALOR) VALOR "
	cQry0 += "FROM " + RETSQLNAME("SRA") + " SRA ," + RETSQLNAME("SRD") + " SRD, " + RETSQLNAME("SRV") + " SRV "
	cQry0 += "WHERE  SRA.D_E_L_E_T_ <> '*' AND SRD.D_E_L_E_T_ <> '*' AND SRV.D_E_L_E_T_ <> '*' " 		
	cQry0 += "AND SRA.RA_FILIAL = SRD.RD_FILIAL "
	cQry0 += "AND SRA.RA_MAT = SRD.RD_MAT "
	cQry0 += "AND SRV.RV_COD = SRD.RD_PD "
	cQry0 += "AND SRV.RV_IR = 'S' "  
	cQry0 += "AND SRV.RV_REF13 <> 'S' "   	
	cQry0 += "AND SRV.RV_REFFER <> 'S' "	
	cQry0 += "AND SRV.RV_TIPOCOD = '2'"    
	cQry0 += "AND SRD.RD_FILIAL = '" + cFil_ + "' AND SRD.RD_MAT = '" + cMat_ + "' "	
	cQry0 += "AND SRD.RD_DATARQ = '" + MesAno(dPerIni) + "' "
	cQry0 += "GROUP BY SRA.RA_FILIAL,SRA.RA_CC,SRA.RA_MAT,SRA.RA_NOME "
	cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_F") > 0
		dbSelectArea("VRB_F")
	    dbCloseArea()
	EndIf
			
	TCQUERY cQry0 NEW ALIAS "VRB_F" 
			                                                                   
	DBSelectArea("VRB_F") 
	dbGoTop()          
	While !VRB_F->(EOF()) 
								 
		nVlrDesc := VRB_F->VALOR
			
	VRB_F->(dbSkip())
	EndDo
					
	If Select("VRB_F") > 0 
		dbSelectArea("VRB_F")
	    dbCloseArea()
	EndIf   

RestArea(aAreaXYZ2)
Return()            


*--------------------------------------------------------------*
//   FUNCAO AUXILIAR PARA CONSULTAR - VERBA DE 13 PROPORCIAL  //
*--------------------------------------------------------------*
Static Function fVDifFer()      

Local aAreaXYZ3	:= GetArea()
Local cQry0 := ""
 
	cQry0 := "SELECT * FROM " + RETSQLNAME("SRD") + " SRD " 
	cQry0 += "WHERE SRD.D_E_L_E_T_ <> '*' "		
	cQry0 += "AND SRD.RD_PD IN ('197') "
	cQry0 += "AND SRD.RD_FILIAL = '" + cFil_ + "' AND SRD.RD_MAT = '" + cMat_ + "' "	
	cQry0 += "AND SRD.RD_DATARQ = '" + MesAno(dPerIni) + "' "
	cQry0 += "ORDER BY SRD.RD_FILIAL, SRD.RD_MAT "
	cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_G") > 0
		dbSelectArea("VRB_G")
	    dbCloseArea()
	EndIf
			
	TCQUERY cQry0 NEW ALIAS "VRB_G" 
			                                                                   
	DBSelectArea("VRB_G") 
	dbGoTop()          
	While !VRB_G->(EOF()) 
								 
		lDifFer_ := .T.
			
	VRB_G->(dbSkip())
	EndDo
					
	If Select("VRB_G") > 0 
		dbSelectArea("VRB_G")
	    dbCloseArea()
	EndIf   

RestArea(aAreaXYZ3)
Return()	