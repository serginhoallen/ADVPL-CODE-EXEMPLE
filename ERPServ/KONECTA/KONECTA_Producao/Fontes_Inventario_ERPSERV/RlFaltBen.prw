#INCLUDE "PROTHEUS.CH"   
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"  

User Function RlFaltBen() 

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Local nOpca := 0
Private cComp		:= ""                                                                          
Private cPerg   	:= PADR("ITTJJFG",LEN(SX1->X1_GRUPO))  
Private aRegs		:= {} 
Private lFez		:= .F.
Private cMsg		:= ""

cCadastro := OemToAnsi("Relatorio - Dias de Faltas") 

aAdd(aRegs,{cPerg,'01','Utilizacao De   ?','','','mv_cha','D',08,0,0,'G','           ','mv_par01','               ','','','','','','','','','','','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'02','Utilizacao Ate  ?','','','mv_chb','D',08,0,0,'G','           ','mv_par02','','','','','','','','','','','','','','','','              ','','','','','               ','','','','','','',''})
aAdd(aRegs,{cPerg,'03','Periodo         ?','','','mv_chc','C',01,0,0,'C','           ','mv_par03','Aberto','','','','','Fechado','','','','','','','','','','              ','','','','','               ','','','','','','',''})

AjustaSx1(aRegs)
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Relatorio - Dias de Faltas") ) 
		
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
FormBatch( cCadastro, aSays, aButtons )
			
If nOpca == 1
	Processa({|lEnd| RunCont(),"Gerando ..."}) 
Endif	

Return

Static Function RunCont()  

Private dDtaD		:= mv_par01
Private dDtaA 		:= mv_par02
Private cDscx__		:= ""
Private cNome__ 	:= ""
Private cPerIni_	:= ""
Private cPerFim_	:= "" 
Private cTblPer		:= ""
Private cCmpPer		:= ""
Private cPd__		:= "519" //EVENTO DE FALTA 
Private cPd2__		:= "523" //EVENTO DE SAIDA ANTECIPADA
Private lFeriado	:= .F. 
Private aFlt_		:= {}
Private _aFeriado 	:= {}  
Private aAfast__	:= {}    

cPerIni_	:= dDtaD
cPerFim_	:= dDtaA

//Carregando as informacoes dos afastamentos
MsAguarde({|lEnd| _fFilAfa(@lEnd)},"Buscando...","Informacoes do Afastamento ...",.T.)

//Carregando as informacoes de atestado lancados no SST
MsAguarde({|lEnd| fBusRF0(@lEnd)},"Buscando...","Informacoes do SST ...",.T.)

//Carregando informacoes dos feriados
MsAguarde({|lEnd| _fFilFer(@lEnd)},"Buscando...","Informacoes de Feriado ...",.T.)

//Carregando de faltas
MsAguarde({|lEnd| fBscInf__(@lEnd)},"Buscando...","Informacoes de Faltas ...",.T.)

If Len(aFlt_) > 0 

	//Gerando relatorio
	MsAguarde({|lEnd| fGrRlExc_(@lEnd)},"Buscando...","Informacoes de Faltas ...",.T.)

EndIf

Return

Static Function fBscInf__(lEnd)

Local nTotVR_ := 0
Local nTotVT_ := 0 

If mv_par03 = 1
	cTblPer		:= "SPC"
	cCmpPer		:= "PC_"
Else
	cTblPer		:= "SPH"
	cCmpPer		:= "PH_"
EndIf	

cQry := "SELECT "
cQry += cCmpPer + "FILIAL FILIAL, "
cQry += cCmpPer + "MAT MATRICULA, "
cQry += cCmpPer + "PD EVENTO, "
cQry += cCmpPer + "ABONO ABONO, "
cQry += cCmpPer + "QUANTC QUANTC, "
cQry += cCmpPer + "DATA DATAOCO "
cQry += " FROM " 
cQry += cTblPer + cEmpAnt + "0 "
cQry += "A WHERE A.D_E_L_E_T_ <> '*' "                 
cQry += "AND " + cCmpPer + "DATA >= '" + DtoS(cPerIni_) + "' "
cQry += "AND " + cCmpPer + "DATA <= '" + DtoS(cPerFim_) + "' " 
cQry += "ORDER BY "
cQry +=  cCmpPer + "FILIAL, "
cQry +=  cCmpPer + "MAT, "
cQry +=  cCmpPer + "DATA "
cQry := CHANGEQUERY(cQry)     

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf

TcQuery cQry New alias "SZNEW"

While SZNEW->(!eof())

		//cFilMat_ := (SZNEW->FILIAL + SZNEW->MATRICULA)         		
		
		cDscx__	:= ""
		cFil__  := SZNEW->FILIAL
		cMat__	:= SZNEW->MATRICULA
		cNome__ := UPPER(AllTrim(GetAdvFVal( "SRA", "RA_NOMECMP" , cFil__ + cMat__ )))

		If (SZNEW->EVENTO) ==  cPd__

			If Empty(SZNEW->ABONO)
				nTotVT_++
				cDscx__	:= "FALTA INTEGRAL"
			ElseIf !Empty(SZNEW->ABONO)
				cMot_   := POSICIONE("SP6",1,xFILIAL("SP6") + SZNEW->ABONO, "P6_XVT")
				
				If cMot_ <> "S"
					nTotVT_++
					cDscx__	:= POSICIONE("SP6",1,xFILIAL("SP6") + SZNEW->ABONO, "P6_DESC")
				EndIf
			EndIf 
			
			If Empty(SZNEW->ABONO)
				nTotVR_++
				cDscx__	:= "FALTA INTEGRAL"
			ElseIf !Empty(SZNEW->ABONO)
				cMot_ := POSICIONE("SP6",1,xFILIAL("SP6") + SZNEW->ABONO, "P6_XVR")
				If cMot_ <> "S"
					nTotVR_++
					cDscx__	:= POSICIONE("SP6",1,xFILIAL("SP6") + SZNEW->ABONO, "P6_DESC")
				EndIf
			EndIf	

		EndIf	

		If (SZNEW->EVENTO ==  cPd2__) .And. (SZNEW->QUANTC >= 4)
			
			If Empty(SZNEW->ABONO)
				nTotVR_++
				cDscx__	:= "FALTA INTEGRAL"
			ElseIf !Empty(SZNEW->ABONO)
				cMot_ := POSICIONE("SP6",1,xFILIAL("SP6") + SZNEW->ABONO, "P6_XVR")
				If cMot_ <> "S"
					nTotVR_++
					cDscx__	:= POSICIONE("SP6",1,xFILIAL("SP6") + SZNEW->ABONO, "P6_DESC")
				EndIf
			EndIf	

		EndIf		

	If 	nTotVT_ > 0  .Or. nTotVR_ > 0 
		aADd(aFlt_,{cFil__, cMat__, nTotVT_, nTotVR_, "1", cNome__, StoD(SZNEW->DATAOCO), "FALTA - PONTO",cDscx__  })
	EndIf

nTotVT_  := 0 
nTotVR_  := 0 
SZNEW->(dbSkip()) 
	
EndDo 

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf 

Return      

*---------------------------------------------------------------------------------*
//RF0 - BUSCA INFORMACOES DOS DIAS DE AFASTAMENTO PARA COMPOR OS DIAS DE FALTAS //
*---------------------------------------------------------------------------------*
Static Function fBusRF0(lEnd) 

Local cQryS		:= "" 
Local cDias___	:= ""
Local cDscEsc__	:= ""
Local nQtdVT_	:= 0
Local nQtdVr_	:= 0
Local dDtaI__   
Local dDtaf__   
Local nxn  	        

cQryS := "SELECT * FROM " 
cQryS += "RF0" + cEmpAnt + "0 A, "
cQryS += "SRA" + cEmpAnt + "0 B "
cQryS += "WHERE A.D_E_L_E_T_ <> '*' AND B.D_E_L_E_T_ <> '*' "
cQryS += "AND A.RF0_FILIAL = B.RA_FILIAL "
cQryS += "AND A.RF0_MAT = B.RA_MAT "
cQryS += "AND A.RF0_CODABO = '001' "
cQryS += "AND ((A.RF0_DTPREI >= '" + DtoS(cPerIni_) + "' AND A.RF0_DTPREI <= '" + DtoS(cPerFim_) + "') "
cQryS += "OR (A.RF0_DTPREF >= '" + DtoS(cPerIni_) + "' AND A.RF0_DTPREF <= '" + DtoS(cPerFim_) + "') "   
cQryS += "OR (A.RF0_DTPREI <= '" + DtoS(cPerIni_) +"' AND A.RF0_DTPREF >= '" + DtoS(cPerFim_) + "')) "
cQryS += "ORDER BY "
cQryS += "A.RF0_FILIAL, "
cQryS += "A.RF0_MAT "
cQryS := CHANGEQUERY(cQryS)     

If Select("SZSNEW") > 0
   DbSelectArea("SZSNEW")
   DbClosearea()
EndIf

TcQuery cQryS New alias "SZSNEW"

While SZSNEW->(!eof())    

	lFeriado	:= .F. 
	nQtdVT_		:= 0
	nQtdVr_		:= 0 
	nxn 		:= 0 
	dDtaI__ 	:= STOD(SZSNEW->RF0_DTPREI)
	dDtaf__ 	:= STOD(SZSNEW->RF0_DTPREF)
	cDscEsc__	:= getAdvFVal("SR6","R6_XCDESCA",xFilial("SR6")+SZSNEW->RA_TNOTRAB,1,"1")  	
	                                  
	If cDscEsc__ == "3" //(7 x 1) De Segunda a Sabado
		cDias___	:= "234567"	 
	ElseIf cDscEsc__ == "2" //(6 x 2) De Segunda a Sabado
		cDias___	:= "234567"	
	Else
		//De Segunda a Sexta Feira
		cDias___	:= "23456"	
	EndIf
			
    If dDtaI__ <> dDtaf__				
		
		If dDtaI__ < cPerIni_
			dDtaI__ := cPerIni_
		EndIf
		
		If dDtaf__ > cPerFim_
			dDtaf__ := cPerFim_
		EndIf		
			               
		For nxn := dDtaI__  To dDtaf__	

			lFeriado	:= .F. 
			If !( Ascan(_aFeriado,{ |x| x[1] = SZSNEW->RA_FILIAL .AND. x[2] = nxn } ) = 0 )
				lFeriado	:= .T. 
			EndIf
						
			//DIA DE FERIADO NAO SERA ADICIONADO 
			If !lFeriado
				If Str(Dow(nxn),1) $ cDias___	
					nQtdVT_++
					nQtdVr_++                               
				EndIf
			EndIf	

			If 	nQtdVT_ > 0  .Or. nQtdVr_ > 0 
				aADd(aFlt_,{SZSNEW->RF0_FILIAL, SZSNEW->RF0_MAT,nQtdVT_,nQtdVr_,"1",SZSNEW->RA_NOME, nxn, "AFASTAMENTO - SST","" })
			EndIf
			
			nQtdVT_  := 0 
			nQtdVr_  := 0 

		Next

	Else

		lFeriado	:= .F. 
		If !( Ascan(_aFeriado,{ |x| x[1] = SZSNEW->RA_FILIAL .AND. x[2] = dDtaI__ } ) = 0 )
			lFeriado	:= .T. 
		EndIf

		//DIA DE FERIADO NAO SERA ADICIONADO 
		If !lFeriado
			If Str(Dow(dDtaI__),1) $ cDias___	
				nQtdVT_++
				nQtdVr_++
			EndIf
		EndIf
	EndIf   
	    
	If 	nQtdVT_ > 0  .Or. nQtdVr_ > 0 
		aADd(aFlt_,{SZSNEW->RF0_FILIAL, SZSNEW->RF0_MAT,nQtdVT_,nQtdVr_,"1",SZSNEW->RA_NOME, dDtaI__, "AFASTAMENTO - SST",""   })
	EndIf


nQtdVT_  := 0 
nQtdVr_  := 0 
SZSNEW->(dbSkip()) 	                                                     	
EndDo 

If Select("SZSNEW") > 0
   DbSelectArea("SZSNEW")
   DbClosearea()
EndIf 

Return


*----------------------*
//CARREGANDO FERIADOS //                                                                              
*----------------------*                                        
Static Function _fFilFer(lEnd)

Local _dPerIni	:= Substr(DtoS(cPerIni_),1,6) + "01"
Local _dPerFim	:= Substr(DtoS(cPerIni_),1,6) + AllTrim(StrZero(f_UltDia(StoD(_dPerIni)),2))
Local dDataFer	:= ""

_dPerIni := Stod(_dPerIni)
_dPerFim := Stod(_dPerFim)

DbSelectArea("SP3")
DbGotop()
While !EOF()
   
   dDataFer := If ( SP3->P3_FIXO = "S",CTOD(STRZERO(DAY(SP3->P3_DATA),2)+"/"+STRZERO(MONTH(SP3->P3_DATA),2)+"/"+STRZERO(YEAR(_dPerFim),4)),SP3->P3_DATA)
   If dDataFer < _dPerIni .or. dDataFer > _dPerFim
      DbSkip()
      Loop
   EndIf
   aAdd(_aFeriado,{SP3->P3_FILIAL,dDataFer})
   DbSkip()

EndDo

Return() 

*-----------------------------------------*
//CARREGANDO INFORMACOES DE AFASTAMENTO //
*-----------------------------------------*
Static Function _fFilAfa(lEnd)    

Local cQry0 	:= ""  
Local nxn		:= 0   
Local dDta1__	
Local dDta2__	     
Local dPerIni	:= DtoS(cPerIni_) //Substr(DtoS(cPerIni_),1,6) + "01"
Local dPerFim	:= DtoS(cPerFim_) //Substr(DtoS(cPerIni_),1,6) + AllTrim(StrZero(f_UltDia(StoD(dPerIni)),2))

cQry0 := "SELECT * FROM " + RETSQLNAME("SR8") + " SR8 "
cQry0 += "WHERE 1 =1 "
cQry0 += "AND SR8.R8_TIPOAFA <> '019' " //SUSPENSAO
cQry0 += "AND ((SR8.R8_DATAINI >= '" + dPerIni + "' AND SR8.R8_DATAINI <= '" + dPerFim + "') "
cQry0 += "OR (SR8.R8_DATAFIM >= '" + dPerIni + "' AND SR8.R8_DATAFIM <= '" + dPerFim + "') "   
cQry0 += "OR (SR8.R8_DATAINI <= '" + dPerIni +"' AND SR8.R8_DATAFIM >= '" +dPerFim + "') "
cQry0 += "OR (SR8.R8_DATAFIM = '')) "
cQry0 += "AND SR8.D_E_L_E_T_ <> '*' "
cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry0 NEW ALIAS "VRB_0" 
   
	//AJUSTANDO O TIPO DAS VARIAVEIS		 
	dPerIni		:= Stod(dPerIni)
	dPerFim		:= Stod(dPerFim) 
		 		                                                                   
	DBSelectArea("VRB_0") 
	dbGoTop()          
	While !VRB_0->(EOF()) 
	
		cDescAfa    := ""      
		dDta1__ 	:= STOD(VRB_0->R8_DATAINI)
		dDta2__ 	:= STOD(VRB_0->R8_DATAFIM)
		cDescAfa 	:= ALLTRIM(UPPER(getAdvFVal("RCM","RCM_DESCRI",xFilial("RCM")+VRB_0->R8_TIPOAFA,1,"AFASTAMENTO NAO ENCONTRADO")))
		
		If dDta1__ < dPerIni
			dDta1__ := dPerIni
		EndIf
		
		If dDta2__ > dPerFim
			dDta2__ := dPerFim
		EndIf		

		If dDta1__ <> dDta2__				

			If dDta1__ < dPerIni
				dDta1__ := dPerIni
			EndIf
			
			If dDta2__ > dPerFim
				dDta2__ := dPerFim
			EndIf		
							
			For nxn := dDta1__  To dDta2__	
					
				//1 - FILIAL
				//2 - MATRICULA
				//3 - INICIO AFASTAMENTO
				//4 - TERMINO AFASTAMENTO
				//5 - TIPO AFASTAMENTO
				//6 - DESCRICAO AFASTAMENTO
				aADd(aAfast__,{VRB_0->R8_FILIAL, VRB_0->R8_MAT,nxn,nxn,VRB_0->R8_TIPOAFA,cDescAfa  })

			Next
		Else

			aADd(aAfast__,{VRB_0->R8_FILIAL, VRB_0->R8_MAT,dDta1__,dDta2__,VRB_0->R8_TIPOAFA,cDescAfa  })

		EndIf
		
		VRB_0->(dbSkip())
	EndDo
	
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf

Return 

Static Function fGrRlExc_(lEnd)   

Local oExcel 		:= FWMSEXCEL():NEW()   
Local cArq__		:= ""	
Local yxy			:= 0  
Local nPs1_ 		:= 0
Local dIniAfa		:= CtoD("//")	 
Local dFimAfa		:= CtoD("//")	 
Local cDscAfa_      := ""

cArq__	:= "C:\TEMP\DIAS_FALTAS_BENEFICIOS_" + DTOS(DATE()) + "_" + StrTran(TIME(),":","")  + ".XML"
fErase(cArq__)

oExcel:ADDWORKSHEET	("DIAS_FALTAS_BENEF") 
oExcel:ADDTABLE 	("DIAS_FALTAS_BENEF", "Analítico")
oExcel:ADDCOLUMN	("DIAS_FALTAS_BENEF", "Analítico",'Utilizacao De'		,1,1)
oExcel:ADDCOLUMN	("DIAS_FALTAS_BENEF", "Analítico",'Utilizacao Ate'		,1,1)
oExcel:ADDCOLUMN	("DIAS_FALTAS_BENEF", "Analítico",'Filial' 				,1,1)
oExcel:ADDCOLUMN	("DIAS_FALTAS_BENEF", "Analítico",'Matricula' 			,1,1)
oExcel:ADDCOLUMN	("DIAS_FALTAS_BENEF", "Analítico",'Nome'		 		,1,1)
oExcel:ADDCOLUMN	("DIAS_FALTAS_BENEF", "Analítico",'Dia'		 			,1,1)
oExcel:ADDCOLUMN	("DIAS_FALTAS_BENEF", "Analítico",'Motivo'	 			,1,1)
oExcel:ADDCOLUMN	("DIAS_FALTAS_BENEF", "Analítico",'Inicio Afast'		,1,1)
oExcel:ADDCOLUMN	("DIAS_FALTAS_BENEF", "Analítico",'Fim Afast' 			,1,1)
oExcel:ADDCOLUMN	("DIAS_FALTAS_BENEF", "Analítico",'Motivo Afast'		,1,1)


For yxy := 1 To Len(aFlt_)

	lFez := .T. 
	dIniAfa		:= CtoD("//")	 
	dFimAfa		:= CtoD("//")	 
	cDscAfa_    := aFlt_[yxy,09]

	nPs1_ := 0
	If (nPs1_ := Ascan( aAfast__ , {|x| x[1] + x[2]+ DtoS(X[3]) == aFlt_[yxy,01] + aFlt_[yxy,02] + DtoS(aFlt_[yxy,07])   })) > 0
		dIniAfa		:= aAfast__[nPs1_,3]
		dFimAfa		:= aAfast__[nPs1_,4]
		cDscAfa_    := aAfast__[nPs1_,6]
	EndIf

	oExcel:ADDROW		("DIAS_FALTAS_BENEF", "Analítico",{	dDtaD,; 
														   	dDtaA,;
															aFlt_[yxy,01],;														
															aFlt_[yxy,02],;
															aFlt_[yxy,06],;
															aFlt_[yxy,07],;
															aFlt_[yxy,08],;
															dIniAfa,;
															dFimAfa,;
															cDscAfa_})  
															
 
Next   

oExcel:ACTIVATE()
oExcel:GETXMLFILE( cArq__ )
oExcel := FreeObj(oExcel)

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
