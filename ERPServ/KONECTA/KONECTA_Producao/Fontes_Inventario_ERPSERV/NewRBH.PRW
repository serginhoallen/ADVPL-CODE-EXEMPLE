#include "rwmake.ch"     
#include "topconn.ch"

User Function NewRBH()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("W1Relbhhrs"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""
Private aDTb_	  := {}

cCadastro := OemToAnsi("Geracao de Arquivo - GESTAO PONTO ELETRONICO") 

aAdd(aRegs,{cPerg,"01","Data Inicial:","","","mv_ch1","D",008,0,0,"G","naovazio","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Final  :","","","mv_ch2","D",008,0,0,"G","naovazio","mv_par02","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})

aAdd(aRegs,{cPerg,"03","Per 1 Dt Ini:","","","mv_ch3","D",008,0,0,"G","","mv_par03","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Per 1 Dt Fim:","","","mv_ch4","D",008,0,0,"G","","mv_par04","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"05","Per 2 Dt Ini:","","","mv_ch5","D",008,0,0,"G","","mv_par05","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"06","Per 2 Dt Fim:","","","mv_ch6","D",008,0,0,"G","","mv_par06","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"07","Per 3 Dt Ini:","","","mv_ch7","D",008,0,0,"G","","mv_par07","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"08","Per 3 Dt Fim:","","","mv_ch8","D",008,0,0,"G","","mv_par08","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"09","Per 4 Dt Ini:","","","mv_ch9","D",008,0,0,"G","","mv_par09","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"10","Per 4 Dt Fim:","","","mv_cha","D",008,0,0,"G","","mv_par10","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"11","Per 5 Dt Ini:","","","mv_chb","D",008,0,0,"G","","mv_par11","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"12","Per 5 Dt Fim:","","","mv_chc","D",008,0,0,"G","","mv_par12","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"13","Per 6 Dt Ini:","","","mv_chd","D",008,0,0,"G","","mv_par13","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"14","Per 6 Dt Fim:","","","mv_che","D",008,0,0,"G","","mv_par14","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})

aAdd(aRegs,{cPerg,"15","Per 7 Dt Ini:","","","mv_chd","D",008,0,0,"G","","mv_par15","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"16","Per 7 Dt Fim:","","","mv_che","D",008,0,0,"G","","mv_par16","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"17","Per 8 Dt Ini:","","","mv_chd","D",008,0,0,"G","","mv_par17","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"18","Per 8 Dt Fim:","","","mv_che","D",008,0,0,"G","","mv_par18","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})


aAdd(aRegs,{cPerg,"19","Dias Uteis:","","","mv_chf","C",002,0,0,"G","naovazio","mv_par19","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"20","Dias DSR:","","","mv_chf","C",002,0,0,"G","naovazio","mv_par20","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})

aAdd(aRegs,{cPerg,"21","Nome Arquivo:","","","mv_chf","C",060,0,0,"G","naovazio","mv_par21","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})

AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Geracao de Relatório - GESTAO PONTO ELETRONICO" ) ) 
AADD(aSays,OemToAnsi("Importante: Esta rotina só será gerada em Arquivo .XML" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
		Processa({|lEnd| fGerX__(),"Gerando Arquivo ... "})
Endif



Return Nil

Static Function fGerX__()

Private cQuery_ 
Private cPathArq 
Private cFilDe
Private cFilAte
Private cMatDe
Private cMatAte 
Private cDscFil  := "" 
Private cChv	 := ""
Private cFilx	 := ""
Private cMatx	 := ""
Private cCCx	 := ""
Private cNomex	 := ""
Private cAdmx	 := ""
Private cDemx	 := "" 
Private cCpfx	 := ""  
Private cSld__	 := ""    
Private cCFucx	 := ""
Private cCodSin  := ""
Private nHrsMes	 := 0  
Private	cSld1	 := ""
Private	cSld2	 := ""
Private	cSld3	 := ""
Private	cSld4	 := ""
Private	cSld5	 := ""
Private	cSld6	 := ""
Private	cSld7	 := ""
Private nSld__	 := 0    
Private nHrs__	 := 0
Private nValBH_	 := 0   
Private nSalx	 := 0
Private nPosBh__ := 0    
Private nVlr1	 := 0 
Private nVlr2	 := 0 
Private nVlr3	 := 0 
Private nVlr4	 := 0 
Private nVlr5	 := 0 
Private nVlr6	 := 0       
Private nVlr7	 := 0       
Private nVlr8	 := 0       
Private dDtaIni_ := AllTrim(DTOS(mv_par01))
Private dDtaFim_ := AllTrim(DTOS(mv_par02))
Private d1PerI   := AllTrim(DTOS(mv_par03))
Private d1PerF   := AllTrim(DTOS(mv_par04))
Private d2PerI   := AllTrim(DTOS(mv_par05))
Private d2PerF   := AllTrim(DTOS(mv_par06))
Private d3PerI   := AllTrim(DTOS(mv_par07))
Private d3PerF   := AllTrim(DTOS(mv_par08))
Private d4PerI   := AllTrim(DTOS(mv_par09))
Private d4PerF   := AllTrim(DTOS(mv_par10))
Private d5PerI   := AllTrim(DTOS(mv_par11))
Private d5PerF   := AllTrim(DTOS(mv_par12))
Private d6PerI   := AllTrim(DTOS(mv_par13))
Private d6PerF   := AllTrim(DTOS(mv_par14))

Private d7PerI   := AllTrim(DTOS(mv_par15))
Private d7PerF   := AllTrim(DTOS(mv_par16))
Private d8PerI   := AllTrim(DTOS(mv_par17))
Private d8PerF   := AllTrim(DTOS(mv_par18))  

Private nDUt	 := AllTrim(mv_par19)
Private nDDsr	 := AllTrim(mv_par20)  
Private nPerc	 := 0  
Private cPerc_	 := ""
Private nVlDsr	 := 0

Private nPer__	 := 0
Private dDtaPI	 := CTOD("//")	
Private dDtaPF	 := CTOD("//")
Private aSld__	 := {} 
Private aEmp__	 := {}  
Private aPer__	 := {} 
Private oExcel 	 := FWMSEXCEL():NEW() 

If (dDtaFim_ < dDtaIni_) .Or. (dDtaIni_ > dDtaFim_) .Or. Empty(dDtaIni_) .Or. Empty(dDtaFim_)  .Or. Empty(nDUt) .or. Empty(nDDsr)
	MsgAlert("Preenchimento incorreto do periodo ou Regra DSR invalida !")
	Return
EndIf 

nDUt	 := Val(nDUt)
nDDsr	 := Val(nDDsr)
cPathArq := AllTrim(mv_par21)   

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
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'COD_SINDICATO'	  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DESC_SINDICATO'	 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'NOME'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALARIO'		  						,1 ,1)  
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'HORAS MES'		  						,1 ,1)  
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DATA ADMISSAO'	   						,1 ,1)

//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO SEMANA 1'	   						,1 ,1)   
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO SEMANA 2'	   						,1 ,1)   
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO SEMANA 3'	   						,1 ,1)   
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO SEMANA 4'	   						,1 ,1)   
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO SEMANA 5'	   						,1 ,1)
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DIA -1'			   						,1 ,1)
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO MES ANT'	   						,1 ,1)    

OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO ATUAL'	   						,1 ,1)    

//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO 1 PERIODO'  						,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'VALOR SALDO 1 PERIODO'					,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO 2 PERIODO'  						,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'VALOR SALDO 2 PERIODO'					,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO 3 PERIODO'  						,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'VALOR SALDO 3 PERIODO'					,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO 4 PERIODO'  						,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'VALOR SALDO 4 PERIODO'					,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO 5 PERIODO'  						,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'VALOR SALDO 5 PERIODO'					,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO 6 PERIODO'  						,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'VALOR SALDO 6 PERIODO'					,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO 7 PERIODO'  						,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'VALOR SALDO 7 PERIODO'					,1 ,1)
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO 8 PERIODO'  						,1 ,1)  
//OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'VALOR SALDO 8 PERIODO'					,1 ,1)
  
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'% VALORIZACAO'	   						,1 ,1)   
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DIAS UTEIS'		   						,1 ,1)   
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DIAS DSR'		   						,1 ,1)   
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'VALOR - DSR'	   						,1 ,1)    
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'VALOR - BH'		   						,1 ,1)   

/*
// CARREGANDO O SALDO ATUAL DO PERIODO INTEGRAL
*/                                                                        
MsAguarde({|lEnd| fSldAt__(@lEnd)},"Banco de Horas","Carregando Saldo Atual...",.T.)

/*
// CARREGANDO SALDO DO MES ANTERIOR
*/                                 
//MsAguarde({|lEnd| fSldMA__(@lEnd)},"Banco de Horas","Carregando Saldo Anterior...",.T.)

/*
// CARREGANDO SALDO DO DIA ANTERIOR
*/
//MsAguarde({|lEnd| fSldDAnt__(@lEnd)},"Banco de Horas","Carregando Saldo Dia Anterior...",.T.)  

/*
// INICIANDO O PROCESSO PARA CARREGAR OS MESES ANTERIORES
*/
If !Empty(d1PerI) .And. !Empty(d1PerF)
	If (d1PerF < d1PerI) .Or. (d1PerI > d1PerF)
		MsgAlert("Preenchimento incorreto das datas dos periodos !")
		Return
	Else
	    
	    nPer__	 := 21
		dDtaPI	 := d1PerI
		dDtaPF	 := d1PerF
		MsAguarde({|lEnd| fSldP__(@lEnd)},"Banco de Horas","Carregando Saldo Por Periodo...",.T.)
		
	EndIf 
EndIf 

If !Empty(d2PerI) .And. !Empty(d2PerF)
	If (d2PerF < d2PerI) .Or. (d2PerI > d2PerF)
		MsgAlert("Preenchimento incorreto das datas dos periodos !")
		Return
	Else
	    
   	    nPer__	 := 22
		dDtaPI	 := d2PerI
		dDtaPF	 := d2PerF
		MsAguarde({|lEnd| fSldP__(@lEnd)},"Banco de Horas","Carregando Saldo Por Periodo...",.T.)
		
	EndIf 
EndIf 

If !Empty(d3PerI) .And. !Empty(d3PerF)
	If (d3PerF < d3PerI) .Or. (d3PerI > d3PerF)
		MsgAlert("Preenchimento incorreto das datas dos periodos !")
		Return
	Else

	    nPer__	 := 23
		dDtaPI	 := d3PerI
		dDtaPF	 := d3PerF	    
		MsAguarde({|lEnd| fSldP__(@lEnd)},"Banco de Horas","Carregando Saldo Por Periodo...",.T.)
		
	EndIf 
EndIf  

If !Empty(d4PerI) .And. !Empty(d4PerF)
	If (d4PerF < d4PerI) .Or. (d4PerI > d4PerF)
		MsgAlert("Preenchimento incorreto das datas dos periodos !")
		Return
	Else
	                  
   	    nPer__	 := 24
		dDtaPI	 := d4PerI
		dDtaPF	 := d4PerF
		MsAguarde({|lEnd| fSldP__(@lEnd)},"Banco de Horas","Carregando Saldo Por Periodo...",.T.)
		
	EndIf 
EndIf 

If !Empty(d5PerI) .And. !Empty(d5PerF)
	If (d5PerF < d5PerI) .Or. (d5PerI > d5PerF)
		MsgAlert("Preenchimento incorreto das datas dos periodos !")
		Return
	Else
	                  
   	    nPer__	 := 25
		dDtaPI	 := d5PerI
		dDtaPF	 := d5PerF
		MsAguarde({|lEnd| fSldP__(@lEnd)},"Banco de Horas","Carregando Saldo Por Periodo...",.T.)
		
	EndIf 
EndIf

If !Empty(d6PerI) .And. !Empty(d6PerF)
	If (d6PerF < d6PerI) .Or. (d6PerI > d6PerF)
		MsgAlert("Preenchimento incorreto das datas dos periodos !")
		Return
	Else
	                  
   	    nPer__	 := 26
		dDtaPI	 := d6PerI
		dDtaPF	 := d6PerF
		MsAguarde({|lEnd| fSldP__(@lEnd)},"Banco de Horas","Carregando Saldo Por Periodo...",.T.)
		
	EndIf 
EndIf 

If !Empty(d7PerI) .And. !Empty(d7PerF)
	If (d7PerF < d7PerI) .Or. (d7PerI > d7PerF)
		MsgAlert("Preenchimento incorreto das datas dos periodos !")
		Return
	Else
	                  
   	    nPer__	 := 28
		dDtaPI	 := d7PerI
		dDtaPF	 := d7PerF
		MsAguarde({|lEnd| fSldP__(@lEnd)},"Banco de Horas","Carregando Saldo Por Periodo...",.T.)
		
	EndIf 
EndIf

If !Empty(d8PerI) .And. !Empty(d8PerF)
	If (d8PerF < d8PerI) .Or. (d8PerI > d8PerF)
		MsgAlert("Preenchimento incorreto das datas dos periodos !")
		Return
	Else
	                  
   	    nPer__	 := 29
		dDtaPI	 := d8PerI
		dDtaPF	 := d8PerF
		MsAguarde({|lEnd| fSldP__(@lEnd)},"Banco de Horas","Carregando Saldo Por Periodo...",.T.)
		
	EndIf 
EndIf

/*
// DEFINANDO QUAL O PERIODO DAS SEMANAS E O INTERVALO DAS DATAS POR SEMANA
*/                                                                        
MsAguarde({|lEnd| fBscSem__(@lEnd)},"Banco de Horas","Definindo Periodo Semanal...",.T.)   

For nxn := 1 To Len(aPer__) 

	If Len(aPer__) > 6
		MsgAlert("Preenchimento incorreto do periodo !")
		Return
	EndIf

	dxDta1_ := DtoS(aPer__[nxn,1])
	dxDta2_ := DtoS(aPer__[nxn,2]) 
	
	cChv	:= ""
	cFilx   := ""
	cMatx	:= "" 
	nSld__  := 0 
                
	cQuery_ := ""
	cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
	cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
	cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
	cQuery_ += " AND SPI.PI_STATUS = ' ' "
	cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
	cQuery_ += " AND SRA.RA_DEMISSA = '' "   
	//cQuery_ += " AND SRA.RA_MAT IN ('008922','008918') "
	cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
	cQuery_ += " AND SRA.RA_CATFUNC <> 'A' "
	cQuery_ += " AND SPI.PI_DATA >= '" + dxDta1_ + "' "
	cQuery_ += " AND SPI.PI_DATA <= '" + dxDta2_ + "' " 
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
		
	     nPosBh__ := 0 		     
	     If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == cFilx + cMatx })) > 0  
		     
			 If nxn == 1 //SALDO 1ª SEMANA	
			     aSld__[nPosBh__,13] := nSld__
			 ElseIf nxn == 2 //SALDO 2ª SEMANA	
			     aSld__[nPosBh__,14] := nSld__
			 ElseIf nxn == 3 //SALDO 3ª SEMANA	
			     aSld__[nPosBh__,15] := nSld__
			 ElseIf nxn == 4 //SALDO 4ª SEMANA	
			     aSld__[nPosBh__,16] := nSld__
			 ElseIf nxn == 5 //SALDO 5ª SEMANA	
			     aSld__[nPosBh__,17] := nSld__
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
	//cCCx	  := ARQTRB->RA_CC
	//cNomex  := ARQTRB->RA_NOME
	//cAdmx	  := ARQTRB->RA_ADMISSA
	//cDemx	  := ARQTRB->RA_DEMISSA
	//cCpfx   := ARQTRB->RA_CIC   
	//nSalx	  := ARQTRB->RA_SALARIO
	//cCFucx  := ARQTRB->RA_CODFUNC 
	//cCodSin := ARQTRB->RA_SINDICA
	
				
	cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
	ARQTRB->(dbSkip())
	EndDo
	
	nPosBh__ := 0 	     
	If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == cFilx + cMatx })) > 0  
		     
		 If nxn == 1 //SALDO 1ª SEMANA	
		    aSld__[nPosBh__,13] := nSld__
		 ElseIf nxn == 2 //SALDO 2ª SEMANA	
		    aSld__[nPosBh__,14] := nSld__
		 ElseIf nxn == 3 //SALDO 3ª SEMANA	
		    aSld__[nPosBh__,15] := nSld__
		 ElseIf nxn == 4 //SALDO 4ª SEMANA	
		    aSld__[nPosBh__,16] := nSld__
		 ElseIf nxn == 5 //SALDO 5ª SEMANA	
	   	  	aSld__[nPosBh__,17] := nSld__
	     EndIf 
	     
	EndIf 
	
	If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
		dbSelectArea("ARQTRB")
		dbCloseArea()
	EndIf 

Next

If Len(aSld__) > 0
    
    xnx := 0
	For xnx := 1 To Len(aSld__)  
   
    If !Empty(aSld__[xnx,1])
   	
		nValBH_	 	:= 0 
		nHrs__	 	:= 0
		cSld__		:= ""
		cSld__ 		:= StrTran(AllTrim(Str(aSld__[xnx,8])),".",":") 
		
		cSld1		:= ""
		cSld2		:= ""
		cSld3		:= ""
		cSld4		:= ""
		cSld5		:= ""
		cSld6		:= ""
		cSld7		:= "" 
		cSld8		:= ""		
		cSld9		:= ""
		cSld10		:= ""
		cSld11		:= ""
		cSld12		:= ""
		cSld13		:= ""  
		cSld14		:= "" 		
		cSld15		:= "" 		
		nVlr1	 	:= 0 
		nVlr2	 	:= 0 
		nVlr3	 	:= 0 
		nVlr4	 	:= 0 
		nVlr5	 	:= 0 
		nVlr6	 	:= 0 
		nVlr7	 	:= 0 
		nVlr8	 	:= 0 		
		
		cSld1		:= StrTran(AllTrim(Str(aSld__[xnx,13])),".",":") 
		cSld2		:= StrTran(AllTrim(Str(aSld__[xnx,14])),".",":") 
		cSld3		:= StrTran(AllTrim(Str(aSld__[xnx,15])),".",":") 
		cSld4		:= StrTran(AllTrim(Str(aSld__[xnx,16])),".",":") 
		cSld5		:= StrTran(AllTrim(Str(aSld__[xnx,17])),".",":") 
		cSld6		:= StrTran(AllTrim(Str(aSld__[xnx,18])),".",":")
		cSld7		:= StrTran(AllTrim(Str(aSld__[xnx,19])),".",":") 
		cSld8		:= StrTran(AllTrim(Str(aSld__[xnx,21])),".",":") 
		cSld9		:= StrTran(AllTrim(Str(aSld__[xnx,22])),".",":") 
		cSld10		:= StrTran(AllTrim(Str(aSld__[xnx,23])),".",":") 
		cSld11		:= StrTran(AllTrim(Str(aSld__[xnx,24])),".",":") 
		cSld12		:= StrTran(AllTrim(Str(aSld__[xnx,25])),".",":") 
		cSld13		:= StrTran(AllTrim(Str(aSld__[xnx,26])),".",":") 
		cSld14		:= StrTran(AllTrim(Str(aSld__[xnx,28])),".",":") 												
		cSld15		:= StrTran(AllTrim(Str(aSld__[xnx,29])),".",":") 		

		//If (aSld__[xnx,1] + aSld__[xnx,2]) == "01015800"
		//	xxx := ""
		//EndIf


		//CALCULANDO VALOR SALDO PERIODO 1 
		nHrs__ := 0		 		
		nHrs__ := cSld8
		nHrs__ := Val(AllTrim(StrTran(A680ConvHora(nHrs__, "N", "C"),":","."))) 		
		nVlr1  := Round(((aSld__[xnx,9]/aSld__[xnx,27]) * nHrs__),2) 
				
		//CALCULANDO VALOR SALDO PERIODO 2 
		nHrs__ := 0		 		
		nHrs__ := cSld9
		nHrs__ := Val(AllTrim(StrTran(A680ConvHora(nHrs__, "N", "C"),":","."))) 		
		nVlr2  := Round(((aSld__[xnx,9]/aSld__[xnx,27]) * nHrs__),2)
		
		//CALCULANDO VALOR SALDO PERIODO 3
		nHrs__ := 0		 		
		nHrs__ := cSld10
		nHrs__ := Val(AllTrim(StrTran(A680ConvHora(nHrs__, "N", "C"),":","."))) 		
		nVlr3  := Round(((aSld__[xnx,9]/aSld__[xnx,27]) * nHrs__),2)

		//CALCULANDO VALOR SALDO PERIODO 4
		nHrs__ := 0		 		
		nHrs__ := cSld11
		nHrs__ := Val(AllTrim(StrTran(A680ConvHora(nHrs__, "N", "C"),":","."))) 		
		nVlr4  := Round(((aSld__[xnx,9]/aSld__[xnx,27]) * nHrs__),2)  
		
		//CALCULANDO VALOR SALDO PERIODO 5
		nHrs__ := 0		 		
		nHrs__ := cSld12
		nHrs__ := Val(AllTrim(StrTran(A680ConvHora(nHrs__, "N", "C"),":","."))) 		
		nVlr5  := Round(((aSld__[xnx,9]/aSld__[xnx,27]) * nHrs__),2)		

		//CALCULANDO VALOR SALDO PERIODO 6
		nHrs__ := 0		 		
		nHrs__ := cSld13
		nHrs__ := Val(AllTrim(StrTran(A680ConvHora(nHrs__, "N", "C"),":","."))) 		
		nVlr6  := Round(((aSld__[xnx,9]/aSld__[xnx,27]) * nHrs__),2) 
		
		//CALCULANDO VALOR SALDO PERIODO 7
		nHrs__ := 0		 		
		nHrs__ := cSld14
		nHrs__ := Val(AllTrim(StrTran(A680ConvHora(nHrs__, "N", "C"),":","."))) 		
		nVlr7  := Round(((aSld__[xnx,9]/aSld__[xnx,27]) * nHrs__),2)
		
		//CALCULANDO VALOR SALDO PERIODO 8
		nHrs__ := 0		 		
		nHrs__ := cSld15
		nHrs__ := Val(AllTrim(StrTran(A680ConvHora(nHrs__, "N", "C"),":","."))) 		
		nVlr8  := Round(((aSld__[xnx,9]/aSld__[xnx,27]) * nHrs__),2)

		//CALCULANDO VALOR SALDO ATUAL		 		
		nHrs__ := 0		 		
		nHrs__ := StrTran(AllTrim(Str(aSld__[xnx,8])),".",":")
		nHrs__ := Val(AllTrim(StrTran(A680ConvHora(nHrs__, "N", "C"),":","."))) 
	 
		nVlDsr	:= 0	
		nPerc	:= 1 //POIS CASO NAO LOCALIZE O SINDICATO, NAO APLICA NENHUM PERCENTUAL 
		cPerc_	:= "1"
		If cEmpAnt == "01"
			If aSld__[xnx,20] $ ("10/11/90/99") //SINDPD
				nPerc := 1.75 
				cPerc_:= "75%"
			ElseIf aSld__[xnx,20] $ ("22/21/20") //SINTRATEL
				nPerc := 1.50 
				cPerc_:= "50%"										
			EndIf     
		ElseIf cEmpAnt == "02"
			If aSld__[xnx,20] $ ("01") //SINTRATEL
				nPerc := 1.50
				cPerc_:= "50%"				
			EndIf
		EndIf  
		
		//VALOR DAS HORAS SEM ADICIONAL
		nValBH_			:= Round(((aSld__[xnx,9]/aSld__[xnx,27]) * nHrs__),2)  
		
		//ACRESCENTANDO O PERCENTUAL
		nValBH_			:= Round((nValBH_ * nPerc),2)
		
		//ACRESCENTANDO O DSR
		nVlDsr			:= Round(((nValBH_/nDUt)*nDDsr),2)
		
		//TOTALIZANDO O VALOR FINAL
		nValBH_			:= Round((nValBH_ + nVlDsr),2)
				
		aSld__[xnx,12]	:= nValBH_   
			
		/*
		-- COM ESTE FORMATO PREENCHE TODOS OS CAMPOS DO RELATORIO --
		
		oExcel:ADDROW		("BH - FUNCIONARIOS", "BANCO_DE_HORAS",{aSld__[xnx,1],;
																aSld__[xnx,2],; 
															    aSld__[xnx,5],;
															    aSld__[xnx,10],;
															    POSICIONE("SRJ",1,XFILIAL("SRJ") + AllTrim(aSld__[xnx,10]),"RJ_DESC"),;
															 	aSld__[xnx,3],;  
															 	POSICIONE("CTT",1,XFILIAL("CTT") + AllTrim(aSld__[xnx,3]),"CTT_DESC01"),; 															 	
															 	aSld__[xnx,20],;  
															 	POSICIONE("RCE",1,XFILIAL("RCE") + AllTrim(aSld__[xnx,20]),"RCE_DESCRI"),; 															 																 	
															 	aSld__[xnx,4],;	
											 					aSld__[xnx,9],;	 
											 					aSld__[xnx,27],;
															 	StoD(aSld__[xnx,6]),;//	StrTran(StrTran(StrTran(AllTrim(TransForm(aSld__[xnx,9],"@R 999,999,999.99")),",",";"),".",","),";","."),;  
															 	cSld1,;
															 	cSld2,;
															 	cSld3,;
															 	cSld4,;
															 	cSld5,;
																cSld6,;
																cSld7,;
														 		cSld__,;
														 		cSld8,; 
														 		StrTran(StrTran(StrTran(AllTrim(TransForm(nVlr1,"@R 999,999,999.99")),",",";"),".",","),";","."),;
														 		cSld9,;
																StrTran(StrTran(StrTran(AllTrim(TransForm(nVlr2,"@R 999,999,999.99")),",",";"),".",","),";","."),;														 		
														 		cSld10,;
																StrTran(StrTran(StrTran(AllTrim(TransForm(nVlr3,"@R 999,999,999.99")),",",";"),".",","),";","."),;														 																 		
														 		cSld11,;
																StrTran(StrTran(StrTran(AllTrim(TransForm(nVlr4,"@R 999,999,999.99")),",",";"),".",","),";","."),;														 																 		
														 		cSld12,;
																StrTran(StrTran(StrTran(AllTrim(TransForm(nVlr5,"@R 999,999,999.99")),",",";"),".",","),";","."),;														 																 		
														 		cSld13,;
																StrTran(StrTran(StrTran(AllTrim(TransForm(nVlr6,"@R 999,999,999.99")),",",";"),".",","),";","."),;														 																 		
														 		cSld14,;
																StrTran(StrTran(StrTran(AllTrim(TransForm(nVlr7,"@R 999,999,999.99")),",",";"),".",","),";","."),;																
														 		cSld15,;
																StrTran(StrTran(StrTran(AllTrim(TransForm(nVlr8,"@R 999,999,999.99")),",",";"),".",","),";","."),;																
																cPerc_,;
																AllTrim(Str(nDUt)),;
																AllTrim(Str(nDDsr)),;
														 		StrTran(StrTran(StrTran(AllTrim(TransForm(nVlDsr,"@R 999,999,999.99")),",",";"),".",","),";","."),;																
														 		StrTran(StrTran(StrTran(AllTrim(TransForm(nValBH_,"@R 999,999,999.99")),",",";"),".",","),";",".") })	
		
		*/
		oExcel:ADDROW		("BH - FUNCIONARIOS", "BANCO_DE_HORAS",{aSld__[xnx,1],;
																aSld__[xnx,2],; 
															    aSld__[xnx,5],;
															    aSld__[xnx,10],;
															    POSICIONE("SRJ",1,XFILIAL("SRJ") + AllTrim(aSld__[xnx,10]),"RJ_DESC"),;
															 	aSld__[xnx,3],;  
															 	POSICIONE("CTT",1,XFILIAL("CTT") + AllTrim(aSld__[xnx,3]),"CTT_DESC01"),; 															 	
															 	aSld__[xnx,20],;  
															 	POSICIONE("RCE",1,XFILIAL("RCE") + AllTrim(aSld__[xnx,20]),"RCE_DESCRI"),; 															 																 	
															 	aSld__[xnx,4],;	
											 					aSld__[xnx,9],;	 
											 					aSld__[xnx,27],;
															 	StoD(aSld__[xnx,6]),;//	StrTran(StrTran(StrTran(AllTrim(TransForm(aSld__[xnx,9],"@R 999,999,999.99")),",",";"),".",","),";","."),;  
															 	cSld__,;														 		
																cPerc_,;
																AllTrim(Str(nDUt)),;
																AllTrim(Str(nDDsr)),;
														 		StrTran(StrTran(StrTran(AllTrim(TransForm(nVlDsr,"@R 999,999,999.99")),",",";"),".",","),";","."),;																
														 		StrTran(StrTran(StrTran(AllTrim(TransForm(nValBH_,"@R 999,999,999.99")),",",";"),".",","),";",".") })			
		EndIf
	
	Next
	
EndIf	


/*///////////////////////////////////*/
//   GRAVANDO AS INFORMACOES NO XML  //
/*///////////////////////////////////*/
msgAlert("Arquivo Gerado no Diretorio " + AllTrim(MV_PAR21)) 

/*
CRIANDO E FECHANDO O ARQUIVO XML
*/                                              
oExcel:ACTIVATE()
oExcel:GETXMLFILE( cPathArq )


/*
ABRINDO DIRETAMENTE NO EXCEL
*/
oExcelApp:= MsExcel():New()
oExcelApp:WorkBooks:Open(cPathArq)
oExcelApp:SetVisible(.T.)
oExcelApp:=oExcelApp:Destroy() 

Return()   

*------------------------------------*
//DEFININDO OS PERIODOS SEMANANAIS  //
*------------------------------------*
Static Function fBscSem__(lEnd)          

Local dDta1__ 
Local dDta2__ 
Local dDta__ 
Local dDtaI__ 

dDta1__	:= STOD(dDtaIni_)
dDta2__	:= STOD(dDtaFim_)
dDtaI__ := STOD(dDtaIni_)

For dDta__ := dDta1__ to dDta2__ 

	If (Dow(dDta__) == 1) .Or. (dDta__ == dDta2__)
		aADd(aPer__,{dDtaI__,dDta__})
		dDtaI__ := (dDta__ +1)		
	EndIf
	 		
	dDta1__++

Next

Return

*----------------------------------------------------------*
//CARREGANDO O SALDO ATUAL DO PERIODO DE MANEIRA INTEGRAL //
*----------------------------------------------------------*
Static Function fSldAt__(lEnd) 

cChv	:= ""
cFilx   := ""
cMatx	:= "" 
nSld__  := 0 

cQuery_ := ""
cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SRA.RA_DEMISSA = '' "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
cQuery_ += " AND SRA.RA_CATFUNC <> 'A' "               
//cQuery_ += " AND SRA.RA_MAT IN ('008922','008918') "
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
	
	If nSld__ >= 0  //SALDO POSITIVO	
	     aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"1",0,0,0,0,0,0,0,0,cCodSin,0,0,0,0,0,0,nHrsMes,0,0 })	     	     
	ElseIf nSld__ < 0 //SALDO NEGATIVO  	
         aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"2",0,0,0,0,0,0,0,0,cCodSin,0,0,0,0,0,0,nHrsMes,0,0 })	     	     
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
cCCx	:= ARQTRB->RA_CC
cNomex	:= ARQTRB->RA_NOME
cAdmx	:= ARQTRB->RA_ADMISSA
cDemx	:= ARQTRB->RA_DEMISSA
cCpfx   := ARQTRB->RA_CIC   
nSalx	:= ARQTRB->RA_SALARIO
cCFucx	:= ARQTRB->RA_CODFUNC     
cCodSin := ARQTRB->RA_SINDICA
nHrsMes := ARQTRB->RA_HRSMES 

			
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

If nSld__ >= 0  //SALDO POSITIVO    
    aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"1",0,0,0,0,0,0,0,0,cCodSin,0,0,0,0,0,0,nHrsMes,0,0 })	     	     
ElseIf nSld__ < 0 //SALDO NEGATIVO  
	aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"2",0,0,0,0,0,0,0,0,cCodSin,0,0,0,0,0,0,nHrsMes,0,0 })	     	     
EndIf

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

Return 

*--------------------------------------------------*
//CARREGANDO O QUANTIDADE REALIZADA MES ANTERIOR //
*--------------------------------------------------*
Static Function fSldMA__(lEnd)

Local dAntF 

If Month(Stod(dDtaIni_)) == 1
	dAntF := AllTrim(Str(Val(Substr(dDtaIni_,1,4))-1)) + "01" + Substr(dDtaIni_,7,2)
Else
	dAntF := Substr(dDtaIni_,1,4) + Strzero(Val(Substr(dDtaIni_,5,2))-1,2) + Substr(dDtaIni_,7,2)
EndIf

cChv	:= ""
cFilx   := ""
cMatx	:= "" 
nSld__  := 0 

cQuery_ := ""
cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SRA.RA_DEMISSA = '' "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
cQuery_ += " AND SRA.RA_CATFUNC <> 'A' "
cQuery_ += " AND SPI.PI_DATA <= '" + dAntF + "' " 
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

    nPosBh__ := 0 		     
	If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == cFilx + cMatx })) > 0  	
		aSld__[nPosBh__,19] := nSld__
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
//cCCx	:= ARQTRB->RA_CC
//cNomex	:= ARQTRB->RA_NOME
//cAdmx	:= ARQTRB->RA_ADMISSA
//cDemx	:= ARQTRB->RA_DEMISSA
//cCpfx   := ARQTRB->RA_CIC   
//nSalx	:= ARQTRB->RA_SALARIO
//cCFucx	:= ARQTRB->RA_CODFUNC

			
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

nPosBh__ := 0 		     
If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == cFilx + cMatx })) > 0  	
	aSld__[nPosBh__,19] := nSld__
EndIf

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

Return


*--------------------------------------------------*
//CARREGANDO O QUANTIDADE REALIZADA DIA ANTERIOR //
*--------------------------------------------------*
Static Function fSldDAnt__(lEnd)

Local dAntI := DtoS(Date()-1)
Local dAntF := DtoS(Date()-1)

cChv	:= ""
cFilx   := ""
cMatx	:= "" 
nSld__  := 0 

cQuery_ := ""
cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SRA.RA_DEMISSA = '' "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
cQuery_ += " AND SRA.RA_CATFUNC <> 'A' "
cQuery_ += " AND SPI.PI_DATA >= '" + dAntI + "' "
cQuery_ += " AND SPI.PI_DATA <= '" + dAntF + "' " 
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

    nPosBh__ := 0 		     
	If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == cFilx + cMatx })) > 0  	
		aSld__[nPosBh__,18] := nSld__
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
//cCCx	:= ARQTRB->RA_CC
//cNomex	:= ARQTRB->RA_NOME
//cAdmx	:= ARQTRB->RA_ADMISSA
//cDemx	:= ARQTRB->RA_DEMISSA
//cCpfx   := ARQTRB->RA_CIC   
//nSalx	:= ARQTRB->RA_SALARIO
//cCFucx	:= ARQTRB->RA_CODFUNC

			
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

nPosBh__ := 0 		     
If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == cFilx + cMatx })) > 0  	
	aSld__[nPosBh__,18] := nSld__
EndIf

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf

Return   

*------------------------------------------------*
//CARREGANDO O QUANTIDADE REALIZADA POR PERIODO //
*------------------------------------------------*
Static Function fSldP__(lEnd)

cChv	:= ""
cFilx   := ""
cMatx	:= "" 
nSld__  := 0 

cQuery_ := ""
cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SRA.RA_DEMISSA = '' "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
cQuery_ += " AND SRA.RA_CATFUNC <> 'A' "
cQuery_ += " AND SPI.PI_DATA >= '" + dDtaPI	+ "' " 
cQuery_ += " AND SPI.PI_DATA <= '" + dDtaPF	+ "' " 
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

    nPosBh__ := 0 		     
	If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == cFilx + cMatx })) > 0  	
		aSld__[nPosBh__,nPer__] := nSld__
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
			
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

nPosBh__ := 0 		     
If (nPosBh__ := ASCAN(aSld__,{|x| x[1] + x[2] == cFilx + cMatx })) > 0  	
	aSld__[nPosBh__,nPer__] := nSld__
EndIf

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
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
