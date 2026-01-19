#Include "PROTHEUS.CH"
#INCLUDE "topconn.ch" 


//Borderô que relaciona os títulos da fatura
//Chamado: 20180508258220 - Retirar campos

Static lFWCodFil := FindFunction("FWCodFil")

USER FUNCTION ZFINR710()
	Local oReport
	Local aAreaR4	:= GetArea()

//	AjustaSX1()

	oReport := ReportDef()
	oReport:PrintDialog()

	RestArea(aAreaR4)  
Return()

	
//+-------------------------------------------
//|Função: ReportDef - Definicao do objeto do relatorio personalizavel e das secoes que serao utilizadas. 
//+-------------------------------------------
Static Function ReportDef()
	Local oReport
	Local oSection1
	Local oSection2
	Local cReport 	:= "FINR710" 				// Nome do relatorio
	Local cDescri 	:= "Este programa tem a fun‡„o de emitir os borderos de pagamentos." 
	Local cTitulo 	:= "Emissao de Borderos de Pagamentos" 				
	Local cPerg		:= "FIN710"					// Nome do grupo de perguntas

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas 		   				     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	pergunte("FIN710",.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Vari veis utilizadas para parametros						³
	//³ mv_par01				// Do Bordero						³
	//³ mv_par02				// At‚ o Bordero					³
	//³ mv_par03				// Data para d‚bito					³
	//³ mv_par04				// Qual Moeda						³
	//³ mv_par05				// Outras Moedas					³
	//³ mv_par06				// Converte por						³
	//³ mv_par07				// Compoen saldo por				³
	//³ mv_par08				// Considera Filial					³
	//³ mv_par09				// Da Filial						³
	//³ mv_par10				// Ate Filia						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a data para debito com a data base do sistema		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX1")

	If dbSeek (Padr( "FIN710" , Len( X1_GRUPO ) , ' ' )+"03")  // Busca a pergunta para mv_par03
		Reclock("SX1",.F.)
		Replace X1_CNT01 With "'"+dtoc(dDataBase)+"'"
		MsUnlock()
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao do componente de impressao                                      ³
	//³                                                                        ³
	//³TReport():New                                                           ³
	//³ExpC1 : Nome do relatorio                                               ³
	//³ExpC2 : Titulo                                                          ³
	//³ExpC3 : Pergunte                                                        ³
	//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
	//³ExpC5 : Descricao                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := TReport():New(cReport, cTitulo, cPerg, {|oReport| ReportPrint(oReport)}, cDescri) 

	oReport:HideHeader()	//Oculta o cabecalho do relatorio
	oReport:SetPortrait()	//Imprime o relatorio no formato retrato
	oReport:HideFooter()	//Oculta o rodape do relatorio

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                             
	//³                      Definicao das Secoes                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Secao 01                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection1 := TRSection():New(oReport, "CABECALHO" , {"SEA"})	//"CABECALHO"

	TRCell():New(oSection1, "CABEC", "", "CABECALHO" , "", 80,/*lPixel*/,/*CodeBlock*/)		//"CABECALHO"
	oSection1:SetHeaderSection(.F.)	//Nao imprime o cabecalho da secao
	oSection1:SetPageBreak(.F.)		//Salta a pagina na quebra da secao

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Secao 02                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection2 := TRSection():New(oSection1, "BORDERO" , {"SEA","SA6","SEF","SA2","SE2"})		//"BORDERO"
	TRCell():New(oSection2, "FILIAL"	, "   ", "FILIAL" 						, PesqPict("SEA","EA_FILIAL")	, TamSX3("EA_FILIAL")[1]+3	,/*lPixel*/,/*CodeBlock*/)
	TRCell():New(oSection2, "BORDERO"	, "   ", "BORDERO" 						, PesqPict("SEA","EA_NUMBOR")	, TamSX3("EA_NUMBOR")[1]+3	,/*lPixel*/,/*CodeBlock*/)
	TRCell():New(oSection2, "EA_PREFIXO", "SEA", "PRF" 							, PesqPict("SEA","EA_PREFIXO")	, TamSX3("EA_PREFIXO")[1]+3	,/*lPixel*/,/*CodeBlock*/)
	TRCell():New(oSection2, "EA_NUM"    , "SEA", "NUMERO" 						, PesqPict("SEA","EA_NUM")    	, TamSX3("EA_NUM")[1]+3    	,/*lPixel*/,/*CodeBlock*/)	
	//TRCell():New(oSection2, "EA_PARCELA", "SEA", "PC" 						, PesqPict("SEA","EA_PARCELA")	, TamSX3("EA_PARCELA")[1]+3	,/*lPixel*/,/*CodeBlock*/)
	TRCell():New(oSection2, "BENEF"     , "   ", "FORNECEDOR " 					, PesqPict("SA2","A2_NOME")   	, 33						,/*lPixel*/,/*CodeBlock*/)	
	//TRCell():New(oSection2, "EF_NUM"    , "SEF", "HISTORICO" 					, PesqPict("SEF","EF_NUM")    	, TamSX3("EF_NUM")[1]+3    	,/*lPixel*/,/*CodeBlock*/)
	//TRCell():New(oSection2, "A2_BANCO"  , "SA2", "BCO" 						, PesqPict("SA2","A2_BANCO")  	, TamSX3("A2_BANCO")[1]+3  	,/*lPixel*/,/*CodeBlock*/)
	//TRCell():New(oSection2, "A2_AGENCIA", "SA2", "AGENC" 						, PesqPict("SA2","A2_AGENCIA")	, TamSX3("A2_AGENCIA")[1]+3	,/*lPixel*/,/*CodeBlock*/)
	//TRCell():New(oSection2, "A2_DGAGE"  , "SA6", "DV"    						, PesqPict("SA2","A2_DGAGE")  	, TamSX3("A2_DGAGE")[1]+3	,/*lPixel*/,/*CodeBlock*/)	
	TRCell():New(oSection2, "A2_NUMCON" , "SA2", "NUMERO CONTA" 				, PesqPict("SA2","A2_NUMCON") 	, TamSX3("A2_NUMCON")[1]+3 	,/*lPixel*/,/*CodeBlock*/)
	TRCell():New(oSection2, "A2_DGCTA"  , "SA6", "DV"    						, PesqPict("SA2","A2_DGCTA")  	, TamSX3("A2_DGCTA")[1]+3 	,/*lPixel*/,/*CodeBlock*/)	
	TRCell():New(oSection2, "A2_CGC"  	, "SA2", "CNPJ/CPF" 					, ""       						, 22/*25*/					,/*lPixel*/,/*CodeBlock*/) 	
	TRCell():New(oSection2, "E2_VENCREA", "SE2", "DT.VENC" 						, PesqPict("SE2","E2_VENCREA")	, 15						,/*lPixel*/,/*CodeBlock*/)  
	TRCell():New(oSection2, "VALORPAGAR", ""   , "VALOR A PAGAR" 				, TM(0,17)					   	, 18						,/*lPixel*/,/*CodeBlock*/)	
	TRCell():New(oSection2, "IDCNAB"	, ""   , "ID CNAB" 						, PesqPict("SE2","E2_IDCNAB")	, TamSX3("E2_IDCNAB")[1]+6	,/*lPixel*/,/*CodeBlock*/)						
	TRCell():New(oSection2, "PEDIDO"	, ""   , "PEDIDO" 						, PesqPict("SD1","D1_PEDIDO")	, 13						,/*lPixel*/,/*CodeBlock*/)						
	TRCell():New(oSection2, "CHAMADO"	, ""   , "CHAMADO" 						, PesqPict("SE2","E2_ZZCHAMA")	, 27/*30/*35*/				,/*lPixel*/,/*CodeBlock*/)						

/*
	oSection2:Cell("A2_DGAGE"):SetCanPrint( { || !Empty( SA2->A2_AGENCIA ) } )
*/
	oSection2:Cell("A2_DGCTA"):SetCanPrint( { || !Empty( SA2->A2_NUMCON  ) } )

	oSection2:Cell("VALORPAGAR"):cTitle := PadL(oSection2:Cell("VALORPAGAR"):cTitle,oSection2:Cell("VALORPAGAR"):nSize)

	oSection2:SetTotalInLine(.T.) 	//O totalizador da secao sera impresso em coluna
	oSection2:SetHeaderBreak(.F.)   //Imprime o cabecalho das celulas apos a quebra
Return oReport

	***************************************************************
//+-------------------------------------------
//|Função: ReportPrint - Imprime o objeto oReport definido na funcao ReportDef.
//+-------------------------------------------
Static Function ReportPrint(oReport)
	Local oSection1 	:= oReport:Section(1) 
	Local oSection2 	:= oReport:Section(1):Section(1)
	Local oBreak1
	Local oFunction1
	Local cChave      	:= ""
	Local cFiltro     	:= ""
	Local cAliasSea		:= "SEA"
	Local cAliasE2		:= "SE2"
	Local cJoin 		:= ""
	Local lBaixa		:= .F.
	Local lCheque     	:= .F.
	Local lAbatimento 	:= .F.
	Local cLoja  		:= ""
	Local nVlrPagar		:= 0
	Local cModelo   	:= CriaVar("EA_MODELO")
	Local cNumConta		:= CriaVar("EA_NUMCON")
	Local lSeaEof     	:= .F.
	Local cDvCta		:= ""  
	Local cFilialSEA   
	Local nLen := 0 

	Private	cFilSEA		:=	""	
	Private nJuros := 0
	Private dBaixa := CriaVar("E2_BAIXA")
	Private lSoAberto	:=	.F.
	

	If oReport:lXlsTable
		ApMsgAlert("Formato de impressão Tabela não suportado neste relatório") //"Formato de impressão Tabela não suportado neste relatório"
		oReport:CancelPrint()
		Return
	Endif

	lSoAberto := MsgYesNo("Deseja imprimir somente títulos em aberto (com saldo)?")


	SEA->(DbGoTop())
	SE2->(DbGoTop())

	cChave := SEA->(IndexKey())

	cAliasSea 		:= GetNextAlias()

	cChave 	:= "%"+SqlOrder(cChave)+"%"

	cChave 	:= "%" + " SEA.EA_NUMBOR, SEA.EA_FORNECE, SEA.EA_LOJA " + "%"


	oSection1:BeginQuery()  

	If MV_PAR08 == 1 //Considera Filial?
		If lFWCodFil .And. (MsModoFil("SEA")[3]=="E".Or.MsModoFil("SEA")[2]=="E".Or.MsModoFil("SEA")[1]=="E")
			If MsModoFil("SEA")[3] == "E"
				nLen := Len(FwCompany(MV_PAR09))
			EndIf
			If MsModoFil("SEA")[2] == "E"
				nLen += Len(FwUnitBusiness(MV_PAR10))
			EndIf
			If MsModoFil("SEA")[1] == "E"
				nLen += Len(FwFilial(MV_PAR10))
			EndIf
			cFilialSEA := "EA_FILIAL BETWEEN '" + SubStr(MV_PAR09,1,nLen) + "' AND '" + SubStr(MV_PAR10,1,nLen) + "' " 
		Else 
			cFilialSEA := "EA_FILIAL = '" + xFilial("SEA") + "' "
		EndIf
	Else
		cFilialSEA := "EA_FILIAL = '" + xFilial("SEA") + "' "
	EndIf                     			              

	cFilialSEA := "%" + cFilialSEA + "%" 

	BeginSql Alias cAliasSea
		SELECT 	
			SEA.EA_FILIAL, SEA.EA_FILORIG, SEA.EA_NUMBOR, SEA.EA_CART, SEA.EA_PREFIXO, SEA.EA_NUM,
			SEA.EA_PARCELA, SEA.EA_TIPO, SEA.EA_FORNECE, SEA.EA_LOJA, SEA.EA_MODELO , 
			SEA.EA_PORTADO, SEA.EA_AGEDEP,SEA.EA_NUMCON, SEA.EA_DATABOR
		FROM
			%table:SEA% SEA
		WHERE 
			%Exp:cFilialSEA% AND
			(SEA.EA_NUMBOR >= %Exp:mv_par01% AND 
			SEA.EA_NUMBOR <= %Exp:mv_par02%) AND 
			SEA.EA_CART = 'P' AND
			(SEA.EA_DATABOR >= %Exp:DtoS(mv_par12)% AND 
			SEA.EA_DATABOR <= %Exp:DtoS(mv_par13)%) AND 
			SEA.%notDel%	
		ORDER BY %Exp:cChave%
	EndSql
	oSection1:EndQuery()
	oSection2:SetParentQuery()

	oSection1:SetLineCondition( { ||	 zFR710Chk(1,cAliasSea) } )
	oSection2:SetLineCondition( { ||	 zFR710Chk(2,cAliasSea) } )

	oSection2:Cell("FILIAL"):SetBlock( { || cFilSEA } )
	oSection2:Cell("BORDERO"):SetBlock( { || AllTrim( (cAliasSea)->EA_NUMBOR ) } )

	TRPosition():New(oSection2,"SE2",1,{|| If( Empty((cAliasSea)->EA_FILORIG) .AND. !Empty(xFilial("SE2")),;
											xFilial("SE2")+(cAliasSea)->EA_PREFIXO+(cAliasSea)->EA_NUM+(cAliasSea)->EA_PARCELA+(cAliasSea)->EA_TIPO+(cAliasSea)->EA_FORNECE+AllTrim((cAliasSea)->EA_LOJA),;
											(cAliasSea)->EA_FILORIG+(cAliasSea)->EA_PREFIXO+(cAliasSea)->EA_NUM+(cAliasSea)->EA_PARCELA+(cAliasSea)->EA_TIPO+(cAliasSea)->EA_FORNECE+AllTrim((cAliasSea)->EA_LOJA)) } )

	oSection2:OnPrintLine( { || lBaixa := Fr710BxVL(cAliasSea, IIf (Empty((cAliasSea)->EA_LOJA), "", (cAliasSea)->EA_LOJA)), If(!lBaixa, lBaixa := Fr710BxBA(cAliasSea), Nil ),;
								lCheque := (!Empty(SE5->E5_NUMCHEQ) .And. SEF->(MsSeek(xFilial("SEF")+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA+SE5->E5_NUMCHEQ))),;
								Fr710Config(cAliasSea, oSection2), .T. } )


	oReport:OnPageBreak( { || cFilSEA := (cAliasSea)->EA_FILIAL, ReportCabec(oReport, cModelo := (cAliasSea)->EA_MODELO, cAliasSea, lBaixa, lSeaEof) } )

	oSection2:Cell("BENEF"):SetBlock( { || cDvCta := Posicione( "SA6", 1, xFilial("SA6") + (cAliasSEA)->(EA_PORTADO+EA_AGEDEP+EA_NUMCON), "A6_DVCTA" ), ;
										cNumConta := RTrim( (cAliasSea)->EA_NUMCON ) + Iif( !Empty(cDvCta),"-","" ) + cDvCta, ;
										Fr710Benef(cAliasSea, lBaixa, lCheque, lAbatimento) } )

	oSection2:Cell("A2_CGC"    	):SetBlock( { || Transform(SA2->A2_CGC, IIF(Len(Alltrim(SA2->A2_CGC))>11,"@R 99999999/9999-99","@R 999999999-99")) } )
	oSection2:Cell("E2_VENCREA"	):SetBlock( { || SE2->E2_VENCREA } )
	oSection2:Cell("VALORPAGAR"	):SetBlock( { || Fr710VPagar(cAliasSea, lBaixa, lCheque, lAbatimento) } )
	oSection2:Cell("IDCNAB"		):SetBlock( { || Fr710IDCNAB(cAliasSea) } )
	oSection2:Cell("PEDIDO"		):SetBlock( { || Fr710PEDIDO(cAliasSea) } )
	oSection2:Cell("CHAMADO"	):SetBlock( { || Fr710CHAMADO(cAliasSea) } )

	oBreak1 := TRBreak():New(oSection1, { || (cAliasSea)->EA_NUMBOR }, "TOTAL BORDERO ..... ")

	oFunction1 := TRFunction():New(oSection2:Cell("VALORPAGAR"),,"SUM", oBreak1,,,,.F.,.T.)	

	//oBreak1:OnPrintTotal( { || ReportTxtAut(oReport, cModelo, cNumConta, oFunction1:GetLastValue()), "" } )

	oSection2:SetParentFilter({|cParam| (cAliasSea)->EA_NUMBOR == cParam },{|| (cAliasSea)->EA_NUMBOR } )

//	oSection2:Cell("A2_DGAGE"  ):SetBlock( { || SA2->A2_DGAGE } )
	oSection2:Cell("A2_DGCTA"  ):SetBlock( { || SA2->A2_DGCTA } )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao.						 								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection1:Print()
Return


//+-------------------------------------------
//|Função: Fr710BxVL - Verifica se existe movimentação bancaria ou baixas que movimentam banco.
//+-------------------------------------------
Static Function Fr710BxVL(cAliasSea, cLoja, lBaixa)
	Local sFilial
	Local cChave := "" 
	// Tratamento gestão coorporativa 
	Local lGestao   := Iif( lFWCodFil, FWSizeFilial() > 2, .F. )	// Indica se usa Gestao Corporativa
	Local cFilFwSE2 := IIF( lGestao .And. FindFunction("FwFilial"), FwFilial("SE2") , xFilial("SE2") )

	// Borderos gerados em versao anterior
	IF Empty((cAliasSea)->EA_FILORIG) .AND. !Empty( cFilFwSE2 )
		cChave := xFilial("SE2")+(cAliasSea)->EA_PREFIXO+(cAliasSea)->EA_NUM+(cAliasSea)->EA_PARCELA+(cAliasSea)->EA_TIPO+(cAliasSea)->EA_FORNECE+cLoja
	Else //Borderos gerados a partir da versao 7.10
		//	cChave := (cAliasSea)->EA_FILORIG+(cAliasSea)->EA_PREFIXO+(cAliasSea)->EA_NUM+(cAliasSea)->EA_PARCELA+(cAliasSea)->EA_TIPO+(cAliasSea)->EA_FORNECE+cLoja
		cChave := xFilial("SE2")+(cAliasSea)->EA_PREFIXO+(cAliasSea)->EA_NUM+(cAliasSea)->EA_PARCELA+(cAliasSea)->EA_TIPO+(cAliasSea)->EA_FORNECE+cLoja
	Endif
	DbSelectArea("SE2")
	dbSetOrder(1)
	MsSeek(cChave)

	If ( !Empty( xFilial("SE2") ) .and. !Empty( xFilial("SE5") )) .or. (Empty( xFilial("SE2") ) .and. !Empty( xFilial("SE5") ))
		sFilial := SE2->E2_FILIAL
	Else
		sFilial := xFilial("SE5")
	EndIf 

	dbSelectArea("SE5")
	dbSetOrder(2)
	SE5->(MsSeek(sFilial+"VL"+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+DtoS(SE2->E2_BAIXA)+SE2->E2_FORNECE+SE2->E2_LOJA ))

	While SE5->(!Eof()) .and. ;
	SE5->E5_FILIAL		== sFilial	 		.and. ;
	SE5->E5_TIPODOC		== "VL"            	.and. ;
	SE5->E5_PREFIXO		== SE2->E2_PREFIXO 	.and. ;
	SE5->E5_NUMERO		== SE2->E2_NUM 	 	.and. ;
	SE5->E5_PARCELA		== SE2->E2_PARCELA 	.and. ;
	SE5->E5_TIPO		== SE2->E2_TIPO	 	.and. ;
	SE5->E5_DATA		== SE2->E2_BAIXA	.and. ;
	SE5->E5_CLIFOR		== SE2->E2_FORNECE 	.and. ;
	SE5->E5_LOJA		== cLoja

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ S¢ considera baixas que nao possuem estorno   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !TemBxCanc(SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
			If SubStr( SE5->E5_DOCUMEN,1,6 ) == (cAliasSea)->EA_NUMBOR .And. SE5->E5_MOTBX != "PCC"
				lBaixa := .T.
				Exit
			Endif
		EndIf
		SE5->(dbSkip())
	Enddo

Return lBaixa


//+-------------------------------------------
//|Função: Fr710BxBA - Verifica se existe baixa automatica ou baixa que nao tenha movimentacao bancaria.
//+-------------------------------------------
Static Function Fr710BxBA(cAliasSea, lBaixa)
	Local sFilial
	Local cChave := ""
	// Tratamento gestão coorporativa 
	Local lGestao   := Iif( lFWCodFil, FWSizeFilial() > 2, .F. )	// Indica se usa Gestao Corporativa
	Local cFilFwSE2 := IIF( lGestao .And. FindFunction("FwFilial"), FwFilial("SE2") , xFilial("SE2") )


	// Borderos gerados em versao anterior
	IF Empty((cAliasSea)->EA_FILORIG) .AND. !Empty( cFilFwSE2 )
		cChave := xFilial("SE2")+(cAliasSea)->EA_PREFIXO+(cAliasSea)->EA_NUM+(cAliasSea)->EA_PARCELA+(cAliasSea)->EA_TIPO+(cAliasSea)->EA_FORNECE+(cAliasSea)->EA_LOJA
	Else //Borderos gerados a partir da versao 7.10
		//   cChave := (cAliasSea)->EA_FILORIG+(cAliasSea)->EA_PREFIXO+(cAliasSea)->EA_NUM+(cAliasSea)->EA_PARCELA+(cAliasSea)->EA_TIPO+(cAliasSea)->EA_FORNECE+(cAliasSea)->EA_LOJA
		cChave := xFilial("SE2")+(cAliasSea)->EA_PREFIXO+(cAliasSea)->EA_NUM+(cAliasSea)->EA_PARCELA+(cAliasSea)->EA_TIPO+(cAliasSea)->EA_FORNECE+(cAliasSea)->EA_LOJA
	Endif   

	DbSelectArea("SE2")
	dbSetOrder(1)
	MsSeek(cChave)

	If ( !Empty( xFilial("SE2") ) .and. !Empty( xFilial("SE5") )) .or. (Empty( xFilial("SE2") ) .and. !Empty( xFilial("SE5") ))
		sFilial := SE2->E2_FILIAL
	Else
		sFilial := xFilial("SE5")
	EndIf 

	dbSelectArea("SE5")
	dbSetOrder(2)

	If (SE5->(MsSeek( sFilial +"BA"+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+DtoS(SE2->E2_BAIXA)+SE2->E2_FORNECE+SE2->E2_LOJA)))
		While SE5->(!Eof()) .and. ;
		SE5->E5_FILIAL		== sFilial			.and. ;
		SE5->E5_TIPODOC		== "BA"            	.and. ;
		SE5->E5_PREFIXO		== SE2->E2_PREFIXO 	.and. ;
		SE5->E5_NUMERO		== SE2->E2_NUM 	 	.and. ;
		SE5->E5_PARCELA		== SE2->E2_PARCELA 	.and. ;
		SE5->E5_TIPO		== SE2->E2_TIPO	 	.and. ;
		SE5->E5_DATA		== SE2->E2_BAIXA	.and. ;
		SE5->E5_CLIFOR		== SE2->E2_FORNECE 	.and. ;
		SE5->E5_LOJA		== SE2->E2_LOJA

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ S¢ considera baixas que nao possuem estorno   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !TemBxCanc(SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
				If SubStr( SE5->E5_DOCUMEN,1,6 ) == (cAliasSea)->EA_NUMBOR .And. SE5->E5_MOTBX != "PCC"
					lBaixa := .T.
					Exit
				Endif
			EndIf
			SE5->(dbSkip())
		Enddo
	Endif

Return lBaixa


//+-------------------------------------------
//|Função: Fr710Benef - Retorna o campo Beneficiario conforme o modelo do bordero. 
//+-------------------------------------------
Static Function Fr710Benef(cAliasSea, lBaixa, lCheque, lAbatimento)
	Local cBenef 	:= ""
	Local cChave	:= ""
	Local lGestao	:= Iif( lFWCodFil, FWSizeFilial() > 2, .F. )	// Indica se usa Gestao Corporativa 

	SE2->(dbSetOrder(1))
	SE2->(DbSeek(FwxFilial("SE2",(cAliasSea)->EA_FILORIG)+(cAliasSea)->(EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA)))  

	// Localiza o fornecedor do titulo que esta no bordero
	// Borderos gerados em versao anterior
	IF Empty((cAliasSea)->EA_FILORIG) .AND. !Empty(IIf(lGestao,FWFilial("SA2"),xFilial("SA2")))
		cChave := xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA
	Else //Borderos gerados a partir da versao 7.10
		If !Empty((cAliasSea)->EA_FILORIG) .AND. !Empty(Iif(lGestao,FWFilial("SA2"),xFilial("SA2")))
			cChave := (cAliasSea)->EA_FILORIG+SE2->E2_FORNECE+SE2->E2_LOJA
		Else	
			cChave := xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA
		Endif
	Endif

	SA2->(MsSeek(cChave))

	If (cAliasSea)->EA_MODELO $ "CH/02"
		If !lAbatimento
			If lCheque
				cBenef := SEF->EF_BENEF
			ElseIf lBaixa
				cBenef := SE5->E5_BENEF
			Else
				cBenef := SE2->E2_NOMFOR
			Endif
		EndIf
	Else
		cBenef := SE2->E2_NOMFOR
	Endif	
Return cBenef


//+-------------------------------------------
//|Função: Fr710VPagar - Faz os calculos dos valores a pagar dos titulos.
//+-------------------------------------------
Static Function Fr710VPagar(cAliasSea, lBaixa, lCheque, lAbatimento)
	Local nAbat  	:= 0
	Local nVlrPagar	:= 0          
	DEFAULT lBaixa 	:= .F. 

	SE2->(dbSetOrder(1))
	SE2->(DbSeek(FwxFilial("SE2",(cAliasSea)->EA_FILORIG)+(cAliasSea)->(EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA)))  

	If lAbatimento
		nAbat 	:= SE2->E2_SALDO
	Else
		nAbat := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA, SE2->E2_FILIAL)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua calculo dos juros do titulo posicionado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fa080Juros(1)	
	dbSelectArea( "SA2" )
	dbSeek( xFilial("SA2")+SE2->(E2_FORNECE+E2_LOJA))

	/*If lBaixa .And. SA2->A2_TIPO == "F" .And. SA2->A2_CALCIRF == "2"
	If ! lAbatimento
	nVlrPagar := Round(NoRound(xMoeda(SE5->E5_VALOR,SE2->E2_MOEDA,MV_PAR04,Iif(MV_PAR06==1,(cAliasSea)->EA_DATABOR,dDataBase),MsDecimais(1)+1),MsDecimais(1)+1),MsDecimais(1))
	nAbat := 0
	EndIf
	Else*/
	If ! lAbatimento
		If mv_par07 == 1
			nVlrPagar := Round(NoRound(xMoeda(SE2->E2_SALDO-SE2->E2_SDDECRE+SE2->E2_SDACRES-nAbat+nJuros,SE2->E2_MOEDA,MV_PAR04,Iif(MV_PAR06==1,(cAliasSea)->EA_DATABOR,dDataBase),MsDecimais(1)+1,SE2->E2_TXMOEDA ,SM2->M2_MOEDA2),MsDecimais(1)+1),MsDecimais(1))
		Else
			nVlrPagar := Round(NoRound(xMoeda(SE2->E2_VALOR-SE2->E2_DECRESC+SE2->E2_ACRESC-nAbat+nJuros,SE2->E2_MOEDA,MV_PAR04,Iif(MV_PAR06==1,(cAliasSea)->EA_DATABOR,dDataBase),MsDecimais(1)+1,SE2->E2_TXMOEDA ,SM2->M2_MOEDA2),MsDecimais(1)+1),MsDecimais(1))
		EndIf
	Endif

	If lSoAberto .and. SE2->E2_SALDO == 0
		nVlrPagar := 0
	EndIf
	
Return nVlrPagar


//+-------------------------------------------
//|Função: Fr710IDCNAB - Pega o ID CNAB
//+-------------------------------------------
Static Function Fr710IDCNAB(cAliasSea)	
	Local cRet	:= ""

	SE2->(dbSetOrder(1))
	If SE2->(DbSeek(FwxFilial("SE2",(cAliasSea)->EA_FILORIG)+(cAliasSea)->(EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA)))  
		cRet 	:= SE2->E2_IDCNAB
	EndIf
	Return cRet                


//+-------------------------------------------
//|Função: Fr710PEDIDO - Pega o Pedido
//+-------------------------------------------
Static Function Fr710PEDIDO(cAliasSea)	
	Local cRet		:= ""
	Local cAlias	:= GetNextAlias()
	Local aArray 	:= {}

	SE2->(dbSetOrder(1))
	If SE2->(DbSeek(FwxFilial("SE2",(cAliasSea)->EA_FILORIG)+(cAliasSea)->(EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA)))  
		IF !Empty(SE2->E2_FATURA) .And. AllTrim(SE2->E2_FATURA) == 'NOTFAT'

			BeginSQL Alias cAlias
			SELECT 
				D1_PEDIDO
			FROM 
				%TABLE:SE2% SE2               
				INNER JOIN %TABLE:SD1% SD1 ON SD1.%NOTDEL% AND SD1.D1_FILIAL = SE2.E2_FILIAL AND SD1.D1_DOC = SE2.E2_NUM AND SD1.D1_FORNECE = SE2.E2_FORNECE AND SD1.D1_LOJA = SE2.E2_LOJA 
			WHERE
				SE2.%NOTDEL% AND
				SE2.E2_FILIAL = %EXP:SE2->E2_FILIAL% AND SE2.E2_FATURA = %EXP:SE2->E2_NUM%
			EndSQL

			(cAlias)->(DbGoTop())
			While (cAlias)->(!Eof())

				If aScan(aArray, {|x| x[01] == (cAlias)->D1_PEDIDO }) == 0
					aAdd(aArray , { (cAlias)->D1_PEDIDO })

					If !Empty(cRet)
						cRet += ", "	
					EndIf

					cRet += (cAlias)->D1_PEDIDO
				EndIf	 

				(cAlias)->(dbSkip())
			EndDo
			(cAlias)->(dbCloseArea())
		Else
			SD1->(dbSetOrder(1))
			If SD1->(dbSeek(SE2->E2_FILIAL+SE2->E2_NUM+SE2->E2_PREFIXO+SE2->E2_FORNECE+SE2->E2_LOJA)) 	
				cRet := SD1->D1_PEDIDO
			EndIf
		EndIf
	EndIf
	Return cRet               


//+-------------------------------------------
//|Função: Fr710FATURA - Pega os titulos contidos na fatura
//+-------------------------------------------
Static Function Fr710FATURA(cAliasSea,oSection2)	
	Local cAliasE2	:= GetNextAlias()

	If AllTrim((cAliasSea)->EA_PREFIXO) == "FAT"

		BeginSQL Alias cAliasE2
		SELECT
			E2_FILIAL, 
			E2_PREFIXO,
			E2_NUM,
			E2_PARCELA,
			E2_VENCREA,
			E2_FORNECE,
			E2_LOJA
		FROM 
			%TABLE:SE2% SE2               
		WHERE
			SE2.%NOTDEL% AND
			SE2.E2_FILIAL = %EXP:(cAliasSea)->EA_FILORIG% AND 
			SE2.E2_FATURA = %EXP:(cAliasSea)->EA_NUM% AND 
			SE2.E2_FORNECE = %EXP:(cAliasSea)->EA_FORNECE% AND
			SE2.E2_LOJA = %EXP:(cAliasSea)->EA_LOJA%
		EndSQL

		(cAliasE2)->(DbGoTop())
		While (cAliasE2)->(!Eof())

			oSection2:Cell("EA_PREFIXO"):SetBlock( { || " " } )
			oSection2:Cell("EA_NUM"):SetBlock( { || (cAliasE2)->E2_NUM } )
//			oSection2:Cell("EA_PARCELA"):SetBlock( { || (cAliasE2)->E2_PARCELA } )
			oSection2:Cell("BENEF"):SetBlock( { || " " } )
			oSection2:Cell("EF_NUM"):SetBlock( { || " " } )
//			oSection2:Cell("A2_BANCO"):SetBlock( { || " " } )
//			oSection2:Cell("A2_AGENCIA"):SetBlock( { || " " } )
//			oSection2:Cell("A2_DGAGE"):SetBlock( { || " " } )
			oSection2:Cell("A2_NUMCON"):SetBlock( { || " " } )
			oSection2:Cell("A2_DGCTA"):SetBlock( { || " " } )
			oSection2:Cell("A2_CGC"):SetBlock( { || " " } )	   
			oSection2:Cell("E2_VENCREA"):SetBlock( { || (cAliasE2)->E2_VENCREA } )
			oSection2:Cell("VALORPAGAR"):SetBlock( { || 0.00 } )
			oSection2:Cell("IDCNAB"):SetBlock( { || " " } )
			oSection2:Cell("PEDIDO"):SetBlock( { || Posicione("SD1",1,(cAliasE2)->E2_FILIAL+(cAliasE2)->E2_NUM+(cAliasE2)->E2_PREFIXO+(cAliasE2)->E2_FORNECE+(cAliasE2)->E2_LOJA,"D1_PEDIDO") } )	
			oSection2:Cell("CHAMADO"):SetBlock( { || (cAliasE2)->E2_ZZCHAMA } )

			(cAliasE2)->(dbSkip())
		EndDo
		(cAliasE2)->(dbCloseArea())	
	EndIf
Return                


//+-------------------------------------------
//|Função: ReportCabec - Monta o cabecalho do relatorio.
//+-------------------------------------------
Static Function ReportCabec(oReport, cModelo, cAliasSea, lBaixa, lSeaEof)
	Local cStartPath	:= GetSrvProfString("Startpath","")
	Local cLogo			:= ""
	Local cTexto 		:= ""
	Local lHlpNoTab 	:= .F.

	//Se a quebra de secao for na impressao do texto da autorizacao
	//Volta o registro para imprimir o cabecalho
	If (cAliasSea)->(EOF())
		lSeaEof := .T.
		(cAliasSea)->(dbSkip(-1))	
		cModelo := (cAliasSea)->EA_MODELO
	EndIf   

	dbSelectArea( "SA6" )
	DbSeek(FwxFilial("SA6",(cAliasSea)->EA_FILORIG)+(cAliasSea)->(EA_PORTADO+EA_AGEDEP+EA_NUMCON))
	If lBaixa
		SA6->(MsSeek(xFilial("SA6")+SE5->(E5_BANCO+E5_AGENCIA+E5_CONTA)))
	Else
		SA6->(MsSeek(xFilial("SA6")+(cAliasSea)->(EA_PORTADO+EA_AGEDEP+EA_NUMCON)))
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o modelo do documento.				  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lHlpNoTab := IIf(Empty(cModelo),.F.,.T.)
	cTexto := Tabela("58",@cModelo,lHlpNoTab)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o cabecalho.							  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:ThinLine()

	cLogo := cStartPath + "LGRL" + SM0->M0_CODIGO + cFilSEA + ".BMP" 	// Empresa+Filial

	If !File( cLogo )
		cLogo := cStartPath + "LGRL" + SM0->M0_CODIGO + ".BMP" 						// Empresa
	endif

	oReport:SkipLine()
	oReport:SayBitmap (oReport:Row(),005,cLogo,291,057)
	oReport:SkipLine()
	oReport:SkipLine()
	oReport:SkipLine()
	oReport:ThinLine()
	oReport:SkipLine()
	oReport:SkipLine()
	//Texto do tipo de bordero
	oReport:PrintText(SM0->M0_NOME + PadC(OemToAnsi("AUTORIZACAO PARA PAGAMENTO DE COMPROMISSOS"),100) + OemToAnsi("EMISSAO : ")+DtoC(dDataBase))
	oReport:PrintText(PadR(POSICIONE("SM0", 1, CEMPANT+cFilSEA, "M0_FILIAL"),Len(SM0->M0_NOME)) + PadC(cTexto,100))// + OemToAnsi("RELACAO : ") + (cAliasSea)->EA_NUMBOR)
	oReport:SkipLine()
	oReport:SkipLine()
	//Dados do Banco
	oReport:PrintText(Pad(OemToAnsi("AO ") + SA6->A6_NOME,100))
	oReport:PrintText(Pad(	OemToAnsi("AGENCIA : ") + RTrim(SA6->A6_AGENCIA) + Iif( !Empty(SA6->A6_DVAGE),"-","") + RTrim(SA6->A6_DVAGE) + ;
	OemToAnsi(" - C/C ") + RTrim(SA6->A6_NUMCON)  + Iif( !Empty(SA6->A6_DVCTA),"-","") + RTrim(SA6->A6_DVCTA),100))
	oReport:PrintText(Pad(SA6->A6_END + " "  + SA6->A6_MUN + " " + SA6->A6_EST,100))
	oReport:SkipLine()
	oReport:SkipLine()
	oReport:ThinLine()

	If lSeaEof
		(cAliasSea)->(dbSkip())
	EndIf
Return ""

	***************************************************************
//+-------------------------------------------
//|Função: Fr710Config - Exibe ou oculta as colunas do relatorio, conforme o modelo do bordero.
//+------------------------------------------- 
Static Function Fr710Config(cAliasSea, oSection2)
/*
	Do Case

		Case (cAliasSea)->EA_MODELO $ "CH/02"   
		oSection2:Cell("EF_NUM"    ):Enable()	
		oSection2:Cell("EF_NUM"    ):SetBlock({ || "CH. " + SEF->EF_NUM})
		oSection2:Cell("A2_BANCO"  ):Disable()	
		oSection2:Cell("A2_AGENCIA"):Disable()	
		oSection2:Cell("A2_DGAGE"  ):Disable()
		oSection2:Cell("A2_NUMCON" ):Disable()
		oSection2:Cell("A2_DGCTA"  ):Disable()
		oSection2:Cell("A2_CGC"    ):Disable()
		Case (cAliasSea)->EA_MODELO $ "CT/30"
		oSection2:Cell("A2_BANCO"  ):Disable()	
		oSection2:Cell("A2_AGENCIA"):Disable()	
		oSection2:Cell("A2_DGAGE"  ):Disable()
		oSection2:Cell("A2_NUMCON" ):Disable()	
		oSection2:Cell("A2_DGCTA"  ):Disable()
		oSection2:Cell("A2_CGC"    ):Disable()	
		//Verifica se existe numero de cheque
		If (SEF->(MsSeek(xFilial("SEF") + SE5->E5_BANCO + SE5->E5_AGENCIA + SE5->E5_CONTA + SE5->E5_NUMCHEQ)))
			oSection2:Cell("EF_NUM"    ):SetTitle("NUM. CHEQUE")
			oSection2:Cell("EF_NUM"    ):SetBlock({ || SEF->EF_NUM})
			oSection2:Cell("EF_NUM"    ):Enable()	
		Else
			oSection2:Cell("EF_NUM"    ):SetTitle("")
		EndIf

		Case (cAliasSea)->EA_MODELO $ "CT/31"
		oSection2:Cell("A2_BANCO"  ):Disable()	
		oSection2:Cell("A2_AGENCIA"):Disable()	
		oSection2:Cell("A2_DGAGE"  ):Disable()
		oSection2:Cell("A2_NUMCON" ):Disable()	
		oSection2:Cell("A2_DGCTA"  ):Disable()
		oSection2:Cell("A2_CGC"    ):Disable()	
		//Verifica se existe numero de cheque
		If (SEF->(MsSeek(xFilial("SEF") + SE5->E5_BANCO + SE5->E5_AGENCIA + SE5->E5_CONTA + SE5->E5_NUMCHEQ)))
			oSection2:Cell("EF_NUM"    ):SetTitle("NUM. CHEQUE")
			oSection2:Cell("EF_NUM"    ):SetBlock({ || SEF->EF_NUM})
			oSection2:Cell("EF_NUM"    ):Enable()	
		Else
			oSection2:Cell("EF_NUM"    ):SetTitle("NUM. CHEQUE")
		EndIf
		Case (cAliasSea)->EA_MODELO $ "CC/01/03/04/05/10/41/43"
		oSection2:Cell("A2_BANCO"  ):Enable()
		oSection2:Cell("A2_AGENCIA"):Enable()
		oSection2:Cell("A2_DGAGE"  ):Enable()
		oSection2:Cell("A2_NUMCON" ):Enable()
		oSection2:Cell("A2_DGCTA"  ):Enable()
		oSection2:Cell("A2_CGC"    ):Enable()
		oSection2:Cell("EF_NUM"    ):Disable()
	EndCase
*/
Return()


//+-------------------------------------------
//|Função: ReportTxtAut - Imprime o Total Geral por extenso e as mensagens de autorizacao, conforme o modelo do bordero.
//+-------------------------------------------   
Static Function ReportTxtAut(oReport, cModelo, cNumConta, nVlrSecao)
	Local nCount

	oReport:SkipLine()
	oReport:PrintText(AllTrim(Extenso(nVlrSecao,.F.,MV_PAR04)))
	oReport:SkipLine()

	If cModelo $ "CH/02"
		oReport:PrintText("AUTORIZAMOS V.SAS. A EMITIR OS CHEQUES NOMINATIVOS AOS BENEFICIARIOS EM REFERENCIA,")
		oReport:PrintText("DEBITANDO EM NOSSA CONTA CORRENTE NO DIA " + DtoC( mv_par03 ))
		oReport:PrintText("PELO VALOR ACIMA TOTALIZADO.")
	Elseif cModelo $ "CT/30"
		oReport:PrintText("AUTORIZAMOS V.SAS. A PAGAR OS TITULOS ACIMA RELACIONADOS EM NOSSA")
		oReport:PrintText("CONTA MOVIMENTO NO DIA " + DtoC( mv_par03 ) + OemToAnsi(", PELO VALOR ACIMA TOTALIZADO."))	
	Elseif cModelo $ "CP/31"
		oReport:PrintText("AUTORIZAMOS V.SAS. A PAGAR OS TITULOS EM REFERENCIA, LEVANDO A DEBITO DE NOSSA")
		oReport:PrintText("CONTA CORRENTE NUM. " + cNumConta + OemToAnsi(" NO DIA ") + DtoC( mv_par03 ) + OemToAnsi(" PELO VALOR ACIMA TOTALIZADO."))	
	Elseif cModelo $ "CC/01/03/04/05/10/41/43"
		oReport:PrintText("AUTORIZAMOS V.SAS. A EMITIREM ORDEM DE PAGAMENTO, OU DOC PARA OS BANCOS/CONTAS ACIMA.")
		oReport:PrintText("DOS TITULOS RESPECTIVOS DEBITANDO EM NOSSA C/CORRENTE NUM " + cNumConta)   
		oReport:PrintText("NO DIA " + dToC( mv_par03 ) + OemToAnsi(" PELO VALOR ACIMA TOTALIZADO."))   	
	Else
		oReport:PrintText("AUTORIZAMOS V.SAS. A PAGAR OS TITULOS EM REFERENCIA, LEVANDO A DEBITO DE NOSSA")  
		oReport:PrintText("CONTA CORRENTE NUM. " + cNumConta + OemToAnsi(" NO DIA ") + DtoC( mv_par03 ) + OemToAnsi(" PELO VALOR ACIMA TOTALIZADO."))   	
	EndIf

	For nCount := 1 to 5
		oReport:SkipLine()
	Next

	oReport:PrintText("-----------------------------------",/*nRow*/,900)
	oReport:PrintText(POSICIONE("SM0", 1, CEMPANT+cFilSEA, "M0_NOMECOM")  ,/*nRow*/,900)	
Return ""


//+-------------------------------------------
//|Função: zFR710Chk - Verifica quais titulos tem amarracao com o bordero e faz as devidas validacoes.
//+-------------------------------------------   
Static Function zFR710Chk(nValid,cAliasQuery)
	Local aArea    := GetArea()                                                                                 
	Local aAreaQry := (cAliasQuery)->(GetArea())
	Local lRetorno := .T.
	Local nSaldo   := 0

	If !Empty((cAliasQuery)->EA_FILORIG)//Se possui EA_FILORIG, utilizo esse campo na chave de busca

		dbSelectArea("SE2")
		SE2->(dbSetOrder(1))
		SE2->(dbSeek((cAliasQuery)->(EA_FILORIG+EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA)))

		While !SE2->(Eof()) .And. (cAliasQuery)->(EA_FILORIG+EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA) ==;
		SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)
			If nValid == 1 //oSection1
				lRetorno :=	(MV_PAR05 == 1 .Or. SE2->E2_NUMBOR == (cAliasQuery)->EA_NUMBOR)
			Else //oSection2
				lRetorno :=	(MV_PAR05 == 1 .Or. SE2->E2_MOEDA == MV_PAR04)
			EndIf
			nSaldo += SE2->E2_SALDO
			If lRetorno
				RecLock("SE2",.F.)
					E2_ZDTBORD := MV_PAR03
				MsUnLock()
			EndIf			
			SE2->(dbSkip())
		EndDo 
	Else//Validação anterior, caso o EA_FILORIG esteja em branco
		dbSelectArea("SE2")
		SE2->(dbSetOrder(1))
		SE2->(dbSeek(xFilial("SE2")+(cAliasQuery)->(EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA)))

		While !SE2->(Eof()) .And. xFilial("SE2")+(cAliasQuery)->(EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA) ==;
		SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)
			If nValid == 1 //oSection1
				lRetorno :=	(MV_PAR05 == 1 .Or. SE2->E2_NUMBOR == (cAliasQuery)->EA_NUMBOR)
			Else //oSection2
				lRetorno :=	(MV_PAR05 == 1 .Or. SE2->E2_MOEDA == MV_PAR04)
			EndIf
			nSaldo += SE2->E2_SALDO
			If lRetorno
				RecLock("SE2",.F.)
					E2_ZDTBORD := MV_PAR03
				MsUnLock()
			EndIf
			SE2->(dbSkip())
		EndDo 
	EndIf	
	 
	If lSoAberto .and. nSaldo == 0
		lRetorno := .F.
	EndIf	

	RestArea(aAreaQry)
	RestArea(aArea)	
Return lRetorno


//+-------------------------------------------
//|Função: AjustaSX1 - Atualizar dicionario de perguntas do relatorio de Bordero de Pagamentos. 
//+-------------------------------------------   
Static Function AjustaSX1()
	Local aHelpPor	:= {}
	Local aHelpEng	:= {}
	Local aHelpSpa	:= {}
	Local aArea 	:= GetArea()   
	Local nTamFilial 	:= IIf( lFWCodFil, FWGETTAMFILIAL, TamSx3( "SEA_FILIAL" )[1] )     

	Aadd( aHelpPor, "Selecione a forma de composicao do saldo"  )
	Aadd( aHelpPor, "dos títulos, que pode ser por saldo "      )
	AAdd( aHelpPor, "atual ou valor original dos títulos. "     )

	Aadd( aHelpSpa, "Seleccione la forma de composición del  "  )
	Aadd( aHelpSpa, "saldo de los títulos, los cuales serán  "  )
	Aadd( aHelpSpa, "por el saldo actual o valor original    "  )
	Aadd( aHelpSpa, "de los títulos."                           )

	Aadd( aHelpEng, "Choose the form of balance composition."  )
	Aadd( aHelpEng, "Current balance or original value of   "  )
	Aadd( aHelpEng, "bills. "                                  )

	PutSx1( "FIN710", "07","Compoem Saldo por ?","¿Componen Saldo por ?","Set Balance by ?","mv_ch7","N",1,0,1,"C","","","","",;
	"mv_par07","Saldo Atual","Saldo Actual","Current Balance","","Valor Original","Valor Original","Original Value","","","","","","","","","",;
	aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpSpa	:= {}
	aHelpEng	:= {}                                    

	// Portugues
	Aadd(aHelpPor,"Selecione a opção 'Sim' para que a " )
	Aadd(aHelpPor,"geração do relatório considere as " )
	Aadd(aHelpPor,"filiais a serem informadas nos campos " )
	Aadd(aHelpPor,"a seguir, ou 'Não' caso deseja imprimir " )
	Aadd(aHelpPor,"apenas os dados da filial atual." )		
	// Espanhol
	Aadd(aHelpSpa,"Elija la opcion 'Si' para que la " )
	Aadd(aHelpSpa,"generacion del informe considere las " )
	Aadd(aHelpSpa,"sucursales que se deben informar en los " )
	Aadd(aHelpSpa,"campos a seguir, o 'No' si desea imprimir " )
	Aadd(aHelpSpa,"apenas los datos de la cucursal actual." )
	// Ingles
	Aadd(aHelpEng,"Select the option 'Yes' so that the reports " )
	Aadd(aHelpEng,"generation can consider the branches to be " )
	Aadd(aHelpEng,"entered in the following fields. If you want " )
	Aadd(aHelpEng,"to print just the data about the current " )
	Aadd(aHelpEng,"branch, select 'No'." )

	PutSx1( "FIN710", "08","Considera Filiais ?","¿Considera Afiliado ?","Considers Affiliate ?","mv_ch8","N",1,0,1,"C","","","","",;
	"mv_par08","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",;
	aHelpPor,aHelpEng,aHelpSpa)                                                                   

	aHelpPor	:= {}
	aHelpSpa	:= {}
	aHelpEng	:= {}                                                                 

	// Portugues
	Aadd(aHelpPor,"Caso a resposta do parâmetro anterior " )
	Aadd(aHelpPor,"'Considera Filiais?' seja igual  a 'Sim'," )
	Aadd(aHelpPor,"Informe o código inicial do intervalo de " )
	Aadd(aHelpPor,"números de filiais da sua empresa, a serem " )
	Aadd(aHelpPor,"considerados na geração do relatório." )

	// Espanhol
	Aadd(aHelpSpa,"Si la respuesta del parametro anterior " )
	Aadd(aHelpSpa,"'¿Considera Sucursales?' es igual a 'Si'," )
	Aadd(aHelpSpa,"digite el codigo inicial del intervalo de " )
	Aadd(aHelpSpa,"numeros de sucursales de su empresa que se " )
	Aadd(aHelpSpa,"debe considerar en la generacion del informe." )

	// Ingles
	Aadd(aHelpEng,"In case the answer given to the previous " )
	Aadd(aHelpEng,"parameter ('Cons. Branches Below?') is 'Yes'," )
	Aadd(aHelpEng,"enter in this field the initial code of your " )	
	Aadd(aHelpEng,"company´s branches number interval to be " )	
	Aadd(aHelpEng,"considered when generating the report." )   

	PutSx1( "FIN710","09"," Da Filial ","De Sucursal","From Branch",;
	"mv_ch9","C",nTamFilial,0,0,"G","","SM0","033","","mv_par09","","","","","","","",;
	"","","","","","",	aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor	:= {}
	aHelpSpa	:= {}
	aHelpEng	:= {}                                                                 

	// Portugues
	Aadd(aHelpPor,"Caso a resposta do parâmetro anterior " )
	Aadd(aHelpPor,"'Considera Filiais?' seja igual  a 'Sim'," )
	Aadd(aHelpPor,"Informe o código final do intervalo de " )
	Aadd(aHelpPor,"números de filiais da sua empresa, a serem " )
	Aadd(aHelpPor,"considerados na geração do relatório." )

	// Espanhol
	Aadd(aHelpSpa,"Si la respuesta del parametro anterior " )
	Aadd(aHelpSpa,"'¿Considera Sucursales?' es igual a 'Si'," )            
	Aadd(aHelpSpa,"digite el codigo final del intervalo de " )
	Aadd(aHelpSpa,"numeros de sucursales de su empresa que se " )
	Aadd(aHelpSpa,"debe considerar en la generacion del informe." )

	// Ingles
	Aadd(aHelpEng,"In case the answer given to the previous " )
	Aadd(aHelpEng,"parameter ('Cons. Branches Below?') is 'Yes'," )
	Aadd(aHelpEng,"enter in this field the final code of your " )	
	Aadd(aHelpEng,"company´s branches number interval to be " )	
	Aadd(aHelpEng,"considered when generating the report." )	  


	PutSx1( "FIN710","10","Ate a Filial","A Sucursal","To Branch",;
	"mv_ch10","C",nTamFilial,0,0,"G","","SM0","033","","mv_par10","","","","zz","","","",;
	"","","","","","","","","")	    

	aHelpPor	:= {}
	aHelpSpa	:= {}
	aHelpEng	:= {}                                                                 

	Aadd(aHelpPor,"Selecione em qual moeda deve ser emitido " )
	Aadd(aHelpPor,"o relatório." )
	Aadd(aHelpSpa,"Elija la moneda en la cual se debe emitir " )
	Aadd(aHelpSpa,"el informe." )	
	Aadd(aHelpEng,"Select the currency in which the report " )
	Aadd(aHelpEng,"will be issued." )	   

	PutHelp("P.FIN15015.", aHelpPor,aHelpEng, aHelpSpa, .T.)

	PutSx1( "FIN710","11","Dt. Bord. De","Dt. Bord. De","Dt. Bord. De",;
	"mv_ch11","D",8,0,0,"G","","","","","mv_par11","","","","","","","",;
	"","","","","","","","","")	 
	
	PutSx1( "FIN710","12","Dt. Bord. Até","Dt. Bord. Até","Dt. Bord. Até",;
	"mv_ch12","D",8,0,0,"G","","","","","mv_par12","","","","","","","",;
	"","","","","","","","","")	 	
	


	RestArea(aArea)
Return 


//+-------------------------------------------
//|Função: MsModoFil - Retornar o modo de compartilhamento de cada tabela. 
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

//+-------------------------------------------
//|Função: Fr710CHAMADO - Pega o Numero do Chamado
//+-------------------------------------------
Static Function Fr710CHAMADO(cAliasSea)	
	Local 	cRet		:= 	""
	Local	aArea		:=	GetArea()
	Local	aAreaSE2	:=	SE2->(GetArea())

	SE2->(dbSetOrder(1))
	If SE2->(DbSeek(FwxFilial("SE2",(cAliasSea)->EA_FILORIG)+(cAliasSea)->(EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA)))  
		cRet := SE2->E2_ZZCHAMA
	EndIf

	RestArea(aAreaSE2)
	RestArea(aArea)	
Return cRet            
