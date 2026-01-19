#include "rwmake.ch"     
#include "topconn.ch"

User Function RlDiasBen()

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Local nOpca := 0
Private cComp		:= ""                                                                          
Private cPerg   	:= PADR("Y59YYIKEW",LEN(SX1->X1_GRUPO))  
Private aRegs		:= {} 
Private lFez		:= .F.
Private cMsg		:= ""

cCadastro := OemToAnsi("Calculo Dias de Beneficios - VR/VT") 

aAdd(aRegs,{cPerg,'01','Data Referencia        ?','','','mv_ch1','D',08,0,0,'G','NaoVazio   ','mv_par01','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ',''})
aAdd(aRegs,{cPerg,'02','Filial De              ?','','','mv_ch3','C',02,0,0,'G','           ','mv_par02','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','XM0',''})
aAdd(aRegs,{cPerg,'03','Filial Ate             ?','','','mv_ch4','C',02,0,0,'G','NaoVazio   ','mv_par03','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','XM0',''})
aAdd(aRegs,{cPerg,'04','Matricula De           ?','','','mv_ch5','C',06,0,0,'G','           ','mv_par04','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SRA',''})
aAdd(aRegs,{cPerg,'05','Matricula Ate          ?','','','mv_ch6','C',06,0,0,'G','NaoVazio   ','mv_par05','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SRA',''})
aAdd(aRegs,{cPerg,'06','Centro de Custo De     ?','','','mv_ch7','C',09,0,0,'G','           ','mv_par06','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','CTT',''})
aAdd(aRegs,{cPerg,'07','Centro de Custo Ate    ?','','','mv_ch8','C',09,0,0,'G','NaoVazio   ','mv_par07','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','CTT',''})
aAdd(aRegs,{cPerg,'08','Utilizacao De          ?','','','mv_chc','D',08,0,0,'C','           ','mv_par08','               ','','','','','','','','','','','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'09','Utilizacao Ate         ?','','','mv_che','D',08,0,0,'C','           ','mv_par09','','','','','','','','','','','','','','','','              ','','','','','               ','','','','','','',''})

AjustaSx1(aRegs)
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Calculo Dias de Beneficios - VR/VT") ) 
		
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
FormBatch( cCadastro, aSays, aButtons )
			
If nOpca == 1
	Processa({|lEnd| RunCont(),"Calculando ..."}) 
Endif	

Return

Static Function RunCont()   

Private _cFimPerP   := SubsTR(GetMv("MV_PONMES"),1,8) //PRIMEIRO DIA DO PERIODO DE PONTO ATUAL   
Private lLotUsad_	:= .F.
Private lSemUsad_	:= .F.
Private lReemb		:= .F.
Private cComp___	:= ""
Private aFunc__		:= {}
Private aRegra__	:= {}     
Private aAfast__	:= {}    
Private aHomOf__	:= {}    
Private aBH5__		:= {}  
Private aCalc__		:= {} 
Private _aFeriado 	:= {}   
Private aFerias__	:= {}
Private _aAdt 		:= {}
Private aLog__		:= {}
Private _aSpf		:= {}
Private dDtRef   	:= mv_par01
Private cFilDe   	:= mv_par02
Private cFilAte  	:= mv_par03
Private cMatDe   	:= mv_par04
Private cMatAte  	:= mv_par05
Private cCcDe    	:= mv_par06
Private cCcAte   	:= mv_par07
Private dDtIni		:= mv_par08
Private dDtAte   	:= mv_par09


If (MesAno(dDtIni) <> MesAno(dDtAte)) .Or.MesAno(dDtIni) = ""
	ALert("Periodo Invalido !")
	RETURN
EndIf           

cComp___	:= ""
cComp___	:= Substr(DtoS(dDtIni),5,2) + Substr(DtoS(dDtIni),1,4) 
 
MsAguarde({|lEnd| _fFilFer(@lEnd)},"Carregando...","Carregando Feriados ...",.T.)   

MsAguarde({|lEnd| fCarSPF_(@lEnd)},"Carregando...","Carregando Troca Turno ",.T.) 

MsAguarde({|lEnd| _fFilFunc(@lEnd)},"Filtrando...","Selecionando Funcionarios...",.T.)

MsAguarde({|lEnd| _fFilAfa(@lEnd)},"Carregando...","Selecionando Afastamentos...",.T.)

MsAguarde({|lEnd| _fCalcB(@lEnd)},"Calculando...","Calculando Dias de Beneficios...",.T.)

MsAguarde({|lEnd| _fGerLog(@lEnd)},"Gerando LOG...","Gerando planilha de Conferencia...",.T.)   


If lFez	
	cMsg := "Relatorio gerado com sucesso !"
	Aviso( "Atencao", cMsg, { "OK" } ) 
Else
	ALert("Nao existe dados a gerar !")
EndIf


Return

*----------------------*
//CARREGANDO FERIADOS //                                                                              
*----------------------*                                        
Static Function _fFilFer(lEnd)

Local _dPerIni	:= Substr(DtoS(dDtRef),1,6) + "01"
Local _dPerFim	:= Substr(DtoS(dDtRef),1,6) + AllTrim(StrZero(f_UltDia(StoD(_dPerIni)),2))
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

*--------------------------*
//FILTRANDO FUNCIOANRIOS  //                                                                              
*--------------------------*                                        
Static Function _fFilFunc(lEnd)

Local cQry_ 	:= ""
Local cTurn__ 	:= ""
Local cDescT_ 	:= ""  
Local cDscEsc__	:= ""
Local nLocSPF 	:= 0    
Local nValT__	:= 0  
Local nHrsDia_	:= 0 

cQry_ := ""
cQry_ += " SELECT * FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SR6") + " C "
cQry_ += " WHERE 1=1 " 
cQry_ += " AND A.RA_FILIAL >= '" + cFilDe + "' AND A.RA_FILIAL <= '" + cFilAte + "' "
cQry_ += " AND A.RA_MAT >= '" + cMatDe + "' AND A.RA_MAT <= '" + cMatAte + "' "   
cQry_ += " AND A.RA_XOPTVR = 'S' " //SOMENTE QUEM TEM SIM NO CADASTRO DE FUNCIONARIO
cQry_ += " AND A.RA_DEMISSA = ''  "
cQry_ += " AND A.RA_TNOTRAB = C.R6_TURNO "
cQry_ += " AND A.D_E_L_E_T_ <> '*' "
cQry_ += " AND C.D_E_L_E_T_ <> '*' "
cQry_ += " ORDER BY  RA_FILIAL, RA_MAT "
cQry_ := CHANGEQUERY(cQry_)                  
	                                   
If Select("XFUNC") > 0
	dbSelectArea("XFUNC")
    dbCloseArea()
EndIf
	
TCQUERY cQry_ NEW ALIAS "XFUNC" 
	                                                                   
DBSelectArea("XFUNC") 
dbGoTop()          
While !XFUNC->(EOF()) 
		
		//01 - FILIAL
		//02 - MATRICULA                                       
		//03 - MOME  
		//04 - DATA DE ADMISSAO 
		//05 - CATEGORIA          
		//06 - CODIGO DO VALE REFEICAO
		//07 - DESCRICAO DO VALE REFEICAO
		//08 - VALOR UNITARIO
		//09 - COD CC
		//10 - TIPO DE ESCALA
		//11 - CODIGO SINDICATO
		//12 - DATA DE DEMISSAO PROVISIONADA   
		//13 - EMPRESA ORIGINAL
		//14 - EMPRESA ATUAL  
		//15 - QTD HORAS DIA              
		
		*------------------------*
		//BUSCANDO TURNO ATUAL //
		*------------------------*		
	    cDscEsc__	:= ""
		nValT__		:= 0
		nHrsDia_	:= 0 
		nLocSPF 	:= 0 
		If (nLocSPF := Ascan( _aSpf , {|x| x[1]+x[2] == XFUNC->RA_FILIAL + XFUNC->RA_MAT  })) > 0
			cTurn__ := Alltrim(_aSpf[nLocSPF,3]) 
				
				//NESTE CASO EXISTE TROCA DE TURNO, POREM O TURNO JA ESTA CORRETO NO SRA
				If cTurn__ == AllTrim(XFUNC->R6_TURNO)
					cDescT_ 	:= Alltrim(XFUNC->R6_DESC) 
					cDscEsc__   := Alltrim(XFUNC->R6_XCDESCA) 
					nValT__		:= XFUNC->R6_VLRVR   
					nHrsDia_	:= XFUNC->R6_XHRSDIA
				EndIf
		Else
			cTurn__ 	:= AllTrim(XFUNC->R6_TURNO)
			cDescT_ 	:= Alltrim(XFUNC->R6_DESC) 
			cDscEsc__   := Alltrim(XFUNC->R6_XCDESCA) 
			nValT__		:= XFUNC->R6_VLRVR 
			nHrsDia_	:= XFUNC->R6_XHRSDIA
		EndIf                                 
		
		If nValT__ = 0 
		    cDescT_ 	:= getAdvFVal("SR6","R6_DESC",xFilial("SR6")+cTurn__,1,"NAO LOCALIZADO")
		    cDscEsc__	:= getAdvFVal("SR6","R6_XCDESCA",xFilial("SR6")+cTurn__,1,"1")
			nValT__		:= getAdvFVal("SR6","R6_VLRVR",xFilial("SR6")+cTurn__,1,0)
			nHrsDia_	:= getAdvFVal("SR6","R6_XHRSDIA",xFilial("SR6")+cTurn__,1,0)
		EndIf
		
		If nValT__ > 0 
			aADd(aFunc__,{XFUNC->RA_FILIAL, XFUNC->RA_MAT, XFUNC->RA_NOME, XFUNC->RA_ADMISSA, XFUNC->RA_CATFUNC,cTurn__,cDescT_,XFUNC->R6_VLRVR,XFUNC->RA_CC,cDscEsc__,XFUNC->RA_SINDICA,XFUNC->RA_XDTAAV, XFUNC->RA_XEMPOR, XFUNC->RA_XEMPAT, nHrsDia_  })
		EndIf
		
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
Local dDta1__	
Local dDta2__	     
Local dPerIni	:= Substr(DtoS(dDtRef),1,6) + "01"
Local dPerFim	:= Substr(DtoS(dDtRef),1,6) + AllTrim(StrZero(f_UltDia(StoD(dPerIni)),2))

cQry0 := "SELECT * FROM " + RETSQLNAME("SR8") + " SR8 "
cQry0 += "WHERE SR8.R8_FILIAL >= '" + cFilDe + "' AND SR8.R8_FILIAL <= '" + cFilAte + "' "
cQry0 += "AND SR8.R8_TIPOAFA <> '019' " //SUSPENSAO
cQry0 += "AND SR8.R8_MAT >= '" + cMatDe + "' AND SR8.R8_MAT <= '" + cMatAte + "' "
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
		
		If dDta1__ < dPerIni
			dDta1__ := dPerIni
		EndIf
		
		If dDta2__ > dPerFim
			dDta2__ := dPerFim
		EndIf		

		cDescAfa := ALLTRIM(UPPER(getAdvFVal("RCM","RCM_DESCRI",xFilial("RCM")+VRB_0->R8_TIPOAFA,1,"AFASTAMENTO NAO ENCONTRADO")))
		 		
		//1 - FILIAL
		//2 - MATRICULA
		//3 - INICIO AFASTAMENTO
		//4 - TERMINO AFASTAMENTO
		//5 - TIPO AFASTAMENTO
		//6 - DESCRICAO AFASTAMENTO
		aADd(aAfast__,{VRB_0->R8_FILIAL, VRB_0->R8_MAT,dDta1__,dDta2__,VRB_0->R8_TIPOAFA,cDescAfa  })
		
		VRB_0->(dbSkip())
	EndDo
	
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf

Return 


*---------------------------------*
//CALCULANDO DIAS DE BENEFICIOS //
*---------------------------------*

Static Function _fCalcB(lEnd)   

Local dDataIni	:= dDtIni
Local dDataFim	:= dDtAte
Local nxn		:= 0 
Local n			:= 0 
Local nQtRef_	:= 0   
Local nPos1		:= 0 
Local nQtdAfa	:= 0 
Local nDSRH     := 0
Local nDSldF	:= 0 
Local cMat__	:= ""   
Local cTpAfa_	:= ""
Local cCodVr	:= ""
Local cDias___	:= ""  
Local cDscEsc__	:= ""
Local dDtaI_	:= CTOD("//")
Local dDtaF_	:= CTOD("//") 
Local dDtaDP_	:= CTOD("//") 
Local cDescAfa_	:= ""
Local lFeriado	:= .F.

For nxn := 1 To Len(aFunc__)
    
	//REINICIANDO AS VARIAVEIS A CADA NOVO FUNCIONARIO
	n			:= 0  
	nQtRef_		:= 0  
	nPos1		:= 0   
	nQtdAfa		:= 0
	nQtdFer		:= 0  
	nDSldF		:= 0 
	nDSRH     	:= 0
	
	cFil__		:= aFunc__[nxn,1]
	cMat__		:= aFunc__[nxn,2]
	cCodVr		:= aFunc__[nxn,6]
	dDtaDP_	    := StoD(aFunc__[nxn,12])	
	cTpAfa_		:= ""   
	cDescAfa_	:= ""
	cDias___	:= ""
	dDtaI_		:= CTOD("//")
	dDtaF_		:= CTOD("//")
	dDataIni	:= dDtIni
	dDataFim	:= dDtAte
	lFeriado	:= .F.

	//TRATANDO A ESCALA ATUAL DO FUNCIOANRIO
	//1=5x2;2=6x1;3=7x1
	If aFunc__[nxn,10] == "3" //(7 x 1) De Segunda a Sabado
		cDias___	:= "234567"	 
		cDscEsc__	:= "7x1"
	ElseIf aFunc__[nxn,10] == "2" //(6 x 2) De Segunda a Sabado
		cDias___	:= "234567"	
		cDscEsc__	:= "6x1"
	Else
		//De Segunda a Sexta Feira
		cDias___	:= "23456"	
		cDscEsc__	:= "5x2"		
	EndIf

	//TRATANDO CASOS DE ADMISSAO DENTRO DO PERIODO SOLICITADO
	If StoD(aFunc__[nxn,4]) > dDataIni
		dDataIni := StoD(aFunc__[nxn,4])
	EndIf      

	//TRATANDO CASOS DE DATA DE DEMISSAO PROVISIONADA
	If dDtaDP_ < dDataFim .And. !Empty(dDtaDP_)
		dDataFim := dDtaDP_
	EndIf             
	
	For n := dDataIni to dDataFim
	   
	   lFeriado	:= .F. 
	                                                  
	   If Str(Dow(dDataIni),1) $ cDias___
	       
	  		If !( Ascan(_aFeriado,{ |x| x[1] = cFil__ .AND. x[2] = dDataIni } ) = 0 )
	  	   		lFeriado	:= .T. 
	  	   		nQtdFer++
	  		EndIf
	        
	    	//DIA DE FERIADO NAO SERA ADICIONADO 
	  		If !lFeriado
	  	
				nPos1 := ascan(aAfast__,{|x| x[1]+x[2] == cFil__ + cMat__ .and. dDataIni >= x[3] .and. dDataIni <= x[4]}  )
				
				If nPos1 == 0
					nPos1  := ascan(aAfast__,{|x| x[1]+x[2] == cFil__ + cMat__ .and. x[3] <= dDataIni .and. Empty(x[4]) })
				Endif 
				
				If nPos1 == 0
					nPos1  := ascan(aAfast__,{|x| x[1]+x[2] == cFil__ + cMat__ .and. x[3] <= dDataIni .and.  x[4] > dDataFim })
				Endif 

				
				//If nPos1 == 0
					//nPos1  := ascan(aAfast__,{|x| x[1]+x[2] == cFil__ + cMat__ .and.  x[4] > dDataFim .And. !Empty(x[3]) })
				//Endif 
			   
				If  nPos1 <= 0 
				    nQtRef_ ++ 
				ElseIf nPos1 > 0
					nQtdAfa++    
					cTpAfa_		:= aAfast__[nPos1,5]
					cDescAfa_	:= aAfast__[nPos1,6]
					dDtaI_		:= aAfast__[nPos1,3]
					dDtaF_		:= aAfast__[nPos1,4]
				Endif 
	
			EndIf
			
	   EndIf
	  
	   dDataIni ++
	
	Next  
	
	If nQtRef_ > 0 .Or. nQtdAfa > 0    
       
		//01 - FILIAL
		//02 - MATRICULA
		//03 - QUANTIDADE DE DIAS UTEIS
		//04 - QUANTIDADE DE DIAS AFASTADOS NO PERIODO
		//05 - QUANTIDADE DE DIAS FERIADO NO PERIODO
		//06 - TIPO AFASTAMENTO
		//07 - DESCRICAO AFASTAMENTO
		//08 - INICIO AFASTAMENTO
		//09 - TERMINO AFASTAMENTO  
		//10 - CATEGORIA (MENSALISTA/ESTAGIARIO) 
		//11 - VALOR FACIAL DO BENEFICIO
		//12 - VALOR TOTAL DO BENEFICIO         
		//13 - NOME FUNCIONARIO  
		//14 - PERIODO INICIAL
		//15 - PERIODO FINAL
		//16 - QTD FALTA
		//17 - CC
		//18 - CODIGO VR
		//19 - DESCRICAO VR
		//20 - VALOR UNITARIO
		//21 - QTD SRH
		//22 - DIA COMPLEMENTAR
		//23 - CODIGO DO SINDICATO
		//24 - NOME
		//25 - DESCRICAO DA ESCALA   
		//26 - EMPRESA ORIGINAL
		//27 - EMPRESA ATUAL
		//28 - QTD HORAS DIA 
		//29 - DATA DE ADMISSAO		

		aADd(aCalc__,{cFil__,cMat__,nQtRef_,nQtdAfa,nQtdFer,cTpAfa_,cDescAfa_,dDtaI_,dDtaF_,aFunc__[nxn,5],0,0,aFunc__[nxn,3],dDtIni,dDtAte,nDSldF,aFunc__[nxn,9],aFunc__[nxn,6],aFunc__[nxn,7],aFunc__[nxn,8],0,0,aFunc__[nxn,11],aFunc__[nxn,03],cDscEsc__,aFunc__[nxn,13],aFunc__[nxn,14],aFunc__[nxn,15],aFunc__[nxn,4] })
		
	EndIf

Next

Return

*----------------*
//GERANDO LOG  //                                                                              
*----------------*                                        
Static Function _fGerLog(lEnd)   

Local oExcel 		:= FWMSEXCEL():NEW()   
Local cArq__		:= ""	
Local yxy			:= 0   

cArq__	:= "C:\TEMP\DIAS_UTEIS_VR_" + DTOS(DATE()) + "_" + StrTran(TIME(),":","")  + ".XML"
fErase(cArq__)

oExcel:ADDWORKSHEET	("DIAS_UTEIS_VR") 
oExcel:ADDTABLE 	("DIAS_UTEIS_VR", "Analítico")
oExcel:ADDCOLUMN	("DIAS_UTEIS_VR", "Analítico",'Utilizacao De'		,1,1)
oExcel:ADDCOLUMN	("DIAS_UTEIS_VR", "Analítico",'Utilizacao Ate'		,1,1)
oExcel:ADDCOLUMN	("DIAS_UTEIS_VR", "Analítico",'Filial' 				,1,1)
oExcel:ADDCOLUMN	("DIAS_UTEIS_VR", "Analítico",'Matricula' 			,1,1)
oExcel:ADDCOLUMN	("DIAS_UTEIS_VR", "Analítico",'Cod CC' 				,1,1)
oExcel:ADDCOLUMN	("DIAS_UTEIS_VR", "Analítico",'Nome'		 		,1,1)
oExcel:ADDCOLUMN	("DIAS_UTEIS_VR", "Analítico",'Dias Uteis' 			,1,1)
oExcel:ADDCOLUMN	("DIAS_UTEIS_VR", "Analítico",'Vlr Unitario'		,1,1)
oExcel:ADDCOLUMN	("DIAS_UTEIS_VR", "Analítico",'Vlr Total'	 		,1,1)


For yxy := 1 To Len(aCalc__)

	lFez := .T. 
	oExcel:ADDROW		("DIAS_UTEIS_VR", "Analítico",{ 	DtoC(aCalc__[yxy,14]),; 
															dToC(aCalc__[yxy,15]),;
															aCalc__[yxy,01],;														
															aCalc__[yxy,02],;
															aCalc__[yxy,17],;
															aCalc__[yxy,24],;
															aCalc__[yxy,03],;
															aCalc__[yxy,20],; 
															Round((aCalc__[yxy,03] * aCalc__[yxy,20]),2) })  
															
 
Next   

oExcel:ACTIVATE()
oExcel:GETXMLFILE( cArq__ )
oExcel := FreeObj(oExcel)

Return


*----------------------------*
//CARREGANDO TROCA DE TURNO //
*----------------------------*
Static Function fCarSPF_(lEnd)

Local cQru   := ""
Local nPs	 := 0 

	cQru := "SELECT PF_FILIAL, PF_MAT, PF_TURNOPA,PF_SEQUEPA,PF_REGRAPA,PF_DATA FROM " + RETSQLNAME("SPF") + " A "
	cQru += " WHERE A.D_E_L_E_T_ <> '*'  "
	cQru += " AND A.PF_DATA >= '" + _cFimPerP + "' "   
	cQru += " AND A.PF_FILIAL >= '" + cFilDe + "' AND A.PF_FILIAL <= '" + cFilaTe + "' "
	cQru += " AND A.PF_MAT >= '" + cMatDe + "' AND A.PF_MAT <= '" + cMataTe + "' "
	cQru += " ORDER BY PF_DATA "
	cQru := CHANGEQUERY(cQru)
	
	If Select("ARQTB2") > 0
		dbSelectArea("ARQTB2")
	    dbCloseArea()
	EndIf
	
	TCQUERY cQru NEW ALIAS "ARQTB2"  
	                                                                   
	DBSelectArea("ARQTB2") 
	dbGoTop()             
	While !ARQTB2->(EOF())
	
		/*
		[1] - FILIAL
		[2] - MATRICULA
		[3] - TURNO PARA
		[4] - SEQUENCIA PARA
		[5] - REGRA PARA
		*/
		
		If (nPs := Ascan( _aSpf , {|x| x[1]+x[2] == ARQTB2->PF_FILIAL + ARQTB2->PF_MAT  })) > 0
		
			If (StoD(ARQTB2->PF_DATA) > StoD(_aSpf[nPs,6])) .And. (StoD(ARQTB2->PF_DATA) <= Date()) //GARANTINDO QUE ESTA UTILIZANDO A MAIOR TROCA DE TURNO
			
				_aSpf[nPs,3] := AllTrim(ARQTB2->PF_TURNOPA)
			 	_aSpf[nPs,4] := ARQTB2->PF_SEQUEPA
			 	_aSpf[nPs,5] := ARQTB2->PF_REGRAPA 
			 	_aSpf[nPs,6] := ARQTB2->PF_DATA
			
			EndIf
		Else
		
			If StoD(ARQTB2->PF_DATA) <= Date() //GARANTINDO QUE ESTA UTILIZANDO O HORARIO ATUAL
				aADd(_aSpf,{ARQTB2->PF_FILIAL,ARQTB2->PF_MAT,AllTrim(ARQTB2->PF_TURNOPA),ARQTB2->PF_SEQUEPA,ARQTB2->PF_REGRAPA,ARQTB2->PF_DATA})
			EndIf
		EndIf	
		
	ARQTB2->(dbSkip()) 
	EndDo
	
	If Select("ARQTB2") > 0 
		dbSelectArea("ARQTB2")
	    dbCloseArea()
	EndIf
	
	aSort(_aSpf , , , { |x,y| x[1]+x[2] < y[1]+y[2] } )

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

