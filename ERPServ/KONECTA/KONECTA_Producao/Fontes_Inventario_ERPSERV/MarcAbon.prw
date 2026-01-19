#include "rwmake.ch"     
#include "topconn.ch"

User Function MARCABONO()

Local nOpca := 0
Local aRegs	:={}
Local cPerg := SUBSTR(("XMARCABONO" + SPACE(10)),1,10)
Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia   

Private lAbortPrint := .F.            
Private cFilSRA   := ""
	
	cCadastro := OemToAnsi("Gerando Horas Trabalhadas X Abonos Realizados") 
	
	Aadd(aRegs,{cPerg,"01","Filial De     ?","","","mv_cha","C",002,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
	Aadd(aRegs,{cPerg,"02","Filial Ate    ?","","","mv_chb","C",002,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0"})
	Aadd(aRegs,{cPerg,"03","C. Custo De   ?","","","mv_chc","C",010,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
	Aadd(aRegs,{cPerg,"04","C. Custo Ate  ?","","","mv_chd","C",010,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","CTT"})
	Aadd(aRegs,{cPerg,"05","Matricula De  ?","","","mv_che","C",006,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	Aadd(aRegs,{cPerg,"06","Matricula Ate ?","","","mv_chf","C",006,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA"})
	Aadd(aRegs,{cPerg,"07","Turno De      ?","","","mv_chg","C",003,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SR6"})
	Aadd(aRegs,{cPerg,"08","Turno Ate     ?","","","mv_chh","C",003,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SR6"})	
	Aadd(aRegs,{cPerg,"09","Regra De      ?","","","mv_chg","C",002,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SPA"})
	Aadd(aRegs,{cPerg,"10","Regra Ate     ?","","","mv_chh","C",002,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","SPA"})
	aAdd(aRegs,{cPerg,"11","Data Inicial  ?","","","mv_chl","D",008,0,0,"G","NaoVazio","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(aRegs,{cPerg,"12","Data Final    ?","","","mv_chm","D",008,0,0,"G","NaoVazio","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aRegs,{cPerg,"13","Periodo       ?","","","mv_chn","N",001,0,0,"C","","mv_par13","1 - Mensal","","","","","2 - Acumulado","","","","","","","","",""})
	Aadd(aRegs,{cPerg,"14","Tipo Marcacao ?","","","mv_chm","N",001,0,0,"C","","mv_par14","1 - Todas","","","","","2 - Relogio","","","","","","","","",""})
	Aadd(aRegs,{cPerg,"15","Arquivo       ?","","","mv_cho","C",030,0,0,"G","","mv_par15","","","","","","","","","","","","","","",""})

	
	ValidPerg(aRegs,cPerg) 
	
	Pergunte(cPerg,.F.)   
	   
	AADD(aSays,OemToAnsi("Planilha contendo Horas Trabalhadas X Abonos Realizados") ) 
		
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
Private aDds_ 		:= {}
Private cFilDe		:= MV_PAR01
Private cFilAte		:= MV_PAR02
Private cCCDe		:= MV_PAR03
Private cCCAte		:= MV_PAR04
Private cMatDe		:= MV_PAR05
Private cMatAte		:= MV_PAR06
Private cTurnDe		:= MV_PAR07
Private cTurnAte	:= MV_PAR08
Private cRegDe		:= MV_PAR09
Private cRegAte 	:= MV_PAR10
Private dPerIni		:= DtoS(MV_PAR11)
Private dPerFim		:= DtoS(MV_PAR12)
Private cTip_		:= AllTrim(Str(MV_PAR13)) //1 - Mensal 2 - Acumulado
Private cTipMarc_	:= AllTrim(Str(MV_PAR14)) //1 - Todas 2 - Relogio
Private cArq_		:= AllTrim(MV_PAR15)
Private oExcel 		:= FWMSEXCEL():NEW()                      
Private aTrm_		:= {}     
Private aCC__		:= {}
Private aSr7_		:= {}

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cArq_)

If At(".",Alltrim(cArq_)) > 0 
	cArq_ := Substr(cArq_,1,At(".",Alltrim(cArq_))) + "XML"
Else
	cArq_ := AllTrim(cArq_) + ".XML"
EndIF
                                                                              
*--------------------------*
//INICIANDO PROCESSAMENTO//
*--------------------------*

//REALIZANDO TRATAMENTO DO RATEIO DE CENTRO DE CUSTO                                                                                                                           
MsAguarde({|lEnd| _fRateioCC(@lEnd)},"Carregando...","Carregando Informacoes para Rateio de Centro de Custo...",.T.)	

//CARREGANDO FUNCIONARIOS
MsAguarde({|lEnd| _fSra(@lEnd)},"Filtrando...","Selecionando Funcionarios...",.T.)

//CARREGANDO PERIODO DE AFASTAMENTO
MsAguarde({|lEnd| _fSraSr8(@lEnd)},"Carregando...","Carregando Afastamentos...",.T.)  

//CARREGANDO PROMOCOES DO PERIODO 
MsAguarde({|lEnd| _fSr7(@lEnd)},"Carregando...","Carregando Alteracoes de Funcao...",.T.)
		                                                                                                                                                   

If Len(aDds_) > 0 	
	lGer__	:= .T.
EndIf

If lGer__	
                      
	If cTip_ == "2"
		
		//CARREGANDO MARCACOES e APONTAMENTOS
		MsAguarde({|lEnd| _fSraSpG(@lEnd)},"Filtrando...","ACUMULADO - Selecionando Marcacoes...",.T.)  
		
		//CARREGANDO APONTAMENTOS
		MsAguarde({|lEnd| _fSraSpH(@lEnd)},"Filtrando...","ACUMULADO - Selecionando Apontamentos...",.T.) 
	
	Else                  
	
		//CARREGANDO MARCACOES e APONTAMENTOS
		MsAguarde({|lEnd| _fSraSp8(@lEnd)},"Filtrando...","MENSAL - Selecionando Marcacoes...",.T.)  
			
		//CARREGANDO APONTAMENTOS
		MsAguarde({|lEnd| _fSraSpC(@lEnd)},"Filtrando...","MENSAL - Selecionando Apontamentos...",.T.)       
			
	EndIf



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

*-------------------------------------------------------*
//SELECIONANDO FUNCIONARIOS   //
*-------------------------------------------------------*
Static Function _fSra(lEnd)

Local xArea1		:= GetArea()     
Local dTrmIni 		:= ""    
Local dTrmFim	    := ""
Local lTrm__		:= .F.         
Local nw		                                                        
Local dDtaIni__    	:= ""
Local dDtaFim__ 	:= ""

cQry0 := "SELECT * FROM " + RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("CTT") + " CTT, " + RETSQLNAME("SRJ") + " SRJ "
cQry0 += "WHERE SRA.RA_FILIAL >= '" + cFilDe + "' AND SRA.RA_FILIAL <= '" + cFilAte + "' "
cQry0 += "AND SRA.RA_MAT >= '" + cMatDe + "' AND SRA.RA_MAT <= '" + cMatAte + "' "
cQry0 += "AND SRA.RA_CC >= '" + cCCDe + "' AND SRA.RA_CC <= '" + cCCAte + "' "
cQry0 += "AND SRA.RA_TNOTRAB >= '" + cTurnDe + "' AND SRA.RA_TNOTRAB <= '" + cTurnAte + "' "
cQry0 += "AND SRA.RA_REGRA >= '" + cRegDe + "' AND SRA.RA_REGRA <= '" + cRegAte + "' "       
cQry0 += "AND SRA.RA_ADMISSA <= '" + dPerFim + "' "
cQry0 += " AND SRA.RA_RESCRAI <> '30' AND SRA.RA_RESCRAI <> '31' "
cQry0 += "AND (SRA.RA_DEMISSA = '' OR SRA.RA_DEMISSA >= '" + dPerFim + "' "
cQry0 += "OR (SRA.RA_DEMISSA >= '" + dPerIni + "' AND  SRA.RA_DEMISSA <= '" + dPerFim + "')) "  
cQry0 += "AND SRA.RA_CC = CTT.CTT_CUSTO "
cQry0 += "AND SRA.RA_CODFUNC = SRJ.RJ_FUNCAO "
cQry0 += "AND SRA.D_E_L_E_T_ <> '*' AND CTT.D_E_L_E_T_ <> '*' AND SRJ.D_E_L_E_T_ <> '*' "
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
	
		dTrmIni 	:= ""    
		dTrmFim   	:= ""
		lTrm__		:= .F.      
		nw			:= "" 
		nPS_0		:= 0    
		dDtaIni__   := dPerIni
		dDtaFim__ 	:= dPerFim          
		
		If (dDtaFim__ > VRB_A->RA_DEMISSA) .And. !Empty(VRB_A->RA_DEMISSA)
			dDtaFim__ := VRB_A->RA_DEMISSA    
		EndIf			  
		
		If VRB_A->RA_ADMISSA > dDtaIni__
			dDtaIni__ := VRB_A->RA_ADMISSA
		EndIf

		If ( nPS_0 := Ascan(aDds_, { |x| (VRB_A->RA_FILIAL + VRB_A->RA_MAT) = (x[01] + X[04]) })) = 0				
		
			For nw := StoD(dDtaIni__) to StoD(dDtaFim__)
											
						aADd(aDds_,{VRB_A->RA_FILIAL,;								 	//[1]  - FILIAL
								             VRB_A->RA_CC,; 							//[2]  - CENTRO DE CUSTO
						         VRB_A->CTT_DESC01,;									//[3]  - DESC CENTRO DE CUSTO
								  			 VRB_A->RA_MAT,;							//[4]  - MATRICULA
								             VRB_A->RA_NOME,;							//[5]  - NOME
								 VRB_A->RA_ADMISSA,;									//[6]  - DTA ADMISSAO	
								 		  DtoS(nw),;	   								//[7]  - DTA MARCACAO
											 "0",;										//[8]  - 1 ENTRADA
											 "0",;										//[9]  - 1 SAIDA
											 "0",;										//[10] - 2 ENTRADA
											 "0",;										//[11] - 2 SAIDA
											 "",;										//[12] - COD ABONO
											 "",;										//[13] - DESC ABONO
											 "0",;							    		//[14] - QTD HORAS ABONADA
					(VRB_A->RA_FILIAL + VRB_A->RA_MAT + DtoS(nw)),;						//[15] - CHAVE DE PESQUISA
					VRB_A->RA_PIS,;                                                 	//[16] - PIS
					VRB_A->RJ_DESC,;													//[17] - DESC FUNCAO
					VRB_A->RA_DEMISSA,;			                                        //[18] - DATA DEMISSAO
					"",;                                                                //[19] -  DESC EVENTO
					"0",;                                                               //[20] - QTD APONTADA
					 ""})																//[21] - DESC TREINAMENTO	
					 
					 StoD(dDtaIni__) ++
			Next    
		
		EndIf
							
							
		*----------------------------------------------------------------------*
		//VERIFICANDO PERIODO DE TREINAMENTO//
		*----------------------------------------------------------------------*
							
		 If !Empty(VRB_A->RA_XINITRM) .And.  !Empty(VRB_A->RA_XFIMTRM)
				
			If (VRB_A->RA_XINITRM < dPerIni) .And. (VRB_A->RA_XFIMTRM <= dPerFim)

	        	dTrmIni := dPerIni    
	            dTrmFim := VRB_A->RA_XFIMTRM 
	            lTrm__	:= .T. 
	                	
				ElseIf (VRB_A->RA_XINITRM <= dPerIni) .And. (VRB_A->RA_XFIMTRM >= dPerFim)

                	dTrmIni := dPerIni    
                	dTrmFim := dPerFim 
                	lTrm__	:= .T.
					
				ElseIf  (VRB_A->RA_XINITRM >= dPerIni) .And. (VRB_A->RA_XFIMTRM <= dPerFim)
				
					dTrmIni := VRB_A->RA_XINITRM    
                	dTrmFim := VRB_A->RA_XFIMTRM   
                		lTrm__	:= .T.   
                		
				ElseIf  (VRB_A->RA_XINITRM >= dPerIni) .And. (VRB_A->RA_XFIMTRM > dPerFim)
				
					dTrmIni := VRB_A->RA_XINITRM    
                	dTrmFim := dPerFim  
                		lTrm__	:= .T.
                	
    			EndIf
				  
				If 	lTrm__		
					aADd(aTrm_,{VRB_A->RA_FILIAL,;
								VRB_A->RA_CC,;
								VRB_A->CTT_DESC01,;
								VRB_A->RA_MAT,;
								dTrmIni,;
								dTrmFim}) 
				EndIf   

			EndIf
									 
		VRB_A->(dbSkip())
	EndDo
				
	If Select("VRB_A") > 0 
		dbSelectArea("VRB_A")
	    dbCloseArea()
	EndIf 
	
RestArea(xArea1)
Return

*-----------------------------*
//SELECIONANDO MARCACOES     //
*-----------------------------*
Static Function _fSraSp8(lEnd)
 
Local xArea1     := GetArea()
Local cQry0      := ""          
Local xxx        := 0 
Local cQry___    := ""   
Local cChvDta__  := ""     
Local nQtd__     := 0 

 
/*/////////////////////////////////////*/
//INICIANDO O TRATAMENTO DAS MARCACOES//              
/*/////////////////////////////////////*/
 
For xxx := 1 To Len(aDds_)     
 
/*////////////////////////////*/
//CONTANDO MARCACOES POR DIA //    
/*////////////////////////////*/   
 
If cChvDta__ <> (aDds_[xxx,01] + aDds_[xxx,04] + aDds_[xxx,07]) 
 
	nQtd__  := 0
 
	cQry0 := "SELECT COUNT(P8_DATAAPO) VZS FROM " + RETSQLNAME("SP8") + " SP8 "
	cQry0 += "WHERE SP8.P8_FILIAL = '" + aDds_[xxx,1] + "' "
	cQry0 += "AND SP8.P8_MAT = '" + aDds_[xxx,4] + "' "
	cQry0 += "AND SP8.P8_DATAAPO = '" + aDds_[xxx,7]  + "' " 
	cQry0 += "AND SP8.P8_TPMCREP = ' ' "
	cQry0 += "AND SP8.D_E_L_E_T_ <> '*' " 
	cQry0 := CHANGEQUERY(cQry0)   
                 
	If Select("TRB_0") > 0
		dbSelectArea("TRB_0")
		dbCloseArea()
	EndIf
                                             
	TCQUERY cQry0 NEW ALIAS "TRB_0" 
                                                                                                                
	DBSelectArea("TRB_0") 
	dbGoTop()          
	While !TRB_0->(EOF()) 
                              
		nQtd__  := TRB_0->VZS
                              
	TRB_0->(dbSkip())                            
	EndDo     
                                                                           
	If Select("TRB_0") > 0 
   		dbSelectArea("TRB_0")                  
		dbCloseArea()
	EndIf 
 
EndIf
 
cChvDta__ := (aDds_[xxx,01] + aDds_[xxx,04] + aDds_[xxx,07])
 
cQry0 := ""
cQry0 := "SELECT * FROM " + RETSQLNAME("SP8") + " SP8 "
cQry0 += "WHERE SP8.P8_FILIAL = '" + aDds_[xxx,1] + "' "
cQry0 += "AND SP8.P8_MAT = '" + aDds_[xxx,4] + "' "   
cQry0 += "AND SP8.P8_DATAAPO = '" + aDds_[xxx,7]  + "' "
 
If cTipMarc_ == "2" //SOMENTE RELOGIO
	cQry0 += "AND SP8.P8_FLAG = 'E' AND SP8.P8_RELOGIO <> '' "
EndIf        
 
cQry0 += "AND SP8.P8_TPMCREP = ' ' "
cQry0 += "AND SP8.D_E_L_E_T_ <> '*' "  
cQry0 += "ORDER BY  SP8.P8_FILIAL, SP8.P8_MAT, SP8.P8_DATAAPO, SP8.P8_DATA, SP8.P8_HORA  "
cQry0 := CHANGEQUERY(cQry0)                  
                                                                 
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
		dbCloseArea()
	EndIf
                              
	TCQUERY cQry0 NEW ALIAS "VRB_0" 
                                                                                                 
	DBSelectArea("VRB_0") 
	dbGoTop()          
	While !VRB_0->(EOF())    
                              
		/*VERIFICA QUANTIDADE DE MARCACOES DIARIAS*/
		If nQtd__ >= 3                                                 
                                             
			If aDds_[xxx,8] == "0"
				aDds_[xxx,8] := AllTrim(Transform((VRB_0->P8_HORA), "@R 999.99"))             //[8]  - 1 ENTRADA    
			ElseIf aDds_[xxx,9] == "0"
				aDds_[xxx,9] := AllTrim(Transform((VRB_0->P8_HORA), "@R 999.99"))             //[9]  - 1 SAIDA                                                                                             
			ElseIf aDds_[xxx,10] == "0"
				aDds_[xxx,10] := AllTrim(Transform((VRB_0->P8_HORA), "@R 999.99"))             //[10]  - 2 ENTRADA
			ElseIf aDds_[xxx,11] == "0"
				aDds_[xxx,11] := AllTrim(Transform((VRB_0->P8_HORA), "@R 999.99"))             //[11]  - 2 SAIDA
			EndIf
               
                   
		ElseIf nQtd__ == 2
                   
			If aDds_[xxx,8] == "0"
				aDds_[xxx,8] := AllTrim(Transform((VRB_0->P8_HORA), "@R 999.99"))             //[8]  - 1 ENTRADA 
			Else
				aDds_[xxx,9] := AllTrim(Transform((VRB_0->P8_HORA), "@R 999.99"))             //[9]  - 1 SAIDA
			EndIf  
                                             
		ElseIf nQtd__ == 1
                   
			If aDds_[xxx,8] == "0"
				aDds_[xxx,8] := AllTrim(Transform((VRB_0->P8_HORA), "@R 999.99"))             //[8]  - 1 ENTRADA 
			EndIf                                                                  
                              
		EndIf
                              
	VRB_0->(dbSkip())    
	EndDo     
                                                            
	If Select("VRB_0") > 0 
		dbSelectArea("VRB_0")
		dbCloseArea()
	EndIf    
 
Next
               
RestArea(xArea1)
Return

*------------------------------------------*
//SELECIONANDO MARCACOES - ACUMULADOS     //
*------------------------------------------*
Static Function _fSraSpG(lEnd)  

Local xArea1     := GetArea()
Local cQry0      := ""          
Local xxx        := 0 
Local cQry___    := ""   
Local cChvDta__  := ""     
Local nQtd__     := 0 

 
/*/////////////////////////////////////*/
//INICIANDO O TRATAMENTO DAS MARCACOES//              
/*/////////////////////////////////////*/
 
For xxx := 1 To Len(aDds_)     
 
/*////////////////////////////*/
//CONTANDO MARCACOES POR DIA //    
/*////////////////////////////*/   
 
If cChvDta__ <> (aDds_[xxx,01] + aDds_[xxx,04] + aDds_[xxx,07]) 
 
	nQtd__  := 0
 
	cQry0 := "SELECT COUNT(PG_DATAAPO) VZS FROM " + RETSQLNAME("SPG") + " SPG "
	cQry0 += "WHERE SPG.PG_FILIAL = '" + aDds_[xxx,1] + "' "
	cQry0 += "AND SPG.PG_MAT = '" + aDds_[xxx,4] + "' "
	cQry0 += "AND SPG.PG_DATAAPO = '" + aDds_[xxx,7]  + "' " 
	cQry0 += "AND SPG.PG_TPMCREP = ' ' "
	cQry0 += "AND SPG.D_E_L_E_T_ <> '*' " 
	cQry0 := CHANGEQUERY(cQry0)   
                 
	If Select("TRB_0") > 0
		dbSelectArea("TRB_0")
		dbCloseArea()
	EndIf
                                             
	TCQUERY cQry0 NEW ALIAS "TRB_0" 
                                                                                                                
	DBSelectArea("TRB_0") 
	dbGoTop()          
	While !TRB_0->(EOF()) 
                              
		nQtd__  := TRB_0->VZS
                              
	TRB_0->(dbSkip())                            
	EndDo     
                                                                           
	If Select("TRB_0") > 0 
   		dbSelectArea("TRB_0")                  
		dbCloseArea()
	EndIf 
 
EndIf
 
cChvDta__ := (aDds_[xxx,01] + aDds_[xxx,04] + aDds_[xxx,07])
 
cQry0 := ""
cQry0 := "SELECT * FROM " + RETSQLNAME("SPG") + " SPG "
cQry0 += "WHERE SPG.PG_FILIAL = '" + aDds_[xxx,1] + "' "
cQry0 += "AND SPG.PG_MAT = '" + aDds_[xxx,4] + "' "
cQry0 += "AND SPG.PG_DATAAPO = '" + aDds_[xxx,7]  + "' "
 
If cTipMarc_ == "2" //SOMENTE RELOGIO
	cQry0 += "AND SPG.PG_FLAG = 'E' AND SPG.PG_RELOGIO <> '' "
EndIf        
 
cQry0 += "AND SPG.PG_TPMCREP = ' ' "
cQry0 += "AND SPG.D_E_L_E_T_ <> '*' "  
cQry0 += "ORDER BY  SPG.PG_FILIAL, SPG.PG_MAT, SPG.PG_DATAAPO, SPG.PG_DATA, SPG.PG_HORA  "
cQry0 := CHANGEQUERY(cQry0)                  
                                                                 
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
		dbCloseArea()
	EndIf
                              
	TCQUERY cQry0 NEW ALIAS "VRB_0" 
                                                                                                 
	DBSelectArea("VRB_0") 
	dbGoTop()          
	While !VRB_0->(EOF())    
                              
		/*VERIFICA QUANTIDADE DE MARCACOES DIARIAS*/
		If nQtd__ >= 3                                                 
                                             
			If aDds_[xxx,8] == "0"
				aDds_[xxx,8] := AllTrim(Transform((VRB_0->PG_HORA), "@R 999.99"))             //[8]  - 1 ENTRADA    
			ElseIf aDds_[xxx,9] == "0"
				aDds_[xxx,9] := AllTrim(Transform((VRB_0->PG_HORA), "@R 999.99"))             //[9]  - 1 SAIDA                                                                                             
			ElseIf aDds_[xxx,10] == "0"
				aDds_[xxx,10] := AllTrim(Transform((VRB_0->PG_HORA), "@R 999.99"))             //[10]  - 2 ENTRADA
			ElseIf aDds_[xxx,11] == "0"
				aDds_[xxx,11] := AllTrim(Transform((VRB_0->PG_HORA), "@R 999.99"))             //[11]  - 2 SAIDA
			EndIf
               
                   
		ElseIf nQtd__ == 2
                   
			If aDds_[xxx,8] == "0"
				aDds_[xxx,8] := AllTrim(Transform((VRB_0->PG_HORA), "@R 999.99"))             //[8]  - 1 ENTRADA 
			Else
				aDds_[xxx,9] := AllTrim(Transform((VRB_0->PG_HORA), "@R 999.99"))             //[9]  - 1 SAIDA
			EndIf  
                                             
		ElseIf nQtd__ == 1
                   
			If aDds_[xxx,8] == "0"
				aDds_[xxx,8] := AllTrim(Transform((VRB_0->PG_HORA), "@R 999.99"))             //[8]  - 1 ENTRADA 
			EndIf                                                                  
                              
		EndIf
                              
	VRB_0->(dbSkip())    
	EndDo     
                                                            
	If Select("VRB_0") > 0 
		dbSelectArea("VRB_0")
		dbCloseArea()
	EndIf    
 
Next
               
RestArea(xArea1)
Return


*-------------------------------------------------------------*
//SELECIONANDO HORAS APONTADAS e ABONADAS  //
*-------------------------------------------------------------*
Static Function _fSraSpc(lEnd)

Local xArea5		:= GetArea()
Local cQry3			:= ""     
Local nxn			:= 0       
Local nHoras 		:= 0
Local nHoras1		:= 0             
Local nPos0    		:= 0                    
Local nPos9		    := 0    
Local cDescP9__		:= ""     
Local __lTrm		:= .F.    
Local __Apont		:= .F.

For nxn := 1 To Len(aDds_)        

	__Apont		:= .F.

	cQry3 := "" 
	cQry3 := "SELECT  * FROM " + RETSQLNAME("SPC") + " SPC " 
	cQry3 += "WHERE 1=1 "
	cQry3 += "AND SPC.PC_FILIAL = '" + aDds_[NXN,1] + "' "
	cQry3 += "AND SPC.PC_MAT = '" + aDds_[NXN,4] + "' "     
	cQry3 += "AND SPC.PC_DATA = '" + aDds_[NXN,7] + "' "
	cQry3 += "AND (SPC.PC_ABONO <> '' OR SPC.PC_PD IN ('519','504') ) "
	cQry3 += "AND SPC.D_E_L_E_T_ <> '*' "
	cQry3 := CHANGEQUERY(cQry3)                  
			                                   
	If Select("VRB_3") > 0
		dbSelectArea("VRB_3")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry3 NEW ALIAS "VRB_3" 
		                                                                   
	DBSelectArea("VRB_3") 
	dbGoTop()          
	While !VRB_3->(EOF()) 	
		  	 
		  	__Apont	:= .T.
	  		__lTrm	:= .F.   
		  	nHoras 	:= 0  
		  	nHoras1	:= 0  
		  	nPos0	:= 0 
		  	nHoras 	:= VRB_3->PC_QTABONO      
		  	nHoras1	:= VRB_3->PC_QUANTC
                                                              
            If (nPos0 := Ascan(aTrm_, { |x| (VRB_3->PC_FILIAL + VRB_3->PC_MAT) = (x[01]+ x[04]) })) > 0
                
               	If VRB_3->PC_DATA >= aTrm_[nPos0,5] .And. VRB_3->PC_DATA <= aTrm_[nPos0,6]      
                	
               			aDds_[nxn,21] := "TREINAMENTO" 
	                   //	__lTrm		  := .T.               	
		                	
               	EndIf
			
			EndIf
				
		   //	If !(__lTrm) 
				
		  		aDds_[nxn,12]	:=	AllTrim(VRB_3->PC_ABONO) 
		  		aDds_[nxn,13]	:=	POSICIONE("SP6",1,XFILIAL("SP6") + VRB_3->PC_ABONO, "P6_DESC") 
		  		aDds_[nxn,14]	:=	AllTrim(Transform( nHoras , "@R 999.99"))  		  				 
 				aDds_[nxn,19]	:= POSICIONE("SP9",1,XFILIAL("SP9") + VRB_3->PC_PD, "P9_DESC") 
		  		aDds_[nxn,20]	:=	AllTrim(Transform( nHoras1 , "@R 999.99"))    		  				 
			  	
		  //	EndIf

		VRB_3->(dbSkip())
	EndDo
				
	If Select("VRB_3") > 0 
		dbSelectArea("VRB_3")
	    dbCloseArea()
	EndIf    
	
	If !(__Apont)

			nPos9 := 0
			 If (nPos9 := Ascan(aTrm_, { |x| (aDds_[nxn,1] + aDds_[nxn,4]) = (x[01]+ x[04]) })) > 0
	
				If aDds_[NXN,7] >= aTrm_[nPos9,5] .And. aDds_[NXN,7] <= aTrm_[nPos9,6]      
	                	
	           			aDds_[nxn,21] := "TREINAMENTO" 
			                	
	          	EndIf   
	   
	   		EndIf
	
	EndIf
	
Next                               

	
RestArea(xArea5)
Return             
         
         
*-------------------------------------------------------------*
//SELECIONANDO HORAS APONTADAS e ABONADAS  - ACUMULADOS //
*-------------------------------------------------------------*
Static Function _fSraSpH(lEnd)

Local xArea5		:= GetArea()
Local cQry3			:= ""     
Local nxn			:= 0       
Local nHoras 		:= 0
Local nHoras1		:= 0             
Local nPos0    		:= 0                    
Local nPos9		    := 0    
Local cDescP9__		:= ""     
Local   	__lTrm	:= .F.    
Local __Apont		:= .F.

For nxn := 1 To Len(aDds_)        

	__Apont		:= .F.

	cQry3 := "" 
	cQry3 := "SELECT  * FROM "  + RETSQLNAME("SPH") + " SPH " 
	cQry3 += "WHERE 1=1 "
	cQry3 += "AND SPH.PH_FILIAL = '" + aDds_[NXN,1] + "' "
	cQry3 += "AND SPH.PH_MAT = '" + aDds_[NXN,4] + "' "       
	cQry3 += "AND SPH.PH_DATA = '" + aDds_[NXN,7] + "' "
	cQry3 += "AND (SPH.PH_ABONO <> '' OR SPH.PH_PD IN ('519','504') ) "
	cQry3 += "AND SPH.D_E_L_E_T_ <> '*' "
	cQry3 := CHANGEQUERY(cQry3)                  
			                                   
	If Select("VRB_3") > 0
		dbSelectArea("VRB_3")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry3 NEW ALIAS "VRB_3" 
		                                                                   
	DBSelectArea("VRB_3") 
	dbGoTop()          
	While !VRB_3->(EOF()) 	
		  	 
		  	__Apont	:= .T.
	  		__lTrm	:= .F.   
		  	nHoras 	:= 0  
		  	nHoras1	:= 0  
		  	nPos0	:= 0 
		  	nHoras 	:= VRB_3->PH_QTABONO      
		  	nHoras1	:= VRB_3->PH_QUANTC
                                                              
            If (nPos0 := Ascan(aTrm_, { |x| (VRB_3->PH_FILIAL + VRB_3->PH_MAT) = (x[01]+ x[04]) })) > 0
                
               	If VRB_3->PH_DATA >= aTrm_[nPos0,5] .And. VRB_3->PH_DATA <= aTrm_[nPos0,6]      
                	
               			aDds_[nxn,21] := "TREINAMENTO" 
	                   //	__lTrm		  := .T.               	
		                	
               	EndIf
			
			EndIf
				
	   //		If !(__lTrm) 
				
		  		aDds_[nxn,12]	:=	AllTrim(VRB_3->PH_ABONO) 
		  		aDds_[nxn,13]	:=	POSICIONE("SP6",1,XFILIAL("SP6") + VRB_3->PH_ABONO, "P6_DESC") 
		  		aDds_[nxn,14]	:=	AllTrim(Transform( nHoras , "@R 999.99"))  		  				 
 				aDds_[nxn,19]	:= POSICIONE("SP9",1,XFILIAL("SP9") + VRB_3->PH_PD, "P9_DESC") 
		  		aDds_[nxn,20]	:=	AllTrim(Transform( nHoras1 , "@R 999.99"))    		  				 
			  	
	   //	  	EndIf

		VRB_3->(dbSkip())
	EndDo
				
	If Select("VRB_3") > 0 
		dbSelectArea("VRB_3")
	    dbCloseArea()
	EndIf    
	
	If !(__Apont)

			nPos9 := 0
			 If (nPos9 := Ascan(aTrm_, { |x| (aDds_[nxn,1] + aDds_[nxn,4]) = (x[01]+ x[04]) })) > 0
	
				If aDds_[NXN,7] >= aTrm_[nPos9,5] .And. aDds_[NXN,7] <= aTrm_[nPos9,6]      
	                	
	           			aDds_[nxn,21] := "TREINAMENTO" 
			                	
	          	EndIf   
	   
	   		EndIf
	
	EndIf
	
Next                               

	
RestArea(xArea5)
Return   
               
*---------------------------------------------------------*
//GRAVANDO DADOS NA PLANILHA //
*---------------------------------------------------------*
Static Function fGrvPl(lEnd)

Local xnx 				:= 0  
Local cFi__				:= ""
Local cMat__			:= ""
Local cCC__		 		:= ""
Local cPis__			:= ""
Local cFunc__	 		:= ""
Local cNome__	 		:= ""
Local dDtaAdm__			:= ""
Local dDtaDem__			:= ""
Local dDtaMarc__ 		:= "" 
Local dDtaAux__			:= ""
Local n1E__		   		:= 0
Local n1S__		  		:= 0
Local n2E__		  		:= 0
Local n2S__		 		:= 0
Local cCod__			:= ""
Local cDesc__	 		:= ""   
Local cEve__			:= ""
Local nHrsApo__			:= 0
Local nHrsAbo__			:= 0
Local nPosX		   		:= 0   
Local nPosW				:= 0 
Local cDSeman__	  		:= ""
Local cOcorre___		:= ""

/*
CRIANDO O CABECALHO E AS ABAS DA PLANILHA EXCEL
*/

// 1- ABA -> DADOS GERADOS
oExcel:ADDWORKSHEET	("Marcacoes") 
oExcel:ADDTABLE 	("Marcacoes", "Analítico")
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Filial'				,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Centro de Custo'		,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Matricula'			,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'PIS'	 				,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Funcao' 		   		,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Nome'	 			,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Data Admissao'		,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Data Demissao'		,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Data Marcacao'		,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Dia da Semana'		,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Entrada'				,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'S. Almoco'			,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'E. Almoco'	   		,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Saida'				,1 ,1)
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Desc Evento'			,1 ,1)   
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Desc Abono'			,1 ,1)  
oExcel:ADDCOLUMN	("Marcacoes", "Analítico",'Ocorrencia'			,1 ,1)       

//INICIANDO A GRAVACAO DOS DADOS NA PLANILHA//

Set Century on

For xnx := 1 To Len(aDds_)                 


  
	/*
	// ZERANDO AS VARIAVEIS
	*/

	cFi__			:= ""
	cMat__			:= ""
	cCC__			:= ""
	cPis__			:= ""
	cFunc__	 		:= ""
	cNome__	  		:= ""
	dDtaAdm__  		:= ""
	dDtaDem__  		:= ""
	dDtaDem__1		:= ""
	dDtaMarc__ 		:= ""
	cCod__			:= ""
	cDesc__			:= ""
	cEve__			:= ""      
	cDSeman__		:= ""    
	cOcorre___		:= ""
	nHrsApo__  		:= 0
	n1E__			:= 0
	n1S__			:= 0
	n2E__			:= 0
	n2S__			:= 0
	nHrsAbo__		:= 0 
	nPosX	   		:= 0 
	nPosW			:= 0 

	
	/*
	// CARREGANDO AS VARIAVEIS
	*/

	cFi__			:= aDds_[xnx,1]
	cCC__			:= aDds_[xnx,3]
	cMat__			:= aDds_[xnx,4]
	cPis__			:= aDds_[xnx,16]
	cFunc__	 		:= aDds_[xnx,17]
	cNome__	  		:= aDds_[xnx,5]
	dDtaAdm__  		:= Stod(aDds_[xnx,6])
	dDtaDem__  		:= stod(aDds_[xnx,18])
	dDtaMarc__		:= Stod(aDds_[xnx,7])
	n1E__			:= aDds_[xnx,8]
	n1S__			:= aDds_[xnx,9]
	n2E__			:= aDds_[xnx,10]
	n2S__			:= aDds_[xnx,11]
	cCod__			:= aDds_[xnx,12]
	cDesc__	   		:= aDds_[xnx,13]
	nHrsAbo__  		:= aDds_[xnx,14]
	cEve__			:= aDds_[xnx,19]
	nHrsApo__  		:= aDds_[xnx,20]   
	cOcorre___		:= aDds_[xnx,21]       
	
	    
	//REALIZANDO TRATAMENTO PARA APURAR O DIA DA SEMANA
	If Dow(dDtaMarc__) == 1
		cDSeman__ := "Domingo"
	ElseIf Dow(dDtaMarc__) == 2
		cDSeman__ := "Segunda - Feira"
	ElseIf Dow(dDtaMarc__) == 3
		cDSeman__ := "Terca - Feira"		
	ElseIf Dow(dDtaMarc__) == 4
		cDSeman__ := "Quarta - Feira"
	ElseIf Dow(dDtaMarc__) == 5
		cDSeman__ := "Quinta - Feira"
	ElseIf Dow(dDtaMarc__) == 6
		cDSeman__ := "Sexta - Feira"
	Else
		cDSeman__ := "Sabado"
	EndIf	
	
	//REALIZANDO TRATAMENTO PARA DESCRICAO DA FUNCAO REAL
   	If ( nPosW := Ascan(aSr7_, { |x| Alltrim(cFi__) + Alltrim(cMat__) =  AllTrim(x[01])+ AllTrim(x[02])  }) ) > 0  
   		
   		If dDtaMarc__ < StoD(aSr7_[nPosW,3]) 
   			cFunc__ := aSr7_[nPosW,4]
   		EndIf
   	
   	EndIf
	
	
	aSort( aCC__,,,{ |x,y| x[1] + x[4] + x[5] < y[1] + y[4] + y[5] } ) 
	//Realizando Tratamento para ajuste do rateio de Centro de Custo
	If ( nPosX := Ascan(aCC__, { |x| Alltrim(cFi__) + Alltrim(cMat__) =  AllTrim(x[01])+ AllTrim(x[04])  }) ) > 0 
		//Comparando as Datas de Marcacao x Data da Transferencia(rateio)
		If 	aCC__[nPosX,7] == 2 
		
			If aCC__[nPosX,6] == "P" .And. aCC__[nPosX+1,6] == "D"
	    	
				If (dDtaMarc__ > StoD(aCC__[nPosX,5])) .And. (dDtaMarc__ < StoD(aCC__[nPosX+1,5]))
					cCC__ := aCC__[nPosX,3]  
				Else
					Loop
				EndIf 
			                                          	
			EndIf 
		
		Else 
    	
	    	If aCC__[nPosX,6] == "A"
	    	
				If dDtaMarc__ < StoD(aCC__[nPosX,5])
					cCC__ := aCC__[nPosX,3]  
				EndIf 
				
	    	ElseIf aCC__[nPosX,6] == "D"
	    	
				If dDtaMarc__ < StoD(aCC__[nPosX,5])
					cCC__ := aCC__[nPosX,3]  
				Else
					Loop
				EndIf 
			
			ElseIf aCC__[nPosX,6] == "P"
	    	
				If dDtaMarc__ > StoD(aCC__[nPosX,5])
					cCC__ := aCC__[nPosX,3]  
				Else
					Loop
				EndIf 
			                                          	
			EndIf  
		
		EndIf
			
	EndIf		

	//Ajustando a descricao da Ocorrencia - Quando existir abono
	If !EMPTY(cCod__)
		If cCod__ $ ("001/004/010/005/013/012/009/008")
			cOcorre___ := cDesc__
		Else 
			If Empty(cOcorre___)
				cOcorre___ := "HORARIO - JUSTIFICADO"
			EndIf	
		EndIf
	EndIf		                     
	
	If dDtaDem__ == dDtaMarc__
		cOcorre___	:= "DEMISSAO"   
		dDtaDem__1	:= dtoC(dDtaDem__)
	Else
		dDtaDem__1	:= ""
	EndIf
	
	If xnx > 1 .And. !Empty(dDtaDem__)
		If dDtaMarc__ > dDtaDem__
			Loop
		EndIf
	EndIf
   
    //Ajustando Data Admissao E Data Marcacao                                          
	dDtaAdm__	:= (Substr(DtoS(dDtaAdm__),7,2) + "/" + Substr(DtoS(dDtaAdm__),5,2) + "/" + Substr(DtoS(dDtaAdm__),3,2))  
	dDtaMarc__	:= (Substr(DtoS(dDtaMarc__),7,2) + "/" + Substr(DtoS(dDtaMarc__),5,2) + "/" + Substr(DtoS(dDtaMarc__),3,2))    

	//Ajustando Data Demissao
	If !Empty(dDtaDem__1)
		dDtaDem__1	:= (Substr(DtoS(CTOD(dDtaDem__1)),7,2) + "/" + Substr(DtoS(CTOD(dDtaDem__1)),5,2) + "/" + Substr(DtoS(CTOD(dDtaDem__1)),3,2))  
	EndIf   
		
    //Ajustando Descricao Ocorrencia 
    If Empty(cOcorre___)
    	
		If  Alltrim(cEve__) == Alltrim("AFASTAMENTO TEMPORARIO DOENCA SUPERIOR 15 DIAS")
			cOcorre___ := "AFAST AUX DOENCA"
		ElseIf Alltrim(cEve__) == Alltrim("AFASTAMENTO TEMPORARIO POR MOTIVO LICENCA GESTANTE")
			cOcorre___ := "AFAST LIC GESTANTE"
		ElseIf Alltrim(cEve__) == AllTrim("AFASTAMENTO TEMPORARIO ACIDENTE TRABALHO SUP. 15 DIAS")
			cOcorre___ := "AFAST ACID TRABALHO"  
		ElseIf Alltrim(cEve__) == "FERIAS"	
			cOcorre___ := "FERIAS" 
		ElseIf Alltrim(cEve__) == "FALTA 1/2 AUT"
			cOcorre___ := "HORARIO - JUSTIFICADO" 
		Else
			If EMPTY(cCod__)  .And. EMPTY(cOcorre___)
				cOcorre___ := cEve__
			EndIf
		EndIf  
	
	EndIf		
		
			
	oExcel:ADDROW		("Marcacoes", "Analítico",{   cFi__,;
													  cCC__,;
													  cMat__,;
													  cPis__,;
													  cFunc__,;
													  cNome__,;
													  dDtaAdm__,;
													  dDtaDem__1,;
													  dDtaMarc__,;
													  cDSeman__,;
													  n1E__,;
													  n1S__,;
													  n2E__,;
													  n2S__,;  
													  cEve__,; 
													  cDesc__,;
													  cOcorre___})
																			  
Next

Set Century Off
Return

*----------------------------------------------------------------------------------*
//CARREGANDO INFORMACOES DE AFASTAMENTO //
*----------------------------------------------------------------------------------*
Static Function _fSraSr8(lEnd)    

Local aArea 		:= GetArea()
Local cQry0 		:= ""    
Local dDta1__	
Local dDta2__	     
Local nn			:= 0 
Local aAfast__	:= {}              
Local nPoxx		:= 0 

cQry0 := "SELECT * FROM " + RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("SR8") + " SR8 "
cQry0 += "WHERE SRA.RA_FILIAL >= '" + cFilDe + "' AND SRA.RA_FILIAL <= '" + cFilAte + "' "
cQry0 += "AND SRA.RA_MAT >= '" + cMatDe + "' AND SRA.RA_MAT <= '" + cMatAte + "' "
//cQry0 += "AND SRA.RA_CC >= '" + cCCDe + "' AND SRA.RA_CC <= '" + cCCAte + "' "
//cQry0 += "AND SRA.RA_TNOTRAB >= '" + cTurnDe + "' AND SRA.RA_TNOTRAB <= '" + cTurnAte + "' "
//cQry0 += "AND SRA.RA_REGRA >= '" + cRegDe + "' AND SRA.RA_REGRA <= '" + cRegAte + "' "              
cQry0 += "AND ((SR8.R8_DATAINI >= '" + dPerIni + "' AND SR8.R8_DATAINI <= '" + dPerFim + "') "
cQry0 += "OR (SR8.R8_DATAFIM >= '" + dPerIni + "' AND SR8.R8_DATAFIM <= '" + dPerFim + "') "   
cQry0 += "OR (SR8.R8_DATAINI <= '" + dPerIni +"' AND SR8.R8_DATAFIM >= '" +dPerFim + "') "
cQry0 += "OR (SR8.R8_DATAFIM = '')) "
cQry0 += "AND SRA.RA_FILIAL = SR8.R8_FILIAL "
cQry0 += "AND SRA.RA_MAT = SR8.R8_MAT "
cQry0 += "AND SRA.D_E_L_E_T_ <> '*' "
cQry0 += "AND SR8.D_E_L_E_T_ <> '*' "

cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry0 NEW ALIAS "VRB_0" 
		                                                                   
	DBSelectArea("VRB_0") 
	dbGoTop()          
	While !VRB_0->(EOF()) 

		nn 			:= 0   
		nPoxx		:= 0 
		dDta1__ 	:= STOD(VRB_0->R8_DATAINI)
		dDta2__ 	:= STOD(VRB_0->R8_DATAFIM)
		
		If dDta1__ < MV_PAR11
			dDta1__ := MV_PAR11
		EndIf
		
		If dDta2__ > MV_PAR12
			dDta2__ := MV_PAR12
		EndIf
		
		For nn := dDta1__ to dDta2__
			 		
			If ( nPoxx := Ascan(aDds_, { |x| (VRB_0->RA_FILIAL + VRB_0->RA_MAT +  DTOS(nn)) = x[15] })) > 0				
                        aDds_[nPoxx,19] := AllTrim(fDesc("SX5","30"+VRB_0->R8_TIPO,"X5_DESCRI"))
  			EndIf
			
			dDta1__++
		
		Next
		
		VRB_0->(dbSkip())
	EndDo
	
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf

	
RestArea(aArea)
Return

*------------------------------------------------------*
//REALIZANDO TRATAMENTO DO RATEIO DE CENTRO DE CUSTO //
*------------------------------------------------------*
Static Function _fRateioCC(lEnd)    

Local aAreaX 		:= GetArea()
Local cQry0 	 	:= ""   
Local lDE__			:= .F.
Local lPARA__		:= .F.  
Local nw		                   
Local NNN			:= 0
Local nPS_0			:= 0                                               
Local nPS_1			:= 0
Local dDtaIni__    	:= ""
Local dDtaFim__ 	:= ""  
Local cDescc__		:= ""   
Local cDescFunc__	:= ""   
Local dTrIni		:= "" //Substr(dPerIni,1,6) + "01"
Local dTrFim		:= dPerFim                      

dTrIni := Substr(DtoS((StoD(dPerIni) - 30)),1,6) + StrZero(DAY(STOD(dPerIni)),2)

cQry0 := "SELECT * FROM " + RETSQLNAME("SRE") + " SRE "
cQry0 += "WHERE SRE.RE_FILIALD >= '" + cFilDe + "' AND SRE.RE_FILIALP <= '" + cFilAte + "' "

cQry0 += "AND SRE.RE_MATD >= '" + cMatDe + "' AND SRE.RE_MATD <= '" + cMatAte + "' "

cQry0 += "AND (SRE.RE_CCD >= '0065010102' AND SRE.RE_CCD <= '0065015001' "        
cQry0 += "OR SRE.RE_CCP >= '0065010102' AND SRE.RE_CCP <= '0065015001') "        
//cQry0 += "AND SRE.RE_XDTREAL >= '" + dPerIni + "' AND SRE.RE_XDTREAL <= '" + dPerFim + "' "
cQry0 += "AND SRE.RE_FILIALD = SRE.RE_FILIALP "
cQry0 += "AND SRE.RE_MATD = SRE.RE_MATP "
cQry0 += "AND SRE.RE_XDTREAL >= '" + dTrIni + "' AND SRE.RE_XDTREAL <= '" + dTrFim + "' "
cQry0 += "ORDER BY RE_FILIAL, RE_XDTREAL "
cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry0 NEW ALIAS "VRB_0" 
		                                                                   
	DBSelectArea("VRB_0") 
	dbGoTop()          
	While !VRB_0->(EOF())  
	
			*----------------------------*
			//REINICIANDO AS VARIAVEIS //
			*----------------------------*
			dDtaIni__   := ""
			dDtaFim__ 	:= ""  
			cDescc__	:= ""   
			cDescFunc__	:= ""
			nw			:= CTOD("//")  
			lDE__		:= .F. 
			lPARA__ 	:= .F. 
			NNN			:= 1
			
			*------------------------------------*
			//VERIFICANDO TIPO DE TRANSFERENCIA //
			//TRANSFERENCIA: ENTRADA ou SAIDA   //
			*------------------------------------*
	
			If  VRB_0->RE_CCD >=  cCCDe  .AND. VRB_0->RE_CCD <= cCCAte 
				lDE__ 	:= .T.
			EndIf
			
			If VRB_0->RE_CCP >=  cCCDe  .AND. VRB_0->RE_CCP <= cCCAte 
				lPARA__ := .T.
			EndIf
			
			
			*---------------------------------------------------------------------------------------------*
			//CASO O FUNCIONARIO ESTAVA TRABALHANDO PARA HONDA E FOI TRANSFERIDO PARA OUTRO CLIENTE     // 
			//-->> NESTE CASO DEVO ADICIONAR AO ARRAY POIS O MESMO NAO SERA FILTRADO NA FUNCAO U__fSra()//
			*---------------------------------------------------------------------------------------------*			
		    If VRB_0->RE_FILIALD <> VRB_0->RE_FILIALP
				If lDE__ 
			
					fPosReg("SRA",1,ALLTRIM(VRB_0->RE_FILIALD)+ALLTRIM(VRB_0->RE_MATD)) 
			
				ElseIf lPARA__
			
					fPosReg("SRA",1,ALLTRIM(VRB_0->RE_FILIALP)+ALLTRIM(VRB_0->RE_MATP))
			
				EndIf  
			Else
				fPosReg("SRA",1,ALLTRIM(VRB_0->RE_FILIALD)+ALLTRIM(VRB_0->RE_MATD)) 
			EndIf
			
			If   lDE__ .Or. lPARA__
				
				cDescc__	:= POSICIONE("CTT",1,xFILIAL("CTT") + SRA->RA_CC, "CTT_DESC01") 
				cDescFunc__	:= POSICIONE("SRJ",1,xFILIAL("SRJ") + SRA->RA_CODFUNC, "RJ_DESC") 
			                                              
				dDtaIni__   := StoD(dPerIni)
				dDtaFim__ 	:= StoD(dPerFim)
					
				If (dDtaFim__ > SRA->RA_DEMISSA) .And. !Empty(SRA->RA_DEMISSA)
		   			dDtaFim__ := SRA->RA_DEMISSA    
	   			EndIf		  
					
				If SRA->RA_ADMISSA > dDtaIni__
					dDtaIni__ := SRA->RA_ADMISSA
				EndIf
					
				For nw := dDtaIni__ to dDtaFim__
	  
				  	nPS_0 := 0 
					If ( nPS_0 := Ascan(aDds_, { |x| (SRA->RA_FILIAL + SRA->RA_MAT + DtoS(nw) ) = (x[01] + X[04] + X[07] ) })) = 0				

	  																			
							aADd(aDds_,{SRA->RA_FILIAL,;								 	//[1]  - FILIAL
									          SRA->RA_CC,; 									//[2]  - CENTRO DE CUSTO
							         		cDescc__,;	   									//[3]  - DESC CENTRO DE CUSTO
									  			 SRA->RA_MAT,;								//[4]  - MATRICULA
									             SRA->RA_NOME,;	 							//[5]  - NOME
									 DtoS(SRA->RA_ADMISSA),;								//[6]  - DTA ADMISSAO	
							 					  DtoS(nw),;	 							//[7]  - DTA MARCACAO
												 "0",;										//[8]  - 1 ENTRADA
												 "0",;										//[9]  - 1 SAIDA
												 "0",;										//[10] - 2 ENTRADA
												 "0",;										//[11] - 2 SAIDA
												 "",;										//[12] - COD ABONO
												 "",;										//[13] - DESC ABONO
												 "0",;							    		//[14] - QTD HORAS ABONADA
						(SRA->RA_FILIAL + SRA->RA_MAT + DtoS(nw)),;		  					//[15] - CHAVE DE PESQUISA
						SRA->RA_PIS,;                                        	         	//[16] - PIS
						cDescFunc__,;									  					//[17] - DESC FUNCAO
						DtoS(SRA->RA_DEMISSA),;		                                        //[18] - DATA DEMISSAO
						"",;                                                                //[19] -  DESC EVENTO
						"0",;                                                               //[20] - QTD APONTADA
						""})																//[21] - DESC TREINAMENTO
					EndIf
												
			   	dDtaIni__ ++
			   	Next

			EndIf
			
			*-----------------------------------------*
			//ADICIONANDO REGISTRO DE TRANSFERENCIA //    
			*-----------------------------------------* 
			
				*----------------------------------------------------------------------------------------------*
				//CONSULTANDO A QUANTIDADE DE TRANSFERENCIA DENTRO DO MESMO PERIODO ANTES DE INCLUIR NO ARRAY //							                                          
				*----------------------------------------------------------------------------------------------*
				nPS_1 := 0
				If ( nPS_1 := Ascan(aCC__, { |x| (ALLTRIM(SRA->RA_FILIAL) + ALLTRIM(SRA->RA_MAT )) = (ALLTRIM(x[01]) + ALLTRIM(X[04]) ) })   ) > 0	
					NNN 			:= 2
			   		aCC__[nPS_1,7] 	:= NNN
				EndIf
			
			If   lDE__  .And.  lPARA__
			
				aADd(aCC__,{VRB_0->RE_FILIALD,;
	      		                VRB_0->RE_CCD,;
		       	POSICIONE("CTT",1,XFILIAL("CTT") + VRB_0->RE_CCD, "CTT_DESC01"),;	
				               VRB_0->RE_MATP,;
							   VRB_0->RE_XDTREAL,"A",NNN}) 
			ElseIf   lDE__   
			
				aADd(aCC__,{VRB_0->RE_FILIALD,;
	      		                VRB_0->RE_CCD,;
		       	POSICIONE("CTT",1,XFILIAL("CTT") + VRB_0->RE_CCD, "CTT_DESC01"),;	
				               VRB_0->RE_MATP,;
							   VRB_0->RE_XDTREAL,"D",NNN}) 
			
			ElseIf  lPARA__	 
			
					aADd(aCC__,{VRB_0->RE_FILIALP,;
	      		                VRB_0->RE_CCP,;
		       	POSICIONE("CTT",1,XFILIAL("CTT") + VRB_0->RE_CCP, "CTT_DESC01"),;	
				               VRB_0->RE_MATP,;
							   VRB_0->RE_XDTREAL,"P",NNN})
			
			EndIf 
			
		
		VRB_0->(dbSkip())
	EndDo
	
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf

	
RestArea(aAreaX)
Return

*----------------------------------------------------------------------------------*
//CARREGANDO INFORMACOES DE ALTERACAO DE FUNCAO //
*----------------------------------------------------------------------------------*
Static Function _fSr7(lEnd)    

Local aArea 		:= GetArea()
Local cQry_ 		:= ""      
Local nVzs__		:= 0 
Local cChv__		:= "" 
Local nPos			:= 0 

cQry_ := "SELECT  SR7.R7_FILIAL, SR7.R7_MAT, SR7.R7_DATA, SR7.R7_DESCFUN FROM " + RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("SR7") + " SR7 "
cQry_ += "WHERE SRA.RA_FILIAL >= '" + cFilDe + "' AND SRA.RA_FILIAL <= '" + cFilAte + "' "
cQry_ += "AND SRA.RA_MAT >= '" + cMatDe + "' AND SRA.RA_MAT <= '" + cMatAte + "' "
cQry_ += "AND SRA.RA_CC >= '" + cCCDe + "' AND SRA.RA_CC <= '" + cCCAte + "' "
cQry_ += "AND SRA.RA_TNOTRAB >= '" + cTurnDe + "' AND SRA.RA_TNOTRAB <= '" + cTurnAte + "' "
cQry_ += "AND SRA.RA_REGRA >= '" + cRegDe + "' AND SRA.RA_REGRA <= '" + cRegAte + "' "            
cQry_ += "AND SRA.RA_FILIAL = SR7.R7_FILIAL "
cQry_ += "AND SRA.RA_MAT = SR7.R7_MAT "
cQry_ += "AND SRA.D_E_L_E_T_ <> '*' "
cQry_ += "AND SR7.D_E_L_E_T_ <> '*' "
cQry_ += " GROUP BY	SR7.R7_FILIAL, SR7.R7_MAT, SR7.R7_DATA, SR7.R7_DESCFUN "
cQry_ += " ORDER BY SR7.R7_FILIAL, SR7.R7_MAT, SR7.R7_DATA DESC  "
cQry_ := CHANGEQUERY(cQry_)                
	                                   
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "VRB_0" 
		                                                                   
	DBSelectArea("VRB_0") 
	dbGoTop()          
	While !VRB_0->(EOF()) 
		
		nPos := 0 
		nVzs__++ 
		
		If (cChv__ <> (VRB_0->R7_FILIAL + VRB_0->R7_MAT))
			nVzs__ := 1                
		EndIf
		
		If (nVzs__ == 1) 	
		 	
			aADd(aSr7_,{VRB_0->R7_FILIAL,;
						VRB_0->R7_MAT,;
						VRB_0->R7_DATA,; 
						"",;													
						VRB_0->R7_DESCFUN})
	
		ElseIf nVzs__ = 2
		       
			If ( nPos := Ascan(aSr7_, { |x| (VRB_0->R7_FILIAL + VRB_0->R7_MAT) = (X[1]+X[2]) })) > 0 
				aSr7_[nPos,4] := VRB_0->R7_DESCFUN
			EndIf
				
		EndIf
		
		cChv__	:= (VRB_0->R7_FILIAL + VRB_0->R7_MAT)
		VRB_0->(dbSkip())
		
	EndDo
	
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf

	
RestArea(aArea)
Return