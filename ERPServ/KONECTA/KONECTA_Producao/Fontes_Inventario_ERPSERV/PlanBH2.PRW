#include "rwmake.ch"     
#include "topconn.ch"

User Function PlanBH2()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("431KTPonBH"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("Planilha Analitica - Banco de Horas") 

aAdd(aRegs,{cPerg,"01","Data Inicial:","","","mv_ch1","D",008,0,0,"G","","mv_par01","          ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Final  :","","","mv_ch2","D",008,0,0,"G","","mv_par02","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"03","Verba 50%   :","","","mv_ch3","C",020,0,0,"G","","mv_par03","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"04","Verba 75%   :","","","mv_ch4","C",020,0,0,"G","","mv_par04","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"05","Verba 100%  :","","","mv_ch5","C",020,0,0,"G","","mv_par05","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
Aadd(aRegs,{cPerg,"06","Verba Desconto :","","","mv_ch6","C",020,0,0,"G","","mv_par06","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"07","Data Resultado:","","","mv_ch7","D",008,0,0,"G","","mv_par07","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"08","Nome Arquivo:","","","mv_ch8","C",060,0,0,"G","naovazio","mv_par08","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"09","Status Per:  ","","","mv_chh","C",001,0,0,"C","","mv_par09","1 - Aberto","","","","","2 - Fechado","","","","","","","","","","","","","","","","","","","",""})

AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Geracao de Relatório - Banco de Horas" ) ) 
AADD(aSays,OemToAnsi("Importante: " ) ) 
AADD(aSays,OemToAnsi("- Esta rotina só será gerada em Arquivo .XML" ) ) 
AADD(aSays,OemToAnsi("- Para geracao das informacoes do resultado sera utilizado periodo ABERTO" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
		Processa({|lEnd| fGerX__(),"Gerando Arquivo ... "})
Endif



Return Nil

Static Function fGerX__()
           
Local cFilx		 := ""
Local cMatx		 := ""
Local cCCx		 := ""
Local cNomex	 := ""
Local cAdmx		 := ""
Local cDemx		 := ""
Local cCpfx   	 := ""
Local nSalx		 := 0
Local cCFucx	 := ""
Local cChv		 := "" 
Local cSldA__	 := ""
Local cSldAt__   := ""
Local cSind		 := ""  
Local cPdx		 := ""
Local cDscx		 := ""  
Local cDtaBH_	
Local nHrx		 := 0   
Local cCrd__	 := ""
Local cDeb__	 := ""
Local xnx        := 0 

Private cFil__	 := ""
Private cMat__	 := ""
Private cPd50__  := AllTrim(mv_par03)
Private cPd75__  := AllTrim(mv_par04)
Private cPd100__ := AllTrim(mv_par05)
Private cPd1Ds__ := AllTrim(mv_par06)
Private nStas__  := mv_par09
Private nxn		 := 0 
Private nSld__   := 0
Private nCrd__	 := 0
Private nDeb__	 := 0
Private nHe50__	 := 0 
Private nHe75__	 := 0 
Private nHe100__ := 0 
Private nDscto__ := 0 
Private nRHe50__ := 0 
Private vRHe50__ := 0 
Private nRHe75__ := 0 
Private vRHe75__ := 0 
Private nRHe100__:= 0 
Private vRHe100__:= 0 
Private nRDscto__:= 0 
Private vRDscto__:= 0 
Private cQuery_ 
Private cPathArq 
Private cFilDe
Private cFilAte
Private cMatDe
Private cMatAte 
Private dAntF 
Private dDtaIni_ := AllTrim(DTOS(mv_par01))
Private dDtaFim_ := AllTrim(DTOS(mv_par02)) 
Private dDtaSPB_ := AllTrim(DTOS(mv_par07)) 
Private aSld__	 := {}
Private aExce__	 := {}
Private oExcel 	 := FWMSEXCEL():NEW()  

dAntF 	:= AllTrim(DTOS(mv_par01-1))
cPathArq:= AllTrim(mv_par08)   


If Empty(cPd50__) .or. Len(AllTrim(cPd50__)) < 3
	cPd50__ := "''"
EndIf

If Empty(cPd75__) .or. Len(AllTrim(cPd75__)) < 3
	cPd75__ := "''"
EndIf

If Empty(cPd100__) .or. Len(AllTrim(cPd100__)) < 3
	cPd100__ := "''"
EndIf

If Empty(cPd1Ds__) .or. Len(AllTrim(cPd1Ds__)) < 3
	cPd1Ds__ := "''"
EndIf

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cPathArq)

If At(".",Alltrim(cPathArq)) > 0 
	cPathArq := Substr(cPathArq,1,At(".",Alltrim(cPathArq))) + "XML"
Else
	cPathArq := AllTrim(cPathArq) + ".XML"
EndIF  

OEXCEL:ADDWORKSHEET	("BH - FUNCIONARIOS") 
OEXCEL:ADDTABLE 	("BH - FUNCIONARIOS", "BANCO_DE_HORAS")   
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'FILIAL'		  				 			,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'MATRICULA'		  						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'CPF'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'COD_FUNCAO'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DESC_FUNCAO'	 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'COD_CC'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DESC_CC'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'COD_SINDICATO'  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DESC_SIND'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'NOME'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DATA ADMISSAO'	   						,1 ,1)
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DATA DEMISSAO'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO ANTERIOR'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'CREDITO'		   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DEBITO'			   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO PERIODO'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO ATUAL'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'FOL - HE 50%'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'FOL - HE 75%'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'FOL - HE 100%'   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'FOL - DESCONTOS' 						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'RES - HE 50%'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'RES - VLR 50%'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'RES - HE 75%'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'RES - VLR 75%'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'RES - HE 100%'   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'RES - VLR 100%'   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'RES - DESCONTOS' 						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'RES - VLR DESCONTOS' 					,1 ,1) 


/*////////////////////////////////////////////////*/
//   CARREGANDO AS INFORMACOES DE BANCO DE HORAS  //
//            ANATILICO - FUNCIONARIOS            //
/*////////////////////////////////////////////////*/

cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND (SRA.RA_DEMISSA = '' OR (SRA.RA_DEMISSA >= '" + dDtaIni_ + "' AND SRA.RA_DEMISSA <= '" + dDtaFim_ + "')) "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
cQuery_ += " AND SPI.PI_DATA >= '" + dDtaIni_ + "' " 
cQuery_ += " AND SPI.PI_DATA <= '" + dDtaFim_ + "' " 
cQuery_ += " AND SPI.PI_STATUS = '' "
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
			nSld__ 	:= SomaHoras(nSld__,ARQTRB->PI_QUANTV)
			nCrd__	:= SomaHoras(nCrd__,ARQTRB->PI_QUANTV)
		ElseIf ARQTRB->P9_TIPOCOD == "2"
			nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANTV)		
			nDeb__	:= SomaHoras(nDeb__,ARQTRB->PI_QUANTV)			
		EndIf   
		
	Else
		
		If nxn > 0 	
			aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", 0,nCrd__,nDeb__,0 })		
		    nSld__ 	:= 0  
			nCrd__	:= 0
			nDeb__	:= 0
		 EndIf
                
		If ARQTRB->P9_TIPOCOD == "1"
			nSld__ 	:= SomaHoras(nSld__,ARQTRB->PI_QUANTV)
			nCrd__	:= SomaHoras(nCrd__,ARQTRB->PI_QUANTV)			
		ElseIf ARQTRB->P9_TIPOCOD == "2"
			nSld__ 	:= SubHoras(nSld__,ARQTRB->PI_QUANTV)	
			nDeb__	:= SomaHoras(nDeb__,ARQTRB->PI_QUANTV)				
		EndIf   
		
	EndIf 
	
	nxn++
	cFilx	:= ARQTRB->RA_FILIAL
	cMatx	:= ARQTRB->RA_MAT
	cCCx	:= ARQTRB->RA_CC
	cNomex	:= ARQTRB->RA_NOME
	cAdmx	:= ARQTRB->RA_ADMISSA
	cDemx	:= ARQTRB->RA_DEMISSA
	cCpfx   := ARQTRB->RA_CIC   
	nSalx	:= ARQTRB->RA_SALARIO
	cCFucx	:= ARQTRB->RA_CODFUNC
	cSind   := ARQTRB->RA_SINDICA    
	cPdx	:= ARQTRB->P9_CODIGO
	cDscx	:= ARQTRB->P9_DESC
	nHrx	:= ARQTRB->PI_QUANTV  
	cDtaBH_ := ARQTRB->PI_DATA   
	
	aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, 0,nSalx,cCFucx,"",0,cSind,cDtaBH_,cPdx,cDscx, nHrx,nCrd__,nDeb__,0 })	
				
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

//APENAS GARANTINDO A GRAVACAO DO ULTIMO FUNCIONARIO
aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", 0, nCrd__,nDeb__,0 })
nSld__  := 0  
nCrd__	:= 0
nDeb__	:= 0

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

If Len(aSld__) > 0

	fCarSldA()
	fCarSlAt()
 
	For xnx := 1 To Len(aSld__)  
	   
	    If !Empty(aSld__[xnx,1]) .And. AllTrim(aSld__[xnx,15]) == "999"
	   	
			cFil__	:= ""
			cMat__	:= ""

			cFil__  := AllTrim(aSld__[xnx,1])
			cMat__	:= AllTrim(aSld__[xnx,2])

			//PESQUISANDO QUANTIDADE DE HORAS EXTRAS NO RESULTADO - SPB
			nHe50__	 := 0 
			nHe75__	 := 0 
			nHe100__ := 0 
			nDscto__ := 0 
			nRHe50__ := 0 
			nRHe75__ := 0 
			nRHe100__:= 0 
			nRDscto__:= 0 
			vRHe50__ := 0 
			vRHe75__ := 0 
			vRHe100__:= 0 
			vRDscto__:= 0 

			If !empty(aSld__[xnx,7])
				fPsqSRR__()
			EndIf

			If nStas__ == 1
				fPsqSpb__()
			Else
				fPsqSpl__()
			EndIf

			cSld__		:= ""
			cSld__ 		:= StrTran(AllTrim(Str(aSld__[xnx,8])),".",":")    
			
			cSldA__		:= ""                                              
			cSldA__		:= StrTran(AllTrim(Str(aSld__[xnx,12])),".",":")  

			cSldAt__	:= ""                                              
			cSldAt__	:= StrTran(AllTrim(Str(aSld__[xnx,20])),".",":") 

			cCrd__		:= ""
			cCrd__		:= StrTran(AllTrim(Str(aSld__[xnx,18])),".",":")  

			cDeb__		:= ""
			cDeb__		:= StrTran(AllTrim(Str(aSld__[xnx,19])),".",":")  			
			
		
			oExcel:ADDROW		("BH - FUNCIONARIOS", "BANCO_DE_HORAS",{aSld__[xnx,1],;
																aSld__[xnx,2],; 
															    aSld__[xnx,5],;
															    aSld__[xnx,10],;
															    POSICIONE("SRJ",1,XFILIAL("SRJ") + AllTrim(aSld__[xnx,10]),"RJ_DESC"),;
															 	aSld__[xnx,3],;  
															 	POSICIONE("CTT",1,XFILIAL("CTT") + AllTrim(aSld__[xnx,3]),"CTT_DESC01"),;
															 	aSld__[xnx,13],;
															 	POSICIONE("RCE",1,XFILIAL("RCE") + AllTrim(aSld__[xnx,13]),"RCE_DESCRI"),;
															 	aSld__[xnx,4],;															 													
															 	If (empty(aSld__[xnx,6]),"//",StoD(aSld__[xnx,6])),;  
															 	If (empty(aSld__[xnx,7]),"//",StoD(aSld__[xnx,7])),;															 																 	
															 	cSldA__,;
																cCrd__,;
																cDeb__,;
															 	cSld__,;
																cSldAt__,;
																nHe50__,;
																nHe75__,;
																nHe100__,;
																nDscto__,;
																nRHe50__,;
																vRHe50__,;
																nRHe75__,;
																vRHe75__,;
																nRHe100__,;
																vRHe100__,;
																nRDscto__,;
																vRDscto__ })	
		
		EndIf
	
	Next
	
EndIf	

/*///////////////////////////////////*/
//   GRAVANDO AS INFORMACOES NO XML  //
/*///////////////////////////////////*/
Aviso("Gerado !","Arquivo Gerado no Diretorio " + cPathArq,{"OK"}) 

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )
oExcel := FreeObj(oExcel)
Return

Static Function fCarSldA()

Local cQuery_ 	:= ""            
Local cFilx		:= ""
Local cMatx		:= ""
Local nPosBh__	:= 0 
Local xxn		:= 0 
Local cChv		:= ""

nSld__  := 0 
cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND (SRA.RA_DEMISSA = '' OR (SRA.RA_DEMISSA >= '" + dDtaIni_ + "' AND SRA.RA_DEMISSA <= '" + dDtaFim_ + "')) "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
cQuery_ += " AND SPI.PI_DATA < '" + dAntF + "' " 
cQuery_ += " AND SPI.PI_STATUS = '' "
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
		nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANTV)
	ElseIf ARQTRB->P9_TIPOCOD == "2"
		nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANTV)		
	EndIf   
	
Else
    
	If xxn > 0
	    nPosBh__ := 0 		     
		If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] + x[15] == cFilx + cMatx + "999" })) > 0  	
			aSld__[nPosBh__,12] := nSld__
		EndIf
	EndIf
		 
	nSld__ := 0                   
	If ARQTRB->P9_TIPOCOD == "1"
		nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANTV)
	ElseIf ARQTRB->P9_TIPOCOD == "2"
		nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANTV)		
	EndIf   
	
EndIf 

cFilx	:= ARQTRB->RA_FILIAL
cMatx	:= ARQTRB->RA_MAT
xxn++
			
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

nPosBh__ := 0 		     
If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] + x[15] == cFilx + cMatx + "999" })) > 0  	
	aSld__[nPosBh__,12] := nSld__
EndIf

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

Return	

Static Function fCarSlAt()

Local cQuery_ 	:= ""            
Local cFilx		:= ""
Local cMatx		:= ""
Local nPosBh__	:= 0 
Local xxn		:= 0 
Local cChv		:= ""

nSld__  := 0 
cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND (SRA.RA_DEMISSA = '' OR (SRA.RA_DEMISSA >= '" + dDtaIni_ + "' AND SRA.RA_DEMISSA <= '" + dDtaFim_ + "')) "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
cQuery_ += " AND SPI.PI_DATA <= '" + dDtaFim_ + "' " 
cQuery_ += " AND SPI.PI_STATUS = '' "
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
		nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANTV)
	ElseIf ARQTRB->P9_TIPOCOD == "2"
		nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANTV)		
	EndIf   
	
Else
    
	If xxn > 0
	    nPosBh__ := 0 		     
		If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] + x[15] == cFilx + cMatx + "999" })) > 0  	
			aSld__[nPosBh__,20] := nSld__
		EndIf
	EndIf
		 
	nSld__ := 0                   
	If ARQTRB->P9_TIPOCOD == "1"
		nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANTV)
	ElseIf ARQTRB->P9_TIPOCOD == "2"
		nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANTV)		
	EndIf   
	
EndIf 

cFilx	:= ARQTRB->RA_FILIAL
cMatx	:= ARQTRB->RA_MAT
xxn++
			
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

nPosBh__ := 0 		     
If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] + x[15] == cFilx + cMatx + "999" })) > 0  	
	aSld__[nPosBh__,20] := nSld__
EndIf

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

Return	

Static Function fPsqSRR__()

Local cQry	:= ""

cQry := ""
cQry := " SELECT * FROM SRR" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND RR_PD IN (" + cPd50__ + ") "
cQry += " AND RR_FILIAL = '" + cFil__ + "' "
cQry += " AND RR_MAT = '" + cMat__ + "' "
cQry += " AND RR_TIPO3 = 'R' "
cQry += " AND RR_ROTEIR = 'RES' "
cQry := CHANGEQUERY(cQry)                  
                                   
If Select("ARQTBX") > 0
	dbSelectArea("ARQTBX")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBX" 
                                                                     
DBSelectArea("ARQTBX") 
dbGoTop()          
While !ARQTBX->(EOF()) 
	nRHe50__ := ARQTBX->RR_HORAS
	vRHe50__ := ARQTBX->RR_VALOR
ARQTBX->(dbSkip())
EndDo

If Select("ARQTBX") >0 
	dbSelectArea("ARQTBX")
    dbCloseArea()
EndIf

cQry := ""
cQry := " SELECT * FROM SRR" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND RR_PD IN (" + cPd75__ + ") "
cQry += " AND RR_FILIAL = '" + cFil__ + "' "
cQry += " AND RR_MAT = '" + cMat__ + "' "
cQry += " AND RR_TIPO3 = 'R' "
cQry += " AND RR_ROTEIR = 'RES' "
cQry := CHANGEQUERY(cQry)                                                             
                                   
If Select("ARQTBW") > 0
	dbSelectArea("ARQTBW")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBW" 
                                                                     
DBSelectArea("ARQTBW") 
dbGoTop()          
While !ARQTBW->(EOF()) 
	nRHe75__ := ARQTBW->RR_HORAS
	vRHe75__ := ARQTBW->RR_VALOR
ARQTBW->(dbSkip())
EndDo

If Select("ARQTBW") >0 
	dbSelectArea("ARQTBW")
    dbCloseArea()
EndIf

cQry := ""
cQry := " SELECT * FROM SRR" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND RR_PD IN (" + cPd100__ + ") "
cQry += " AND RR_FILIAL = '" + cFil__ + "' "
cQry += " AND RR_MAT = '" + cMat__ + "' "
cQry += " AND RR_TIPO3 = 'R' "
cQry += " AND RR_ROTEIR = 'RES' "
cQry := CHANGEQUERY(cQry) 
             
                                   
If Select("ARQTBU") > 0
	dbSelectArea("ARQTBU")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBU" 
                                                                     
DBSelectArea("ARQTBU") 
dbGoTop()          
While !ARQTBU->(EOF()) 
	nRHe100__ := ARQTBU->RR_HORAS
	vRHe100__ := ARQTBU->RR_VALOR
ARQTBU->(dbSkip())
EndDo

If Select("ARQTBU") >0 
	dbSelectArea("ARQTBU")
    dbCloseArea()
EndIf

cQry := ""
cQry := " SELECT SUM(RR_HORAS) TOTHOR, SUM(RR_VALOR) TOTVAL  FROM SRR" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND RR_PD IN (" + cPd1Ds__ + ") "
cQry += " AND RR_FILIAL = '" + cFil__ + "' "
cQry += " AND RR_MAT = '" + cMat__ + "' "
cQry := CHANGEQUERY(cQry)                  
                                   
If Select("ARQTBD") > 0
	dbSelectArea("ARQTBD")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBD" 
                                                                     
DBSelectArea("ARQTBD") 
dbGoTop()          
While !ARQTBD->(EOF()) 
	nRDscto__ := ARQTBD->TOTHOR
	vRDscto__ := ARQTBD->TOTVAL
ARQTBD->(dbSkip())
EndDo

If Select("ARQTBD") >0 
	dbSelectArea("ARQTBD")
    dbCloseArea()
EndIf

Return

Static Function fPsqSpb__()

Local cQry	:= ""

cQry := ""
cQry := " SELECT SUM(PB_HORAS) TOTHOR FROM SPB" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND PB_PD IN (" + cPd50__ + ") "
cQry += " AND PB_FILIAL = '" + cFil__ + "' "
cQry += " AND PB_MAT = '" + cMat__ + "' "
cQry += " AND PB_DATA = '"  + dDtaSPB_ +  "' "
cQry += " GROUP BY PB_FILIAL, PB_MAT "
cQry := CHANGEQUERY(cQry)                  
                                   
If Select("ARQTBX") > 0
	dbSelectArea("ARQTBX")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBX" 
                                                                     
DBSelectArea("ARQTBX") 
dbGoTop()          
While !ARQTBX->(EOF()) 
	nHe50__ := ARQTBX->TOTHOR
ARQTBX->(dbSkip())
EndDo

If Select("ARQTBX") >0 
	dbSelectArea("ARQTBX")
    dbCloseArea()
EndIf

cQry := ""
cQry := " SELECT SUM(PB_HORAS) TOTHOR FROM SPB" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND PB_PD IN (" + cPd75__ + ") "
cQry += " AND PB_FILIAL = '" + cFil__ + "' "
cQry += " AND PB_MAT = '" + cMat__ + "' "
cQry += " AND PB_DATA = '" + dDtaSPB_ + "' "
cQry += " GROUP BY PB_FILIAL, PB_MAT "
cQry := CHANGEQUERY(cQry)                  
                                   
If Select("ARQTBW") > 0
	dbSelectArea("ARQTBW")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBW" 
                                                                     
DBSelectArea("ARQTBW") 
dbGoTop()          
While !ARQTBW->(EOF()) 
	nHe75__ := ARQTBW->TOTHOR
ARQTBW->(dbSkip())
EndDo

If Select("ARQTBW") >0 
	dbSelectArea("ARQTBW")
    dbCloseArea()
EndIf

cQry := ""
cQry := " SELECT SUM(PB_HORAS) TOTHOR FROM SPB" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND PB_PD IN (" + cPd100__ + ") "
cQry += " AND PB_FILIAL = '" + cFil__ + "' "
cQry += " AND PB_MAT = '" + cMat__ + "' "
cQry += " AND PB_DATA = '" + dDtaSPB_ + "' "
cQry += " GROUP BY PB_FILIAL, PB_MAT "
cQry := CHANGEQUERY(cQry)                  
                                   
If Select("ARQTBU") > 0
	dbSelectArea("ARQTBU")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBU" 
                                                                     
DBSelectArea("ARQTBU") 
dbGoTop()          
While !ARQTBU->(EOF()) 
	nHe100__ := ARQTBU->TOTHOR
ARQTBU->(dbSkip())
EndDo

If Select("ARQTBU") >0 
	dbSelectArea("ARQTBU")
    dbCloseArea()
EndIf

cQry := ""
cQry := " SELECT SUM(PB_HORAS) TOTHOR FROM SPB" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND PB_PD IN (" + cPd1Ds__ + ") "
cQry += " AND PB_FILIAL = '" + cFil__ + "' "
cQry += " AND PB_MAT = '" + cMat__ + "' "
cQry += " AND PB_DATA = '" +  dDtaSPB_ + "' "
cQry += " GROUP BY PB_FILIAL, PB_MAT "
cQry := CHANGEQUERY(cQry)                  
                                   
If Select("ARQTBD") > 0
	dbSelectArea("ARQTBD")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBD" 
                                                                     
DBSelectArea("ARQTBD") 
dbGoTop()          
While !ARQTBD->(EOF()) 
	nDscto__ := ARQTBD->TOTHOR
ARQTBD->(dbSkip())
EndDo

If Select("ARQTBD") >0 
	dbSelectArea("ARQTBD")
    dbCloseArea()
EndIf

Return

Static Function fPsqSPL__()

Local cQry	:= ""

cQry := ""
cQry := " SELECT SUM(PL_HORAS) TOTHOR FROM SPL" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND PL_PD IN (" + cPd50__ + ") "
cQry += " AND PL_FILIAL = '" + cFil__ + "' "
cQry += " AND PL_MAT = '" + cMat__ + "' "
cQry += " AND PL_DATA = '"  + dDtaSPB_ +  "' "
cQry += " GROUP BY PL_FILIAL, PL_MAT "
cQry := CHANGEQUERY(cQry)                  
                                   
If Select("ARQTBX") > 0
	dbSelectArea("ARQTBX")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBX" 
                                                                     
DBSelectArea("ARQTBX") 
dbGoTop()          
While !ARQTBX->(EOF()) 
	nHe50__ := ARQTBX->TOTHOR
ARQTBX->(dbSkip())
EndDo

If Select("ARQTBX") >0 
	dbSelectArea("ARQTBX")
    dbCloseArea()
EndIf

cQry := ""
cQry := " SELECT SUM(PL_HORAS) TOTHOR FROM SPL" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND PL_PD IN (" + cPd75__ + ") "
cQry += " AND PL_FILIAL = '" + cFil__ + "' "
cQry += " AND PL_MAT = '" + cMat__ + "' "
cQry += " AND PL_DATA = '" + dDtaSPB_ + "' "
cQry += " GROUP BY PL_FILIAL, PL_MAT "
cQry := CHANGEQUERY(cQry)                  
                                   
If Select("ARQTBW") > 0
	dbSelectArea("ARQTBW")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBW" 
                                                                     
DBSelectArea("ARQTBW") 
dbGoTop()          
While !ARQTBW->(EOF()) 
	nHe75__ := ARQTBW->TOTHOR
ARQTBW->(dbSkip())
EndDo

If Select("ARQTBW") >0 
	dbSelectArea("ARQTBW")
    dbCloseArea()
EndIf

cQry := ""
cQry := " SELECT SUM(PL_HORAS) TOTHOR FROM SPL" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND PL_PD IN (" + cPd100__ + ") "
cQry += " AND PL_FILIAL = '" + cFil__ + "' "
cQry += " AND PL_MAT = '" + cMat__ + "' "
cQry += " AND PL_DATA = '" + dDtaSPB_ + "' "
cQry += " GROUP BY PL_FILIAL, PL_MAT "
cQry := CHANGEQUERY(cQry)                  
                                   
If Select("ARQTBU") > 0
	dbSelectArea("ARQTBU")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBU" 
                                                                     
DBSelectArea("ARQTBU") 
dbGoTop()          
While !ARQTBU->(EOF()) 
	nHe100__ := ARQTBU->TOTHOR
ARQTBU->(dbSkip())
EndDo

If Select("ARQTBU") >0 
	dbSelectArea("ARQTBU")
    dbCloseArea()
EndIf

cQry := ""
cQry := " SELECT SUM(PL_HORAS) TOTHOR FROM SPL" + cEmpAnt + "0 "
cQry += " WHERE D_E_L_E_T_ = ' ' "
cQry += " AND PL_PD IN (" + cPd1Ds__ + ") "
cQry += " AND PL_FILIAL = '" + cFil__ + "' "
cQry += " AND PL_MAT = '" + cMat__ + "' "
cQry += " AND PL_DATA = '" +  dDtaSPB_ + "' "
cQry += " GROUP BY PL_FILIAL, PL_MAT "
cQry := CHANGEQUERY(cQry)                  
                                   
If Select("ARQTBD") > 0
	dbSelectArea("ARQTBD")
    dbCloseArea()
EndIf

TCQUERY cQry NEW ALIAS "ARQTBD" 
                                                                     
DBSelectArea("ARQTBD") 
dbGoTop()          
While !ARQTBD->(EOF()) 
	nDscto__ := ARQTBD->TOTHOR
ARQTBD->(dbSkip())
EndDo

If Select("ARQTBD") >0 
	dbSelectArea("ARQTBD")
    dbCloseArea()
EndIf

Return

Static Function AjustaSx1(_aPerg)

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
