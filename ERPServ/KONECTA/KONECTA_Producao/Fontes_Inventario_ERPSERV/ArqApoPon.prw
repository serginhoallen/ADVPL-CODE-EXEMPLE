#include "rwmake.ch"     
#include "topconn.ch"

User Function ArqApoPon()

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Local nOpca := 0
Private cComp		:= ""                                                                          
Private cPerg   	:= PADR("07AQRPON",LEN(SX1->X1_GRUPO))  
Private aRegs		:= {} 
Private lFez		:= .F.
Private cMsg		:= ""
Private cFilX		:= ""
Private cMatX		:= ""  


cCadastro := OemToAnsi("Gerando arquivo de Apontamentos x Abonos") 

aAdd(aRegs,{cPerg,'01','Executa a Rotina ?','','','mv_chh','C',01,0,0,'C','           ','mv_par13','1 - Sim    ','','','','','','','','','','            ','','','','','              ','','','','','               ','','','','   ','','',''})

AjustaSx1(aRegs)
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Gerando arquivo de Apontamentos x Abonos") ) 
		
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
Private cPerpon2	:= ""
Private cTxt__		:= ""
Private aPeriod_	:= {}
Private aFunc__		:= {}
Private aMarc__		:= {}
Private aPont__		:= {}
Private aAbono__	:= {}
Private aReult__	:= {}    
Private aSaldo__	:= {}
Private aImpar__ 	:= {}

If cEmpAnt == "02"
	cDscEmp_ := "konecta"
Else
	cDscEmp_ := "comdata"
EndIf

//MsAguarde({|lEnd| _fFilPer(@lEnd)},"Carregando...","Carregando Periodos ...",.T.)

cPerPon := ""
cPerPon := Substr(AllTrim(GetMV("MV_PONMES")),1,8) +  Dtos(Date()-1) 
cPerpon2:= Dtos(Date()-1)  //Substr(AllTrim(GetMV("MV_PONMES")),10,8)
aADd(aPeriod_,{ cPerPon })

For xnx := 1 To Len(aPeriod_)

	//cPerPon  := ""
	cPathArq := "C:\TEMP\" + cDscEmp_ + "_aponta_"
	//cPerPon  := Substr(aPeriod_[xnx,1],1,8) + "_" + DtoS((Date()-1))
	cPathArq := cPathArq + cPerPon + "_" + DTOS(date())  + "_" + SUBSTR( TIME(), 1, 2) + SUBSTR( TIME(), 4, 2) + SUBSTR( TIME(), 7, 2) + ".TxT"
	
	//LIMITANDO A EXECUCAO APENAS 1 VEZ
	//xnx := Len(aPeriod_)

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
	cTxt__	:= "0£" + DtoC(StoD(Substr(cPerPon,1,8))) + "£" + DtoC((Date()-1)) + "£" + DtoS(date()) + "£" + StrTran(Time(),":","") +  "£" + "DIARIO"
	fWrite(nHandle,cTxt__+Chr(13)+chr(10))

	MsAguarde({|lEnd| _fFilApon(@lEnd)},"Filtrando...","Selecionando Apontamentos ...",.T.)

	MsAguarde({|lEnd| _fFilABon(@lEnd)},"Filtrando...","Selecionando Abonos ...",.T.)

	MsAguarde({|lEnd| _fFlMarcI(@lEnd)},"Filtrando...","Marcacoes Impares ...",.T.)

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
	cQry_ += " AND A.PC_PD NOT IN ('101','108','109','116','117','502') " 	
	cQry_ += " AND A.PC_DATA >= '" + Substr(cPerPon,1,8) + "' AND A.PC_DATA <= '" + cPerpon2 + "' "
	cQry_ += " AND A.D_E_L_E_T_ = ' ' "
	cQry_ += " AND B.D_E_L_E_T_ = ' ' "		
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
			cTxt__ += GETADVFVAL("SP9","P9_TIPOCOD",XFILIAL("SP9") + AllTrim(XFUNC->PC_PD)) 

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
	cQry_ += " SELECT PK_FILIAL, PK_MAT, PK_DATA, PK_CODABO, PK_CODEVE, PK_HRSABO FROM " + RETSQLNAME("SPK") + " A, " + RETSQLNAME("SRA") + " B, " + RETSQLNAME("SPC") + " C "
	cQry_ += " WHERE 1=1 " 
	cQry_ += " AND A.PK_FILIAL = B.RA_FILIAL "
	cQry_ += " AND A.PK_MAT = B.RA_MAT "	
	cQry_ += " AND (B.RA_DEMISSA = '' OR B.RA_DEMISSA >= '" + Substr(cPerPon,1,8) + "') "
	cQry_ += " AND B.RA_REGRA <> '05' " //05 - LIBERADO DE MARCACAO	 
	cQry_ += " AND B.RA_AFASFGT NOT IN ('N1','N2','N3') " 	
	//cQry_ += " AND A.PK_DATA >= '" + Substr(cPerPon,1,8) + "' "
	cQry_ += " AND A.PK_DATA >= '" + Substr(cPerPon,1,8) + "' AND A.PK_DATA <= '" + cPerpon2 + "' "
	cQry_ += " AND A.PK_CODEVE NOT IN ('101','108','109','116','117','502') " 
	cQry_ += " AND A.PK_FILIAL = C.PC_FILIAL "
	cQry_ += " AND A.PK_MAT = C.PC_MAT "
	cQry_ += " AND A.PK_CODEVE = C.PC_PD "			
	cQry_ += " AND A.PK_DATA = C.PC_DATA "	
	cQry_ += " AND A.D_E_L_E_T_ = ' ' "
	cQry_ += " AND B.D_E_L_E_T_ = ' ' "	
	cQry_ += " AND C.D_E_L_E_T_ = ' ' "		
	cQry_ += " ORDER BY  PK_FILIAL, PK_MAT, PK_DATA, PK_CODEVE, PK_CODABO "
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
			cTxt__ += XFUNC->PK_CODEVE  + "£"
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



*------------------------------*
//FILTRANDO MARCACAO IMPAR   //                                                                              
*------------------------------*
Static Function _fFlMarcI(lEnd)

Local cQry_ 	:= "" 
Local nxn		:= 0 
Local nyn		:= 0
Local cChv__	:= ""

	aImpar__ := {}
	fVrfImpr_()
	aSort(aImpar__,,,{ |x,y| x[1]+x[2] < y[1]+y[2] })

	For nxn := 1 To Len(aImpar__)

		cQry_ := ""
		cQry_ += "SELECT P8_FILIAL, P8_MAT, P8_DATA,P8_DATAAPO, P8_ORDEM, P8_HORA "
		cQry_ += "FROM " + RetSqlName("SP8") + " SP8 "
		cQry_ += "WHERE D_E_L_E_T_ <> '*' "
		cQry_ += "AND P8_TPMCREP <> 'D' "
		cQry_ += "AND P8_FILIAL = '" + aImpar__[nxn,1] + "' "
		cQry_ += "AND P8_MAT = '" + aImpar__[nxn,2] + "' "
		cQry_ += "AND P8_DATAAPO = '" + aImpar__[nxn,3] + "' "
		//cQry_ += "ORDER BY P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM, P8_HORA "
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
				//05 - MARCACAO							

				If cChv__ <> (XFUNC->P8_FILIAL + XFUNC->P8_MAT + XFUNC->P8_DATAAPO) .And. nyn > 0 
					fWrite(nHandle,cTxt__+Chr(13)+chr(10))
					cTxt__ 	:= ""
					nyn 	:=  0 

					cTxt__ := ""
					cTxt__ := "10£" 
					cTxt__ += XFUNC->P8_FILIAL  + "£"
					cTxt__ += XFUNC->P8_MAT  + "£"
					cTxt__ += DtoC(StoD(XFUNC->P8_DATA))  + "£"
					cTxt__ += DtoC(StoD(XFUNC->P8_DATAAPO))  + "£"
					cTxt__ += AllTrim(Str(XFUNC->P8_HORA))  + "£"	
				Else
					If nyn = 0 
						cTxt__ := ""
						cTxt__ := "10£" 
						cTxt__ += XFUNC->P8_FILIAL  + "£"
						cTxt__ += XFUNC->P8_MAT  + "£"
						cTxt__ += DtoC(StoD(XFUNC->P8_DATA))  + "£"
						cTxt__ += DtoC(StoD(XFUNC->P8_DATAAPO))  + "£"
						cTxt__ += AllTrim(Str(XFUNC->P8_HORA))  + "£"	
					Else
						cTxt__ += AllTrim(Str(XFUNC->P8_HORA))  + "£"
					EndIf
				EndIf

			nyn++
			cChv__ := (XFUNC->P8_FILIAL + XFUNC->P8_MAT + XFUNC->P8_DATAAPO)
			XFUNC->(dbSkip()) 
		EndDo
					
		If Select("XFUNC") > 0 
			dbSelectArea("XFUNC")
			dbCloseArea()
		EndIf  

	Next

Return 

Static Function fVrfImpr_()

Local xdPerIni := StoD(Substr(cPerPon,1,8))
Local xdPerFim := StoD(cPerpon2)
Local cQuery_	:= ""

cQuery_ := "SELECT P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM, COUNT(*) AS QTD"
cQuery_ += "FROM " + RetSqlName("SP8") + " SP8 "
cQuery_ += "WHERE D_E_L_E_T_ <> '*' "
cQuery_ += "AND P8_TPMCREP <> 'D' "
cQuery_ += " AND P8_DATAAPO BETWEEN '"+Dtos(xdPerIni)+"' AND '"+Dtos(xdPerFim)+"'"
cQuery_ += "GROUP BY P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM "
cQuery_ += "HAVING COUNT(*) = 1 "

cQuery_ += "UNION ALL "

cQuery_ += "SELECT P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM, COUNT(*) AS QTD"
cQuery_ += "FROM " + RetSqlName("SP8") + " SP8 "
cQuery_ += "WHERE D_E_L_E_T_ <> '*' "
cQuery_ += "AND P8_TPMCREP <> 'D' "
cQuery_ += " AND P8_DATAAPO BETWEEN '"+Dtos(xdPerIni)+"' AND '"+Dtos(xdPerFim)+"'"
cQuery_ += "GROUP BY P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM "
cQuery_ += "HAVING COUNT(*) = 3 "

cQuery_ += "UNION ALL "

cQuery_ += "SELECT P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM, COUNT(*) AS QTD"
cQuery_ += "FROM " + RetSqlName("SP8") + " SP8 "
cQuery_ += "WHERE D_E_L_E_T_ <> '*' "
cQuery_ += "AND P8_TPMCREP <> 'D' "
cQuery_ += " AND P8_DATAAPO BETWEEN '"+Dtos(xdPerIni)+"' AND '"+Dtos(xdPerFim)+"'"
cQuery_ += "GROUP BY P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM "
cQuery_ += "HAVING COUNT(*) = 5 "
cQuery_ += "ORDER BY P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM "

cQuery_ := CHANGEQUERY(cQuery_)

If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
	dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB"

DBSelectArea("ARQTRB")
dbGoTop()

While !ARQTRB->(EOF())
	
		aADd(aImpar__,{ARQTRB->P8_FILIAL,ARQTRB->P8_MAT,ARQTRB->P8_DATAAPO})
	
	ARQTRB->(DbSkip())	
EndDo 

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
