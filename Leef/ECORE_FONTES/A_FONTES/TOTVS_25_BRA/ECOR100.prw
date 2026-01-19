#Include "Totvs.Ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ECOR100  ³ Autor ³ Manoel M              ³ Data ³23/12/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ p & L customizado                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ECOR100()                                                  ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function ECOR100()
	
	Local cPerg	 	:= PadR("ECOR100", Len(SX1->X1_GRUPO))      
	local aArea:=getArea()
	Private cEol	:=Chr(13)+Chr(10)
	Private oReport	:= Nil
	Private oSecti1	:= Nil
	Private oSecti0	:= Nil
	Private oBreak
	private oFunction
	
		nPasso:=-1
		cLogProc:=""
		cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
	POSANO:=1
	POSMES:=2
	POSCONTAG:=3
	POSDESCCG:=4
	POSCOLUNA:=5
	POSCLASSE:=6
	POSIDENT:=7
	POSCTASUP:=8
	POSNORMAL:=9
	POSDEB01R:=10
	POSCRE01R:=15
	POSDEB02R:=19
	POSCRE02R:=20
	POSANTDEB:=11
	POSANTCRE:=13
	POSSLDANT:=14
	POSORDEM:=16
	POSFORMUL2:=17
	POSPICTUR:=18     
	POSVLR01R:=21
	POSVLR02R:=22
	POSLEVEL:=23

	CriaSx1(cPerg)
	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)

	
	If !Pergunte(cPerg,.T.) //Se houve a confirmação da pergunta
		Return
	End
		
   	/*IF empty(MV_PAR06)
   		Alert('Informe o Código das Empresas Separadas por Barras')
   		Return
   	End*/                                     
   	
	oReport := TReport():New('Profit_And_Loss',"Visão Gerencial em Excel" ,cPerg,{|oReport| ReportPrint(oReport)},"Visão Gerencial")
	
	oReport:SetLandScape()
	oReport:SetTotalInLine(.F.)	//define se totalizadores serão em linha ou colunas
	
	oReport:PrintDialog() 
	RestArea(aArea)
	
Return

//--------------------------------------------------------------------------------------------------------
Static Function ReportPrint(oReport)
//--------------------------------------------------------------------------------------------------------

	Local aEmpresas	:= {}
   	Local cEmpAtu	:= ""
   	Local cFilAtu	:= ""  
   	Local cQuery    :=""
	   Local nK
   	Private aPeriodo  :={}
   	Private aRelat	:={}
   	Private aPerAdic:={}
   	
	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
   	For nK:=MV_PAR02 to MV_PAR03
   		cMes:=Strzero(Month(nK),2)
   		cAno:=StrZero(Year(nK),4)
   		
   		If cMes$"01/02/03/".and. aScan(aPerAdic,{|x| x[1] == cAno+"1TR"}) ==0 
   			Aadd(aPerAdic,{cAno+"1TR",ctod("01/01/"+cAno),ctod("31/03/"+cAno),cAno+"Q1",.f.})
   		End
   		If cMes$"04/05/06/" .and. aScan(aPerAdic,{|x| x[1] == cAno+"2TR"}) ==0     
   			Aadd(aPerAdic,{cAno+"2TR",ctod("01/04/"+cAno),ctod("30/06/"+cAno),cAno+"Q2",.f.})
   		End
   		If cMes$"07/08/09/"  .and. aScan(aPerAdic,{|x| x[1] == cAno+"3TR"}) ==0   
   			Aadd(aPerAdic,{cAno+"3TR",ctod("01/07/"+cAno),ctod("31/09/"+cAno),cAno+"Q3",.f.})
   		End                 
   		If cMes$"10/11/12/" .and. aScan(aPerAdic,{|x| x[1] == cAno+"4TR"}) ==0    
   			Aadd(aPerAdic,{cAno+"4TR",ctod("01/10/"+cAno),ctod("31/12/"+cAno),cAno+"Q4",.f.})
   		End
		nPos := aScan(aPeriodo,{|x| x[1]+x[2] == cMes+cAno})
		If nPos==0
			Aadd(aPeriodo,{cMes,cAno})
		End
	Next
	
	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
	//SEMESTRES

   	For nK:=MV_PAR02 to MV_PAR03
   		cMes:=Strzero(Month(nK),2)
   		cAno:=StrZero(Year(nK),4)
   		
   		If cMes$"01/02/03/04/05/06"  .and. aScan(aPerAdic,{|x| x[1] == cAno+"1SEM"}) ==0    
   			Aadd(aPerAdic,{cAno+"1SEM",ctod("01/01/"+cAno),ctod("30/06/"+cAno),cAno+"H1",.f.})
   		End
   		If cMes$"07/08/09/10/11/12"  .and. aScan(aPerAdic,{|x| x[1] == cAno+"2SEM"}) ==0    
   			Aadd(aPerAdic,{cAno+"2SEM",ctod("01/07/"+cAno),ctod("31/12/"+cAno),cAno+"H2",.f.})
   		End
	Next

	//ANOS

	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
   	For nK:=MV_PAR02 to MV_PAR03
   		cMes:=Strzero(Month(nK),2)
   		cAno:=StrZero(Year(nK),4)
   		IF aScan(aPerAdic,{|x| x[1] == cAno+"ANU"}) ==0 
			Aadd(aPerAdic,{cAno+"ANU",ctod("01/01/"+cAno),ctod("31/12/"+cAno),cAno,.f.})
		End
	Next

	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
	For nK:=1 to Len(aPeriodo)
		cQuery    :=""
		cAuxCodEmp:=""
		
		DbSelectArea("SM0")
		SM0RECNO:=SM0->(RECNO())
		dbSetOrder(1)
		DbGoTop()
	
		While !Eof() //busca por todas as empresas      
			If cAuxCodEmp==M0_CODIGO
				dbSkip()
				Loop
			End                     
			cAuxCodEmp:=M0_CODIGO  
			
			/*
			If !Empty(MV_PAR06).AND.! M0_CODIGO $ MV_PAR06
				dbSkip()
				Loop
			End
			*/
		
			if  SM0->M0_CODIGO < MV_PAR33 
				dbSkip()
				Loop
			End                     
			                     
			if  SM0->M0_CODIGO > MV_PAR34
				dbSkip()
				Loop
			End                     
			
			cCt2Table:="CT2"+SM0->M0_CODIGO+"0"   
			cSM2Table:="SM2"+SM0->M0_CODIGO+"0"  
			cEmpres  :=SM0->M0_CODIGO 
			
			If !Empty(cQuery)
				cQuery+=" UNION ALL"+ cEol
	        END               
	        
	        IF alltrim(SM0->M0_CODIGO)=='01'                             
		        IF MV_PAR04==2
		        	cMult:="/CASE WHEN ISNULL(M2_MOEDA2,1) > 0 THEN ISNULL(M2_MOEDA2,1) ELSE 1 END"
		        ELSE
		        	cMult:="/CASE WHEN ISNULL(M2_MOEDA5,1) > 0 THEN ISNULL(M2_MOEDA5,1) ELSE 1 END"
				END
			ELSE
		        IF MV_PAR04==2
		        	cMult:="/CASE WHEN ISNULL(M2_MOEDA2,1) > 0 THEN ISNULL(M2_MOEDA2,1) ELSE 1 END"
		        ELSE
		        	cMult:="/CASE WHEN ISNULL(M2_MOEDA2,1) > 0 THEN ISNULL(M2_MOEDA2,1) ELSE 1 END"
				END
			END	  
			      
			cQuery+=" SELECT '"+M0_CODIGO+"' EMPRES, PICTUR, FORMUL2, CONTAG, DESCCCG,	COLUNA,	CLASSE,	IDENT,	CTASUP, NORMAL, ORDEM, " + cEol
			cQuery+=" ISNULL(SUM(DEB01R),0) DEB01R," + cEol 
			cQuery+=" ISNULL(SUM(CRE01R),0) CRE01R," + cEol
			cQuery+=" ISNULL(SUM(DEB02R),0) DEB02R," + cEol
			cQuery+=" ISNULL(SUM(CRE02R),0) CRE02R " + cEol
			cQuery+=" FROM (SELECT CTS_PICTUR PICTUR, CTS_FORMUL FORMUL2, CTS_CONTAG AS CONTAG,	CTS_DESCCG DESCCCG,	CTS_COLUNA COLUNA,	CTS_CLASSE CLASSE,	CTS_IDENT IDENT,	CTS_CTASUP CTASUP, CTS_NORMAL NORMAL, CTS_ORDEM ORDEM," + cEol
		    //valor na moeda original, sendo dolar ou real
			cQuery+=" 	(SELECT SUM(CT2_VALOR)" + cEol
			cQuery+=" 	        FROM "+cCt2Table+" CT2 " + cEol
			cQuery+=" 	        WHERE CT2_DEBITO BETWEEN CTS_CT1INI AND CTS_CT1FIM" + cEol
			cQuery+=" 	        AND D_E_L_E_T_=''" + cEol 
			cQuery+=" 	        AND CT2_MOEDLC='01'" + cEol
			cQuery+=" 	        AND CT2_TPSALD=CTS_TPSALD" + cEol 
			cQuery+=            FQryEnt('D')
			cQuery+=" 	        AND LEFT(CT2_DATA,6)='"+aPeriodo[nK,2]+aPeriodo[nK,1]+"') "+IF(cEmpres=='01',"DEB01R,","DEB02R,") + cEol	        
            //valor convertido para a moeda reverda (real ou dolar conforme o tipo da cotacao escolhida
			cQuery+=" 	(SELECT SUM(CT2_VALOR)" + cEol
			cQuery+=" 	        FROM "+cCt2Table+" CT2 " 
			cQuery+=" 	        LEFT JOIN "+cSM2Table+" SM2 ON "+ cEol
			cQuery+=" 	        CT2_DATA=M2_DATA "
			cQuery+=" 	        AND SM2.D_E_L_E_T_='' "						
			cQuery+=" 	        WHERE CT2_DEBITO BETWEEN CTS_CT1INI AND CTS_CT1FIM" + cEol
			cQuery+=" 	        AND CT2.D_E_L_E_T_=''" + cEol 
			cQuery+=" 	        AND CT2_MOEDLC='02'" + cEol
			cQuery+=" 	        AND CT2_TPSALD=CTS_TPSALD" + cEol  
			cQuery+=            FQryEnt('D')
			cQuery+=" 	        AND LEFT(CT2_DATA,6)='"+aPeriodo[nK,2]+aPeriodo[nK,1]+"') "+IF(cEmpres=='01',"DEB02R,","DEB01R,") + cEol	    
			    
			cQuery+=" 	(SELECT SUM(CT2_VALOR)" + cEol
			cQuery+=" 	        FROM "+cCT2TABLE+" CT2 " + cEol
			cQuery+=" 	        WHERE CT2_CREDIT BETWEEN CTS_CT1INI AND CTS_CT1FIM" + cEol
			cQuery+=" 	        AND D_E_L_E_T_='' " + cEol 
			cQuery+=" 	        AND CT2_MOEDLC='01' " + cEol 
			cQuery+=" 	        AND CT2_TPSALD=CTS_TPSALD" + cEol
			cQuery+=           FQryEnt('C')
			cQuery+=" 	        AND LEFT(CT2_DATA,6)='"+aPeriodo[nK,2]+aPeriodo[nK,1]+"')"+IF(cEmpres=='01',"CRE01R,","CRE02R,") + cEol	        

			cQuery+=" 	(SELECT SUM(CT2_VALOR)" + cEol
			cQuery+=" 	        FROM "+cCt2Table+" CT2 " 
			cQuery+=" 	        LEFT JOIN "+cSM2Table+" SM2 ON "+ cEol
			cQuery+=" 	        CT2_DATA=M2_DATA "
			cQuery+=" 	        AND SM2.D_E_L_E_T_='' "						
			cQuery+=" 	        WHERE CT2_CREDIT BETWEEN CTS_CT1INI AND CTS_CT1FIM" + cEol
			cQuery+=" 	        AND CT2.D_E_L_E_T_=''" + cEol 
			cQuery+=" 	        AND CT2_MOEDLC='02'" + cEol
			cQuery+=" 	        AND CT2_TPSALD=CTS_TPSALD" + cEol  
			cQuery+=            FQryEnt('C')
			cQuery+=" 	        AND LEFT(CT2_DATA,6)='"+aPeriodo[nK,2]+aPeriodo[nK,1]+"')"+IF(cEmpres=='01',"CRE02R","CRE01R") + cEol	    

			cQuery+=" FROM CTS010 CTS" + cEol
			cQuery+=" WHERE CTS.D_E_L_E_T_=''" + cEol
			cQuery+=" AND CTS_CODPLA='"+mv_par01+"'" + cEol
			cQuery+=" AND CTS_CLASSE='2') AS TBL"+ cEol
			cQuery+=" GROUP BY CONTAG,DESCCCG,COLUNA,CLASSE,IDENT,CTASUP,NORMAL,ORDEM,FORMUL2,PICTUR " + cEol
			
			cQuery+=" UNION ALL"+ cEol
			
			cQuery+=" SELECT '"+M0_CODIGO+"' EMPRES, CTS_PICTUR PICTUR, CTS_FORMUL FORMUL2, CTS_CONTAG AS CONTAG,	CTS_DESCCG DESCCCG,	CTS_COLUNA COLUNA,	CTS_CLASSE CLASSE,	CTS_IDENT IDENT,	CTS_CTASUP CTASUP,	CTS_NORMAL NORMAL, CTS_ORDEM ORDEM, 0 DEB01R, 0 DEB02R,0 CRE01R, 0 CRE02R " + cEol
			cQuery+=" FROM CTS010 CTS "+ cEol
			cQuery+=" WHERE CTS.D_E_L_E_T_=''" + cEol
			cQuery+=" AND CTS_CODPLA='"+MV_PAR01+"'" + cEol
			cQuery+=" AND CTS_CLASSE='1'"
	
			dbSkip()
	
		Enddo    
		
		dbSelectArea("SM0")
		dbGoTo(SM0RECNO)
		cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
		
		MemoWrite("\ecor100.sql",cQuery)
		cQuery := ChangeQuery( cQuery )    
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T. )
		
		cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
		
		dbSelectArea( "TRB" )
		COUNT TO nRec
		dbGoTop()   
		
		cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
		
		oReport:SetMeter(nRec)
		oReport:SetMsgPrint("Buscando Registros de Contas ")
		
		//----------------------------------------------
		//FACO A TRANSPOSICAO PARA O VETOR ARELAT, ACUMULANDO CONTAS IGUAIS
		//--------------------------------------------------------
		While !EoF()
			oReport:IncMeter(1)
			
			nPos := aScan(aRelat,{|x| x[POSANO]+x[POSMES]+x[POSCONTAG] == aPeriodo[nK,2]+aPeriodo[nK,1]+CONTAG})
			
			If nPos==0
				Aadd(aRelat,Array(25))
				nTam:=Len(aRelat)
				
				aRelat[nTam,POSANO]		:=aPeriodo[nK,2]
				aRelat[nTam,POSMES]		:=aPeriodo[nK,1]
				aRelat[nTam,POSLEVEL]   :=len(alltrim(CONTAG))
				aRelat[nTam,POSCONTAG]	:=CONTAG
				aRelat[nTam,POSDESCCG]	:=DESCCCG
				aRelat[nTam,POSCOLUNA]	:=COLUNA
				aRelat[nTam,POSCLASSE]	:=CLASSE
				aRelat[nTam,POSIDENT]	:=IDENT
				aRelat[nTam,POSCTASUP]	:=CTASUP
				aRelat[nTam,POSNORMAL]	:=NORMAL
				aRelat[nTam,POSDEB01R]	:=DEB01R
				aRelat[nTam,POSDEB02R]	:=DEB02R
				aRelat[nTam,POSANTDEB]	:=0
				aRelat[nTam,POSCRE01R]	:=CRE01R
				aRelat[nTam,POSCRE02R]	:=CRE02R
				aRelat[nTam,POSANTCRE]	:=0
				aRelat[nTam,POSSLDANT]	:=0
				aRelat[nTam,POSVLR01R]	:=0
				aRelat[nTam,POSORDEM]	:=ORDEM
				aRelat[nTam,POSFORMUL2]	:=FORMUL2
				aRelat[nTam,POSPICTUR]	:=PICTUR
			Else
				aRelat[nPos,POSDEB01R]:=aRelat[nPos,POSDEB01R] + DEB01R
				aRelat[nPos,POSCRE01R]:=aRelat[nPos,POSCRE01R] + CRE01R
				aRelat[nPos,POSDEB02R]:=aRelat[nPos,POSDEB02R] + DEB02R
				aRelat[nPos,POSCRE02R]:=aRelat[nPos,POSCRE02R] + CRE02R
			End
			
			//faco a carga dos periodos totalizadores-TRIMESTRE
			
			If aPeriodo[nK,1]$"01/02/03"
				cMesTot:="1TR"
			End
			If aPeriodo[nK,1]$"04/05/06"
				cMesTot:="2TR"
			End            
			If aPeriodo[nK,1]$"07/08/09"
				cMesTot:="3TR"
			End
			If aPeriodo[nK,1]$"10/11/12"
				cMesTot:="4TR"
			End
						
			nPos := aScan(aRelat,{|x| x[POSANO]+x[POSMES]+x[POSCONTAG] == aPeriodo[nK,2]+cMesTot+CONTAG})
			
			If nPos==0
				Aadd(aRelat,Array(25))
				nTam:=Len(aRelat)
				//alert('novo '+cMesTot+" "+aPeriodo[nK,2])
				
				aRelat[nTam,POSANO]		:=aPeriodo[nK,2]
				aRelat[nTam,POSMES]		:=cMesTot
				aRelat[nTam,POSCONTAG]	:=CONTAG
				aRelat[nTam,POSDESCCG]	:=DESCCCG
				aRelat[nTam,POSCOLUNA]	:=COLUNA
				aRelat[nTam,POSCLASSE]	:=CLASSE
				aRelat[nTam,POSIDENT]	:=IDENT
				aRelat[nTam,POSCTASUP]	:=CTASUP
				aRelat[nTam,POSNORMAL]	:=NORMAL
				aRelat[nTam,POSDEB01R]	:=DEB01R
				aRelat[nTam,POSDEB02R]	:=DEB02R
				aRelat[nTam,POSANTDEB]	:=0
				aRelat[nTam,POSCRE01R]	:=CRE01R
				aRelat[nTam,POSCRE02R]	:=CRE02R
				aRelat[nTam,POSANTCRE]	:=0
				aRelat[nTam,POSSLDANT]	:=0
				aRelat[nTam,POSVLR01R]	:=0
				aRelat[nTam,POSORDEM]	:=ORDEM
				aRelat[nTam,POSFORMUL2]	:=FORMUL2
				aRelat[nTam,POSPICTUR]	:=PICTUR
			Else
				aRelat[nPos,POSDEB01R]:=aRelat[nPos,POSDEB01R] + DEB01R
				aRelat[nPos,POSCRE01R]:=aRelat[nPos,POSCRE01R] + CRE01R
				aRelat[nPos,POSDEB02R]:=aRelat[nPos,POSDEB02R] + DEB02R
				aRelat[nPos,POSCRE02R]:=aRelat[nPos,POSCRE02R] + CRE02R
			End

			//faco a carga dos periodos totalizadores-SEMESTRE
			
			If aPeriodo[nK,1]$"01/02/03/04/05/06"
				cMesTot:="1SEM"
			End
			If aPeriodo[nK,1]$"07/08/09/10/11/12"
				cMesTot:="2SEM"
			End
						
			nPos := aScan(aRelat,{|x| x[POSANO]+x[POSMES]+x[POSCONTAG] == aPeriodo[nK,2]+cMesTot+CONTAG})
			
			If nPos==0
				Aadd(aRelat,Array(25))
				nTam:=Len(aRelat)
				//alert('novo s'+cMesTot+" "+aPeriodo[nK,2])
				
				aRelat[nTam,POSANO]		:=aPeriodo[nK,2]
				aRelat[nTam,POSMES]		:=cMesTot
				aRelat[nTam,POSCONTAG]	:=CONTAG
				aRelat[nTam,POSDESCCG]	:=DESCCCG
				aRelat[nTam,POSCOLUNA]	:=COLUNA
				aRelat[nTam,POSCLASSE]	:=CLASSE
				aRelat[nTam,POSIDENT]	:=IDENT
				aRelat[nTam,POSCTASUP]	:=CTASUP
				aRelat[nTam,POSNORMAL]	:=NORMAL
				aRelat[nTam,POSDEB01R]	:=DEB01R
				aRelat[nTam,POSDEB02R]	:=DEB02R
				aRelat[nTam,POSANTDEB]	:=0
				aRelat[nTam,POSCRE01R]	:=CRE01R
				aRelat[nTam,POSCRE02R]	:=CRE02R
				aRelat[nTam,POSANTCRE]	:=0
				aRelat[nTam,POSSLDANT]	:=0
				aRelat[nTam,POSVLR01R]	:=0
				aRelat[nTam,POSORDEM]	:=ORDEM
				aRelat[nTam,POSFORMUL2]	:=FORMUL2
				aRelat[nTam,POSPICTUR]	:=PICTUR
			Else
				
				aRelat[nPos,POSDEB01R]:=aRelat[nPos,POSDEB01R] + DEB01R
				aRelat[nPos,POSCRE01R]:=aRelat[nPos,POSCRE01R] + CRE01R

				aRelat[nPos,POSDEB02R]:=aRelat[nPos,POSDEB02R] + DEB02R
				aRelat[nPos,POSCRE02R]:=aRelat[nPos,POSCRE02R] + CRE02R
			End

			//faco a carga dos periodos totalizadores-ANUAL
			
			cMesTot:="ANU"
						
			nPos := aScan(aRelat,{|x| x[POSANO]+x[POSMES]+x[POSCONTAG] == aPeriodo[nK,2]+cMesTot+CONTAG})
			
			If nPos==0
				Aadd(aRelat,Array(25))
				nTam:=Len(aRelat)
				//alert('novo '+cMesTot+" "+aPeriodo[nK,2])
				
				aRelat[nTam,POSANO]		:=aPeriodo[nK,2]
				aRelat[nTam,POSMES]		:=cMesTot
				aRelat[nTam,POSCONTAG]	:=CONTAG
				aRelat[nTam,POSDESCCG]	:=DESCCCG
				aRelat[nTam,POSCOLUNA]	:=COLUNA
				aRelat[nTam,POSCLASSE]	:=CLASSE
				aRelat[nTam,POSIDENT]	:=IDENT
				aRelat[nTam,POSCTASUP]	:=CTASUP
				aRelat[nTam,POSNORMAL]	:=NORMAL
				aRelat[nTam,POSDEB01R]	:=DEB01R
				aRelat[nTam,POSDEB02R]	:=DEB02R
				aRelat[nTam,POSANTDEB]	:=0
				aRelat[nTam,POSCRE01R]	:=CRE01R
				aRelat[nTam,POSCRE02R]	:=CRE02R
				aRelat[nTam,POSANTCRE]	:=0
				aRelat[nTam,POSSLDANT]	:=0
				aRelat[nTam,POSVLR01R]	:=0
				aRelat[nTam,POSORDEM]	:=ORDEM
				aRelat[nTam,POSFORMUL2]	:=FORMUL2
				aRelat[nTam,POSPICTUR]	:=PICTUR
			Else
				aRelat[nPos,POSDEB01R]:=aRelat[nPos,POSDEB01R] + DEB01R
				aRelat[nPos,POSCRE01R]:=aRelat[nPos,POSCRE01R] + CRE01R
				aRelat[nPos,POSDEB02R]:=aRelat[nPos,POSDEB02R] + DEB02R
				aRelat[nPos,POSCRE02R]:=aRelat[nPos,POSCRE02R] + CRE02R
			End

			dbSkip()
	
		EndDo
		TRB->(dbCloseArea())                                                                         
	Next  
	
	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)

	//------------------------------------------
	//FACO O ACUMULO NAS CONTAS SUPERIORAS
	//----------------------------------------------
	For nK:=1 to Len(aRelat)
        IF aRelat[nK,POSCLASSE]=='1' //sintetica
        	Loop
        End                 
      	cAuxMes:=aRelat[nK,POSMES]     
       	cAuxAno:=aRelat[nK,POSANO]     
        
		fSomaSup(aRelat[nK,POSCTASUP] , aRelat[nK,POSDEB01R], aRelat[nK,POSCRE01R], aRelat[nK,POSDEB02R], aRelat[nK,POSCRE02R] )  //cta sup, deb, cred
	Next 
	
	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)

	//----------------------------------------------
	//FACO O CALCULO DO SALDO ATUAL
	//--------------------------------------------
	For nK:=1 to Len(aRelat)
		nSaldoF01:=0
		nSaldoF02:=0
    	IF aRelat[nK,POSNORMAL]='1' //condicao normal1- deb 2-cred
            nSaldoF01:=aRelat[nK,POSDEB01R]-aRelat[nK,POSCRE01R]
            nSaldoF02:=aRelat[nK,POSDEB02R]-aRelat[nK,POSCRE02R]
        ELSEIF aRelat[nK,POSNORMAL]='2'
           	nSaldoF01:=aRelat[nK,POSCRE01R]-aRelat[nK,POSDEB01R]
           	nSaldoF02:=aRelat[nK,POSCRE02R]-aRelat[nK,POSDEB02R]
        END
        aRelat[nK,POSVLR01R]:=nSaldoF01
        aRelat[nK,POSVLR02R]:=nSaldoF02
	Next	          
	                    
	aRelat := aSort(aRelat,,, { |x, y| x[POSANO]+X[POSMES]+x[POSORDEM] < Y[POSANO]+Y[POSMES]+Y[POSORDEM] }) 
	
	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)

	//------------------------------------------
	//PROCESSO AS FORMULAS
	//----------------------------------------------
	For nK:=1 to Len(aRelat)
        IF aRelat[nK,POSCLASSE]=='1' //sintetica
        	Loop
        End         
        If !empty(aRelat[nK,POSFORMUL2])  
        	cAuxMes:=aRelat[nK,POSMES]     
        	cAuxAno:=aRelat[nK,POSANO]     
			cPreReal:="R"
			cTpMoeda:="01" 
			aRelat[nK,POSVLR01R]:=&(aRelat[nK,POSFORMUL2])
			
			cPreReal:="R"
			cTpMoeda:="02"
			aRelat[nK,POSVLR02R]:=&(aRelat[nK,POSFORMUL2])

		End
	Next 
	
	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
	
	oReport:IncMeter(1)
	
	If Len(aRelat)>0
		R100EXC(aRelat) //Método de importação
	EndIf

Return Nil

//----------------------------------------------------
Static Function R100EXC(aRelat)
//----------------------------------------------------                 
Local nX
Local np
local nk
local ni
	aStruct:={"CT1_CONTA","CT1_DESC01","CTS_PICTUR","LEVEL"}
	_aCampos:={}

	For nX := 1 to Len(aStruct)
		iF aStruct[nX]$"LEVEL"
			aAdd(_aCampos,{"LEVEL","N",2,0})
	
		ELSE
			aTamSX3 := TamSX3(aStruct[nX])
			aAdd(_aCampos,{aStruct[nX],aTamSX3[3],aTamSX3[1],aTamSX3[2]})
		END
	Next nX


	oSecti1:= TRSection():New(oReport, "Colunas", "CT1", NIL, .F., .T.)
	oSecti0:= TRSection():New(oReport, "Colunas", "CT1", NIL, .F., .T.)
		
	TRCell():New(oSecti1,"CT1_CONTA"  		,"TRABA"	,"Account"			, 	,TamSX3("CTS_CONTAG")[1])
	TRCell():New(oSecti1,"CT1_DESC01"  		,"TRABA"	,"Description"		, 	,TamSX3("CT1_DESC01")[1])
	TRCell():New(oSecti1,"LEVEL"  	   		,"TRABA"	,"Level"	 		, 	,2)

	TRCell():New(oSecti0,"CT1_CONTA"  		,"TRABA"	,"Account"			, 	,TamSX3("CTS_CONTAG")[1])
	TRCell():New(oSecti0,"CT1_DESC01"  		,"TRABA"	,"Description"		, 	,TamSX3("CT1_DESC01")[1])
	TRCell():New(oSecti0,"LEVEL"  	   		,"TRABA"	,"Level"	 		, 	,2)
	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
	For nK:=1 to Len(aPeriodo)
		//realizado em dolar
		cCampo:="RD"+aPeriodo[nK,2]+aPeriodo[nK,1]
		TRCell():New(oSecti1,cCampo	,"TRABA" ,"US$ - "+aPeriodo[nK,2]+aPeriodo[nK,1],"@E 999,999,999.99"	,20 )
		TRCell():New(oSecti0,cCampo	,"TRABA" ,"US$ - "+aPeriodo[nK,2]+aPeriodo[nK,1],"@E 999,999,999.99"	,20 )
		aAdd(_aCampos,{cCampo,"N",11,2})
		
		//realizado em reais
		cCampo:="RR"+aPeriodo[nK,2]+aPeriodo[nK,1]
		TRCell():New(oSecti1,cCampo	,"TRABA" ,"R$ - "+aPeriodo[nK,2]+aPeriodo[nK,1],"@E 999,999,999.99"	,20 )
		TRCell():New(oSecti0,cCampo	,"TRABA" ,"R$ - "+aPeriodo[nK,2]+aPeriodo[nK,1],"@E 999,999,999.99"	,20 )
		aAdd(_aCampos,{cCampo,"N",11,2})
		
	    cAno :=aPeriodo[nK,2]
	    cTrim:="xxx"
	    cSeme:="xxx"
	    cAnual:="xxx"
		
		If aPeriodo[nK,1]$"03"
			cTrim:="1TR"
		Elseif aPeriodo[nK,1]$"06"
			cTrim:="2TR"
		Elseif aPeriodo[nK,1]$"09"
			cTrim:="3TR"
		Elseif aPeriodo[nK,1]$"12"
			cTrim:="4TR"        
		End

		If aPeriodo[nK,1]$"06"
			cSeme:="1SEM"
		Elseif aPeriodo[nK,1]$"12"
			cSeme:="2SEM"
		End
	
		if aPeriodo[nK,1]$"12"
			cAnual:="ANU"
		End       

		//campos adicionais dos periodos totalizadores
		For nP:=1 to Len(aPerAdic)  
			If (aPerAdic[nP,1]<>cAno+cTrim) .and.; 
				(aPerAdic[nP,1]<>cAno+cSeme) .and.;
				(aPerAdic[nP,1]<>cAno+cAnual)
			   
				loop
			End                                                
			
			If aPerAdic[nP,5]
				loop
			End
	
			aPerAdic[nP,5]:=.t. //indica que ja inclui a coluna
			
			//realizado em dolar
			cCampo:="RD"+aPerAdic[nP,1]
			TRCell():New(oSecti1,cCampo	,"TRABA" ,"US$ - "+aPerAdic[nP,4],"@E 999,999,999.99"	,20 )
			TRCell():New(oSecti0,cCampo	,"TRABA" ,"US$ - "+aPerAdic[nP,4],"@E 999,999,999.99"	,20 )
			aAdd(_aCampos,{cCampo,"N",11,2})
			
			//previsto em reas
			cCampo:="RR"+aPerAdic[nP,1]
			TRCell():New(oSecti1,cCampo	,"TRABA" ,"R$ - "+aPerAdic[nP,4],"@E 999,999,999.99"	,20 )
			TRCell():New(oSecti0,cCampo	,"TRABA" ,"R$ - "+aPerAdic[nP,4],"@E 999,999,999.99"	,20 )
			aAdd(_aCampos,{cCampo,"N",11,2})
		next	

	next 
	
	//campos adicionais dos periodos totalizadores
	For nP:=1 to Len(aPerAdic)  
		If aPerAdic[nP,5]
			loop
		End
		
		aPerAdic[nP,5]:=.t. //indica que ja inclui a coluna
		
		//realizado em dolar
		cCampo:="RD"+aPerAdic[nP,1]
		TRCell():New(oSecti1,cCampo	,"TRABA" ,"US$ - "+aPerAdic[nP,4],"@E 999,999,999.99"	,20 )
		TRCell():New(oSecti0,cCampo	,"TRABA" ,"US$ - "+aPerAdic[nP,4],"@E 999,999,999.99"	,20 )
		aAdd(_aCampos,{cCampo,"N",11,2})
		
		//previsto em reas
		cCampo:="RR"+aPerAdic[nP,1]
		TRCell():New(oSecti1,cCampo	,"TRABA" ,"R$ - "+aPerAdic[nP,4],"@E 999,999,999.99"	,20 )
		TRCell():New(oSecti0,cCampo	,"TRABA" ,"R$ - "+aPerAdic[nP,4],"@E 999,999,999.99"	,20 )
		aAdd(_aCampos,{cCampo,"N",11,2})
	next	
	
	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
		              
	aAdd(_aCampos,{"ORDEM","C",10,0})

	_cArqTrab := CriaTrab(_aCampos,.T.)

	dbUseArea(.T.,"DBFCDX",_cArqTrab,"TRABA",.T.,.F.)

	IndRegua("TRABA",CriaTrab(Nil,.F.),"CT1_CONTA",,,OemToAnsi("Criando Índice Temporário..."))
	
	oSecti1:SetPageBreak(.t.)
	oSecti1:SetHeaderSection(.t.)

	oReport:SetMeter( Len(aRelat) )
	oReport:SetMsgPrint("Gerando Relatório ")
	
	//oSecti1:Init()
	//oSecti0:Init()

	dbSelectArea("TRABA")
	dbSetOrder(1)
	For nI:=1 to Len(aRelat)  

		If !dbSeek(aRelat[nI,POSCONTAG],.f.)
			Reclock("TRABA",.t.)
			TRABA->CT1_CONTA  := aRelat[nI,POSCONTAG]
			TRABA->CT1_DESC01 := aRelat[nI,POSDESCCG]
			TRABA->CTS_PICTUR := aRelat[nI,POSPICTUR]
			TRABA->ORDEM	  := aRelat[nI,POSORDEM]
			TRABA->LEVEL	  := aRelat[nI,POSLEVEL]
		Else   
			Reclock("TRABA",.F.)
		End 
		
		cCampo:="RR"+aRelat[nI,POSANO]+arelat[nI,POSMES]
		&(cCampo):=arelat[nI,POSVLR01R]
		
		cCampo:="RD"+aRelat[nI,POSANO]+arelat[nI,POSMES]
		&(cCampo):=arelat[nI,POSVLR02R]
		msunlock()
		
	Next        
	         
	//elimino linhas zeradas
	If MV_PAR30==1
		dbSelectArea("TRABA")
		dbSetOrder(1)
		dbGoTop()                       
		While !eof()    
			lZero:=.T.     
			For nK:=1 to Len(aPeriodo)
				cCampo:="RR"+aPeriodo[nK,2]+aPeriodo[nK,1]
				If &(cCampo)<>0
					lZero:=.F.
				End
				cCampo:="RD"+aPeriodo[nK,2]+aPeriodo[nK,1]
				If &(cCampo)<>0
					lZero:=.F.
				End
			Next
			
			If lZero.and.!vldPrint(TRABA->CT1_CONTA) 
				Reclock("TRABA",.f.)
				dbDelete()
				MsUnlock()
 			End
 			DBSKIP()
 		END
	END

	//EXECUTA A IMPRESSAO
	IndRegua("TRABA",CriaTrab(Nil,.F.),"ORDEM",,,OemToAnsi("Criando Índice Temporário..."))
	
	If oReport:nDevice == 4 //excel
		oSecti0:Init()
		oSecti0:Printline(,,.T.)
		oSecti0:Finish()
		
		oSecti1:Init()           
		oSecti1:SetHeaderSection(.F.)
	else
		oSecti1:Init()           
	
	End	
	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10)
	dbGoTop()                       
	While !eof()         
		IF !EMPTY(CTS_PICTUR)
			For nK:=1 to Len(aPeriodo)
				cCampo:="RR"+aPeriodo[nK,2]+aPeriodo[nK,1]
				oSecti1:Cell(cCampo):SetPicture(CTS_PICTUR)
				
				cCampo:="RD"+aPeriodo[nK,2]+aPeriodo[nK,1]
				oSecti1:Cell(cCampo):SetPicture(CTS_PICTUR)
			Next

			oReport:IncMeter(1)
			oSecti1:Printline(,,.T.)                          

			For nK:=1 to Len(aPeriodo)
				cCampo:="RR"+aPeriodo[nK,2]+aPeriodo[nK,1]
				oSecti1:Cell(cCampo):SetPicture("@E 999,999,999.99")
				
				cCampo:="RD"+aPeriodo[nK,2]+aPeriodo[nK,1]
				oSecti1:Cell(cCampo):SetPicture("@E 999,999,999.99")
			Next

		else
		
			oReport:IncMeter(1)
			oSecti1:Printline(,,.T.)                          
			
		End
		dbSkip()
	End
	cLogProc+="Passo "+Str(++nPasso,2)+" em "+dtoc(ddatabase)+" "+Time()+chr(13)+chr(10) 
	MemoWrite("\ecor100.log",cLogProc)

	oSecti1:Finish()
	oReport:EndPage()
	oReport:IncMeter(1) 
	dbSelectArea("TRABA")
	dbCloseArea()
		
Return
//-------------------
Static Function CriaSx1( cPerg )
//-------------------
	Local aP      := {}
	Local aHelp   := {}
	Local nI      := 0
	Local cSeq    := ""
	Local cMvCh   := ""
	Local cMvPar  := ""

	//		Texto Pergunta	                 Tipo Tam Dec G=get ou C=Choice  	Val		F3		Def01	Def02	Def03	Def04	Def05
	aAdd( aP,{	"Visão Gerencial"			,"C",	3,  00,	"G",	"",		"",		"",		"",		"",		"",		""})  
	aAdd( aHelp,{"Informe a Visão Gerencial "})  							
	
	aAdd( aP,{	"Data Inicial"				,"D",	8,  00,	"G",	"",		"",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  										
	
	aAdd( aP,{	"Data Final"				,"D",	8,  00,	"G",	"",		"",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  											
	
	aAdd( aP,{	"Cotação Valores Realizados","N",	1,  00,	"C",	"",		"",		"Previsto",		"Real",		"",		"",		""})
	aAdd( aHelp,{""})  											
	
	aAdd( aP,{	"Cotação Valores Orçados"	,"N",	1,  00,	"C",	"",		"",		"Previsto",		"Real",		"",		"",		""})
	aAdd( aHelp,{""})  						
						
	aAdd( aP,{	"Grupo de Empresas"			,"C",20,  00,	"G",	"",		"",		"",		"",		"",		"",		""})  
	aAdd( aHelp,{"Informe as empresas entre barras (/). Branco=Todos"})  							

	aAdd( aP,{	"Cost Center From"				,"C",9,  00,	"G",	"",		"CTT",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  											

	aAdd( aP,{	"Cost Center Until"				,"C",9,  00,	"G",	"",		"CTT",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  		 
										
	aAdd( aP,{	"Area From (Classe Valor)"		,"C",9,  00,	"G",	"",		"CTH",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  											

	aAdd( aP,{	"Area Until (Classe Valor)"		,"C",9,  00,	"G",	"",		"CTH",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  											

	aAdd( aP,{	"Office From (Item Contabil)"	,"C",9,  00,	"G",	"",		"CTD",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  											

	aAdd( aP,{	"Office Until (Item Contabil)"	,"C",9,  00,	"G",	"",		"CTD",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	  
	
	aAdd( aP,{	"Country From (Ent Ctb 05)"		,"C",16, 00,	"G",	"",		"CV0",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	  
	
	aAdd( aP,{	"Country Until (Ent Ctb 05)"	,"C",16, 00,	"G",	"",		"CV0",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	  

	aAdd( aP,{	"Region From (Ent Ctb 06)"		,"C",16, 00,	"G",	"",		"CV0",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	  
	
	aAdd( aP,{	"Region Until (Ent Ctb 06)"		,"C",16, 00,	"G",	"",		"CV0",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	  
											
	aAdd( aP,{	"Role From (Ent Ctb 07)"		,"C",16, 00,	"G",	"",		"CV0",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	  

	aAdd( aP,{	"Role Until (Ent Ctb 07)"		,"C",16, 00,	"G",	"",		"CV0",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	  

	aAdd( aP,{	"Employee (Ent Ctb 08)"			,"C",16, 00,	"G",	"",		"CV0",		"",		"",		"",		"",		""})
	aAdd( aHelp,{"Empty for all employees"})  	  

	aAdd( aP,{	"Category From (Ent Ctb 09)"	,"C",16, 00,	"G",	"",		"CV0",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	  

	aAdd( aP,{	"Category Until (Ent Ctb 09)"	,"C",16, 00,	"G",	"",		"CV0",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	  

	aAdd( aP,{	"Account ID From (Ent Ctb 10)" 	,"C",16, 00,	"G",	"",		"SZ3",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	  

	aAdd( aP,{	"Account ID Until (Ent Ctb 10)" ,"C",16, 00,	"G",	"",		"SZ3",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	                      

	aAdd( aP,{	"Account ID (Individual)" ,"C",99, 00,	"G",	"",		"",		"",		"",		"",		"",		""})
	aAdd( aHelp,{""})  	                      

	aAdd( aP,{	"Budget Class Debit  " 	   		,"C", 6, 00,	"G",	"",		"AK6",		"",		"",		"",		"",		""})
	aAdd( aHelp,{"Empty for all Budget Class"})  	  
	
	aAdd( aP,{	"Budget Class Credit  "    		,"C", 6, 00,	"G",	"",		"AK6",		"",		"",		"",		"",		""})
	aAdd( aHelp,{"Empty for all Budget Class"})  	  

	aAdd( aP,{	"Operation Credit  "   			,"C",10, 00,	"G",	"",		"AKF",		"",		"",		"",		"",		""})
	aAdd( aHelp,{"Empty for all Operation"})  	  

	aAdd( aP,{	"Operation Debit  "   			,"C",10, 00,	"G",	"",		"AKF",		"",		"",		"",		"",		""})
	aAdd( aHelp,{"Empty for all Operation"})  	                                                                                
	
	aAdd( aP,{	"Budget Unit (Client) "			,"C",12, 00,	"G",	"",		"AMF",		"",		"",		"",		"",		""})
	aAdd( aHelp,{"Empty for all Budget Unit"})  	                                                                                

	aAdd( aP,{	"Exibe Linhas Zeradas"			,"N",	1,  00,	"C",	"",		"",		"Yes",		"No",		"",		"",		""})  
	aAdd( aHelp,{"Exibe Linhas Zeradas "})  							

	aAdd( aP,{	"Intercompany Invoicing"			,"N",	1,  00,	"C",	"",		"",		"Yes",		"No",		"",		"",		""})  
	aAdd( aHelp,{"Intercompany Invoicing "})  							
 
	aAdd( aP,{	"Comissioned "			,"C",20, 00,	"G",	"",		"SB1",		"",		"",		"",		"",		""})
	aAdd( aHelp,{"Comissioned"})  	                                                                                

	For nI := 1 To Len( aP )
		cSeq	:= StrZero( nI,2,0 )
		cMvPar	:= "MV_PAR" + cSeq
		cMvCh	:= "mv_ch" + IiF( nI<=9,Chr(nI+48),Chr(nI+87) )
        dbSelectArea("SX1")
        dbSetOrder(1)
        If DbSeek(cPerg+cSeq)
        	loop
        End  
		SX1->( RecLock( 'SX1', .t. ) )
		SX1->X1_GRUPO   := cPerg
		SX1->X1_PERGUNT := aP[nI,1]
		SX1->X1_PERSPA := aP[nI,1]
		SX1->X1_PERENG := aP[nI,1]
		SX1->X1_ORDEM   := cSeq
		SX1->X1_TIPO    := aP[nI,2]
		SX1->X1_VARIAVL := cMvCh
		SX1->X1_GSC     := aP[nI,5]
		SX1->X1_TAMANHO := aP[nI,3]
		SX1->X1_F3	    := aP[nI,7]
		SX1->X1_VAR01   := cMvPar
		SX1->X1_DEF01   :=aP[nI,8] 
		SX1->X1_DEFSPA1 :=aP[nI,8] 
		SX1->X1_DEFENG1 :=aP[nI,8] 
		SX1->X1_DEF02   :=aP[nI,9] 
		SX1->X1_DEFSPA2 :=aP[nI,9] 
		SX1->X1_DEFENG2 :=aP[nI,9] 
		SX1->X1_DEF03   :=aP[nI,10]
		SX1->X1_DEFSPA3 :=aP[nI,10]
		SX1->X1_DEFENG3 :=aP[nI,10]
		SX1->X1_DEF04   :=aP[nI,11]
		SX1->X1_DEFSPA4 :=aP[nI,11]
		SX1->X1_DEFENG4 :=aP[nI,11]
		SX1->X1_DEF05   :=aP[nI,12]
		SX1->X1_DEFSPA5 :=aP[nI,12]
		SX1->X1_DEFENG5 :=aP[nI,12]

		SX1->( MsUnlock() )

	Next nI

Return
/*
//---------------------------------------------------------------------
Static Function fSomaSup(cCtaSup, nDeb01R, nCred01R,nDeb02R,nCred02R)
//---------------------------------------------------------------------
	Local nPos := aScan(aRelat,{|x| x[POSCONTAG] + x[POSMES] + x[POSANO]== cCtaSup+cAuxMes+cAuxAno})  
	If Empty(cCtaSup)
		Return 
	End
	
	If nPos==0
		Aadd(aRelat,array(25) )
		aRelat[nTam,POSANO]		:="9999"
		aRelat[nTam,POSMES]		:="99"
		aRelat[nTam,POSCONTAG]	:=cCtaSup
		aRelat[nTam,POSDESCCG]	:="SEM CONTA SUPE"
		aRelat[nTam,POSCOLUNA]	:="1"
		aRelat[nTam,POSCLASSE]	:="1"
		aRelat[nTam,POSIDENT]	:="1"
		aRelat[nTam,POSCTASUP]	:=""
		aRelat[nTam,POSNORMAL]	:="1"
		aRelat[nTam,POSDEB01R]	:=nDeb01R
		aRelat[nTam,POSANTDEB]	:=0
		aRelat[nTam,POSCRE01R]	:=nCred01R
		aRelat[nTam,POSANTCRE]	:=0
		aRelat[nTam,POSSLDANT]	:=0
		aRelat[nTam,POSVLR01R]	:=0
		aRelat[nTam,POSORDEM]	:="999999"
		aRelat[nTam,POSFORMUL2]	:=""

	ELSE    
		aRelat[nPos,POSDEB01R]:=aRelat[nPos,POSDEB01R] + nDeb01R
		aRelat[nPos,POSCRE01R]:=aRelat[nPos,POSCRE01R] + nCred01R
		aRelat[nPos,POSDEB02R]:=aRelat[nPos,POSDEB02R] + nDeb02R
		aRelat[nPos,POSCRE02R]:=aRelat[nPos,POSCRE02R] + nCred02R
		
		If !Empty(aRelat[nPos,POSCTASUP])                     
			
	      	cAuxMes:=aRelat[nPos,POSMES]     
	       	cAuxAno:=aRelat[nPos,POSANO]     

		 	fSomaSup(aRelat[nPos,POSCTASUP], nDeb01R, nCred01R,nDeb02R,nCred02R )
		End
	END                   
	
Return*/
//---------------------------------------------------------------------
Static Function fSomaSup(cCtaSup, nDeb01R, nCred01R,nDeb02R,nCred02R)
//---------------------------------------------------------------------
Local nPos 
If Empty(cCtaSup)
	Return
End 
nPos := aScan(aRelat,{|x| x[POSCONTAG] + x[POSMES] + x[POSANO]== cCtaSup+cAuxMes+cAuxAno})

If nPos==0       
	//inclui uma nova conta superiora
	/*
	Aadd(aRelat,array(25) )
	aRelat[nTam,POSANO]		:="9999"
	aRelat[nTam,POSMES]		:="99"
	aRelat[nTam,POSCONTAG]	:="99999"
	aRelat[nTam,POSDESCCG]	:="SEM CONTA SUPE"
	aRelat[nTam,POSCOLUNA]	:="1"
	aRelat[nTam,POSCLASSE]	:="1"
	aRelat[nTam,POSIDENT]	:="1"
	aRelat[nTam,POSCTASUP]	:="888888"
	aRelat[nTam,POSNORMAL]	:="1"
	aRelat[nTam,POSDEB01R]	:=nDeb01R
	aRelat[nTam,POSANTDEB]	:=0
	aRelat[nTam,POSCRE01R]	:=nCred01R
	aRelat[nTam,POSANTCRE]	:=0
	aRelat[nTam,POSSLDANT]	:=0
	aRelat[nTam,POSVLR01R]	:=0
	aRelat[nTam,POSORDEM]	:="999999"
	aRelat[nTam,POSFORMUL2]	:=""    */
	
ELSE
	aRelat[nPos,POSDEB01R]:=aRelat[nPos,POSDEB01R] + nDeb01R
	aRelat[nPos,POSCRE01R]:=aRelat[nPos,POSCRE01R] + nCred01R
	aRelat[nPos,POSDEB02R]:=aRelat[nPos,POSDEB02R] + nDeb02R
	aRelat[nPos,POSCRE02R]:=aRelat[nPos,POSCRE02R] + nCred02R
	
	If !Empty(aRelat[nPos,POSCTASUP])
		
		cAuxMes:=aRelat[nPos,POSMES]
		cAuxAno:=aRelat[nPos,POSANO]
		
		fSomaSup(aRelat[nPos,POSCTASUP], nDeb01R, nCred01R,nDeb02R,nCred02R )
	End
END

Return

//---------------------------------------------------------------------
Static Function CG(cContaG)
//---------------------------------------------------------------------
	Local nPos := aScan(aRelat,{|x| ALLTRIM(x[POSCONTAG])+x[POSMES]+x[POSANO]  == Alltrim(cContaG)+cAuxMes+cAuxAno})    
	NRET:=0 

	If nPos==0
		nRet:=0
	Else   
		If cPreReal=='R'.And.cTpMoeda=='01'
		    nRet:=aRelat[nPos,POSVLR01R]
		End
		If cPreReal=='R'.And.cTpMoeda=='02'
		    nRet:=aRelat[nPos,POSVLR02R]
		End
        //fazer o previsto
	End     
Return nRet

//------------------
Static Function fQryEnt(cSinal)
	Local cQry:=""            
	
	If cSinal=='D'
	
		cQry+=" AND CT2_CCD  BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"+cEol
	 	cQry+=" AND CT2_CLVLDB BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"'"+cEol
	 	cQry+=" AND CT2_ITEMD BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"'"+cEol
	 	cQry+=" AND CT2_EC05DB BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"'"+cEol
	 	cQry+=" AND CT2_EC06DB BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"'"+cEol
	 	cQry+=" AND CT2_EC07DB BETWEEN '"+MV_PAR17+"' AND '"+MV_PAR18+"'"+cEol
	 	IF !EMPTY(MV_PAR19)
		 	cQry+=" AND CT2_EC08DB = '"+MV_PAR19+"'"+cEol
		 END
	 	cQry+=" AND CT2_EC09DB BETWEEN '"+MV_PAR20+"' AND '"+MV_PAR21+"'"+cEol
	 	cQry+=" AND CT2_EC10D BETWEEN '"+MV_PAR22+"' AND '"+MV_PAR23+"'"+cEol
	 	IF !EMPTY(MV_PAR24)
			cQry+=" AND CT2_EC10D IN ("+u_InSql(MV_PAR24)+")" //OBRIGATORIO SEPARAR ENTRE BARRAS 
		END
		       
	 	IF !EMPTY(MV_PAR25)
		 	cQry+=" AND CT2_CLORCD = '"+MV_PAR25+"' "+cEol
		END
	 	IF !EMPTY(MV_PAR26)
		 	cQry+=" AND CT2_CLORCD = '"+MV_PAR26+"' "+cEol
		END
	 	IF !EMPTY(MV_PAR27)
		 	cQry+=" AND CT2_OPERD = '"+MV_PAR27+"' "+cEol
		 END
	 	IF !EMPTY(MV_PAR28)
	 		cQry+=" AND CT2_OPERD = '"+MV_PAR28+"' "+cEol
	 	END
	 	IF !EMPTY(MV_PAR29)
		 	cQry+=" AND CT2_UNORCD = '"+MV_PAR29+"' "+cEol
		 end
		 IF MV_PAR31==2  
		 	cQry+=" AND (SELECT CT1_GRUPO FROM CT1"+SM0->M0_CODIGO+"0 CT1 WHERE CT2_DEBITO=CT1_CONTA AND CT1.D_E_L_E_T_='')<>'001' "+cEol
		 END           
		 IF !Empty(MV_PAR32 )
		 	cQry+=" AND EXISTS (SELECT Z5_EC10 FROM SZ5010 SZ5, SZ3010 SZ3 WHERE SZ3.D_E_L_E_T_='' AND SZ5.D_E_L_E_T_='' AND Z3_CODIGO=CT2_EC10D AND Z5_EC10=CASE SZ3.Z3_MASTER WHEN '' THEN SZ3.Z3_CODIGO ELSE SZ3.Z3_MASTER END AND CT2_DATA BETWEEN Z5_DTINI AND Z5_DTFIM AND Z5_VEND='"+MV_PAR32+"') "+cEol
		 END      
	else
		cQry+=" AND CT2_CCC  BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'"+cEol
	 	cQry+=" AND CT2_CLVLCR BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"'"+cEol
	 	cQry+=" AND CT2_ITEMC BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"'"+cEol
	 	cQry+=" AND CT2_EC05CR BETWEEN '"+MV_PAR13+"' AND '"+MV_PAR14+"'"+cEol
	 	cQry+=" AND CT2_EC06CR BETWEEN '"+MV_PAR15+"' AND '"+MV_PAR16+"'"+cEol
	 	cQry+=" AND CT2_EC07CR BETWEEN '"+MV_PAR17+"' AND '"+MV_PAR18+"'"+cEol
	 	IF !EMPTY(MV_PAR19)
		 	cQry+=" AND CT2_EC08CR = '"+MV_PAR19+"'"+cEol
		 END
	 	cQry+=" AND CT2_EC09CR BETWEEN '"+MV_PAR20+"' AND '"+MV_PAR21+"'"+cEol
	 	cQry+=" AND CT2_EC10C BETWEEN '"+MV_PAR22+"' AND '"+MV_PAR23+"'"+cEol
//	 	cQry+=" AND CT2_CLORCC BETWEEN '"+MV_PAR24+"' AND '"+MV_PAR25+"'"+cEol
	 	IF !EMPTY(MV_PAR24)
			cQry+=" AND CT2_EC10C IN ("+u_InSql(MV_PAR24)+")" //OBRIGATORIO SEPARAR ENTRE BARRAS 
		END
	 	IF !EMPTY(MV_PAR25)
		 	cQry+=" AND CT2_CLORCC = '"+MV_PAR25+"' "+cEol
		END
	 	IF !EMPTY(MV_PAR26)
		 	cQry+=" AND CT2_CLORCC = '"+MV_PAR26+"' "+cEol
		END
	 	IF !EMPTY(MV_PAR27)
		 	cQry+=" AND CT2_OPERC = '"+MV_PAR27+"' "+cEol
		 END
	 	IF !EMPTY(MV_PAR28)
	 		cQry+=" AND CT2_OPERC = '"+MV_PAR28+"' "+cEol
	 	END
	 	IF !EMPTY(MV_PAR29)
		 	cQry+=" AND CT2_UNORCC = '"+MV_PAR29+"' "+cEol
		 end
		 IF MV_PAR31==2 
		 	cQry+=" AND (SELECT CT1_GRUPO FROM CT1"+SM0->M0_CODIGO+"0 CT1 WHERE CT2_CREDIT=CT1_CONTA AND CT1.D_E_L_E_T_='')<>'001'"+cEol
		 
		 END      
		 IF !Empty(MV_PAR32 )
		 	cQry+=" AND EXISTS (SELECT Z5_EC10 FROM SZ5010 SZ5, SZ3010 SZ3 WHERE SZ3.D_E_L_E_T_='' AND SZ5.D_E_L_E_T_='' AND Z3_CODIGO=CT2_EC10C AND Z5_EC10=CASE SZ3.Z3_MASTER WHEN '' THEN SZ3.Z3_CODIGO ELSE SZ3.Z3_MASTER END AND CT2_DATA BETWEEN Z5_DTINI AND Z5_DTFIM AND Z5_VEND='"+MV_PAR32+"') "+cEol
		 END      

	end
      
 RETURN cQry
 
 
static function vldPrint(cContaG)

Local cSit:=.f.  
local aArea:=GetArea()

cQuery:= " SELECT COUNT(X5_TABELA) SITUAC FROM SX5010 where "
cQuery+= " X5_TABELA='ZW' AND RTRIM(X5_DESCRI)='"+cContaG+"' "
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMPX",.F.,.T.)
DbSelectArea("TMPX")

If TMPX->SITUAC>0
	cSit:=.t.
Endif
dbCloseArea()
RestArea(aArea)

 return cSit
