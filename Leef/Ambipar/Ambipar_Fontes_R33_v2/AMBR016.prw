#Include "Protheus.ch"

/*
* Funcao				: AMBR016 
* Autor				: DANIEL TORNISIELO
* Data				: 23/11/2016
* Observacoes		: Relatório de Embarques Diários para a Operação de Distribuição. 
*/  
User Function AMBR016()
	Local oReport
	Local aArea := GetArea()
	
	Private aRegiao := {}
	
	aAdd(aRegiao, { "9" , "Raio de 100 KM" , 3 })
	aAdd(aRegiao, { "8" , "Ribeirão Preto" , 4 })
	aAdd(aRegiao, { "7" , "Itapetininga" , 5 })
	aAdd(aRegiao, { "6" , "Vale do Ribeira" , 4 })
	aAdd(aRegiao, { "5" , "Bauru" , 5 })
	aAdd(aRegiao, { "4" , "Votuporanga" , 4 })
	aAdd(aRegiao, { "3" , "Presidente Prudente" , 6 })                   

	oReport := ReportDef()
	oReport:PrintDialog()

	RestArea( aArea )
Return()

***************************************************************
//+-------------------------------------------
//|Função: ReportDef
//+-------------------------------------------
Static Function ReportDef()
	Local oReport
	Local cAliasQry  := GetNextAlias()
	Local aOrdem     := {}
	Local oBreak
	
	oReport:= TReport():New("AMBR016","Relação de Embarques Diários Operação Distribuição","AMBR016", {|oReport| ReportPrint(oReport,cAliasQry)},"Emite a relação de embarques diários conforme os parâmetros informados. Devido a quantidade de colunas, este relatório deve ser gerado em planilha.") 
	oReport:SetTotalInLine(.F.)
	oReport:SetLandScape(.T.)  
	oReport:SetDevice(4)
	AjustaSX1(oReport:uParam)
	
	Pergunte(oReport:uParam,.F.)

	Aadd( aOrdem, "Origem+Destino" ) 

	oDoctoE:= TRSection():New(oReport,"Embarques Seguro Empresa",{"DT6","DA3","SA1"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
	oDoctoE:SetTotalInLine(.F.)
	oDoctoE:SetTotalText("Total de Embarques com Seguro pela Empresa") 

	TRCell():New(oDoctoE,"DT6_FILDOC","DT6","Filial"              ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_SERIE" ,"DT6","Serie"               ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_DOC"   ,"DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| Right((cAliasQry)->DT6_DOC,6) })
	TRCell():New(oDoctoE,"DT6_REGORI","DT6",RetTitle('DT0_REGORI'),/*Picture*/    ,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_ESTORI","DT6","UF Orig."            ,/*Picture*/    ,02         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_REGDES","DT6",RetTitle('DT0_REGDES'),/*Picture*/    ,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_ESTDES","DT6","UF Dest."            ,/*Picture*/    ,02         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_REGDES","DT6","Regiao de Entrega"  ,/*Picture*/  ,              ,/*lPixel*/,{||  fGetReg(AllTrim(Str((cAliasQry)->DT1_VALATE)),2) } )
	TRCell():New(oDoctoE,"DTR_CODVEI","DTR","Veiculo"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,01)} )
	TRCell():New(oDoctoE,"DA3_FROVEI","DA3",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,02)} )
	TRCell():New(oDoctoE,"DTR_CODRB1","DTR","Carreta"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,03)} )
	TRCell():New(oDoctoE,"DA4_NOME"  ,"DA4","Motorista"           ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,04)} )
	TRCell():New(oDoctoE,"DTC_NUMNFC","DTC",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,09)} )
	TRCell():New(oDoctoE,"DTC_DESPRO","DTC","Produto"             ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,10)} )
	TRCell():New(oDoctoE,"DTC_ZZROMA","DTC","Romaneio"            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,13)} )
	TRCell():New(oDoctoE,"DT6_NOMREM","SA1",RetTitle('DTC_CLIREM'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_NOMDES","SA1",RetTitle('DTC_CLIDES'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_NOMDEV","SA1",RetTitle('DTC_CLIDEV'),/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_DATEMI","DT6",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DUD_VIAGEM","DUD",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,08)} )
	TRCell():New(oDoctoE,"DTY_PRCTRA","DTY",/*Titulo*/            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,07)} )
	TRCell():New(oDoctoE,"DT6_VALMER","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_PESO"  ,"DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_PESOM3","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT8_VALPAS","DT8","Pdg.Rec."            ,"@E 999,999.99",/*Tamanho*/,/*lPixel*/,{||  U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.) })
	TRCell():New(oDoctoE,"DT6_VALFRE","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_FRESPD","DT6","Frete s/ Pdg."       ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| (cAliasQry)->DT6_VALFRE - U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.) } )
	TRCell():New(oDoctoE,"DT6_VALIMP","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	//?TRCell():New(oDoctoE,"DT6_VALTOT","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oDoctoE,"DT6_VALTOT","DT6",/*Titulo*/            ,/*Picture*/    ,/*Tamanho*/,/*lPixel*/,{|| Iif((cAliasQry)->DT6_DOCTMS=="J" .And. (cAliasQry)->DIK_TXMOED>0,((cAliasQry)->DT6_VALTOT * (cAliasQry)->DIK_TXMOED),(cAliasQry)->DT6_VALTOT)})
	TRCell():New(oDoctoE,"DTY_VALPDG","DTY","Pdg.Pago"            ,"@E 999,999.99",           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,06)} )
	TRCell():New(oDoctoE,"DTY_VALFRE","DTY","Frt.Pago"            ,"@E 999,999.99",           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,05)} )
	TRCell():New(oDoctoE,"DTC_VALFRE","DTC","Adiantamento"        ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,14)} )
	TRCell():New(oDoctoE,"DTC_VALFRE","DTC","Saldo"            ,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,15)} )
	TRCell():New(oDoctoE,"PER_PDGAGR","DTY","% Pdg.Agregado"      ,"@E 9,999.99"  ,           ,/*lPixel*/,{|| (U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,06) / U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.)) * 100 } )
	TRCell():New(oDoctoE,"PER_FRTAGR","DTY","% Frt.Agregado"      ,"@E 9,999.99"  ,           ,/*lPixel*/,{|| (U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,05) / ((cAliasQry)->DT6_VALFRE - U_EDIComp( (cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,{'04','05','08','11','31','34','56'},.F.))) * 100 } )
	TRCell():New(oDoctoE,"PER_FRTGLO","DTY","% Frt.Global"        ,"@E 9,999.99"  ,           ,/*lPixel*/,{||((U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,05) + U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,06)) / (cAliasQry)->DT6_VALFRE) * 100 } )
	TRCell():New(oDoctoE,"DVA_KM","DVA","Km"        			  	  ,"@E 999,999.99"  ,           ,/*lPixel*/,{||(cAliasQry)->DVA_KM } )
   TRCell():New(oDoctoE,"E1_PREFIXO","SE1","Prefixo"        		,/*Picture*/  ,           ,/*lPixel*/,{||(cAliasQry)->E1_PREFIXO } )
   TRCell():New(oDoctoE,"E1_NUM","SE1","Número"        			  	,/*Picture*/  ,           ,/*lPixel*/,{||(cAliasQry)->E1_NUM } )
   TRCell():New(oDoctoE,"E1_TIPO","SE1","Tipo"  	      			,/*Picture*/  ,           ,/*lPixel*/,{||(cAliasQry)->E1_TIPO } )                
	TRCell():New(oDoctoE,"E1_EMISSAO","SE1","Emissão da Fatura"   	,/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
   TRCell():New(oDoctoE,"E1_VENCREA","SE1","Vencimento da Fatura"	,/*Picture*/    ,           ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
   TRCell():New(oDoctoE,"DUT_DESCRI","DUT","Tipo Veículo"        	,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,17)} )
	TRCell():New(oDoctoE,"DTC_EMINFC","DTC","Emissão NFC"   			,/*Picture*/    ,           ,/*lPixel*/,{||  U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,16)} ,,,,,,.F.)
 	TRCell():New(oDoctoE,"DTC_EMINFC","DTC","Previsão de Entrega"  ,/*Picture*/    ,           ,/*lPixel*/,{||  DaySum(U_AMR15Cmp((cAliasQry)->DT6_FILDOC,(cAliasQry)->DT6_DOC,(cAliasQry)->DT6_SERIE,16),fGetReg(AllTrim(Str((cAliasQry)->DT1_VALATE)),3)) } ,,,,,,.F.)
         
	//oBreak := TRBreak():New(oDoctoD{ || AMR015Qbr((cAliasQry)->DT6_CDRORI,(cAliasQry)->DT6_CDRDES) },"Total da Região",.F.)  
	TRFunction():New(oDoctoE:Cell("DT6_VALMER"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,"@E 99,999,999.99",/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oDoctoE:Cell("DT6_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oDoctoE:Cell("DT6_PESOM3"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oDoctoE:Cell("DT8_VALPAS"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oDoctoE:Cell("DT6_VALFRE"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oDoctoE:Cell("DT6_FRESPD"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oDoctoE:Cell("DT6_VALIMP"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oDoctoE:Cell("DT6_VALTOT"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oDoctoE:Cell("DTY_VALFRE"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oDoctoE:Cell("DTY_VALPDG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	TRFunction():New(oDoctoE:Cell("DVA_KM"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/      ,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
Return(oReport)

***************************************************************
//+-------------------------------------------
//|Função: ReportPrint
//+-------------------------------------------
Static Function ReportPrint(oReport,cAliasQry)
	Local nCnt := 0

	MakeSqlExpr(oReport:uParam)

	oReport:Section(1):BeginQuery()	

	BeginSql Alias cAliasQry
     
 		Column DT6_DATEMI as Date
 		Column E1_EMISSAO as Date
 		Column E1_VENCREA as Date

	  	SELECT DT6_FILDOC, DT6_DOC, DT6_SERIE, DT6_CLIDEV, DT6_LOJDEV, DT6_PESO,
		         DT6_DATEMI, DT6_CDRORI, DT6_CDRDES, DT6_VALMER, DT6_VALTOT, DT6_PESOM3,
		         DUYA.DUY_DESCRI DT6_REGORI, DUYA.DUY_EST   DT6_ESTORI,
		         DUYB.DUY_DESCRI DT6_REGDES, DUYB.DUY_EST   DT6_ESTDES,
		         SA1A.A1_NREDUZ  DT6_NOMREM, SA1B.A1_NREDUZ DT6_NOMDES,
		         SA1C.A1_NREDUZ  DT6_NOMDEV, DT6_VALIMP   , DT6_VALFRE, DT6_DOCTMS, DIK.DIK_TXMOED, DVA.DVA_KM,
		         SE1.E1_EMISSAO, SE1.E1_VENCREA, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_TIPO,
		         DT1_VALATE
		    FROM %table:DT6% DT6
		    JOIN %table:DUY% DUYA ON DUYA.DUY_FILIAL = %xFilial:DUY% AND DUYA.DUY_GRPVEN = DT6_CDRORI AND DUYA.%NotDel%
		    JOIN %table:DUY% DUYB ON DUYB.DUY_FILIAL = %xFilial:DUY% AND DUYB.DUY_GRPVEN = DT6_CDRDES AND DUYB.%NotDel%
		    JOIN %table:SA1% SA1A ON SA1A.A1_FILIAL = %xFilial:SA1% AND SA1A.A1_COD = DT6_CLIREM AND SA1A.A1_LOJA = DT6_LOJREM AND SA1A.%NotDel%
		    JOIN %table:SA1% SA1B ON SA1B.A1_FILIAL = %xFilial:SA1% AND SA1B.A1_COD = DT6_CLIDES AND SA1B.A1_LOJA = DT6_LOJDES AND SA1B.%NotDel%
		    JOIN %table:SA1% SA1C ON SA1C.A1_FILIAL = %xFilial:SA1% AND SA1C.A1_COD = DT6_CLIDEV AND SA1C.A1_LOJA = DT6_LOJDEV AND SA1C.%NotDel%
			 LEFT JOIN %table:DIK% DIK ON DIK.DIK_FILIAL = %xFilial:DIK% AND DIK.DIK_FILDOC = DT6_FILDOC AND DIK.DIK_DOC = DT6_DOC AND DIK.DIK_SERIE = DT6_SERIE AND DIK.%NotDel%
			 LEFT JOIN %table:DVA% DVA ON DVA.DVA_FILIAL = DT6_FILIAL AND DVA.DVA_CDRORI = DT6_CDRORI AND DVA.DVA_CDRDES = DT6_CDRDES AND DVA.D_E_L_E_T_= ' ' 
		    LEFT JOIN %table:SE1% SE1 ON SE1.E1_FILIAL = DT6_FILDEB AND SE1.E1_PREFIXO = DT6_PREFIX AND SE1.E1_NUM = DT6_NUM AND SE1.E1_TIPO = DT6_TIPO AND SE1.%NotDel%	
		    LEFT JOIN %table:DT1% DT1 ON DT1.DT1_FILIAL = %xFilial:DT1% AND DT1.DT1_TABFRE = DT6_TABFRE AND DT1.DT1_CDRORI = DT6_CDRORI AND DT1.DT1_CDRDES = DT6_CDRDES AND DT1_CODPAS = '01' AND DT1.%NotDel%	
		   WHERE DT6_FILIAL = %xFilial:DT6%
		     AND DT6_FILDOC >= %Exp:mv_par01%
		     AND DT6_FILDOC <= %Exp:mv_par02%
		     AND DT6_DATEMI >= %Exp:Dtos(mv_par03)%
		     AND DT6_DATEMI <= %Exp:Dtos(mv_par04)%
		     AND DT6_DOCTMS >= %Exp:mv_par05%
		     AND DT6_DOCTMS <= %Exp:mv_par06%
		     AND DT6_CLIDEV >= %Exp:mv_par07%
		     AND DT6_CLIDEV <= %Exp:mv_par09%
		     AND DT6_LOJDEV >= %Exp:mv_par08%
		     AND DT6_LOJDEV <= %Exp:mv_par10%
		     AND DT6.%NotDel% 
		     AND NOT EXISTS ( SELECT  1 FROM %table:DV6% DV6
		                       WHERE  DV6_FILIAL = %xFilial:DV6%
		                         AND  DV6_CLIDEV = DT6_CLIDEV
		                         AND  DV6_LOJDEV = DT6_LOJDEV
		                         AND  DV6.DV6_INIVIG <= %Exp:Dtos(dDataBase)%
									  	 AND (DV6.DV6_FIMVIG  = %Exp:Space(Len(Dtos(DV6->DV6_FIMVIG)))% OR DV6.DV6_FIMVIG >= %Exp:Dtos(dDataBase)%) 
								       AND  DV6.%NotDel% ) 
	   ORDER BY DT6_REGORI, DT6_REGDES, DT6_FILDOC, DT6_DOC, DT6_SERIE
	EndSql 
	
	oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)
	
	oReport:SetMeter(DT6->(LastRec()))
	oReport:Section(1):Print()
	oReport:PrintTotal()
Return()

***************************************************************
//+-------------------------------------------
//|Função: AjustaSX1
//+-------------------------------------------
Static Function AjustaSX1( cPerg )
	Local aArea := GetArea()

	PutSx1( cPerg, "01","Filial Origem de?   	" ,"Filial Origem de?   " ,"Filial Origem de?   " ,"mv_ch1","C",TamSX3('DT6_FILIAL')[1],0,0,"G","","DLB"	,"033"	,"N","mv_par01")
	PutSx1( cPerg, "02","Filial Origem Até?  	" ,"Filial Origem Até?  " ,"Filial Origem Até?  " ,"mv_ch2","C",TamSX3('DT6_FILIAL')[1],0,0,"G","","DLB"	,"033"	,"N","mv_par02")
	PutSx1( cPerg, "03","Data Emissão de?    	" ,"Data Emissão de?    " ,"Data Emissão de?    " ,"mv_ch3","D",08                     ,0,0,"G","",""   	,""   	,"N","mv_par03")
	PutSx1( cPerg, "04","Data Emissão Até?   	" ,"Data Emissão Até?   " ,"Data Emissão Até    " ,"mv_ch4","D",08                     ,0,0,"G","",""   	,""   	,"N","mv_par04")
	PutSx1( cPerg, "05","Tipo Documento de?  	" ,"Tipo Documento de?  " ,"Tipo Documento de?  " ,"mv_ch5","C",01                     ,0,0,"G","","DLC"	,""   	,"N","mv_par05")
	PutSx1( cPerg, "06","Tipo Documento Até? 	" ,"Tipo Documento Até? " ,"Tipo Documento Até? " ,"mv_ch6","C",01                     ,0,0,"G","","DLC"	,""   	,"N","mv_par06")
	PutSx1( cPerg, "07","Devedor de?   			" ,"Devedor de?   		" ,"Devedor de?   		" ,"mv_ch7","C",TamSX3('DT6_CLIDEV')[1],0,0,"G","","SA1"	,""		,"N","mv_par07")
	PutSx1( cPerg, "08","Loja de?  				" ,"Loja de?  				" ,"Loja de?  				" ,"mv_ch8","C",TamSX3('DT6_LOJDEV')[1],0,0,"G","",""		,""		,"N","mv_par08")
	PutSx1( cPerg, "09","Devedor até?   		" ,"Devedor até?   		" ,"Devedor até?  	 	" ,"mv_ch9","C",TamSX3('DT6_CLIDEV')[1],0,0,"G","","SA1"	,""		,"N","mv_par09")
	PutSx1( cPerg, "10","Loja até?  				" ,"Loja até?  			" ,"Loja até?  			" ,"mv_cha","C",TamSX3('DT6_LOJDEV')[1],0,0,"G","",""		,""		,"N","mv_par10")
	
	RestArea(aArea)
Return Nil     

***************************************************************
//+-------------------------------------------
//|Função: fGetReg
//+-------------------------------------------
Static Function fGetReg(cOp,nOpc)
	Local nPos := 0
	Local xRet  
	
	If nOpc == 3
		xRet := 0
	EndIf	
	
	nPos := aScan(aRegiao, {|x| x[01] == SubStr(cOp,1,1) })
	If nPos > 0
		xRet := aRegiao[nPos,nOpc]
	EndIf
	
Return(xRet)