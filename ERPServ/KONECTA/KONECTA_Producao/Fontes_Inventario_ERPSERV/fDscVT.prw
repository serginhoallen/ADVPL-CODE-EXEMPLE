#include "rwmake.ch"     
#include "topconn.ch"

User Function fDscVT()

Local cQry_x 	:= ""     
Local cVrb		:= aCodFol[0051,1] 
Local cVrb1		:= aCodFol[0031,1] 
Local cVrb2		:= aCodFol[0032,1] 
Local cVrb3		:= aCodFol[0033,1]  
Local cVrb4		:= aCodFol[0048,1]  

Local cVrb5		:= aCodFol[0041,1]  
Local cVrb6		:= aCodFol[0042,1]  

Local cFil__ 	:= ""
Local cMat__ 	:= ""          
Local nDesc__   := 0  
Local nDesc1__  := 0   
Local nSalbX    := 0 
Local cvrbB_	:= "748"
Local nVlB__	:= 0 

cFil__ := SRA->RA_FILIAL
cMat__ := SRA->RA_MAT

//FAZENDO A COMPOSICAO DO SALARIO MES
nSalbX := Round( ( fBuscaPd(cVrb1) +  fBuscaPd(cVrb2) +  fBuscaPd(cVrb3) +  fBuscaPd(cVrb4) +  fBuscaPd(cVrb5) +  fBuscaPd(cVrb6) ) ,2)


cQry_x := " SELECT SUM(Z3_VALTOT) VALOR FROM " + RETSQLNAME("SZ3") + " A "
cQry_x += " WHERE A.Z3_FILIAL = '" + cFil__ + "' "
cQry_x += " AND A.Z3_MAT = '" + cMat__ + "' "
cQry_x += " AND A.Z3_UTILDE >= '" + (CANOMES + "01") + "' AND Z3_UTILATE <= '" + (CANOMES + "31") + "' "    
cQry_x += " AND A.Z3_TIPO IN ('1','3','4') " //1=Oficial; 2=Simulado; 3=Reembolso;
cQry_x += " AND A.Z3_VALTOT > 0 "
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
		
		//REGRA PADRAO - BASICA			
		nDesc__		:= SZLNEW->VALOR				
		nDesc1__	:= Round((nSalbX * 0.06),2)      		
		
		If nDesc1__ < nDesc__
			nDesc__ := nDesc1__
		EndIf
		
		
		//GERANDO A VERBA DE DESCONTO  
		iF nDesc__ > 0 .And. SRA->RA_CATFUNC $ ("M/H")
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

//DESCONTO NA RESCISAO
User Function fDsVTRes()

Local cQry_x 		:= ""     
//Local cVrb			:= aCodFol[0051,1] 
Local cVrb1			:= aCodFol[0048,1] 
Local cVrb2			:= ""
Private nQtRef_ 	:= 0 
Private dDtTerm 	:= CTOD("//")
Private dDtaAdm_    := CTOD("//")
Private cFil__ 		:= ""
Private cMat__ 		:= ""   
Private cTurn__ 	:= "" 
Private cDscEsc__   := ""
Private nQtdExc		:= 0
Private aAfast__    := {}
Private _aFeriado   := {}

cFil__ := M->RG_FILIAL
cMat__ := M->RG_MAT
cCompx_:= MesAno(M->RG_DATADEM)

//CARREGANDO OS DIAS DE FERIADO
_fSelFer()

//BUSCANDO INFORMACAO DOS FUNCIONARIOS
fBscSRAx()

//ESCALA DE TRABALHO
cDscEsc__   := getAdvFVal("SR6","R6_XESCVT",xFilial("SR6")+cTurn__,1,"1")   


//FAZENDO A COMPOSICAO DO SALARIO MES
nSalbX := Round( ( fBuscaPd(cVrb1) ) ,2)

If cEmpAnt == "01"
	cVrb2 := "491"
Else
	cVrb2 := "491"
EndIf

cQry_x := " SELECT SUM(RN_VUNIATU) VALOR FROM " + RETSQLNAME("SM7") + " A, " + RETSQLNAME("SRN") + " B "
cQry_x += " WHERE A.M7_FILIAL = '" + cFil__ + "' "
cQry_x += " AND A.M7_MAT = '" + cMat__ + "' "
cQry_x += " AND A.M7_TPVALE = '0' "
cQry_x += " AND M7_CODIGO = RN_COD " 
cQry_x += " AND A.D_E_L_E_T_ <> '*'  "
cQry_x += " AND B.D_E_L_E_T_ <> '*' "
cQry_x := CHANGEQUERY(cQry_x)     

If Select("SZLNEW") > 0
   DbSelectArea("SZLNEW")
   DbClosearea()
EndIf

TcQuery cQry_x New alias "SZLNEW"

While SZLNEW->(!eof())  
		
	//BUSCANDO O ULTIMO DIA DE CALCULO DE BENEFICIO PARA O FUNCIONARIO
	nQtdExc := 0 
	dDtTerm	:= CTOD("//")
	fxBscSZ3()

	If dDtTerm > M->RG_DATADEM

		//BUSCANDO PERIODOS DE AFASTAMENTOS
		_fSelAfa()

		//CALCULANDO DIAS DE BENEFICIOS

		If !Empty(M->RA_XDTAAV) .and. (M->RA_XDTAAV < dDtTerm)
			dDtTerm := M->RA_XDTAAV
		EndIf

		_fCalB((M->RG_DATADEM+1),dDtTerm) 

		If nQtRef_ > (nQtdExc - DIASTRAB)
			nQtRef_ := (nQtdExc - DIASTRAB)
		EndIf

		If nQtRef_ > 0 
			FGeraVerba(cVrb2,Round((SZLNEW->VALOR * (nQtRef_*2)),2),,,,,,,,,.T.)
		EndIf
	
	EndIf

	SZLNEW->(dbSkip()) 
EndDo 

If Select("SZLNEW") > 0
   DbSelectArea("SZLNEW")
   DbClosearea()
EndIf   

Return            

//EXEMPLO
//COMPRA DE 15/01 A 31/01 - TIVE DIREITO APENAS 4 DIAS DE BENEFICIO
//QUANDO FOR FEITA A RESCISAO NO DIA 21/01 O SISTEMA ESTA CONSIDERANDO O PROPORCIONAL DO DIA 21 AO 31 - TOTALIZANDO 7 DIAS
//POREM EU SO RECEBI 4 DIAS, OU SEJA, ESTA DESCONTANDO MAIOR QUE O RECEBIDO

Static Function fxBscSZ3()

Local cQry_x := " "    

cQry_x := " SELECT MAX(Z3_UTILATE) DTTRM, Z3_QTD QTD  FROM " + RETSQLNAME("SZ3") + " A "
cQry_x += " WHERE A.Z3_FILIAL = '" + cFil__ + "' "
cQry_x += " AND A.Z3_MAT = '" + cMat__ + "' "
cQry_x += " AND A.Z3_TIPO IN ('1') " //1=Oficial
cQry_x += " AND A.Z3_VALTOT > 0 "
cQry_x += " AND A.D_E_L_E_T_ <> '*' "  
cQry_x += " GROUP by Z3_UTILDE, Z3_QTD "
cQry_x += " order by Z3_UTILDE DESC"
cQry_x := CHANGEQUERY(cQry_x)     

If Select("SZLXNEW") > 0
   DbSelectArea("SZLXNEW")
   DbClosearea()
EndIf

TcQuery cQry_x New alias "SZLXNEW"

While SZLXNEW->(!eof())  

		nQtdExc := SZLXNEW->QTD
		dDtTerm	:= STOD(SZLXNEW->DTTRM)
		Return

	SZLXNEW->(dbSkip()) 
EndDo 

If Select("SZLXNEW") > 0
   DbSelectArea("SZLXNEW")
   DbClosearea()
EndIf   

Return

*---------------------------------*
//  BUSCANDO INFORMCAO DO SRA   //
*---------------------------------*
Static Function fBscSRAx()

Local cQry_G := " "    

cQry_G := " SELECT * FROM " + RETSQLNAME("SRA") + " A "
cQry_G += " WHERE A.RA_FILIAL = '" + cFil__ + "' "
cQry_G += " AND A.RA_MAT = '" + cMat__ + "' "
cQry_G := CHANGEQUERY(cQry_G)     

If Select("SZLGNEW") > 0
   DbSelectArea("SZLGNEW")
   DbClosearea()
EndIf

TcQuery cQry_G New alias "SZLGNEW"

While SZLGNEW->(!eof())  
		cTurn__  := SZLGNEW->RA_TNOTRAB
		dDtaAdm_ := StoD(SZLGNEW->RA_ADMISSA)
	SZLGNEW->(dbSkip()) 
EndDo 

If Select("SZLGNEW") > 0
   DbSelectArea("SZLGNEW")
   DbClosearea()
EndIf   

Return

Static Function _fSelAfa()    

Local cQry0 	:= ""    
Local dDta1__	
Local dDta2__	     
Local dPerIni	:= Substr(DtoS(M->RG_DATADEM),1,6) + "01"
Local dPerFim	:= Substr(DtoS(M->RG_DATADEM),1,6) + AllTrim(StrZero(f_UltDia(StoD(dPerIni)),2))

cQry0 := "SELECT * FROM " + RETSQLNAME("SR8") + " SR8 "
cQry0 += "WHERE SR8.R8_FILIAL = '" + cFil__ + "' "
cQry0 += "AND SR8.R8_MAT = '" + cMat__ + "' "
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

		aADd(aAfast__,{VRB_0->R8_FILIAL, VRB_0->R8_MAT,dDta1__,dDta2__,VRB_0->R8_TIPOAFA,""  })
		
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

Static Function _fCalB(dDtIni,dDtAte)   

Local n := 0 
Local lFeriado	:= .F. 
Local dDataIni	:= dDtIni
Local dDataFim	:= dDtAte
Local cDias___  := ""

	If cDscEsc__ == "3" //(7 x 1) De Segunda a Sabado
		cDias___	:= "234567"	 
	ElseIf cDscEsc__ == "2" //(6 x 2) De Segunda a Sabado
		cDias___	:= "234567"	
	Else
		//De Segunda a Sexta Feira
		cDias___	:= "23456"		
	EndIf

	//TRATANDO CASOS DE ADMISSAO DENTRO DO PERIODO SOLICITADO
	If dDtaAdm_ > dDataIni
		dDataIni := dDtaAdm_
	EndIf                
	
	For n := dDataIni to dDataFim
	   
	   lFeriado	:= .F. 
	                                                  
	   If Str(Dow(dDataIni),1) $ cDias___
	       
	  		If !( Ascan(_aFeriado,{ |x| x[1] = cFil__ .AND. x[2] = dDataIni } ) = 0 )
	  	   		lFeriado	:= .T. 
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
			   
				If  nPos1 <= 0 
				    nQtRef_ ++ 
				Endif 
	
			EndIf
			
	   EndIf
	  
	   dDataIni ++
	
	Next  
	

Return


*----------------------*
//CARREGANDO FERIADOS //                                                                              
*----------------------*                                        
Static Function _fSelFer()

Local _dPerIni	:= Substr(DtoS(M->RG_DATADEM),1,6) + "01"
Local _dPerFim	:= Substr(DtoS(M->RG_DATADEM),1,6) + AllTrim(StrZero(f_UltDia(StoD(_dPerIni)),2))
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
