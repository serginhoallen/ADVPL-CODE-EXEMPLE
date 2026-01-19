// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////// 
// Modulo   : Call Center
// Fonte    : FB003TMK
// Função   : FB003TMK
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 02/03/2016
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Tela para manutenção de cadastro de promoções
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Params   |
//    1     |
//    2     |
//    3     |
//    4     |
//    5     |
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
//  /  /    +
// ---------------------------------------------------------------------------------------------------------------------------------------------------
#INCLUDE "PROTHEUS.CH"
User Function FB003TMK( cTabela, nRecno, nOpc )
	
	Local lRet			:= .F.
	Local aCamposSZI 	:= {}
	Local nCount	 	:= 0
	Local nI 		 	:= 1

	Private _nOpc 		:= nOpc
	Private _aContext 	:= {}
	Private aHeader 	:= {} // Carrega itens da grade de dados
	Private aCols 		:= {} // Carrega dados da grade de dados


	
	SX3->(dbGoTo(nRecno))
	RegToMemory("SZI", Iif(nOpc == 3, .T., .F.), .T., .T.)

	// Buscar e filtrar campos do formulario
	dbSelectArea("SX3")
	SX3->(dbSetOrder(1)) //--
	SX3->(msSeek("SZI"))

	While !SX3->(EoF()) .And. SX3->X3_ARQUIVO == "SZI"

		If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL // CNIVEL, VAR GLOBAL QUE GUARDA O NIVEL DO USUARIO LOGADO
			AADD(aCamposSZI, SX3->X3_CAMPO)
		EndIf

		SX3->(dbSkip())

	End	
	//

	// BUSCAR E FILTRAR OS CAMPOS PARA O HEADER DO GRID
	dbSelectArea("SX3")
	SX3->(msSeek("SZJ"))

	While !SX3->(EoF()) .And. SX3->X3_ARQUIVO == "SZJ"

		If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL // CNIVEL, VAR GLOBAL QUE GUARDA O NIVEL DO USUARIO LOGADO

			nCount++
			AADD(aHeader, {													; 
					Trim(SX3->X3_TITULO) 									,				; // TITLE
					SX3->X3_CAMPO 											,				; // NOME_CAMPO
					SX3->X3_PICTURE 										,				; // MASK
					SX3->X3_TAMANHO 										,				; // TAMANHO
	            	SX3->X3_DECIMAL 										, 				; // DECIMAL
	            	SX3->X3_VALID 											,				; // VALIDACAO
	            	SX3->X3_USADO 											,				; // USADO
	            	SX3->X3_TIPO 											, 				; // TIPO
	            	SX3->X3_ARQUIVO 										, 				; // PESQUISA
	            	Iif(nOpc == 2, "V", SX3->X3_CONTEXT) 					,				; // REAL_VIRTUAL
	            	SX3->X3_CBOX 											,				; // COMBO
	            	SX3->X3_RELACAO}) 			  				  							  // INI_DEFAULT
	            	
	            	AADD(_aContext, SX3->X3_CONTEXT) 
		EndIf

		SX3->(dbSkip())

	End	

	nCount++ 
	
		SX3->(dbSetOrder(2))
	Do Case
		
		Case nOpc == 3

			aCols := { Array(nCount) } 

			For nI := 1 To Len(aHeader) Step 1
				If aHeader[nI, 8] == "C"	
					SX3->(msSeek(aHeader[nI, 2])) 			
					aCols[1, nI] := Space(SX3->X3_TAMANHO)  
				ElseIf aHeader[nI, 8] == "D"
					aCols[1, nI] := CToD("")
				ElseIf aHeader[nI, 8] == "N"
					aCols[1, nI] := 0
				ElseIf aHeader[nI, 8] == "L"
					aCols[1, nI] := .F.
				EndIf
			Next

			aCols[1, nCount] := .F. 	

		Case nOpc == 4
			BuscarAcols()
			GeraDesc() 
		Otherwise
			BuscarAcols()
	EndCase
		
	
	lRet := modelo3("Manutenção de Promoções ", "SZI", "SZJ", aCamposSZI 	    , "AllWaysTrue()",;
					   "AllWaysTrue()"	 , nOpc , nOpc , "AllWaysTrue()", .T., 9999, aCamposSZI)
 	
 	

 	SelectOption(lRet, nOpc, aCamposSZI)
 		
 	

Return
//####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
// AUTOR 		|	Tiago Spadetto dos Santos 	
// DATA 		|	03.03.2016
// DESCRICAO	|	SELECIONAR QUAL PROCEDIMENTO EXECUTAR
// PARAM I		|	LRET 		= RETORNO DA FUNCAO MODELO3 DO TIPO LOGICO
// PARAM II		|	NOPC  		= OPCAO SELECIONADA = INCLUIR, ALTERAR, EXCLUIR, ETC
// PARAM III	|	ACAMPOSSZI 	= CAMPOS PRESENTES ACIMA DO GRID 
//####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################

Static Function SelectOption(lRet, nOpc, aCamposSZI)
	
	If (lRet)
		Do Case
			Case nOpc == 3
				Save(aCamposSZI)
				ConfirmSX8()
			Case nOpc == 4
				Save(aCamposSZI, .F.)
			Case nOpc == 5
				ExcluirPromo()
		EndCase
	Else
		Do Case
			Case nOpc == 3
				RollBackSX8()
		EndCase
	EndIf

Return

//###################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
// AUTOR 		|	Tiago Spadetto dos Santos 	
// DATA 		|	03.03.2016
// DESCRICAO	|	SALVA OS DADOS NOS CAMPOS DA TABELA SZI E SZJ
// PARAM I		|	ACAMPOSSZI 	= CAMPOS DA TABELA (SZI), PRESENTES ACIMA DO GRID
// PARAM II		|	LINC 		= RETORNA FALSO SE FOR ALTERARAÇÃO
// PARAM III	|	
//######################################################################################################################################################################
Static Function Save(aCamposSZI, lInc)
	Local cProduto	:= ""
	Local nI 	  	:= 1
	Local nJ 	  	:= 1
	Local nK 	  	:= 1
	Default lInc  	:= .T.
	
	// GRAVAR DADOS  NA SZI
	Reclock("SZI", lInc)
		
		SZI->ZI_FILIAL := xFilial("SZI") 	
		SX3->(dbSetOrder(2))		 		// ORDENAR SX3 POR NOME DE CAMPO

		For nI := 1 To Len(aCamposSZI)  		

			If SX3->(msSeek(aCamposSZI[nI])) 	// POSICIONAR NO CAMPO ATUAL DENTRO DO FOR
				If SX3->X3_CONTEXT != "V" 	// SE O CAMPO É DIFERENTE DE VIRTUAL
					If !lInc														// SE FOR UMA ALTERACAO
						SZI->(msSeek(xFilial("SZI") + M->ZI_CODIGO))				// POSICIONAR NO REGISTRO NA PROMOÇÃO QUE ESTA SENDO ALTERADA  
						&("SZI->" + aCamposSZI[nI]) := &("M->" + aCamposSZI[nI]) 	// GRAVAR CONTEUDO NA TABELA
					Else															// NOVA INCLUSAO
						&("SZI->" + aCamposSZI[nI]) := &("M->" + aCamposSZI[nI]) 	// GRAVAR CONTEUDO NA TABELA
					EndIf
				EndIf
			
			EndIf
			
		Next
	
	SZI->(MsUnlock())
// GRAVAR DADOS DO GRID
	
	
	For nI := 1 To Len(aCols)

		// TRATAR ITENS QUE FORAM INCLUIDOS NA ALTERACAO
		dbSelectArea("SZJ")
		SZJ->(dbSetOrder(1)) // ORDENAR POR FILIAL + PROMO + ITEM

		If !lInc .And. !SZJ->(msSeek(xFilial("SZJ") + SZI->ZI_CODIGO + aCols[nI, 1])) .And. aCols[nI, 12] == .F. // SE FOR UMA INCLUSAO, E O ITEM ATUAL AINDA NAO EXISTE NA TABELA E NAO FOI DELETADO NO GRID
			GravaNovo(nI)
		ElseIf !lInc .And. !SZJ->(msSeek(xFilial("SZJ") + SZI->ZI_CODIGO + aCols[nI, 1])) .And. aCols[nI, 12] == .T.
			OrganizarNovosItens(nI)
		EndIf
		//

		// REMOVER ITENS DELETADOS DA PROMOÇÃO
		SZJ->(dbSetOrder(1)) // ORDENAR POR FILIAL + PROMO + ITEM

		If aCols[nI, 12] == .T. .And. !lInc .And. SZJ->(msSeek(xFilial("SZJ") + SZI->ZI_CODIGO + aCols[nI, 1]))// ERRO SE TENTAR REMOVER DO BANCO SE FOR UMA INCLUSAO
			dbSelectArea("SZJ")
			SZJ->(dbSetOrder(1))
			SZJ->(msSeek(xFilial("SZJ") + SZI->ZI_CODIGO + aCols[nI, 1]))
			Reclock ("SZJ", .F.)
				SZJ->(dbDelete())
			SZJ->(MsUnlock())
		EndIf
		//

		If lInc .And. aCols[nI, 12] == .F. // SOMENTE SALVA SE O ITEM FOI MANTIDO NA PROMOÇÃO COMEÇA A SALVAR
			Reclock ("SZJ", .T.) 
				SZJ->ZJ_FILIAL 	:= xFilial("SZJ")
				SZJ->ZJ_PROMO	:= M->ZI_CODIGO // LIGACAO ENTRE AS TABELAS FK
				SX3->(dbSetOrder(2))
		ElseIf lInc .And. aCols[nI, 12] == .T. // SE O ITEM FOI DELETADO DO GRID PULA PARA O PROXIMO
			Loop
		EndIf

		For nJ := 1 To Len(aHeader)

			If SX3->(msSeek(aHeader[nJ, 2])) .And. nJ <= Len(aHeader)
				If SX3->X3_CONTEXT != "V"
					
					If !lInc
						SZJ->(dbSetOrder(1))
						SZJ->(msSeek(xFilial("SZJ") + SZI->ZI_CODIGO))

						While !SZJ->(Eof()) .And. SZJ->ZJ_PROMO == SZI->ZI_CODIGO
							Reclock ("SZJ", .F.)
								If SZJ->ZJ_ITEM == aCols[nI, 1]
									If aHeader[nJ, 8] != "C"
										&("SZJ->" + aHeader[nJ, 2]) := aCols[nI, nJ]
									Else 
										&("SZJ->" + aHeader[nJ, 2]) := AllTrim(aCols[nI, nJ])
									EndIf
								EndIf
								SZJ->(dbSkip())
							SZJ->(MsUnlock())
						End
					Else
						If aHeader[nJ, 8] != "C"
						
							&("SZJ->" + aHeader[nJ, 2]):= aCols[nI, nJ]
						Else 
							&("SZJ->" + aHeader[nJ, 2]):= Alltrim(aCols[nI, nJ])	
						EndIf
					
					EndIf

				EndIf
			EndIf
			
		Next
			SZJ->(MsUnlock())

	Next
	
	// REORGANIZAR CAMPO ITEM DEPOIS QUE HOUVE UMA EXCLUSAO NA INCLUSAO
	/*If lInc // SE FOR ALTERACAO NAO DEVE FAZER ESSE PROCEDIMENTO
		dbSelectArea("SZJ")
		SZJ->(dbSetOrder(1))
		SZJ->(msSeek(xFilial("SZJ") + SZI->ZI_CODIGO))

		While !SZJ->(Eof()) .And. SZJ->ZJ_PROMO == SZI->ZI_CODIGO
			Reclock ("SZJ", .F.)
				SZJ->ZJ_ITEM := strZero(nK, 2)
			SZJ->(MsUnlock())
			nK++
			SZJ->(dbSkip())
		End
	EndIf*/
	//




Return
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
// AUTOR 		|	TIAGO SPADETTO DO SANTOS
// DATA 		|	09.03.2016
// DESCRICAO	|	CARREGAR ACOLS BUSCANDO DADOS NA TABELA SZ1 PARA POSSIBILITAR A ALTERACAO DOS DADOS DO GRID
// PARAM I		|	NULL
// PARAM II		|	NULL
// PARAM III	|	NULL
//#######################################################################################################################################################################################################################################################################################

Static Function BuscarAcols()

	Local nI 		:= 1
	Local aTemp		:= {}
	
	dbSelectArea("SZJ")
	SZJ->(dbSetOrder(1)) //
	SZJ->(msSeek(xFilial("SZJ") + SZI->ZI_CODIGO))

	While !SZJ->(EoF()) .And. SZJ->ZJ_PROMO == SZI->ZI_CODIGO
		For nI := 1 To Len(aHeader)
			
			If _aContext[nI] != "V" 
				
				AADD(aTemp, &("SZJ->" + aHeader[nI, 2])) // BUSCA O QUE ESTA NA TABELA, DE ACORDO COM O CAMPO PELO QUAL O FOR ESTA PASSANDO
			Else
				If aHeader[nI, 8] == "C"				
						AADD(aTemp, '')  
					ElseIf aHeader[nI, 8] == "D"
						AADD(aTemp, '')  
					ElseIf aHeader[nI, 8] == "N"
						AADD(aTemp, '')
					ElseIf aHeader[nI, 8] == "L"
						AADD(aTemp, '')
					EndIf
			EndIf
		Next
			AADD(aTemp, .F.)
		
		AADD(aCols, aTemp)
		aTemp := {}
		SZJ->(dbSkip())
	End


Return


//####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
// AUTOR 		|	TIAGO SPADETTO DOS SANTOS 
// DATA 		|	09.03.2016
// DESCRICAO	|	GRAVAR ITEM QUE FOI INCLUIDO DURANTE A ALTERACAO
// PARAM I		|	NI = INDICE PARA A LINHA ATUAL DO GRID (ACOLS)
// PARAM II		|	NULL
// PARAM III	|	NULL
//####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################

Static Function GravaNovo(nI)

	Local nCount

	SX3->(dbSetOrder(2))

	dbSelectArea("SZJ")
	Reclock("SZJ", .T.)

		SZJ->ZJ_FILIAL 	:= xFilial("SZJ")
		SZJ->ZJ_PROMO	:= M->ZI_CODIGO // LIGACAO ENTRE AS TABELAS FK

		For nCount := 1 To Len(aHeader) Step 1

			If SX3->(msSeek(aHeader[nCount, 2]))
				If SX3->X3_CONTEXT != "V"
					If aHeader[nCount, 8] != "C"
						
						&("SZJ->" + aHeader[nCount, 2]) := (aCols[nI, nCount])
					Else 
					
						If (AllTrim( aHeader[nCount, 2] ) == 'ZJ_ITEM')
						
							&("SZJ->" + aHeader[nCount, 2]) := PadL( AllTrim(aCols[nI, nCount]), TamSX3('ZJ_ITEM')[1], '0')
						Else
						
							&("SZJ->" + aHeader[nCount, 2]) := AllTrim(aCols[nI, nCount])
						
						EndIf
					
							
					EndIf	
				EndIf
			EndIf

		Next 

	SZJ->(MsUnlock())

Return
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
// AUTOR 		|	TIAGO SPADETTO DOS SANTOS
// DATA 		|	09.03.2016
// DESCRICAO	|	REORGANIZAR ORDEM DOS ITENS INCLUIDOS NA ALTERACAO
// PARAM I		|	NULL
// PARAM II		|	NULL
// PARAM III	|	NULL
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
Static Function OrganizarNovosItens(nI)

	Local nTemp



	For nI := nI + 1 To Len(aCols) Step 1

		nTemp := Val(aCols[nI, 1])
		nTemp--

		aCols[nI, 1] := StrZero(nTemp, 2)

	Next

Return

// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
// AUTOR 		|	Tiago Spadetto dos Santos
// DATA 		|	11/03/2016
// DESCRICAO	|	EXCLUIR UMA PROMOÇÃO  E OS ITENS DA PROMOÇÃO (SZI E SZJ)
// PARAM I		|	NULL
// PARAM II		|	NULL
// PARAM III	|	NULL
//####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################

Static Function ExcluirPromo()

	// DELETAR ITENS QUE PERTENCEM AO PEDIDO
	dbSelectArea("SZJ")	
	SZJ->(dbSetOrder(1))
	SZJ->(msSeek(xFilial("SZJ") + SZI->ZI_CODIGO))

	While !SZJ->(EoF()) .And. SZJ->ZJ_PROMO == SZI->ZI_CODIGO

		Reclock("SZJ", .F.)
			SZJ->(dbDelete())
			SZJ->(dbSkip())
			SZJ->(MsUnlock())

	End
	//

	// DELETAR O PEDIDO EM SZI
	SZI->(dbSetOrder(1))
	SZI->(msSeek(xFilial("SZI") + SZI->ZI_CODIGO))
	Reclock("SZI", .F.)
		SZI->(dbDelete())
	SZI->(MsUnlock())
	//

Return
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
//  FUNÇÃO 		| GeraDesc()
//  AUTOR 		| TIAGO SPADETTO DOS SANTOS			
//  DATA 		| 14/04/2016	
//  DESCRICAO	| Inicia o Campo descrição com a descrição do produto respectivo 	
//  PARAM I		| Nul		
//  PARAM II	| Nul
//  PARAM III	| Nul	
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
Static Function GeraDesc()
		
	Local nI:= 1
	
	SB1->(DbSetOrder(1))
	
	If _nOpc <> 3
		For nI := 1 to Len(aCols)	
			If SB1->(MsSeek(xFilial("SB1")+ GDFieldGet("ZJ_PRODUTO",nI,)))
				GDFieldPut ("ZJ_DESC",SB1->B1_DESC,nI)
				GetDRefresh()
			EndIf
		Next		
	EndIf

Return

// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
//  FUNÇÃO 		| GeraItem()
//  AUTOR 		| TIAGO SPADETTO DOS SANTOS		
//  DATA 		| 14/04/2016		
//  DESCRICAO	| Gera o codigo do item altomaticamente , levando em conta sempre o ultimo registro.	
//  PARAM I		| Nul		
//  PARAM II	| Nul
//  PARAM III	| Nul
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################

User Function GeraItem()
	
	Local lPrim	  := .T.
	Local cItem   := "001"
	Local nItem	  := ""
 	Local nCal 	  := len(aCols)
 	Local cAcols  := ""
 	Local cAcols1 := SubStr(cAcols, 3, 1 )	
 	Local cAcols2 := SubStr(cAcols, 2, 2 )
 	Local cAcols3 := SubStr(cAcols, 1, 3 )
 	local cNumIt  := cValtochar(nCal)
	
	If _nOpc == 4 .or. _nOpc == 3
	
		IF len(aCols)> 1
			
			cAcols  := acols[n- 1,1]
			cAcols1 := SubStr(cAcols, 3, 1 )	
	 		cAcols2 := SubStr(cAcols, 2, 2 )
	 		cAcols3 := SubStr(cAcols, 1, 3 )
			
			If  cAcols1 == cNumIt .or. cAcols2 == cNumIt .or. cAcols3 == cNumIt
				nCal := len(aCols)+ 1
			Else 
				nCal := len(aCols)
			EndIf
		Else
			Return(cItem)
		EndIf
		
				
		If 	nCal <= 9  
		 	nItem := nCal
			cItem := "00" + cValtoChar(nItem)
		EndIf
		
		IF nCal > 9	
			nItem := nCal
			cItem := "0" + cValtoChar(nItem)
		Endif
		IF nCal > 99	
			nItem := nCal
			cItem := cValtoChar(nItem)
		Endif
	EndIf
	
			 
Return(cItem)


//Validações 


// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
//  FUNÇÃO 		| ValidPreco()
//  AUTOR 		| TIAGO SPADETTO DOS SANTOS		
//  DATA 		| 14/04/2016		
//  DESCRICAO	| Gera o codigo do item altomaticamente , levando em conta sempre o ultimo registro 	
//  PARAM I		| Nul		
//  PARAM II	| Nul
//  PARAM III	| Nul
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
User Function ValidPreco()
	
	If valType(aCols[n,8]) != 'N' .Or. valType(aCols[n,2]) != 'C'
		
		Return .T.
	EndIf
	
	
	Do Case 
	 Case Empty(Alltrim(aCols[n,2])) .And. aCols[n,7] == 0
		MsgAlert ("Escolha um Produto Antes ","O Campo Produto está vazio ")
		Return .F.
	
	EndCase
	
	If aCols[n,8] <> 0

		MsgAlert("Por favor Preencha Somente um do Campos (Preço ou Desconto)", "Desconto Já está Preenchido(Pressione ESC)")
		Return(.F.)
	Else
		Return(.T.)
	
	EndIf

 
 
Return
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
//  FUNÇÃO 		| ValidDesconto
//  AUTOR 		| TIAGO SPADETTO DOS SANTOS		
//  DATA 		| 14/04/2016		
//  DESCRICAO	| Gera o codigo do item altomaticamente , levando em conta sempre o ultimo registro 	
//  PARAM I		| Nul		
//  PARAM II	| Nul
//  PARAM III	| Nul
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
User Function ValidDesconto()
	
	If valType(aCols[n,7]) != 'N' .Or. valType(aCols[n,2]) != 'C'
		
		Return .T.
		
	EndIf
	
	Do Case 
		Case Empty(Alltrim(aCols[n,2])) .And. aCols[n,8] == 0
	
			MsgAlert ("Escolha um Produto Antes ","O Campo Produto está vazio ")
			Return .F.
		
	EndCase
	
	
	If aCols[n,7] <> 0
	
		MsgAlert("Por favor Preencha Somente um do Campos (Preço ou Desconto)", "Preço Já está Preenchido (Pressione ESC)")
		Return .F.
	
	Else
		Return(.T.)
	
	EndIf
	
Return
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
//  FUNÇÃO 		| ValidProd()
//  AUTOR 		| TIAGO SPADETTO DOS SANTOS		
//  DATA 		| 14/04/2016		
//  DESCRICAO	| Válida as informações relacionadas ao produto(Cadastrado na SB1?,PossuiLote?,LotePossuiSaldo?)	
//  PARAM I		| Nul		
//  PARAM II	| Nul
//  PARAM III	| Nul
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
User Function ValidProd()
	
Local nTem 	:=  0
Local nNtem :=  0
Local lRet 	:= .T. 

	If  EXISTCPO("SB1", GDFieldGet("ZJ_PRODUTO",,.T.) ,01) 
		
		dbSelectArea("SB8")
		SB8->(dbSetOrder(1))
		
		If SB8->(msSeek(xFilial("SB8") + GDFieldGet("ZJ_PRODUTO",,.T.) ))
		
			While !SB8->(EoF()) .And.  SB8->B8_PRODUTO == GDFieldGet("ZJ_PRODUTO",,.T.) 
				If SB8->B8_SALDO <= 0
		   			
		   			nNtem ++
				Else
					lRec := .T.
				EndIf
				
					nTem ++
				SB8->(dbSkip())
			End	
		Else
		lRet := !lRet
		EndIf
		If nTem == nNtem .or. lRet == .F.
				MSgALert("Verifique se o Produto Possui Lote ou Se o Lote Contém Saldo Disponível."+ Space(25) ,;
		   					 "Produto Informado Não Possui Lote ou Saldo no Lote,Pressione(ESC)")
		   		lRet := .F.
		EndIf
	Else
		lRet:= .F.
	EndIf
Return (lRet)
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
//  FUNÇÃO 		| ValidLote()
//  AUTOR 		| TIAGO SPADETTO DOS SANTOS		
//  DATA 		| 14/04/2016		
//  DESCRICAO	| Valida as informações relacionada ao lote(Lote cadastrado SB8,Lote Possui saldo?,Saldo do lote está disponivel? )	
//  PARAM I		| Nul		
//  PARAM II	| Nul
//  PARAM III	| Nul
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################

User Function ValidLote()
	
	Local lRet := .T.	
	Local cDataBase	:= DTOS(DDATABASE)	
		
		
		dbSelectArea("SB8")
		SB8->(dbSetOrder(5))
		
		IF SB8->(msSeek(xFilial("SB8") + GDFieldGet("ZJ_PRODUTO",,.T.) + GDFieldGet("ZJ_LOTECTL",,.T.)))
		
		Else
			MsgALert("Lote Informado não Existe"+ Space(10),"Por Favor Informe um Lote Válido,Pressione(ESC)")
			lRet:= !lRet
			
			Return(lRet)
		EndIf
		If  DTOS(SB8->B8_DTVALID)< cDataBase
			MsgALert("Lote Informado Está Vencido"+ Space(10),"Por Favor Informe um Lote Válido,Pressione(ESC)")
			
			lRet:= !lRet
			Return(lRet)
		EndIf
		
		If  SB8->B8_SALDO <= 0
			
			MsgAlert("Lote Informado não Possui Saldo"+ Space(20),"Por Favor Escolha um Lote com Saldo Disponivel ,Pressione(ESC)")
			lRet:= .F.
		EndIf

Return(lRet)
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
//  FUNÇÃO 		| ValidQtd()
//  AUTOR 		| TIAGO SPADETTO DOS SANTOS		
//  DATA 		| 14/04/2016		
//  DESCRICAO	| Valida as informações relacionadas a quantidade(Verifica se o campo produto e lote já foi preenchido,verifica se o lote possui o saldo digitado ) 
//  PARAM I		| Nul		
//  PARAM II	| Nul
//  PARAM III	| Nul
// ####################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################################
User Function ValidQtd()
	
	Local lRet := .T.
	
	If Empty(Alltrim(GDFieldGet("ZJ_PRODUTO",,.T.)))
		MsgAlert ("Escolha um Produto Antes ","O Campo Produto está vazio ")
		lRet:= .F.
	Endif
	
	If Empty(Alltrim(GDFieldGet("ZJ_LOTECTL",,.T.)))
		MsgAlert ("Escolha um Lote Antes ","O Campo Lote está vazio ")
		lRet:= .F.

	Endif
	
	SB8->(dbSetOrder(5))
	SB8->(msSeek(xFilial("SB8") + GDFieldGet("ZJ_PRODUTO",,.T.) + GDFieldGet("ZJ_LOTECTL",,.T.)))
	
	If GDFieldGet("ZJ_QUANT",,.T.)  > SB8->B8_SALDO .And. !Empty(GDFieldGet("ZJ_LOTECTL",,.T.)) .And. !Empty(GDFieldGet("ZJ_PRODUTO",,.T.) )
		MsgAlert("A Quantidade de Intens da Promoção Não Pode Ser Maior que Saldo do Lote","Defina uma Quantidade Menor que o Saldo,Pressione(ESC)")
		lRet := .F.
	EndIf

Return(lRet)

/*/{Protheus.doc} Vazidt
Função Responsável por fazer todas as Validações de data da rotina de cadastro de promoção
@author Tiago Spadetto dos Santos
@since 17/08/2016
@version 1.0
@param cCampo,(Informa qual o campo a ser validado)
@return $lRet
/*/
User Function Vazidt(cCampo)
	local nZIDtini := M->ZI_DTINI
	local nZIDtFim := M->ZI_DTFIM
	local nZJDtini := GDFieldGet ("ZJ_DTINI")
	local nZJDtFim := GDFieldGet ("ZJ_DTFIM")
	Local nDtValid := GDFieldGet ("ZJ_DTVALID")
	local lRet	   := .T.
	
	Do Case 
		Case cCampo =="1" // Valida o Campo DATA INICIO da Tabela SZI
			If nZIDtini > nZIDtFim
				MsgAlert("Data  inicio da promo é maior que a data fim ", "Informe uma data válida,Pressione(ESC).")
				lRet := .F.
			EndIf
			If lRet := .T.
				If nZIDtini < nZJDtini
					GDFieldPut ("ZJ_DTINI",nZIDtini)
					GetDRefresh()
					MsgAlert("Data  inicio da promo é menor que a data do item " +  GDFieldGet ("ZJ_ITEM"),"Data  inicio do item"+ GDFieldGet ("ZJ_ITEM")+ " foi Atualizada" ) 
					
				EndIf
				If nZIDtini > nZJDtFim 
					GDFieldPut ("ZJ_DTINI",nZIDtini)
					GetDRefresh()
					MsgAlert("Data  inicio da promo é maior que a data do item " +  GDFieldGet ("ZJ_ITEM"),"Data inicio do item"+ GDFieldGet ("ZJ_ITEM")+" foi Atualizada" ) 
				EndIf
			EndIf
			
		Case cCampo=="2" // Valida o Campo DATA FIM da Tabela SZI
			If nZIDtini > nZIDtFim
				MsgAlert("Data  inicio da promo é maior que a data  fim ", "Informe uma data válida,Pressione(ESC).")
				lRet := .F.
			EndIf
			If lRet== .T.	
				If nZIDtFim < nZJDtini
					GDFieldPut ("ZJ_DTINI",nZIDtini)
					GetDRefresh()
					MsgAlert("Data  fim da promo é menor que a data  inicio do item " +  GDFieldGet ("ZJ_ITEM"),"Data de inicio do item"+ GDFieldGet("ZJ_ITEM")+ " foi Atualizada" ) 
				EndIf
				If nZIDtFim < nZJDtFim
					GDFieldPut ("ZJ_DTFIM",nZIDtFim)
					GetDRefresh()
					MsgAlert("Data  fim da promo é menor que a data do item " +  GDFieldGet ("ZJ_ITEM")+".","Data de fim do item"+ GDFieldGet("ZJ_ITEM")+ " foi Atualizada :" ) 
				EndIf
			EndIF
		Case cCampo=="3" // Valida o Campo DATA INCIO da Tabela SZJ
			If GDFieldGet ("ZJ_DTINI",,.T.) > nZJDtFim
				MsgAlert("Data  inicio do Item da Promoção é maior que a data  fim. ","Informe uma data Válida !")
				lRet := .F.
			EndIf
			If nDtvalid < GDFieldGet ("ZJ_DTINI",,.T.)
				MsgAlert("Data  inicio do Item da Promoção é maior que a data de Validade do Lote . ","Informe uma data Válida !")
				lRet := .F.
			EndIf 
			If lRet == .T.	
				If nZIDtini > GDFieldGet ("ZJ_DTINI",,.T.)
					MsgAlert("Data de inicio do Item da Promoção é menor que a data de incio da promoção.","Informe uma data Válida !")					
					lRet:= .F.
				EndIf
				
				If GDFieldGet ("ZJ_DTINI",,.T.)> nZIDtFim
					MsgAlert("Data  inicio do Item da Promoção é maior que a data  fim da promoção.","Informe uma data Válida !")
					lRet := .F.
				EndIf
			EndIF
		Case cCampo =="4" // Valida o Campo DATA FIM da Tabela SZJ
			If nZJDtini > GDFieldGet ("ZJ_DTFIM",,.T.)
				MsgAlert("Data Fim do Item da Promoção é menor que a data Inicio. ","Informe uma data Válida !")
				lRet := .F.
			EndIf
			If nDtvalid < GDFieldGet ("ZJ_DTFIM",,.T.)
				MsgAlert("Data Fim do Item da Promoção é maior que a data de Validade do Lote . ","Informe uma data Válida !")
				lRet := .F.
			EndIf 
			If lRet == .T.
				If nZIDtini > GDFieldGet ("ZJ_DTFIM",,.T.)
					MsgAlert("Data Fim do Item da Promoção é menor que a data de incio da promoção.","Informe uma Data Válida !")
					lRet := .F.
				EndIf
				If 	GDFieldGet ("ZJ_DTFIM",,.T.)> nZIDtFim 
					MsgAlert("Data Fim do Item da Promoção é maior que a data de fim da promoção.","Informe uma Data Válida !")
					lRet := .F.
				EndIf
			EndIf
		Case cCampo =="5" // Válida o Campo VALIDADE DO LOTE da TABELA SZJ
			If empty(GDFieldGet("ZJ_PRODUTO")) .or. empty(GDFieldGet("ZJ_LOTECTL"))  
				MsgAlert("Campo Produto ou lote está vazio.","Preencha os Campos Produtos e lote!, Pressione(ESC)")
				lRet:= .F.
			EndIf
			If lRet := .T.
				If GDFieldGet ("ZJ_DTVALID",,.T.) < nZIDtini .or. GDFieldGet ("ZJ_DTVALID",,.T.) < nZIDtFim .or. GDFieldGet ("ZJ_DTVALID",,.T.) < nZJDtini .or. GDFieldGet ("ZJ_DTVALID",,.T.) < nZJDtFim
					MsgAlert("Validade do Lote é Menor que a faixa de datas da Promoção.","Informe uma data Válida!")
					lRet := .F.
				EndIF
			EndIf
	EndCase
Return(lRet)


	 