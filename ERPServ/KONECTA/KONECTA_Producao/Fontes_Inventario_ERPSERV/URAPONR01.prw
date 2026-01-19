#include "rwmake.ch" 
#Include "topconn.ch"  
#DEFINE CRLF CHR(13)+CHR(10)

*------------------------------------------------*
//FUNCAO - RELATORIO DE HE APROVADAS DIARIAMENTE//
*------------------------------------------------*
User Function URAPONR01(aParam)

setprvt("cInd,cArqInd,lEnd")     

If aParam == Nil
	_lJob := .F.
Else
	_lJob := aParam[1]
	_cEmp := aParam[2]
	_cFil := aParam[3]

EndIf                 

If !_lJob   

	lEnd := .f.
	
	//Montagem da tela
	@ 0,0 TO 130,200 DIALOG oDlg TITLE "Horas Extras Autorizadas" 
	@ 10,10 SAY OemtoAnsi('Este programa ira enviar E-Mail')
	@ 18,10 SAY OemtoAnsi('para todas as filiais.')
	@ 45,10 BMPBUTTON TYPE 01 ACTION ContProc()
	@ 45,45 BMPBUTTON TYPE 02 ACTION Close(oDlg)
	
	ACTIVATE DIALOG oDlg CENTER    
	
Else 

   GeraArq(_lJob, _cEmp, _cFil)

EndIF

Return

Static Function ContProc()
	Processa({|lEnd| GeraArq()}, 'Enviando E-Mail...')
	Close(oDlg)
Return           

*------------------------------------*
//INICIANDO A GERACAO DO ARQUIVO    //
*------------------------------------*
Static Function GeraArq()

Local aArea := GetArea()

* Caracter
Private cArqAtu		:= ""
Private cPer_		:= ""
Private cPerIni_	:= ""
Private cPerFim_	:= ""
Private cAnoMes_	:= ""  
Private cMailReceb  := "" 

* Array
Private aHEAut  	:= {}
Private aHEAut1  	:= {}    
Private aHeNAut		:= {}    
Private aHeNAut2	:= {}   
Private aSind__		:= {}

* Numericos
Private nHrs__		:= 0 
Private nDsr__		:= 0   
Private cFil___     := 0
Private cSind___	:= 0 

aADd(aSind__,{"1"})   
aADd(aSind__,{"2"})

aSort(aSind__,,,{ |x,y| x[1] < Y[1] })

ConOut("VKSWFP01->Iniciando geracao de WorkFlow - Horas Extras!")

For cFil___ := 1  To 5  //AKI QUE CONTROLA AS FILIAIS     

	cMailReceb  := ""    
	cPerIni_ 	:= ""    
	cPerFim_ 	:= ""
	aHEAut  	:= {}    
	aHEAut1  	:= {} 
	aHeNAut		:= {}    
	aHeNAut2	:= {}
	cSind__		:= 0 
	nHrs__		:= 0 
	nDsr__		:= 0 

	If _lJob  
		RpcSetEnv(_cEmp, _cFil,, 'GPE' )
	EndIf       
	
	*-----------------------------*
	//CHAMANDO FUNCAO -> fBuscDSR_() //
	*-----------------------------*
	cAnoMes_ := GetMv("MV_FOLMES") 
	fBuscDSR_()  	         
	
	For cSind__ := 1 To Len(aSind__)  
	
		cMailReceb  := ""    
		cPerIni_ 	:= ""    
		cPerFim_ 	:= ""
		aHEAut  	:= {}    
		aHEAut1  	:= {} 
		aHeNAut		:= {}    
		aHeNAut2	:= {} 

		//cArqAtu := "\SYSTEM\WF_PON\STATUS_HE_FILIAL_" + StrZero(cFil___,2) + ".XML" 
		cArqAtu := "\system\wf_pon\status_he_filial_" + StrZero(cFil___,2) + "_" + dtos(date()) + "_" + AllTrim(Str(cSind__)) + ".xml"
		
		//CHAMANDO FUNCAO PARA CARREGAR PERIODO - WORKFLOW 
		fCarPer__()
		
	    If EmptY(cPerIni_) .Or. EmptY(cPerFim_)  
	    	If !_lJob
	    		MsgAlert("Falta definicao de periodo de apontamento !")
	    	Else
	    		ConOut("URAPONR01->Falta definicao de periodo de apontamento !")
	    	EndIf
	    	
	    	Return
	    EndIf  
	    
	    *---------------------------------*
		//CHAMANDO FUNCAO -> fCarEmail() //
		*---------------------------------*
		fCarEmail()  
		
		If  Empty(cMailReceb)
			If _lJob          
				ConOut("Destinatarios nao preenchidos para a Filial - " + StrZero(cFil___,2) + ". Processo interrompido !")
			Else
				MsgStop("Destinatarios nao preenchidos para a Filial - " + StrZero(cFil___,2) + ". Processo interrompido !")
			EndIf                                                                                                            
				
			Return
			
		EndIf
			 
		*---------------------------------*
		//CHAMANDO FUNCAO -> fHENAUT__() //
		//     ANALITICA - PENDENTE		 //
		*---------------------------------*	            
		//fHENAUT__()
		
		*---------------------------------*
		//CHAMANDO FUNCAO -> fAnaHEAut() //
		//     ANALITICA - AUTORIZADA    //
		*---------------------------------*
		fHEAut() 
		
		*-------------------------------*
		//CHAMANDO FUNCAO -> fGrvArq() //
		*-------------------------------*
		fGrvArq() 
		
		*---------------------------------*
		//CHAMANDO FUNCAO -> fEnvEmail() //
		*---------------------------------*
		If Len(aHEAut) > 0 
			fEnvEmail()
		Else
			If !_lJob 
				MsgAlert(StrZero(cFil___,2)+": Nao existe dados a gerar!")
			Else
				ConOut("URAPONR01->"+StrZero(cFil___,2)+ ": Nao existe dados a gerar!")
			EndIf
		EndIf	
	
	Next

Next             
RestArea(aArea)
Return

*----------------------------*
//CARREGANDO HE AUTORIZADAS //
*----------------------------*
Static Function fHEAut()

Local xArea 		:= GetArea()
Local n50He 		:= 0 
Local n75He			:= 0 
Local n100He		:= 0 
Local nTot50He 		:= 0
Local nTot75He 		:= 0 
Local nTot100He		:= 0 
Local cChave		:= ""  
Local n50HeCC 		:= 0 
Local n75HeCC		:= 0 
Local n100HeCC		:= 0 
Local nTot50HeCC 	:= 0
Local nTot75HeCC 	:= 0 
Local nTot100HeCC	:= 0 
Local cChaveCC		:= ""    
Local nPs := nPs1 := 0     

ConOut("URAPONR01->WorkFlow - Filtrando Horas Extras!")  

cQry := "SELECT * FROM " + RETSQLNAME("SRA") + " SRA, " + RETSQLNAME("CTT") + " CTT, " + RETSQLNAME("SP9") + " SP9, " + RETSQLNAME("SPC") + " SPC, " + RETSQLNAME("SRJ") + " SRJ "
cQry += "WHERE SRA.RA_FILIAL = SPC.PC_FILIAL "
cQry += " AND SRA.RA_MAT = SPC.PC_MAT "          
cQry += " AND SPC.PC_PD = SP9.P9_CODIGO "
cQry += " AND SRA.RA_CODFUNC = SRJ.RJ_FUNCAO "   
cQry += " AND SRA.RA_CC = CTT.CTT_CUSTO "     
If cSind__ == 1
	cQry += " AND SRA.RA_SINDICA IN ('10','11','  ')"	//ADMINISTRATIVO
Else
	cQry += " AND SRA.RA_SINDICA IN ('20','21','22')"	//CALLCENTER
EndIf
//cQry += " AND SRA.RA_SITFOLH <> 'D' "
//cQry += " AND (SRA.RA_FILIAL = '01' AND (SRA.RA_MAT = '002089' or SRA.RA_MAT = '003029'))"
cQry += " AND SRA.RA_FILIAL = '" + StrZero(cFil___,2) + "' "
cQry += " AND SPC.PC_PD IN ('121','124','125','128','130','131','132','133','134','135','136','137','138','139','140','141','142','143') "
cQry += " AND SPC.PC_DATA >= '" + cPerIni_ + "' AND SPC.PC_DATA <= '" + cPerFim_ +"' "  
cQry += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3','5') "
cQry += " AND SRA.D_E_L_E_T_<> '*' "
cQry += " AND CTT.D_E_L_E_T_<> '*' "
cQry += " AND SP9.D_E_L_E_T_<> '*' "
cQry += " AND SPC.D_E_L_E_T_<> '*' "
cQry += " ORDER BY SPC.PC_FILIAL,SPC.PC_CC, SPC.PC_MAT, SPC.PC_DATA "
cQry := CHANGEQUERY(cQry)

If Select("SZNEW") >0
	dbSelectArea("SZNEW")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "SZNEW"  
                                                                   
DBSelectArea("SZNEW") 
dbGoTop()             
While !SZNEW->(EOF())


		*------------------------------------*
		//CARREGANDO INFORMACOES ANALITICAS //
		*------------------------------------*
		If cChave <> SZNEW->RA_FILIAL + SZNEW->RA_MAT
			n50He 		:= 0 
			n75He		:= 0 
			n100He		:= 0 
			nTot50He 	:= 0
			nTot75He 	:= 0 
			nTot100He	:= 0  
		EndIf   

		If ( nPs := Ascan(aHEAut, { |x| (SZNEW->RA_FILIAL + SZNEW->RA_MAT) == x[1] })) > 0

			If SZNEW->P9_XPERC = 50 .And.  SZNEW->P9_TIPOCOD = '1'
				n50He 			:= SubHoras(SZNEW->PC_QUANTC,SZNEW->PC_QTABONO)
				aHEAut[NpS,6] 	:= SomaHoras(aHEAut[NpS,6],n50He)

			ElseIf SZNEW->P9_XPERC = 75   .And.  SZNEW->P9_TIPOCOD = '1'
				n75He 			:= SubHoras(SZNEW->PC_QUANTC,SZNEW->PC_QTABONO)
				aHEAut[NpS,7] 	:= SomaHoras(aHEAut[NpS,7],n75He)
		
			ElseIf SZNEW->P9_XPERC = 100    .And.  SZNEW->P9_TIPOCOD = '1'
				n100He 			:= SubHoras(SZNEW->PC_QUANTC,SZNEW->PC_QTABONO)
		 		aHEAut[NpS,8] 	:= SomaHoras(aHEAut[NpS,8],n100He)         
		 		
			EndIf            
			
		Else  										
		
			If SZNEW->P9_XPERC = 50 .And.  SZNEW->P9_TIPOCOD = '1'
				n50He 		:= SubHoras(SZNEW->PC_QUANTC,SZNEW->PC_QTABONO)
				nTot50He 	:= SomaHoras(nTot50He,n50He)				 
				aADd(aHEAut,{	SZNEW->RA_FILIAL + SZNEW->RA_MAT,;
								SZNEW->RA_FILIAL,;
								SZNEW->RA_MAT,;
								SZNEW->RA_CC,;
								SZNEW->CTT_DESC01,;
								nTot50He,;
								0,;
								0,;
								SZNEW->RA_NOME,;
								Round((SZNEW->RA_SALARIO/SZNEW->RA_HRSMES),2),;
								SZNEW->P9_XPERC,;
								SZNEW->RJ_CPLFUN,;
								SZNEW->RA_XHRSDIA})    
			
			ElseIf SZNEW->P9_XPERC = 75  .And.  SZNEW->P9_TIPOCOD = '1'
				n75He 		:= SubHoras(SZNEW->PC_QUANTC,SZNEW->PC_QTABONO)
				nTot75He 	:= SomaHoras(nTot75He,n75He)
				aADd(aHEAut,{	SZNEW->RA_FILIAL + SZNEW->RA_MAT,;
								SZNEW->RA_FILIAL,;
								SZNEW->RA_MAT,;
								SZNEW->RA_CC,;
								SZNEW->CTT_DESC01,;
								0,;
								nTot75He,;
								0,;
								SZNEW->RA_NOME,;
								Round((SZNEW->RA_SALARIO/SZNEW->RA_HRSMES),2),;
								SZNEW->P9_XPERC,;
								SZNEW->RJ_CPLFUN,;
								SZNEW->RA_XHRSDIA}) 
			
			ElseIf SZNEW->P9_XPERC = 100 .And.  SZNEW->P9_TIPOCOD = '1'
				n100He 		:= SubHoras(SZNEW->PC_QUANTC,SZNEW->PC_QTABONO)
				nTot100He 	:= SomaHoras(nTot100He,n100He)                                                                                                                    
				aADd(aHEAut,{	SZNEW->RA_FILIAL + SZNEW->RA_MAT,;
								SZNEW->RA_FILIAL,;
								SZNEW->RA_MAT,;
								SZNEW->RA_CC,;
								SZNEW->CTT_DESC01,;
								0,;
								0,;
								nTot100He,;
								SZNEW->RA_NOME,;
								Round((SZNEW->RA_SALARIO/SZNEW->RA_HRSMES),2),;
								SZNEW->P9_XPERC,;
								SZNEW->RJ_CPLFUN,;
								SZNEW->RA_XHRSDIA})   			
			EndIf 	

		
	    EndIf       	    
	    
SZNEW->(dbSkip()) 
EndDo

If Select("SZNEW") > 0 
	dbSelectArea("SZNEW")
    dbCloseArea()
EndIf

If Len(aHEAut) > 0 
	//CHAMANDO FUNCAO RESPONSAVEL POR TOTALIZAR SINTETICAMENTE
	fTotSint_()
EndIf

RestArea(xArea)
Return 


*-------------------------------------*
//FUNCAO - TOTALIZANDO SINTETICAMENTE//
*-------------------------------------*
Static Function fTotSint_() 

Local nxn 		:= 0 
Local cFil__	:= ""
Local cCC__		:= ""
Local cDesc__	:= ""
Local cChv		:= ""
Local nQtd50__	:= 0
Local nQtd75__	:= 0
Local nQtd100__	:= 0
Local nVal50_  	:= 0
Local nVal75_  	:= 0
Local nVal100_ 	:= 0
Local nValDsr__	:= 0 
Local nTotCC__	:= 0 
Local nQtd75__CC:= 0
Local nQtd50__CC:= 0 
Local nQtd100__CC:= 0 

/* 
INFORMACOES ANALITICAS - aHEAut
   
[01] - FILIAL + MATRICULA
[02] - FILIAL
[03] - MATRICULA
[04] - CENTRO DE CUSTO
[05] - DESC CC
[06] - QTD 50%
[07] - QTD 75%
[08] - QTD 100%
[09] - NOME
[10] - VLR SAL HORA
[11] - PERC EVENTO
[12] - FUNCAO
*/	

/* 
INFORMACOES SINTETICAS - aHEAut1
   
[01] - FILIAL + CENTRO DE CUSTO
[02] - FILIAL
[03] - CENTRO DE CUSTO
[04] - DESC CC
[05] - QTD 50%
[06] - VLR 50%
[07] - QTD 75%
[08] - VLR 75%
[09] - QTD 100%
[10] - VLR 100%
[11] - VLR DSR
[12] - VLR TOTAL
*/	

aSort(aHEAut,,,{ |x,y| x[2]+X[4] < Y[2]+Y[4] })

For nxn := 1 To Len(aHEAut)

	If cChv <> (aHEAut[nxn,2] + aHEAut[nxn,4]) .And. nxn > 1
		
 		nValDsr__ 	:= Round((((nVal50_+nVal75_+nVal100_)/nHrs__)*nDsr__),2)
		nTotCC__	:= Round((nVal50_+nVal75_+nVal100_+nValDsr__),2)
		
		aADd(aHEAut1,{cChv,cFil__,cCC__,cDesc__,nQtd50__CC,nVal50_,nQtd75__CC,nVal75_,nQtd100__CC,nVal100_,nValDsr__,nTotCC__})
		
		cFil__		:= ""
		cCC__		:= ""
		cDesc__		:= ""
		nQtd50__	:= 0
		nQtd50__CC  := 0 
		nQtd75__	:= 0
		nQtd75__CC	:= 0 
		nQtd100__	:= 0
		nQtd100__CC	:= 0 
		nVal50_  	:= 0
		nVal75_  	:= 0
		nVal100_ 	:= 0
		nValDsr__	:= 0 
		nTotCC__	:= 0 
		cChv 		:= (aHEAut[nxn,2] + aHEAut[nxn,4])
	EndIf
	
 	cFil__		:= aHEAut[nxn,2]
	cCC__		:= aHEAut[nxn,4]
	cDesc__		:= aHEAut[nxn,5] 
	
	/*HE 50%*/
	nQtd50__	:= aHEAut[nxn,6]   
	nQtd50__	:= fConvHr(nQtd50__,'D') 
	nQtd50__CC 	:= (nQtd50__CC+nQtd50__)
	nVal50_  	+= Round(((nQtd50__ * 1.5) * aHEAut[nxn,10]),2)      
   
	/*HE 75%*/
	nQtd75__	:= aHEAut[nxn,7] 
	nQtd75__	:= fConvHr(nQtd75__,'D') 
	nQtd75__CC 	:= (nQtd75__CC+nQtd75__)
	nVal75_  	+= Round(((nQtd75__ * 1.75) * aHEAut[nxn,10]),2)
			      
	/*HE 100%*/
	nQtd100__	:= aHEAut[nxn,8]
	nQtd100__	:= fConvHr(nQtd100__,'D')
	nQtd100__CC := (nQtd100__CC+nQtd100__)
	nVal100_ 	+= Round(((nQtd100__ * 2) * aHEAut[nxn,10]),2)
	
	
	cChv := (aHEAut[nxn,2] + aHEAut[nxn,4]) 
	
	If Len(aHEAut) == nxn   
		nValDsr__ 	:= Round((((nVal50_+nVal75_+nVal100_)/nHrs__)*nDsr__),2)
		nTotCC__	:= Round((nVal50_+nVal75_+nVal100_+nValDsr__),2)
		aADd(aHEAut1,{cChv,cFil__,cCC__,cDesc__,nQtd50__CC,nVal50_,nQtd75__CC,nVal75_,nQtd100__CC,nVal100_,nValDsr__,nTotCC__})
	EndIf
Next

Return


*------------------------------------------------*
//FUNCAO RESPONSAVEL POR GRAVAR O ARQUIVO TEXTO //
*------------------------------------------------*
Static Function fGrvArq()

* Numerico 
Local nx 		:= 0  
Local nTotHe_	:= 0  
Local nQtd50	:= 0 
Local nQtd75	:= 0 
Local nQtd100	:= 0  
Local nVlr50	:= 0 
Local nVlr75	:= 0 
Local nVlr100	:= 0    
Local nVlDsr_	:= 0  
Local nQtd50P	:= 0 
Local nQtd75P	:= 0 
Local nQtd100P	:= 0  
Local nVlr50P	:= 0 
Local nVlr75P	:= 0 
Local nVlr100P	:= 0   

* Caracter
Local cTxT		:= ""
Local cCabec	:= ""       
Local cChv__	:= ""   
Local cFil__	:= ""
Local cMat__	:= ""
Local cNome__	:= ""
Local cSal__	:= ""
Local cFuncao__	:= ""
Local cCodCc__	:= ""
Local cDescCC__	:= ""
Local cHE50__	:= ""
Local cVlr50__  := "" 
Local cVlr50P_  := ""
Local cHE75__	:= ""
Local cVlr75__  := ""
Local cVlr75P_  := ""
Local cHE100__	:= ""
Local cVlr100__ := ""
Local cVlr100P_ := ""
Local cDSR__	:= ""
Local cToT__	:= ""
Local cSep__	:= Space(01)
Local cHE50P__	:= ""
Local cHE75P__	:= ""
Local cHE100P__	:= ""
                                        
LOCAL oExcel 	:= FWMSEXCEL():NEW()

/*
CRIANDO O CABECALHO E AS ABAS DA PLANILHA EXCEL
*/
// 1- ABA -> WorkFlow
oExcel:ADDWORKSHEET	("WorkFlow") 
oExcel:ADDTABLE 	("WorkFlow", "Analítico")
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Filial'			   			,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Matricula'					,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Nome'		  					,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Hora Dia'						,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Salario Hora'					,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Funcao'	 			  		,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Cod_CC' 				 		,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Desc_CC'	 			 		,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'HE 50%'	  					,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Valor HE 50%'					,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'HE 75%'		  	   			,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Valor HE 75%'					,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'HE 100%'	   			   		,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Valor HE 100%'				,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Valor DSR'   					,1 ,1)
oExcel:ADDCOLUMN	("WorkFlow", "Analítico",'Valor TOTAL'					,1 ,1)

For nx := 1 To Len(aHEAut)   
	
	//Reiniciando Variaveis - NUMERICO
	nTotHe_ 	:= 0  
	nQtd50		:= 0 
	nQtd75		:= 0 
	nQtd100		:= 0  
	nVlr50		:= 0 
	nVlr75		:= 0 
	nVlr100		:= 0     
	nVlDsr_		:= 0 	  
	nVlr50P		:= 0 
	nVlr75P		:= 0 
	nVlr100P	:= 0   
	nQtd50P		:= 0 
	nQtd75P		:= 0 
	nQtd100P	:= 0      
	nTotHeP	 	:= 0
	nVlDsrP     := 0
	cChv__		:= aHEAut[nx,1]
	//Reiniciando Variaveis - CARACTER
	cFil__		:= ""
	cMat__		:= ""
	cNome__		:= ""
	cSal__		:= ""
	cFuncao__	:= ""
	cCodCc__	:= ""
	cDescCC__	:= ""
	cHE50__		:= ""
	cVlr50__  	:= ""
	cHE75__		:= ""
	cVlr75__  	:= ""
	cHE100__	:= ""
	cVlr100__ 	:= ""
	cDSR__		:= ""
	cToT__		:= ""
	cSep__		:= Space(01)
	cHE50P__	:= ""
	cHE75P__	:= ""
	cHE100P__	:= ""     
	cVlr50P_	:= ""
	cVlr75P_    := ""
	cVlr100P_	:= ""    
	cDSRP__		:= "" 
	cToTP__     := ""                                           
	cHorDias__  := 0

	cFil__ 		:= aHEAut[nx,2] 
	cMat__ 		:= aHEAut[nx,3] 
	cNome__		:= aHEAut[nx,9] 
	cSal__		:= AllTrim(StrTran(StrTran(StrTran(Transform(aHEAut[nx,10], "@R 9,999,999.99"),",",":"),".",","),":",".")) 
	cFuncao__	:= aHEAut[nx,12] 
	cCodCc__	:= aHEAut[nx,4] 
	cDescCC__	:= aHEAut[nx,5]
	cHorDias__  := StrTran(TransForm(aHEAut[nx,13],"@R 999.99"),".",":") 
	
	/*HE 50%*/
	cHE50__ 	:= StrTran(TransForm(aHEAut[nx,6],"@R 999.99"),".",":")   																
	nQtd50 		:= fConvHr(aHEAut[nx,6],'D') 
	nVlr50 		:= Round((nQtd50*(aHEAut[nx,10]*1.5)),2)																							
	cVlr50__ 	:= AllTrim(StrTran(StrTran(StrTran(Transform(nVlr50, "@R 9,999,999.99"),",",":"),".",","),":",".")) 		

	/*HE 75%*/
	cHE75__	:= StrTran(TransForm(aHEAut[nx,7],"@R 999.99"),".",":")        															
	nQtd75 	:= fConvHr(aHEAut[nx,7],'D')          
	nVlr75 	:= Round((nQtd75*(aHEAut[nx,10]*1.75)),2)
	cVlr75__:= AllTrim(StrTran(StrTran(StrTran(Transform(nVlr75, "@R 9,999,999.99"),",",":"),".",","),":","."))  
	
	/*HE 100%*/		
	cHE100__	:= StrTran(TransForm(aHEAut[nx,8],"@R 999.99"),".",":")       																
	nQtd100 	:= 	fConvHr(aHEAut[nx,8],'D')  
	nVlr100 	:= Round((nQtd100*(aHEAut[nx,10]*2)),2) 
	cVlr100__	:= AllTrim(StrTran(StrTran(StrTran(Transform(nVlr100, "@R 9,999,999.99"),",",":"),".",","),":","."))  		
	
	/*TOTAIS COM DSR*/	
	nTotHe_ 	:= Round((nVlr50+nVlr75+nVlr100),2)  	
	nVlDsr_ 	:=  Round(((nTotHe_/nHrs__)*nDsr__),2) 										
 	cDSR__ 		:= AllTrim(StrTran(StrTran(StrTran(Transform(Round(nVlDsr_,2), "@R 9,999,999.99"),",",":"),".",","),":",".")) 
	cToT__		:= AllTrim(StrTran(StrTran(StrTran(Transform(Round(nTotHe_+nVlDsr_,2), "@R 9,999,999.99"),",",":"),".",","),":",".")) 
	cSep__		:= Space(02) 
	
	If ( nPs := Ascan(aHeNAut, { |x| cChv__ == x[1] })) > 0 
	    
		aHeNAut[nPs,13] := "1" //Flag para controlar que ja foi gerado 
	
		/*HE 50%*/
		cHE50P__	:= StrTran(TransForm(aHeNAut[nPs,6],"@R 999.99"),".",":") 	  																
		nQtd50P		:= fConvHr(aHeNAut[nPs,6],'D') 
		nVlr50P		:= Round((nQtd50P*(aHeNAut[nPs,10]*1.5)),2)																							
		cVlr50P_	:= AllTrim(StrTran(StrTran(StrTran(Transform(nVlr50P, "@R 9,999,999.99"),",",":"),".",","),":",".")) 		
	
		/*HE 75%*/
		cHE75P__	:= StrTran(TransForm(aHeNAut[nPs,7],"@R 999.99"),".",":")       															
		nQtd75P 	:= fConvHr(aHeNAut[nPs,7],'D')          
		nVlr75P 	:= Round((nQtd75P*(aHeNAut[nPs,10]*1.75)),2)
		cVlr75P_	:= AllTrim(StrTran(StrTran(StrTran(Transform(nVlr75P, "@R 9,999,999.99"),",",":"),".",","),":","."))   
		
		/*HE 100%*/		
		cHE100P__	:= StrTran(TransForm(aHeNAut[nPs,8],"@R 999.99"),".",":")        																
		nQtd100P 	:= 	fConvHr(aHeNAut[nPs,8],'D')  
		nVlr100P	:= Round((nQtd100P*(aHeNAut[nPs,10]*2)),2) 
		cVlr100P_	:= AllTrim(StrTran(StrTran(StrTran(Transform(nVlr100P, "@R 9,999,999.99"),",",":"),".",","),":","."))      
		
		
		/*TOTAIS COM DSR - PENDENTES */
		nTotHeP 	:= Round((nVlr50P+nVlr75P+nVlr100P),2)  	
		nVlDsrP 	:=  Round(((nTotHeP/nHrs__)*nDsr__),2) 										
	 	cDSRP__		:= AllTrim(StrTran(StrTran(StrTran(Transform(Round(nVlDsrP,2), "@R 9,999,999.99"),",",":"),".",","),":",".")) 
		cToTP__		:= AllTrim(StrTran(StrTran(StrTran(Transform(Round(nTotHeP+nVlDsrP,2), "@R 9,999,999.99"),",",":"),".",","),":",".")) 
	
	Else    
	
		cHE50P__	:= StrTran(TransForm(0,"@R 999.99"),".",":")   
		cVlr50P_	:= "0,0" 
		
		cHE75P__:= StrTran(TransForm(0,"@R 999.99"),".",":")  
		cVlr75P_:= "0,0"
		
		cHE100P__	:= StrTran(TransForm(0,"@R 999.99"),".",":")  
		cVlr100P_	:= "0,0"
		
		cDSRP__ := "0,0" 
		cToTP__ := "0,0" 
		
	EndIf
 	
 	/*
 		ADDROW - NESTE MOMENTO E GRAVADO A LINHA DENTRO DO ARQUIVO XML
 	*/
 	
	oExcel:ADDROW("WorkFlow", "Analítico",{ cFil__,;
											cMat__,;
											cNome__,; 
											cHorDias__,;
											cSal__,;
											cFuncao__,;
											cCodCc__,;
											cDescCC__,;
											cHE50__,;
											cVlr50__,;
											cHE75__,;
											cVlr75__,;
											cHE100__,;
											cVlr100__,;
											cDSR__,;
											cToT__})   

Next  

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cArqAtu )

Return

*-------------------------------------------*
//FUNCAO RESPONSAVEL POR ENCAMINHAR O EMAIL//
*-------------------------------------------*
Static Function fEnvEmail()

Local cMensagem 	:= ""   
Local cMsgHtml		:= ""
Local cModelo1 	  	:= "\system\MsgHEAut.TXT"  
Local aFiles_		:= {}     
Local cSaudacao		:= ""      
Local nHora		    := Val(Substr(Time(),1,2))
Private cHtml_ 		:= ""
Private cMailServer := GetMv("MV_RELSERV") // Smtp do Cliente
Private cMailConta  := GetMv("MV_RELACNT") // Endereco de Email - DE 
Private cMailSenha  := GetMv("MV_RELPSW")  // Senha do Email
Private cSubJect    := "" 

If cSind__ == 1
	cSubJect := "(ADMINISTRATIVO) FILIAL - " + StrZero(cFil___,2)+ ": Protheus - Relatorio de Horas Extras Autorizadas" // Assunto do Email  
Else
	cSubJect := "(CALLCENTER) FILIAL - " + StrZero(cFil___,2)+ ": Protheus - Relatorio de Horas Extras Autorizadas" // Assunto do Email  
EndIf

If nHora >= 6 .And. nHora <= 12
	cSaudacao := "Bom Dia !" + CRLF + CRLF
ElseIf nHora > 12 .And. nHora <= 18        
	cSaudacao := "Boa Tarde !" + CRLF+ CRLF
Else        
	cSaudacao := "Boa Noite !"+ CRLF+ CRLF
EndIf


//Lendo o texto do Email
//cMensagem := LerModelo(cModelo1)    

cMensagem := "Prezados, " + CRLF + CRLF
cMensagem += "Segue resultado das autorizações de Horas Extras compreendidas no período aberto (" + DtoC(StoD(cPerIni_)) + " - " + DtoC(StoD(cPerFim_)) + ")" + CRLF + CRLF
cMensagem += "Anexo analítico das aprovações realizadas. " + CRLF + CRLF + CRLF
cMensagem += "Qualquer dúvida à disposição. "  + CRLF + CRLF

//Carregando mensagem para o corpo do email
fCpEmail()

//Anexando a planilha para envio no emailVKSPONR10
aAdd(aFiles_,cArqAtu)

//PARA TESTAR
//cMailReceb := "william.miyamoto@uranet.com.br"

//Enviando email
IF GPEMAIL(cSubject,cSaudacao+cMensagem+cHtml_,cMailReceb,aFiles_) 
	If !_lJob 
		MsgAlert(StrZero(cFil___,2)+ ": Email enviado com sucesso !")
	Else
	    ConOut("URAPONR01->" + StrZero(cFil___,2)+ ": Email enviado com sucesso !")
	EndIf      
Else
	If !_lJob 
		MsgStop(StrZero(cFil___,2)+ ": Problema: Email nao enviado !")
	Else
	    ConOut("URAPONR01->" + StrZero(cFil___,2)+ ": Problema: Email nao enviado !")
	EndIf
EndIf

fErase(cArqAtu)
Return

Static Function LerModelo(cModelo)

Local cMensagem := "" 

If !_lJob 
	If !File(cModelo)
    		Help(" ",1,"A210NOPEN")
 		Return
	Endif
Else
	If !File(cModelo)
    		ConOut("URAPONR01->Arquivo nao localizado !")
 		Return
	Endif
EndIf

FT_FUSE(cModelo) // Abre o arquivo Texto
ProcRegua(FT_FLASTREC()) 
FT_FGOTOP() 	// Posiciona no inicio do arquivo texto

While !FT_FEOF()
	cMensagem += FT_FREADLN() + CRLF	
	FT_FSKIP()  // Pula de linha
EndDo
FT_FUSE()    	// Fecha o arquivo texto

Return(cMensagem)

Static Function fCpEmail()

Local xx 		:= 0   
Local yyy		:= 0
Local nTot_		:= 0 
Local nTot50	:= 0 
Local nTot75	:= 0 
Local nTot100	:= 0        
Local nTotDsr	:= 0 
Local nTot50P	:= 0 
Local nTot75P	:= 0 
Local nTot100P	:= 0        
Local nTotDsrP	:= 0
Local nTot_P	:= 0 
Local nHrs50	:= 0 
Local nHrs75	:= 0 
Local nHrs100	:= 0 
Local nHrs50P	:= 0 
Local nHrs75P	:= 0 
Local nHrs100P	:= 0 
Local nPs0		:= 0  
Local cChv___	:= ""

cHtml_ += HtmlProcId()
cHtml_ += '<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">'
cHtml_ += '<html>'
cHtml_ += '<head>'
cHtml_ += '<meta http-equiv="content-type"'
cHtml_ += 'content="text/html; charset=ISO-8859-1">'
cHtml_ += '<title>Eventos</title>'
cHtml_ += '</head>'
cHtml_ += '<body>'
cHtml_ += '<div style="text-align: left;">'
cHtml_ += '<table'
cHtml_ += ' style="text-align: left; height: 32px; width: 826px;" border="1"'
cHtml_ += '  cellpadding="2" cellspacing="2">'
cHtml_ += '   <tbody>'
cHtml_ += '     <tr>'
cHtml_ += '   <td style="width: 117px;">Centro'
cHtml_ += ' de Custo</td>'
cHtml_ += '   <td style="width: 88px;">HE 50%</td>'
cHtml_ += '   <td style="width: 88px;">Valor 50%</td>'
cHtml_ += '   <td style="width: 229px;">HE 75%</td>'
cHtml_ += '   <td style="width: 88px;">Valor 75%</td>'
cHtml_ += '   <td style="width: 229px;">HE 100%</td>'    
cHtml_ += '   <td style="width: 229px;">Valor 100%</td>'
cHtml_ += '   <td style="width: 229px;">Valor DSR</td>'
cHtml_ += '   <td style="width: 229px;">Valor Total</td>'
cHtml_ += '   <td style="width: 229px;"></td>'

/*
cHtml_ += '   <td style="width: 229px;">HE 50% - Pendente</td>'
cHtml_ += '   <td style="width: 229px;">Valor 50% - Pendente</td>'

If StrZero(cFil___,2) <> "05"
	cHtml_ += '   <td style="width: 229px;">HE 75% - Pendente</td>'
	cHtml_ += '   <td style="width: 229px;">Valor 75% - Pendente</td>'
EndIf

cHtml_ += '   <td style="width: 229px;">HE 100% - Pendente</td>'
cHtml_ += '   <td style="width: 229px;">Valor 100% - Pendente</td>'
cHtml_ += '   <td style="width: 229px;">Valor DSR - Pendente</td>'
cHtml_ += '   <td style="width: 229px;">Valor Total - Pendente</td>'
*/
cHtml_ += '     </tr>'

*-----------------------------------------------------------------------*
//ARRAY CONTENDO AS QUANTIDADE E VALORES DE HORAS EXTRAS - AUTORIZADAS //
*-----------------------------------------------------------------------*
For xx := 1 To Len(aHEAut1)     

		cChv___ := aHEAut1[xx,1]

   		cHtml_ += '    <tr>'
		cHtml_ += '      <td' 
		cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
		cHtml_ += ' size="-1"><small><small>'+aHEAut1[xx,3]+' - ' + aHEAut1[xx,4] + ' </small></small></font></small></small></td>'
		
		*--------------------*
		//  HORAS APROVADAS    //
		//QUANTIDADE DE H5 50% //
		//VALOR DE H5 50%      //
		*--------------------*
		cHtml_ += '      <td'
		cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
		cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHEAut1[xx,05], "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'
		cHtml_ += '      <td'
		cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
		cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHEAut1[xx,06], "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'
	   	 
    	*--------------------*
		//  HORAS APROVADAS    //
		//QUANTIDADE DE H5 75% //
		//VALOR DE H5 75%      //
		*--------------------*
		cHtml_ += '      <td'
		cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
		cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHEAut1[xx,07], "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'
		cHtml_ += '      <td'
		cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
		cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHEAut1[xx,08], "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'
		
	  	
  		*---------------------*
		//  HORAS APROVADAS     //
		//QUANTIDADE DE H5 100% //
		//VALOR DE H5 100%      //
		*---------------------*
	  	cHtml_ += '      <td'
		cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
		cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHEAut1[xx,09], "@R 9,999,999.99"),",",":"),".",","),":",".")) +'</small></small></font></small></small></td>'	
		cHtml_ += '      <td'
		cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
		cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHEAut1[xx,10], "@R 9,999,999.99"),",",":"),".",","),":",".")) +'</small></small></font></small></small></td>'	
		
		*--------------*
		//VALOR DE DSR  //
		*--------------*
		cHtml_ += '      <td'
		cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
		cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHEAut1[xx,11], "@R 9,999,999.99"),",",":"),".",","),":",".")) +'</small></small></font></small></small></td>'	
	   	*-----------------*
		//VALOR DE HE TOTAL //
		*-----------------*
		cHtml_ += '      <td'
		cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
		cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHEAut1[xx,12], "@R 9,999,999.99"),",",":"),".",","),":",".")) +'</small></small></font></small></small></td>'	
		cHtml_ += '      <td'
		cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
		cHtml_ += ' size="-1"><small><small></small></small></font></small></small></td>'	


		/*		
		*------------------------------------------------------------------------------------*
   		//           PESQUISADO NO ARRAY DE HORAS PENDENTES SE EXISTE DADOS A IMPRIMIR                  //
   		//  NESTE MOMENTO ESTOU IMPRIMINDO AS HORAS AUTORIZAS E PESQUISO SE EXISTE INFORMACAO PENDENTE  // 
		*------------------------------------------------------------------------------------*

		If ( nPs0 := Ascan(aHeNAut2, { |x| cChv___ == x[1] })) > 0   
		    
		    //FLAG PARA CONTROLAR QUE ESTA INFORMACAO JA FOI IMPRESSA//
			aHeNAut2[nPs0,13] := "1"
		    
			*--------------------*
	   		//  HORAS PENDENTES    //
			//QUANTIDADE DE H5 50% //
			//VALOR DE H5 50%      //
			*--------------------*
			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHeNAut2[nPs0,05], "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'
			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHeNAut2[nPs0,06], "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'

			
			If StrZero(cFil___,2) <> "05" 
		   		*--------------------*
		   		//  HORAS PENDENTES    //
				//QUANTIDADE DE H5 75% //
				//VALOR DE H5 75%      //
				*--------------------*
				cHtml_ += '      <td'
				cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
				cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHeNAut2[nPs0,07], "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'        				
				cHtml_ += '      <td'
				cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
				cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHeNAut2[nPs0,08], "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'
            EndIf
			
			*---------------------*
	   		//  HORAS PENDENTES     //
			//QUANTIDADE DE H5 100% //
			//VALOR DE H5 100%      //
			*---------------------*			
			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHeNAut2[nPs0,09], "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'        			
			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHeNAut2[nPs0,10], "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'
			
			*---------------------*
			//VALOR DE DSR PENDENTE //
			*---------------------*
			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHeNAut2[nPs0,11], "@R 9,999,999.99"),",",":"),".",","),":",".")) +'</small></small></font></small></small></td>'	
			
		   	*-------------------------*
			//VALOR DE HE TOTAL PENDENTE //
			*-------------------------*
			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(aHeNAut2[nPs0,12], "@R 9,999,999.99"),",",":"),".",","),":",".")) +'</small></small></font></small></small></td>'	
	        
	       	*-----------------------------*
			//  CARREGANDO OS TOTALIZADORES   //     
			//        HORAS PENDENTES         //
			*-----------------------------
			nHrs50P 	:= SomaHoras(nHrs50P,aHeNAut2[nPs0,05])
			nHrs75P     := SomaHoras(nHrs75P,aHeNAut2[nPs0,07])
			nHrs100P 	:= SomaHoras(nHrs100P,aHeNAut2[nPs0,09])	
	
			*-----------------------------*
			//  CARREGANDO OS TOTALIZADORES   //     
			//        HORAS PENDENTES         //
			*-----------------------------*
			nTot50P += aHeNAut2[nPs0,06]
			nTot75P += aHeNAut2[nPs0,08]
			nTot100P+= aHeNAut2[nPs0,10]
			nTotDsrP+= aHeNAut2[nPs0,11]
			nTot_P  += aHeNAut2[nPs0,12]
				
			Else
			*-----------------------------------------------------------------------------------------------------*
			//NESTE MOMENTO SOMENTE E MONTADA A TABELA PARA CENTRO DE CUSTO QUE NAO CONTEM INFORMACOES REFERENTE A HE PENDENTE // 
			//			 							TODAS AS INFORMACOES SERAO ZERADAS  			                           //
			*-----------------------------------------------------------------------------------------------------*

			*--------------------*
	   		//  HORAS PENDENTES    //
			//QUANTIDADE DE H5 50% //
			//VALOR DE H5 50%      //
			//  INFORMACAO ZERADA  //
			*--------------------*

			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>0:00</small></small></font></small></small></td>'

			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>0,00</small></small></font></small></small></td>'


			*--------------------*
	   		//  HORAS PENDENTES    //
			//QUANTIDADE DE H5 75% //
			//VALOR DE H5 75%      //
			//  INFORMACAO ZERADA  //
			*--------------------*
			
			If StrZero(cFil___,2) <> "05" 
				cHtml_ += '      <td'
				cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
				cHtml_ += ' size="-1"><small><small>0:00</small></small></font></small></small></td>'        
				
				cHtml_ += '      <td'
				cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
				cHtml_ += ' size="-1"><small><small>0,00</small></small></font></small></small></td>'
            EndIf

			*--------------------*
	   		//  HORAS PENDENTES    //
			// QUANTIDADE HE 100%  //
			// VALOR DE HE 100%    //
			//  INFORMACAO ZERADA  //
			*--------------------*
			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>0:00</small></small></font></small></small></td>'        
			
			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>0,00</small></small></font></small></small></td>' 

			*--------------------*
			//   VALOR DE DSR      //
			//  INFORMACAO ZERADA  //
			*--------------------*
			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>0,00</small></small></font></small></small></td>'
			
			*--------------------*
			//   VALOR TOTAL       //
			//  INFORMACAO ZERADA  //
			*--------------------*
			cHtml_ += '      <td'
			cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
			cHtml_ += ' size="-1"><small><small>0,00</small></small></font></small></small></td>'

		EndIf
		*/
		cHtml_ += '    </tr>' 
		
		
		*-----------------------------*
		//  CARREGANDO OS TOTALIZADORES   //
		//        HORAS AUTORIZADAS       //
		*-----------------------------*
		nTot50 += aHEAut1[xx,06]
		nTot75 += aHEAut1[xx,08]
		nTot100+= aHEAut1[xx,10]
		nTotDsr+= aHEAut1[xx,11]
		nTot_  += aHEAut1[xx,12] 
		
		*-----------------------------*
		//  CARREGANDO OS TOTALIZADORES   //     
		//        HORAS AUTORIZADAS       //
		*-----------------------------
		nHrs50 	:= SomaHoras(nHrs50,aHEAut1[xx,05])
		nHrs75  := SomaHoras(nHrs75,aHEAut1[xx,07])
		nHrs100 := SomaHoras(nHrs100,aHEAut1[xx,09])		                         		
		
Next    


*------------------------------------------*
//NESTE MOMENTO E GERADO OS TOTALIZADORES //
*------------------------------------------* 
//HORAS AUTORIZADAS
nTot50 := Round(nTot50,2)
nTot75 := Round(nTot75,2)
nTot100:= Round(nTot100,2)
nTotDsr:= Round(nTotDsr,2)
nTot_  := Round(nTot_,2)      

//HORAS PENDENTES
nTot50P := Round(nTot50P,2)
nTot75P := Round(nTot75P,2)
nTot100P:= Round(nTot100P,2)
nTotDsrP:= Round(nTotDsrP,2)
nTot_P  := Round(nTot_P,2)  


cHtml_ += '    <tr>'
cHtml_ += '      <td' 
cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
cHtml_ += ' size="-1"><small><small>' + "TOTAL" + ' </small></small></font></small></small></td>'
cHtml_ += '      <td'
cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
cHtml_ += ' size="-1"><small><small>' + AllTrim(StrTran(StrTran(StrTran(Transform(nHrs50, "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'
*--------------------------------------*
//GERANDO TOTALIZADOR DAS HORAS AUTORIZADAS //
*--------------------------------------*
cHtml_ += '      <td'
cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
cHtml_ += ' size="-1"><small><small>'+AllTrim(StrTran(StrTran(StrTran(Transform(nTot50, "@R 9,999,999,999.99"),",",":"),".",","),":",".")) +'</small></small></font></small></small></td>'
cHtml_ += '      <td'
cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
cHtml_ += ' size="-1"><small><small>' + AllTrim(StrTran(StrTran(StrTran(Transform(nHrs75, "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'
cHtml_ += '      <td'
cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
cHtml_ += ' size="-1"><small><small>'+AllTrim(StrTran(StrTran(StrTran(Transform(nTot75, "@R 9,999,999,999.99"),",",":"),".",","),":",".")) +'</small></small></font></small></small></td>'

	  	
cHtml_ += '      <td'
cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
cHtml_ += ' size="-1"><small><small>' + AllTrim(StrTran(StrTran(StrTran(Transform(nHrs100, "@R 9,999,999.99"),",",":"),".",","),":","."))  +'</small></small></font></small></small></td>'	
cHtml_ += '      <td'
cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
cHtml_ += ' size="-1"><small><small>'+AllTrim(StrTran(StrTran(StrTran(Transform(nTot100, "@R 9,999,999,999.99"),",",":"),".",","),":",".")) +'</small></small></font></small></small></td>'	
cHtml_ += '      <td'
cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
cHtml_ += ' size="-1"><small><small>'+AllTrim(StrTran(StrTran(StrTran(Transform(nTotDsr, "@R 9,999,999,999.99"),",",":"),".",","),":",".")) +'</small></small></font></small></small></td>'	
cHtml_ += '      <td'
cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
cHtml_ += ' size="-1"><small><small>'+ AllTrim(StrTran(StrTran(StrTran(Transform(nTot_, "@R 9,999,999,999.99"),",",":"),".",","),":",".")) +'</small></small></font></small></small></td>'	

cHtml_ += '      <td'
cHtml_ += ' style="background-color: rgb(255, 255, 255);"><small><small><font'
cHtml_ += ' size="-1"><small><small></small></small></font></small></small></td>'	
cHtml_ += '    </tr>'
cHtml_ += '</table>'	
cHtml_ += '<small><small><small'
cHtml_ += ' style="font-family: Verdana;"><br>'
cHtml_ += 'Esse '
cHtml_ += 'e-mail '
cHtml_ += '&eacute; transmitido diretamente do agendamento do Protheus.<br>'
cHtml_ += '<br>'
cHtml_ += '</small></small></small></div>'
cHtml_ += '<div style="text-align: LEFT;"><small><small><small'
cHtml_ += ' style="font-family: Verdana;">Favor '
cHtml_ += 'n&atilde;o responder.</small></small></small></div>'
cHtml_ += '</body>'
cHtml_ += '</html>'    
	
Return

*--------------------------------------------*
//FUNCAO - CADASTRO DE PERIODO PARA WORKFLOW//
*--------------------------------------------*
User Function fCadWFHE()   
	AxCadastro("ZZB","Periodo WorkFlow Horas Extras") 
Return

*--------------------------------------------*
//FUNCAO - CADASTRO DE DESTINATARIOS (EMAIL)      //
*--------------------------------------------*
User Function fCadSZW()   
	AxCadastro("SZW","Cadastro de Email - WorkFlow") 
Return


*-----------------------------------------------------*
//FUNCAO - BUSCANDO PERIODO DE FILTRO DAS INFORMACOES//
*-----------------------------------------------------*
Static Function fCarPer__()

Local axArea := GetArea()
Local cQrey := ""

cQrey := " SELECT * FROM  " + RETSQLNAME("ZZB")
cQrey += " WHERE ZZB_FILIAL = '" + StrZero(cFil___,2) + "' "
cQrey += " AND D_E_L_E_T_ <> '*' "
cQrey := CHANGEQUERY(cQrey)

If Select("ZZBNEW") > 0
	dbSelectArea("ZZBNEW")
    dbCloseArea()
EndIf

TCQUERY cQrey NEW ALIAS "ZZBNEW"  
                                                                   
DBSelectArea("ZZBNEW") 
dbGoTop()             
While !ZZBNEW->(EOF())
	cPerIni_ := ZZBNEW->ZZB_DTAINI
	cPerFim_ := ZZBNEW->ZZB_DTAFIM
ZZBNEW->(dbSkip())
EndDo
 
If Select("ZZBNEW") >0
	dbSelectArea("ZZBNEW")
    dbCloseArea()
EndIf

RestArea(axArea)
Return

*-------------------------*
//FUNCAO - BUSCANDO O DSR//
*-------------------------*
Static Function fBuscDSR_() 

Local aYArea := GetArea()
Local cQrey := ""

cQrey := " SELECT * FROM  " + RETSQLNAME("SRX")
cQrey += " WHERE SUBSTRING(RX_COD,13,6) = '" + cAnoMes_ + "' "
cQrey += " AND SUBSTRING(RX_COD,1,2) = '" + StrZero(cFil___,2) + "' "
cQrey += " AND D_E_L_E_T_ <> '*' "
cQrey := CHANGEQUERY(cQrey)

If Select("SRXNEW") > 0
	dbSelectArea("SRXNEW")
    dbCloseArea()
EndIf

TCQUERY cQrey NEW ALIAS "SRXNEW"  
                                                                   
DBSelectArea("SRXNEW") 
dbGoTop()             
While !SRXNEW->(EOF())
	nHrs__ := Val(Substring(SRXNEW->RX_TXT,1,6))
	nDsr__ := Val(Substring(SRXNEW->RX_TXT,7,6))
SRXNEW->(dbSkip())
EndDo
 
If Select("SRXNEW") > 0
	dbSelectArea("SRXNEW")
    dbCloseArea()
EndIf

RestArea(aYArea)
Return


*------------------------------*
//CHAMANDO FUNCAO -> fCarEmail() //
*------------------------------*
Static Function fCarEmail() 

Local aYArea2 := GetArea()
Local cQrey2  := ""

cQrey2 := " SELECT * FROM  " + RETSQLNAME("SZW")
cQrey2 += " WHERE SZW_FILIAL = '" + StrZero(cFil___,2) + "' "
cQrey2 += " AND SZW_GRUPO = '" + AllTrim(Str(cSind__)) + "' "
cQrey2 += " AND D_E_L_E_T_ <> '*' "
cQrey2 := CHANGEQUERY(cQrey2)

If Select("SZWNEW") > 0
	dbSelectArea("SZWNEW")
    dbCloseArea()
EndIf

TCQUERY cQrey2 NEW ALIAS "SZWNEW"  
                                                                   
DBSelectArea("SZWNEW") 
dbGoTop()             
While !SZWNEW->(EOF())
       
   	    If !Empty(SZWNEW->SZW_EMAIL)
		  	cMailReceb += AllTrim(SZWNEW->SZW_EMAIL) + "; "
		EndIf
                           	
SZWNEW->(dbSkip())
EndDo
 
If Select("SZWNEW") > 0
	dbSelectArea("SZWNEW")
    dbCloseArea()
EndIf

RestArea(aYArea2)
Return

