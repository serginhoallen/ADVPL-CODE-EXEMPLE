#include 'totvs.ch'

/*/{Protheus.doc} FB003FAT
Tela para manutenção da rotina Permissões de Liberação de Pedidos de Venda.
@type function
@author Bruno Silva
@since 06/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB003FAT()

	Local aRotAdic := {}
	Local aButtons := {}
	Local bPre := {|| fProcessa( 1 ) } //antes de mostrar a tela de manutenção, retorno poderá ser nulo
	Local bOk := {|| fProcessa( 2 ) } //ao clicar em confirmar tanto na inclusão quanto exclusão, OBRIGATORIO RETORNO LÓGICO
	Local bTTS := {|| fProcessa( 3 ) } //antes de gravar as alterações(exclusão) no banco de dados, durante a transação
	Local bNoTTS := {|| fProcessa( 4 ) } //após gravar as alterações(exclusão) no banco de dados
	Local cDel := "AllWaysTrue()" //ao confirmar exclusão, obrigatorio retorno lógico
	Local cOk := "AllWaysTrue()" //ao clicar em confirmar, obrigatorio retorno lógico		

	If !( __cUserID $ GetMV("FB_HAPRPED")) // Usuarios que podem acessar rotina Permissões de Liberação de Pedidos de Venda 		
		MsgStop( "Usuário não tem permissão para alterar registros dessa rotina", __cUserID+"-Operação Cancelada!" )		
		Return .F.	
	Endif	
	
	//será adcionado na tela de manutenção
	//aAdd( aButtons, { "PRODUTO" /*cImage*/, {|| fProcessa( 9 ) } /*bBloco*/, "#Teste" /*cMens*/, "Botão Teste" /*cNomeButt*/ } )
	
	//será adicionado botão no browse
	//aAdd( aRotAdic, { "#Adicional" /*cNome*/, "U_FB901FAT( 9 )" /*cFuncao*/, 0 /*nNivel*/ , 6 /*nTipo*/ } )

	axCadastro( "SZ4" /*cAlias*/, "Permissões de Liberação de Pedidos de Venda" /*cTitle*/, cDel /*cDel*/, cOk /*cOk*/,;
		aRotAdic /*aRotAdic*/, bPre /*bPre*/, bOK /*bOK*/, bTTS /*bTTS*/,;
		bNoTTS /*bNoTTS*/, /*aAuto*/, /*nOpcAuto*/, aButtons /*aButtons*/, /*aACS*/, /*cTela*/ )
Return

/*/{Protheus.doc} fProcessa
Essa rotina concentra as funcionalidades para os Pontos de Entrada do AxCadastro. Através de um índice que identifica qual o algoritmo a ser utilizado
@type function
@author Bruno Silva
@since 06/12/2016
@version 1.0
@param nTipo, numérico, Flag que identifica o tipo de operação/algoritmo
@return nil, nulo
/*/
Static Function fProcessa( nTipo )		
	Local aArea := GetArea()
	Local lValid := .T.
	Local aStatus
	Local lFound
	Local nI
	
	If nTipo == 1			
		//na abertura da tela de manutenção					
	Endif
	
	// ao clicar em confirmar tanto na inclusão quanto exclusão, OBRIGATORIO RETORNO LÓGICO
	If nTipo == 2			
		If INCLUI .OR. ALTERA
		 	lValid := .T.		 		
		// Validações da Exclusao
		Else
			If SZ4->Z4_ATIVO == "1" .And. SZ4->Z4_SEQUEN  $ "00,01"
				MsgStop("Não é possível excluir as Opções '00' ou '01'.","ATENÇÃO")	
				lValid := .F.
			Endif	
		Endif		
	Endif
	
	// Após gravar alteração, inclusão ou excluão
	If nTipo == 4		
	Endif			

	RestArea( aArea )
Return lValid


