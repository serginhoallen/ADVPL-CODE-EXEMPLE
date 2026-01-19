#Include 'Protheus.ch'

/*/{Protheus.doc} FB902FAT
Rotina para validar e retornar a comissão com base nas regras definidas na especificação
@type function
@author Everson da Costa Almeida
@since 20/08/2016
@version 1.0
@param cVendedor, character, Codigo Vendedor
@param cProduto, character, Codigo Produto
@param nDesconto, numérico, Desconto
@param cTipo, character, Identifica qual o tipo de bloqueio se houver, passado por referencia
@param lBlqDir, Logico, Indice se o item sera aprovado pelos diretores.
@param cTpComis, character, Identifica se será buscado a comissao1 ou a comissao2: "1"=Representante; "2"=Gestor
@return nComissao, numerico, Percentual de comissao. 
@example
U_FB902FAT( cVendedor, cProduto, nDesconto )
@see FB101FAT.PRW;FB901FAT.PRW;FB001FAT.PRW
/*/
User Function FB902FAT(cVendedor, cProduto, nDesconto, cTipo, lBlqDir, cTpComis)
	Local nComissao := 0	
	Local nI
	
	cTipo := "1"	

	dbSelectArea("SA3")
	SA3->(dbSetOrder(1))
	SA3->(MsSeek(xFilial("SA3") + cVendedor))
	
	//20180428 -Fernando Pagno de Lima -Sol. 5065
	//Condicional para contemplar a possibilidade de que o vendedor seja vendedor Novo
	If cTpComis = "1" //Se for representante normal então pode ser Representante Novo
		cTpComis = SA3->A3_XTPVEND
	EndIf

	
	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))
	SB1->(MsSeek(xFilial("SB1") + cProduto))

	dbSelectArea( "SZ1" )
	SZ1->( dbSetOrder( 1 ) )//Z1_FILIAL+Z1_TIPOREP+STR(Z1_PERDESI)+STR(Z1_PERDESF)
	
	// Busca a comissão1 ou comissão2			
	If SZ1->( MsSeek( xFilial( "SZ1" ) + cTpComis ) )
		While !SZ1->(EOF()) .AND. SZ1->(Z1_FILIAL + Z1_TIPOREP) == xFilial( "SZ1" ) + cTpComis			
			If Round(nDesconto,2) >= SZ1->Z1_PERDESI .AND. Round(nDesconto,2) <= SZ1->Z1_PERDESF .And. SZ1->Z1_FINCAD == "R"
				If Left(cProduto,3) $ AllTrim(SZ1->Z1_LINPROD)									
					nComissao := SZ1->Z1_COMISS								
					cTipo := "1" // 1 = Item Liberado
				EndIf			
			EndIf			
			SZ1->(dbSkip())		
		EndDo
	EndIf
		
	// Verifico se ha desconto em alguma faixa como parametro na SZ1 para Gestor ou Diretor,
	// Defino assim se o item será ou não bloqueado e irá ou não para a direção aprovar.
	If SZ1->( MsSeek( xFilial( "SZ1" ) + "2" ) ) //Gestor	
		While !SZ1->(EOF()) .AND. SZ1->(Z1_FILIAL + Z1_TIPOREP) == xFilial( "SZ1" ) + "2"
			If Round(nDesconto,2) >= SZ1->Z1_PERDESI .AND. Round(nDesconto,2) <= SZ1->Z1_PERDESF .And. SZ1->Z1_FINCAD == "P"
				If Left(cProduto,3) $ AllTrim(SZ1->Z1_LINPROD)																						
					cTipo := "2" // 2 = Item Bloqueado		
					lBlqDir := .F. // Não sera necessario enviar a direçao
				EndIf			
			EndIf			
			SZ1->(dbSkip())		
		EndDo
	EndIf
	If SZ1->( MsSeek( xFilial( "SZ1" ) + "3" ) ) //Diretor
		While !SZ1->(EOF()) .AND. SZ1->(Z1_FILIAL + Z1_TIPOREP) == xFilial( "SZ1" ) + "3"
			If Round(nDesconto,2) >= SZ1->Z1_PERDESI .AND. Round(nDesconto,2) <= SZ1->Z1_PERDESF .And. SZ1->Z1_FINCAD == "P"
				If Left(cProduto,3) $ AllTrim(SZ1->Z1_LINPROD)									
					cTipo := "2" // 2 = Item Bloqueado		
					lBlqDir := .T. // Devera ser aprovado pela direção
				EndIf			
			EndIf			
			SZ1->(dbSkip())		
		EndDo
	EndIf			

Return nComissao

