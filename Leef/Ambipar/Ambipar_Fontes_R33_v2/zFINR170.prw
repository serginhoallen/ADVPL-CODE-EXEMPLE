#INCLUDE "PROTHEUS.CH"
                     
/*
* Funcao			: ZFINR170        
* Autor				: DANIEL TORNISIELO
* Data				: 23/16/2016
* Descrição			: Relatório de Bordero 
*/
Static lFWCodFil := FindFunction("FWCodFil")

USER FUNCTION ZFINR170()
	If FindFunction("TRepInUse") .And. TRepInUse()
		zFinr170R4()
	EndIf                                               
Return                                                              
  
***************************************************************
//+-------------------------------------------
//|Função: zFinr170R4
//+-------------------------------------------
Static Function zFinr170R4()
	Local oReport

	oReport:=ReportDef()
	oReport:PrintDialog()
Return                                                              
     
***************************************************************
//+-------------------------------------------
//|Função: ReportDef
//+-------------------------------------------
Static Function ReportDef()
	Local oReport
	Local cReport 	:= "FINR170" 				// Nome do relatorio
	Local cDescri 	:= "Este programa tem a funçäo de emitir os borderos de cobrança ou pagamentos gerados pelo usuario." 
	Local cTitulo 	:= "Emiss„o de Borderos de Pagamentos" 				
	Local cPerg		:= "FIN170"				
	Local cPictTit := PesqPict("SE2","E2_VALOR")

	AjustaSX1("FIN170")

	Pergunte("FIN170",.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                        ³
	//³ mv_par01        	// Carteira (R/P)                          ³
	//³ mv_par02        	// Numero do Bordero Inicial               ³
	//³ mv_par03        	// Numero do Bordero Final                 ³
	//³ mv_par04        	// considera filial                        ³
	//³ mv_par05        	// da filial                               ³
	//³ mv_par06        	// ate a filial                            ³
	//³ mv_par07        	// moeda                                   ³
	//³ mv_par08        	// imprime outras moedas                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	oReport := TReport():New(cReport, cTitulo, cPerg, {|oReport| ReportPrint(oReport, cTitulo)}, cDescri) 
	
	oReport:HideHeader()		//Oculta o cabecalho do relatorio
	
	oSection1 := TRSection():New(oReport, "Cabecalho",("TRB","SA6"))
	TRCell():New(oSection1, "A6_NOME","SA6","AL ",,32,,)
	oSection1:Cell("A6_NOME"):SetCellBreak()
	TRCell():New(oSection1,"A6_AGENCIA","SA6","AGENCIA ",,20,,)
	TRCell():New(oSection1,"EA_NUMCON","SEA","C / C",,15,,)
	oSection1:Cell("EA_NUMCON"):SetCellBreak()
	TRCell():New(oSection1,"A6_BAIRRO","SA6",,,15,,)
	TRCell():New(oSection1,"A6_MUN","SA6",,,20,,)
	TRCell():New(oSection1,"A6_EST","SA6",,,5,,)
	oSection1:Cell("A6_EST"):SetCellBreak()
	TRCell():New(oSection1,"EA_NUMBOR","SEA","BORDERO Nº ",,15,,)
	TRCell():New(oSection1,"EA_DATABOR","SEA","Emitido em: ",PesqPict("SEA","EA_DATABOR"),10,,)
	oSection1:Cell("EA_DATABOR"):SetCellBreak()      
	
	//RECEBER
	TRCell():New(oSection1,"Solicitamos proceder o recebimento das duplicatas abaixo relacionadas",,"",,Len("Solicitamos proceder o recebimento das duplicatas abaixo relacionadas"),,{|| "Solicitamos proceder o recebimento das duplicatas abaixo relacionadas"}) 
	oSection1:Cell("Solicitamos proceder o recebimento das duplicatas abaixo relacionadas"):SetCellBreak()
	TRCell():New(oSection1,"CREDITANDO-NOS os valores correspondentes.",,"",,Len("CREDITANDO-NOS os valores correspondentes."),,{|| "CREDITANDO-NOS os valores correspondentes."}) 
	oSection1:Cell("CREDITANDO-NOS os valores correspondentes."):SetCellBreak()
	//PAGAR
	TRCell():New(oSection1,"Solicitamos proceder o pagamento das duplicatas abaixo relacionadas",,"",,Len("Solicitamos proceder o pagamento das duplicatas abaixo relacionadas"),,{|| "Solicitamos proceder o pagamento das duplicatas abaixo relacionadas"}) //
	oSection1:Cell("Solicitamos proceder o pagamento das duplicatas abaixo relacionadas"):SetCellBreak()
	TRCell():New(oSection1,"DEBITANDO-NOS os valores correspondentes.",,"",,Len("DEBITANDO-NOS os valores correspondentes."),,{|| "DEBITANDO-NOS os valores correspondentes."})
	oSection1:Cell("DEBITANDO-NOS os valores correspondentes."):SetCellBreak()
	
	//Linhas complementares
	TRCell():New(oSection1,"Linha complementar"+" 1",,"",,70,,)
	oSection1:Cell("Linha complementar"+" 1"):SetCellBreak()
	TRCell():New(oSection1,"Linha complementar"+" 2",,"",,70,,)
	oSection1:Cell("Linha complementar"+" 2"):SetCellBreak()
	TRCell():New(oSection1,"Linha complementar"+" 3",,"",,70,,)
	oSection1:Cell("Linha complementar"+" 3"):SetCellBreak()
	
	oSection1:SetCharSeparator("")
	oSection1:SetLineStyle()
	oSection1:SetHeaderSection(.F.)	//Nao imprime o cabecalho da secao
	oSection1:SetPageBreak(.T.)		//Salta a pagina na quebra da secao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Secao 02 -              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection2 := TRSection():New(oSection1,"Titulos",{"TRB","SA1","SA2","SE1","SE2"})
	TRCell():New(oSection2,"EA_PREFIXO","SEA","NUM",,15,,)
	TRCell():New(oSection2,"EA_NUM","SEA","DUPLIC",,15,,)
	TRCell():New(oSection2,"EA_PARCELA","SEA","P",,15,,)
	
	//RECEBER
	TRCell():New(oSection2,"E1_CLIENTE"	,"SE1","CODIGO",,TamSx3("E1_CLIENTE"	)[1],,)
	TRCell():New(oSection2,"A1_NOME"	,"SA1","RAZAO SOCIAL",,TamSx3("A1_NOME"	)[1],,)
	TRCell():New(oSection2,"E1_VENCTO"	,"SE1","VENCTO",PesqPict("SE1","E1_VENCTO"),10,,)
	// PAGAR
	TRCell():New(oSection2,"E2_FORNECE"	,"SE2","CODIGO",,TamSx3("E2_FORNECE"	)[1],,)
	TRCell():New(oSection2,"A2_NOME"	,"SA2","RAZAO SOCIAL",,TamSx3("A2_NOME"	)[1],,)
	TRCell():New(oSection2,"E2_VENCTO"	,"SE2","VENCTO",PesqPict("SE2","E2_VENCTO"),10,,)
	TRCell():New(oSection2,"VALOR","","VALOR",cPictTit,TamSx3("E2_VALOR")[1] + 3,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT") 
	TRCell():New(oSection2,"E2_IDCNAB"	,"SE2","ID CNAB",,TamSx3("E2_IDCNAB"	)[1],,)
	TRCell():New(oSection2,"PEDIDO","","PEDIDO",,8,,)
	TRCell():New(oSection2,"CHAMADO","","CHAMADO",,TamSx3("E2_ZZCHAMA"	)[1],,)
	
	oSection2:SetNoFilter({"TRB","SA1","SA2","SE1","SE2"})
	oSection2:SetTotalText("")
Return oReport
 
***************************************************************
//+-------------------------------------------
//|Função: ReportPrint
//+-------------------------------------------
Static Function ReportPrint(oReport)
	Local nOpca := 0
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(1):Section(1)
	Local cAliasQry := "TRB"
	Local cFilialSEA
	Local cFilialSA6
	Local cTable
	Local cTableDel
	Local cSE
	Local cFilialSE
	Local cPrefixo
	Local cNum
	Local cParcela
	Local cTipo  
	Local cCampos
	Local cComple1 := Space(79)
	Local cComple2 := Space(79)
	Local cComple3 := Space(79)
	//Codebase
	Local aTam		:= {}
	Local aCampos	:= {}    
	Local cFiltro 
	Local nLen := 0   
	Local cFil := ""
	Local lGestao := FWSizeFilial() > 2
	Local cFilialSA1 := ""
	
	If MV_PAR01==1
		oSection1:Cell("Solicitamos proceder o pagamento das duplicatas abaixo relacionadas"):Disable()
		oSection1:Cell("DEBITANDO-NOS os valores correspondentes."):Disable()
		oSection2:Cell("E2_FORNECE"):Disable()
		oSection2:Cell("A2_NOME"):Disable()	
		oSection2:Cell("E2_VENCTO"):Disable()		
	Else
		oSection1:Cell("Solicitamos proceder o recebimento das duplicatas abaixo relacionadas"):Disable()
		oSection1:Cell("CREDITANDO-NOS os valores correspondentes."):Disable()
		oSection2:Cell("E1_CLIENTE"):Disable()	
		oSection2:Cell("A1_NOME"):Disable()
		oSection2:Cell("E1_VENCTO"):Disable()			
	EndIf	
	
	DEFINE MSDIALOG oDlg FROM  92,70 TO 221,463 TITLE OemToAnsi("Mensagem Complementar") PIXEL  //  "Mensagem Complementar"
	@ 09, 02 SAY "Linha 1" SIZE 24, 7 OF oDlg PIXEL  //"Linha 1"
	@ 24, 02 SAY "Linha 2" SIZE 25, 7 OF oDlg PIXEL  //"Linha 2"
	@ 38, 03 SAY "Linha 3" SIZE 25, 7 OF oDlg PIXEL  //"Linha 3"
	@ 07, 31 MSGET cComple1 Picture "@S48" SIZE 163, 10 OF oDlg PIXEL
	@ 21, 31 MSGET cComple2 Picture "@S48" SIZE 163, 10 OF oDlg PIXEL
	@ 36, 31 MSGET cComple3 Picture "@S48" SIZE 163, 10 OF oDlg PIXEL
	
	DEFINE SBUTTON FROM 50, 139 TYPE 1 ENABLE OF oDlg ACTION (nOpca:=1,oDlg:End())
	DEFINE SBUTTON FROM 50, 167 TYPE 2 ENABLE OF oDlg ACTION oDlg:End()
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If nOpca#1
		cComple1 := ""
		cComple2 := ""
		cComple3 := ""
	EndIf
	
	#IFDEF TOP	
		cAliasQry := GetNextAlias()
		MakeSqlExpr(oReport:uParam)
		
		oSection1:BeginQuery()	
	    
		If MV_PAR04 == 1 //Considera Filial?
		  	If lFWCodFil .And. (MsModoFil("SEA")[3]=="E".Or.MsModoFil("SEA")[2]=="E".Or.MsModoFil("SEA")[1]=="E")
				If MsModoFil("SEA")[3] == "E"
					nLen := Len(FwCompany("SEA"))
				EndIf
				If MsModoFil("SEA")[2] == "E"
					nLen += Len(FwUnitBusiness("SEA"))
				EndIf
				If MsModoFil("SEA")[1] == "E"
					nLen += Len(FwFilial("SEA"))
				EndIf
				cFilialSEA := "EA_FILIAL BETWEEN '" + SubStr(MV_PAR05,1,nLen) + "' AND '" + SubStr(MV_PAR06,1,nLen) + "' " 
			Else 
				cFilialSEA := "EA_FILIAL = '" + xFilial("SEA") + "' "
			EndIf
		Else
			cFilialSEA := "EA_FILIAL = '" + xFilial("SEA") + "' "
		EndIf                     			              
			
		cFilialSEA := "%"+cFilialSEA+"%" 
		
		nLen    := 0
			
		If MV_PAR04 == 1 //Considera Filial?
		  	If lFWCodFil .And. (MsModoFil("SA6")[3]=="E".Or.MsModoFil("SA6")[2]=="E".Or.MsModoFil("SA6")[1]=="E")
				If MsModoFil("SA6")[3] == "E"
					nLen := Len(FwCompany(MV_PAR05))
				EndIf
				If MsModoFil("SA6")[2] == "E"
					nLen += Len(FwUnitBusiness(MV_PAR06))
				EndIf
				If MsModoFil("SA6")[1] == "E"
					nLen += Len(FwFilial(MV_PAR06))			
				EndIf 
				cFilialSA6 := "A6_FILIAL BETWEEN '" + SubStr(MV_PAR05,1,nLen)  + "' AND '" + SubStr(MV_PAR06,1,nLen) + "' " 
			Else
				cFilialSA6 := "A6_FILIAL = " + "'"+xFilial("SA6")+"' "
			EndIf
		Else
			cFilialSA6 := "A6_FILIAL = " + "'"+xFilial("SA6")+"' "
		EndIf  
		
		If MV_PAR01==1
			Iif(MV_PAR04 == 1, cFilialSA1 := "A1_FILIAL BETWEEN '" + SubStr(MV_PAR05,1,2)  + "' AND '" + SubStr(MV_PAR06,1,2) + "' " , cFilialSA1 := "A1_FILIAL = " + "'"+xFilial("SA1")+"' ")		 
		Else
			Iif(MV_PAR04 == 1, cFilialSA1 := "A2_FILIAL BETWEEN '" + SubStr(MV_PAR05,1,2)  + "' AND '" + SubStr(MV_PAR06,1,2) + "' " , cFilialSA1 := "A2_FILIAL = " + "'"+xFilial("SA2")+"' ")		
		EndIF
		
		cFilialSA1 := "%"+cFilialSA1+"%"	   
		cFilialSA6 := "%"+cFilialSA6+"%"      
				      
	  	If MV_PAR01 ==1 //Carteira (R/P) 
			cTableSE  := "%" + RetSqlName("SE1") + " SE1" + "%"
			cTableSA  := "%" + RetSqlName("SA1") + " SA1" + "%"
			cTableDel := "%" + "SE1.D_E_L_E_T_='' AND SA1.D_E_L_E_T_=''" + "%"
			cOrdem    := "%" + "E1_CLIENTE" + "%"
			cCond	  := "%" + "A1_COD = E1_CLIENTE" + "%"
			cLoja     := "%" + "A1_LOJA = E1_LOJA" + "%"
			cSE       := "E1_"
			cCampos   := "%" + "E1_CLIENTE, E1_LOJA, E1_VENCTO, E1_MOEDA,  SE1.R_E_C_N_O_ RECALIAS" + "%"
			cCart     := "R" 
		Else 
			cTableSE  := "%" + RetSqlName("SE2") + " SE2" + "%"
			cTableSA  := "%" + RetSqlName("SA2") + " SA2" + "%"
			cTableDel := "%" + "SE2.D_E_L_E_T_='' AND SA2.D_E_L_E_T_=''" + "%"
			cOrdem    := "%" + "E2_FORNECE" + "%"
			cCond     := "%" + "A2_COD = E2_FORNECE  AND E2_FORNECE = EA_FORNECE" + "%"
			cLoja     := "%" + "A2_LOJA = E2_LOJA AND E2_LOJA = EA_LOJA" + "%"
			cSE       := "E2_"
			cCampos   := "%" + "E2_FORNECE, E2_LOJA, E2_VENCTO, E2_IDCNAB, E2_MOEDA, SE2.R_E_C_N_O_ RECALIAS" + "%"
			cCart     := "P"
		EndIf
		
		//Considerar Filial também para a filial de origem. 
		If mv_par04 == 1
			cFil := MV_PAR05
		Else
			cFil := xFilial("SEA")	
		EndIf
		If cCart == "R" 
			If lGestao
				If MsModoFil("SE1")[3] == "E"
					nLen := Len(FwCompany(cFil))
				EndIf
				If MsModoFil("SE1")[2] == "E"
					nLen += Len(FwUnitBusiness(cFil))
				EndIf
				If MsModoFil("SE1")[1] == "E"
					nLen += Len(FwFilial(cFil))			
				EndIf 
		    Else
		    	nLen := Len(xFilial("SE1"))
		    Endif
		Else
			If lGestao
				If MsModoFil("SE2")[3] == "E"
					nLen := Len(FwCompany(cFil))
				EndIf
				If MsModoFil("SE2")[2] == "E"
					nLen += Len(FwUnitBusiness(cFil))
				EndIf
				If MsModoFil("SE2")[1] == "E"
					nLen += Len(FwFilial(cFil))			
				EndIf     
			Else
		    	nLen := Len(xFilial("SE2"))		
			Endif
		EndIf
		If mv_par04 == 1
			cFilialSE := "EA_FILORIG BETWEEN '" + MV_PAR05  + "' AND '" + MV_PAR06 + "' "
		Else
			cFilialSE := "EA_FILORIG = " + IIF(cCart=="R","E1_FILORIG","E2_FILORIG")
		EndIf
	                                           
		cFilialSE  := "%"+cFilialSE+"%"        
		cNumBor    := "%"+cSE+"NUMBOR"+"%"
		cPrefixo   := "%"+cSE+"PREFIXO"+"%"
		cNum 	   := "%"+cSE+"NUM"+"%"
		cParcela   := "%"+cSE+"PARCELA"+"%"
		cTipo	   := "%"+cSE+"TIPO"+"%"  
	
		BeginSql Alias cAliasQry
	
			SELECT DISTINCT EA_NUMCON, EA_NUMBOR, EA_DATABOR, EA_PREFIXO, EA_NUM, EA_PARCELA, 
				A6_COD, A6_NOME,A6_AGENCIA, A6_BAIRRO, A6_MUN, A6_EST, 
				%Exp:cCampos%
	
			FROM %table:SEA% SEA, %table:SA6% SA6, %Exp:cTableSE%, %Exp:cTableSA%
	
			WHERE %Exp:cFilialSEA% AND
				%Exp:cFilialSA6% AND
				EA_NUMBOR BETWEEN %Exp:MV_PAR02% AND %Exp:MV_PAR03% AND
				EA_CART = %Exp:cCart% AND
				%Exp:cFilialSE% AND
				EA_PORTADO = A6_COD AND
				EA_NUMCON = A6_NUMCON AND
				EA_AGEDEP = A6_AGENCIA AND
				EA_NUMBOR = %Exp:cNumbor% AND
				EA_PREFIXO = %Exp:cPrefixo% AND
				EA_NUM = %Exp:cNum% AND
				EA_PARCELA = %Exp:cParcela% AND
				EA_TIPO = %Exp:cTipo% AND
				%Exp:cCond% AND
				%Exp:cLoja% AND
				%Exp:cFilialSA1% AND
				SEA.%NotDel% AND SA6.%NotDel%	 AND %Exp:cTableDel%
	
			ORDER BY EA_NUMBOR, EA_PREFIXO, EA_NUM, EA_PARCELA, %Exp:cOrdem%
	
		EndSql
	
		oSection1:EndQuery()                                  
	
		If mv_par01 == 1
			TRPosition():New(oSection2,"SA1",1,{|| xFilial("SA1")+(cAliasQry)->E1_CLIENTE+(cAliasQry)->E1_LOJA})	
		Else	
			TRPosition():New(oSection2,"SA2",1,{|| xFilial("SA2")+(cAliasQry)->E2_FORNECE+(cAliasQry)->E2_LOJA})
		EndIf
		
		oSection2:SetParentQuery( .T. )
	  	oSection2:SetParentFilter({|cParam| (cAliasQry)->EA_NUMBOR = cParam},{|| (cAliasQry)->EA_NUMBOR})
	#ELSE
		If MV_PAR04 == 1 //Considera Filial?
			cFiltro := "EA_FILIAL >= '" + MV_PAR05 + "' .AND. EA_FILIAL <= '" + MV_PAR06+ "' .AND."
		Else
			cFiltro := "EA_FILIAL = '" + xFilial("SEA") + "' .AND."
		EndIf
		cFiltro += "EA_NUMBOR >= '" + MV_PAR02 + "' .AND. EA_NUMBOR <= '" + MV_PAR03+ "'"
		
		//CRIA TRB
		
		cIndTmp := CriaTrab(nil,.F.)
		IndRegua("SEA",cIndTmp,SEA->(IndexKey()),,cFiltro)
		nIndexSEA := RetIndex("SEA")
		dbSetIndex(cIndTmp+OrdBagExt())
		dbSetOrder(nIndexSEA+1)
	
		aTam:=TamSX3("EA_NUMCON")
		AADD(aCampos,{"EA_NUMCON" ,"C",aTam[1],aTam[2]})
		
		aTam:=TamSX3("EA_NUMBOR")
		AADD(aCampos,{"EA_NUMBOR" ,"C",aTam[1],aTam[2]})	
		
		aTam:=TamSX3("EA_DATABOR")
		AADD(aCampos,{"EA_DATABOR" ,"D",aTam[1],aTam[2]})
		
		aTam:=TamSX3("EA_PREFIXO")
		AADD(aCampos,{"EA_PREFIXO" ,"C",aTam[1],aTam[2]})
		
		aTam:=TamSX3("EA_NUM")
		AADD(aCampos,{"EA_NUM" ,"C",aTam[1],aTam[2]})
		
		aTam:=TamSX3("EA_PARCELA")
		AADD(aCampos,{"EA_PARCELA"  ,"C",aTam[1],aTam[2]})
		
		aTam:=TamSX3("A6_NOME")
		AADD(aCampos,{"A6_NOME"  ,"C",aTam[1],aTam[2]})
		
		aTam:=TamSX3("A6_AGENCIA")
		AADD(aCampos,{"A6_AGENCIA"  ,"C",aTam[1],aTam[2]})
		
		aTam:=TamSX3("A6_BAIRRO")
		AADD(aCampos,{"A6_BAIRRO"  ,"C",aTam[1],aTam[2]})
		
		aTam:=TamSX3("A6_MUN")
		AADD(aCampos,{"A6_MUN"  ,"C",aTam[1],aTam[2]})
		                                                                           
		aTam:=TamSX3("A6_EST")
		AADD(aCampos,{"A6_EST"  ,"C",aTam[1],aTam[2]})
	
		AADD(aCampos,{"RECALIAS"  ,"N",10,0})
		
		If MV_PAR01 == 1                                             
			cOrdem := "E1_CLIENTE"
			aTam:=TamSX3("E1_CLIENTE")
			AADD(aCampos,{"E1_CLIENTE","C",aTam[1],aTam[2]})
			
			aTam:=TamSX3("A1_NOME")
			AADD(aCampos,{"A1_NOME","C",aTam[1],aTam[2]})
			
			aTam:=TamSX3("E1_VENCTO")
			AADD(aCampos,{"E1_VENCTO","D",aTam[1],aTam[2]})
			
			aTam:=TamSX3("E1_MOEDA")
			AADD(aCampos,{"E1_MOEDA","N",aTam[1],aTam[2]})
		Else
			cOrdem := "E2_FORNECE"
			aTam:=TamSX3("E2_FORNECE")
			AADD(aCampos,{"E2_FORNECE","C",aTam[1],aTam[2]})
			
			aTam:=TamSX3("A2_NOME")
			AADD(aCampos,{"A2_NOME","C",aTam[1],aTam[2]})
			
			aTam:=TamSX3("E2_VENCTO")
			AADD(aCampos,{"E2_VENCTO","D",aTam[1],aTam[2]})
			
			aTam:=TamSX3("E2_IDCNAB")
			AADD(aCampos,{"E2_IDCNAB","C",aTam[1],aTam[2]})
			
			aTam:=TamSX3("E2_MOEDA")
			AADD(aCampos,{"E2_MOEDA","N",aTam[1],aTam[2]})
		Endif
		
		cArq:=CriaTrab(aCampos)
		dbUseArea( .T.,, cArq, "TRB", NIL, .F. )
		cOrdem := "EA_NUMBOR + EA_PREFIXO + EA_NUM + EA_PARCELA + "+cOrdem
		IndRegua("TRB",cArq,cOrdem,,,)
	
		SEA->(dbGoTop())
		While SEA->(!Eof())
			R170TR4()
			SEA->(dbSkip())
		EndDo
		
		oSection2:SetParentFilter({|cParam| TRB->EA_NUMBOR == cParam},{|| TRB->EA_NUMBOR})
	
		oSection1:Cell("A6_NOME"    ):SetBlock({||TRB->A6_NOME})
		oSection1:Cell("A6_AGENCIA" ):SetBlock({||TRB->A6_AGENCIA})
		oSection1:Cell("EA_NUMCON"  ):SetBlock({||TRB->EA_NUMCON})
		oSection1:Cell("A6_BAIRRO"  ):SetBlock({||TRB->A6_BAIRRO})
		oSection1:Cell("A6_MUN"     ):SetBlock({||TRB->A6_MUN})
		oSection1:Cell("A6_EST"     ):SetBlock({||TRB->A6_EST})
		oSection1:Cell("EA_NUMBOR"  ):SetBlock({||TRB->EA_NUMBOR})
		oSection1:Cell("EA_DATABOR" ):SetBlock({||TRB->EA_DATABOR})
	
		oSection2:Cell("EA_PREFIXO" ):SetBlock({||TRB->EA_PREFIXO})
		oSection2:Cell("EA_NUM"     ):SetBlock({||TRB->EA_NUM})
		oSection2:Cell("EA_PARCELA" ):SetBlock({||TRB->EA_PARCELA})
	
		If MV_PAR01==1
			oSection2:Cell("E1_CLIENTE"):SetBlock({||TRB->E1_CLIENTE})
			oSection2:Cell("A1_NOME"   ):SetBlock({||TRB->A1_NOME})
		  	oSection2:Cell("E1_VENCTO" ):SetBlock({||TRB->E1_VENCTO})
		Else 
			oSection2:Cell("E2_FORNECE"):SetBlock({||TRB->E2_FORNECE})
			oSection2:Cell("A2_NOME"   ):SetBlock({||TRB->A2_NOME})
		 	oSection2:Cell("E2_VENCTO" ):SetBlock({||TRB->E2_VENCTO})
		EndIf
			
	#ENDIF
	
	oSection1:Cell("Linha complementar"+" 1"):SetBlock({||cComple1})
	oSection1:Cell("Linha complementar"+" 2"):SetBlock({||cComple2})
	oSection1:Cell("Linha complementar"+" 3"):SetBlock({||cComple3})
	oSection2:Cell("VALOR"):SetBlock({||R170ValorTit((cAliasQry)->RECALIAS)})
	oSection2:Cell("PEDIDO"):SetBlock({||R170Pedido((cAliasQry)->RECALIAS)})
	oSection2:Cell("CHAMADO"):SetBlock({||R170CHAMADO((cAliasQry)->RECALIAS)})
	
	//Totalizadores
	If mv_par01==1
		oSection2:SetLineCondition({||(mv_par08 == 1 .OR. (mv_par08 == 2 .AND. (cAliasQRY)->E1_MOEDA = mv_par07))})
		TRFunction():New(oSection2:Cell("VALOR"),/*"oTotal"*/ ,"SUM", /*oBreak */,"TOT RELAC A CRED DE NOSSA CTA CORR",/*[ cPicture ]*/,/*[ uFormula ]*/,,.F.)
		TRFunction():New(oSection2:Cell("VALOR"),/*"oTotal"*/ ,"COUNT", /*oBreak */,"QUANTIDADE  DE TITULOS IMPRESSOS",/*[ cPicture ]*/,/*[ uFormula ]*/,,.F.)
	Else	
		oSection2:SetLineCondition({||(mv_par08 == 1 .OR. (mv_par08 == 2 .AND. (cAliasQRY)->E2_MOEDA = mv_par07))})
		TRFunction():New(oSection2:Cell("VALOR"),/*"oTotal"*/ ,"SUM", /*oBreak */,"TOT RELAC A DEBITO DE NSA CTA CORR",/*[ cPicture ]*/,/*[ uFormula ]*/,,.F.)
		TRFunction():New(oSection2:Cell("VALOR"),/*"oTotal"*/ ,"COUNT", /*oBreak */,"QUANTIDADE  DE TITULOS IMPRESSOS",/*[ cPicture ]*/,/*[ uFormula ]*/,,.F.)	
	EndIf							
	
	oReport:OnPageBreak({|| R170Header(oReport)})
	
	oSection1:Print()
	
	If Select("TRB") > 0
		TRB->(dbCloseArea())
		Ferase(cArq+GetDBExtension())      // Elimina arquivos de Trabalho
		Ferase(cArq+OrdBagExt())			  // Elimina arquivos de Trabalho
	Endif
	
Return

***************************************************************
//+-------------------------------------------
//|Função: R170TR4
//+-------------------------------------------
#IFNDEF TOP
	Static Function R170TR4()
	  	    
	SA6->(MsSeek(xFilial("SA6")+SEA->EA_PORTADO+SEA->EA_AGEDEP+SEA->EA_NUMCON))

	If MV_PAR01==1                 
		SE1->(MsSeek(xFilial("SE1")+SEA->EA_PREFIXO+SEA->EA_NUM+SEA->EA_PARCELA+SEA->EA_TIPO))	
		SA1->(MsSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))		
	Else
		SA2->(MsSeek(xFilial("SA2")+"" ))
		SE2->(MsSeek(xFilial("SE2")+"" ))	
	EndIf

	Reclock("TRB", .T.)                                      
		TRB->EA_NUMCON		:= SEA->EA_NUMCON
		TRB->EA_NUMBOR 		:= SEA->EA_NUMBOR
		TRB->EA_DATABOR 	:= SEA->EA_DATABOR
		TRB->EA_PREFIXO		:= SEA->EA_PREFIXO
		TRB->EA_NUM			:= SEA->EA_NUM
		TRB->EA_PARCELA		:= SEA->EA_PARCELA
		TRB->A6_NOME		:= SA6->A6_NOME
		TRB->A6_AGENCIA 	:= SA6->A6_AGENCIA
		TRB->A6_BAIRRO		:= SA6->A6_BAIRRO
		TRB->A6_MUN			:= SA6->A6_MUN
		TRB->A6_EST  	  	:= SA6->A6_EST
		
		
        If MV_PAR01 == 1
			TRB->A1_NOME   		:= SA1->A1_NOME
			TRB->E1_CLIENTE 	:= SE1->E1_CLIENTE
			TRB->E1_VENCTO 		:= SE1->E1_VENCTO
			TRB->E1_MOEDA 	 	:= SE1->E1_MOEDA
			TRB->RECALIAS 		:= SE1->(Recno())
	   Else			
			TRB->A2_NOME     	:= SA2->A2_NOME
			TRB->E2_FORNECE 	:= SE2->E2_FORNECE
			TRB->E2_VENCTO 		:= SE2->E2_VENCTO
			TRB->E2_MOEDA  		:= SE2->E2_MOEDA
			TRB->E2_IDCNAB  		:= SE2->E2_IDCNAB
			TRB->RECALIAS 		:= SE2->(Recno())
       EndIf
	TRB->(MsUnlock())                  	                                    	
	
	Return
#ENDIF
  
***************************************************************
//+-------------------------------------------
//|Função: R170Header
//+-------------------------------------------
Static Function R170Header(oReport)
	Local cStartPath	:= GetSrvProfString("Startpath","")
	Local cLogo			:= cStartPath + "LGRL" + SM0->M0_CODIGO + IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ) + ".BMP" 	// Empresa+Filial
	
	If !File( cLogo )
		cLogo := cStartPath + "LGRL" + SM0->M0_CODIGO + ".BMP"
	endif
	
	oReport:SkipLine()
	oReport:SkipLine()
	oReport:SkipLine()
	oReport:FatLine()
	oReport:SkipLine()
	oReport:SayBitmap (oReport:Row(),005,cLogo,291,057)
	oReport:SkipLine()
	oReport:SkipLine()
	oReport:SkipLine()
	oReport:FatLine()
Return
   
***************************************************************
//+-------------------------------------------
//|Função: R170ValorTit
//+-------------------------------------------
Static Function R170ValorTit(nAliasRec)
	Local nValor := 0
	Local nAbat  := 0
	Local ndecs  := Msdecimais(mv_par07)
	Local cBusca
	Local aAux		 := {}
	
	If MV_PAR01==1
		//Posiciona SE1
		SE1->(dbGoto(nAliasRec))
	
		If(cPaisLoc<>"BRA" .And. SE1->E1_TIPO $ +IIF(Type('MVCHEQUES')=='C',MVCHEQUES,MVCHEQUE))
			nValor:= xMoeda(SE1->E1_VALOR+SE1->E1_SDACRES-SE1->E1_SDDECRE,SE1->E1_MOEDA,mv_par07,,ndecs+1)			
			If dDatabase <> SE1->E1_EMIS1.and. mv_par07=1
				nValor:= (SE1->E1_VALOR * SE1->E1_TXMOEDA+SE1->E1_SDACRES-SE1->E1_SDDECRE)			
			EndIf	
		Else
			nValor:= xMoeda(IIF(SE1->E1_SALDO == 0, IIF(SE1->E1_SDACRES == 0 .And. SE1->E1_ACRESC > 0, SE1->(E1_VALOR+E1_ACRESC)-SE1->E1_DESCONT, SE1->E1_VALOR-SE1->E1_DESCONT), SE1->E1_SALDO)-SE1->E1_SDDECRE+SE1->E1_SDACRES,SE1->E1_MOEDA,mv_par07,,ndecs+1)				
		EndIf
	
	  	// Template GEM
		If HasTemplate("LOT") .And. !Empty(SE1->E1_NCONTR)
			aAux := CMDtPrc( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_VENCTO, SE1->E1_VENCTO )
			nValor += aAux[2] + aAux[3]
		EndIf
	
		cBusca := SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA)
	   SE1->(dbSeek(xFilial("SE1")+cBusca))
		While !Eof() .and. SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA) == cBusca
			If SE1->E1_TIPO $ MVABATIM 
				nAbat += xMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,mv_par07,,ndecs+1)
			Endif
			SE1->(dbSkip())
		EndDo
	
	Else
		//Posiciona SE2
		SE2->(dbGoto(nAliasRec))
		If(cPaisLoc<>"BRA" .And. SE2->E2_TIPO $ IIF(Type('MVCHEQUES')=='C',MVCHEQUES,MVCHEQUE))
			nValor:=xMoeda(SE2->E2_VALOR+SE2->E2_SDACRES-SE2->E2_SDDECRE,SE2->E2_MOEDA,mv_par07,,ndecs+1)
			If dDatabase <> SE1->E1_EMIS1.and. mv_par07=1
				nValor:= (SE1->E1_VALOR * SE1->E1_TXMOEDA+SE1->E1_SDACRES-SE1->E1_SDDECRE)			
			EndIf
		Else
			nValor:=xMoeda(IIF(SE2->E2_SALDO == 0, SE2->E2_VALOR-SE2->E2_DESCONT+SE2->E2_ACRESC, SE2->E2_SALDO)-SE2->E2_SDDECRE+SE2->E2_SDACRES,SE2->E2_MOEDA,mv_par07,,ndecs+1, SE2->E2_TXMOEDA ,&("SM2->M2_MOEDA" + STR(mv_par07,1)))		
		EndIf
	   
		cBusca := SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA)
		SE2->(dbSeek(xFilial("SE2")+cBusca))
		While !Eof() .and. SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) == cBusca
			If SE2->E2_TIPO $ MVABATIM .AND. SEA->EA_FORNECE==SE2->E2_FORNECE
				nAbat += xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,mv_par07,,ndecs+1)
			Endif
			SE2->(dbSkip())
		EndDo
	Endif
	
	nValor := nValor-nAbat
	
Return nValor
             
***************************************************************
//+-------------------------------------------
//|Função: R170Pedido
//+-------------------------------------------
Static Function R170Pedido(nAliasRec)
	Local cPedido
/*	
	If MV_PAR01==1
		cPedido := ""	
	Else
		//Posiciona SE2
		SE2->(dbGoto(nAliasRec))
		SD1->(dbSetOrder(1))
		If SD1->(dbSeek(xFilial("SD1")+SE2->E2_NUM)) 	
			cPedido := SD1->D1_PEDIDO
		EndIf
		
	Endif
*/

	If MV_PAR01==1
		cPedido := ""	
	Else
		//Posiciona SE2
		SE2->(dbGoto(nAliasRec))
		SD1->(dbSetOrder(1))

		if Empty(SE2->E2_FATURA)

			If SD1->(dbSeek(xFilial("SD1")+SE2->E2_NUM)) 	
				cPedido := SD1->D1_PEDIDO
			EndIf

		else
		
			qry := "SELECT * FROM SE2000 WHERE D_E_L_E_T_ = '*' AND E2_FATURA = '"+SE2->E2_FATURA+"' "
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, QRY ) , "QRY" , .T., .F. )
			cPedido := ''
			while QRY->(!Eof())
				
				If SD1->(dbSeek(xFilial("SD1")+QRY->E2_NUM)) 	
					cPedido += SD1->D1_PEDIDO + "/" + chr(13) + chr(10)
				EndIf
				                                                
				dbSkip()
				
			enddo
			                                        
			QRY->(dbCloseArea())
				
   	endif

		
	Endif




Return cPedido
      
***************************************************************
//+-------------------------------------------
//|Função: MsModoFil
//+-------------------------------------------
Static Function MsModoFil(cAlias)
	Local aSavArea := GetArea()
	Local aModo := {"","",""}
	
	SX2->(dbSetOrder(1))
	If SX2->(dbSeek(cAlias))
	   aModo[1] := SX2->X2_MODO
	   aModo[2] := SX2->X2_MODOUN
	   aModo[3] := SX2->X2_MODOEMP
	EndIf                      
	RestArea(aSavArea)
Return aModo
   
***************************************************************
//+-------------------------------------------
//|Função: AjustaSX1
//+-------------------------------------------
Static Function AjustaSX1(cPerg)
	Local aSavArea := GetArea()
	
	SX1->(dbSetOrder(1))
	If SX1->(dbSeek(cPerg))
		While SX1->(!Eof()) .and. AllTrim(SX1->X1_GRUPO) == AllTrim(cPerg)
			If SX1->X1_ORDEM $ "05|06" .and. Empty(SX1->X1_F3)
	   			RecLock("SX1",.F.)
	   			SX1->X1_F3 := "SM0"   
				MsUnLock()
			EndIf     
			SX1->(dbSkip())
		End
	EndIf                      
	RestArea(aSavArea)
Return


//+-------------------------------------------
//|Função: R170Pedido
//+-------------------------------------------
Static Function R170CHAMADO(nAliasRec)
	Local cRet

	If MV_PAR01==1 //Contas a Receber
		cRet := ""	
	Else //Contas a Pagar
		//Posiciona SE2
		SE2->(dbGoto(nAliasRec))
		cRet := SE2->E2_ZZCHAMA
	EndIf

Return cRet