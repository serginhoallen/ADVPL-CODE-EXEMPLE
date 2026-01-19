#include "rwmake.ch"     
#include "topconn.ch"

User Function ArqEspPon()

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Local nOpca := 0
Private cComp		:= ""                                                                          
Private cPerg   	:= PADR("07ARQESPPON",LEN(SX1->X1_GRUPO))  
Private aRegs		:= {} 
Private lFez		:= .F.
Private cMsg		:= ""
Private cFilX		:= ""
Private cMatX		:= ""  


cCadastro := OemToAnsi("Gerando arquivo de Espelho de Ponto") 

aAdd(aRegs,{cPerg,'01','Executa a Rotina ?','','','mv_chh','C',01,0,0,'C','           ','mv_par13','1 - Sim    ','','','','','','','','','','            ','','','','','              ','','','','','               ','','','','   ','','',''})

AjustaSx1(aRegs)
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Gerando arquivo de Espelho de Ponto") ) 
		
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
FormBatch( cCadastro, aSays, aButtons )
			
If nOpca == 1 .And. MV_PAR01 == 1
	Processa({|lEnd| RunCont(),"Gerando ..."}) 
Endif	

Return

Static Function RunCont()   

Local nRet			:= 0 
Local xnx			:= 0 
Local cDscEmp_		:= ""
Local cPathArq 		:= ""
Private cPerPon  	:= ""
Private cTxt__		:= ""
Private aPeriod_	:= {}
Private aFunc__		:= {}
Private aMarc__		:= {}
Private aPont__		:= {}
Private aAbono__	:= {}
Private aReult__	:= {}    
Private aSaldo__	:= {}

If cEmpAnt == "02"
	cDscEmp_ := "konecta"
Else
	cDscEmp_ := "comdata"
EndIf

MsAguarde({|lEnd| _fFilPer(@lEnd)},"Carregando...","Carregando Periodos ...",.T.)

For xnx := 1 To Len(aPeriod_)

	cPerPon  := ""
	cPathArq := "C:\TEMP\" + cDscEmp_ + "_espelhopto_"
	cPerPon  := aPeriod_[xnx,1]
	cPathArq := cPathArq + cPerPon + "_" + DTOS(date()) + SUBSTR( TIME(), 1, 2) + SUBSTR( TIME(), 4, 2) + SUBSTR( TIME(), 7, 2) + ".TxT"

	If File(cPathArq)
		nRet:= Aviso("Atencao","Arquivo ja existe, continua ?",{"SIM","NAO"})
	EndIf
	
	If nRet = 2   // 1 = SIM 2 = NAO
		Return Nil
	EndIF

	nHandle	:= FCREATE(cPathArq)

	IF Ferror() # 0 .AND. nHandle = -1
		cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
		Aviso( "Atencao", cMsg, { "OK" } ) 
		Return
	EndIF

	//GRAVANDO REGISRO TIPO - 0 PERIODO
	cTxt__	:= ""
	cTxt__	:= "0£" + DtoC(StoD(Substr(cPerPon,1,8))) + "£" + DtoC(StoD(Substr(cPerPon,9,8)))   + "£" + DtoS(date()) + "£" + StrTran(Time(),":","") + "£" + "DIARIO"
	fWrite(nHandle,cTxt__+Chr(13)+chr(10))

	MsAguarde({|lEnd| _fFilFunc(@lEnd)},"Filtrando...","Selecionando Funcionarios ...",.T.)

	MsAguarde({|lEnd| _fFilMarc(@lEnd)},"Filtrando...","Selecionando Marcacoes ...",.T.)

	MsAguarde({|lEnd| _fFilApon(@lEnd)},"Filtrando...","Selecionando Apontamentos ...",.T.)

	MsAguarde({|lEnd| _fFilABon(@lEnd)},"Filtrando...","Selecionando Abonos ...",.T.)

	MsAguarde({|lEnd| _fFilResult(@lEnd)},"Filtrando...","Selecionando Resultados ...",.T.)

	MsAguarde({|lEnd| fFilSldBH(@lEnd)},"Filtrando...","Selecionando Saldo BH ...",.T.) 

	MsAguarde({|lEnd| _fFilTrTur(@lEnd)},"Filtrando...","Selecionando Troca de Turno ...",.T.)

	MsAguarde({|lEnd| _fFilAfa(@lEnd)},"Filtrando...","Selecionando Afastamentos ...",.T.) 
	
	MsAguarde({|lEnd| _fFilFer(@lEnd)},"Filtrando...","Selecionando Feriados ...",.T.) 
	

FClose(nHandle)
Next

cMsg := "Arquivo gerado com sucesso !"
Aviso( "Atencao", cMsg, { "OK" } ) 

Return

*----------------------*
//CARREGANDO PERIODOS //                                                                              
*----------------------*                                        
Static Function _fFilPer(lEnd)

Local cQry_ := ""

cQry_ := " SELECT DISTINCT(P8_PAPONTA) PERIODO FROM " + RETSQLNAME("SP8")
cQry_ += " WHERE D_E_L_E_T_ <> '*' AND P8_PAPONTA <> '' "
cQry_ += " ORDER BY P8_PAPONTA "
cQry_ := CHANGEQUERY(cQry_)                  
	                                   
If Select("XFUNC") > 0
	dbSelectArea("XFUNC")
    dbCloseArea()
EndIf
	
TCQUERY cQry_ NEW ALIAS "XFUNC" 
	                                                                   
DBSelectArea("XFUNC") 
dbGoTop()          
While !XFUNC->(EOF()) 
		
		aADd(aPeriod_,{XFUNC->PERIODO})

	XFUNC->(dbSkip()) 
EndDo
			
If Select("XFUNC") > 0 
	dbSelectArea("XFUNC")
    dbCloseArea()
EndIf  

Return() 

*--------------------------*
//FILTRANDO FUNCIONARIOS  //                                                                              
*--------------------------*                                        
Static Function _fFilFunc(lEnd)

Local cQry_ 	:= "" 

	cQry_ := ""
	cQry_ += " SELECT RA_FILIAL, RA_MAT, RA_NOMECMP, RA_SITFOLH, RA_CC, RA_CODFUNC, RA_TNOTRAB, RA_DEPTO, RA_DEMISSA FROM " + RETSQLNAME("SRA") + " A "
	cQry_ += " WHERE 1=1 " 
	cQry_ += " AND (A.RA_DEMISSA = '' OR A.RA_DEMISSA >= '" + Substr(cPerPon,1,8) + "') "
	cQry_ += " AND A.RA_REGRA <> '05' " //05 - LIBERADO DE MARCACAO
	cQry_ += " AND A.RA_AFASFGT NOT IN ('N1','N2','N3') " 
	cQry_ += " AND A.D_E_L_E_T_ <> '*' "
	cQry_ += " ORDER BY  RA_FILIAL, RA_MAT, RA_NOMECMP, RA_SITFOLH, RA_CC, RA_CODFUNC, RA_TNOTRAB, RA_DEPTO "
	cQry_ := CHANGEQUERY(cQry_)                  
										
	If Select("XFUNC") > 0
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "XFUNC" 
																		
	DBSelectArea("XFUNC") 
	dbGoTop()          
	While !XFUNC->(EOF()) 
			
			//01 - PER PONTO
			//02 - FILIAL
			//03 - MATRICULA
			//04 - MOME  
			//05 - SITUACAO DA FOLHA
			//06 - COD CC
			//07 - COD FUNCAO
			//08 - COD TURNO			
			//09 - COD DEPARTAMENTO
			
			cTxt__ := ""
			cTxt__ := "1£" 
			cTxt__ += XFUNC->RA_FILIAL  + "£"
			cTxt__ += XFUNC->RA_MAT  	+ "£"
			cTxt__ += XFUNC->RA_NOMECMP	+ "£"
			cTxt__ += XFUNC->RA_TNOTRAB + "£"
			cTxt__ += GETADVFVAL("SR6","R6_DESC",XFILIAL("SR6") + AllTrim(XFUNC->RA_TNOTRAB)) + "£"
			cTxt__ += XFUNC->RA_CC  + "£"
			cTxt__ += GETADVFVAL("CTT","CTT_DESC01",XFILIAL("CTT") + AllTrim(XFUNC->RA_CC)) + "£"
			cTxt__ += XFUNC->RA_CODFUNC  + "£"
			cTxt__ += GETADVFVAL("SRJ","RJ_DESC",XFILIAL("SRJ") + AllTrim(XFUNC->RA_CODFUNC)) + "£"
			cTxt__ += XFUNC->RA_DEPTO  + "£"     

			If !Empty(XFUNC->RA_DEPTO)
				cTxt__ += GETADVFVAL("SQB","QB_DESCRIC",XFILIAL("SQB") + AllTrim(XFUNC->RA_DEPTO)) + "£"
			Else
				cTxt__ += Space(05) + "£"
			EndIf
			
			cTxt__ += "MENSALISTA"  + "£"
			If Empty(XFUNC->RA_SITFOLH)
				cTxt__ += "NORMAL" 
			ElseIf XFUNC->RA_SITFOLH = "F"
				cTxt__ += "FERIAS" 
			ElseIf XFUNC->RA_SITFOLH = "A"
				cTxt__ += "AFASTADO" 
			ElseIf XFUNC->RA_SITFOLH = "D"
				cTxt__ += "DEMITIDO" 
			EndIf     
			
			If !Empty(XFUNC->RA_DEMISSA)
				cTxt__ += "£" + DtoC(StoD(XFUNC->RA_DEMISSA))
			Else
		   		cTxt__ += "£" + Space(01)
			EndIf
			
			fWrite(nHandle,cTxt__+Chr(13)+chr(10))

			
		XFUNC->(dbSkip()) 
	EndDo
				
	If Select("XFUNC") > 0 
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf  

Return    


*--------------------------*
//FILTRANDO MARCACOES     //                                                                              
*--------------------------*                                        
Static Function _fFilMarc(lEnd)

Local cQry_ 	:= "" 

	cQry_ := ""
	cQry_ += " SELECT P8_FILIAL, P8_MAT, P8_DATA, P8_DATAAPO, P8_HORA, P8_TPMARCA, P8_TIPOREG FROM " + RETSQLNAME("SP8") + " B, " + RETSQLNAME("SRA") + " A "
	cQry_ += " WHERE 1=1 " 
	cQry_ += " AND B.P8_FILIAL = A.RA_FILIAL "
	cQry_ += " AND B.P8_MAT = A.RA_MAT "	
	cQry_ += " AND (A.RA_DEMISSA = '' OR A.RA_DEMISSA >= '" + Substr(cPerPon,1,8) + "') "
	cQry_ += " AND A.RA_REGRA <> '05' " //05 - LIBERADO DE MARCACAO		
	cQry_ += " AND A.RA_AFASFGT NOT IN ('N1','N2','N3') " 	
	cQry_ += " AND B.P8_PAPONTA = '" + cPerPon + "' "
	cQry_ += " AND B.P8_TPMCREP <> 'D' "
	cQry_ += " AND B.D_E_L_E_T_ <> '*' "
	cQry_ += " AND A.D_E_L_E_T_ <> '*' "	
	cQry_ += " ORDER BY  P8_FILIAL, P8_MAT, P8_ORDEM, P8_DATA, P8_HORA "
	cQry_ := CHANGEQUERY(cQry_)                  
										
	If Select("XFUNC") > 0
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "XFUNC" 
																		
	DBSelectArea("XFUNC") 
	dbGoTop()          
	While !XFUNC->(EOF()) 
			
			//01 - PER PONTO
			//02 - FILIAL
			//03 - MATRICULA
			//04 - DATA
			//05 - HORA
			//06 - ORDEM
			//07 - TIPO REGISTRO				

			cTxt__ := ""
			cTxt__ := "2£" 
			cTxt__ += XFUNC->P8_FILIAL  + "£"
			cTxt__ += XFUNC->P8_MAT  + "£"
			cTxt__ += DtoC(StoD(XFUNC->P8_DATA))  + "£"
			cTxt__ += AllTrim(Str(XFUNC->P8_HORA)) + "£"
			cTxt__ += XFUNC->P8_TPMARCA  + "£"
			If XFUNC->P8_TIPOREG == "I"
				cTxt__ +=  "2" + "£"
			Else
				cTxt__ +=  "1" + "£"
			EndIf
			cTxt__ += DtoC(StoD(XFUNC->P8_DATAAPO))  

			fWrite(nHandle,cTxt__+Chr(13)+chr(10))
			
		XFUNC->(dbSkip()) 
	EndDo
				
	If Select("XFUNC") > 0 
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf  

Return    

*--------------------------*
//FILTRANDO APONTAMENTOS  //                                                                              
*--------------------------*                                        
Static Function _fFilApon(lEnd)

Local cQry_ 	:= "" 

	cQry_ := ""
	cQry_ += " SELECT PC_FILIAL, PC_MAT, PC_DATA, PC_PD, PC_QUANTC FROM " + RETSQLNAME("SPC") + " A, " + RETSQLNAME("SRA") + " B "
	cQry_ += " WHERE 1=1 " 
	cQry_ += " AND A.PC_FILIAL = B.RA_FILIAL "
	cQry_ += " AND A.PC_MAT = B.RA_MAT "	
	cQry_ += " AND (B.RA_DEMISSA = '' OR B.RA_DEMISSA >= '" + Substr(cPerPon,1,8) + "') "
	cQry_ += " AND B.RA_REGRA <> '05' " //05 - LIBERADO DE MARCACAO	   
	cQry_ += " AND B.RA_AFASFGT NOT IN ('N1','N2','N3') " 	
	cQry_ += " AND A.PC_PD <> '502' "
	cQry_ += " AND A.PC_DATA >= '" + Substr(cPerPon,1,8) + "' AND A.PC_DATA <= '" + Substr(cPerPon,9,8) + "' "
	cQry_ += " AND A.D_E_L_E_T_ <> '*' "
	cQry_ += " AND B.D_E_L_E_T_ <> '*' "	
	cQry_ += " ORDER BY  PC_FILIAL, PC_MAT, PC_DATA, PC_PD "
	cQry_ := CHANGEQUERY(cQry_)                  
										
	If Select("XFUNC") > 0
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "XFUNC" 
																		
	DBSelectArea("XFUNC") 
	dbGoTop()          
	While !XFUNC->(EOF()) 
			
			//01 - PER PONTO
			//02 - FILIAL
			//03 - MATRICULA
			//04 - DATA
			//05 - CODIGO EVENTO
			//06 - QUANTIDADE
			
			cTxt__ := ""
			cTxt__ := "3£" 
			cTxt__ += XFUNC->PC_FILIAL  + "£"
			cTxt__ += XFUNC->PC_MAT  + "£"
			cTxt__ += DtoC(StoD(XFUNC->PC_DATA))  + "£"
			cTxt__ += XFUNC->PC_PD  + "£"
			cTxt__ += GETADVFVAL("SP9","P9_DESC",XFILIAL("SP9") + AllTrim(XFUNC->PC_PD)) + "£"
			cTxt__ += AllTrim(Str(XFUNC->PC_QUANTC)) + "£"
			If XFUNC->PC_PD $ ("101/108/109/116") // EVENTOS DE ADICINAL NOTURNO
				cTxt__ += "3" 
			Else
				cTxt__ += GETADVFVAL("SP9","P9_TIPOCOD",XFILIAL("SP9") + AllTrim(XFUNC->PC_PD)) 
			EndIf

			fWrite(nHandle,cTxt__+Chr(13)+chr(10))
			
		XFUNC->(dbSkip()) 
	EndDo
				
	If Select("XFUNC") > 0 
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf  

Return    

*----------------------*
//FILTRANDO ABONOS   //                                                                              
*----------------------*                                        
Static Function _fFilABon(lEnd)

Local cQry_ 	:= "" 

	cQry_ := ""
	cQry_ += " SELECT PK_FILIAL, PK_MAT, PK_DATA, PK_CODABO, PK_HRSABO FROM " + RETSQLNAME("SPK") + " A, " + RETSQLNAME("SRA") + " B, " + RETSQLNAME("SPC") + " C "
	cQry_ += " WHERE 1=1 " 
	cQry_ += " AND A.PK_FILIAL = B.RA_FILIAL "
	cQry_ += " AND A.PK_MAT = B.RA_MAT "	
	cQry_ += " AND (B.RA_DEMISSA = '' OR B.RA_DEMISSA >= '" + Substr(cPerPon,1,8) + "') "
	cQry_ += " AND B.RA_REGRA <> '05' " //05 - LIBERADO DE MARCACAO	 
	cQry_ += " AND B.RA_AFASFGT NOT IN ('N1','N2','N3') " 	
	cQry_ += " AND A.PK_DATA >= '" + Substr(cPerPon,1,8) + "' AND A.PK_DATA <= '" + Substr(cPerPon,9,8) + "' "   
	cQry_ += " AND A.PK_CODEVE <> '117' "
	cQry_ += " AND A.PK_FILIAL = C.PC_FILIAL "
	cQry_ += " AND A.PK_MAT = C.PC_MAT "
	cQry_ += " AND A.PK_CODEVE = C.PC_PD "			
	cQry_ += " AND A.PK_DATA = C.PC_DATA "
	cQry_ += " AND C.PC_PD <> '502' "
	cQry_ += " AND A.D_E_L_E_T_ <> '*' "
	cQry_ += " AND B.D_E_L_E_T_ <> '*' "	
	cQry_ += " AND C.D_E_L_E_T_ <> '*' "	
	cQry_ += " ORDER BY  PK_FILIAL, PK_MAT, PK_DATA, PK_CODABO "
	cQry_ := CHANGEQUERY(cQry_)                  
										
	If Select("XFUNC") > 0
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "XFUNC" 
																		
	DBSelectArea("XFUNC") 
	dbGoTop()          
	While !XFUNC->(EOF()) 
			
			//01 - PER PONTO
			//02 - FILIAL
			//03 - MATRICULA
			//04 - DATA
			//05 - CODIGO ABONO
			//06 - QUANTIDADE
					
			cTxt__ := ""
			cTxt__ := "4£" 
			cTxt__ += XFUNC->PK_FILIAL  + "£"
			cTxt__ += XFUNC->PK_MAT  + "£"
			cTxt__ += DtoC(StoD(XFUNC->PK_DATA))  + "£"
			cTxt__ += XFUNC->PK_CODABO  + "£"
			cTxt__ += GETADVFVAL("SP6","P6_DESC",XFILIAL("SP6") + AllTrim(XFUNC->PK_CODABO)) + "£"
			cTxt__ += AllTrim(Str(XFUNC->PK_HRSABO)) 

			fWrite(nHandle,cTxt__+Chr(13)+chr(10))

		XFUNC->(dbSkip()) 
	EndDo
				
	If Select("XFUNC") > 0 
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf  

Return    

*--------------------------*
//FILTRANDO RESULTADOS   //                                                                              
*--------------------------*
Static Function _fFilResult(lEnd)

Local cQry_ 	:= "" 

	cQry_ := ""
	cQry_ += " SELECT PB_FILIAL, PB_MAT, PB_DATA, PB_PD, PB_HORAS FROM " + RETSQLNAME("SPB") + " A, " + RETSQLNAME("SRA") + " B "
	cQry_ += " WHERE 1=1 "              
	cQry_ += " AND A.PB_FILIAL = B.RA_FILIAL "
	cQry_ += " AND A.PB_MAT = B.RA_MAT "	
	cQry_ += " AND (B.RA_DEMISSA = '' OR B.RA_DEMISSA >= '" + Substr(cPerPon,1,8) + "') "
	cQry_ += " AND B.RA_REGRA <> '05' " //05 - LIBERADO DE MARCACAO    
	cQry_ += " AND B.RA_AFASFGT NOT IN ('N1','N2','N3') " 	
	cQry_ += " AND A.PB_DATA >= '" + Substr(cPerPon,1,8) + "' AND A.PB_DATA <= '" + Substr(cPerPon,9,8) + "' "
	cQry_ += " AND A.D_E_L_E_T_ <> '*' "
	cQry_ += " AND B.D_E_L_E_T_ <> '*' "	
	cQry_ += " ORDER BY  PB_FILIAL, PB_MAT, PB_DATA, PB_PD "
	cQry_ := CHANGEQUERY(cQry_)                  
										
	If Select("XFUNC") > 0
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "XFUNC" 
																		
	DBSelectArea("XFUNC") 
	dbGoTop()          
	While !XFUNC->(EOF()) 
			
			//01 - PER PONTO
			//02 - FILIAL
			//03 - MATRICULA
			//04 - DATA
			//05 - CODIGO VERBA
			//06 - QUANTIDADE
			
			cTxt__ := ""
			cTxt__ := "5£" 
			cTxt__ += XFUNC->PB_FILIAL  + "£"
			cTxt__ += XFUNC->PB_MAT  + "£"
			cTxt__ += DtoC(StoD(XFUNC->PB_DATA))  + "£"
			cTxt__ += XFUNC->PB_PD  + "£"
			cTxt__ += GETADVFVAL("SRV","RV_DESC",XFILIAL("SRV") + XFUNC->PB_PD) + "£"
			cTxt__ += AllTrim(Str(XFUNC->PB_HORAS)) 
			
			fWrite(nHandle,cTxt__+Chr(13)+chr(10))

		XFUNC->(dbSkip()) 
	EndDo
				
	If Select("XFUNC") > 0 
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf  

Return 

*----------------------------------*
//CARREGANDO O SALDO ATUAL DO BH //
*----------------------------------*
Static Function fFilSldBH(lEnd) 

Local cQuery_ 	:= ""
Local nSld__  	:= 0 
Local nny		:= 0  
Local nQtdD__	:= 0
Local nQtdC__	:= 0

cFilX	:= ""
cMatX	:= ""
cQuery_ := ""
cQuery_ := "SELECT PI_FILIAL, PI_MAT, PI_DATA, P9_TIPOCOD, PI_QUANT FROM " + RETSQLNAME("SPI") +" SPI, " + RETSQLNAME("SP9") + " SP9, "  + RETSQLNAME("SRA") + " SRA "
cQuery_ += " WHERE 1=1 "
cQuery_ += " AND SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "      
cQuery_ += " AND (SRA.RA_DEMISSA = '' OR SRA.RA_DEMISSA >= '" + Substr(cPerPon,1,8) + "') "
cQuery_ += " AND SRA.RA_REGRA <> '05' " //05 - LIBERADO DE MARCACAO
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SPI.PI_DATA <= '" + Substr(cPerPon,9,8) + "' " 
cQuery_ += " AND SPI.PI_STATUS = '' "
cQuery_ += " AND SPI.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SP9.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
cQuery_ += " ORDER BY SPI.PI_FILIAL, SPI.PI_MAT, SPI.PI_DATA "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF())             

If (cFilX + cMatX) == (ARQTRB->PI_FILIAL + ARQTRB->PI_MAT) .Or. nny = 0 
    
	If ARQTRB->P9_TIPOCOD == "1" 
		If StoD(ARQTRB->PI_DATA) >= StoD(Substr(cPerPon,1,8))
			nQtdC__:= SomaHoras(nQtdC__,ARQTRB->PI_QUANT)
		EndIf
		nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
	ElseIf ARQTRB->P9_TIPOCOD == "2"                         
		If StoD(ARQTRB->PI_DATA) >= StoD(Substr(cPerPon,1,8))
			nQtdD__:= SomaHoras(nQtdD__,ARQTRB->PI_QUANT)	
		EndIf
		nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANT)		
	EndIf   
	
Else
	
	cTxt__ := ""
	cTxt__ := "6£" 
	cTxt__ += cFilX  + "£"
	cTxt__ += cMatX  + "£"
	If nSld__ >= 0  
		cTxt__ += "1" + "£" //SALDO POSITIVO	
	ElseIf nSld__ < 0		
		cTxt__ += "2" + "£"	//SALDO NEGATIVO
	EndIf
	//cTxt__ += AllTrim(Str(nSld__)) 
	//fWrite(nHandle,cTxt__+Chr(13)+chr(10))

	aADd(aSaldo__,{cFilX, cMatX, cTxt__,AllTrim(Str(nSld__)) ,AllTrim(Str(nQtdD__)),AllTrim(Str(nQtdC__)),""})
    
    nSld__ 	:= 0     
    nQtdD__	:= 0
	nQtdC__	:= 0        
	If ARQTRB->P9_TIPOCOD == "1"
		If StoD(ARQTRB->PI_DATA) >= StoD(Substr(cPerPon,1,8))
			nQtdC__:= SomaHoras(nQtdC__,ARQTRB->PI_QUANT)
		EndIf
		nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
	ElseIf ARQTRB->P9_TIPOCOD == "2"                 
		If StoD(ARQTRB->PI_DATA) >= StoD(Substr(cPerPon,1,8))
			nQtdD__:= SomaHoras(nQtdD__,ARQTRB->PI_QUANT)	
		EndIf
		nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANT)		
	EndIf   
	
EndIf 

nny++		
cFilX	:= ARQTRB->PI_FILIAL
cMatX	:= ARQTRB->PI_MAT
ARQTRB->(dbSkip())
EndDo

//GARANTINDO A GRAVACAO DO ULTIMO REGISTRO
If nny > 0 

	cTxt__ := ""
	cTxt__ := "6£" 
	cTxt__ += cFilX  + "£"
	cTxt__ += cMatX  + "£"
	If nSld__ >= 0  
		cTxt__ += "1" + "£" //SALDO POSITIVO	
	ElseIf nSld__ < 0		
		cTxt__ += "2" + "£"	//SALDO NEGATIVO
	EndIf

	//cTxt__ += AllTrim(Str(nSld__)) 
	//fWrite(nHandle,cTxt__+Chr(13)+chr(10))
	aADd(aSaldo__,{cFilX, cMatX, cTxt__,AllTrim(Str(nSld__)) ,AllTrim(Str(nQtdD__)),AllTrim(Str(nQtdC__)),""})

EndIf

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf         

//Carregando o Saldo Anterior
fSldMA__()

Return   

*--------------------------------------------*
//CARREGANDO O SALDO DO BH DO MES ANTERIOR //
*--------------------------------------------*
Static Function fSldMA__()

Local cQuery_ 	:= ""
Local cChv 		:= ""
Local nSld__  	:= 0 
Local nxn		:= 0

cChv	:= ""
cFilx   := ""
cMatx	:= "" 
nSld__  := 0 

cQuery_ := ""
cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND (SRA.RA_DEMISSA = '' OR SRA.RA_DEMISSA >= '" + Substr(cPerPon,1,8) + "') "
cQuery_ += " AND SRA.RA_REGRA <> '05' " //05 - LIBERADO DE MARCACAO	
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
cQuery_ += " AND SRA.RA_CATFUNC <> 'A' "
cQuery_ += " AND SPI.PI_DATA < '" + Substr(cPerPon,1,8) + "' " 
cQuery_ += " AND SRA.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SPI.D_E_L_E_T_ = ' ' "
cQuery_ += " AND SP9.D_E_L_E_T_ = ' ' "
cQuery_ += " ORDER BY SPI.PI_FILIAL, SPI.PI_MAT, SPI.PI_DATA "
cQuery_ := CHANGEQUERY(cQuery_)                  
                                   
If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB" 
                                                                     
DBSelectArea("ARQTRB") 
dbGoTop()          
While !ARQTRB->(EOF()) 


If cChv == (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
    
	If ARQTRB->P9_TIPOCOD == "1"
		nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
	ElseIf ARQTRB->P9_TIPOCOD == "2"
		nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANT)		
	EndIf   
	
Else

    nPosBh__ := 0 		     
	If (nPosBh__ := ASCAN(aSaldo__,{|x| x[1] + x[2] == cFilx + cMatx })) > 0  	
		aSaldo__[nPosBh__,07] := AllTrim(Str(nSld__))
	EndIf
		 
	nSld__ := 0                   
	If ARQTRB->P9_TIPOCOD == "1"
		nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
	ElseIf ARQTRB->P9_TIPOCOD == "2"
		nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANT)		
	EndIf   
	
EndIf 

cFilx	:= ARQTRB->RA_FILIAL
cMatx	:= ARQTRB->RA_MAT
			
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

If nSld__ > 0 
	nPosBh__ := 0 		     
	If (nPosBh__ := ASCAN(aSaldo__,{|x| x[1] + x[2] == cFilx + cMatx })) > 0  	
		aSaldo__[nPosBh__,07] := AllTrim(Str(nSld__)) 
	EndIf
EndIf

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf            

//GRAVANDO INFORMACOES
For nxn := 1 To Len(aSaldo__)

	cTxt__	:= ""
	cTxt__ 	:= aSaldo__[nxn,3]
	cTxt__ 	+= aSaldo__[nxn,4] + "£"
	cTxt__ 	+= aSaldo__[nxn,5] + "£"
	cTxt__ 	+= aSaldo__[nxn,6] + "£"
	cTxt__ 	+= aSaldo__[nxn,7] 	
	fWrite(nHandle,cTxt__+Chr(13)+chr(10))

Next

Return

*------------------------------*
//FILTRANDO TROCA DE TURNO   //                                                                              
*------------------------------*
Static Function _fFilTrTur(lEnd)

Local cQry_ 	:= "" 

	cQry_ := ""
	cQry_ += " SELECT PF_FILIAL, PF_MAT, PF_DATA, PF_TURNODE, PF_TURNOPA FROM " + RETSQLNAME("SPF") + " A, " + RETSQLNAME("SRA") + " B "
	cQry_ += " WHERE 1=1 "                                         
	cQry_ += " AND A.PF_FILIAL = B.RA_FILIAL "
	cQry_ += " AND A.PF_MAT = B.RA_MAT "
	cQry_ += " AND (B.RA_DEMISSA = '' OR B.RA_DEMISSA >= '" + Substr(cPerPon,1,8) + "') "
	cQry_ += " AND B.RA_REGRA <> '05' " //05 - LIBERADO DE MARCACAO	        
	cQry_ += " AND B.RA_AFASFGT NOT IN ('N1','N2','N3') " 	
	cQry_ += " AND A.PF_DATA >= '" + Substr(cPerPon,1,8) + "' AND A.PF_DATA <= '" + Substr(cPerPon,9,8) + "' "
	cQry_ += " AND A.D_E_L_E_T_ <> '*' "
	cQry_ += " AND B.D_E_L_E_T_ <> '*' "	
	cQry_ += " ORDER BY  PF_FILIAL, PF_MAT, PF_DATA "
	cQry_ := CHANGEQUERY(cQry_)                  
										
	If Select("XFUNC") > 0
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "XFUNC" 
																		
	DBSelectArea("XFUNC") 
	dbGoTop()          
	While !XFUNC->(EOF()) 
			
			//01 - INFORMACAO DO LOTE DE INFORMAÇÕES
			//02 - FILIAL
			//03 - MATRICULA
			//04 - DATA
			//05 - TURNO DE
			//06 - DESCRICAO TURNO DE
			//07 - TURNO PARA 
			//08 - DESCRICAO TURNO PARA
			
			cTxt__ := ""
			cTxt__ := "7£" 
			cTxt__ += XFUNC->PF_FILIAL  + "£"
			cTxt__ += XFUNC->PF_MAT  + "£"
			cTxt__ += DtoC(StoD(XFUNC->PF_DATA))  + "£"
			cTxt__ += XFUNC->PF_TURNODE  + "£"
			cTxt__ += GETADVFVAL("SR6","R6_DESC",XFILIAL("SR6") + XFUNC->PF_TURNODE) + "£"
			cTxt__ += XFUNC->PF_TURNOPA  + "£"
			cTxt__ += GETADVFVAL("SR6","R6_DESC",XFILIAL("SR6") + XFUNC->PF_TURNOPA) 
						
			fWrite(nHandle,cTxt__+Chr(13)+chr(10))

		XFUNC->(dbSkip()) 
	EndDo
				
	If Select("XFUNC") > 0 
		dbSelectArea("XFUNC")
		dbCloseArea()
	EndIf  

Return 

*-----------------------------------------*
//CARREGANDO INFORMACOES DE AFASTAMENTO //
*-----------------------------------------*
Static Function _fFilAfa(lEnd)    

Local cQry0 	:= ""    

cQry0 := "SELECT R8_FILIAL, R8_MAT, R8_TIPOAFA, R8_DATAINI, R8_DATAFIM FROM " + RETSQLNAME("SR8") + " SR8, " + RETSQLNAME("SRA") + " B "
cQry0 += "WHERE 1=1 "
cQry0 += "AND SR8.R8_FILIAL = B.RA_FILIAL "
cQry0 += "AND SR8.R8_MAT = B.RA_MAT "
cQry0 += "AND (B.RA_DEMISSA = '' OR B.RA_DEMISSA >= '" + Substr(cPerPon,1,8) + "') "
cQry0 += "AND B.RA_REGRA <> '05' " //05 - LIBERADO DE MARCACAO	
cQry0 += "AND ((SR8.R8_DATAINI >= '" + Substr(cPerPon,1,8) + "' AND SR8.R8_DATAINI <= '" + Substr(cPerPon,9,8) + "') "
cQry0 += "OR (SR8.R8_DATAFIM >= '" + Substr(cPerPon,1,8) + "' AND SR8.R8_DATAFIM <= '" + Substr(cPerPon,9,8) + "') "   
cQry0 += "OR (SR8.R8_DATAINI <= '" + Substr(cPerPon,1,8) +"' AND SR8.R8_DATAFIM >= '" +Substr(cPerPon,9,8) + "') "
cQry0 += "OR (SR8.R8_DATAFIM = '')) "
cQry0 += "AND SR8.D_E_L_E_T_ <> '*' "
cQry0 += "AND B.D_E_L_E_T_ <> '*' "
cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry0 NEW ALIAS "VRB_0" 
		 		                                                                   
	DBSelectArea("VRB_0") 
	dbGoTop()          
	While !VRB_0->(EOF()) 
	
		cDescAfa := ""      
		cDescAfa := ALLTRIM(UPPER(getAdvFVal("RCM","RCM_DESCRI",xFilial("RCM")+VRB_0->R8_TIPOAFA,1,"AFASTAMENTO NAO ENCONTRADO")))

		//01 - INFORMACAO DO LOTE DE INFORMAÇÕES
		//02 - FILIAL
		//03 - MATRICULA
		//04 - DATA INICIAL
		//05 - DATA FINAL
		//06 - DESCRICAO AFASTAMENTO
		
		cTxt__ := ""
		cTxt__ := "8£" 
		cTxt__ += VRB_0->R8_FILIAL  + "£"
		cTxt__ += VRB_0->R8_MAT  + "£"		
		cTxt__ += DtoC(StoD(VRB_0->R8_DATAINI))  + "£"
		cTxt__ += DtoC(StoD(VRB_0->R8_DATAFIM))  + "£"
		cTxt__ += cDescAfa
				
		fWrite(nHandle,cTxt__+Chr(13)+chr(10))
		
		VRB_0->(dbSkip())
	EndDo
	
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf

Return    

*----------------------*
//CARREGANDO FERIADOS //                                                                              
*----------------------*                                        
Static Function _fFilFer(lEnd) 

Local cQry_ 	:= "" 

	cQry_ := ""
	cQry_ += " SELECT * FROM " + RETSQLNAME("SP3") + " A "
	cQry_ += " WHERE 1=1 "                                         
	cQry_ += " AND A.P3_DATA >= '" + Substr(cPerPon,1,8) + "' AND A.P3_DATA <= '" + Substr(cPerPon,9,8) + "' "
	cQry_ += " AND A.D_E_L_E_T_ <> '*' "	
	cQry_ += " ORDER BY  P3_FILIAL, P3_DATA "
	cQry_ := CHANGEQUERY(cQry_)                  
										
	If Select("XFER") > 0
		dbSelectArea("XFER")
		dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "XFER" 
																		
	DBSelectArea("XFER") 
	dbGoTop()          
	While !XFER->(EOF()) 
			
			//01 - INFORMACAO DO LOTE DE INFORMAÇÕES
			//02 - FILIAL
			//03 - DATA   
			//04 - DESCRICAO
						
			cTxt__ := ""
			cTxt__ := "9£" 
			cTxt__ += XFER->P3_FILIAL  + "£"
			cTxt__ += DtoC(StoD(XFER->P3_DATA)) + "£"
			cTxt__ += XFER->P3_DESC
			
			fWrite(nHandle,cTxt__+Chr(13)+chr(10))

		XFER->(dbSkip()) 
	EndDo
				
	If Select("XFER") > 0 
		dbSelectArea("XFER")
		dbCloseArea()
	EndIf  

Return

*---------------------------------*
//AJUSTANDO ARQUIVO DE PERGUNTAS //
*---------------------------------*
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
