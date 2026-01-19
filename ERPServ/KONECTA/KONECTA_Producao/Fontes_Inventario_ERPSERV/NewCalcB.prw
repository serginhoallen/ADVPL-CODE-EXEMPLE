#include "rwmake.ch"     
#include "topconn.ch"

User Function CALBNEW()

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Local nOpca := 0
Private cComp		:= ""                                                                          
Private cPerg   	:= PADR("Y596LCBNEW",LEN(SX1->X1_GRUPO))  
Private aRegs		:= {} 
Private lFez		:= .F.
Private cMsg		:= ""
Private aEmp__      := {}

cCadastro := OemToAnsi("Calculo de Beneficios - VR") 

aAdd(aRegs,{cPerg,'01','Data Referencia        ?','','','mv_ch1','D',08,0,0,'G','NaoVazio   ','mv_par01','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ',''})
aAdd(aRegs,{cPerg,'02','Filial De              ?','','','mv_ch3','C',02,0,0,'G','           ','mv_par02','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','XM0',''})
aAdd(aRegs,{cPerg,'03','Filial Ate             ?','','','mv_ch4','C',02,0,0,'G','NaoVazio   ','mv_par03','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','XM0',''})
aAdd(aRegs,{cPerg,'04','Matricula De           ?','','','mv_ch5','C',06,0,0,'G','           ','mv_par04','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SRA',''})
aAdd(aRegs,{cPerg,'05','Matricula Ate          ?','','','mv_ch6','C',06,0,0,'G','NaoVazio   ','mv_par05','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SRA',''})
aAdd(aRegs,{cPerg,'06','Centro de Custo De     ?','','','mv_ch7','C',09,0,0,'G','           ','mv_par06','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','CTT',''})
aAdd(aRegs,{cPerg,'07','Centro de Custo Ate    ?','','','mv_ch8','C',09,0,0,'G','NaoVazio   ','mv_par07','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','CTT',''})
aAdd(aRegs,{cPerg,'08','Utilizacao De          ?','','','mv_chc','D',08,0,0,'C','           ','mv_par08','               ','','','','','','','','','','','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'09','Utilizacao Ate         ?','','','mv_che','D',08,0,0,'C','           ','mv_par09','','','','','','','','','','','','','','','','              ','','','','','               ','','','','','','',''})
aAdd(aRegs,{cPerg,'10','Dta SRH De             ?','','','mv_chf','D',08,0,0,'C','           ','mv_par10','               ','','','','','','','','','','','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'11','Dta SRH Ate            ?','','','mv_chg','D',08,0,0,'C','           ','mv_par11','','','','','','','','','','','','','','','','              ','','','','','               ','','','','','','',''})
aAdd(aRegs,{cPerg,'12','Dias Complementares    ?','','','mv_chy','N',02,0,0,'G','           ','mv_par12','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','',''})
aAdd(aRegs,{cPerg,'13','Tipo Calculo           ?','','','mv_chh','C',01,0,0,'C','           ','mv_par13','1 - Oficial    ','','','','','2 - Simulado   ','','','','',' ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'14','Numero Semana          ?','','','mv_chi','C',02,0,0,'G','NaoVazio   ','mv_par14','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','',''})
aAdd(aRegs,{cPerg,'15','Numero Lote            ?','','','mv_chj','C',05,0,0,'G','	        ','mv_par15','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','',''})
aAdd(aRegs,{cPerg,'16','Per Falta De           ?','','','mv_chk','D',08,0,0,'C','           ','mv_par16','               ','','','','','','','','','','','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'17','Per Falta Ate          ?','','','mv_chl','D',08,0,0,'C','           ','mv_par17','','','','','','','','','','','','','','','','              ','','','','','               ','','','','','','',''})
aAdd(aRegs,{cPerg,'18','Filtra p/ CC           ?','','','mv_chm','C',01,0,0,'C','           ','mv_par18','1 - Sim   ','','','','','2 - Nao   ','','','','',' ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'19','Centro de Custo:       ?','','','mv_ch7','C',60,0,0,'G','           ','mv_par19','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','',''})
aAdd(aRegs,{cPerg,'20','Data Admissao De       ?','','','mv_ch1','D',08,0,0,'G','           ','mv_par20','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ',''})
aAdd(aRegs,{cPerg,'21','Data Admissao Ate      ?','','','mv_ch1','D',08,0,0,'G','           ','mv_par21','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ',''})

AjustaSx1(aRegs)
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Calculo de Beneficios - VR") ) 
		
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
FormBatch( cCadastro, aSays, aButtons )
			
If nOpca == 1
	fCrgEmp__()
	Processa({|lEnd| RunCont(),"Calculando ..."}) 
Endif	

Return

Static Function RunCont()   

Local nxvx		:= 0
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
Private dDtSRHDe	:= mv_par10
Private dDtSRHAte   := mv_par11     
Private nDCmpl		:= mv_par12
Private cTpCalc     := AllTrim(Str(mv_par13)) //1 - Oficial    2 - SIMULADO  
Private nNSem__		:= AllTrim(StrZero(Val(mv_par14),2))
Private nNLot__		:= AllTrim(StrZero(Val(mv_par15),5))  
Private dPerFDe		:= MV_PAR16
Private dPerFAte	:= MV_PAR17
Private lFilCC_		:= MV_PAR18
Private cCC__ 		:= "" 
Private dDtaAdmD	:= MV_PAR20
Private dDtaAdmA	:= MV_PAR21  
Private lSRH__		:= .F.

If !Empty(dDtSRHDe)
	lSRH__	:= .T.
EndIf

//AJUSTANDO O FILTRO POR CENTRO DE CUSTO
If lFilCC_ == 1
	cCCDe 	:= ""
	cCCAte  := ""
	cCC__	:= ALLTRIM(MV_PAR19)
EndIf


If (MesAno(dDtIni) <> MesAno(dDtAte)) .Or.MesAno(dDtIni) = ""
	ALert("Periodo Invalido !")
	RETURN
EndIf           

//FUNCAO RESPONSAVEL POR AJUSTAR OS CAMPOS DE EMPRESA ORIGINAL - EMPRESA ATUAL
//fAjEmp__()

cComp___	:= ""
cComp___	:= Substr(DtoS(dDtIni),5,2) + Substr(DtoS(dDtIni),1,4) 
 
If cTpCalc == "1" .and. Empty(nNLot__)
	ALert("Para Calculo Oficial e obrigatorio informar um lote novo !")
	RETURN
EndIf           
            
If Empty(nNSem__)
	ALert("Obrigatorio informar qual a semana esta sendo calculada !")
	RETURN
EndIf  

//CALCULO OFICIAL
If cTpCalc == "1" 
	
	MsAguarde({|lEnd| _fFilLot(@lEnd)},"Validacao...","Validando Lote ...",.T.)    	
	MsAguarde({|lEnd| _fFilSeman(@lEnd)},"Validacao...","Validando Semana ...",.T.)
	
	If lSemUsad_    	
		Alert("Semana ja utilizada para esta compentencia. Calculo cancelado !")
		Return
	EndIf    
	
	If lLotUsad_ 
		Alert("Lote ja utilizado. Calculo cancelado !")
		Return
	EndIf    
Else
	nNLot__ := "00000" //LOTE DE REGISTROS SIMULADOS
EndIf


MsAguarde({|lEnd| _fFilFer(@lEnd)},"Carregando...","Carregando Feriados ...",.T.)   

If len(aEmp__) > 0 

	For nxvx := 1 To Len(aEmp__)

		//FIXANDO A FILIAL PARA CALCULAR UMA A UMA
		cFilDe   := aEmp__[nxvx,1]
		cFilAte  := aEmp__[nxvx,1]

		_aSpf := {}
		MsAguarde({|lEnd| fCarSPF_(@lEnd)},"Carregando...","Carregando Troca de Turno ...",.T.) 

		aFunc__ := {}
		MsAguarde({|lEnd| _fFilFunc(@lEnd)},"Filtrando...","Selecionando Funcionarios...",.T.)

		aAfast__ := {}
		MsAguarde({|lEnd| _fFilAfa(@lEnd)},"Carregando...","Selecionando Afastamentos...",.T.)

		//RETIRADO O HOME OFFICE DO VR
		//MsAguarde({|lEnd| _fFilHO(@lEnd)},"Carregando...","Selecionando Home Office...",.T.)

		aCalc__ := {}
		MsAguarde({|lEnd| _fCalcB(@lEnd)},"Calculando...","Calculando Dias de Beneficios...",.T.)

		MsAguarde({|lEnd| _fGrvSz4(@lEnd)},"Gravando...","Gravando informacoes na tabela SZ4...",.T.) 
		
	Next

EndIf

MsAguarde({|lEnd| _fGerLog(@lEnd)},"Gerando LOG...","Gerando planilha de Conferencia...",.T.)   

If lFez	
	cMsg := "Calculo realizado com sucesso !"
	Aviso( "Atencao", cMsg, { "OK" } ) 
Else
	ALert("Calculo nao realizado !")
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

If !Empty(dDtaAdmD) .And. !Empty(dDtaAdmA)
	cQry_ += " AND A.RA_ADMISSA >= '" + DtoS(dDtaAdmD) + "' AND A.RA_ADMISSA <= '" +  DtoS(dDtaAdmA)  + "' "   
EndIf

If lFilCC_ == 1
	cQry_ += " AND A.RA_CC IN (" + cCc__ + ") "
Else
	cQry_ += " AND A.RA_CC >= '" + cCcDe + "' AND A.RA_CC <= '" + cCcAte + "' "
EndIf        

cQry_ += " AND A.RA_XBLQ <> '1' " //FLAG DE BLOQUEIO DE ABANDONO / 1 - BLOQUEADO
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
			aADd(aFunc__,{XFUNC->RA_FILIAL, XFUNC->RA_MAT, XFUNC->RA_NOME, XFUNC->RA_ADMISSA, XFUNC->RA_CATFUNC,cTurn__,cDescT_,nValT__,XFUNC->RA_CC,cDscEsc__,XFUNC->RA_SINDICA,XFUNC->RA_XDTAAV, XFUNC->RA_XEMPOR, XFUNC->RA_XEMPAT, nHrsDia_  })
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

*-----------------------------------------*
//CARREGANDO INFORMACOES DE HOME OFFICE //
*-----------------------------------------*
Static Function _fFilHO(lEnd)    

Local cQry0 	:= ""    
Local dDta1__	
Local dDta2__	     
Local dPerIni	:= Substr(DtoS(dDtRef),1,6) + "01"
Local dPerFim	:= Substr(DtoS(dDtRef),1,6) + AllTrim(StrZero(f_UltDia(StoD(dPerIni)),2))

cQry0 := "SELECT * FROM " + RETSQLNAME("SZB") + " SZB "
cQry0 += "WHERE SZB.ZB_FILIAL >= '" + cFilDe + "' AND SZB.ZB_FILIAL <= '" + cFilAte + "' "
cQry0 += "AND SZB.ZB_MAT >= '" + cMatDe + "' AND SZB.ZB_MAT <= '" + cMatAte + "' "
cQry0 += "AND ((SZB.ZB_DATAINI >= '" + dPerIni + "' AND SZB.ZB_DATAINI <= '" + dPerFim + "') "
cQry0 += "OR (SZB.ZB_DATAFIM >= '" + dPerIni + "' AND SZB.ZB_DATAFIM <= '" + dPerFim + "') "   
cQry0 += "OR (SZB.ZB_DATAINI <= '" + dPerIni +"' AND SZB.ZB_DATAFIM >= '" +dPerFim + "') "
cQry0 += "OR (SZB.ZB_DATAFIM = '')) "
cQry0 += "AND SZB.D_E_L_E_T_ <> '*' "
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
	
		dDta1__ 	:= STOD(VRB_0->ZB_DATAINI)
		dDta2__ 	:= STOD(VRB_0->ZB_DATAFIM)
		
		If dDta1__ < dPerIni
			dDta1__ := dPerIni
		EndIf
		
		If dDta2__ > dPerFim
			dDta2__ := dPerFim
		EndIf		

		cDescAfa := "HOME OFFICE
		 		
		//1 - FILIAL
		//2 - MATRICULA
		//3 - INICIO AFASTAMENTO
		//4 - TERMINO AFASTAMENTO
		//5 - TIPO AFASTAMENTO
		//6 - DESCRICAO AFASTAMENTO
		aADd(aAfast__,{VRB_0->ZB_FILIAL, VRB_0->ZB_MAT,dDta1__,dDta2__,"000",cDescAfa  })
		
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
		
		//Pesquisando dias de SRH
		If lSRH__
			DiasVRSRH(cFil__,cMat__,cCodVr,@nDSRH)
		EndIf

		//Pesquisando Saldo de Dias de Falta
		nSldFlt("1",cFil__,cMat__,@nDSldF)

		aADd(aCalc__,{cFil__,cMat__,nQtRef_,nQtdAfa,nQtdFer,cTpAfa_,cDescAfa_,dDtaI_,dDtaF_,aFunc__[nxn,5],0,0,aFunc__[nxn,3],dDtIni,dDtAte,nDSldF,aFunc__[nxn,9],aFunc__[nxn,6],aFunc__[nxn,7],aFunc__[nxn,8],nDSRH,nDCmpl,aFunc__[nxn,11],aFunc__[nxn,03],cDscEsc__,aFunc__[nxn,13],aFunc__[nxn,14],aFunc__[nxn,15],aFunc__[nxn,4] })
		
	EndIf

Next

Return

*-------------------------------------*
//GRAVANDO INFORMACOES NA TABELA SZ4//
*-------------------------------------*                                        
Static Function _fGrvSZ4(lEnd)    

Local dDtaAdm__	:= CTOD("//")
Local cFil__    := ""
Local cMat__	:= "" 
Local cMesAno_	:= ""    
Local xEmpOri	:= ""
Local xEmpAtu	:= ""    
Local wxw 		:= 0 
Local nQtHrsD	:= 0 
Local nQtd__	:= 0 
Local nVal__	:= 0
Local nQtdAdt   := 0
Local nVlrAdt   := 0
Local nSldFal	:= 0  
Local nQtdFal	:= 0
Local nQtdDF	:= 0 
Local nQtdDa	:= 0
Local nQtdDd	:= 0     
Local nVlrDia__ := 0

dbSelectArea( "SZ4" )
dbSetOrder(2) //FILIAL + MATRICULA + COMPETENCIA + TIPO CALCULO + SEMANA + LOTE
dbGoTop()

For wxw := 1 To Len(aCalc__)

	nQtd__		:= 0 
	nVal__		:= 0
	nQtdAdt   	:= 0 
	nVlrAdt		:= 0
	nSldFal		:= 0    
	nQtdFal		:= 0 
	nVlrDia__   := 0 
	xEmpOri	    := ""
	xEmpAtu		:= ""
	nQtHrsD	    := 0 
	cFil__ 		:= ""       
	cMat__		:= ""
	cMesAno_	:= ""
	dDtaAdm__	:= CTOD("//")
	lFez		:= .T.
	cFil__ 		:= aCalc__[wxw,1]
	cMat__		:= aCalc__[wxw,2]
	cMesAno_	:= Substr(DtoS(aCalc__[wxw,14]),5,2) + Substr(DtoS(aCalc__[wxw,14]),1,4)
	nSldFal		:= aCalc__[wxw,16] 
	nQtdFal		:= aCalc__[wxw,16] 
	nVlrDia__   := aCalc__[wxw,20] 
	xEmpOri	    := aCalc__[wxw,26] 
	xEmpAtu		:= aCalc__[wxw,27] 
	nQtHrsD	    := aCalc__[wxw,28]  
	dDtaAdm__	:= STOD(aCalc__[wxw,29]) 

	//QUANTIDADES ORIGINAIS//
	nQtdDd	:= aCalc__[wxw,03] //DIAS DE DIREITO
	nQtdDa	:= aCalc__[wxw,04] //DIAS AFASTADOS
	nQtdDF	:= aCalc__[wxw,05] //DIAS DE FERIADO

	//QUANTIDADE//
	nQtd__ := aCalc__[wxw,03] //DIAS DE DIREITO
	nQtd__ := (nQtd__ + aCalc__[wxw,21]) //DIAS DE SRH

	If aCalc__[wxw,22] > 0 .And.  aCalc__[wxw,23] $ ('10/11/99') //CODIGOS DOS SINDICATOS
		nQtd__ := (nQtd__ + aCalc__[wxw,22]) //DIAS COMPLEMENTARES
	EndIf

	//SOMENTE SERA EXECUTADO PARA FUNCIOANRIOS QUE TENHAM DIAS DE DIRETIRO DE BENEFICIO
	If nQtd__ > 0 

		//ABATENDO A QUANTIDADE DE SALDO DE FALTAS//
		If nSldFal >= nQtd__
			nSldFal := (nSldFal - nQtd__)  //Atualizando Saldo de Faltas 
			nQtdFal := nQtd__	   			//Atualizando Quantidade de Faltas do relatorio de log 
			nQtd__  := 0
		ElseIf nQtd__ > nSldFal 
			nQtd__ := (nQtd__ - nSldFal)
			nSldFal := 0 //Atualizando Saldo de Faltas
		EndIf
          
	
		//EXECUTANDO AJUSTE DO SALDO DAS FALTAS
		nSldFlt("2",cFil__,cMat__,@nSldFal)

		/*

		//VALOR SEM CONSIDERAR ADIANTAMENTOS//   
		
		IF xEmpAtu == "02" .and. xEmpOri == "01" .and. dDtaAdm__ < CTOD("01/01/2021")   			
			//FUNCAO PARA BUSCAR O VALOR DO VR QUE O FUNCIONARIO RECEBIA NA EMPRESA ORIGINAL(URANET)
			//nVlrDia__ := fBVlr__(cFil__,cMat__,xEmpOri,xEmpAtu )

				//DEVIDO A ATUALIZACAO DA CONVENCAO MODIFICOU (DE 11.50 PARA 12.10) E (DE 8.34 PARA 8.80)
				If nVlrDia__ == 11.50
					nVlrDia__ := 13.07
				EndIf
				
				If nVlrDia__ == 8.34
					nVlrDia__ := 9.50
				EndIf
				
				If nVlrDia__ == 0				
					//CASO NAO LOCALIZA O ULTIMO VALOR NA EMPRESA DE ORIGEM, RETORNA O VALOR ATUAL PARA NAO CALCULAR ZERADO
					nVlrDia__ := aCalc__[wxw,20] 
				EndIf
		EndIf
		
		
		IF xEmpAtu == "01" .and. nQtHrsD > 6.20  .and. xEmpOri == "02"
			nVlrDia__ := 12.72
		EndIf
		
		IF xEmpAtu == "02" .and. nQtHrsD > 6.20 .and. dDtaAdm__ >= CTOD("01/01/2021")
	   		nVlrDia__ :=  13.07
   		EndIf

		*/

		nVal__ := Round((nQtd__ * nVlrDia__),2)

		//CALCULA O VALOR COM O ABATIMENTO/ACRESCIMO REFERENTE AO ADIANTAMENTO DE VR//
		fDescVR(cFil__,cMat__)
		fCalAbtVr(@nQtd__,@nVal__,@nQtdAdt,@nVlrAdt)

		//REAJUSTANDO O VALOR COM A NOVA QUANTIDADE - DEVIDO AOS ADIANTAMENTOS
		If nVlrAdt = 0 
			nVal__ := Round((nQtd__ * nVlrDia__),2)
		EndIf
    
    Else
		
		//ZERA OS DIAS DE FALTA POIS PODE EXISTIR UM CALCULO SIMULADO ONDE JA FOI ABATIDO OS DIAS DE FALTA    
    	nQtdFal := 0
      
	EndIf
	    
	//FILIAL + MATRICULA + COMPETENCIA + TIPO CALCULO + SEMANA + LOTE
		If SZ4->(!dbSeek(AllTrim(cFil__) + Alltrim(cMat__) + AllTrim(cMesAno_) + AllTrim(cTpCalc) + nNSem__ + nNLot__))
			RecLock("SZ4",.T.)
		Else
			RecLock("SZ4",.F.)
		EndIf                 
		
			SZ4->Z4_FILIAL 		:= cFil__
			SZ4->Z4_MAT    		:= cMat__
			SZ4->Z4_CC     		:= aCalc__[wxw,17]
			SZ4->Z4_COD    		:= aCalc__[wxw,18]
			SZ4->Z4_DESC   		:= aCalc__[wxw,19]
			SZ4->Z4_QTD    		:= nQtd__
			SZ4->Z4_VALUNIT		:= nVlrDia__
			SZ4->Z4_VALTOT 		:= nVal__
			SZ4->Z4_DATARQ 		:= dDataBase
			SZ4->Z4_MESANO 		:= cMesAno_
			SZ4->Z4_TIPO   		:= cTpCalc
			SZ4->Z4_UTILDE 		:= aCalc__[wxw,14]
			SZ4->Z4_UTILATE		:= aCalc__[wxw,15]
			SZ4->Z4_QTDF   		:= nQtdFal //aCalc__[wxw,16]
			SZ4->Z4_QTDSRH 		:= aCalc__[wxw,21]
			SZ4->Z4_QTDCMPL		:= aCalc__[wxw,22]
			SZ4->Z4_QTDADT 		:= nQtdAdt
			SZ4->Z4_VALADT 		:= nVlrAdt
			SZ4->Z4_QTDDD		:= nQtdDd
			SZ4->Z4_QTDDA		:= nQtdDA
			SZ4->Z4_QTDDF		:= nQtdDF 
			SZ4->Z4_SEMANA		:= nNSem__
			SZ4->Z4_NUML		:= nNLot__

			//CARREGANDO ARRAY COM AS INFORMACOES PARA GERACAO DO LOG
			aADd(aLog__,{cTpCalc,;
						aCalc__[wxw,14],;
						aCalc__[wxw,15],;
						cFil__,;
						cMat__,;
						aCalc__[wxw,17],;
						aCalc__[wxw,24],;
						aCalc__[wxw,18],;
						aCalc__[wxw,19],;
						aCalc__[wxw,25],;
						nQtdDd,;
						nQtdDA,;
						nQtdDF,;
						nQtdFal,; //aCalc__[wxw,16],;
						aCalc__[wxw,21],;
						nQtdAdt,;
						aCalc__[wxw,22],;
						nQtd__,;
						nVlrDia__,;
						nVlrAdt,;
						nVal__,;						
						nNSem__,;
						nNLot__})
			
		SZ4->(MsUnlock())	
	
	//EndIf

Next

Return  

*-----------------------------*
// PESQUISANDO DIAS DE FALTA //
*-----------------------------*
Static Function nSldFlt(cTpx, cFil__,cMat__,nDSldF)

Local cQuery_ := ""     
Local cQry_A  := ""

If cTpx == "1"

	cQuery_ := "SELECT * FROM " + RETSQLNAME("SZC") + " A "
	cQuery_ += " WHERE A.ZC_FILIAL = '" + cFil__ + "'"
	cQuery_ += " AND A.ZC_MAT = '" + cMat__ + "'"
	cQuery_ += " AND A.D_E_L_E_T_ = ' ' " 
	cQuery_ := CHANGEQUERY(cQuery_)     

	If Select("SZCNEW") > 0
		DbSelectArea("SZCNEW")
		DbClosearea()
	EndIf

	TcQuery cQuery_ New alias "SZCNEW"

	While SZCNEW->(!eof()) 	                   

		nDSldF += SZCNEW->ZC_QTDVR
		
		SZCNEW->(dbSkip())
	EndDo 

	If Select("SZCNEW") > 0
		DbSelectArea("SZCNEW")
		DbClosearea()
	EndIf 

ElseIf cTpx == "2"

	cQry_A := " UPDATE " + RETSQLNAME("SZC")
	cQry_A += " SET ZC_QTDVR = " + AllTrim(Str(nDSldF))
	cQry_A += " WHERE ZC_FILIAL = '" + cFil__ + "'"
	cQry_A += " AND ZC_MAT = '" + cMat__ + "'"
	cQry_A += " AND D_E_L_E_T_ <> '*' "  
	If cTpCalc == "1" //CALCULO OFICIAL 
		TcSqlExec( cQry_A )
	EndIf

EndIf

Return

*--------------------------*
//PESQUISANDO DIAS DE SRH //
*--------------------------*
Static Function DiasVRSRH(cFil__,cMat__,cCodVr,nDSRH)

Local cQuery_ := ""     
Local cQry_A  := ""

nDSRH		:= 0 // Zerando a Variavel 

cQuery_ := "SELECT SUM(Z7_QTD) VLTOTAL FROM " + RETSQLNAME("SZ7") + " A "
cQuery_ += " WHERE A.Z7_FILIAL = '" + cFil__ + "'"
cQuery_ += " AND A.Z7_MAT = '" + cMat__ + "'"
cQuery_ += " AND A.Z7_COD = '" + cCodVr + "'"
cQuery_ += " AND A.Z7_DTAPGTO >= '" + DtoS(dDtSRHDe) + "' AND A.Z7_DTAPGTO <= '" + DtoS(dDtSRHAte) + "'"  
cQuery_ += " AND A.Z7_FLAG = 'N' " 
cQuery_ += " AND A.Z7_TIPO = '2' " 
cQuery_ += " AND A.D_E_L_E_T_ = ' ' " 
cQuery_ += " GROUP BY A.Z7_FILIAL, A.Z7_MAT,A.Z7_COD,A.Z7_MESANO "
cQuery_ := CHANGEQUERY(cQuery_)     

If Select("SZ7NEW") > 0
   DbSelectArea("SZ7NEW")
   DbClosearea()
EndIf

TcQuery cQuery_ New alias "SZ7NEW"

While SZ7NEW->(!eof()) 	                   

   	nDSRH += SZ7NEW->VLTOTAL
	
	SZ7NEW->(dbSkip())
EndDo 

If Select("SZ7NEW") > 0
   DbSelectArea("SZ7NEW")
   DbClosearea()
EndIf 

cQry_A := " UPDATE " + RETSQLNAME("SZ7")
cQry_A += " SET Z7_FLAG = 'S' "
cQry_A += " WHERE Z7_FILIAL = '" + cFil__ + "'"
cQry_A += " AND Z7_MAT = '" + cMat__ + "'"
cQry_A += " AND Z7_COD = '" + cCodVr + "'"
cQry_A += " AND Z7_DTAPGTO >= '" + DtoS(dDtSRHDe) + "' AND Z7_DTAPGTO <= '" + DtoS(dDtSRHAte) + "'"  
cQry_A += " AND Z7_FLAG = 'N' "   
cQry_A += " AND Z7_TIPO = '2' " 
cQry_A += " AND D_E_L_E_T_ = ' ' "  
If cTpCalc == "1" //CALCULO OFICIAL 
	TcSqlExec( cQry_A )
EndIf

Return

*------------------------------------------------------------*
//FUNCAO PARA REALIZAR O DESCONTO DE ADIANTAMENTO REALIZADO //
*------------------------------------------------------------*
Static Function fDescVR(cFil__,cMat__)

Local _xQtdN:= 0
Local _xQtdP:= 0      
Local _xVlrP:= 0
Local _xVlrN:= 0
Local _xTpQ := ""
Local _xTpV := ""
Local _xVlr:= 0
Local _xQtd:= 0 

_aAdt := {}

cQRY_X := " SELECT * FROM " + RetSqlName("SZ8")
cQRY_X += " WHERE Z8_FILIAL = '" + cFil__ + "'"
cQRY_X += " AND Z8_MAT = '" + cMat__ + "'"  
cQRY_X += " AND Z8_TPBENEF = '1' "
If lReemb
	cQRY_X += " AND Z8_COMP = '" + cCompRe + "' "
	cQRY_X += " AND Z8_FLAG = '0' "   
	cQRY_X += " AND Z8_PROCESS = '2' "   //1=Pedido;2=Extra
	cQRY_X += " AND Z8_SEMANA = '" + nNSem__ + "' "
Else
	cQRY_X += " AND Z8_COMP = '" + cComp___ + "' "
	cQRY_X += " AND Z8_FLAG = '0' "   
	cQRY_X += " AND Z8_PROCESS = '1' "   //1=Pedido;2=Extra    
	cQRY_X += " AND Z8_SEMANA = '" + nNSem__ + "' "
EndIf
cQRY_X += " AND D_E_L_E_T_ <> '*' " 

TcQuery cQRY_X New Alias "SZ8NEW"

DbSelectArea("SZ8NEW")
DbGotop()
While !SZ8NEW->(Eof())

	If SZ8NEW->Z8_TIPO == "0" .And. SZ8NEW->Z8_REF == "1" 		//Subtrai e Quantidade 
		_xQtdN += SZ8NEW->Z8_QUANT  
	ElseIf SZ8NEW->Z8_TIPO == "1" .And. SZ8NEW->Z8_REF == "1" 	//Soma e Quantidade		
		_xQtdP += SZ8NEW->Z8_QUANT 
	EndIf
	
	If SZ8NEW->Z8_TIPO == "0" .And. SZ8NEW->Z8_REF == "0" 		//Subtrai e Valor
		_xVlrN += SZ8NEW->Z8_VLR  
	ElseIf SZ8NEW->Z8_TIPO == "1" .And. SZ8NEW->Z8_REF == "0" 	//Soma e Valor		
		_xVlrP += SZ8NEW->Z8_VLR 
	EndIf
	 

SZ8NEW->(dbSkip())
EndDo   

If (_xVlrP > 0)  .Or. (_xVlrN > 0) 
	If _xVlrP > _xVlrN
		_xVlr := (_xVlrP - _xVlrN)  
		_xTpV  := "1" //SOMA
	ElseIf _xVlrP < _xVlrN
		_xVlr := (_xVlrN - _xVlrP)  
		_xTpV  := "0" //SUBTRAI
	EndIf
EndIf


If (_xQtdN > 0)  .Or. (_xQtdP > 0) 
	If _xQtdP > _xQtdN
		_xQtd  := (_xQtdP - _xQtdN)  
		_xTpQ  := "1"  //SOMA
	ElseIf _xQtdP < _xQtdN
		_xQtd  := (_xQtdN - _xQtdP)  
		_xTpQ  := "0" //SUBTRAI
	EndIf
EndIf

If (_xQtd > 0) .Or. (_xVlr > 0) 
	aAdD(_aAdt,{_xTpQ,_xQtd,_xTpV,_xVlr})
EndIf
   
SZ8NEW->(DBCLOSEAREA())      

cQRY_XY := "UPDATE " + RetSqlName("SZ8")
cQRY_XY += " SET Z8_FLAG = '1', Z8_DTAPED = '" + DTOS(DATE()) + "' "  
cQRY_XY += " WHERE Z8_FILIAL = '" + cFil__ + "'"
cQRY_XY += " AND Z8_MAT = '" + cMat__ + "'"  
cQRY_Xy += " AND Z8_TPBENEF = '1' "
If lReemb
	cQRY_XY += " AND Z8_COMP = '" + cCompRe + "' "
	cQRY_XY += " AND Z8_SEMANA = '" + nNSem__ + "' "
	cQRY_XY += " AND Z8_FLAG = '0' "                       
	cQRY_XY += " AND D_E_L_E_T_ <> '*' "   
	tcSqlExec(cQRY_XY)	
Else
	cQRY_XY += " AND Z8_COMP = '" + cComp___ + "' "
	cQRY_XY += " AND Z8_SEMANA = '" + nNSem__ + "' "	
	cQRY_XY += " AND Z8_FLAG = '0' "                       
	cQRY_XY += " AND D_E_L_E_T_ <> '*' "   
	If cTpCalc == "1" //CALCULO OFICIAL 
		tcSqlExec(cQRY_XY)
	EndIf
EndIf


Return()

//CALCULA O VALOR COM O ABATIMENTO REFERENTE AO ADIANTAMENTO DE VR//
Static Function fCalAbtVr(nQtd__,nVal__,nQtdAdt,nVlrAdt)

Local xxwx := 0 

 	If Len(_aAdt) > 0 
				
		For xxwx := 1 To Len(_aAdt)
		    
			If _aAdt[xxwx,2] > 0 // Quantidade

				nQtdAdt := _aAdt[xxwx,2] 

				If _aAdt[xxwx,1] ==  "0" // Desconta
						
					nQtd__ := (nQtd__ - _aAdt[xxwx,2]) 	
					   	    	   	    				   	    
					If nQtd__ < 0 
						nQtd__ := 0
					EndIf
						
				ElseIf _aAdt[xxwx,1] ==  "1" // Soma
						
				    nQtd__ := (nQtd__ + _aAdt[xxwx,2]) 		   	    
						
				EndIf 					
						
			EndIf   				   	    
					   	
			If _aAdt[xxwx,4] > 0 // Valor   					   			   	

				nVlrAdt := _aAdt[xxwx,4]

				If _aAdt[xxwx,3] ==  "0" // Desconta								   				   	    
						
			   	    nVal__ := Round((nVal__ - _aAdt[xxwx,4]),2)
						
			   	    If nVal__ < 0 			   	
			    		nVal__ := 0			   	
			    	EndIf
		
			   	ElseIf _aAdt[xxwx,3] ==  "1" // Soma
		
				   	nVal__ := Round((nVal__ + _aAdt[xxwx,4]),2)
		
			   	EndIf			   		
		
			EndIf	   	       
				   	
		Next                                  	   	    		   	    		   	    
					   	
	EndIf	

Return

*----------------*
//GERANDO LOG  //                                                                              
*----------------*                                        
Static Function _fGerLog(lEnd)   

Local oExcel 		:= FWMSEXCEL():NEW()   
Local cArq__		:= ""	
Local cTip__		:= "" 
Local cTxt__ 		:= "" 
Local lGerTxt		:= .F. 
Local yxy			:= 0   
Local nRet			:= 0 
Local cPathArq		:= ""

If cEmpAnt == "01"
	cPathArq	:= "C:\TEMP\URANET_BENEF_VR_" + DTOS(DATE()) + ".TXT"
Else
	cPathArq	:= "C:\TEMP\KONECTA_BENEF_VR_" + DTOS(DATE()) + ".TXT"
EndIf
                              

If cTpCalc <> "2" //CALCULO DIFERENTE DE SIMULADO
    
    lGerTxt	:= .T.
             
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
	
EndIf

cArq__	:= "C:\TEMP\CONFERENCIA_BENEFICIO_" + DTOS(DATE()) + "_" + StrTran(TIME(),":","")  + ".XML"
fErase(cArq__)

oExcel:ADDWORKSHEET	("CONFERENCIA_VR") 
oExcel:ADDTABLE 	("CONFERENCIA_VR", "Analítico")
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Tipo' 				,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Utilizacao De'		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Utilizacao Ate'		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Filial' 			,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Matricula' 			,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Cod CC' 			,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Nome'		 		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Cod Turno' 			,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Desc Turno'			,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Escala Turno'		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Dias Uteis' 		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Dias Afastados' 	,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Dias Feriado' 		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Dias Falta'	 		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Dias SRH'			,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Dias Adiant'		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Dias Compl'			,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Qtd VR'		 		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Vlr Unitario'		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Vlr Adiant'	 		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Vlr Total'	 		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Semana'		 		,1,1)
oExcel:ADDCOLUMN	("CONFERENCIA_VR", "Analítico",'Lote'		 		,1,1)


For yxy := 1 To Len(aLog__)
     
	cTxt__ := ""

	If aLog__[yxy,01] == "2"
		cTip__	:= "SIMULADO"
	ElseIf aLog__[yxy,01] == "3"
		cTip__	:= "REEMBOLSO"
	Else
		cTip__	:= "OFICIAL"
	EndIf           
	
	oExcel:ADDROW		("CONFERENCIA_VR", "Analítico",{ 	cTip__,; 
															DtoC(aLog__[yxy,02]),; 
															dToC(aLog__[yxy,03]),;
															aLog__[yxy,04],;														
															aLog__[yxy,05],;
															aLog__[yxy,06],;
															aLog__[yxy,07],;
															aLog__[yxy,08],;
															aLog__[yxy,09],; 
															aLog__[yxy,10],;																														
															aLog__[yxy,11],;
															aLog__[yxy,12],;
															aLog__[yxy,13],;																																													
															aLog__[yxy,14],;
															aLog__[yxy,15],;
															aLog__[yxy,16],;
															aLog__[yxy,17],;
															aLog__[yxy,18],;
															aLog__[yxy,19],;
															aLog__[yxy,20],;
															aLog__[yxy,21],;
															aLog__[yxy,22],;
															aLog__[yxy,23]})  
															
 
If lGerTxt    
	cTxt__  := cTip__ + ";"
	cTxt__  += DtoC(aLog__[yxy,02]) + ";"
	cTxt__  += DtoC(aLog__[yxy,03]) + ";"
	cTxt__  += aLog__[yxy,04] + ";"											
	cTxt__  += aLog__[yxy,05] + ";"
	cTxt__  += aLog__[yxy,06] + ";"
	cTxt__  += aLog__[yxy,07] + ";"
	cTxt__  += aLog__[yxy,08] + ";"
	cTxt__  += aLog__[yxy,09] + ";"
	cTxt__  += aLog__[yxy,10] + ";"
	cTxt__  += AllTrim(Str(aLog__[yxy,11])) + ";"
	cTxt__  += AllTrim(Str(aLog__[yxy,12])) + ";"
	cTxt__  += AllTrim(Str(aLog__[yxy,13])) + ";"
	cTxt__  += AllTrim(Str(aLog__[yxy,14])) + ";"
	cTxt__  += AllTrim(Str(aLog__[yxy,15])) + ";"
	cTxt__  += AllTrim(Str(aLog__[yxy,16])) + ";"
	cTxt__  += AllTrim(Str(aLog__[yxy,17])) + ";"
	cTxt__  += AllTrim(Str(aLog__[yxy,18])) + ";"
	cTxt__  += AllTrim(Str(aLog__[yxy,19])) + ";"
	cTxt__  += AllTrim(Str(aLog__[yxy,20])) + ";"
	cTxt__  += AllTrim(Str(aLog__[yxy,21])) + ";"
	cTxt__  += aLog__[yxy,22] + ";"
	cTxt__  += aLog__[yxy,23] + ";"
	cTxt__  += DtoC(dPerFDe) + ";"
	cTxt__  += DtoC(dPerFAte) 
	
	fWrite(nHandle,cTxt__+Chr(13)+chr(10))															
EndIf

Next   

If lGerTxt
	FClose(nHandle)
EndIf

oExcel:ACTIVATE()
oExcel:GETXMLFILE( cArq__ )
oExcel := FreeObj(oExcel)

Return

*--------------------------*
//CADASTRO - HOME OFFICE //
*--------------------------*
User Function CadHO()

AxCadastro("SZB","Cadastro Home Office")

Return(.T.)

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
                          
*------------------------------*
//PESQUISANDO NUMERO DE LOTE  //
*------------------------------*

Static Function _fFilLot(lEnd)

Local cQry_ := ""

cQry_ += " SELECT DISTINCT(Z4_NUML) FROM " + RETSQLNAME("SZ4")
cQry_ += " WHERE D_E_L_E_T_ <> '*' "
cQry_ += " AND Z4_NUML = '" + nNLot__ + "' "   
cQry_ += " AND Z4_TIPO = '1' "
cQry_ += " GROUP BY Z4_NUML "
cQry_ := CHANGEQUERY(cQry_)                  
	                                   
If Select("ARQTB3") > 0
	dbSelectArea("ARQTB3")
    dbCloseArea()
EndIf
	
TCQUERY cQry_ NEW ALIAS "ARQTB3" 
	                                                                   
DBSelectArea("ARQTB3") 
dbGoTop()          
While !ARQTB3->(EOF())     

		lLotUsad_ := .T.
		
ARQTB3->(dbSkip()) 
EndDo

If Select("ARQTB3") > 0 
	dbSelectArea("ARQTB3")
    dbCloseArea()
EndIf

Return 

*--------------------------------*
//PESQUISANDO NUMERO DE SEMANA  //
*--------------------------------*

Static Function _fFilSeman(lEnd)

Local cQry_ := ""

cQry_ += " SELECT DISTINCT(Z4_SEMANA) FROM " + RETSQLNAME("SZ4")
cQry_ += " WHERE D_E_L_E_T_ <> '*' "
cQry_ += " AND Z4_SEMANA = '" + nNSem__ + "' "
cQry_ += " AND Z4_MESANO = '" + cComp___ + "' "
cQry_ += " AND Z4_TIPO = '1' "
cQry_ += " GROUP BY Z4_SEMANA "
cQry_ := CHANGEQUERY(cQry_)                  
	                                   
If Select("ARQTB7") > 0
	dbSelectArea("ARQTB7")
    dbCloseArea()
EndIf
	
TCQUERY cQry_ NEW ALIAS "ARQTB7" 
	                                                                   
DBSelectArea("ARQTB7") 
dbGoTop()          
While !ARQTB7->(EOF())     

		lSemUsad_ := .T.
		
ARQTB7->(dbSkip()) 
EndDo

If Select("ARQTB7") > 0 
	dbSelectArea("ARQTB7")
    dbCloseArea()
EndIf

Return


*------------------------------------------*
//ROTINA DE CALCULO SOMENTE DE REEMBOLSO //
*------------------------------------------*
User Function NEWREEMB()

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Local nOpca := 0
Private cComp		:= ""                                                                          
Private cPerg   	:= PADR("4W4LCBNEW",LEN(SX1->X1_GRUPO))  
Private aRegs		:= {} 
Private lFez		:= .F.
Private cMsg		:= ""   
Private cTpCalc     := "3"       
Private dPerFDe		:= CTOD("//")
Private dPerFAte	:= CTOD("//")

cCadastro := OemToAnsi("Calculo de Reembolso - VR") 

aAdd(aRegs,{cPerg,'01','Filial De              ?','','','mv_ch3','C',02,0,0,'G','           ','mv_par01','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','XM0',''})
aAdd(aRegs,{cPerg,'02','Filial Ate             ?','','','mv_ch4','C',02,0,0,'G','NaoVazio   ','mv_par02','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','XM0',''})
aAdd(aRegs,{cPerg,'03','Matricula De           ?','','','mv_ch5','C',06,0,0,'G','           ','mv_par03','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SRA',''})
aAdd(aRegs,{cPerg,'04','Matricula Ate          ?','','','mv_ch6','C',06,0,0,'G','NaoVazio   ','mv_par04','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SRA',''})
aAdd(aRegs,{cPerg,'05','Centro de Custo De     ?','','','mv_ch7','C',09,0,0,'G','           ','mv_par05','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','CTT',''})
aAdd(aRegs,{cPerg,'06','Centro de Custo Ate    ?','','','mv_ch8','C',09,0,0,'G','NaoVazio   ','mv_par06','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','CTT',''})
aAdd(aRegs,{cPerg,'07','Competencia (MMAAAA)   ?','','','mv_chc','C',06,0,0,'G','NaoVazio   ','mv_par07','               ','','','','','','','','','','','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'08','Numero Semana          ?','','','mv_chi','C',02,0,0,'G','NaoVazio   ','mv_par08','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','',''})
aAdd(aRegs,{cPerg,'09','Filtra p/ CC           ?','','','mv_chm','C',01,0,0,'C','           ','mv_par09','1 - Sim   ','','','','','2 - Nao   ','','','','',' ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'10','Centro de Custo:       ?','','','mv_ch7','C',60,0,0,'G','           ','mv_par10','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','',''})
aAdd(aRegs,{cPerg,'11','Data Admissao De       ?','','','mv_ch1','D',08,0,0,'G','NaoVazio   ','mv_par11','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ',''})
aAdd(aRegs,{cPerg,'12','Data Admissao Ate      ?','','','mv_ch1','D',08,0,0,'G','NaoVazio   ','mv_par12','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ',''})

AjustaSx1(aRegs)
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Calculo de Reembolso - VR") ) 
		
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
FormBatch( cCadastro, aSays, aButtons )
			
If nOpca == 1
	Processa({|lEnd| RunProcx(),"Calculando Reembolso ..."}) 
Endif	

Return

Static Function RunProcx()  

Private lFez		:= .F.
Private lSemUsad_	:= .F.
Private lReemb		:= .T.
Private _cFimPerP   := SubsTR(GetMv("MV_PONMES"),1,8) //PRIMEIRO DIA DO PERIODO DE PONTO ATUAL   
Private a1Func__	:= {}
Private aRegra__	:= {}     
Private aCalc__		:= {} 
Private _aAdt 		:= {}
Private aLog__		:= {}
Private _aSpf		:= {}
Private cFilDe   	:= mv_par01
Private cFilAte  	:= mv_par02
Private cMatDe   	:= mv_par03
Private cMatAte  	:= mv_par04
Private cCcDe    	:= mv_par05
Private cCcAte   	:= mv_par06
Private cCompRe		:= mv_par07
Private nNSem__		:= AllTrim(StrZero(Val(mv_par08),2))
Private lFilCC_		:= MV_PAR09
Private cCC__ 		:= ""    
Private dDtaAdmD	:= MV_PAR11
Private dDtaAdmA	:= MV_PAR12

//AJUSTANDO O FILTRO POR CENTRO DE CUSTO
If lFilCC_ == 1
	cCCDe 	:= ""
	cCCAte  := ""
	cCC__	:= ALLTRIM(MV_PAR10)
EndIf

If Empty(nNSem__)
	ALert("Obrigatorio informar qual a semana esta sendo calculada !")
	RETURN
EndIf  

MsAguarde({|lEnd| _fFilSeRe(@lEnd)},"Validacao...","Validando Semana ...",.T.)

If lSemUsad_    	
	Alert("Semana ja utilizada para esta compentencia. Calculo cancelado !")
	Return
EndIf  

//PROCESSANDO FUNCOES
MsAguarde({|lEnd| fCarSPF_(@lEnd)},"Carregando...","Carregando Troca de Turno ...",.T.) 
MsAguarde({|lEnd| _FunReemb(@lEnd)},"Selecionando...","Selecionando Funcionarios...",.T.)
MsAguarde({|lEnd| _CalcReemb(@lEnd)},"Calculando...","Calculando Reembolso - VR ...",.T.)
MsAguarde({|lEnd| _fGerLog(@lEnd)},"Gerando LOG...","Gerando planilha de Conferencia...",.T.)   


If lFez	
	cMsg := "Calculo  de Reembolso, realizado com sucesso !"
	Aviso( "Atencao", cMsg, { "OK" } ) 
Else
	ALert("Calculo de Reembolso, nao realizado !")
EndIf  

Return 

*---------------------------------------------*
//PESQUISANDO NUMERO DE SEMANA -  REEMBOLSO //
*---------------------------------------------*

Static Function _fFilSeRe(lEnd)

Local cQry_ := ""

cQry_ += " SELECT DISTINCT(Z4_SEMANA) FROM " + RETSQLNAME("SZ4")
cQry_ += " WHERE D_E_L_E_T_ <> '*' "
cQry_ += " AND Z4_SEMANA = '" + nNSem__ + "' "
cQry_ += " AND Z4_MESANO = '" + cCompRe + "' "
cQry_ += " AND Z4_TIPO = '3' " //REEMBOLSO
cQry_ += " GROUP BY Z4_SEMANA "
cQry_ := CHANGEQUERY(cQry_)                  
	                                   
If Select("ARQTB7") > 0
	dbSelectArea("ARQTB7")
    dbCloseArea()
EndIf
	
TCQUERY cQry_ NEW ALIAS "ARQTB7" 
	                                                                   
DBSelectArea("ARQTB7") 
dbGoTop()          
While !ARQTB7->(EOF())     

		lSemUsad_ := .T.
		
ARQTB7->(dbSkip()) 
EndDo

If Select("ARQTB7") > 0 
	dbSelectArea("ARQTB7")
    dbCloseArea()
EndIf

Return

*--------------------------------------*
//FILTRANDO FUNCIOANRIOS - REEMBOLSO //                                                                              
*--------------------------------------*
Static Function _FunReemb(lEnd)

Local cQry_ 	:= ""
Local cTurn__ 	:= ""
Local cDescT_ 	:= ""  
Local cDscEsc__	:= ""
Local nLocSPF 	:= 0    
Local nValT__	:= 0

cQry_ := ""
cQry_ += " SELECT * FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SR6") + " C, " + RETSQLNAME("SZ8") + " D "
cQry_ += " WHERE 1=1 " 
cQry_ += " AND A.RA_FILIAL >= '" + cFilDe + "' AND A.RA_FILIAL <= '" + cFilAte + "' "
cQry_ += " AND A.RA_MAT >= '" + cMatDe + "' AND A.RA_MAT <= '" + cMatAte + "' "

If !Empty(dDtaAdmD) .And. !Empty(dDtaAdmA)
	cQry_ += " AND A.RA_ADMISSA >= '" + DtoS(dDtaAdmD) + "' AND A.RA_ADMISSA <= '" +  DtoS(dDtaAdmA)  + "' "   
EndIf

If lFilCC_ == 1
	cQry_ += " AND A.RA_CC IN (" + cCc__ + ") "
Else
	cQry_ += " AND A.RA_CC >= '" + cCcDe + "' AND A.RA_CC <= '" + cCcAte + "' "
EndIf

cQry_ += " AND A.RA_XBLQ <> '1' " //FLAG DE BLOQUEIO DE ABANDONO / 1 - BLOQUEADO
cQry_ += " AND A.RA_XOPTVR = 'S' " //SOMENTE QUEM TEM SIM NO CADASTRO DE FUNCIONARIO
cQry_ += " AND A.RA_DEMISSA = ''  "
cQry_ += " AND A.RA_TNOTRAB = C.R6_TURNO "
cQry_ += " AND A.RA_FILIAL = D.Z8_FILIAL "
cQry_ += " AND A.RA_MAT = D.Z8_MAT "
cQry_ += " AND D.Z8_COMP = '" + cCompRe + "' "
cQry_ += " AND D.Z8_FLAG = '0' "             
cQRY_ += " AND D.Z8_TPBENEF = '1' "   //1=VR;2=VT
cQry_ += " AND D.Z8_PROCESS = '2' "   //1=Pedido;2=Extra
cQry_ += " AND A.D_E_L_E_T_ <> '*' "
cQry_ += " AND D.D_E_L_E_T_ <> '*' "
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
 	//03 - CC
	//04 - NOME
	//05 - CATEGORIA (MENSALISTA/ESTAGIARIO) 
	//06 - CODIGO VR
	//07 - DESCRICAO VR
	//08 - VALOR UNITARIO  
	//09 - QTD REEMBOLSO
	//10 - VLR REEMBOLSO               
		
	*------------------------*
	//BUSCANDO TURNO ATUAL //
	*------------------------*		
	cDscEsc__	:= ""
	nValT__		:= 0
	nLocSPF 	:= 0 
	If (nLocSPF := Ascan( _aSpf , {|x| x[1]+x[2] == XFUNC->RA_FILIAL + XFUNC->RA_MAT  })) > 0
		cTurn__ := Alltrim(_aSpf[nLocSPF,3]) 
	Else
		cTurn__ 	:= AllTrim(XFUNC->R6_TURNO)
		cDescT_ 	:= Alltrim(XFUNC->R6_DESC) 
		cDscEsc__   := Alltrim(XFUNC->R6_XCDESCA) 
		nValT__		:= XFUNC->R6_VLRVR
	EndIf                                 
	
	If nValT__ = 0 
		cDescT_ 	:= getAdvFVal("SR6","R6_DESC",xFilial("SR6")+cTurn__,1,"NAO LOCALIZADO")
		cDscEsc__	:= getAdvFVal("SR6","R6_XCDESCA",xFilial("SR6")+cTurn__,1,"1")
		nValT__		:= getAdvFVal("SR6","R6_VLRVR",xFilial("SR6")+cTurn__,1,0)
	EndIf
		
		If nValT__ > 0 
			aADd(a1Func__,{XFUNC->RA_FILIAL, XFUNC->RA_MAT,XFUNC->RA_CC, XFUNC->RA_NOME, XFUNC->RA_CATFUNC,cTurn__,cDescT_,XFUNC->R6_VLRVR,0,0})
		EndIf
		
	XFUNC->(dbSkip()) 
EndDo
			
If Select("XFUNC") > 0 
	dbSelectArea("XFUNC")
    dbCloseArea()
EndIf  

Return  

*---------------------------------*
//CALCULANDO REEMBOLSO DE VR    //
*---------------------------------*

Static Function _CalcReemb(lEnd)   

Local nxn 		:= 0 
Local nQtd__	:= 0 
Local nQtdAdt	:= 0
Local nVlrAdt	:= 0
Local nVal__	:= 0 
Local cFil__ 	:= ""
Local cMat__ 	:= ""
Local lGrv____	:= .F.

//01 - FILIAL
//02 - MATRICULA
//03 - CC
//04 - NOME
//05 - CATEGORIA (MENSALISTA/ESTAGIARIO) 
//06 - CODIGO VR
//07 - DESCRICAO VR
//08 - VALOR UNITARIO  
//09 - QTD REEMBOLSO
//10 - VLR REEMBOLSO 

dbSelectArea("SZ4")
dbGoTop()
dbSetOrder(3) //Z4_FILIAL+Z4_MAT+Z4_MESANO+Z4_TIPO+Z4_SEMANA

For nxn := 1 To Len(a1Func__)

	cFil__ 	:= a1Func__[nxn,01]
	cMat__ 	:= a1Func__[nxn,02]
	nQtd__	:= 0 
	nVal__	:= 0 

	//CALCULA O VALOR COM O ABATIMENTO/ACRESCIMO REFERENTE AO ADIANTAMENTO DE VR//
	fDescVR(cFil__,cMat__)
	fCalAbtVr(@nQtd__,@nVal__,@nQtdAdt,@nVlrAdt)

	//REAJUSTANDO O VALOR COM A NOVA QUANTIDADE - DEVIDO AOS ADIANTAMENTOS
	If nVlrAdt = 0 
		nVal__ := Round((nQtdAdt * a1Func__[nxn,08]),2)
	EndIf

	If nVlrAdt > 0 .Or. nQtdAdt > 0 
		a1Func__[nxn,09]	:= nQtdAdt
		a1Func__[nxn,10]	:= nVlrAdt
		lGrv____ := .T.
	EndIf

	//X2_UNICO
	//ANTIGO - Z4_FILIAL+Z4_MAT+Z4_QTD+Z4_MESANO+DTOS(Z4_DATARQ)+Z4_TIPO
	//ATUAL - Z4_FILIAL+Z4_MAT+Z4_QTD+Z4_MESANO+DTOS(Z4_DATARQ)+Z4_TIPO+Z4_SEMANA

	If lGrv____

		//FILIAL + MATRICULA + COMPETENCIA + TIPO CALCULO + SEMANA
		If SZ4->(!dbSeek(AllTrim(cFil__) + Alltrim(cMat__) + AllTrim(cCompRe) + AllTrim("3") + nNSem__))
			RecLock("SZ4",.T.)
		//Else
			//RecLock("SZ4",.F.)
		EndIf                 
		
			SZ4->Z4_FILIAL 		:= cFil__
			SZ4->Z4_MAT    		:= cMat__
			SZ4->Z4_CC     		:= a1Func__[nxn,03]
			SZ4->Z4_COD    		:= a1Func__[nxn,06]
			SZ4->Z4_DESC   		:= a1Func__[nxn,07]
			SZ4->Z4_QTD    		:= a1Func__[nxn,09]
			SZ4->Z4_QTDADT 		:= a1Func__[nxn,09]
			SZ4->Z4_VALUNIT		:= a1Func__[nxn,08]
			SZ4->Z4_VALADT 		:= a1Func__[nxn,10]
			SZ4->Z4_VALTOT 		:= nVal__
			SZ4->Z4_DATARQ 		:= dDataBase
			SZ4->Z4_MESANO 		:= cCompRe
			SZ4->Z4_TIPO   		:= "3"
			SZ4->Z4_SEMANA		:= nNSem__

			//CARREGANDO ARRAY COM AS INFORMACOES PARA GERACAO DO LOG
			aADd(aLog__,{"3",;
						CTOD("//"),;
						CTOD("//"),;
						cFil__,;
						cMat__,;
						a1Func__[nxn,03],;
						a1Func__[nxn,04],;
						a1Func__[nxn,06],;
						a1Func__[nxn,07],;
						"",;
						0,;
						0,;
						0,;
						0,;
						0,;
						a1Func__[nxn,09],;
						0,;
						a1Func__[nxn,09],;
						a1Func__[nxn,08],;
						a1Func__[nxn,10],;
						nVal__,;
						nNSem__,;
						""})

		lFez := .T.	
		SZ4->(MsUnlock())	

	EndIf

Next

Return

*---------------------------------*
//AJUSTANDO CAMPOS DE EMPRESAS  //
*---------------------------------*
Static Function fAjEmp__()        

Local cUpdx__	:= ""

//cUpdx__	:= "UPDATE " + RETSQLNAME("SRA") + " SET RA_XEMPAT = '" + cEmpAnt + "' WHERE D_E_L_E_T_ <> '*' AND RA_DEMISSA = '' "
cUpdx__	:= "UPDATE " + RETSQLNAME("SRA") + " SET RA_XEMPAT = '" + cEmpAnt + "' WHERE D_E_L_E_T_ <> '*' AND RA_SITFOLH <> 'D' "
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

*-----------------------------------------*
//CARREGANDO FILIAIS QUE POSSUEM CALCULO //
*-----------------------------------------*
Static Function fCrgEmp__()

Local cQry_ := ""

	cQry_ += " SELECT DISTINCT(RA_FILIAL) COD_FIL FROM " + RETSQLNAME("SRA")
	cQry_ += " WHERE D_E_L_E_T_ <> '*' "
	cQry_ += " AND RA_DEMISSA = '' "
	cQry_ += " ORDER BY 1 "
	cQry_ := CHANGEQUERY(cQry_)                  
		                                   
	If Select("XSW4X") > 0
		dbSelectArea("XSW4X")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry_ NEW ALIAS "XSW4X" 
		                                                                   
	DBSelectArea("XSW4X") 
	dbGoTop()          
	While !XSW4X->(EOF()) 
	     
			aADd(aEmp__,{XSW4X->COD_FIL})
		
		XSW4X->(dbSkip()) 
	EndDo
				
	If Select("XSW4X") > 0 
		dbSelectArea("XSW4X")
	    dbCloseArea()
	EndIf 

Return

*----------------------------------------*
//ROTINA DE CALCULO SOMENTE DIAS DE HE //
*----------------------------------------*
User Function BNFHE()

Local aSays:={ }, aButtons:= { } //<== arrays locais de preferencia
Local nOpca := 0
Private cComp		:= ""                                                                          
Private cPerg   	:= PADR("4W77UCBNEW",LEN(SX1->X1_GRUPO))  
Private aRegs		:= {} 
Private lFez		:= .F.
Private cMsg		:= ""   
Private cTpCalc     := "4"       
Private dPerFDe		:= CTOD("//")
Private dPerFAte	:= CTOD("//")

cCadastro := OemToAnsi("Calculo de Reembolso - VR - HE") 

aAdd(aRegs,{cPerg,'01','Filial De              ?','','','mv_ch3','C',02,0,0,'G','           ','mv_par01','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','XM0',''})
aAdd(aRegs,{cPerg,'02','Filial Ate             ?','','','mv_ch4','C',02,0,0,'G','NaoVazio   ','mv_par02','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','XM0',''})
aAdd(aRegs,{cPerg,'03','Matricula De           ?','','','mv_ch5','C',06,0,0,'G','           ','mv_par03','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SRA',''})
aAdd(aRegs,{cPerg,'04','Matricula Ate          ?','','','mv_ch6','C',06,0,0,'G','NaoVazio   ','mv_par04','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','SRA',''})
aAdd(aRegs,{cPerg,'05','Centro de Custo De     ?','','','mv_ch7','C',09,0,0,'G','           ','mv_par05','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','CTT',''})
aAdd(aRegs,{cPerg,'06','Centro de Custo Ate    ?','','','mv_ch8','C',09,0,0,'G','NaoVazio   ','mv_par06','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','CTT',''})
aAdd(aRegs,{cPerg,'07','Competencia (MMAAAA)   ?','','','mv_chc','C',06,0,0,'G','NaoVazio   ','mv_par07','               ','','','','','','','','','','','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'08','Numero Semana          ?','','','mv_chi','C',02,0,0,'G','NaoVazio   ','mv_par08','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','',''})
aAdd(aRegs,{cPerg,'09','Data HE De    	       ?','','','mv_ch1','D',08,0,0,'G','NaoVazio   ','mv_par09','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ',''})
aAdd(aRegs,{cPerg,'10','Data HE Ate            ?','','','mv_ch1','D',08,0,0,'G','NaoVazio   ','mv_par10','               ','','','','','             ','','','','','             ','','','','','              ','','','','','               ','','','','   ',''})
aAdd(aRegs,{cPerg,'11','Status Periodo         ?','','','mv_chm','C',01,0,0,'C','           ','mv_par11','1 - Aberto   ','','','','','2 - Fechado   ','','','','',' ','','','','','              ','','','','','               ','','','','   ','','',''})

AjustaSx1(aRegs)
Pergunte(cPerg,.F.)   
	   
AADD(aSays,OemToAnsi("Calculo de Reembolso - VR - HE") ) 
		
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )
		
			
FormBatch( cCadastro, aSays, aButtons )
			
If nOpca == 1
	Processa({|lEnd| RProcx(),"Calculando Reembolso HE ..."}) 
Endif	

Return

Static Function RProcx()  

Private lFez		:= .F.
Private lSemUsad_	:= .F. 
Private a6Func__	:= {}
Private a7Func__	:= {}
Private aLog__		:= {}
Private _aSpf		:= {}
Private cFilDe   	:= mv_par01
Private cFilAte  	:= mv_par02
Private cMatDe   	:= mv_par03
Private cMatAte  	:= mv_par04
Private cCcDe    	:= mv_par05
Private cCcAte   	:= mv_par06
Private cCompRe		:= mv_par07
Private nNSem__		:= AllTrim(StrZero(Val(mv_par08),2))
Private dDtaDH		:= MV_PAR09
Private dDtaAH		:= MV_PAR10
Private lPer_x		:= MV_PAR11
Private cTbl__		:= ""
Private cCmp__		:= ""

If lPer_x == 1
	cTbl__	:= RetSqlName("SPC")
	cCmp__	:= "PC_"
ElseIf lPer_x == 2
	cTbl__	:= RetSqlName("SPH")
	cCmp__	:= "PH_"
EndIf

If Empty(nNSem__)
	ALert("Obrigatorio informar qual a semana esta sendo calculada !")
	RETURN
EndIf  

MsAguarde({|lEnd| _fFilSeRe(@lEnd)},"Validacao...","Validando Semana ...",.T.)

If lSemUsad_    	
	Alert("Semana ja utilizada para esta compentencia. Calculo cancelado !")
	Return
EndIf  

//PROCESSANDO FUNCOES
MsAguarde({|lEnd| _BscDHE(@lEnd)},"Selecionando...","Selecionando Dias de Horas Extras...",.T.)
If Len(a6Func__) > 0 
	MsAguarde({|lEnd| _FunReHE(@lEnd)},"Selecionando...","Selecionando Funcionarios...",.T.)
	MsAguarde({|lEnd| _fGSZ4(@lEnd)},"Calculando...","Calculando Reembolso HE - VR ...",.T.)
	MsAguarde({|lEnd| _fGerLog(@lEnd)},"Gerando LOG...","Gerando planilha de Conferencia...",.T.)   
EndIf

If lFez	
	cMsg := "Calculo  de Reembolso HE, realizado com sucesso !"
	Aviso( "Atencao", cMsg, { "OK" } ) 
Else
	ALert("Calculo de Reembolso HE, nao realizado !")
EndIf  

Return

Static Function _BscDHE(lEnd)

Local cQry__ := ""

cQry__ := "SELECT " + cCmp__ + "FILIAL FILIAL, " + cCmp__ + "MAT MATRICULA, COUNT(*) QTDHE FROM " + cTbl__ + " B "
cQry__ += "WHERE  B.D_E_L_E_T_ <> '*' "
//cQry__ += "AND " + cCmp__ + "PD IN ('135','136') "
cQry__ += "AND " + cCmp__ + "PD IN ('BH8','136') "
cQry__ += "AND " + cCmp__ + "DATA >= '" + DtoS(dDtaDH) + "' "
cQry__ += "AND " + cCmp__ + "DATA <= '" + DtoS(dDtaAH) + "' "
cQry__ += "AND " + cCmp__ + "FILIAL >= '" + cFilDe + "' "
cQry__ += "AND " + cCmp__ + "FILIAL <= '" + cFilAte + "' "
cQry__ += "AND " + cCmp__ + "MAT >= '" + cMatDe + "' "
cQry__ += "AND " + cCmp__ + "MAT <= '" + cMatAte + "' "
cQry__ += "GROUP BY " + cCmp__ + "FILIAL, " + cCmp__ + "MAT"
cQry__ += "ORDER BY " + cCmp__ + "FILIAL, " + cCmp__ + "MAT"
cQry__ := CHANGEQUERY(cQry__)                  
		                                   
If Select("XSZ4X") > 0
	dbSelectArea("XSZ4X")
	dbCloseArea()
EndIf
	
TCQUERY cQry__ NEW ALIAS "XSZ4X" 
																		
DBSelectArea("XSZ4X") 
dbGoTop()          
While !XSZ4X->(EOF()) 
		
		aADd(a6Func__,{XSZ4X->FILIAL, XSZ4X->MATRICULA, XSZ4X->QTDHE})
	
	XSZ4X->(dbSkip()) 
EndDo
			
If Select("XSZ4X") > 0 
	dbSelectArea("XSZ4X")
	dbCloseArea()
	EndIf  

Return

Static Function _FunReHE(lEnd)

Local cQry_ 	:= ""
Local cTurn__ 	:= ""
Local cDescT_ 	:= ""  
Local cDscEsc__	:= ""
Local nLocSPF 	:= 0    
Local nValT__	:= 0  
Local nHrsDia_	:= 0 
Local tty := 0 

If Len(a6Func__) > 0 

	For tty := 1 To Len(a6Func__)

		cQry_ := ""
		cQry_ += " SELECT * FROM " + RETSQLNAME("SRA") + " A, " + RETSQLNAME("SR6") + " C "
		cQry_ += " WHERE 1=1 " 
		cQry_ += " AND A.RA_FILIAL = '" + a6Func__[tty,1] + "' "
		cQry_ += " AND A.RA_MAT = '" + a6Func__[tty,2] + "' "   
		cQry_ += " AND A.RA_XBLQ <> '1' " //FLAG DE BLOQUEIO DE ABANDONO / 1 - BLOQUEADO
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
				cTurn__ 	:= AllTrim(XFUNC->R6_TURNO)
				cDescT_ 	:= Alltrim(XFUNC->R6_DESC) 
				cDscEsc__   := Alltrim(XFUNC->R6_XCDESCA) 
				nValT__		:= XFUNC->R6_VLRVR 
				nHrsDia_	:= XFUNC->R6_XHRSDIA
												
				If nValT__ = 0 
					cDescT_ 	:= getAdvFVal("SR6","R6_DESC",xFilial("SR6")+cTurn__,1,"NAO LOCALIZADO")
					cDscEsc__	:= getAdvFVal("SR6","R6_XCDESCA",xFilial("SR6")+cTurn__,1,"1")
					nValT__		:= getAdvFVal("SR6","R6_VLRVR",xFilial("SR6")+cTurn__,1,0)
					nHrsDia_	:= getAdvFVal("SR6","R6_XHRSDIA",xFilial("SR6")+cTurn__,1,0)
				EndIf
				
				If nValT__ > 0 
					aADd(a7Func__,{XFUNC->RA_FILIAL, XFUNC->RA_MAT, XFUNC->RA_NOME, XFUNC->RA_ADMISSA, XFUNC->RA_CATFUNC,cTurn__,cDescT_,XFUNC->R6_VLRVR,XFUNC->RA_CC,cDscEsc__,XFUNC->RA_SINDICA,XFUNC->RA_XDTAAV, XFUNC->RA_XEMPOR, XFUNC->RA_XEMPAT, nHrsDia_, a6Func__[tty,3]  })
				EndIf
				
			XFUNC->(dbSkip()) 
		EndDo
					
		If Select("XFUNC") > 0 
			dbSelectArea("XFUNC")
			dbCloseArea()
		EndIf  

	Next
EndIf

Return    

*-------------------------------------*
//GRAVANDO INFORMACOES NA TABELA SZ4 - referente a HE//
*-------------------------------------*                                        
Static Function _fGSZ4(lEnd)    

Local dDtaAdm__	:= CTOD("//")
Local cFil__    := ""
Local cMat__	:= "" 
Local cMesAno_	:= ""    
Local xEmpOri	:= ""
Local xEmpAtu	:= ""    
Local wxw 		:= 0 
Local nQtHrsD	:= 0 
Local nQtd__	:= 0 
Local nVal__	:= 0
Local nQtdAdt   := 0
Local nVlrAdt   := 0
Local nSldFal	:= 0  
Local nQtdFal	:= 0
Local nQtdDF	:= 0 
Local nQtdDa	:= 0
Local nQtdDd	:= 0     
Local nVlrDia__ := 0
Local nNLot__	:= "00099"

dbSelectArea( "SZ4" )
dbSetOrder(2) //FILIAL + MATRICULA + COMPETENCIA + TIPO CALCULO + SEMANA + LOTE
dbGoTop()

For wxw := 1 To Len(a7Func__)

	nQtd__		:= 0 
	nVal__		:= 0
	nQtdAdt   	:= 0 
	nVlrAdt		:= 0
	nSldFal		:= 0    
	nQtdFal		:= 0 
	nVlrDia__   := 0 
	xEmpOri	    := ""
	xEmpAtu		:= ""
	nQtHrsD	    := 0 
	cFil__ 		:= ""       
	cMat__		:= ""
	cMesAno_	:= ""
	dDtaAdm__	:= CTOD("//")
	lFez		:= .T.
	cFil__ 		:= a7Func__[wxw,1]
	cMat__		:= a7Func__[wxw,2]
	cMesAno_	:= cCompRe
	nSldFal		:= 0
	nQtdFal		:= 0
	nVlrDia__   := a7Func__[wxw,8]
	xEmpOri	    := ""
	xEmpAtu		:= ""
	nQtHrsD	    := 0
	nQtd__      := a7Func__[wxw,16]
	nVal__ 		:= Round((nQtd__*nVlrDia__),2)
	
	//FILIAL + MATRICULA + COMPETENCIA + TIPO CALCULO + SEMANA + LOTE
		If SZ4->(!dbSeek(AllTrim(cFil__) + Alltrim(cMat__) + AllTrim(cMesAno_) + AllTrim(cTpCalc) + nNSem__ + nNLot__))
			RecLock("SZ4",.T.)
		Else
			RecLock("SZ4",.F.)
		EndIf                 
		
			SZ4->Z4_FILIAL 		:= cFil__
			SZ4->Z4_MAT    		:= cMat__
			SZ4->Z4_CC     		:= a7Func__[wxw,9]
			SZ4->Z4_COD    		:= a7Func__[wxw,6]
			SZ4->Z4_DESC   		:= a7Func__[wxw,7]
			SZ4->Z4_QTD    		:= nQtd__
			SZ4->Z4_VALUNIT		:= nVlrDia__
			SZ4->Z4_VALTOT 		:= nVal__
			SZ4->Z4_DATARQ 		:= dDataBase
			SZ4->Z4_MESANO 		:= cMesAno_
			SZ4->Z4_TIPO   		:= cTpCalc
			SZ4->Z4_UTILDE 		:= dDtaDH
			SZ4->Z4_UTILATE		:= dDtaAH
			SZ4->Z4_QTDF   		:= nQtdFal //aCalc__[wxw,16]
			SZ4->Z4_QTDSRH 		:= 0
			SZ4->Z4_QTDCMPL		:= 0
			SZ4->Z4_QTDADT 		:= nQtdAdt
			SZ4->Z4_VALADT 		:= nVlrAdt
			SZ4->Z4_QTDDD		:= nQtdDd
			SZ4->Z4_QTDDA		:= nQtdDA
			SZ4->Z4_QTDDF		:= nQtdDF 
			SZ4->Z4_SEMANA		:= nNSem__
			SZ4->Z4_NUML		:= nNLot__		
			
		SZ4->(MsUnlock())	
	

		//CARREGANDO ARRAY COM AS INFORMACOES PARA GERACAO DO LOG -- aki
		aADd(aLog__,{cTpCalc,;
					dDtaDH,;
					dDtaAH,;
					cFil__,;
					cMat__,;
					a7Func__[wxw,9],;
					a7Func__[wxw,3],;
					a7Func__[wxw,6],;
					a7Func__[wxw,7],;
					Space(01),;
					nQtdDd,;
					nQtdDA,;
					nQtdDF,;
					nQtdFal,; 
					0,;
					nQtdAdt,;
					0,;
					nQtd__,;
					nVlrDia__,;
					nVlrAdt,;
					nVal__,;						
					nNSem__,;
					nNLot__})
			
	//EndIf
	lFez := .T.

Next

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

