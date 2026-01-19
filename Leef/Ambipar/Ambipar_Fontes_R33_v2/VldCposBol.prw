#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "MsObject.ch"

/**
 * Funcao		:	VldCposBol
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	28/06/10
 * Descricao	:	Validacao dos Campos da rotina de Manutencao das Configuracoes de Boletos
 *
 * Parametros	:	cCampo - Campo a ser Validado ( Por padrao assume o Campo que esta sendo lido no momento )
 *					xValor - Valor a ser Validado para o Campo ( Por padrao assume o Valor do Campo que esta sendo lido no momento )
 */
User Function VldCposBol(cCampo, xValor)
		
	Local lOk	 	:= .T.
	Local cProblema	:= ""
	Local cSolucao	:= ""
	Local cStrMem	:= "M->"   	
	Private oBol	:= BoletosProtheus():New()        	
	Default	cCampo	:= StrTran(Upper(AllTrim(ReadVar())), cStrMem, "")
	Default xValor	:= &(cStrMem+cCampo)
		
	Do Case
		
		Case cCampo $ "ZB1_BANCO,ZB1_AGENCI,ZB1_CONTA,ZB1_SUBCON"
			lOk := ValidaConta(@cProblema, @cSolucao)                          				               
			
		Case cCampo == "ZB1_LOGO"
			If !File(AllTrim(M->ZB1_LOGO))	
				lOk 		:= .F.
				cProblema	:= "Arquivo não encontrado"		
				cSolucao	:= "Informe um Arquivo válido"
			EndIf	 
			
		Case cCampo $ "ZB4_ALIAS,ZB4_ORDEM"
			lOk := ValidaTabPos(cCampo, @cProblema, @cSolucao)
			
		Case cCampo $ "ZB5_BANCO,ZB5_AGENCI,ZB5_CONTA,ZB5_SUBCON"
			lOk := ValidaCfgBol(@cProblema, @cSolucao)   		
					
	EndCase
	
	// Exibe algum Help caso exista	
	If !Empty(cProblema) 	
		AdvplFun():ShowHelp(FunDesc(), cProblema, cSolucao)
	EndIf		  	
  			
Return lOk      

/**
 * Funcao		:	ValidaConta
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	28/06/10
 * Descricao	:	Validacao da Conta Bancaria Informada
 */
Static Function ValidaConta(cProblema, cSolucao)
	
	Local lOk		:= .T.	
	Local cBanco 	:= M->ZB1_BANCO
	Local cAgencia  := M->ZB1_AGENCI
	Local cConta	:= M->ZB1_CONTA
	Local cSubConta	:= M->ZB1_SUBCONTA
	Local aAreaSA6	:= SA6->(GetArea())
	Local aAreaSEE	:= SEE->(GetArea())
	Local aAreaZB1	:= ZB1->(GetArea())
		
	// Aborta caso algum campo ainda nao tenha sido preenchido	
	If Empty(cBanco) .OR. Empty(cAgencia) .OR. Empty(cConta)
		Return lOk	
	EndIf	
	
	Begin Sequence
		
		// Valida a Conta Bancaria
		SA6->(dbSetOrder(1))      
		If SA6->(dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta))
			M->ZB1_NOME 	:= PadR(SA6->A6_NOME, Len(M->ZB1_NOME))
			M->ZB1_DIGBCO	:= oBol:GetDigitoBanco(cBanco)
			If (SA6->(FieldPos("A6_DVAGE")) > 0)
				M->ZB1_AGSDIG	:= cAgencia
				M->ZB1_DIGAGE	:= PadR(AllTrim(SA6->A6_DVAGE), Len(M->ZB1_DIGAGE))
			Else
				M->ZB1_AGSDIG	:= PadR(Left(AllTrim(cAgencia), Len(AllTrim(cAgencia))-1), Len(M->ZB1_AGSDIG))
				M->ZB1_DIGAGE	:= Right(AllTrim(cAgencia), 1)
			EndIf
			If (SA6->(FieldPos("A6_DVCTA")) > 0)
				M->ZB1_CTSDIG	:= cConta
				M->ZB1_DIGCON	:= PadR(AllTrim(SA6->A6_DVCTA), Len(M->ZB1_DIGCON))
			Else
				M->ZB1_CTSDIG	:= PadR(Left(AllTrim(cConta), Len(AllTrim(cConta))-1), Len(M->ZB1_CTSDIG))
				M->ZB1_DIGCON	:= Right(AllTrim(cConta), 1)                                              
			EndIf				
		Else	
			lOk 	   := .F.	
			cProblema  := "Conta Bancária não existente"
			cSolucao   := "Informe uma Conta Bancária cadastrada"  
			Break
		EndIf
	    		  
		If !Empty(cSubConta)
			
			// Valida o Parametro Bancario atraves da SubConta
			SEE->(dbSetOrder(1))      
			If !SEE->(dbSeek(xFilial("SEE")+cBanco+cAgencia+cConta+cSubConta))
				lOk 	   := .F.	
				cProblema  := "Parâmetro Bancário não existente para a Sub-Conta informada"  
				cSolucao   := "Verifique os dados do Parâmetro Bancário informado"  
				Break
			EndIf
			
			// Verifica a Duplicidade de Configuracoes
			ZB1->(dbSetOrder(1))      
			If INCLUI .AND. ZB1->(dbSeek(xFilial("ZB1")+cBanco+cAgencia+cConta+cSubConta))
				lOk 	   := .F.	
				cProblema  := "Configuração de Boleto já existente"  
				cSolucao   := "Informe os dados de outra Conta Bancária"
				Break
			EndIf
			
		EndIf	
	
	End Sequence	
			
	RestArea(aAreaSA6)	
	RestArea(aAreaSEE)
	RestArea(aAreaZB1)
		
Return lOk 

/**
 * Funcao		:	ValidaTabPos
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	28/06/10
 * Descricao	:	Validacao das Tabelas Posicionadas
 */
Static Function ValidaTabPos(cCampo, cProblema, cSolucao)
	
	Local oBol 		:= BoletosProtheus():New()
	
	Local cAlias	:= "" 
	Local cOrdem	:= ""
	Local cTabPad	:= ""
	
	Local lOk		:= .T.
	
	Local nI		:= 0
	Local nPosDel3	:= Len(aHeader3)+1
	Local nPosAlias	:= GdFieldPos("ZB4_ALIAS", aHeader3)				
	Local nPosOrdem	:= GdFieldPos("ZB4_ORDEM", aHeader3)				
	
	Local aAreaSX2	:= SX2->(GetArea())	
	Local aAreaSIX	:= SIX->(GetArea())
	Local aCols3	:= aClone(oGetDados3:aCols)			
	
	Begin Sequence
		
		Do Case  
		
			Case cCampo == "ZB4_ALIAS"
			
				cAlias := M->ZB4_ALIAS 
				
				// Verifica se o Alias foi digitado
				If Empty(cAlias)
					lOk 		:= .F.
					cProblema	:= "Alias não informado"
					cSolucao	:= "Informe o Alias da Tabela a ser Posicionada"
					Break							
				EndIf
				
				// Verifica se o Alias jah eh posicionado pela classe de Boletos
				If aScan(oBol:aTabPadroes, cAlias) > 0
					lOk 	 := .F. 
					For nI := 1 To Len(oBol:aTabPadroes)     
						cTabPad += If(!Empty(cTabPad), ", ", "")
						cTabPad += oBol:aTabPadroes[nI]
					Next nI
					cProblema := "As seguintes Tabelas já são posicionadas pela rotina de Impressão dos Boletos: "+cTabPad	
					cSolucao  := "Informe o Alias de outra Tabela para Posicionamento"
					Break			
				EndIf
										
				// Verifica se o Alias existe no SX2			
				SX2->(dbSetOrder(1)) 
				If !SX2->(dbSeek(cAlias))
					lOk 	    := .F.
					cProblema	:= "Alias "+AllTrim(cAlias)+" não existe no SX2"	
					cSolucao	:= "Informe o Alias de uma Tabela que exista no SX2"
					Break
				EndIf
				
				// Verifica se o Usuario jah informou o Alias    			
				For nI := 1 To Len(aCols3)
					If !aCols3[nI,nPosDel3] .AND. (aCols3[nI,nPosAlias] == cAlias)
						lOk 		:= .F.				
						cProblema	:= "Alias "+cAlias+" já informado"
						cSolucao	:= "Informe outro Alias"
						Break
					EndIf			
				Next nI
					
			Case cCampo == "ZB4_ORDEM"
			
				cAlias := aCols3[n,nPosAlias]
				cOrdem := M->ZB4_ORDEM
							
				// Obriga o usuario informar o Alias antes da Ordem
				If Empty(cAlias)
					lOk 	 := .F.				
					cProblema:= "Alias não informado"
					cSolucao := "Informe o Alias da Tabela antes de digitar a Ordem"
					Break			                                              								
				EndIf                                                             
				
				// Verifica se o Indice existe no SIX
				SIX->(dbSetOrder(1)) 
				If !SIX->(dbSeek(cAlias+cOrdem))
					lOk 		:= .F.
					cProblema	:= "Índice "+cOrdem+" não encontrado para o Alias "+cAlias	
					cSolucao	:= "Informe uma Ordem de Índice válida"
					Break
				EndIf
		
		EndCase
			
	End Sequence
	
	RestArea(aAreaSIX)
	RestArea(aAreaSX2)
	
Return lOk   

/**
 * Funcao		:	ValidaCfgBol
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	28/06/10
 * Descricao	:	Validacao da Configuracao de Boleto informanda na rotina de Amarracao Boletos x Filiais
 */
Static Function ValidaCfgBol(cProblema, cSolucao)
	
	Local lOk		:= .T.	
	Local cBanco 	:= M->ZB5_BANCO
	Local cAgencia  := M->ZB5_AGENCI
	Local cConta	:= M->ZB5_CONTA
	Local cSubConta	:= M->ZB5_SUBCONTA
	Local aAreaZB1	:= ZB1->(GetArea())
	
	// Aborta caso algum campo ainda nao tenha sido preenchido	
	If Empty(cBanco) .OR. Empty(cAgencia) .OR. Empty(cConta) .OR. Empty(cSubConta)
		Return lOk	
	EndIf	
	
	Begin Sequence
		
		// Valida a Configuracao
		ZB1->(dbSetOrder(1))      
		If ZB1->(dbSeek(xFilial("ZB1")+cBanco+cAgencia+cConta+cSubConta))
			M->ZB5_NOMBCO := ZB1->ZB1_NOME
		Else	
			lOk 	   := .F.	
			cProblema  := "Configuração de Boletos não existente"
			cSolucao   := "Informe uma Configuração de Boletos cadastrada"
			Break
		EndIf	    		  
	
	End Sequence	
			
	RestArea(aAreaZB1)
		
Return lOk