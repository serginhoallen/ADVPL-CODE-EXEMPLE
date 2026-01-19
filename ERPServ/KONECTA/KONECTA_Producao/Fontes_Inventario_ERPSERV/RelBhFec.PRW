#include "rwmake.ch"     
#include "topconn.ch"

User Function RelBhFec()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("44OPonBH"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("Geracao de Arquivo - GESTAO PONTO ELETRONICO") 

aAdd(aRegs,{cPerg,"01","Data Inicial:","","","mv_ch1","D",008,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Final  :","","","mv_ch2","D",008,0,0,"G","","mv_par02","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
//aAdd(aRegs,{cPerg,"03","Nome Arquivo:","","","mv_ch3","C",060,0,0,"G","naovazio","mv_par03","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})

AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Geracao de Relatório - Fechamento Banco de Horas" ) ) 
AADD(aSays,OemToAnsi("Importante: Esta rotina só será gerada em Arquivo .XML" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
		Processa({|lEnd| fGerY__(),"Gerando Arquivo ... "})
Endif



Return Nil

Static Function fGerY__()
           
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
Local cSind		:= ""  
Local cPdx		:= ""
Local cDscx		:= ""  
Local cDtaBH_	
Local nHrx		:= 0   
Local nxn		:= 0 
Local xnx		:= 0 

Private nSld__  := 0
Private nCred_	:= 0
Private nCred2_	:= 0
Private nDebi_	:= 0
Private nHrsMs_ := 0 
Private cDir__	:= ""
Private cArea_	:= ""
Private cPd_	:= ""
Private cDPd_	:= ""
Private cQuery_ 
Private cPathArq 
Private cFilDe
Private cFilAte
Private cMatDe
Private cMatAte 
Private dAntF 
Private lFez_	:= .T.
Private dDtaIni_ := AllTrim(DTOS(mv_par01))
Private dDtaFim_ := AllTrim(DTOS(mv_par02)) 
Private aSld__	:= {}
Private aExce__	 := {}
Private oExcel 	 := FWMSEXCEL():NEW()  

dAntF 	:= AllTrim(DTOS(mv_par01-1))
cPathArq:= "C:\TEMP\FEC_BH.XML"

//TRATAMENTO PARA CRIACAO DO ARQUIVO//
fErase(cPathArq)

OEXCEL:ADDWORKSHEET	("FECHAMENTO BH") 
OEXCEL:ADDTABLE 	("FECHAMENTO BH", "BANCO_DE_HORAS")   
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'FILIAL'		  				 			,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'MATRICULA'		  						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'CHAVE'			  						,1 ,1) 

OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'COD VERBA'		  						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DESC VERBA'		  						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'TIPO'			  						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'HORAS'			  						,1 ,1) 

OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'CPF'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'AREA'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DIRETORIA'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'COD_FUNCAO'		  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DESC_FUNCAO'	 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'COD_CC'			  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DESC_CC'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'COD_SINDICATO'  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DESC_SIND'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'NOME'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'SALARIO CADASTRAL' 						,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'HORA MES CADASTRAL' 					,1 ,1) 
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DATA ADMISSAO'	   						,1 ,1)
OEXCEL:ADDCOLUMN	("FECHAMENTO BH", "BANCO_DE_HORAS",'DATA DEMISSAO'	   						,1 ,1)  


/*////////////////////////////////////////////////*/
//   CARREGANDO AS INFORMACOES DE BANCO DE HORAS  //
//            ANATILICO - FUNCIONARIOS            //
/*////////////////////////////////////////////////*/

cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
//cQuery_ += " AND SRA.RA_DEMISSA = '' "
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
			nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
		ElseIf ARQTRB->P9_TIPOCOD == "2"
			nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANT)		
		EndIf   
		
	Else
		
		If nxn > 0 	
			aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", nHrsMs_, cDir__, cArea_ })		
		    nSld__ := 0  
		 EndIf
                
		If ARQTRB->P9_TIPOCOD == "1"
			nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
		ElseIf ARQTRB->P9_TIPOCOD == "2"
			nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANT)		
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
	cCdT__	:= ARQTRB->RA_TNOTRAB
	cDsT__	:= "ARQTRB->R6_DESC"
	nHrsMs_ := ARQTRB->RA_HRSMES
	cDir__	:= ARQTRB->RA_XDIRETO
	cArea_	:= ARQTRB->RA_XAREA //1=RH;2=OPE;3=PLAN;4=TEC;5=DIR;6=QUALI;7=TREINA;8=APREN;9=FIN;10=CAC;11=MASSO;12=DESENV;13=COMERC;14=ESTAG;15=COMPR;16=JUR;17=ACE
	
	//aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, 0,nSalx,cCFucx,"",0,cSind,cDtaBH_,cPdx,cDscx, nHrx,cCdT__,cDsT__ })	
				
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

//APENAS GARANTINDO A GRAVACAO DO ULTIMO FUNCIONARIO
aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", nHrsMs_, cDir__, cArea_ })
nSld__ := 0  

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

If Len(aSld__) > 0
 
	For xnx := 1 To Len(aSld__)  
	   
		nHrs__	:= 0 
		lFez_	:= .T.
		cArea_  := ""
		cPd_	:= ""
		cDPd_	:= ""

		If AllTrim(aSld__[xnx,19]) == "1"
			cArea_  := "RH"
		ElseIf AllTrim(aSld__[xnx,19]) == "2"
			cArea_  := "OPE"
		ElseIf AllTrim(aSld__[xnx,19]) == "3"
			cArea_  := "PLAN"
		ElseIf AllTrim(aSld__[xnx,19]) == "4"
			cArea_  := "TEC"
		ElseIf AllTrim(aSld__[xnx,19]) == "5"
			cArea_  := "DIR"
		ElseIf AllTrim(aSld__[xnx,19]) == "6"
			cArea_  := "QUALI"
		ElseIf AllTrim(aSld__[xnx,19]) == "7"
			cArea_  := "TREINA"
		ElseIf AllTrim(aSld__[xnx,19]) == "8"
			cArea_  := "APREN"
		ElseIf AllTrim(aSld__[xnx,19]) == "9"
			cArea_  := "FIN"
		ElseIf AllTrim(aSld__[xnx,19]) == "10"
			cArea_  := "CAC"
		ElseIf AllTrim(aSld__[xnx,19]) == "11"
			cArea_  := "MASSO"
		ElseIf AllTrim(aSld__[xnx,19]) == "12"
			cArea_  := "DESENV"
		ElseIf AllTrim(aSld__[xnx,19]) == "13"
			cArea_  := "COMERC"
		ElseIf AllTrim(aSld__[xnx,19]) == "14"
			cArea_  := "ESTAG"
		ElseIf AllTrim(aSld__[xnx,19]) == "15"
			cArea_  := "COMPR"
		ElseIf AllTrim(aSld__[xnx,19]) == "16"
			cArea_  := "JUR"
		ElseIf AllTrim(aSld__[xnx,19]) == "17"
			cArea_  := "ACE"
		EndIf

	    If !Empty(aSld__[xnx,1]) .And. aSld__[xnx,15] == "999" .And. aSld__[xnx,8] <> 0

			If aSld__[xnx,8] > 0 
				If AllTrim(aSld__[xnx,13]) $ "01/02/03" //PERCENTUAL HE 50%
					nHrs__  := fConvHr(aSld__[xnx,8],'D')
					
					cPd_	:= "556"
					cDPd_	:= "BANCO DE HORAS 50%"

				ElseIf AllTrim(aSld__[xnx,13]) $ "10/11" //PERCENTUAL HE 75%
					nHrs__ := fConvHr(aSld__[xnx,8],'D')
					
					cPd_	:= "557"
					cDPd_	:= "BANCO DE HORAS 75%"
				EndIf
			EndIf

			If aSld__[xnx,8] < 0 
				nHrs__  := fConvHr(aSld__[xnx,8]*-1,'D')	
				
				cPd_	:= "554"
				cDPd_	:= "SALDO NEGATIVO BH."			
			EndIf
			
		
			oExcel:ADDROW		("FECHAMENTO BH", "BANCO_DE_HORAS",{aSld__[xnx,1],;
																aSld__[xnx,2],; 
																aSld__[xnx,1] + aSld__[xnx,2],;
																cPd_,;
																cDPd_,;
																"H",;
																nHrs__,;
															    aSld__[xnx,5],;
																cArea_,;
																aSld__[xnx,18],;
															    aSld__[xnx,10],;
															    POSICIONE("SRJ",1,XFILIAL("SRJ") + AllTrim(aSld__[xnx,10]),"RJ_DESC"),;
															 	aSld__[xnx,3],;  
															 	POSICIONE("CTT",1,XFILIAL("CTT") + AllTrim(aSld__[xnx,3]),"CTT_DESC01"),;
															 	aSld__[xnx,13],;
															 	POSICIONE("RCE",1,XFILIAL("RCE") + AllTrim(aSld__[xnx,13]),"RCE_DESCRI"),;
															 	aSld__[xnx,4],;
																aSld__[xnx,9],;
																aSld__[xnx,17],;
															 	If (empty(aSld__[xnx,6]),"//",StoD(aSld__[xnx,6])),;  
															 	If (empty(aSld__[xnx,7]),"//",StoD(aSld__[xnx,7]))})	
		
		EndIf
	
	Next
	
EndIf	

/*///////////////////////////////////*/
//   GRAVANDO AS INFORMACOES NO XML  //
/*///////////////////////////////////*/
If lFez_
	Aviso("Gerado","Arquivo Gerado no Diretorio " + cPathArq,{"OK"}) 
EndIf

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )

Aviso("Concluido","Rotina concluida !",{"OK"}) 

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
