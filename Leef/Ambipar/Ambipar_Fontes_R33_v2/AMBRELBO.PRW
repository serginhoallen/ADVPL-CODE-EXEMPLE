#Include "PROTHEUS.CH"

Static lFWCodFil := .T.

/*
* Funcao			: AMBRELBO 
* Autor				: DANIEL TORNISIELO - B2FINANCE
* Data				: 13/03/2017
* Descrição			: Bordero de Pagamento.
* Observacoes		: 
*/  
User Function AMBRELBO()
	Local oReport
	Local aAreaR4	:= GetArea()
	
	Private aDados	:= {}
	Private aArray	:= {}
   
	If Pergunte("FIN710", .T.)
		FinR710R3() 
   EndIf
   
   If Len(aArray) > 0
   	fGeraPDF()
   Else
   	Alert("Nenhum registro encontrado com os parâmetros informados.")
   EndIf
   
	RestArea(aAreaR4)

Return

***************************************************************
//+-------------------------------------------
//|Função: FinR710R3 
//+-------------------------------------------
Static Function FinR710R3( )
	Local CbCont,CbTxt
	Local cModelo
	Local nTotValor		:= 0
	Local lCheque		:= .f.
	Local lBaixa		:= .f.
	Local nTipo
	Local cNumConta		:= CriaVar("EA_NUMCON")
	Local lNew			:= .F.
	Local cNumBor
	Local lAbatimento 	:= .F.
	Local nAbat 		:= 0
	Local lFirst 		:= .T.
	Local cChave
	Local aArea			:= {}
	Local sFilial
	Local cFilOrig
	Local cFilDe
	Local cFilAte
	Local aSM0		:= AdmAbreSM0()
	Local nInc
	Local aFilProc	:= {}
	Local cFilAux
	
	Local xVar01 := "" 		//Prefixo           
	Local xVar02 := "" 		//Número
	Local xVar03 := "" 		//Parcela
	Local xVar04 := "" 		//Beneficiario
	Local xVar05 := "" 		//Nome Banco
	Local xVar06 := "" 		//Histórico
	Local xVar07 := "" 		//Banco
	Local xVar08 := "" 		//Agencia
	Local xVar09 := "" 		//Digito Validador Agência
	Local xVar10 := "" 		//Número da Conta
	Local xVar11 := "" 		//Digito Validador Conta
	Local xVar12 := "" 		//CNPJ/CPF
	Local xVar13 := StoD("")//Data Venciemento
	Local xVar14 := 0 		//Valor a Pagar
	Local xVar15 := "" 		//ID CNAB           
	Local xVar16 := "" 		//Pedido
	Local xVar17 := "" 		//Msg
	Local xVar20 := ""		//Chamado
	
	Local cAliasE2	:= GetNextAlias()
	Local nI := 0
	
	Private nJuros 		:= 0
	Private dBaixa 		:= CriaVar("E2_BAIXA")
	                
	cbtxt 	:= SPACE(10)
	cbcont	:= 0
	
	lNew := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atribui valores as variaveis ref a filiais                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par08 == 2
		cFilDe  := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
		cFilAte := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
	 Else
		cFilDe := mv_par09	// Todas as filiais
		cFilAte:= mv_par10
	Endif
	
	cFilAux := cFilAnt
	
	For nInc := 1 To Len( aSM0 )

		cFilAnt := aSM0[nInc][2]
  		c_Empant:= aSM0[nInc][1]

	  	If aSM0[nInc][1] == cEmpAnt .AND. (aSM0[nInc][2] >= cFilDe .and. aSM0[nInc][2] <= cFilAte) .and.  AScan( aFilProc, c_Empant+xFilial("SEA") ) == 0
	
			dbSelectArea("SEA")
		 	dbSetOrder( 1 )
		 	dbSeek(cFilial+mv_par01,.T.)
			While !Eof() .And. cFilial == EA_FILIAL .And. EA_NUMBOR <= mv_par02
				xVar01 := "" 		//Prefixo           
				xVar02 := "" 		//Número
				xVar03 := "" 		//Parcela
				xVar04 := "" 		//Beneficiario
				xVar05 := "" 		//Nome Banco
				xVar06 := "" 		//Histórico
				xVar07 := "" 		//Banco
				xVar08 := "" 		//Agencia
				xVar09 := "" 		//Digito Validador Agência
				xVar10 := "" 		//Número da Conta
				xVar11 := "" 		//Digito Validador Conta
				xVar12 := "" 		//CNPJ/CPF
				xVar13 := StoD("") 	//Data Venciemento
				xVar14 := 0 		//Valor a Pagar
				xVar15 := "" 		//ID CNAB           
				xVar16 := "" 		//Pedido
				xVar17 := "" 		//Msg
				xVar20 := ""		//Chamado
				
				cNumBor := SEA->EA_NUMBOR
	
				IF lEnd
					Alert("CANCELADO PELO OPERADOR")
					Exit
				EndIF
	
				IF Empty(EA_NUMBOR)
					dbSkip( )
					Loop
				Endif
	
				IF SEA->EA_CART != "P"
					dbSkip( )
					Loop
				Endif
	
				lCheque := .f.
				lBaixa  := .f.
				cModelo := SEA->EA_MODELO
				dbSelectArea( "SE2" )
				cLoja := Iif ( Empty(SEA->EA_LOJA) , "" , SEA->EA_LOJA )
		
				SE2->(dbSelectArea( "SA2" ))
				SE2->(DbSeek(FwxFilial("SE2",SEA->EA_FILORIG)+SEA->(EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA)))
		
				// Borderos gerados em versao anterior
				IF Empty(SEA->EA_FILORIG) .AND. !Empty(xFilial("SE2"))
					cChave		:= xFilial("SE2")+SEA->EA_PREFIXO+SEA->EA_NUM+SEA->EA_PARCELA+SEA->EA_TIPO+SEA->EA_FORNECE+cLoja
					cFilOrig	:= xFilial("SE2")
				Else //Borderos gerados a partir da versao 7.10
					cChave 		:= FwxFilial("SE2",SEA->EA_FILORIG)+SEA->(EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA)
					cFilOrig	:= SEA->EA_FILORIG
				Endif
	
				aArea:=GetArea()
				DbSelectArea("SE2")
				dbSetOrder( 1 )
				dbSeek(cChave)
				IF MV_PAR05 == 2 .And. SE2->E2_MOEDA <> MV_PAR04
			   		dbSelectArea("SEA")
					dbSkip( )
					Loop
				Endif
	
				MsSeek( cChave )
				dbSelectArea( "SE5" )
				dbSetOrder( 2 )
				dbSeek( cFilOrig+"VL"+SE2->E2_FILORIG+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+DtoS(SE2->E2_BAIXA)+SE2->E2_FORNECE+SE2->E2_LOJA )
	
				While !Eof() .and. ;
					E5_FILIAL	== cFilOrig			.and. ;
					E5_TIPODOC	== "VL"            	.and. ;
					E5_PREFIXO	== SE2->E2_PREFIXO 	.and. ;
					E5_NUMERO	== SE2->E2_NUM 	 	.and. ;
					E5_PARCELA	== SE2->E2_PARCELA 	.and. ;
					E5_TIPO		== SE2->E2_TIPO	 	.and. ;
					E5_DATA		== SE2->E2_BAIXA	.and. ;
					E5_CLIFOR	== SE2->E2_FORNECE 	.and. ;
					E5_LOJA		== cLoja
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ S¢ considera baixas que nao possuem estorno   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !TemBxCanc(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)
						If SubStr( E5_DOCUMEN,1,6 ) == cNumBor .And. E5_MOTBX != "PCC"
							lBaixa := .t.
							Exit
						Endif
					EndIf
					dbSkip( )
				Enddo
				
				If !lBaixa
					If ( !Empty( xFilial("SE2") ) .and. !Empty( xFilial("SE5") )) .or. (Empty( xFilial("SE2") ) .and. !Empty( xFilial("SE5") ))
						sFilial := SE2->E2_FILIAL
					Else
						sFilial := xFilial("SE5")
					EndIf
					
					If (dbSeek( sFilial+"BA"+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+DtoS(SE2->E2_BAIXA)+SE2->E2_FORNECE+SE2->E2_LOJA))
						While !Eof() .and. ;
							E5_FILIAL	== sFilial 			.and. ;
							E5_TIPODOC	== "BA"            	.and. ;
							E5_PREFIXO	== SE2->E2_PREFIXO 	.and. ;
							E5_NUMERO	== SE2->E2_NUM 	 	.and. ;
							E5_PARCELA	== SE2->E2_PARCELA 	.and. ;
							E5_TIPO		== SE2->E2_TIPO	 	.and. ;
							E5_DATA		== SE2->E2_BAIXA	.and. ;
							E5_CLIFOR	== SE2->E2_FORNECE 	.and. ;
							E5_LOJA		== SE2->E2_LOJA
		
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ S¢ considera baixas que nao possuem estorno   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !TemBxCanc(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)
								If SubStr( E5_DOCUMEN,1,6 ) == cNumBor .And. E5_MOTBX != "PCC"
									lBaixa := .t.
									Exit
								Endif
							EndIf
							dbSkip( )
						Enddo
					Endif
				Endif
				
				dbSelectArea( "SEF" )
				If (!Empty(SE5->E5_NUMCHEQ) .And. dbSeek( cFilial+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA+SE5->E5_NUMCHEQ))
					lCheque := .t.
				Endif
	
				// Localiza o fornecedor do titulo que esta no bordero
				SE2->(dbSelectArea( "SA2" ))
				SE2->(DbSeek(FwxFilial("SE2",SEA->EA_FILORIG)+SEA->(EA_PREFIXO+EA_NUM+EA_PARCELA+EA_TIPO+EA_FORNECE+EA_LOJA)))
				
				xVar20 := SE2->E2_ZZCHAMA
				
				// Borderos gerados em versao anterior
				IF Empty(SEA->EA_FILORIG) .AND. !Empty(xFilial("SA2"))
					cChave := xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA
				Else //Borderos gerados a partir da versao 7.10
					If !Empty(SEA->EA_FILORIG) .AND. !Empty(xFilial("SA2"))
						cChave := FwxFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA
					Else
						cChave := xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA
					Endif
				Endif
				MsSeek( cChave )
	
				dbSelectArea( "SEA" )
	
				lAbatimento := SEA->EA_TIPO $ MV_CPNEG .or. SEA->EA_TIPO $ MVABATIM
				If lAbatimento
					nAbat 	:= SE2->E2_SALDO
				Else
					nAbat := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA, SE2->E2_FILIAL)
				EndIf
	
				If ! lAbatimento
					xVar01 := SEA->EA_PREFIXO
					xVar02 := SEA->EA_NUM
					xVar03 := SEA->EA_PARCELA
					xVar15 := fIDCNAB(SEA->EA_FILORIG,SEA->EA_PREFIXO+SEA->EA_NUM+SEA->EA_PARCELA+SEA->EA_TIPO+SEA->EA_FORNECE+SEA->EA_LOJA)	
					xVar16 := fPEDIDO(SEA->EA_FILORIG,SEA->EA_PREFIXO+SEA->EA_NUM+SEA->EA_PARCELA+SEA->EA_TIPO+SEA->EA_FORNECE+SEA->EA_LOJA)
				EndIf
	
				SA6->( dbSetOrder( 1 ) )
				SA6->( dbSeek( xFilial("SA6")+SEA->(EA_PORTADO+EA_AGEDEP+EA_NUMCON)) )
	
				cNumConta 	:= RTrim(SEA->EA_NUMCON) + Iif( !Empty(SA6->A6_DVCTA), "-", "" ) + SA6->A6_DVCTA
	         xVar10 		:= cNumConta
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Efetua calculo dos juros do titulo posicionado ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				fa080Juros(1)
	
				dbSelectArea( "SA2" )
				dbSeek( xFilial("SA2")+SEA->(EA_FORNECE+EA_LOJA))
	
				If SEA->EA_MODELO $ "CH/02"
					dbSelectArea( "SEA" )
					If ! lAbatimento
						If lCheque
							xVar04 := SEF->EF_BENEF
						Elseif lBaixa
							xVar04 := SE5->E5_BENEF
						Else
							xVar04 := SA2->A2_NOME
						Endif
					EndIf
	
					dbSelectArea( "SA6" )
		        	DbSeek(FwxFilial("SA6",SEA->EA_FILORIG)+SEA->(EA_PORTADO+EA_AGEDEP+EA_NUMCON))
	
					If lBaixa
						dbSeek( xFilial("SA6")+SE5->(E5_BANCO+E5_AGENCIA+E5_CONTA))
					Else
						dbSeek( xFilial("SA6")+SEA->(EA_PORTADO+EA_AGEDEP+EA_NUMCON))
					Endif
					dbSelectArea( "SEA" )
					If ! lAbatimento
						xVar05 := SA6->A6_NREDUZ
						xVar13 := SE2->E2_VENCREA
						If lCheque
							xVar06 := "CH. " + SEF->EF_NUM
						Endif
					EndIf
					nColunaTotal := 102
				Elseif SEA->EA_MODELO $ "CT/30"
					If ! lAbatimento
						xVar05 := SA2->A2_NOME
						xVar13 := SE2->E2_VENCREA
						If lCheque
							xVar06 := SEF->EF_NUM
						Endif
					EndIf
					nColunaTotal := 94
				Elseif SEA->EA_MODELO $ "CP/31"
					If ! lAbatimento    
						xVar05 := SA2->A2_NOME
					EndIf
					dbSelectArea( "SA6" )
					dbSeek( xFilial("SA6")+SEA->(EA_PORTADO+EA_AGEDEP+EA_NUMCON))
					dbSelectArea( "SEA" )
					If ! lAbatimento
						xVar05 := SA6->A6_NREDUZ
						xVar13 := SE2->E2_VENCREA
						xVar07 := SE2->E2_NUMBCO
					EndIf
					nColunaTotal := 99
				Elseif SEA->EA_MODELO $ "CC/01/03/04/05/10/41/43"
					dbSelectArea( "SA6" )
					If SEA->(EA_PORTADO+EA_AGEDEP+EA_NUMCON) <> SA2->(A2_BANCO+A2_AGENCIA+A2_NUMCON) .And. !Empty(SA2->(A2_BANCO+A2_AGENCIA+A2_NUMCON))
						dbSeek( xFilial("SA6")+SA2->(A2_BANCO+A2_AGENCIA+A2_NUMCON))
					Else
						dbSeek( xFilial("SA6")+SEA->(EA_PORTADO+EA_AGEDEP+EA_NUMCON))
					EndIf
					If ! lAbatimento 	
						xVar05 := SA6->A6_NREDUZ
						xVar07 := SA2->A2_BANCO 
						xVar08 := SA2->A2_AGENCIA 	
						xVar09 := SA6->A6_DVAGE 		
						xVar10 := SA2->A2_NUMCON 	
						xVar11 := SA6->A6_DVCTA 	
						xVar05 := SA2->A2_NOME
						xVar12 := SA2->A2_CGC
						xVar13 := SE2->E2_VENCREA
					EndIf
				Else
					If ! lAbatimento
						xVar05 := SA2->A2_NOME
					EndIf
					dbSelectArea( "SA6" )
					dbSeek( xFilial("SA6")+SEA->(EA_PORTADO+EA_AGEDEP+EA_NUMCON))
					dbSelectArea( "SEA" )
					If ! lAbatimento
						xVar05 := SA6->A6_NREDUZ
						xVar13 := SE2->E2_VENCREA
						xVar07 := SE2->E2_NUMBCO
					EndIf
				Endif
	
				dbSelectArea( "SA2" )
				dbSeek( xFilial("SA2")+SE2->(E2_FORNECE+E2_LOJA))
	
				If ! lAbatimento
					If mv_par07 == 1
						xVar14 := Round(NoRound(xMoeda(SE2->E2_SALDO-SE2->E2_SDDECRE+SE2->E2_SDACRES-nAbat+nJuros,SE2->E2_MOEDA,MV_PAR04,Iif(MV_PAR06==1,SEA->EA_DATABOR,dDataBase),MsDecimais(1)+1,SE2->E2_TXMOEDA ,SM2->M2_MOEDA2),MsDecimais(1)+1),MsDecimais(1)) 
		    		Else
						xVar14 := Round(NoRound(xMoeda(SE2->E2_VALOR-SE2->E2_SDDECRE+SE2->E2_SDACRES-nAbat+nJuros,SE2->E2_MOEDA,MV_PAR04,Iif(MV_PAR06==1,SEA->EA_DATABOR,dDataBase),MsDecimais(1)+1,SE2->E2_TXMOEDA ,SM2->M2_MOEDA2),MsDecimais(1)+1),MsDecimais(1))
					EndIf
				EndIf
	
				dbSelectArea( "SEA" )
				dbSkip( )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se n„o h  mais registros v lidos a analisar.    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DO WHILE !Eof() .And. cFilial == EA_FILIAL .And. EA_NUMBOR <= mv_par02 .and. (Empty(EA_NUMBOR) .or. SEA->EA_CART != "P")
					dbSkip( )
		 		ENDDO
	
				If cNumBor != SEA->EA_NUMBOR
					lNew := .T. 							// Novo bordero a ser impresso

					If cModelo $ "CH/02"
						xVar17 := "AUTORIZAMOS V.SAS. A EMITIR OS CHEQUES NOMINATIVOS AOS BENEFICIARIOS EM REFERENCIA, DEBITANDO EM NOSSA CONTA CORRENTE NO DIA " + DtoC( mv_par03 ) + " PELO VALOR ACIMA TOTALIZADO."
					Elseif cModelo $ "CT/30"
						xVar17 := "AUTORIZAMOS V.SAS. A PAGAR OS TITULOS ACIMA RELACIONADOS EM NOSSA CONTA MOVIMENTO NO DIA " + DtoC( mv_par03 ) + " , PELO VALOR ACIMA TOTALIZADO."
					Elseif cModelo $ "CP/31"
						xVar17 := "AUTORIZAMOS V.SAS. A PAGAR OS TITULOS EM REFERENCIA, LEVANDO A DEBITO DE NOSSA CONTA CORRENTE NUM. " + cNumConta + " NO DIA " + DtoC( mv_par03 ) + " PELO VALOR ACIMA TOTALIZADO." 
					Elseif cModelo $ "CC/01/03/04/05/10/41/43"
						xVar17 := "AUTORIZAMOS V.SAS. A EMITIREM ORDEM DE PAGAMENTO, OU DOC PARA OS BANCOS/CONTAS ACIMA. DOS TITULOS RESPECTIVOS DEBITANDO EM NOSSA C/CORRENTE NUM " + cNumConta + " NO DIA " + dToC( mv_par03 ) + " PELO VALOR ACIMA TOTALIZADO." 
					Else
						xVar17 := "AUTORIZAMOS V.SAS. A PAGAR OS TITULOS EM REFERENCIA, LEVANDO A DEBITO DE NOSSA CONTA CORRENTE NUM. " + cNumConta + " NO DIA " + DtoC( mv_par03 ) + " PELO VALOR ACIMA TOTALIZADO." 
					Endif
				EndIf
				dbSelectArea("SEA")
				
				aAdd(aDados, { xVar01,xVar02,xVar03,xVar04,xVar05,xVar06,xVar07,xVar08,xVar09,xVar10,xVar11,xVar12,xVar13,xVar14,0,xVar15,xVar16,xVar17,cNumBor,xVar20 })	
			Enddo
	
		Endif
	 	If Empty(xFilial("SEA")) .AND. aSM0[nInc][1] == cEmpAnt
			Exit
		Endif
	  	AAdd( aFilProc, c_Empant+xFilial("SEA"))
	Next nInc
	
	cFilAnt := cFilAux
	
	dbSelectArea("SE5")
	dbSetOrder( 1 )
	dbSelectArea("SE2")
	dbSetOrder(1)

	MS_FLUSH()
	
	/*
	xVar01 := "" 		//Prefixo           
	xVar02 := "" 		//Número
	xVar03 := "" 		//Parcela
	xVar04 := "" 		//Beneficiario
	xVar05 := "" 		//Nome Banco
	xVar06 := "" 		//Histórico
	xVar07 := "" 		//Banco
	xVar08 := "" 		//Agencia
	xVar09 := "" 		//Digito Validador Agência
	xVar10 := "" 		//Número da Conta
	xVar11 := "" 		//Digito Validador Conta
	xVar12 := "" 		//CNPJ/CPF
	xVar13 := StoD("")//Data Venciemento
	xVar14 := 0 		//Valor a Pagar
	xVar15 := "" 		//ID CNAB
	xVar16 := "" 		//Pedido
	xVar17 := "" 		//Msg
	xVar20 := ""        //Chamado
   */
	For nI := 1 To Len(aDados)
		
		aAdd(aArray, { 	aDados[nI,01],;
								aDados[nI,02],;
								aDados[nI,03],;
								aDados[nI,04],;
								aDados[nI,05],;
								aDados[nI,06],;
								aDados[nI,07],;
								aDados[nI,08],;
								aDados[nI,09],;
								aDados[nI,10],;
								aDados[nI,11],;
								aDados[nI,12],;
								aDados[nI,13],;
								aDados[nI,14],;
								aDados[nI,15],;
								aDados[nI,16],;
								aDados[nI,17],;
								aDados[nI,18],;
								aDados[nI,19],;
								aDados[nI,20]})                     
		
		If AllTrim(aDados[nI,01]) == "FAT"
			BeginSQL Alias cAliasE2
				SELECT 
				   E2_FILIAL,
				   E2_PREFIXO,
				   E2_NUM,
				   E2_PARCELA,
				   E2_FORNECE,
				   E2_LOJA,
				   E2_VENCREA,
				   E2_VALOR,
				   E2_IDCNAB,
				   E2_TIPO,
				   E2_ZZCHAMA
				FROM 
					%TABLE:SE2% SE2
				WHERE
	  				SE2.%NOTDEL% AND
	  				SE2.E2_FATURA = %EXP:aDados[nI,02]%
	  		EndSQL
	
			(cAliasE2)->(DbGoTop())
			While (cAliasE2)->(!Eof())
				                      				
					aAdd(aArray, { 	(cAliasE2)->E2_PREFIXO,;
											(cAliasE2)->E2_NUM,;
											(cAliasE2)->E2_PARCELA,;
											"",;
											Posicione("SA2",1,xFilial("SA2")+(cAliasE2)->E2_FORNECE+(cAliasE2)->E2_LOJA,"A2_NOME"),;
											"Ft. " + AllTrim(aDados[nI,02]),;
											"",;
											"",;
											"",;
											"",;
											"",;
											"",;
											StoD((cAliasE2)->E2_VENCREA),;
											0,;
											(cAliasE2)->E2_VALOR,;
											(cAliasE2)->E2_IDCNAB,;
											fPEDIDO((cAliasE2)->E2_FILIAL,(cAliasE2)->E2_PREFIXO+(cAliasE2)->E2_NUM+(cAliasE2)->E2_PARCELA+(cAliasE2)->E2_TIPO+(cAliasE2)->E2_FORNECE+(cAliasE2)->E2_LOJA),;
											"",;
											aDados[nI,19],;
											(cAliasE2)->E2_ZZCHAMA })
	
				(cAliasE2)->(dbSkip())
			EndDo
			(cAliasE2)->(dbCloseArea())		
		EndIf
	Next nI
	
Return()                   

***************************************************************
//+-------------------------------------------
//|Função: fIDCNAB - Pega o ID CNAB
//+-------------------------------------------
Static Function fIDCNAB(cFilRel,cChave)	
	Local cRet		:= ""
	Local aAreaE2	:= GetArea()
  	
	SE2->(dbSetOrder(1))
	If SE2->(DbSeek(FwxFilial("SE2",cFilRel)+cChave))  
		cRet 	:= SE2->E2_IDCNAB
	EndIf
	
	RestArea(aAreaE2)  
Return cRet                
                          
***************************************************************
//+-------------------------------------------
//|Função: fPEDIDO - Pega o Pedido
//+-------------------------------------------
Static Function fPEDIDO(cFilRel,cChave)	
	Local cRet		:= ""
	Local cAlias	:= GetNextAlias()
	Local aArray 	:= {}
	Local aAreaE2	:= GetArea()
	Local aAreaD1	:= GetArea()
	
	SE2->(dbSetOrder(1))
	If SE2->(DbSeek(FwxFilial("SE2",cFilRel)+cChave))  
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
			If SD1->(dbSeek(SE2->E2_FILIAL+SE2->E2_NUM)) 	
				cRet := SD1->D1_PEDIDO
			EndIf
		EndIf
	EndIf
	
	RestArea(aAreaD1)
	RestArea(aAreaE2)
Return cRet               

***************************************************************
//+-------------------------------------------
//|Função: fGeraPDF 
//+-------------------------------------------
STATIC FUNCTION fGeraPDF()
	Local  		oReport
	Local 		oSection1
 	Local			oBreak1
   Local 		cPerg 	:= "FIN710"
	Local			nCount	:= 0
	
	Private  	cDescricao	:=	"Emissão de Borderos"
	Private		cTitulo    	:=	"Emissão de Borderos"
	
	aDados		:=	{}
	
	oReport := ReportDef()

	oReport 	:= 	tReport():New(cPerg,cTitulo,cPerg, {|oReport| TMSRZ021Print(oReport, oSection1)},cDescricao)
	oReport:SetLandscape() && Retrato
	oReport:SetTotalInLine(.f.)
	oReport:NoUserFilter()
 	oReport:lParamPage 			:= 	.f. 		&& Sem página de parâmetros  
  	oReport:oReport:lParamPage	:= 	.f.
   oReport:SetTitle('AUTORIZACAO PARA PAGAMENTO DE COMPROMISSOS EMISSAO CREDITO EM CONTA REAL TIME')

	oSection1 := TRSection():New(oReport,'Detalhes'/*Descricao da Sessão*/,{"cAlias"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
    
	TRCell():New(oSection1,"_01",,		"PRF"								,,40,.f.,,,,,,,.f.)
	TRCell():New(oSection1,"_02",,		"NUMERO"							,PesqPict("SE2","E2_NUM")		, 35	)
	TRCell():New(oSection1,"_03",,		"PC"								,PesqPict("SE2","E2_PARCELA")	, 10	)
	TRCell():New(oSection1,"_04",,		"B E N E F I C I A R I O"	,PesqPict("SA2","A2_NOME")		, 60	)
	TRCell():New(oSection1,"_05",,		"BANCO"							,,50,.f.,,,,,,,.f.)
	TRCell():New(oSection1,"_06",,		"BCO"								,,20,.f.,,,,,,,.f.)
	TRCell():New(oSection1,"_07",,		"AGENC"							,,20,.f.,,,,,,,.f.)
	TRCell():New(oSection1,"_08",,		"DV"								,,20,.f.,,,,,,,.f.)
	TRCell():New(oSection1,"_09",,		"NUMERO CON"					,,30,.f.,,,,,,,.f.)
	TRCell():New(oSection1,"_10",,		"DV"								,,20,.f.,,,,,,,.f.)                                
	TRCell():New(oSection1,"_11",,		"CNPJ/CPF"						,PesqPict("SA2","A2_CGC")		, 50	)
	TRCell():New(oSection1,"_12",,		"DT. VENC"						,PesqPict("SE2","E2_VENCREA")	, 30	)
	TRCell():New(oSection1,"_13",,		"VALOR A PAG"					,PesqPict("SE2","E2_VALOR")	, 30	)
	TRCell():New(oSection1,"_14",,		"VALOR TITULO"					,PesqPict("SE2","E2_VALOR")	, 30	)
	TRCell():New(oSection1,"_15",,		"ID CNAB"						,,25,.f.,,,,,,,.f.)
	TRCell():New(oSection1,"_16",,		"PEDIDO"							,,25,.f.,,,,,,,.f.)
	TRCell():New(oSection1,"_17",,		"BORDERO"						,,25,.f.,,,,,,,.f.)
	TRCell():New(oSection1,"_20",,		"CHAMADO"						,,35,.f.,,,,,,,.f.)                                      
	    
	oSection1:Cell("_01"	):SetBlock({ || aDados[01]	})
	oSection1:Cell("_02"	):SetBlock({ || aDados[02]	})
	oSection1:Cell("_03"	):SetBlock({ || aDados[03]	})
	oSection1:Cell("_04"	):SetBlock({ || aDados[05]	})
	oSection1:Cell("_05"	):SetBlock({ || aDados[04]	})
	oSection1:Cell("_06"	):SetBlock({ || aDados[07]	})
	oSection1:Cell("_07"	):SetBlock({ || aDados[08]	})
	oSection1:Cell("_08"	):SetBlock({ || aDados[09]	})
	oSection1:Cell("_09"	):SetBlock({ || aDados[10]	})              
	oSection1:Cell("_10"	):SetBlock({ || aDados[11]	})
	oSection1:Cell("_11"	):SetBlock({ || aDados[12]	})
	oSection1:Cell("_12"	):SetBlock({ || aDados[13]	})
	oSection1:Cell("_13"	):SetBlock({ || aDados[14]	})
	oSection1:Cell("_14"	):SetBlock({ || aDados[15]	})
	oSection1:Cell("_15"	):SetBlock({ || aDados[16]	})
	oSection1:Cell("_16"	):SetBlock({ || aDados[17]	})
	oSection1:Cell("_17"	):SetBlock({ || aDados[19]	})
	oSection1:Cell("_20"	):SetBlock({ || aDados[20]	})
	 	                                                                    
	oBreak1 := TRBreak():New(oSection1,oSection1:Cell("_17"),"TOTAL GERAL .....")
	TRFunction():New(oSection1:Cell("_13"),Nil,"SUM",oBreak1,Nil,Nil,Nil,.f.,.f.)
   
	oSection1:SetColSpace(1)       
	oReport:PrintDialog()	
Return()

***************************************************************
//+-------------------------------------------
//|Função: TMSRZ021Print 
//+-------------------------------------------
STATIC FUNCTION TMSRZ021Print(oReport,oSection1)                                          
	Local nTotRegs	:= 0   
	Local	ni			:= 0
	Local ny			:= 0
	Local cMsg	 	:= ""
	Local nVlrSecao:= 0
   
	nTotRegs := Len(aArray)
	oReport:SetMeter(nTotRegs)
	oSection1:Init()
	
	For ni := 1 to Len(aArray)
		aDados := aClone(aArray[ni])
		
		For ny := 1 To Len(aDados)
			If ny == 1
				If SubStr(aArray[ni,06],1,2) == 'Ft'
					aDados[ny] := aArray[ni,06] + " - " + aDados[ny]
				EndIf
			EndIf
			nVlrSecao += aDados[14] 
		Next ny 
		
		cMsg := aArray[ni,18]
		
		oReport:IncMeter()		       
		oSection1:PrintLine()
	Next ni
 
   oSection1:Finish()                 
	oReport:EndPage(.t.) 
Return()