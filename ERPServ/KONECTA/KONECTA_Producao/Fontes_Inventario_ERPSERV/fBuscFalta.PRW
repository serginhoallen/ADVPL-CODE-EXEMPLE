#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"  

User Function fBscFalta() 

Local aParametros   := {}
Local aRet          := {}
Local cLoad         := "Importação de Fltas"
Local cMsgProc      := "Processo concluido com sucesso !"
Private dDtaD       := ""
Private dDtaA       := ""   
Private aAfast__    := {}
Private aDiaF__		:= {}

//Parametros
aAdd(aParametros, {1,"Data De: "     	,Space(10),"","","","",40,.T.} )
aAdd(aParametros, {1,"Data Ate: "    	,Space(10),"","","","",40,.T.} )

If ParamBox(aParametros,"Importação de Faltas",@aRet,,,,,,, cLoad, .T./*lCanSave*/, .T. /*lUserSave*/)

    dDtaD         := cToD(MV_PAR01)
    dDtaA         := cToD(MV_PAR02)  

	//fGerxw()             
	MsAguarde({|lEnd| fGerxw(@lEnd)},"Executando...","Rotina em execucao ...",.T.)
    Aviso("Faltas importadas ... ", cMsgProc, {"Ok"}, 3, "Processo finalizado")

endif

Return

Static Function fGerxw(lEnd)

Local cMsgNoYes 	:= "" 
Local cTextAviso	:= ""
Local lLig_			:= .T.
Private cPerIni_	:= ""
Private cPerFim_	:= "" 
Private aIntg_		:= {}
Private lInt_x  	:= .F.  
Private cTpSr0_		:= ""
Private cTblPer		:= ""
Private cCmpPer		:= ""
Private cPd__		:= "519" //EVENTO DE FALTA 
Private cPd2__		:= "523" //EVENTO DE SAIDA ANTECIPADA
Private lFeriado	:= .F. 
Private aFlt_		:= {}
Private _aFeriado 	:= {}  

iF lLig_

	cPerIni_	:= DtoC(dDtaD)
	cPerFim_	:= DtoC(dDtaA)
	
	MsAguarde({|lEnd| _fFilFer(@lEnd)},"Carregando...","Carregando Feriados ...",.T.)   
	MsAguarde({|lEnd| _fFilHO(@lEnd)},"Carregando...","Carregando Home Office ...",.T.)   

	
	If FWAlertYesNo("Periodo selecionado esta aberto ?","Selecao de Periodo!")
		cTblPer		:= "SPC"
		cCmpPer		:= "PC_"
		cMsgNoYes 	:= "Deseja importar as faltas do Período Aberto (" + cPerIni_ + "-" + cPerFim_ + ") para controle dos Beneficios ? "   
	Else
		cTblPer		:= "SPH"
		cCmpPer		:= "PH_"
		cMsgNoYes 	:= "Deseja importar as faltas do Período Fechado (" + cPerIni_ + "-" + cPerFim_ + ") para controle dos Beneficios ? "   

	EndIf	
	
	cTextAviso:="Sera realizada a importação dos dias de faltas " + CHR(13)+CHR(10)
	cTextAviso+="para compra dos Beneficios !"
	Aviso('Atencao',cTextAviso,{'Ok'})  
		
	If FWAlertYesNo( OemToAnsi( cMsgNoYes ) , "" )		
		ProcFecVT_()  
		//Rotina responsavel por gravar os registros de funcionarios que nao possuem apontamentos (caso de periodo inteiro de afastamento)
		fGrvUlt_()
	EndIF     
	
EndIf

Return

Static Function ProcFecVT_()         

Local cQry  	:= ""  
Local cPerg 	:= Substr("URARH0004"+Space(10),1,10)
Local aRegs 	:= {}      
Local nPsx_ 	:= 0
Local nPos      := 0
Local dDtax     := CtoD("//")		
Local dDtay     := CtoD("//")	
Local lPula__	:= .F.	
Local lSeg_		:= .F.
Local nHrsD_	:= 0 
Local nHrsQ_	:= 0 
Local nQtAux_	:= 0 

Private cMot_	:= ""   
Private nTotVT_	:= 0 
Private nTotVR_ := 0    
Private cFil__	:= ""
Private cMat__	:= ""  
Private cTurn_	:= ""
Private cEscl_	:= ""
Private lTdFil__:= .F.  
Private lTdMat__:= .F.            
Private cComp__	:= ""  
Private cFilMat_:= ""  
    
aAdd(aRegs,{cPerg,'01','Filial:'			,'','','mv_ch1','C',002,0,0,'G','','mv_par01',""     ,"","","","",""     ,"","","","","","","","","","","","","","","","","","","SM0"})
Aadd(aRegs,{cPerg,"02","Todas Filiais ?"	,'','',"mv_ch2","N",001,0,0,"C",'',"mv_par02","1-Sim","","","","","2-Nao","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,'03','Matricula:'			,'','','mv_ch1','C',006,0,0,'G','','mv_par03',""     ,"","","","",""     ,"","","","","","","","","","","","","","","","","","","SRA"})
Aadd(aRegs,{cPerg,"04","Todas Matriculas ?"	,'','',"mv_ch2","N",001,0,0,"C",'',"mv_par04","1-Sim","","","","","2-Nao","","","","","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs)
Pergunte(cPerg,.T.) 
	

cFil_____ := MV_PAR01
lTdFil__  := If (MV_PAR02 == 1,.T.,.F.)
cMat____  := MV_PAR03
lTdMat__  := If (MV_PAR04 == 1,.T.,.F.)
cPerIni_  := CtoD(cPerIni_)
cPerFim_  := CtoD(cPerFim_)    

/* ALGUMAS VALIDACOES */
If Empty(cFil_____) .And.  !lTdFil__
	Alert("Parametros preenchidos incorretamente !")
	Return
EndIf

If Empty(cMat____) .And.  !lTdMat__
	Alert("Parametros preenchidos incorretamente !")
	Return
EndIf 

If !Empty(cFil_____) .And.  lTdFil__
	Alert("Parametros preenchidos incorretamente !")
	Return
EndIf

If !Empty(cMat____) .And.  lTdMat__
	Alert("Parametros preenchidos incorretamente !")
	Return
EndIf     

//BUSCA INFORMACOES DOS DIAS DE AFASTAMENTO PARA COMPOR OS DIAS DE FALTAS
fBusRF0() 
aSort(aDiaF__,,,{|x,y| x[1] + x[2] + DtoS(x[3]) < y[1] + y[2] + DtoS(y[3])  })

cQry := "SELECT "
cQry += cCmpPer + "FILIAL FILIAL, "
cQry += cCmpPer + "MAT MATRICULA, "
cQry += cCmpPer + "TURNO TURNO, "
cQry += cCmpPer + "PD EVENTO, "
cQry += cCmpPer + "ABONO ABONO, "
cQry += cCmpPer + "DATA DTADIA, "
cQry += cCmpPer + "QUANTC QUANTC "
cQry += " FROM " 
cQry += cTblPer + cEmpAnt + "0 "
cQry += "A WHERE A.D_E_L_E_T_ <> '*' "                 
cQry += "AND " + cCmpPer + "DATA >= '" + DtoS(cPerIni_) + "' "
cQry += "AND " + cCmpPer + "DATA <= '" + DtoS(cPerFim_) + "' " 
If !lTdFil__
	cQry += "AND " + cCmpPer + "FILIAL = '" + cFil_____ + "' "
EndIf 

If !lTdMat__ .And. !lTdFil__
	cQry += "AND " + cCmpPer + "MAT = '" + cMat____ + "' "
EndIf
cQry += "ORDER BY "
cQry +=  cCmpPer + "FILIAL, "
cQry +=  cCmpPer + "MAT "
cQry := CHANGEQUERY(cQry)     

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf

TcQuery cQry New alias "SZNEW"

While SZNEW->(!eof())

		cFilMat_ := (SZNEW->FILIAL + SZNEW->MATRICULA)         		
		
		cFil__  := SZNEW->FILIAL
		cMat__	:= SZNEW->MATRICULA
		nHrsD_	:= 0 
		nHrsQ_	:= 0 
		nQtAux_	:= 4 
		dDtax   := CtoD("//")		
		dDtay   := CtoD("//")	
		cTurn_	:= ""
		cEscl_	:= "" //1=5x2;2=6x1;3=12x36
		lPula__	:= .F.	
		lSeg_	:= .F.

		//TRATAMENTO PARA VERIFICAR DIAS DE VT AOS SABADOS
		cTurn_	:= SZNEW->TURNO
		cEscl_	:= AllTrim(GETADVFVAL("SR6","R6_XCDESCA",XFILIAL("SR6") + AllTrim(cTurn_)))
		nHrsD_	:= AllTrim(GETADVFVAL("SR6","R6_XHRSDIA",XFILIAL("SR6") + AllTrim(cTurn_)))

		If nHrsD_ <= 6 
			nQtAux_ := 3
		EndIf

		nHrsQ_ := SubHoras(nHrsD_,SZNEW->QUANTC)	

		nPos := 0 
		If (nPos := Ascan(aDiaF__,{ |x| x[1]+x[2]+DtoS(x[3]) == cFilMat_ + SZNEW->DTADIA } ) ) = 0
			lSeg_ := .T.
		EndIf
	
	//SOMENTE E CONSIDERADA A FALTA SE NAO EXISTIR TRATAMENTO NO PRE ABONO
	If lSeg_

		nPos := 0 
		If (nPos := Ascan(aAfast__,{ |x| x[1]+x[2] == cFilMat_ } ) ) > 0
			 dDtax := aAfast__[nPos,3]
			 dDtay := aAfast__[nPos,4]

			If Empty(dDtay)
				dDtay := Date()
			EndIf

			 If StoD(SZNEW->DTADIA) >= dDtax .And. StoD(SZNEW->DTADIA) <= dDtay
			 	lPula__	:= .T.
			 EndIf

		EndIf


		If (SZNEW->EVENTO) ==  cPd__
			
			If !lPula__

				If Empty(SZNEW->ABONO)
						nTotVT_++
				ElseIf !Empty(SZNEW->ABONO)
					cMot_ := POSICIONE("SP6",1,xFILIAL("SP6") + SZNEW->ABONO, "P6_XVT")
					If cMot_ <> "S"					
						nTotVT_++						
					EndIf
				EndIf 
			
			EndIf
			
			If Empty(SZNEW->ABONO)
				If cEscl_ <> '1'
					nTotVR_++
				ElseIf cEscl_ == '1' .And. Dow(StoD(SZNEW->DTADIA)) <> 7
					nTotVR_++
				EndIf
			ElseIf !Empty(SZNEW->ABONO)
				cMot_ := POSICIONE("SP6",1,xFILIAL("SP6") + SZNEW->ABONO, "P6_XVR")
				If cMot_ <> "S"
					If cEscl_ <> '1'
						nTotVR_++
					ElseIf cEscl_ == '1' .And. Dow(StoD(SZNEW->DTADIA)) <> 7
						nTotVR_++
					EndIf
				EndIf
			EndIf	

		EndIf	

		//If (SZNEW->EVENTO ==  cPd2__) .And. (SZNEW->QUANTC >= 4)
		If (SZNEW->EVENTO ==  cPd2__) .And. nHrsQ_ <= nQtAux_
			
			If Empty(SZNEW->ABONO)
				If cEscl_ <> '1'
					nTotVR_++
				ElseIf cEscl_ == '1' .And. Dow(StoD(SZNEW->DTADIA)) <> 7
					nTotVR_++
				EndIf
			ElseIf !Empty(SZNEW->ABONO)
				cMot_ := POSICIONE("SP6",1,xFILIAL("SP6") + SZNEW->ABONO, "P6_XVR")
				If cMot_ <> "S"
					If cEscl_ <> '1'
						nTotVR_++
					ElseIf cEscl_ == '1' .And. Dow(StoD(SZNEW->DTADIA)) <> 7
						nTotVR_++
					EndIf
				EndIf
			EndIf	

		EndIf	
	
	EndIf

SZNEW->(dbSkip()) 
	
If cFilMat_ <> (SZNEW->FILIAL + SZNEW->MATRICULA) //.And. (nTotVT_ > 0 .Or. nTotVR_ > 0 )	
	        
	nPsx_ := 0
	If (nPsx_ := Ascan( aFlt_ , {|x| x[1]+x[2] == Substr(cFilMat_,1,2) + Substr(cFilMat_,3,6)  })) > 0
		nTotVT_ += aFlt_[nPsx_,3]
		nTotVR_ += aFlt_[nPsx_,4] 
		aFlt_[nPsx_,5] := "2"
	EndIf
                          			
	fGrvSZA() //GRAVA INFORMACOES ANALITICAS
	fGrvSZC() //GRAVA SALDO
	nTotVT_  := 0 
	nTotVR_  := 0 
EndIf

EndDo 

If Select("SZNEW") > 0
   DbSelectArea("SZNEW")
   DbClosearea()
EndIf 

Return      

*---------------------------------------------------------------------------------*
//RF0 - BUSCA INFORMACOES DOS DIAS DE AFASTAMENTO PARA COMPOR OS DIAS DE FALTAS //
*---------------------------------------------------------------------------------*
Static Function fBusRF0() 

Local cQryS		:= "" 
Local cDias___	:= ""
Local cDscEsc__	:= ""
Local nPs_ 		:= 0  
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

If !lTdFil__
	cQryS += "AND RF0_FILIAL = '" + cFil_____ + "' "
EndIf 

If !lTdMat__ .And. !lTdFil__
	cQryS += "AND RF0_MAT = '" + cMat____ + "' "
EndIf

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
					aADd(aDiaF__,{SZSNEW->RA_FILIAL,SZSNEW->RA_MAT,nxn})                           
				EndIf
			EndIf	
		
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
				aADd(aDiaF__,{SZSNEW->RA_FILIAL,SZSNEW->RA_MAT,dDtaI__})
			EndIf
		EndIf
	EndIf   
	    
	nPs_ := 0
	If (nPs_ := Ascan( aFlt_ , {|x| x[1]+x[2] == SZSNEW->RF0_FILIAL + SZSNEW->RF0_MAT  })) > 0
		aFlt_[nPs_,3] += nQtdVT_
		aFlt_[nPs_,4] += nQtdVr_
	Else
		aADd(aFlt_,{SZSNEW->RF0_FILIAL, SZSNEW->RF0_MAT,nQtdVT_,nQtdVr_,"1" })
	EndIf
			
SZSNEW->(dbSkip()) 	                                                     	
EndDo 

If Select("SZSNEW") > 0
   DbSelectArea("SZSNEW")
   DbClosearea()
EndIf 

Return
*------------------------------------------------*
//SZA - GRAVANDO INFORMACOES DE SALDO DE FALTAS //
*------------------------------------------------*
Static Function fGrvSZA() 

dbSelectArea("SZA")
dbSetOrder(1)
dbGoTop()

If dbSeek(cFil__+cMat__ + DtoS(cPerIni_))
	RecLock('SZA',.F.)
Else                  
	RecLock('SZA',.T.)
EndIf   

SZA->ZA_FILIAL 	:= cFil__
SZA->ZA_MAT		:= cMat__
SZA->ZA_QTDVT   := nTotVT_
SZA->ZA_QTDVR   := nTotVR_
SZA->ZA_UTILDE	:= cPerIni_
SZA->ZA_UTILATE	:= cPerFim_

SZA->(MsUnLock())

Return     


*------------------------------------------------*
//SZC - GRAVANDO INFORMACOES DE SALDO DE FALTAS //
*------------------------------------------------*
Static Function fGrvSZC() 

dbSelectArea("SZC")
dbSetOrder(1)
dbGoTop()

If dbSeek(cFil__+cMat__)
	RecLock('SZC',.F.)
Else                  
	RecLock('SZC',.T.)
EndIf   

SZC->ZC_FILIAL 	:= cFil__
SZC->ZC_MAT		:= cMat__
SZC->ZC_QTDVT   := (SZC->ZC_QTDVT + nTotVT_)
SZC->ZC_QTDVR   := (SZC->ZC_QTDVR + nTotVR_)

SZC->(MsUnLock())

Return      

*-----------------------------------------------------------------------*
//SZC - GRAVANDO INFORMACOES DE FUNCIONARIOS 100% AFASTADOS NO PERIODO //
*-----------------------------------------------------------------------*
Static Function fGrvUlt_()

Local xnx 		:= 0  
Local Vtqtd_	:= 0 
Local VrQtd_	:= 0  
Local c1Fil_    := ""
Local c1Mat_	:= ""
               
aSort(aFlt_ , , , { |x,y| x[5]+x[1]+x[2] < y[5]+y[1]+y[2] } )

dbSelectArea("SZA")
dbSetOrder(1)
dbGoTop()

For xnx := 1 To Len(aFlt_)

	If aFlt_[xnx,5] == "1" //NAO GRAVADO ANTERIORMENTE - REGISTRO PENDENTE  
	
		c1Fil_    	:= aFlt_[xnx,1] 
		c1Mat_		:= aFlt_[xnx,2] 
		Vtqtd_		:= aFlt_[xnx,3] 
		VrQtd_	    := aFlt_[xnx,4] 
	    
		If dbSeek(c1Fil_+c1Mat_ + DtoS(cPerIni_))
			RecLock('SZA',.F.)
		Else                  
			RecLock('SZA',.T.)
		EndIf   
		
		SZA->ZA_FILIAL 	:= c1Fil_
		SZA->ZA_MAT		:= c1Mat_
		SZA->ZA_QTDVT   := Vtqtd_
		SZA->ZA_QTDVR   := VrQtd_
		SZA->ZA_UTILDE	:= cPerIni_
		SZA->ZA_UTILATE	:= cPerFim_
		
		SZA->(MsUnLock())
	
	EndIf

Next
SZA->(DbClosearea())

c1Fil_ := ""
c1Mat_ := ""
Vtqtd_ := 0
VrQtd_ := 0
xnx    := 0      
aSort(aFlt_ , , , { |x,y| x[5]+x[1]+x[2] < y[5]+y[1]+y[2] } )

dbSelectArea("SZC")
dbSetOrder(1)
dbGoTop()

For xnx := 1 To Len(aFlt_)
	
	If aFlt_[xnx,5] == "1"	//NAO GRAVADO ANTERIORMENTE - REGISTRO PENDENTE  
	
		c1Fil_    	:= aFlt_[xnx,1] 
		c1Mat_		:= aFlt_[xnx,2] 
		Vtqtd_		:= aFlt_[xnx,3] 
		VrQtd_	    := aFlt_[xnx,4] 
	
		If dbSeek(c1Fil_+c1Mat_)
			RecLock('SZC',.F.)
		Else                  
			RecLock('SZC',.T.)
		EndIf   
		
		SZC->ZC_FILIAL 	:= c1Fil_
		SZC->ZC_MAT		:= c1Mat_
		SZC->ZC_QTDVT   := (SZC->ZC_QTDVT + Vtqtd_)
		SZC->ZC_QTDVR   := (SZC->ZC_QTDVR + VrQtd_)
		
		SZC->(MsUnLock())       
	
	EndIf

Next
SZC->(DbClosearea())

Return

*----------------------*
//CARREGANDO FERIADOS //                                                                              
*----------------------*                                        
Static Function _fFilFer(lEnd)

Local _dPerIni	:= Substr(DtoS(CtoD(cPerIni_)),1,6) + "01"
Local _dPerFim	:= Substr(DtoS(CtoD(cPerIni_)),1,6) + AllTrim(StrZero(f_UltDia(StoD(_dPerIni)),2))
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
//CARREGANDO INFORMACOES DE HOME OFFICE //
*-----------------------------------------*
Static Function _fFilHO(lEnd)    

Local cQry0 	:= ""    
Local dDta1__	
Local dDta2__	     
Local _dPerIni	:= Substr(DtoS(CtoD(cPerIni_)),1,6) + "01"
Local _dPerFim	:= Substr(DtoS(CtoD(cPerIni_)),1,6) + AllTrim(StrZero(f_UltDia(StoD(_dPerIni)),2))

cQry0 := "SELECT * FROM " + RETSQLNAME("SZB") + " SZB "
cQry0 += "WHERE 1 = 1 "
cQry0 += "AND SZB.ZB_DATAINI <> '' "
cQry0 += "AND ((SZB.ZB_DATAINI >= '" + _dPerIni + "' AND SZB.ZB_DATAINI <= '" + _dPerFim + "') "
cQry0 += "OR (SZB.ZB_DATAFIM >= '" + _dPerIni + "' AND SZB.ZB_DATAFIM <= '" + _dPerFim + "') "   
cQry0 += "OR (SZB.ZB_DATAINI <= '" + _dPerIni +"' AND SZB.ZB_DATAFIM >= '" +_dPerFim + "') "
cQry0 += "OR (SZB.ZB_DATAFIM = '')) "
cQry0 += "AND SZB.D_E_L_E_T_ <> '*' "
cQry0 := CHANGEQUERY(cQry0)                  
		                                   
	If Select("VRB_0") > 0
		dbSelectArea("VRB_0")
	    dbCloseArea()
	EndIf
		
	TCQUERY cQry0 NEW ALIAS "VRB_0" 
   
	//AJUSTANDO O TIPO DAS VARIAVEIS		 
	_dPerIni	:= Stod(_dPerIni)
	_dPerFim	:= Stod(_dPerFim) 
		 		                                                                   
	DBSelectArea("VRB_0") 
	dbGoTop()          
	While !VRB_0->(EOF()) 
	
		dDta1__ 	:= STOD(VRB_0->ZB_DATAINI)
		dDta2__ 	:= STOD(VRB_0->ZB_DATAFIM)
		
		If dDta1__ < _dPerIni
			dDta1__ := _dPerIni
		EndIf
		
		If dDta2__ > _dPerFim
			dDta2__ := _dPerFim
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
