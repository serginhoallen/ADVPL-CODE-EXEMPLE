#include "rwmake.ch"     
#include "topconn.ch"

User Function PlanBH3()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("445PonBH"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("Geracao de Arquivo - GESTAO PONTO ELETRONICO") 

aAdd(aRegs,{cPerg,"01","Data Inicial:","","","mv_ch1","D",008,0,0,"G","","mv_par01","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Data Final  :","","","mv_ch2","D",008,0,0,"G","","mv_par02","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"03","Nome Arquivo:","","","mv_ch3","C",060,0,0,"G","naovazio","mv_par03","      ","","","","","       ","","","","","","","","","","","","","","","","","","","",""})

AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Geracao de Relatório - Banco de Horas" ) ) 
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
Local cSldA__	:= ""
Local cSind		:= ""  
Local cPdx		:= ""
Local cDscx		:= ""  
Local cDtaBH_	
Local nHrx		:= 0   
Local nxn		:= 0 
Local xnx		:= 0 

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
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'COD_SINDICATO'  				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DESC_SIND'		 				 		,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'NOME'			 						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALARIO'		  						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DATA ADMISSAO'	   						,1 ,1)
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DATA DEMISSAO'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DATA '			   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'CODIGO EVENTO'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'DESCRICAO EVENTO' 						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'HORAS DIA'		   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO ANTERIOR'	   						,1 ,1) 
OEXCEL:ADDCOLUMN	("BH - FUNCIONARIOS", "BANCO_DE_HORAS",'SALDO ATUAL'	   						,1 ,1) 


/*////////////////////////////////////////////////*/
//   CARREGANDO AS INFORMACOES DE BANCO DE HORAS  //
//            ANATILICO - FUNCIONARIOS            //
/*////////////////////////////////////////////////*/

cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_STATUS = ' ' "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SRA.RA_DEMISSA = '' "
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
			aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", 0 })		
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
	
	aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, 0,nSalx,cCFucx,"",0,cSind,cDtaBH_,cPdx,cDscx, nHrx })	
				
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

//APENAS GARANTINDO A GRAVACAO DO ULTIMO FUNCIONARIO
aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", 0 })
nSld__ := 0  

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

If Len(aSld__) > 0

	fCarSldA()
 
	For xnx := 1 To Len(aSld__)  
	   
	    If !Empty(aSld__[xnx,1])
	   	
			cSld__		:= ""
			cSld__ 		:= StrTran(AllTrim(Str(aSld__[xnx,8])),".",":")    
			
			cSldA__		:= ""                                              
			cSldA__		:= StrTran(AllTrim(Str(aSld__[xnx,12])),".",":")    
			
		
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
															 	StrTran(StrTran(StrTran(AllTrim(TransForm(aSld__[xnx,9],"@R 999,999,999.99")),",",";"),".",","),";","."),;  
															 	StoD(aSld__[xnx,6]),;
															 	If (empty(aSld__[xnx,7]),"//",StoD(aSld__[xnx,7])),;  
															 	If (empty(aSld__[xnx,14]),"//",StoD(aSld__[xnx,14])),;
															 	aSld__[xnx,15],;
															 	aSld__[xnx,16],;
															 	aSld__[xnx,17],;
															 	cSldA__,;
															 	cSld__})	
		
		EndIf
	
	Next
	
EndIf	

/*///////////////////////////////////*/
//   GRAVANDO AS INFORMACOES NO XML  //
/*///////////////////////////////////*/
Aviso("Gerado","Arquivo Gerado no Diretorio " + cPathArq,{"OK"}) 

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
cQuery_ += " AND SRA.RA_DEMISSA = '' "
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
