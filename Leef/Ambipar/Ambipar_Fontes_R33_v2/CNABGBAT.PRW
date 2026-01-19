#include "PROTHEUS.CH"

Static lFWCodFil := FindFunction("FWCodFil") 

Static l420Chkfile := ExistBlock("F420CHK")

/*
* Funcao			: CNABGBAT 
* Autor				: DANIEL TORNISIELO
* Data				: 10/08/2015
* DescriГЦo			: Gera arquivo de remessa automАtico dependendo do tipo de Bordero, usando o arquivo de configuraГЦo correspondente. Base: FINA420
* Observacoes		: 
*/ 
USER FUNCTION CNABGBAT()
	Local cPerg   := "CNABGBAT"
	
	Private nHdlBco 	:= 0                        
	Private nHdlSaida	:= 0
	Private nSeq		:= 0
	Private cBanco		:= 0 
	Private cAgencia	:= 0
	Private nSomaValor 	:= 0
	Private nSomaCGC	:= 0
	Private nSomaData	:= 0
	Private xConteudo
	Private nLinha 		:= 0 // Contador de LINHAS, nao deletar
	Private nSomaVlLote	:= 0
	Private nQtdTotTit 	:= 0
	Private nQtdTitLote	:= 0
	Private nQtdLinLote	:= 0
	Private nTotLinArq 	:= 0
	Private cCadastro 	:= OemToAnsi("GeraГЦo Arquivo Envio")
	
	Private cBorDe      := ""
	Private	cBorAte		:= ""
	Private cBanco  	:= ""
	Private cAgencia	:= ""
	Private cConta  	:= ""
	Private	cSubCta 	:= ""
	Private cConfig		:= ""
	Private cSaida		:= ""
	Private aTpConf		:= {}
	 
	aAdd(aTpConf , { "20" , "03" , "banediv.cpe" })
	aAdd(aTpConf , { "20" , "13" , "banediv.cpe" })
	aAdd(aTpConf , { "20" , "30" , "banediv.cpe" })
	aAdd(aTpConf , { "20" , "31" , "banediv.cpe" })
	aAdd(aTpConf , { "20" , "16" , "banedarf.cpe" })
	aAdd(aTpConf , { "20" , "17" , "banegps.cpe" })
	aAdd(aTpConf , { "20" , "41" , "baneted.cpe" })
	aAdd(aTpConf , { "20" , "43" , "baneted.cpe" })
	
	ValidPerg(cPerg)
	If Pergunte(cPerg, .T.)
		cBorDe      := MV_PAR01
		cBorAte		:= MV_PAR02
	 	cBanco  	:= mv_par03
	 	cAgencia	:= mv_par04
	 	cConta  	:= mv_par05
		cSubCta 	:= mv_par06
		cSaida		:= mv_par07  
	 
 		Processa( { || CursorWait() , fGera() , CursorArrow() } , "Carregando Dados")		  
	EndIf
Return()

***************************************************************
//+-------------------------------------------
//|FunГЦo: fGera  
//+-------------------------------------------
Static Function fGera()
	Local xBuffer
	Local nTamArq		:= 0
	Local nLidos		:= 0
	Local lResp			:= .F.
	Local lHeader		:= .F.
	Local lFirst		:= .F.
	Local lTrailler 	:= .F.
	Local lTemHeader 	:= .F.
	Local nTam
	Local nDec
	Local nUltDisco		:= 0
	Local nGrava		:= 0
	Local aBordero		:= {}
	Local nRecEmp 		:= SM0->(RecNo())
	Local cFilDe
	Local cFilAte
	Local cNumBorAnt 	:= CRIAVAR("E2_NUMBOR",.F.)
	Local lFirstBord 	:= .T.
	Local lBorBlock	 	:= .F.
	Local cFiltro    	:= ""
	Local lIdCnab 	 	:= .T.
	Local cFilBor	 	:= ""
	Local lMudouBordero := .F.
	Local lTemTit 		:= .F.
	Local nAbatim    
	Local bWhile
	Local lNewIndice 	:= FaVerInd() 
	Local lGestao	 	:= Iif( lFWCodFil, ( "E" $ FWSM0Layout() .Or. "U" $ FWSM0Layout() ), .F. )	// Indica se usa Gestao Corporativa
	Local lFimLin		:= 0
	Local nRecnoSEA  	:= 0
	Local cQuery		:= "" 
	Local cAliasFil		:= "SE2"
	Local cAliasE2 		:= ""
	Local cFilBords		:= ""
	Local aFilBords		:= {}
	Local nPos			:= 0
	
	Private nSomaAcres := 0
	Private nSomaDecre := 0
    
	ProcRegua(SE2->(RecCount())) 

	nHdlBco    	:= 0
	nHdlSaida  	:= 0
	nSeq       	:= 0
	nSomaValor 	:= 0
	nSomaCGC   	:= 0
	nSomaData  	:= 0
	nSomaAbat	:= 0
	nQtdLinLote	:= 0
	nTotLinArq 	:= 0

	SomaAbat("","","","P")

	dbSelectArea("SE2")
	//Garante SXE Criado, para nЦo ocorrer problemas na criacao do numero em uma alias com indregua.
	GetSxENum("SE2", "E2_IDCNAB", "E2_IDCNAB"+cEmpAnt,Iif(lNewIndice,13,11))
	RollBackSXE()

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria indice temporario					                          Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cIndex := CriaTrab(nil,.f.)
	cChave  := IndexKey()
	
	IndRegua("SE2",cIndex,"E2_FILIAL+E2_NUMBOR+E2_FORNECE+E2_LOJA",,cFiltro,OemToAnsi("Selecionando Registros...")) 
	
	nIndex := RetIndex("SE2")
	#IFNDEF TOP
		dbSetIndex(cIndex+ordBagExt())
	#ENDIF	
	
	dbSetOrder(nIndex+1)
	dbGoTop()

	If EOF() .or. BOF()
		HELP(" " , 1 , "ARQVAZIO")
		Return Nil
	Endif
	
	dbSelectArea("SA6")
	SA6->( dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta) )
	
	dbSelectArea("SEE")
	SEE->( dbSeek(xFilial("SEE")+cBanco+cAgencia+cConta+cSubCta) )
	If !SEE->( found() )
		Help(" ",1,"PAR150")
		Return .F.
	Else
		If !Empty(SEE->EE_FAXFIM) .and. !Empty(SEE->EE_FAXATU) .and. Val(SEE->EE_FAXFIM)-Val(SEE->EE_FAXATU) < 100
			Help(" ",1,"FAIXA150")
		Endif
	Endif       
	
	//Verifica se serА gerado uma linha no final do arquivo.
	If SEE->(FieldPos("EE_FIMLIN")) == 0 .Or. SEE->EE_FIMLIN == "1"
		lFimLin := .T.
	Else
		lFimLin := .F.
	EndIf

	nSeq := 0

	cFilDe := cFilAnt
	cFilAte:= cFilAnt

	cAliasE2 := "SE2"

	cFilBords	:= GetNextAlias()
	cQuery		:= " SELECT DISTINCT(E2_FILIAL) "
	cQuery		+= " FROM "+RetSQLName("SE2")
	cQuery		+= " WHERE "
	cQuery		+= " E2_NUMBOR BETWEEN '"+cBorDe+"' AND '"+cBorAte+"' AND "
	cQuery		+= " D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cFilBords,.T.,.T.)
	
	While (cFilBords)->(!EOF())
		aAdd(aFilBords, (cFilBords)->E2_FILIAL )
		(cFilBords)->(dbSkip())
	EndDo
	dbSelectArea(cFilBords)
	dbclosearea()

	dbSelectArea("SM0")
	dbSeek(cEmpAnt+cFilDe,.T.)
	
	lTemTit := .F.

	While !Eof() .and. M0_CODIGO == cEmpAnt .and. IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ) <= cFilAte

		cFilAnt := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
		If aScan(aFilBords, { |x| x == xFilial("SE2") } ) == 0
			Dbskip()
			Loop
		Endif
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Inicia a leitura do arquivo de Titulos                       Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

		If Select(cAliasFil) > 0
			dbselectarea(cAliasFil)
			dbclosearea()
		Endif
  		cAliasFil := GetNextAlias()
		cQuery	:= " SELECT E2_FILIAL,E2_NUMBOR,E2_SALDO,E2_TIPO,E2_FORNECE,E2_LOJA,E2_SDDECRE,E2_SDACRES,E2_SDACRES,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_MOEDA,E2_FORNECE,E2_VENCTO,R_E_C_N_O_ RECSE2"
		cQuery	+= " FROM "+RetSQLName("SE2")
		cQuery	+= " WHERE "
		cQuery	+= " E2_FILIAL = '"+xFilial("SE2")+"' AND "
		cQuery	+= " E2_NUMBOR BETWEEN '"+cBorDe+"' AND '"+cBorAte+"' AND "
		cQuery	+= " E2_SALDO > 0 AND "
		cQuery	+= " E2_TIPO NOT IN "+FORMATIN(MVABATIM, "|")+" AND "
		cQuery	+= " D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFil,.T.,.T.)
		cAliasE2 := cAliasFil
		dbSelectArea("SE2")

		bWhile := { || (cAliasE2)->( ! Eof() .And. E2_FILIAL == xFilial("SE2") .And. E2_NUMBOR >= cBorDe .And. E2_NUMBOR <=cBorAte ) }
		
		If lFWCodFil .And. lGestao .And. Empty( FWFilial("SE2") )
			bWhile := { || (cAliasE2)->( ! Eof() .And. E2_NUMBOR >= cBorDe .And. E2_NUMBOR <= cBorAte ) }
		EndIf

		While Eval(bWhile)

			IncProc()

			SE2->(dbgoTo( (cAliasE2)->RECSE2) )
			If	((cAliasE2)->E2_NUMBOR == cNumBorAnt .and. lBorBlock)
				(cAliasE2)->( dbSkip() )
				Loop
			Endif
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se o portador do bordero ┌ o mesmo dos parametros   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If (cAliasE2)->E2_NUMBOR != cNumBorAnt .or. lFirstBord
				If (cAliasE2)->E2_NUMBOR != cNumBorAnt .And. !lFirstBord
					lMudouBordero := .T.  
					
					If lResp
						If nHdlSaida > 0
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Monta Registro Trailler                              		  Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							nSeq++
							nLidos:=0
							FSEEK(nHdlBco,0,0)
							nTamArq:=FSEEK(nHdlBco,0,2)
							FSEEK(nHdlBco,0,0)	
							
							While nLidos <= nTamArq
						
								IF nGrava == 3
									Exit
								EndIf
						
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Tipo qual registro foi lido             		                 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								xBuffer:=Space(85)
								FREAD(nHdlBco,@xBuffer,85)
						
								IF SubStr(xBuffer,1,1) == CHR(3)
									lTrailler := .T.
									nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
									nDec := Val(SubStr(xBuffer,23,1))
									cConteudo:= SubStr(xBuffer,24,60)
									nGrava:=fGrava( nTam,nDec,cConteudo,@aBordero,.F.,cFilBor)
									IF nGrava == 3
										Exit
									End
								EndIF
								nLidos+=85
							End
							
							If lTrailler .AND. lFimLin
								FWRITE(nHdlSaida,CHR(13)+CHR(10))
							Endif	
					
							dbSelectArea("SEE")
							IF !Eof() .and. nGrava != 3
					   			Reclock("SEE")
						   			nUltDisco := VAL(EE_ULTDSK)+1
					   				Replace EE_ULTDSK With StrZero(nUltDisco,TamSx3("EE_ULTDSK")[1])
						   		MsUnlock()
							EndIF
						Endif
					Else	
						If ! lTemTit	
							Help(" ",1,"F420NOTIT") 
						Endif
					Endif	
				
					SM0->(dbGoto(nRecEmp))
					cFilAnt := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
				
					dbSelectArea("SE2")
					dbClearFil()
					RetIndex("SE2")
					Ferase(cIndex+OrdBagExt())
					dbSetOrder(1)
				
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Fecha o arquivo gerado.                                      Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					IF nHdlSaida > 0
						FCLOSE(nHdlSaida)
					Endif
					
					nSeq       	:= 0
					nSomaValor 	:= 0
					nSomaCGC   	:= 0
					nSomaData  	:= 0
					nSomaAbat	:= 0
					nQtdLinLote	:= 0
					nTotLinArq 	:= 0 
					
					lTemHeader 	:= .F.
					lHeader 	:= .F.
					lFirst		:= .F.
					lTrailler	:= .F.
				Endif
			
				lFirstBord := .F.
			
				dbSelectArea("SEA")
				If fPesqBord((cAliasE2)->E2_NUMBOR,@cFilBor,cFilAte)
					While SEA->EA_NUMBOR == (cAliasE2)->E2_NUMBOR
						If SEA->EA_CART == "P"
							cNumBorAnt := (cAliasE2)->E2_NUMBOR
							lBorBlock := .F.
							If cBanco+cAgencia+cConta != SEA->(EA_PORTADO+EA_AGEDEP+EA_NUMCON)
								//здддддддддддддддддддддддддддддддддддддд©
								//Ё Bordero pertence a outro Bco/Age/Cta Ё
								//юдддддддддддддддддддддддддддддддддддддды
								Help(" ",1,"NOBCOBORD",,cNumBorAnt,4,1)
								lBorBlock := .T.
							Endif
							Exit
						Else
							//зддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Bordero pertence a outra Carteira (Receber) Ё
							//юддддддддддддддддддддддддддддддддддддддддддддды
							lBorBlock := .T.
							SEA->(dbSkip())
							Loop
						Endif
					Enddo
				Else
					//здддддддддддддддддддддддддддддддддддддд©
					//Ё Bordero nфo foi achado no SEA        Ё
					//юдддддддддддддддддддддддддддддддддддддды
					Help(" ",1,"BORNOXADO",,(cAliasE2)->E2_NUMBOR,4,1)
					lBorBlock := .T.
				Endif
			Endif
			
			dbSelectArea("SE2")
			If lBorBlock
				(cAliasE2)->( dbSkip() )
				Loop
			Endif
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Posiciona no Fornecedor                                      Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("SA2")
			dbSeek(xFilial("SA2")+(cAliasE2)->E2_FORNECE+(cAliasE2)->E2_LOJA)
		
			dbSelectArea("SE2")
			nSeq++
			nQtdTitLote ++
			nQtdTotTit ++
			nSomaValor += (cAliasE2)->E2_SALDO+(cAliasE2)->E2_SDACRES-(cAliasE2)->E2_SDDECRE
			nSomaVlLote += (cAliasE2)->E2_SALDO+(cAliasE2)->E2_SDACRES-(cAliasE2)->E2_SDDECRE
			nSomaAcres += (cAliasE2)->E2_SDACRES
			nSomaDecre += (cAliasE2)->E2_SDDECRE
		
			nAbatim := SomaAbat((cAliasE2)->E2_PREFIXO,(cAliasE2)->E2_NUM,(cAliasE2)->E2_PARCELA,"P",(cAliasE2)->E2_MOEDA,,(cAliasE2)->E2_FORNECE)
			
			nSomaAbat  	+= nAbatim
			nSomaCGC    += Val(SA2->A2_CGC)
			nSomaData   += Val(GravaData(StoD((cAliasE2)->E2_VENCTO),.F.,1))
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Le Arquivo de Parametrizacao                                 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			
			nPos := aScan(aTpConf, { |x| x[1]+x[2] == AllTrim(SEA->EA_TIPOPAG) + AllTrim(SEA->EA_MODELO) } )
			
			If nPos > 0
				cConfig := aTpConf[nPos,03]
			Else
				Return .F.
			EndIf
			
			lResp := fAbre(SEA->EA_NUMBOR) //Abertura Arquivo ASC II
	
			If !lResp
				Return .F.
			Endif
			
			nLidos := 0
			FSEEK(nHdlBco,0,0)
			nTamArq := FSEEK(nHdlBco,0,2)
			FSEEK(nHdlBco,0,0)
			lIdCnab := .T.
			
			While nLidos <= nTamArq
					
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica o tipo qual registro foi lido                       Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				xBuffer:=Space(85)
				FREAD(nHdlBco,@xBuffer,85)
					
				Do Case
					case SubStr(xBuffer,1,1) == CHR(1)
						IF lHeader
							nLidos+=85
							Loop
						EndIF
						lTemHeader := .T.
					case SubStr(xBuffer,1,1) == CHR(2)
						IF !lFirst .And. lTemHeader
							lFirst := .T.
							FWRITE(nHdlSaida,CHR(13)+CHR(10))
						EndIF
					case SubStr(xBuffer,1,1) == CHR(3)
						lTrailler := .T.
						nLidos+=85
						Loop
					Otherwise
						nLidos+=85
						Loop
				EndCase
					
				nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
				nDec := Val(SubStr(xBuffer,23,1))
				cConteudo:= SubStr(xBuffer,24,60)
				nGrava := fGrava(nTam,nDec,cConteudo,@aBordero,@lIdCnab,cFilBor)
				If nGrava != 1
					// Se ignorou o bordero, subtrai as variaveis totalizadoras que podem ser usadas no Trailler
					nSeq--
					nQtdTitLote --
					nQtdTotTit --
						
					nSomaValor -= (cAliasE2)->E2_SALDO+(cAliasE2)->E2_SDACRES-(cAliasE2)->E2_SDDECRE
					nSomaVlLote -= (cAliasE2)->E2_SALDO+(cAliasE2)->E2_SDACRES-(cAliasE2)->E2_SDDECRE
					nSomaAcres -= (cAliasE2)->E2_SDACRES
					nSomaDecre -= (cAliasE2)->E2_SDDECRE
						
					nSomaAbat  -= nAbatim
						
					nSomaCGC    -= Val(SA2->A2_CGC)
					nSomaData   += Val(GravaData(StoD((cAliasE2)->E2_VENCTO),.F.,1))
				
					Exit
				Endif
					
				dbSelectArea("SE2")
				nLidos+=85
			EndDO
			
			If nGrava == 3
				Exit
			Endif
			
			If nGrava == 1
				lIdCnab := .T.	// Para obter novo identificador do registro CNAB na rotina
		
				fWrite(nHdlSaida,CHR(13)+CHR(10))
				IF !lHeader
					lHeader := .T.
				EndIF
					
				dbSelectArea("SEA")
				If (dbSeek(cFilBor+(cAliasE2)->E2_NUMBOR+(cAliasE2)->E2_PREFIXO+(cAliasE2)->E2_NUM+(cAliasE2)->E2_PARCELA+(cAliasE2)->E2_TIPO+(cAliasE2)->E2_FORNECE+(cAliasE2)->E2_LOJA))
					cChave := (cAliasE2)->E2_NUMBOR+"P"+(cAliasE2)->E2_PREFIXO+(cAliasE2)->E2_NUM+(cAliasE2)->E2_PARCELA+(cAliasE2)->E2_TIPO+(cAliasE2)->E2_FORNECE+(cAliasE2)->E2_LOJA
					nRecnoSEA := SEA->(Recno())				          				              
					While !SEA->(EOF()) .and. cFilBor + cChave == SEA->EA_FILIAL+SEA->EA_NUMBOR+SEA->EA_CART+SEA->EA_PREFIXO+SEA->EA_NUM+SEA->EA_PARCELA+SEA->EA_TIPO+SEA->EA_FORNECE+SEA->EA_LOJA 
						Reclock("SEA")
							SEA -> EA_TRANSF := "S"  
							SEA->( DbSkip() )
						MsUnlock() 
			   		EndDo
				   	//Volta para o registro posicionado no SEEK
				   	SEA->(DBGoto(nRecnoSEA))
			   	Endif
			Endif
	
			dbSelectArea("SE2")
			(cAliasE2)->( dbSkip( ) )
			lTemTit := .T.
		EndDO
	
		If lFWCodFil .And. lGestao
			If Empty( FWFilial("SE2") )
				Exit
			EndIf
		Else		
			If Empty(xFilial("SE2"))
				Exit
			Endif
		EndIf	
	
		dbSelectArea("SM0")
		dbSkip()
	Enddo

	If lResp
		If nHdlSaida > 0
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta Registro Trailler                              		  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nSeq++
			nLidos:=0
			FSEEK(nHdlBco,0,0)
			nTamArq:=FSEEK(nHdlBco,0,2)
			FSEEK(nHdlBco,0,0)	
			
			While nLidos <= nTamArq
		
				IF nGrava == 3
					Exit
				EndIf
		
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Tipo qual registro foi lido             		                 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				xBuffer:=Space(85)
				FREAD(nHdlBco,@xBuffer,85)
		
				IF SubStr(xBuffer,1,1) == CHR(3)
					lTrailler := .T.
					nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
					nDec := Val(SubStr(xBuffer,23,1))
					cConteudo:= SubStr(xBuffer,24,60)
					nGrava:=fGrava( nTam,nDec,cConteudo,@aBordero,.F.,cFilBor)
					IF nGrava == 3
						Exit
					End
				EndIF
				nLidos+=85
			End
			
			If lTrailler .AND. lFimLin
				FWRITE(nHdlSaida,CHR(13)+CHR(10))
			Endif	
	
			dbSelectArea("SEE")
			IF !Eof() .and. nGrava != 3
	   			Reclock("SEE")
		   			nUltDisco := VAL(EE_ULTDSK)+1
	   				Replace EE_ULTDSK With StrZero(nUltDisco,TamSx3("EE_ULTDSK")[1])
		   		MsUnlock()
			EndIF
		Endif
	Else	
		If ! lTemTit	
			Help(" ",1,"F420NOTIT") 
		Endif
	Endif	

	SM0->(dbGoto(nRecEmp))
	cFilAnt := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )

	dbSelectArea("SE2")
	dbClearFil()
	RetIndex("SE2")
	Ferase(cIndex+OrdBagExt())
	dbSetOrder(1)

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fecha o arquivo gerado.                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	IF nHdlSaida > 0
		FCLOSE(nHdlSaida)
	Endif
Return(.T.)
 
***************************************************************
//+-------------------------------------------
//|FunГЦo: fAbre 
//+-------------------------------------------
Static Function fAbre(cNumBor)
	Local cArqEnt 	:= cConfig
	Local cArqSaida
	Local lRet 		:= .T.

	IF AT(".",cSaida)>0
		cArqSaida := SubStr(TRIM(cSaida),1,AT(".",cSaida)-1) + "_" + AllTrim(cNumBor) + "."+TRIM(SEE->EE_EXTEN)
	Else
		cArqSaida := TRIM(cSaida) + "_" + AllTrim(cNumBor) + "."+TRIM(SEE->EE_EXTEN)
	EndIF

	IF !FILE(cArqEnt)
		Help(" ",1,"NOARQPAR")
		lRet := .F.
	Else      
		nHdlBco:=FOPEN(cArqEnt,0+64)
		If nHdlBco <= 0
			Help(" ",1,"F420ABRE",,"Erro abertura do arquivo de configuraГЦo",4,0) 
			lRet := .F.
		Else
			nHdlSaida:=MSFCREATE(cArqSaida,0)
		Endif
	EndIF

	If lRet .And. nHdlSaida <= 0
		Help(" ",1,"F420CRIA",,"Erro na criaГЦo do arquivo de saida",4,0)
		lRet := .F.
	Endif
Return(lRet)

***************************************************************
//+-------------------------------------------
//|FunГЦo: fGrava 
//+-------------------------------------------
Static Function fGrava( nTam,nDec,cConteudo,aBordero,lIdCnab,cFilBor)
	Local nRetorno 	:= 1
	Local cTecla   	:= ""
	Local nX       	:= 1
	Local oDlg 
	Local oRad 
	Local nTecla
	Local cIdCnab
	Local aGetArea 	:= GetArea()
	Local aAreaSE2 	:= {}   
	Local lNewIndice:= FaVerInd() 
	
	DEFAULT lIdCnab := .F.
	DEFAULT cFilBor := xFilial("SEA")

	If l420ChkFile		// garantir que o arquivo nao seja reenviado
		nRetorno := Execblock("F420CHK",.F.,.F.)		// Retornar 1,2 ou 3
		If nRetorno != 1  // Se Ignora ou Abandona Rotina
			Return nRetorno
		Endif	
	Endif

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё O retorno podera' ser :                                  Ё
	//Ё 1 - Grava Ok                                             Ё
	//Ё 2 - Ignora bordero                                       Ё
	//Ё 3 - Abandona rotina                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While .T.
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se titulo ja' foi enviado                       Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !l420ChkFile  // Ignora verifica┤фo se existir o PE
			If SE2->E2_NUMBOR >= cBorDe .and. SE2->E2_NUMBOR <= cBorAte
				dbSelectArea("SEA")
				If (dbSeek(cFilBor+SE2->E2_NUMBOR+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA))
					If SEA->EA_TRANSF == "S" .and. SEA->EA_FILORIG == SE2->E2_FILORIG
						nX := ASCAN(aBordero,SubStr(SE2->E2_NUMBOR,1,6))
						If nX == 0
							nOpc := 1
							DEFINE MSDIALOG oDlg FROM  35,   37 TO 188,383 TITLE OemToAnsi("Bordero Existente") PIXEL  
							@ 11, 7 SAY OemToAnsi("O border⌠ nёmero:") SIZE 58, 7 OF oDlg PIXEL  
							@ 11, 68 MSGET SE2->E2_NUMBOR When .F. SIZE 37, 10 OF oDlg PIXEL
							@ 24, 7 SAY OemToAnsi("j═ foi enviado ao banco.") SIZE 82, 7 OF oDlg PIXEL  
							@ 37, 6 TO 69, 120 LABEL OemToAnsi("Para prosseguir escolha uma das op┤Дes") OF oDlg  PIXEL
							@ 45, 11 RADIO oRad VAR nTecla 3D SIZE 75, 11 PROMPT OemToAnsi("Gera com esse bordero"),OemToAnsi("Ignora esse bordero") OF oDlg PIXEL  
							DEFINE SBUTTON FROM 11, 140 TYPE 1 ENABLE OF oDlg Action (nOpc:=1,oDlg:End())
							DEFINE SBUTTON FROM 24, 140 TYPE 2 ENABLE OF oDlg Action (nopc:=0,oDlg:End())
							ACTIVATE MSDIALOG oDlg Centered
							If nOpc == 1
								If nTecla == 1
									nRetorno := 1
								Else
									nRetorno := 2
								EndIf
							Else
								nRetorno := 3
							EndIf
						Else
							nRetorno := Int(Val(SubStr(aBordero[nX],7,1)))
						Endif
					Endif
				Endif
			Endif
		Endif
		
		If nRetorno == 1
			If lIdCnab .And. Empty(SE2->E2_IDCNAB) // So gera outro identificador, caso o titulo
				fIDCNAB(@lIdCnab,lNewIndice, SE2->( Recno() ) )  
			Endif
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Analisa conteudo                                         Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			IF Empty(cConteudo)
				cCampo:=Space(nTam)
			Else
				lConteudo := fOrig(cConteudo)
				IF !lConteudo
					Exit
				Else
					IF ValType(xConteudo)="D"
						cCampo := GravaData(xConteudo,.F.)
					Elseif ValType(xConteudo)="N"
						cCampo:=Substr(Strzero(xConteudo,nTam,nDec),1,nTam)
					Else
						cCampo:=Substr(xConteudo,1,nTam)
					End
				End
			End
			If Len(cCampo) < nTam  //Preenche campo a ser gravado, caso menor
				cCampo:=cCampo+Space(nTam-Len(cCampo))
			End
			If nHdlSaida > 0
				Fwrite( nHdlSaida,cCampo,nTam )
			Endif
		End
		
		If nX == 0
			Aadd(aBordero,Substr(SE2->E2_NUMBOR,1,6)+Str(nRetorno,1))
		End
		Exit
	End
	RestArea(aGetArea)
Return nRetorno

***************************************************************
//+-------------------------------------------
//|FunГЦo: fOrig 
//+-------------------------------------------
Static Function fOrig(cForm)
	Local bBlock	:= ErrorBlock()
	Local bErro 	:= ErrorBlock( { |e| ChecErr260(e,cForm) } )
	
	Private lRet := .T.

	BEGIN SEQUENCE
		xConteudo := &cForm
	END SEQUENCE
	ErrorBlock(bBlock)
Return(lRet)

***************************************************************
//+-------------------------------------------
//|FunГЦo: fPesqBord - Pesquisa Bordero     
//+-------------------------------------------
Static Function fPesqBord(cNumBor,cFilBor,cFilAte)
	Local cFilOld	:= cFilAnt
	Local cAliasAnt := Alias()
	Local lRet 		:= .F.
	Local nOrdSEA	:= SEA->(IndexOrd())
	Local nInc		:= 0
	Local aSM0		:= fAbreSM0()

	SEA->(DbSetOrder(2))
	If !Empty(xFilial("SEA")) // Se o SEA for exclusivo, pesquisa o bordero em todas as filiais
		If !SEA->(MsSeek(xFilial("SEA")+cNumBor+"P"))
			For nInc := 1 To Len( aSM0 )
				If aSM0[nInc][1] == cEmpAnt .AND. aSM0[nInc][2] <= cFilAte
					cFilAnt := aSM0[nInc][2]

					If SEA->( MsSeek( xFilial( "SEA" ) + cNumBor + "P" ) )
						lRet	:= .T.
						cFilBor	:= SEA->EA_FILIAL
						Exit
					Endif
				EndIf
			Next
		Else
			lRet := .T.
			cFilBor := SEA->EA_FILIAL
		Endif
	Else
		lRet := SEA->(dbSeek(xFilial("SEA")+SE2->E2_NUMBOR+"P"))
		cFilBor := SEA->EA_FILIAL
	Endif	

	// Restaura ambiente
	cFilAnt := cFilOld
	SEA->(dbSetOrder(nOrdSEA))
	DbSelectArea(cAliasAnt)
Return(lRet)

***************************************************************
//+-------------------------------------------
//|FunГЦo: fAbreSM0 - Retorna um array com as informacoes das filias das empresas         
//+-------------------------------------------
Static Function fAbreSM0()
	Local aArea			:= SM0->( GetArea() )
	Local aAux			:= {}
	Local aRetSM0		:= {}
	Local lFWLoadSM0	:= FindFunction( "FWLoadSM0" )
	Local lFWCodFilSM0 	:= FindFunction( "FWCodFil" )

	If lFWLoadSM0
		aRetSM0	:= FWLoadSM0()
	Else
		DbSelectArea( "SM0" )
		SM0->( DbGoTop() )
		While SM0->( !Eof() )
			aAux := { 	SM0->M0_CODIGO,;
						IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
						"",;
						"",;
						"",;
						SM0->M0_NOME,;
						SM0->M0_FILIAL }

			aAdd( aRetSM0, aClone( aAux ) )
			SM0->( DbSkip() )
		End
	EndIf

	RestArea( aArea )
Return aRetSM0

***************************************************************
//+-------------------------------------------
//|FunГЦo: fIDCNAB - Grava o campo E2_IDCNAB com conteudo GetSXENUM - Trecho colocado em funcao com abertura SE2 com alias SE2CNAB, pois em DB2/AS400 estava ocorrendo de ir para final de arquivo mesmo com RestArea         
//+-------------------------------------------
Static Function fIDCNAB(lIdCnab,lNewIndice,nRecSE2)
	Local aArea 	:= GetArea()
	Local cIdCnab 	:= ""

	If Select("SE2CNAB") == 0
		ChkFile("SE2",.F.,"SE2CNAB")
	Else
		DbSelectArea("SE2CNAB")
	EndIf

	dbSelectArea("SE2CNAB")						 
	dbSetOrder(11)
	cIdCnab := GetSxENum("SE2", "E2_IDCNAB", "E2_IDCNAB"+cEmpAnt,Iif(lNewIndice,13,11))
	While SE2CNAB->(MsSeek(xFilial("SE2")+cIdCnab))
		If ( __lSx8 )
			ConfirmSX8()
		EndIf
		cIdCnab := GetSxENum("SE2", "E2_IDCNAB","E2_IDCNAB"+cEmpAnt,Iif(lNewIndice,13,11))
	EndDo

	dbSelectArea("SE2CNAB")
	dbGoto(nRecSE2)
	Reclock("SE2CNAB")
		SE2CNAB->E2_IDCNAB := cIdCnab
	MsUnlock()

	dbSelectArea("SE2")
	dbGoTo(nRecSE2)
	Reclock("SE2")
		SE2->E2_IDCNAB := cIdCnab
	MsUnlock()
	ConfirmSx8()
	
	lIdCnab := .F. // Gera o identificacao do registro CNAB apenas uma vez no titulo enviado

	RestArea(aArea)
Return()   

***************************************************************
//+-------------------------------------------
//|FunГЦo: ValidPerg - Valida Perguntas
//+-------------------------------------------
Static Function ValidPerg(cPerg)
	Local nTamSX1   := 	Len(SX1->X1_GRUPO)
	Local cPerg	    := 	PADR(cPerg,nTamSX1)
	Local aRegs		:= 	{}
	Local nI		:= 0
	Local nJ		:= 0
	
	//           Grupo  /Ordem/Pergunta                                             /Variavel/Tipo/Tamanho                  /Decimal/Presel/GSC/Valid/Var01/Def01 	/Cnt01/Var02/Def02      	/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	aAdd(aRegs, {cPerg, "01", "Do Bordero		?", "Do Bordero		?", "Bordero de    	?", "mv_ch1", "C", 06, 00, 0, "G", "", "MV_PAR01", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	})
	aAdd(aRegs, {cPerg, "02", "Ate o Bordero	?", "Ate o Bordero	?", "Ate o Bordero	?", "mv_ch2", "C", 06, 00, 0, "G", "", "MV_PAR02", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	})
	aAdd(aRegs, {cPerg, "03", "Banco			?", "Banco 			?", "Banco			?", "mv_ch3", "C", 03, 00, 0, "G", "", "MV_PAR03", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", "SA6"	})
	aAdd(aRegs, {cPerg, "04", "Agencia			?", "Agencia		?", "Agencia 		?", "mv_ch4", "C", 05, 00, 0, "G", "", "MV_PAR04", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	})
	aAdd(aRegs, {cPerg, "05", "Conta			?", "Conta			?", "Conta 			?", "mv_ch5", "C", 10, 00, 0, "G", "", "MV_PAR05", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	})
	aAdd(aRegs, {cPerg, "06", "Sub-Conta		?", "Sub-Conta		?", "Sub-Conta 		?", "mv_ch6", "C", 03, 00, 0, "G", "", "MV_PAR06", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	})
	aAdd(aRegs, {cPerg, "07", "Arq. de Saida	?", "Arq. de Saida	?", "Arq. de Saida	?", "mv_ch7", "C", 50, 00, 0, "G", "", "MV_PAR07", "", 		"", "", 	"", 			"", "", "", 	"", "", "", 	"", "", "", 	"", "", "", "", "", "", "", "", "", "", "", ""	})
	
   	SX1->(DbSetOrder(1))
	For nI := 1 to Len(aRegs)
		If !SX1->(DbSeek(cPerg + aRegs[nI, 2]))
			RecLock("SX1", .T.)
			For nJ := 1 to Len(aRegs[nI])
				FieldPut(nJ, aRegs[nI, nJ])                                                      
			Next nJ
			SX1->(MsUnlock())
		EndIf
	Next nI
RETURN(.T.) 