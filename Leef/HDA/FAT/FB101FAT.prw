#Include 'Protheus.ch'

/*/{Protheus.doc} FB101FAT
Rotina disparado por gatilho para calculo do percentual de comissão
com base no % de desconto e no cadastro de margens do representante.
@type function
@param cRotina, character, Nome da rotina que chama a função
@param cCampo, character, Nome do campo que executou o gatilho da chamada
@param cTpComis, character, Identifica se será buscado a comissao1 ou a comissao2. "1"=Representante; "2"=Gestor
@author Everson da Costa Almeida
@since 18/08/2016
@version 1.0
@return nComissao, percentual de comissao
@example
Iif( ExistBlock( 'FB101FAT' ), U_FB101FAT('MATA415', 'CK_PRCVEN'), 0 )
@see FB001FAT.PRW; FB901FAT.PRW; FB902FAT.PRW
/*/
User Function FB101FAT(cRotina, cCampo, cTpComis)
	Local nDesconto := 0
	Local nPreco := 0
	Local nPrecoDA1 := 0
	Local cProduto := ""
	Local cVendedor := ""
	Local nComissao := 0
	Local cTipo := ""
	Local lBlqDir := .F.
	Local cMemo := ""
	Local nPercDesc := 0
	Local nValDesc  := 0	
	Local nQtdVen
	
	Default cRotina := ""
	Default cCampo := ""
	Default cTpComis := "1"
	
	//verifico se falta alguma informação no gatilho
	If Empty( cRotina ) .OR. Empty( cCampo )	
		MsgInfo( "GATILHO para calculo de % de comissão contem ERRO, contate suporte!", "ATENÇÃO" )		
	Endif	
	
	// testo qual rotina executou a chamada
	If cRotina == "MATA415" // Orcamento		
		cProduto := TMP1->CK_PRODUTO
		cVendedor := M->CJ_XVEND1	
		nQtdVen  := TMP1->CK_QTDVEN 	
		//busca tabela de preços
		
		// Alterado pra buscar da tabela de preço - Bruno - 05/10/2016
		// nPrecoDA1 := TMP1->CK_PRUNIT//U_FB901FAT( M->CJ_CLIENTE, M->CJ_LOJA, cProduto, M->CJ_TABELA )		
		nPrecoDA1 := Posicione("DA1",1,xFilial("DA1") + M->CJ_TABELA + cProduto, "DA1_PRCVEN")
		
		//identifico o campo do gatilho
		If cCampo == "CK_PRCVEN"		
			nPreco := TMP1->CK_PRCVEN					
		ElseIf cCampo == "CK_DESCONT"		
			nPreco := TMP1->CK_PRCVEN
		ElseIf cCampo == "CK_VALDESC"
			nPreco := nPrecoDA1 - TMP1->CK_VALDESC
		Endif						
		
	ElseIf cRotina == "MATA410" // Pedido de venda			
		cProduto := GDFieldGet("C6_PRODUTO",N)
		cVendedor := M->C5_VEND1	
		nPercDesc := GDFieldGet( "C6_DESCONT", N )	
		nQtdVen  := GDFieldGet("C6_QTDVEN", N) 	
		//busca tabela de preços
		// Alterado pra buscar da tabela de preço - Bruno - 05/10/2016	
		nPrecoDA1 := Posicione("DA1",1,xFilial("DA1") + M->C5_TABELA + cProduto, "DA1_PRCVEN")		
		GDFIELDPUT("C6_PRUNIT", nPrecoDA1  , N )
		
		//identifico o campo do gatilho
		If cCampo == "C6_PRCVEN"		
			nPreco := M->C6_PRCVEN			
		ElseIf cCampo == "C6_DESCONT"  						
			nPreco := nPrecoDA1 - ( nPrecoDA1 * (M->C6_DESCONT/100))
			nPercDesc := M->C6_DESCONT
			nValDesc := 0
		ElseIf cCampo == "C6_VALDESC"
			nPreco := nPrecoDA1 - M->C6_VALDESC
			nPercDesc := 0
			nValDesc := M->C6_VALDESC			
		ElseIf cCampo == "C6_QTDVEN"
			nPreco := GDFieldGet("C6_PRCVEN", N)					
		Endif	
	Endif
	
	nPreco := IIF(nPreco==0,nPrecoDA1,nPreco)	
	
	//nDesconto := ABS( ( ( nPreco * 100 ) / nPrecoDA1 ) - 100 )
	nDesconto := ((( nPreco * 100 ) / nPrecoDA1 ) - 100) / -1	 
	nComissao := U_FB902FAT( cVendedor, cProduto, IIF(nDesconto < 0,0 , nDesconto), @cTipo , @lBlqDir, cTpComis)
	
	// Funcão que atualiza os valores da linha
	If cCampo $ "C6_DESCONT,C6_PRCVEN,C6_VALDESC,CK_PRCVEN,CK_DESCONT"
		//IIF(nDesconto > 0, nDesconto := 0, nDesconto := nDesconto)
		U_FB907FAT(cRotina,nDesconto,nValDesc,nPrecoDA1,nQtdVen )		  
	EndIf
	
	//testo qual rotina executou a chamada
	
	// Atualiza os campos Orcamento
	If cRotina == "MATA415"
		// força que o campo PRUNIT seja sempre o mesmo do PRCVEN -  - Bruno - 05/10/2016
		// isso é necessário para que a Danfe leve os valores corretos		
		//TMP1->CK_PRUNIT := TMP1->CK_PRCVEN

		TMP1->CK_HRESPON := M->CJ_XVEND2		
		TMP1->CK_HENVDIR := "N" // Passa para "N"(Nao) o campo que define se o item foi ou nao encaminhado a direçao pelo Gestor
		TMP1->CK_HDRECUS := "" // Limpa campo dos Diretores que Recusaram
		TMP1->CK_HDAPROV := "" // Limpa campo dos Diretores que Aprovaram
		TMP1->CK_HDTAPR := STOD("") // Limpa campo de data da aprovacao	
		If ALTERA	
			TMP1->CK_HHISTOR := TMP1->CK_HHISTOR + CRLF + "Item Alterado pelo usuario ('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
		EndIf			
		If cTipo == "1" // Representante, não gera bloqueio			
			TMP1->CK_XSTATUS := "1"	
			TMP1->CK_HDIRETS := ""	 // Limpa campo dos diretores que deverão aprovar	
			TMP1->CK_HDTLIB := dDataBase					
		ElseIf cTipo == "2"// Gestor, gera bloqueio para analise posterior		
			TMP1->CK_XSTATUS := "2"			
			TMP1->CK_HDTLIB := STOD("") //Limpa campo de data da liberacao			
			If lBlqDir
				TMP1->CK_HDIRETS := Alltrim(GetMv("MV_HUSCOM2"))				
			EndIf
		Endif 	
	
	// Pedido de venda
	ElseIf cRotina == "MATA410"

		GDFIELDPUT("C6_HRESPON", M->C5_VEND2 , N )		
		GDFIELDPUT("C6_HENVDIR", "N", N )// Passa para "N"(Nao) o campo que define se o item foi ou nao encaminhado a direçao pelo Gestor
		GDFIELDPUT("C6_HDRECUS", "", N )// Limpa campo dos Diretores que Recusaram
		GDFIELDPUT("C6_HDAPROV", "", N )// Limpa campo dos Diretores que Aprovaram
		GDFIELDPUT("C6_HDTAPR" , STOD(""), N )// Limpa campo de data da aprovacao

		If ALTERA	
			cMemo := Alltrim(GDFIELDPUT( "C6_HHISTOR"))
			cMemo := cMemo + CRLF + "Item Alterado pelo usuario ('" + __cUserID + "') na data: '" + DTOC( dDataBase ) + "' "+ Time() +" ;"
			GDFIELDPUT("C6_HHISTOR", cMemo, N)	
		EndIf

		If cTipo == "1"//Representante, não gera bloqueio			
			GDFIELDPUT( "C6_XSTATUS", "1", N )		
			GDFIELDPUT( "C6_HDIRETS", "", N )	// Limpa campo dos diretores que deverão aprovar
			GDFIELDPUT( "C6_HDTLIB", dDataBase, N ) // Grava a data da liberalçao do item						
		ElseIf cTipo == "2"//Gestor, gera bloqueio para analise posterior			
			GDFIELDPUT( "C6_XSTATUS", "2", N )		
			GDFIELDPUT( "C6_HDTLIB", STOD(""), N )//Limpa campo de data da liberacao												 	
			If lBlqDir				
				GDFIELDPUT( "C6_HDIRETS", Alltrim(GetMv("MV_HUSCOM2")), N )				
			EndIf	
			GDFIELDPUT( "C6_HENVDIR", "S", N ) //20181204 - Ajuste para estar disponível para o diretor	
		Endif 	

		//conforme especificação, se não for um pedido normal e com TES que NÃO gera duplicata ele ignora as regras de comissionamento
		//manter o codigo nesse ordem
		dbSelectArea( "SF4" )
		SF4->(dbSetOrder(1))		
		If SF4->( MsSeek( xFilial( "SF4" ) + GDFieldGet( "C6_TES", N ) ) )	// .Or. M->C5_TIPO <> "N"	
			If SF4->F4_DUPLIC == "N"			
				nComissao := 0				
				GDFIELDPUT("C6_XSTATUS", "1",N)// Grava item como liberado				
				GDFIELDPUT("C6_HDIRETS","",N) // Limpa campo dos diretores que deverão aprovar
				GDFIELDPUT("C6_HDTLIB",dDatabase,N) // Grava a data da liberação
				GDFIELDPUT("C6_HDIRETS", "", N )	// Limpa campo dos diretores que deverão aprovar								
			Endif		
		Endif

		If M->C5_TIPO <> "N"
			nComissao := 0
			GDFIELDPUT("C6_XSTATUS", "1",N)// Grava item como liberado			
			GDFIELDPUT("C6_HDIRETS","",N) // Limpa campo dos diretores que deverão aprovar
			GDFIELDPUT("C6_HDTLIB",dDatabase,N) // Grava a data da liberação
			GDFIELDPUT( "C6_HDIRETS", "", N )	// Limpa campo dos diretores que deverão aprovar			
		Endif											
					
	Endif		
	
Return nComissao

