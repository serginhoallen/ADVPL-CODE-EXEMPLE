#include "rwmake.ch"     
#include "topconn.ch"

User Function PlanBH()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("457ERTnBH"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("Geracao de Arquivo - GESTAO PONTO ELETRONICO") 

aAdd(aRegs,{cPerg,"01","Data Inicial:","","","mv_ch1","D",008,0,0,"G","","mv_par01","             ","","","","","           ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Final  :","","","mv_ch2","D",008,0,0,"G","","mv_par02","             ","","","","","           ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Nome Arquivo:","","","mv_ch3","C",060,0,0,"G","","mv_par03","             ","","","","","           ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Tipo ?       ","","","mv_chh","C",001,0,0,"C","","mv_par04","1 - Excel    ","","","","","2 - Arquivo","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"05","Baixado ?    ","","","mv_chh","C",001,0,0,"C","","mv_par05","1 - Sim      ","","","","","2 - Nao    ","","","","","","","","","","","","","","","","","","","",""})
AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Geracao de Relatório - Banco de Horas" ) ) 
AADD(aSays,OemToAnsi("Importante: Esta rotina só será gerada em Arquivo .XML" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	If mv_par04 == 1
		Processa({|lEnd| fGerX__(),"Gerando Arquivo Excel ... "})
	Else
		Processa({|lEnd| fGer2X_(),"Gerando Arquivo TxT ... "})
	EndIf
Endif

Return Nil

Static Function fGerX__()
           
Local cFilx		:= ""
Local cMatx		:= ""
Local cCCx		:= ""
Local cNomex	:= ""
Local cAdmx		:= ""
Local cDemx		:= ""
Local cCpfx   	:= ""
Local nSalx		:= 0
Local cCFucx	:= ""
Local cChv		:= "" 
Local cSldA__	:= ""
Local cSind		:= ""  
Local cPdx		:= ""
Local cDscx		:= "" 
Local nHrsW__	:= ""
Local cSldAw__  := ""
Local cSldw__   := ""
Local cCre__	:= ""
Local cDeb__	:= ""
Local cTurn__	:= ""
Local cDscT__	:= ""
Local cEscl__	:= ""
Local cDir__    := ""
Local cArea_	:= ""
Local cLocal_   := ""

Local cDtaBH_	
Local nHrx		:= 0   
Local nxn		:= 0 
Local xnx		:= 0
Local nHrs__	:= 0
Local nCre__	:= 0 
Local nDeb__	:= 0 

Private nSld__  := 0
Private cQuery_ 
Private cPathArq 
Private cFilDe
Private cFilAte
Private cMatDe
Private cMatAte 
Private dAntF 
Private dDtaIni_ := AllTrim(DTOS(mv_par01))
Private dDtaFim_ := AllTrim(DTOS(mv_par02)) 
Private nBaix__	 := mv_par05
Private aSld__	:= {}
Private aExce__	 := {}
Private oExcel 	 := FWMSEXCEL():NEW()  

dAntF 	:= AllTrim(DTOS(mv_par01-1))
cPathArq:= AllTrim(mv_par03)   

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

OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DIRETORIA'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'AREA'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'LOCAL'			  				 		,1 ,1) 

OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'COD_TURNO'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DESC_TURNO'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'ESCALA'			 				 		,1 ,1) 

OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'COD_SINDICATO'  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DESC_SIND'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'NOME'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DATA ADMISSAO'	   						,1 ,1)
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DATA DEMISSAO'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DATA '			   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'CODIGO EVENTO'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DESCRICAO EVENTO' 						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'HORAS DIA'		   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'HORAS CREDITO'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'HORAS DEBITO'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO ANTERIOR'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO MES' 		   						,1 ,1) 


/*////////////////////////////////////////////////*/
//   CARREGANDO AS INFORMACOES DE BANCO DE HORAS  //
//            ANATILICO - FUNCIONARIOS            //
/*////////////////////////////////////////////////*/

cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SRA.RA_DEMISSA = ' ' "
If nBaix__ == 2
	cQuery_ += " AND SPI.PI_STATUS = ' ' "
EndIf
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
cQuery_ += " AND SPI.PI_DATA >= '" + dDtaIni_ + "' " 
cQuery_ += " AND SPI.PI_DATA <= '" + dDtaFim_ + "' " 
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
			nCre__ := SomaHoras(nCre__,ARQTRB->PI_QUANT)
		ElseIf ARQTRB->P9_TIPOCOD == "2"
			nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANT)	
			nDeb__ := SomaHoras(nDeb__,ARQTRB->PI_QUANT)		
		EndIf   
		
	Else
		
		If nxn > 0 	
			aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", 0, nCre__, nDeb__,cTurn__, cDscT__, cEscl__, cDir__, cArea_, cLocal_ })	
		    nSld__ := 0  
			nCre__ := 0 
			nDeb__ := 0 
		 EndIf
                
		If ARQTRB->P9_TIPOCOD == "1"
			nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
			nCre__ := SomaHoras(nCre__,ARQTRB->PI_QUANT)
		ElseIf ARQTRB->P9_TIPOCOD == "2"
			nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANT)	
			nDeb__ := SomaHoras(nDeb__,ARQTRB->PI_QUANT)	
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
	nHrx	:= ARQTRB->PI_QUANT  
	cDtaBH_ := ARQTRB->PI_DATA   
	cTurn__ := ARQTRB->RA_TNOTRAB
	cDscT__ := UPPER(AllTrim(GetAdvFVal( "SR6", "R6_DESC" , XFILIAL("SR6") + cTurn__ )))
	cEscl__ := getAdvFVal("SR6","R6_XESCVT",xFilial("SR6")+cTurn__,1,"1")    
	cDir__  := ARQTRB->RA_XDIRETO  

	
	If AllTrim(ARQTRB->RA_XAREA) == "1"
		cArea_	:= "RH"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "2"
		cArea_	:= "OPE"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "3"
		cArea_	:= "PLAN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "4"
		cArea_	:= "TEC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "5"
		cArea_	:= "DIR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "6"
		cArea_	:= "QUALI"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "7"
		cArea_	:= "TREINA"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "8"
		cArea_	:= "APREN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "9"
		cArea_	:= "FIN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "10"
		cArea_	:= "CAC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "11"
		cArea_	:= "MASSO"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "12"
		cArea_	:= "DESENV"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "13"
		cArea_	:= "COMERC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "14"
		cArea_	:= "ESTAG"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "15"
		cArea_	:= "COMPR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "16"
		cArea_	:= "JUR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "17"
		cArea_	:= "ACE"
	Endif

	//LOCAL - 1=7 de Abril;2=Bom Retiro;3=Home;4=Ipanema;5=Libero                                                                             
	cLocal_ := ""
	If ARQTRB->RA_XLOCAL == "1"
		cLocal_ := "7 DE ABRIL"
	ElseIf ARQTRB->RA_XLOCAL == "2"
		cLocal_ := "BOM RETIRO"
	ElseIf ARQTRB->RA_XLOCAL == "3"
		cLocal_ := "HOME"
	ElseIf ARQTRB->RA_XLOCAL == "4"
		cLocal_ := "IPANEMA"
	ElseIf ARQTRB->RA_XLOCAL == "5"
		cLocal_ := "LIBERO"
	EndIf

	If cEscl__ == "3" //(7 x 1) De Segunda a Sabado
		cEscl__	:= "7x1"
	ElseIf cEscl__ == "2" //(6 x 2) De Segunda a Sabado
		cEscl__	:= "6x1"
	Else
		//De Segunda a Sexta Feira
		cEscl__	:= "5x2"		
	EndIf
                       		
	
	aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, 0,nSalx,cCFucx,"",0,cSind,cDtaBH_,cPdx,cDscx, nHrx,0,0,cTurn__, cDscT__, cEscl__, cDir__, cArea_, cLocal_ })	
				
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

//APENAS GARANTINDO A GRAVACAO DO ULTIMO FUNCIONARIO
aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", 0, nCre__, nDeb__,cTurn__, cDscT__, cEscl__, cDir__, cArea_, cLocal_ })	
nSld__ := 0  
nCre__ := 0 
nDeb__ := 0 

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

If Len(aSld__) > 0

	fCarSldA()
 
	For xnx := 1 To Len(aSld__)  
	   
	    If !Empty(aSld__[xnx,1])
	   	
			nHrsW__	:= ""
			cSldAw__:= ""
			cSldw__ := ""
			cCre__	:= ""
			cDeb__	:= ""

			cSld__		:= ""
			cSld__ 		:= aSld__[xnx,08] //StrTran(AllTrim(Str(aSld__[xnx,8])),".",":")    
			
			cSldA__		:= ""                                              
			cSldA__		:= aSld__[xnx,12] //StrTran(AllTrim(Str(aSld__[xnx,12])),".",":")    
			
			nHrs__	 	:= 0
			nHrs__	 	:= aSld__[xnx,17] //StrTran(AllTrim(Str(aSld__[xnx,17])),".",":")  

			nCre__ 		:= 0   
			nCre__ 		:= aSld__[xnx,18]

			nDeb__ 		:= 0   
			nDeb__ 		:= aSld__[xnx,19]

			If Len(AllTrim(Transform(cSld__,"@R 999.99"))) >= 5
				cSldw__	:= AllTrim(StrTran(Transform(cSld__,"@R 999.99"),".",":")) //+ ":00"
			Else
				cSldw__	:= "0" + AllTrim(StrTran(Transform(cSld__,"@R 999.99"),".",":")) //+ ":00"
			EndIf

			If Len(AllTrim(Transform(cSldA__,"@R 999.99"))) >= 5
				cSldAw__	:= AllTrim(StrTran(Transform(cSldA__,"@R 999.99"),".",":")) //+ ":00"
			Else
				cSldAw__	:= "0" + AllTrim(StrTran(Transform(cSldA__,"@R 999.99"),".",":")) //+ ":00"
			EndIf

			If Len(AllTrim(Transform(nHrs__,"@R 99.99"))) > 4
				nHrsW__	:= AllTrim(StrTran(Transform(nHrs__,"@R 99.99"),".",":")) //+ ":00"
			Else
				nHrsW__	:= "0" + AllTrim(StrTran(Transform(nHrs__,"@R 99.99"),".",":")) //+ ":00"
			EndIf

			If Len(AllTrim(Transform(nCre__,"@R 999.99"))) > 5
				cCre__	:= AllTrim(StrTran(Transform(nCre__,"@R 999.99"),".",":")) //+ ":00"
			Else
				cCre__	:= "0" + AllTrim(StrTran(Transform(nCre__,"@R 999.99"),".",":")) //+ ":00"
			EndIf

			//If Len(AllTrim(Transform(nDeb__,"@R 999.99"))) > 5
				cDeb__	:= "-" + AllTrim(StrTran(Transform(nDeb__,"@R 999.99"),".",":")) //+ ":00"
			//Else
			//	cDeb__	:= "-" + AllTrim(StrTran(Transform(nDeb__,"@R 999.99"),".",":")) //+ ":00"
			//EndIf
			
			
		
			oExcel:ADDROW		("BH - FUNCIONARIOS", "BANCO_DE_HORAS",{aSld__[xnx,1],;
																aSld__[xnx,2],; 
															    aSld__[xnx,5],;
															    aSld__[xnx,10],;
															    POSICIONE("SRJ",1,XFILIAL("SRJ") + AllTrim(aSld__[xnx,10]),"RJ_DESC"),;
															 	aSld__[xnx,3],;  
															 	POSICIONE("CTT",1,XFILIAL("CTT") + AllTrim(aSld__[xnx,3]),"CTT_DESC01"),;
																aSld__[xnx,23],;
																aSld__[xnx,24],;
																aSld__[xnx,25],;
                                                                aSld__[xnx,20],;
													            aSld__[xnx,21],;
															    aSld__[xnx,22],;
															 	aSld__[xnx,13],;
															 	POSICIONE("RCE",1,XFILIAL("RCE") + AllTrim(aSld__[xnx,13]),"RCE_DESCRI"),;
															 	aSld__[xnx,4],;
															 	StoD(aSld__[xnx,6]),;
															 	If (empty(aSld__[xnx,7]),"//",StoD(aSld__[xnx,7])),;  
															 	If (empty(aSld__[xnx,14]),"//",StoD(aSld__[xnx,14])),;
															 	aSld__[xnx,15],;
															 	aSld__[xnx,16],;
															 	nHrsW__,; 	//aSld__[xnx,17],;
																cCre__,;
																cDeb__,;
															 	cSldAw__,;
															 	cSldw__})	
		
		EndIf
	
	Next
	
EndIf	

/*///////////////////////////////////*/
//   GRAVANDO AS INFORMACOES NO XML  //
/*///////////////////////////////////*/
Aviso("Concluido","Arquivo Gerado no Diretorio " + cPathArq,{"OK"}) 

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )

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
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SRA.RA_DEMISSA = ' ' "
If nBaix__ == 2
	cQuery_ += " AND SPI.PI_STATUS = ' ' "
EndIf
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
cQuery_ += " AND SPI.PI_DATA < '" + dAntF + "' " 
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
    
	If xxn > 0
	    nPosBh__ := 0 		     
		If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] + x[15] == cFilx + cMatx + "999" })) > 0  	
			aSld__[nPosBh__,12] := nSld__
		EndIf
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

Static Function fGer2X_()

           
Local cFilx		:= ""
Local cMatx		:= ""
Local cCCx		:= ""
Local cNomex	:= ""
Local cAdmx		:= ""
Local cDemx		:= ""
Local cCpfx   	:= ""
Local nSalx		:= 0
Local nRet 		:= 0 
Local cCFucx	:= ""
Local cChv		:= "" 
Local cSldA__	:= ""
Local cSind		:= ""  
Local cPdx		:= ""
Local cDscx		:= "" 
Local nHrsW__	:= ""
Local cSldAw__  := ""
Local cSldw__   := ""
Local cCre__	:= ""
Local cDeb__	:= ""
Local cTurn__	:= ""
Local cDscT__	:= ""
Local cEscl__	:= ""
Local cDir__    := ""
Local cArea_	:= ""
Local cLocal_   := ""
local cTxt__	:= ""
Local cDtaBH_	
Local nHrx		:= 0   
Local nxn		:= 0 
Local xnx		:= 0
Local nHrs__	:= 0
Local nCre__	:= 0 
Local nDeb__	:= 0 

Private nSld__  := 0
Private cQuery_ 
Private cPathArq 
Private cFilDe
Private cFilAte
Private cMatDe
Private cMatAte 
Private dAntF 
Private dDtaIni_ := AllTrim(DTOS(mv_par01))
Private dDtaFim_ := AllTrim(DTOS(mv_par02)) 
Private nBaix__	 := mv_par05
Private aSld__	:= {}
Private aExce__	 := {}

dAntF 	:= AllTrim(DTOS(mv_par01-1))
cPathArq:= AllTrim(mv_par03)   

	//TRATAMENTO PARA CRIACAO DO ARQUIVO//
	fErase(cPathArq)

	If At(".",Alltrim(cPathArq)) > 0 
		cPathArq := Substr(cPathArq,1,At(".",Alltrim(cPathArq))) + "TXT"
	Else
		cPathArq := AllTrim(cPathArq) + ".TXT"
	EndIF  
		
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

	cTxt__	:= ""
	cTxt__	+= "£FILIAL"
	cTxt__	+= "£MATRICULA"
	cTxt__	+= "£CPF"
	cTxt__	+= "£COD_FUNCAO"
	cTxt__	+= "£DSC_FUNCAO"
	cTxt__	+= "£COD_CC"
	cTxt__	+= "£DSC_FUNCAO"
	cTxt__	+= "£DIRETORIA"
	cTxt__	+= "£AREA"
	cTxt__	+= "£LOCAL"
	cTxt__	+= "£COD_TURNO"
	cTxt__	+= "£DSC_TURNO"
	cTxt__	+= "£ESCALA"
	cTxt__	+= "£COD_SINDICATO"
	cTxt__	+= "£DSC_SINDICATO"
	cTxt__	+= "£NOME"
	cTxt__	+= "£DTA_ADMISSAO"
	cTxt__	+= "£DTA_DEMISSAO"
	cTxt__	+= "£DATA"
	cTxt__	+= "£COD_EVENTO"
	cTxt__	+= "£DSC_EVENTO"
	cTxt__	+= "£HORAS_DIA"
	cTxt__	+= "£HORAS_CREDITO"
	cTxt__	+= "£HORAS_DEBITO"
	cTxt__	+= "£SALDO_ANTERIOR"
	cTxt__	+= "£SALDO_MES"
	fWrite(nHandle,cTxt__+Chr(13)+chr(10))

	
cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SRA.RA_DEMISSA = ' ' "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
cQuery_ += " AND SPI.PI_DATA >= '" + dDtaIni_ + "' " 
cQuery_ += " AND SPI.PI_DATA <= '" + dDtaFim_ + "' " 
If nBaix__ == 2
	cQuery_ += " AND SPI.PI_STATUS = ' ' "
EndIf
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
			nCre__ := SomaHoras(nCre__,ARQTRB->PI_QUANT)
		ElseIf ARQTRB->P9_TIPOCOD == "2"
			nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANT)	
			nDeb__ := SomaHoras(nDeb__,ARQTRB->PI_QUANT)		
		EndIf   
		
	Else
		
		If nxn > 0 	
			aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", 0, nCre__, nDeb__,cTurn__, cDscT__, cEscl__, cDir__, cArea_, cLocal_ })	
		    nSld__ := 0  
			nCre__ := 0 
			nDeb__ := 0 
		 EndIf
                
		If ARQTRB->P9_TIPOCOD == "1"
			nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
			nCre__ := SomaHoras(nCre__,ARQTRB->PI_QUANT)
		ElseIf ARQTRB->P9_TIPOCOD == "2"
			nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANT)	
			nDeb__ := SomaHoras(nDeb__,ARQTRB->PI_QUANT)	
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
	nHrx	:= ARQTRB->PI_QUANT  
	cDtaBH_ := ARQTRB->PI_DATA   
	cTurn__ := ARQTRB->RA_TNOTRAB
	cDscT__ := UPPER(AllTrim(GetAdvFVal( "SR6", "R6_DESC" , XFILIAL("SR6") + cTurn__ )))
	cEscl__ := getAdvFVal("SR6","R6_XESCVT",xFilial("SR6")+cTurn__,1,"1")    
	cDir__  := ARQTRB->RA_XDIRETO  

	
	If AllTrim(ARQTRB->RA_XAREA) == "1"
		cArea_	:= "RH"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "2"
		cArea_	:= "OPE"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "3"
		cArea_	:= "PLAN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "4"
		cArea_	:= "TEC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "5"
		cArea_	:= "DIR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "6"
		cArea_	:= "QUALI"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "7"
		cArea_	:= "TREINA"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "8"
		cArea_	:= "APREN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "9"
		cArea_	:= "FIN"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "10"
		cArea_	:= "CAC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "11"
		cArea_	:= "MASSO"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "12"
		cArea_	:= "DESENV"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "13"
		cArea_	:= "COMERC"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "14"
		cArea_	:= "ESTAG"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "15"
		cArea_	:= "COMPR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "16"
		cArea_	:= "JUR"
	ElseIf AllTrim(ARQTRB->RA_XAREA)  == "17"
		cArea_	:= "ACE"
	Endif

	//LOCAL - 1=7 de Abril;2=Bom Retiro;3=Home;4=Ipanema;5=Libero                                                                             
	cLocal_ := ""
	If ARQTRB->RA_XLOCAL == "1"
		cLocal_ := "7 DE ABRIL"
	ElseIf ARQTRB->RA_XLOCAL == "2"
		cLocal_ := "BOM RETIRO"
	ElseIf ARQTRB->RA_XLOCAL == "3"
		cLocal_ := "HOME"
	ElseIf ARQTRB->RA_XLOCAL == "4"
		cLocal_ := "IPANEMA"
	ElseIf ARQTRB->RA_XLOCAL == "5"
		cLocal_ := "LIBERO"
	EndIf

	If cEscl__ == "3" //(7 x 1) De Segunda a Sabado
		cEscl__	:= "7x1"
	ElseIf cEscl__ == "2" //(6 x 2) De Segunda a Sabado
		cEscl__	:= "6x1"
	Else
		//De Segunda a Sexta Feira
		cEscl__	:= "5x2"		
	EndIf
                       		
	
	aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, 0,nSalx,cCFucx,"",0,cSind,cDtaBH_,cPdx,cDscx, nHrx,0,0,cTurn__, cDscT__, cEscl__, cDir__, cArea_, cLocal_ })	
				
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

//APENAS GARANTINDO A GRAVACAO DO ULTIMO FUNCIONARIO
aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", 0, nCre__, nDeb__,cTurn__, cDscT__, cEscl__, cDir__, cArea_, cLocal_ })	
nSld__ := 0  
nCre__ := 0 
nDeb__ := 0 

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

If Len(aSld__) > 0

	fCarSldA()
 
	For xnx := 1 To Len(aSld__)  
	   
	    If !Empty(aSld__[xnx,1])
	   	
			nHrsW__	:= ""
			cSldAw__:= ""
			cSldw__ := ""
			cCre__	:= ""
			cDeb__	:= ""

			cSld__		:= ""
			cSld__ 		:= aSld__[xnx,08] //StrTran(AllTrim(Str(aSld__[xnx,8])),".",":")    
			
			cSldA__		:= ""                                              
			cSldA__		:= aSld__[xnx,12] //StrTran(AllTrim(Str(aSld__[xnx,12])),".",":")    
			
			nHrs__	 	:= 0
			nHrs__	 	:= aSld__[xnx,17] //StrTran(AllTrim(Str(aSld__[xnx,17])),".",":")  

			nCre__ 		:= 0   
			nCre__ 		:= aSld__[xnx,18]

			nDeb__ 		:= 0   
			nDeb__ 		:= aSld__[xnx,19]

			If Len(AllTrim(Transform(cSld__,"@R 999.99"))) >= 5
				cSldw__	:= AllTrim(StrTran(Transform(cSld__,"@R 999.99"),".",":")) //+ ":00"
			Else
				cSldw__	:= "0" + AllTrim(StrTran(Transform(cSld__,"@R 999.99"),".",":")) //+ ":00"
			EndIf

			If Len(AllTrim(Transform(cSldA__,"@R 999.99"))) >= 5
				cSldAw__	:= AllTrim(StrTran(Transform(cSldA__,"@R 999.99"),".",":")) //+ ":00"
			Else
				cSldAw__	:= "0" + AllTrim(StrTran(Transform(cSldA__,"@R 999.99"),".",":")) //+ ":00"
			EndIf

			If Len(AllTrim(Transform(nHrs__,"@R 99.99"))) > 4
				nHrsW__	:= AllTrim(StrTran(Transform(nHrs__,"@R 99.99"),".",":")) //+ ":00"
			Else
				nHrsW__	:= "0" + AllTrim(StrTran(Transform(nHrs__,"@R 99.99"),".",":")) //+ ":00"
			EndIf

			If Len(AllTrim(Transform(nCre__,"@R 999.99"))) > 5
				cCre__	:= AllTrim(StrTran(Transform(nCre__,"@R 999.99"),".",":")) //+ ":00"
			Else
				cCre__	:= "0" + AllTrim(StrTran(Transform(nCre__,"@R 999.99"),".",":")) //+ ":00"
			EndIf

			//If Len(AllTrim(Transform(nDeb__,"@R 999.99"))) > 5
				cDeb__	:= "-" + AllTrim(StrTran(Transform(nDeb__,"@R 999.99"),".",":")) //+ ":00"
			//Else
			//	cDeb__	:= "-" + AllTrim(StrTran(Transform(nDeb__,"@R 999.99"),".",":")) //+ ":00"
			//EndIf
			
			
			cTxt__	:= ""
			cTxt__	:= aSld__[xnx,1] + "£"
			cTxt__	+= aSld__[xnx,2] + "£"
			cTxt__	+= aSld__[xnx,5] + "£"
			cTxt__	+= aSld__[xnx,10] + "£"
			cTxt__	+= POSICIONE("SRJ",1,XFILIAL("SRJ") + AllTrim(aSld__[xnx,10]),"RJ_DESC") + "£"
			cTxt__	+= aSld__[xnx,3] + "£"
			cTxt__	+= POSICIONE("CTT",1,XFILIAL("CTT") + AllTrim(aSld__[xnx,3]),"CTT_DESC01") + "£"
			cTxt__	+= aSld__[xnx,23] + "£"
			cTxt__	+= aSld__[xnx,24] + "£"
			cTxt__	+= aSld__[xnx,25] + "£"
            cTxt__	+= aSld__[xnx,20] + "£"
			cTxt__	+= aSld__[xnx,21] + "£"
			cTxt__	+= aSld__[xnx,22] + "£"
			cTxt__	+= aSld__[xnx,13] + "£"
			cTxt__	+= POSICIONE("RCE",1,XFILIAL("RCE") + AllTrim(aSld__[xnx,13]),"RCE_DESCRI") + "£"
			cTxt__	+= aSld__[xnx,4] + "£"
			cTxt__	+= DtoC(StoD(aSld__[xnx,6])) + "£"
			cTxt__	+= If (empty(aSld__[xnx,7]),"//",DtoC(StoD(aSld__[xnx,7])))  + "£"
			cTxt__	+= If (empty(aSld__[xnx,14]),"//",DtoC(StoD(aSld__[xnx,14]))) + "£"
			cTxt__	+= aSld__[xnx,15] + "£"
			cTxt__	+= aSld__[xnx,16] + "£"
			cTxt__	+= nHrsW__ + "£"
			cTxt__	+= cCre__ + "£"
			cTxt__	+= cDeb__ + "£"
			cTxt__	+= cSldAw__ + "£"
			cTxt__	+= cSldw__ + "£"
			fWrite(nHandle,cTxt__+Chr(13)+chr(10))
		
		EndIf
	
	Next
	
EndIf	

Aviso("Concluido","Arquivo Gerado no Diretorio " + cPathArq,{"OK"}) 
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
