#include "rwmake.ch"     
#include "topconn.ch"

User Function IntBHInt()

Local nOpca 	:= 0
Local aRegs		:={}
Local cPerg 	:= Substr("4385PonBH"+Space(10),1,10)
Local aSays		:={ }
Local aButtons	:= { }

Private lAbortPrint := .F.
Private cFilSRA   := ""

cCadastro := OemToAnsi("Geracao de Arquivo - GESTAO PONTO ELETRONICO") 

aAdd(aRegs,{cPerg,'01','Executa a Rotina ?','','','mv_cha','C',01,0,0,'C','           ','mv_par01','1 - Sim    ','','','','','2 - Nao','','','','','            ','','','','','              ','','','','','               ','','','','   ','','',''})
aAdd(aRegs,{cPerg,'02','Lanc Baixados    ?','','','mv_chb','C',01,0,0,'C','           ','mv_par02','1 - Sim    ','','','','','2 - Nao','','','','','            ','','','','','              ','','','','','               ','','','','   ','','',''})
AjustaSx1(aRegs)   

Pergunte(cPerg,.F.)   
   
AADD(aSays,OemToAnsi("Geracao de Arquivo Integraчуo - Banco de Horas" ) ) 

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca := 1,FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|o| FechaBatch() }} )

	
FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
		Processa({|lEnd| fGerX__(),"Gerando Arquivo ... "})
Endif



Return Nil

Static Function fGerX__()
           
Local xnx	    	:= 0 
Private cFilx		:= ""
Private cMatx		:= ""
Private cCCx		:= ""
Private cNomex		:= ""
Private cAdmx		:= ""
Private cDemx		:= ""
Private cCpfx   	:= ""           
Private nSalx		:= 0
Private cCFucx		:= ""
Private cChv		:= "" 
Private cSldA__		:= ""
Private cSind		:= "" 
Private 	cStts__ := "" 
Private cPdx		:= ""
Private cDscx		:= ""   
Private cDtaBH_		:= ""
Private nHrx		:= 0   
Private nPosBh__	:= 0   
Private nxn			:= 0  
Private cTxt__		:= ""
Private nRet		:= 0  
Private nSld__  	:= 0
Private cQuery_ 
Private cPathArq 
Private cFilDe
Private cFilAte
Private cMatDe
Private cMatAte 
Private dAntF 
Private aSld__		:= {}
Private aDds__ 		:= {}
Private aPeriod_	:= {}
Private cPerPon  	:= ""
Private cDscEmp_ 	:= ""     
Private cPDiaP__	:= ""

If MV_PAR01 == 2
	Alert("Rotina nao sera executada !")
	Return
EndIf

If cEmpAnt == "02"
	cDscEmp_ := "konecta"
Else
	cDscEmp_ := "comdata"
EndIf  
  
//CARREGANDO OS PERIODOS ABERTOS
//_fFilPer()

fSlPrDia_()
cPerPon := ""
cPerPon := cPDiaP__ +  Dtos(Date()) 
aADd(aPeriod_,{ cPerPon })

For xnx := 1 To Len(aPeriod_)

	cPathArq := "c:\temp\" + cDscEmp_ + "_arqbh_"
	//cPerPon  := aPeriod_[xnx,1]
	cPathArq := cPathArq + cPerPon + "_" + DTOS(date()) + SUBSTR( TIME(), 1, 2) + SUBSTR( TIME(), 4, 2) + SUBSTR( TIME(), 7, 2) + ".TxT"
	
	//TRATAMENTO PARA CRIACAO DO ARQUIVO//
	fErase(cPathArq)	
	nHandle := FCREATE(cPathArq)	 

	IF Ferror() # 0 .AND. nHandle = -1
	   cMsg := "Erro de abertura, codigo DOS:" + STR(FERROR(),2) 
	   Aviso( "Atencao", cMsg, { "OK" } ) 
	   Return
	EndIF    
	      
	//GRAVANDO REGISRO TIPO - 0 PERIODO
	cTxt__	:= ""
	cTxt__	:= "0г" + DtoC(StoD(Substr(cPerPon,1,8))) + "г" + DtoC(StoD(Substr(cPerPon,9,8))) + "г" + DtoS(date()) + "г" + StrTran(Time(),":","") 
	fWrite(nHandle,cTxt__+Chr(13)+chr(10))              

    //AJUSTANDO A DATA INICIAL DO PERIODO ANTERIOR
    dAntF 	:= AllTrim(DTOS(StoD(Substr(cPerPon,1,8))-1))
		
	MsAguarde({|lEnd| _fFilFunc(@lEnd)},"Filtrando...","Gerando arquivo ...",.T.)

	Aviso("Arq Gerado","Arquivo Gerado no Diretorio " + cPathArq, {"Ok"}) 
	fClose(nHandle)  

Next

*--------------------------*
//FILTRANDO FUNCIONARIOS  //                                                                              
*--------------------------*   
Static Function _fFilFunc(lEnd)

Local xnx	:= 0 
Local cQuery_ := ""

/*////////////////////////////////////////////////*/
//   CARREGANDO AS INFORMACOES DE BANCO DE HORAS  //
//            ANATILICO - FUNCIONARIOS            //
/*////////////////////////////////////////////////*/

cQuery_ := "SELECT * FROM "+RETSQLNAME("SRA")+" SRA, "+RETSQLNAME("SPI")+" SPI, "+RETSQLNAME("SP9") + " SP9"  
cQuery_ += " WHERE SPI.PI_FILIAL = SRA.RA_FILIAL "
cQuery_ += " AND SPI.PI_MAT = SRA.RA_MAT "
cQuery_ += " AND SPI.PI_PD = SP9.P9_CODIGO "
cQuery_ += " AND SRA.RA_DEMISSA = '' "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') "  
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
//cQuery_ += " AND SPI.PI_DATA >= '" + Substr(cPerPon,1,8) + "' " 
//cQuery_ += " AND SPI.PI_DATA <= '" + Substr(cPerPon,9,8) + "' "   
If MV_PAR02 == 2 //NAO
	cQuery_ += " AND SPI.PI_DTBAIX = '' "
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
	    
		If ARQTRB->P9_TIPOCOD == "1" //.And. ARQTRB->PI_STATUS = ""
			nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
		ElseIf ARQTRB->P9_TIPOCOD == "2" //.And. ARQTRB->PI_STATUS = ""
			nSld__ := SubHoras(nSld__,ARQTRB->PI_QUANT)		
		EndIf   
		
	Else
		
		If nxn > 0 	
			aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", 0, "","","" })		
		    nSld__ := 0  
		 EndIf
                
		If ARQTRB->P9_TIPOCOD == "1" //.And. ARQTRB->PI_STATUS = ""
			nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
		ElseIf ARQTRB->P9_TIPOCOD == "2" //.And. ARQTRB->PI_STATUS = ""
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
	cStts__ := ARQTRB->PI_STATUS   
	
	aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, 0,nSalx,cCFucx,"",0,cSind,cDtaBH_,cPdx,cDscx, nHrx, cStts__, ARQTRB->P9_TIPOCOD,ARQTRB->PI_DTBAIX })	
				
cChv := (ARQTRB->RA_FILIAL + ARQTRB->RA_MAT)
ARQTRB->(dbSkip())
EndDo

//APENAS GARANTINDO A GRAVACAO DO ULTIMO FUNCIONARIO
aADd(aSld__,{cFilx, cMatx, cCCx, cNomex, cCpfx, cAdmx, cDemx, nSld__,nSalx,cCFucx,"",0,cSind,"","999","SALDO", 0, "","","" })
nSld__ := 0  

If Select("ARQTRB") >0 //FECHO O ARQUIVO TEMPORARIO
	dbSelectArea("ARQTRB")
    dbCloseArea()
EndIf 

If Len(aSld__) > 0

	//fCarSldA()
 
	For xnx := 1 To Len(aSld__)  
	   
	    If !Empty(aSld__[xnx,1])
	   	
			cSld__		:= ""
			cSld__ 		:= StrTran(AllTrim(Str(aSld__[xnx,8])),".",":")    
			
			cSldA__		:= ""                                              
			cSldA__		:= StrTran(AllTrim(Str(aSld__[xnx,12])),".",":")    
			
		   aADd(aDds__,{aSld__[xnx,1],;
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
					 	cSld__,;
					 	aSld__[xnx,18],;
					 	aSld__[xnx,19],;
				 		If (empty(aSld__[xnx,20]),CtoD("//"),StoD(aSld__[xnx,20]))})	

		EndIf
	
	Next
	
EndIf	
          
If Len(aDds__) > 0
	fGrvArq__()
EndIf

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
cQuery_ += " AND SRA.RA_DEMISSA = '' "
cQuery_ += " AND SRA.RA_AFASFGT NOT IN ('N1','N2','N3') " 
cQuery_ += " AND SRA.RA_CATFUNC = 'M' "
cQuery_ += " AND SPI.PI_DATA <= '" + dAntF + "' " 
If MV_PAR02 == 2 //NAO
	cQuery_ += " AND SPI.PI_DTBAIX = '' "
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
    
	If ARQTRB->P9_TIPOCOD == "1" .And. ARQTRB->PI_STATUS = ""
		nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
	ElseIf ARQTRB->P9_TIPOCOD == "2" .And. ARQTRB->PI_STATUS = ""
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
	If ARQTRB->P9_TIPOCOD == "1" .And. ARQTRB->PI_STATUS = ""
		nSld__ := SomaHoras(nSld__,ARQTRB->PI_QUANT)
	ElseIf ARQTRB->P9_TIPOCOD == "2" .And. ARQTRB->PI_STATUS = ""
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

   
Static Function fGrvArq__()

Local cTxT_x 	:= "" 
Local nxn		:= 0
 

For nxn := 1 To Len(aDds__)		
	
	If aDds__[nxn,15]  <> "999"
	                        
	    cTxT_x	:= "" 
	    cTxT_x	+= "1" + "г"
	    cTxT_x	+= aDds__[nxn,01] + "г"
	    cTxT_x	+= aDds__[nxn,02] + "г"
	    cTxT_x	+= DtoC(aDds__[nxn,14]) + "г"
	    cTxT_x	+= aDds__[nxn,15]    + "г"
	    cTxT_x	+= aDds__[nxn,16]  + "г"
	    If aDds__[nxn,21]  == "1"
		    cTxT_x	+= "C"+ "г"
		Else
			cTxT_x	+= "D"+ "г"
		EndIf     
	    cTxT_x	+= AllTrim(Str(aDds__[nxn,17])) + "г"
	      If Empty(AllTrim(aDds__[nxn,20]))
		    cTxT_x	+= "P" + "г"
		    cTxT_x	+= Space(01) + "г"
		Else
			cTxT_x	+= "B"  + "г"
			cTxT_x	+= DtoC(aDds__[nxn,22]) + "г"
		EndIf 
		 cTxT_x	+= aDds__[nxn,03] 
		fWrite(nHandle,cTxT_x+Chr(13)+chr(10))  
	
	EndIf
	
Next

//GRAVANDO O REGISTRO DO TIPO - 02 (RESULTADO DO FECHAMENTO DO BH QUE ESTA NO SPB)
fGrvReg02()

Return     

*----------------------*
//GRAVANDO TIPO 02    //                                                                              
*----------------------*                                        
Static Function fGrvReg02()

Local cQry_ := ""

cQry_ := " SELECT * FROM " + RETSQLNAME("SPB")
cQry_ += " WHERE D_E_L_E_T_ <> '*' "
cQry_ += " AND PB_DATA >= '" + Substr(cPerPon,1,8) + "' " 
cQry_ += " AND PB_DATA <= '" + Substr(cPerPon,9,8) + "' " 
cQry_ += " AND PB_PD IN ('317','552') "
cQry_ += " ORDER BY PB_FILIAL, PB_MAT, PB_PD "
cQry_ := CHANGEQUERY(cQry_)                  
	                                   
If Select("XNFUNC") > 0
	dbSelectArea("XNFUNC")
    dbCloseArea()
EndIf
	
TCQUERY cQry_ NEW ALIAS "XNFUNC" 
	                                                                   
DBSelectArea("XNFUNC") 
dbGoTop()          
While !XNFUNC->(EOF()) 
		
	    cTxT_x	:= "" 
	    cTxT_x	+= "2" + "г"
	    cTxT_x	+= XNFUNC->PB_FILIAL + "г"
	    cTxT_x	+= XNFUNC->PB_MAT + "г"
	    If XNFUNC->PB_PD  == "317"
    	    cTxT_x	+= XNFUNC->PB_PD + "г"               
			cTxT_x	+= "SALDO POSITIVO BH" + "г" 		    
		    cTxT_x	+= "C"+ "г"   
		Else
		    cTxT_x	+= XNFUNC->PB_PD + "г"			
			cTxT_x	+= "SALDO NEGATIVO BH" + "г" 
			cTxT_x	+= "D"+ "г"  			
		EndIf                     
	    cTxT_x	+= DtoC(STOD(XNFUNC->PB_DATA)) + "г"             
	    cTxT_x	+= AllTrim(Str(XNFUNC->PB_HORAS)) 

		fWrite(nHandle,cTxT_x+Chr(13)+chr(10))  
	

	XNFUNC->(dbSkip()) 
EndDo
			
If Select("XNFUNC") > 0 
	dbSelectArea("XNFUNC")
    dbCloseArea()
EndIf  

Return() 

*----------------------*
//CARREGANDO PERIODOS //                                                                              
*----------------------*                                        
Static Function _fFilPer()

Local cQry_ := ""

cQry_ := " SELECT DISTINCT(P8_PAPONTA) PERIODO FROM " + RETSQLNAME("SP8")
cQry_ += " WHERE D_E_L_E_T_ <> '*' AND P8_PAPONTA <> '' "
cQry_ += " ORDER BY P8_PAPONTA "
cQry_ := CHANGEQUERY(cQry_)                  
	                                   
If Select("XFUNC") > 0
	dbSelectArea("XFUNC")
    dbCloseArea()
EndIf
	
TCQUERY cQry_ NEW ALIAS "XFUNC" 
	                                                                   
DBSelectArea("XFUNC") 
dbGoTop()          
While !XFUNC->(EOF()) 
		
		If !Empty(AllTrim(XFUNC->PERIODO))
			aADd(aPeriod_,{XFUNC->PERIODO})
		EndIf

	XFUNC->(dbSkip()) 
EndDo
			
If Select("XFUNC") > 0 
	dbSelectArea("XFUNC")
    dbCloseArea()
EndIf  

Return() 

Static Function fSlPrDia_()

Local cQryw_ := ""

cQryw_ := " SELECT MIN(PI_DATA) PI_DATA FROM " + RETSQLNAME("SPI")
cQryw_ += " WHERE D_E_L_E_T_ <> '*' "
cQryw_ += " AND PI_DTBAIX = '' "
cQryw_ += " ORDER BY PI_DATA "
cQryw_ := CHANGEQUERY(cQryw_)                  
	                                   
If Select("XFUNC") > 0
	dbSelectArea("XFUNC")
    dbCloseArea()
EndIf
	
TCQUERY cQryw_ NEW ALIAS "XFUNC" 
	                                                                   
DBSelectArea("XFUNC") 
dbGoTop()          
While !XFUNC->(EOF()) 
		
	cPDiaP__ := XFUNC->PI_DATA

	XFUNC->(dbSkip()) 
EndDo
			
If Select("XFUNC") > 0 
	dbSelectArea("XFUNC")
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
