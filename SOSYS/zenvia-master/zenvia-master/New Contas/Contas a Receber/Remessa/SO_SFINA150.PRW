#INCLUDE "FINA150.CH"
#include "PROTHEUS.ch"

/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: Fina150.PRW                                                               ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Wagner Xavier   			         									##
// Data......: 26/05/92                                                             ##
// Objetivo..: Gera o arquivo de envio de titulos para o banco.						##
// 			   Ordem: sbornum > so_bcall > SO_SFINAL150 || NewBaixa					##
// 																					##
// #################################################################################*/
User Function SFina150(aData, nBanco)

	Local bValidDir	:=	.F. //ExistDir("C:\Skyline\Santander\Recebimento\Outbox")

	PRIVATE aBords 							 // array com lista de borderos para fazer
	
	PRIVATE cArqConfig := '' 				 // par03
	PRIVATE cArqSaida  := ''                 // par04  
	PRIVATE cCadastro  := OemToAnsi(STR0005) // Comunicacao Bancaria - Envio Cobranca
	PRIVATE cCNABMod   := 0				 	 // mv_par09		 // Cnab 1 / Cnab 2    
	PRIVATE cConsFil   := 1			 		 // mv_par10		 // Considera Filiais  
	PRIVATE cDFil	   := ''		 		 // mv_par11		 // De Filial   	   
	PRIVATE	cAFil	   := 'ZZZZZZ'   		 // mv_par12		 // Ate Filial         
	PRIVATE cQuebra	   := 1			 	 	 // mv_par13		 // Quebra por ?	   
	PRIVATE	cSelFil	   := 1			 		 // mv_par14		 // Seleciona Filial?  

	// #################################################################################
	// A funcao SomaAbat reabre o SE1 com outro nome pela ChkFile, pois 			  ##
	// o filtro do SE1, desconsidera os abatimentos									  ##
	// #################################################################################
	// Variaveis utilizadas para parametros											  ##
	// 											  									  ##
	// mv_par01		 // Do Bordero 		   											  ##
	// mv_par02		 // Ate o Bordero 	   											  ##
	// mv_par03		 // Arq.Config 		   											  ##
	// mv_par04		 // Arq. Saida    	   											  ##
	// mv_par05		 // Banco     		   											  ##
	// mv_par06		 // Agenciao     	   											  ##
	// mv_par07		 // Conta   		   											  ##
	// mv_par08		 // Sub-Conta  		   											  ##
	// cCNABMod		 // Cnab 1 / Cnab 2    											  ##
	// cConsFil		 // Considera Filiais  											  ##
	// cDFil		 // De Filial   	   											  ##
	// cAFil		 // Ate Filial        											  ##
	// cQuebra		 // Quebra por ?	   											  ##
	// cSelFil		 // Seleciona Filial?  											  ##
	// #################################################################################	
	SomaAbat("","","","R")
	ConOut("6 - SFINA150 - Inicio")
	Do Case
		Case nBanco == 1
			ConOut("Gerando Arquivo Santander")
			cArqConfig 	:= 'SANT.2RE' // par03
			cCNABMod	:= 2		  // mv_par09		 // Cnab 1 / Cnab 2  
			bValidDir := ExistDir("C:\Skyline\Santander\Recebimento\Outbox")
			if!(bValidDir)
				ProcLogAtu("DIRETORIO PARA GERACAO DE BORDERO INVALIDO")
				ProcLogAtu("CRIANDO DIRETORIO")
				MakeDir("C:\Skyline")
				MakeDir("C:\Skyline\Santander\")
				MakeDir("C:\Skyline\Santander\Recebimento\")
				MakeDir("C:\Skyline\Santander\Recebimento\Outbox")
			EndIf
		Case nBanco == 2
			ConOut("Gerando Arquivo Itau")
			cArqConfig 	:= 'itauzen.REM' // par03
			cCNABMod	:= 1		  // mv_par09		 // Cnab 1 / Cnab 2
			bValidDir := ExistDir("C:\Skyline\Itau\Recebimento\Outbox")
			if!(bValidDir)
				ProcLogAtu("DIRETORIO PARA GERACAO DE BORDERO INVALIDO")
				ProcLogAtu("CRIANDO DIRETORIO")
				MakeDir("C:\Skyline")
				MakeDir("C:\Skyline\Itau\")
				MakeDir("C:\Skyline\Itau\Recebimento\")
				MakeDir("C:\Skyline\Itau\Recebimento\Outbox")
			EndIf
		Case nBanco == 3
			ConOut("Gerando Arquivo Caixa")
			cArqConfig 	:= 'caixa.rem' // par03
			cCNABMod	:= 1		  // mv_par09		 // Cnab 1 / Cnab 2
			bValidDir := ExistDir("C:\Skyline\Caixa\Recebimento\Outbox")
			if!(bValidDir)
				ProcLogAtu("DIRETORIO PARA GERACAO DE BORDERO INVALIDO")
				ProcLogAtu("CRIANDO DIRETORIO")
				MakeDir("C:\Skyline")
				MakeDir("C:\Skyline\Caixa\")
				MakeDir("C:\Skyline\Caixa\Recebimento\")
				MakeDir("C:\Skyline\Caixa\Recebimento\Outbox")
			EndIf
		Case nBanco == 4
			ConOut("Gerando Arquivo Banco do Brasil")
			cArqConfig 	:= 'BBRASIL.rem' // par03
			cCNABMod	:= 1		  // mv_par09		 // Cnab 1 / Cnab 2
			bValidDir := ExistDir("C:\Skyline\BancoDoBrasil\Recebimento\Outbox")
			if!(bValidDir)
				ProcLogAtu("DIRETORIO PARA GERACAO DE BORDERO INVALIDO")
				ProcLogAtu("CRIANDO DIRETORIO")
				MakeDir("C:\Skyline")
				MakeDir("C:\Skyline\BancoDoBrasil\")
				MakeDir("C:\Skyline\BancoDoBrasil\Recebimento\")
				MakeDir("C:\Skyline\BancoDoBrasil\Recebimento\Outbox")
			EndIf		
		Case nBanco == 5
			ConOut("Gerando Arquivo Itau - TotalVoice")
			cArqConfig 	:= 'ItauTV.rem' // par03
			cCNABMod	:= 1		  // mv_par09		 // Cnab 1 / Cnab 2
			bValidDir := ExistDir("C:\Skyline\TotalVoice\Itau\Recebimento\Outbox")
			if!(bValidDir)
				ProcLogAtu("DIRETORIO PARA GERACAO DE BORDERO INVALIDO")
				ProcLogAtu("CRIANDO DIRETORIO")
				MakeDir("C:\Skyline")
				MakeDir("C:\Skyline\TotalVoice\")
				MakeDir("C:\Skyline\TotalVoice\Itau")
				MakeDir("C:\Skyline\TotalVoice\Itau\Recebimento\")
				MakeDir("C:\Skyline\TotalVoice\Itau\Recebimento\Outbox")
			EndIf
	EndCase

	If(bValidDir)
		dbSelectArea("SE1")
		dbSetOrder(1)
	
	// #################################################################################
	// Atualiza o log de processamento  											  ##
	// #################################################################################
		ProcLogAtu("INICIO")
		
		Do Case
			Case nBanco == 1
				cArqSaida := "C:\Skyline\Santander\Recebimento\Outbox\ZENVIA_CNAB240_SANTANDER_COBREM_"+aData[1]+"_"+FWTimeStamp()+".2RE"
			Case nBanco == 2
				cArqSaida := "C:\Skyline\Itau\Recebimento\Outbox\ZENVIA_CNAB400_ITAU_COBREM_"+aData[1]+"_"+FWTimeStamp()+".rem"
			Case nBanco == 3
				cArqSaida := "C:\Skyline\Caixa\Recebimento\Outbox\ZENVIA_CNAB400_CAIXA_COBREM_"+aData[1]+"_"+FWTimeStamp()+".rem"
			Case nBanco == 4
				cArqSaida := "C:\Skyline\BancoDoBrasil\Recebimento\Outbox\ZENVIA_CNAB400_BB_COBREM_"+aData[1]+"_"+FWTimeStamp()+".rem"			
			Case nBanco == 5
				cArqSaida  := "C:\Skyline\TotalVoice\Itau\Recebimento\Outbox\TV_CNAB400_ITAU_COBREM_"+aData[1]+"_"+FWTimeStamp()+".rem"
		EndCase		
			
	    if VALTYPE(cArqSaida) <> "U" 
	    	Sfa150Gera(aData,cArqSaida,nBanco) 
		Else
			conout("cArqSaida invalido, numero de bordero: " + aData[1] )            
		EndIf
		
	// #################################################################################
	// Recupera a Integridade dos dados                             				  ##
	// #################################################################################
		dbSelectArea("SE1")
		dbSetOrder(1)		
		conout("SFINA150 - FIM")
	
	Else
		conout("NAO FOI POSSIVEL CRIAR DIRETORIO PARA GERACAO DE ARQUIVO")	
	EndIf
Return 	
		
/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: fA150Gera.PRW                                                             ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Wagner Xavier   			         									##
// Data......: 26/05/92                                                             ##
// Objetivo..: Comunicacao bancaria - Envio											##
// 																					##
// #################################################################################*/
	
Static Function Sfa150Gera(aCurBor,cArqSaida, nBanco)
	PRIVATE cBanco,cAgencia,xConteudo
	
	PRIVATE xBuffer,nLidos	:= 0
	
	PRIVATE nHdlBco    		:= 0
	PRIVATE nHdlSaida  		:= 0
	PRIVATE nSeq       		:= 0
	PRIVATE nSomaValor		:= 0
	PRIVATE nSomaVlLote		:= 0
	PRIVATE nQtdTotTit		:= 0
	PRIVATE nQtdTitLote		:= 0
	PRIVATE nSomaAcres		:= 0
	PRIVATE nSomaDecre		:= 0
	PRIVATE nBorderos		:= 0
	PRIVATE nTotCnab2		:= 0 // Contador de Lay-out nao deletar 
	PRIVATE nLinha			:= 0 // Contador de Linhas nao deletar 
	PRIVATE nQtdLinLote		:= 0 // Contador de linhas do detalhe do lote
	
	PRIVATE cAlias			:= "SE1"
	
	Processa({|lEnd| Sfa150Ger(aCurBor,cArqSaida,nBanco)})  // Chamada com regua
	
	nBorderos   := 0
	nSeq	    := 0
	nSomaValor  := 0
	nSomaVlLote := 0
	nQtdTotTit  := 0
	nQtdTitLote := 0
	
	FCLOSE(nHdlBco)
	FCLOSE(nHdlSaida)
		
Return .T.
	
/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: fA150Ger.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Wagner Xavier   			         									##
// Data......: 26/05/92                                                             ##
// Objetivo..: Comunicacao bancaria - Envio											##
// 																					##
// #################################################################################*/

Static Function SfA150Ger(aCurBor,cArqSaida,nBanco)
	Local cDbf
	Local cOrder
	Local cAlias 	 := "SE1"
	Local cAliasTrb
	Local cFilDe
	Local cFilAte
	Local cNumBorAnt := CRIAVAR("E1_NUMBOR",.F.)
	Local cCliAnt	 := CRIAVAR("E1_CLIENTE",.F.)
	Local cArqGerado := ""
	Local cFilBor 	 := ""
	
	Local bWhile2
	Local lHeader:=.F.,lFirst:=.F.,lFirst2 := .F.
	
	Local nValor
	Local nTam,nDec,nUltDisco:=0,nGrava:=0,aBordero:={}
	Local nOrdSE1	 := 5
	Local nSavRecno  := recno()
	Local nRegEmp 	 := SM0->(RecNo())
	
	Local lRecicl	 := GETMV("MV_RECICL")
	Local lFIN150_1  := ExistBlock("FIN150_1")
	Local lFIN150_2  := ExistBlock("FIN150_2")
	Local lFIN150_3  := ExistBlock("FIN150_3")
	Local lFINA150   := ExistBlock("FIN150")
	Local lFinCnab2  := ExistBlock("FINCNAB2")
	Local lFirstBord := .T.
	Local lBorBlock  := .F.
	Local lAchouBord := .F.
	Local lF150Exc 	 := ExistBlock("F150EXC")
	Local lIdCnab 	 := .T.
	Local lF150Sum 	 := ExistBlock("F150SUM")
	Local lAtuDsk 	 := .F.
	Local lCnabEmail := .F.
	Local lF150Ord   := ExistBlock("F150ORD")                                       
	Local lNovoLote  := .F.
	Local lF150SumA  := ExistBlock("F150SUMA")
	Local lF150SumD  := ExistBlock("F150SUMD")
	Local lF150NoGrv := ExistBlock("F150NOGRV")
	
	//--- Tratamento Gestao Corporativa
	Local lGestao	:= FWSizeFilial() > 2	// Indica se usa Gestao Corporativa
	Local lHeadMod2 := .F.
	Local cFilFwSE1 := FwFilial("SE1")
	Local cQuery 	:= ""
	
	//Gestao
	Local lQuery 	:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
	Local lSE1Acces := Iif( lGestao, FWModeAccess("SE1",1) == "C", FWModeAccess("SE1",3) == "C")
	Local bWhile 	:= {||.T.}
	Local cSelFil	:= ""
	Local cLastFil	:= ""
	Local nX		:= 1  
	Local aSelFil	:= {}
	
	Private cCurBor := aCurBor[1]
	
	ProcRegua(SE1->(RecCount()))
	
	// #################################################################################
	// Posiciona no Banco indicado                                  				  ##
	// #################################################################################
	Do Case
		Case nBanco == 1
			if(aCurBor[2]=='033')
				cBanco  := '033'
				cAgencia:= '0079 ' 
				cConta  := '29000507  ' 
				cSubCta := '001'
			Else
				cBanco  := ''
				cAgencia:= '' 
				cConta  := '' 
				cSubCta := ''
			EndIf
		Case nBanco == 2
			if(aCurBor[2]=='341')
				cBanco  := '341'
				cAgencia:= '0579 ' 
				cConta  := '22504     ' 
				cSubCta := '001'
			Else
				cBanco  := ''
				cAgencia:= '' 
				cConta  := '' 
				cSubCta := ''
			EndIf
		Case nBanco == 3
			if(aCurBor[2]=='104')
				cBanco  := '104'
				cAgencia:= '2515 ' 
				cConta  := '2034      ' 
				cSubCta := '001'
			Else
				cBanco  := ''
				cAgencia:= '' 
				cConta  := '' 
				cSubCta := ''
			EndIf
		Case nBanco == 4
			if(aCurBor[2]=='001')
				cBanco  := '001'
				cAgencia:= '4121 ' 
				cConta  := '5269      ' 
				cSubCta := '001'
			Else
				cBanco  := ''
				cAgencia:= '' 
				cConta  := '' 
				cSubCta := ''
			EndIf
		Case nBanco == 5
			if(aCurBor[2]=='341')
				cBanco  := '341'
				cAgencia:= '7444 ' 
				cConta  := '16856     ' 
				cSubCta := '001'
			Else
				cBanco  := ''
				cAgencia:= '' 
				cConta  := '' 
				cSubCta := ''
			EndIf
	EndCase
	
	dbSelectArea("SA6")
	dbsetorder(1)
	If ! (dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta))
		Help(" ",1,"FA150BCO")
	
	// #################################################################################
	// Atualiza o log de processamento com o erro  									  ##
	// #################################################################################
		ProcLogAtu("ERRO","FA150BCO",Ap5GetHelp("FA150BCO"))
	
		Return .F.
	ElseIf Max(SA6->A6_MOEDA,1) > 1
	
		Help( "  ", 1, "MOEDACNAB" )
	
	// #################################################################################
	// Atualiza o log de processamento com o erro  									  ##
	// #################################################################################
		ProcLogAtu("ERRO","FA150BCO",Ap5GetHelp("FA150BCO"))
	
		Return .F.
	
	Endif
	
	dbSelectArea("SEE")  
	SEE->( dbSeek(xFilial("SEE")+cBanco+cAgencia+cConta+cSubCta) )
	If !SEE->( found() )
		Help(" ",1,"PAR150")
	
	// #################################################################################
	// Atualiza o log de processamento com o erro  									  ##
	// #################################################################################
		ProcLogAtu("ERRO","PAR150",Ap5GetHelp("PAR150"))
	
		Return .F.
	Else
		If !Empty(SEE->EE_FAXFIM) .and. !Empty(SEE->EE_FAXATU) .and. Val(SEE->EE_FAXFIM)-Val(SEE->EE_FAXATU) < 100
			Help(" ",1,"FAIXA150")
	// #################################################################################
	// Atualiza o log de processamento com o erro  									  ##
	// #################################################################################
			ProcLogAtu("ERRO","FAIXA150",Ap5GetHelp("FAIXA150"))
		ELSE
			ProcLogAtu("ERRO","PAR150",Ap5GetHelp("PAR150"))
		Endif 
	Endif
	
	// #################################################################################
	// Posiciona no Bordero Informado pelo usuario                  				  ##
	// #################################################################################
	if cConsFil == 2
		cFilDe := cFilAnt
		cFilAte:= cFilAnt
	Else
		cFilDe := cDFil
		cFilAte:= cAFil
	Endif
	
	nTotCnab2 := 0
	nSeq := 0
	
	If lRecicl
		cDbf := "RECICL" + Substr(cNumEmp,1,2)
		If !File(cDbf+GetDBExtension())
			lRecicl := .F.
		Else
			dbUseArea(.T.,,cDbf,"cTemp",.F.,.F.)
			IndRegua("cTemp",cDbf,"FILIAL+NOSSONUM",,,OemToAnsi(STR0008))  //"Selecionando Registros..."
		EndIf
	EndIf		
	
	If lF150Ord
		nOrdSE1 := ExecBlock("F150ORD",.F.,.F.)                                        
	EndIf
	
	//Gestao
	If lQuery
		If cSelFil == "1"	
			//SE1 totalmente compartilhado nao habilita tela de selecao de filiais				
			If lSE1Acces
				aSelFil := { cFilAnt }	 				
			Else
				aSelFil := AdmGetFil(.F.,.T.,"SE1")
				nLenFil := Len( aSelFil )
				If nLenFil <= 0
					Return
				EndIf	
			Endif
		Else
			aSelFil := { cFilAnt }	 				
		Endif			
	
		bWhile :=	{||.T. }
		
		For nX := 1 to Len(aSelFil)
			cSelFil  += aSelFil[nX]+"|" 
			If nX == 1	
				cFilDe := aSelFil[nX]
			Endif
		    cLastFil := aSelFil[nX]
		Next		
	
		dbSelectArea("SM0")
		MsSeek(cEmpAnt+cFilDe,.T.)
		
	Else
		dbSelectArea("SM0")
		dbSeek(cEmpAnt+cFilDe,.T.)
		lAchouBord := .F.
		bWhile := {||FWGETCODFILIAL <= cFilAte}
	Endif	
	
	While SM0->(!Eof()) .and. SM0->M0_CODIGO == cEmpAnt .and. Eval(bWhile)
	
		cFilAnt := FWGETCODFILIAL
	
		//Gestao
		If lQuery	
			//Verifico se processei a ultima filial do range de filiais selecionadas pelo usuario
			If lGestao .and. Left(SM0->M0_CODFIL,FWSizeFilial()) > cLastFil
				Exit
			Endif
	
			//Verifico se a filial esta contida no range de filiais selecionadas pelo usuario
			If !(cFilAnt $ cSelFil)
				SM0->(dbSkip())
				Loop
			Endif
	
		Endif
	
		dbSelectArea("SE1")
		SE1->( dbSetOrder(nOrdSE1) )
	
		If (cQuebra == 1 .And. cCNABMod == 2) .Or.;
			cQuebra == 3 .Or. cCNABMod == 1 // Quebra por Bordero no CNAB modelo 2, ou se nao quebra ou se for CNAB modelo 1
	
	//################################################################
	// Inicia a leitura do arquivo de Titulos                       ##
	//################################################################
			If lGestao 
				SE1->( MSSeek( FWCompany("SE1") + FWUnitBusiness("SE1") + FWFilial("SE1") + cCurBor, .T. ) )
				bWhile2 := { || !SE1->( Eof()) .and. E1_NUMBOR >= cCurBor .AND. E1_NUMBOR <= cCurBor .and. FWCompany("SE1") + FWUnitBusiness("SE1") + FWFilial("SE1") == E1_FILIAL }
			Else
				SE1->( MSSeek(xFilial("SE1")+cCurBor,.T.))
				bWhile2 := { || !SE1->( Eof()) .and. E1_NUMBOR >= cCurBor .AND. E1_NUMBOR <= cCurBor .and. xFilial("SE1")==E1_FILIAL }
			EndIf
			
			cAliasTrb := "SE1"
		Elseif cQuebra == 2 .And. cCNABMod == 2 // Quebra por Cliente no CNAB modelo 2
		
	//###############################################################
	// Inicia a leitura do arquivo de Titulos                      ##
	//###############################################################
			cOrder := "E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO"
			#IFDEF TOP
				cAliasTrb := GetNextAlias()
				cQuery := "SELECT SE1.R_E_C_N_O_ RECNOSE1 "
				cQuery += "FROM "+	RetSqlName("SE1") + " SE1"
				cQuery += " WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
				cQuery += " AND E1_NUMBOR == '" + Alltrim(cCurBor) + "'"
				cQuery += " AND D_E_L_E_T_ <> '*' "
				cQuery += " ORDER BY "+SqlOrder(cOrder)
				cQuery := ChangeQuery(cQuery)
				dbSelectArea("SA1")
				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTrb, .F., .T.)
			#ELSE
				cAliasTrb := "SE1"
				cIndexSe1 := CriaTrab(nil,.f.)
				IndRegua("SE1",cIndexSe1,cOrder,,"E1_FILIAL = '"+xFilial("SE1")+"' .AND. !Empty(SE1->E1_NUMBOR) .And. E1_NUMBOR >= '" + cCurBor + "'","Selecionando dados no servidor")
				nIndexSE1 := RetIndex("SE1")
				dbSetIndex(cIndexSe1+OrdBagExt())
				dbSetOrder(nIndexSe1+1)
				MsSeek(xFilial("SE1"))
			#ENDIF	
			bWhile2 := { || !(cAliasTrb)->( Eof()) }
		Endif	
		// Processa SE1 filtrado por bordero em ordem de cliente ou em ordem de bordero
		While Eval(bWhile2)
		
			#IFDEF TOP 
				If cQuebra == 2 .And. cCNABMod == 2 // quebra por cliente, CNAB modelo 2
					SE1->(MsGoto((cAliasTrb)->RECNOSE1))
				Endif	
			#ENDIF
			
			lAchouBord := .T.
			IncProc()
	
			IF Empty(SE1->E1_NUMBOR) .or. (SE1->E1_NUMBOR == cNumBorAnt .and. lBorBlock)
				(cAliasTrb)->( dbSkip() )
				Loop
			EndIF
			
			IF SE1->E1_PORTADO<>cBanco .And. cAgencia<>SE1->E1_AGEDEP .And. SE1->E1_CONTA<>cConta
				(cAliasTrb)->( dbSkip() )
				Loop
			EndIF
	
	//###############################################################
	// Verificacao do usuario se o bordero deve ser considerado    ##
	//###############################################################
			If lF150Exc
				If !(ExecBlock("F150EXC",.F.,.F.))
					(cAliasTrb)->( dbSkip() )
					Loop
				Endif
			Endif
	
	//###############################################################
	// Verifica se o portador do bordero # o mesmo dos parametros  ##
	// Se mudou o bordero ou se CNAB modelo 2, com quebra por      ##
	// cliente e mudou o cliente	 							   ##
	//###############################################################			
			If SE1->E1_NUMBOR != cNumBorAnt .Or. (cQuebra == 2 .And. cCNABMod == 2 .And. SE1->E1_CLIENTE != cCliAnt) .or. lFirstBord
				// Se CNAB modelo 2 e mudou o bordero ou cliente
				If (cCNABMod == 2 .And. (cQuebra == 1 .And. SE1->E1_NUMBOR != cNumBorAnt) .Or. (cQuebra == 2 .And. SE1->E1_CLIENTE != cCliAnt)) .And. !lFirstBord
					lNovoLote := .T. // Para criar Trailler de Lote e Header do novo lote
				Endif	
				lFirstBord := .F.
				dbSelectArea("SEA")
				If SFa150PesqBord(SE1->E1_NUMBOR,@cFilBor)
					While SEA->EA_NUMBOR == SE1->E1_NUMBOR .and. SEA->EA_FILIAL == cFilBor .and. !Eof()
						If SEA->EA_CART == "R"
							cNumBorAnt := SE1->E1_NUMBOR
							cCliAnt	  := SE1->E1_CLIENTE
							lBorBlock := .F.
							If cBanco+cAgencia+cConta != SEA->(EA_PORTADO+EA_AGEDEP+EA_NUMCON)
	
	//#######################################
	// Bordero pertence a outro Bco/Age/Cta##
	//#######################################
								Help(" ",1,"NOBCOBORD",,cNumBorAnt,4,1) 
	
	//###############################################
	//# Atualiza o log de processamento com o erro ##
	//###############################################
								ProcLogAtu("ERRO","NOBCOBORD",Ap5GetHelp("NOBCOBORD")+cNumBorAnt)
							
								lBorBlock := .T.
							Endif
							Exit
						Else
	//############################################
	// Bordero pertence a outra Carteira (Pagar)##
	//############################################
							lBorBlock := .T.
							SEA->(dbSkip())
							Loop
						Endif
					Enddo
				Else
				
	//########################################
	// Bordero nao foi achado no SEA        ##
	//########################################
					Help(" ",1,"BORNOXADO",,SE1->E1_NUMBOR,4,1)
	
	//###############################################
	// Atualiza o log de processamento com o erro  ##
	//###############################################
					ProcLogAtu("ERRO","BORNOXADO",Ap5GetHelp("BORNOXADO")+SE1->E1_NUMBOR)
	
					lBorBlock := .T.
				Endif
			Endif
			dbSelectArea(cAliasTrb)
			If lBorBlock
				(cAliasTrb)->( dbSkip() )
				Loop
			Endif
	
			IF SE1->E1_TIPO $ MVRECANT+"/"+MVPROVIS
				(cAliasTrb)->( dbSkip() )
				Loop
			EndIF
			
	//############################################################
	// Ponto de entrada para desprezar a grava##o do t#tulo que ##
	// tenha algum impedimento no arquivo de envio.	            ##
	//############################################################
			If lF150NoGrv
				If !(Execblock("F150NOGRV",.F.,.F.))
					(cAliasTrb)->(dbSkip())
					Loop			
				EndIf
			EndIf
			
	//################################################################
	// Posiciona no Contrato bancario                               ##
	//################################################################
			dbSelectArea("SE9")
			dbSetOrder(1)
			MsSeek(xFilial("SE9")+SE1->(E1_CONTRAT+E1_PORTADO+E1_AGEDEP))
			
	//################################################################
	// Posiciona no cliente                                         ##
	//################################################################
			dbSelectArea("SA1")
			MsSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)
			// Se o Header do arquivo nao foi criado, cria.
			If !lHeadMod2  //Modelo 2
				lHeadMod2:=SAbrePar(@cArqGerado,cArqSaida)	//Abertura Arquivo ASC II
				// Se houve erro na criacao do arquivo, abandona o processo
				If ! lHeadMod2
					Exit
				Endif
			Endif	
			lCnabEmail := A1_BLEMAIL == "1"
			If lFin150_1
				Execblock("FIN150_1",.F.,.F.)
			Endif
			
			dbSelectArea(cAliasTrb)
			
			// Mudou de Bordero e nao eh o primeiro bordero. Cria Trailler de Lote e Novo Header de lote.
			If lNovoLote .And. cCNABMod == 2 .And. (cQuebra == 1 .Or. cQuebra == 2)
				// CNAB Modelo 2, gera Trailler do Lote anterior e Header do novo lote
				RodaLote2(nHdlSaida,cArqConfig)
				HeadLote2(nHdlSaida,cArqConfig)
				cNumBorAnt	:= SE1->E1_NUMBOR
				lNovoLote 	:= .F.
				nQtdTitLote := 0
				nSomaVlLote := 0
			Endif
	
			If lRecicl
				dbSelectArea("cTemp")
				MsSeek(xFilial("SE1")+SE1->E1_NUMBCO)
				RecLock("cTemp",.t.)
				dbDelete()
				MsUnLock()   
			EndIf
		
			nSeq++
			nQtdTitLote ++
			nQtdTotTit ++
			
			If lF150Sum
				nValor := ExecBlock("F150SUM",.F.,.F.)
				nSomaValor	+= nValor
				nSomaVlLote += nValor
			Else
				nSomaValor	+= SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE
				nSomaVlLote += SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE
	   		Endif
		   	If lF150SumA
				nSomaAcres += ExecBlock("F150SUMA",.F.,.F.)
			Else
			  	nSomaAcres += SE1->E1_SDACRES
			Endif
			
			If lF150SumD
				nSomaDecre += ExecBlock("F150SUMD",.F.,.F.)
			Else
			  	nSomaDecre += SE1->E1_SDDECRE
			Endif
			If ( cCNABMod == 1 )
			
	//################################################################
	// Le Arquivo de Parametrizacao                                 ##
	//################################################################
				nLidos:=0
				FSEEK(nHdlBco,0,0)
				nTamArq:=FSEEK(nHdlBco,0,2)
				FSEEK(nHdlBco,0,0)
				lIdCnab := .T.
		
				While nLidos <= nTamArq
	
	//################################################################
	// Verifica o tipo qual registro foi lido                       ##
	//################################################################
					xBuffer:=Space(85)
					FREAD(nHdlBco,@xBuffer,85)
		
					Do Case
						Case SubStr(xBuffer,1,1) == CHR(1)
							IF lHeader
								nLidos+=85
								Loop
							EndIF
						Case SubStr(xBuffer,1,1) == CHR(2)
							lFirst2 := .F. //Controle do detalhe tipo 5	
							IF !lFirst
								lFirst := .T.
								FWRITE(nHdlSaida,CHR(13)+CHR(10))
								If lFina150
									Execblock("FIN150",.F.,.F.)
								Endif
							EndIF
						Case SubStr(xBuffer,1,1) == CHR(4) .and.  lCnabEmail
							IF !lFirst2
								nSeq++
								lFirst2 := .T.
								FWRITE(nHdlSaida,CHR(13)+CHR(10))
							Endif
						Case SubStr(xBuffer,1,1) == CHR(3)
							nLidos+=85
							Loop
						Otherwise
							nLidos+=85
							Loop
					EndCase
	
					nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
					nDec := Val(SubStr(xBuffer,23,1))
					cConteudo:= SubStr(xBuffer,24,60)
					nGrava := SfA150Grava(nTam,nDec,cConteudo,@aBordero,,lFinCnab2,@lIdCnab,cFilBor)
					If nGrava != 1
						nSeq--
						Exit
					Endif
					dbSelectArea("SE1")
					nLidos+=85
				EndDO
				If nGrava == 3
					Exit
				Endif
			Else
				nGrava := SfA150Grava(,,,@aBordero,,lFinCnab2,@lIdCnab)
			EndIf
			
		   If nGrava == 1
				lAtuDsk := .T.
				If ( cCNABMod == 1 )
					lIdCnab := .T.	// Para obter novo identificador do registro CNAB na rotina // FA150GRAVA										
					fWrite(nHdlSaida,CHR(13)+CHR(10))
					IF !lHeader
						lHeader := .T.
					EndIF
				Endif
				dbSelectArea("SEA")
				If (MsSeek(cFilBor+SE1->E1_NUMBOR+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO))
					Reclock("SEA")
					SEA -> EA_TRANSF := "S"
					MsUnlock()
				Endif
				If lRecicl       
					dbSelectArea("SE1")
					RecLock("SE1")
					Replace E1_OCORREN With "01"
					MsUnLock()
				EndIf	
	   		Endif
	
			If lFin150_2
				nSeq++
				If !(Execblock("FIN150_2",.f.,.f.))		// Nao incrementou
					nSeq--
				Endif
			Endif
			dbSelectArea("SE1")
			(cAliasTrb)->( dbSkip())
		Enddo
		#IFDEF TOP
			If cQuebra == 2 .And. cCNABMod == 2 // Quebra por cliente CNAB modelo 2
				(cAliasTrb)->(DbCloseArea())
			Endif	
		#ENDIF                  
		If lGestao
			If lAchouBord .And. Empty( cFilFwSE1 )
				Exit
			EndIf
		Else		
			If Empty( cFilFwSE1 )
				Exit
			Endif
		EndIf	
		dbSelectArea("SM0")
		dbSkip()
	EndDO
	
	SM0->(dbgoto(nRegEmp))
	cFilAnt := FWGETCODFILIAL
	
	If !lAchouBord
		Help(" ",1,"BORD150")
	
	//###############################################
	// Atualiza o log de processamento com o erro  ##
	//###############################################
		ProcLogAtu("ERRO","BORD150",Ap5GetHelp("BORD150"))
	
		Return .F.
	EndIF
	// Se conseguiu criar o Header do arquivo, entao cria o Trailler
	If lHeadMod2
		If ( cCNABMod == 1 )
	//################################################################
	// Monta Registro Trailler                              		##
	//################################################################
			nSeq++
			nLidos:=0
			FSEEK(nHdlBco,0,0)
			nTamArq:=FSEEK(nHdlBco,0,2)
			FSEEK(nHdlBco,0,0)
			While nLidos <= nTamArq
		
	//################################################################
	// Tipo qual registro foi lido                                  ##
	//################################################################
				xBuffer:=Space(85)
				FREAD(nHdlBco,@xBuffer,85)
		
				IF SubStr(xBuffer,1,1) == CHR(3)
					nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
					nDec := Val(SubStr(xBuffer,23,1))
					cConteudo:= SubStr(xBuffer,24,60)
					nGrava:=SfA150Grava( nTam,nDec,cConteudo,@aBordero,.T.,lFinCnab2,.F.,cFilBor)
				Endif
				nLidos+=85
			End
		Else
			RodaCnab2(nHdlSaida,cArqConfig)
		EndIf
		
	//################################################################
	// Atualiza Numero do ultimo Disco                              ##
	//################################################################
		dbSelectArea("SEE")
		IF !Eof() .and. nGrava != 3 .and. lAtuDsk
			Reclock("SEE")
			nUltDisco:=VAL(EE_ULTDSK)+1
		   Replace EE_ULTDSK With StrZero(nUltDisco,TamSx3("EE_ULTDSK")[1])
		   MsUnlock()
		EndIF
		
		If ( cCNABMod == 1 )
	//#################################################################
	// Se nao existir o campo que determina se deve ou nao saltar    ##
	// a linha na gravacao do trailler do arquivo, ou se existir e   ##
	// estiver como "1-Sim", Grava o final de linha (Chr(13)+Chr(10))##
	//#################################################################
			If SEE->EE_FIMLIN == "1"
				FWRITE(nHdlSaida,CHR(13)+CHR(10))
			Endif	
		EndIf
		dbSelectArea( cAlias )
		dbGoTo( nSavRecno )
		
	//################################################################
	// Fecha o arquivos utilizados                                  ##
	//################################################################
		FCLOSE(nHdlBco)
		FCLOSE(nHdlSaida)
		
		If nGrava == 3 // Abandonou a rotina, quando o bordero ja foi enviado.
			// Apaga o arquivo de saida, para nao caracterizar um erro no programa
			// a geracao incompleta do arquivo quando o usuario cancelar.
			FErase(cArqGerado)
			ProcLogAtu("ERRO","",STR0019) //"Processo Cancelado por usu#rio. Arquivo n#o gerado"
		Else
			ProcLogAtu("ALERTA","",STR0020+cArqGerado) //"Processo Finalizado. Arquivo gerado: "
		Endif
		
		If lRecicl 
			dbSelectArea("cTemp")
			Pack
			DbCloseArea()
		EndIF	
		
		If lFin150_3
			Execblock("FIN150_3",.F.,.F.)
		Endif	
	Endif
	
	//Ponto de entrada para verificacao do conteudo da variavel nQtdTotTit
	If ExistBlock ("F150QTDT")
		ExecBlock("F150QTDT",.F.,.F.,{nQtdTotTit,nGrava})
	EndIf     
	
	
	dbSelectArea( cAlias )
	dbGoTo( nSavRecno )
	
	//################################################################
	// Recupera a Integridade dos dados                             ##
	//################################################################
	RetIndex("SE1")
	dbSetOrder(1)
	dbClearFilter()
	
Return(.T.)
	
/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: AbrePar	                                                                ##
// Tipo......: (X) Function  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Wagner Xavier   			         									##
// Data......: 26/05/92                                                             ##
// Objetivo..: Abre arquivo de Parametros  											##
// 																					##
// #################################################################################*/

Static Function SAbrePar(cArqGerado, cArqSaida)
	
	LOCAL cArqEnt := cArqConfig, cArqSaida
	Local lF150Arq :=  ExistBlock("F150ARQ")
	Local nErrCh	
	
	IF AT(".",cArqSaida)>0
			cArqSaida:=SubStr(TRIM(cArqSaida),1,AT(".",cArqSaida)-1)+"."+TRIM(SEE->EE_EXTEN)
	else
			cArqSaida:=TRIM(cArqSaida)+"."+TRIM(SEE->EE_EXTEN)   
	EndIf
	
	conout("Arquivo sera gerado como: ' " + cArqSaida + "'  ")
	
	If lF150Arq
		cArqSaida := ExecBlock("F150ARQ",.F.,.F.,cArqSaida)
	EndIf
	
	cArqGerado := cArqSaida
	
	IF !FILE(cArqEnt)
		conout("Sem arquivo de configuracao: " + cArqEnt )
	
		Return .F.
	Else
		If ( cCNABMod == 1 )
			nHdlBco:=FOPEN(cArqEnt,0+64)
		Endif
	EndIF
	
	//############################################################
	// Cria Arquivo Saida                                       ##
	//############################################################
	If ( cCNABMod == 1 )
		nHdlSaida:=MSFCREATE(cArqSaida,0) 
		nErrCh := FERROR()
		
		if nErrCh > 0
			conout(" MSCREATE RETURN " + AllTrim(Str(nErrCh)) )   
		EndIf
	Else
		nHdlSaida:=HeadCnab2(cArqSaida,cArqConfig)
	Endif
	
Return .T.

/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: fA150Grava                                                                ##
// Tipo......: (X) Function  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Wagner Xavier   			         									##
// Data......: 26/05/92                                                             ##
// Objetivo..: Rotina de Geracao do Arquivo de Remessa de Comunicacao Bancaria		##
// 			   fa150Grava(ExpN1,ExpN2,ExpC1)										##
// #################################################################################*/
	
Static Function SfA150Grava( nTam,nDec,cConteudo,aBordero,lTrailler,lFinCnab2,lIdCnab,cFilBor)
	Local nRetorno   := 1
	Local nX         := 1
	Local cIdCnab
	Local aGetArea   := GetArea()
	Local aOrdSe1    := {}
	Local lPanelFin  := IsPanelFin()
	Local lNewIndice := FaVerInd() 
	
	DEFAULT lIdCnab := .F.
	DEFAULT cFilBor := xFilial("SEA")
	
	//############################################################
	// Para imprimir o trailler caso se deseje abandonar		##
	// a geracao do arquivo de envio pela metade				##
	//############################################################
	lTrailler := IIF( lTrailler==NIL, .F., lTrailler )
	
	lFinCnab2 := Iif( lFinCnab2 == Nil, .F., lFinCnab2 )
	
	//############################################################
	// O retorno podera' ser:                                   ##
	// 1 - Grava Ok                                             ##
	// 2 - Ignora bordero                                       ##
	// 3 - Abandona rotina                                      ##
	//############################################################
	// Verifica se titulo ja' foi enviado                       ##
	//############################################################
	dbSelectArea("SEA")
	If	(!SE1->( Eof()) .and. SE1->E1_NUMBOR >= cCurBor .AND. SE1->E1_NUMBOR <= cCurBor .and. xFilial("SE1")==SE1->E1_FILIAL) .And.;
		(MsSeek(cFilBor+SE1->E1_NUMBOR+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO))
		If SEA->EA_TRANSF == "S"
			nX := ASCAN(aBordero,SubStr(SE1->E1_NUMBOR,1,6))
			If nX == 0
				nOpc := 0
				aSize := MSADVSIZE()			
			   	nEspLarg := 0 
			   	nEspLin  := 0  			
				nOpc := 1
				nTecla := 1
				
				If nOpc == 1
					If nTecla == 1
						nRetorno := 1
						nBorderos++
					Else
						nRetorno := 2
					EndIf
				Else
					nRetorno := 3
				EndIf				
			Else
				nRetorno := Int(Val(SubStr(aBordero[nX],7,1)))
			EndIf
		EndIf
	EndIf
	
	If nRetorno == 1 .or. ( lTrailler .and. nBorderos > 0 )
		If ( cCNABMod == 1 )
			If !lTrailler .and. lIdCnab .And. Empty(SE1->E1_IDCNAB)
			
	//############################################################
	// So gera outro identificador, caso o titulo				##
	// ainda nao o tenha, pois pode ser um re-envio do arquivo  ##
	// Gera identificador do registro CNAB no titulo enviado	##
	//############################################################
				cIdCnab := GetSxENum("SE1", "E1_IDCNAB","E1_IDCNAB"+cEmpAnt,Iif(lNewIndice,19,16))
				dbSelectArea("SE1")
				aOrdSE1 := SE1->(GetArea())
				dbSetOrder(16)
				While SE1->(MsSeek(xFilial("SE1")+cIdCnab))
					If ( __lSx8 )
						ConfirmSX8()
					EndIf
					cIdCnab := GetSxENum("SE1", "E1_IDCNAB","E1_IDCNAB"+cEmpAnt,Iif(lNewIndice,19,16))
				EndDo
				
	//############################################################
	// Ponto de entrada para tratamento da variavel cIdCnab     ##
	//############################################################
				If ExistBlock ("F150ICNB")
					cIdCnab := ExecBlock("F150ICNB",.F.,.F.,{cIdCnab})
				EndIf 					
				
				SE1->(RestArea(aOrdSE1))
				Reclock("SE1")
				SE1->E1_IDCNAB := cIdCnab
				MsUnlock()
				ConfirmSx8()
				lIdCnab := .F. // Gera o identificacao do registro CNAB apenas uma vez no titulo enviado
									 
			Endif
			
	//############################################################
	// Analisa conteudo                                         ##
	//############################################################
			IF Empty(cConteudo)
				cCampo:=Space(nTam)
			Else
				lConteudo := Sfa150Orig( cConteudo )
				IF !lConteudo
					RestArea(aGetArea)
					Return nRetorno
				Else
					IF ValType(xConteudo)="D"
						cCampo := GravaData(xConteudo,.F.)
					Elseif ValType(xConteudo)="N"
						cCampo:=Substr(Strzero(xConteudo,nTam,nDec),1,nTam)
					Else
						cCampo:=Substr(xConteudo,1,nTam)
					EndIf
				EndIf
			EndIf
			If Len(cCampo) < nTam  //Preenche campo a ser gravado, caso menor
				cCampo:=cCampo+Space(nTam-Len(cCampo))
			EndIf
			Fwrite( nHdlSaida,cCampo,nTam )
		Else
			nTotCnab2++
			DetCnab2(nHdlSaida,cArqConfig,lIdCnab,"SE1")
			lIdCnab := .T.	// Para obter novo identificador do registro CNAB na rotina // DetCnab2								
			If lFinCnab2
				nSeq := Execblock("FINCNAB2",.F.,.F.,{nHdlSaida,nSeq,nTotCnab2})
			EndIf
		EndIf
	EndIf
	If nX == 0
		Aadd(aBordero,Substr(SE1->E1_NUMBOR,1,6)+Str(nRetorno,1))
	EndIf
	RestArea(aGetArea)
	
	If lPanelFin  //Chamado pelo Painel Financeiro					
		cAlias := FinWindow:cAliasFile
		dbSelectarea(cAlias)
		FinVisual(cAlias,FinWindow,(cAlias)->(Recno()),.T.)			
	Endif
	
Return nRetorno
	
/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: NossoNum                                                                  ##
// Tipo......: (X) Function  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Paulo Boschetti 			         									##
// Data......: 05/11/93                                                             ##
// Objetivo..: Retorna digito de controle											##
// 			   																		##
// #################################################################################*/

Static Function XNossoNum( )
	
	Local cNumero := ""
	Local nTam := TamSx3("EE_FAXATU")[1]
	
	//############################################################
	// Enquanto nao conseguir criar o semaforo, indica que		## 
	// outro usuario esta tentando gerar o nosso numero.		##
	//############################################################
	cNumero := StrZero(Val(SEE->EE_FAXATU),nTam)
	
	While !MayIUseCode( SEE->(EE_FILIAL+EE_CODIGO+EE_AGENCIA+EE_CONTA+EE_SUBCTA))   //verifica se esta na memoria, sendo usado
		cNumero := Soma1(cNumero)													// busca o proximo numero disponivel 
	EndDo
	
	If Empty(SE1->E1_NUMBCO)
		
		RecLock("SE1",.F.)
		Replace SE1->E1_NUMBCO With cNumero
		SE1->( MsUnlock( ) )
		
		RecLock("SEE",.F.)
		Replace SEE->EE_FAXATU With Soma1(cNumero, nTam)
		SEE->( MsUnlock() )
		
	EndIf	
	
	Leave1Code(SEE->(EE_FILIAL+EE_CODIGO+EE_AGENCIA+EE_CONTA+EE_SUBCTA))
	DbSelectArea("SE1")
			       
Return(SE1->E1_NUMBCO)

/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: Fa150Chav                                                                 ##
// Tipo......: (X) Function  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Paulo Boschetti 			         									##
// Data......: 10/11/93                                                             ##
// Objetivo..: Retorna digito de controle											##
// 			   																		##
// #################################################################################*/

User Function SFa150Chav()
	LOCAL lRetorna := .T.
	
	If !Empty(m->ee_codigo) .And. !Empty(m->ee_agencia) .And. !Empty(m->ee_conta) .And. !Empty(m->ee_subcta)
		dbSelectArea("SEE")
		SEE->( MsSeek(xFilial("SEE")+m->ee_codigo+m->ee_agencia+m->ee_conta+m->ee_subcta) )
		If SEE->( Found() )
			Help(" ",1,"FA150NUM")
	
	//###############################################
	// Atualiza o log de processamento com o erro  ##
	//###############################################
			ProcLogAtu("ERRO","FA150NUM",Ap5GetHelp("FA150NUM"))
		
			lRetorna := .F.
		EndIf
		If FunName() == "FINA130" .and. !existcpo("SA6",m->ee_codigo+m->ee_agencia+m->ee_conta)
			lRetorna := .F.
		EndIf
	EndIf
	Return lRetorna
	
/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: fa150Orig                                                                 ##
// Tipo......: (X) Function  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Wagner Xavier 			         									##
// Data......: 10/11/92                                                             ##
// Objetivo..: Verifica se expressao e' valida para Remessa CNAB.					##
// 			   																		##
// #################################################################################*/
	
Static Function Sfa150Orig( cForm )
	Local bBlock:=ErrorBlock()
	Private lRet := .T.
	
	BEGIN SEQUENCE
		xConteudo := &cForm
	END SEQUENCE
	ErrorBlock(bBlock)
Return lRet	

/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: SomaValor                                                                 ##
// Tipo......: (X) Function  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Vinicius Barreira 		         									##
// Data......: 09/01/95                                                             ##
// Objetivo..: Retorna o valor total dos titulos remetidos							##
// 			   																		##
// #################################################################################*/

User Function SSomaValor()
	Return nSomaValor * 100
	
/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: SomaVlLote                                                                ##
// Tipo......: (X) Function  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Claudio Donizete 		         									##
// Data......: 28/12/05                                                             ##
// Objetivo..: Retorna o valor dos titulos remetidos do lote						##
// 			   																		##
// #################################################################################*/

User Function SSomaVlLote()
	Return nSomaVlLote * 100
	
/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: QtdTotTit                                                                 ##
// Tipo......: (X) Function  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Claudio Donizete 		         									##
// Data......: 28/12/05                                                             ##
// Objetivo..: Retorna a qtde. total dos titulos remetidos							##
// 			   																		##
// #################################################################################*/

User Function SQtdTotTit()
	Return nQtdTotTit
	
/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: QtdTitLote                                                                ##
// Tipo......: (X) Function  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Claudio Donizete 		         									##
// Data......: 28/12/05                                                             ##
// Objetivo..: Retorna a qtde. dos titulos remetidos do lote						##
// 			   																		##
// #################################################################################*/	

User Function SQtdTitLote()
	Return nQtdTitLote

/* ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: Fa150Pesq                                                                ##
// Tipo......: (X) Function  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Claudio D. de Souza 		         									##
// Data......: 20/09/04                                                             ##
// Objetivo..: Pesquisa Bordero em todas as filiais e atualiza o parametro 			##
// 			   cFilBor com a filial em que foi encontrada o bordero					##
// #################################################################################*/
	
	/*/
	#############################################################################
	#############################################################################
	############################################################################
	###Fun##o    #Fa150PesqB# Autor # Claudio D. de Souza   # Data # 20/09/04 ###
	###########################################################################
	###Descri##o # Pesquisa Bordero em todas as filiais e atualiza o parametro|##
	###          # cFilBor com a filial em que foi encontrada o bordero       |##
	###########################################################################
	###Sintaxe   # Fa420PesqBord(cNumBor,cFilBor)							  ###
	############################################################################
	### Uso      # FINA420                                                    ###
	############################################################################
	#############################################################################
	#############################################################################
	/*/
	Static Function SFa150PesqBord(cNumBor,cFilBor,cCart)
	Local cFilOld 	:= cFilAnt
	Local lRet 		:= .F.
	Local nInc		:= 0
	Local cAlias	:= Alias()
	Local aSM0		:= AdmAbreSM0()
	Local aFiliais  := {}        
	Local nPos      := 0
	
	//--- Tratamento Gestao Corporativa
	Local cFilFwSEA := FwFilial("SEA")
	Local nRecBordero := 0
	
	Default cCart	:= ""
	
	// Se deve pesquisar com a carteira do bordero "P" ou "R"
	If !Empty( cCart )
		SEA->( dbSetOrder( 2 ) )
	Else	
		SEA->( dbSetOrder( 1 ) )
	EndIf
	
	If !Empty( cFilFwSEA ) // Se o SEA for exclusivo, pesquisa o bordero em todas as filiais  
		For nInc := 1 To Len( aSM0 )
			If aSM0[nInc][1] == cEmpAnt
				cFilAnt := aSM0[nInc][2]
				If SEA->( MsSeek( xFilial( "SEA" ) + cNumBor + cCart ) )
					aadd(aFiliais,SEA->EA_FILIAL)
					lRet	:= .T.
					nRecBordero := SEA->(Recno())
				EndIf
			EndIf
		Next
		SEA->(dbGoto(nRecBordero))
	Else
		lRet := SEA->( MsSeek( xFilial( "SEA" ) + cNumBor + cCart ) )
		cFilBor := SEA->EA_FILIAL
	Endif	
	nPos := aScan(aFiliais,cFilOld)
	If nPos > 0
		cFilBor := aFiliais[nPos]
	Endif
	
	// Restaura ambiente
	cFilAnt := cFilOld
	
	dbSelectArea( cAlias )
	
	Return lRet
	
	

	/*/
	#############################################################################
	#############################################################################
	############################################################################
	###Fun##o    #AdmAbreSM0# Autor # Orizio                # Data # 22/01/10 ###
	############################################################################
	###Descri##o #Retorna um array com as informacoes das filias das empresas ###
	############################################################################
	### Uso      # Generico                                                   ###
	############################################################################
	#############################################################################
	#############################################################################
	/*/
	User Function SAdmAbreSM0()
		Local aArea			:= SM0->( GetArea() )
		Local aRetSM0		:= FWLoadSM0()
	
		RestArea( aArea )
	Return aRetSM0
	
	
	/*/
	############################################################################
	###########################################################################
	###Fun##o	 #F150LinLot# Autor # Gustavo Henrique     # Data # 08/08/11 ###
	###########################################################################
	###Descri##o # Retorna o total de linhas do detalhe do lote		         ###
	###          # Usado na configuracao do CNAB2 Receber   				 ###
	###########################################################################
	### Uso		 # Configurador do CNAB2 Receber	 						 ###
	###########################################################################
	############################################################################
	############################################################################
	/*/
	User Function SF150LinLot()
	Return nQtdLinLote+1		// esta variavel armazena o numero de linhas, considerando os segmentos do detalhe do lote                              
	
	User Function NOW()
	Local nHH, nMM , nSS, nMS := seconds()
	
	nHH := int(nMS/3600)
	nMS -= (nHH*3600)
	nMM := int(nMS/60)
	nMS -= (nMM*60)
	nSS := int(nMS)
	nMS := (nMs - nSS)*1000
	
	Return strzero(nMS,3) 
