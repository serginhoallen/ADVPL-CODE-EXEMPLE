#include 'totvs.ch'

/*/{Protheus.doc} FB001EST
Tela para manutenção da rotina Parâmetros de Impressão de Etiquetas (Zebra).
@type function
@author Bruno Silva
@since 15/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB001EST()

	Local aRotAdic := {}
	Local aButtons := {}
	Local bPre := {|| fProcessa( 1 ) } //antes de mostrar a tela de manutenção, retorno poderá ser nulo
	Local bOk  := {|| fProcessa( 2 ) } //ao clicar em confirmar tanto na inclusão quanto exclusão, OBRIGATORIO RETORNO LÓGICO
	Local bTTS := {|| fProcessa( 3 ) } //antes de gravar as alterações(exclusão) no banco de dados, durante a transação
	Local bNoTTS := {|| fProcessa( 4 ) } //após gravar as alterações(exclusão) no banco de dados
	Local cDel := "AllWaysTrue()" //ao confirmar exclusão, obrigatorio retorno lógico
	Local cOk := "AllWaysTrue()" //ao clicar em confirmar, obrigatorio retorno lógico		

	If !( __cUserID $ GetMV("FB_HPARETQ")) // Usuarios que podem acessar rotina Permissões de Liberação de Pedidos de Venda 		
		MsgStop( "Usuário não tem permissão para alterar registros dessa rotina", "Operação Cancelada!" )		
		Return .F.	
	Endif	
	
	//será adcionado na tela de manutenção
	//aAdd( aButtons, { "PRODUTO" /*cImage*/, {|| fProcessa( 9 ) } /*bBloco*/, "#Teste" /*cMens*/, "Botão Teste" /*cNomeButt*/ } )
	
	//será adicionado botão no browse
	//aAdd( aRotAdic, { "#Adicional" /*cNome*/, "U_FB901FAT( 9 )" /*cFuncao*/, 0 /*nNivel*/ , 6 /*nTipo*/ } )

	axCadastro( "SZ5" /*cAlias*/, "Parâmetros Impressão de Etiquetas" /*cTitle*/, cDel /*cDel*/, cOk /*cOk*/,;
		aRotAdic /*aRotAdic*/, bPre /*bPre*/, bOK /*bOK*/, bTTS /*bTTS*/,;
		bNoTTS /*bNoTTS*/, /*aAuto*/, /*nOpcAuto*/, aButtons /*aButtons*/, /*aACS*/, /*cTela*/ )
Return

/*/{Protheus.doc} fProcessa
Essa rotina concentra as funcionalidades para os Pontos de Entrada do AxCadastro. Através de um índice que identifica qual o algoritmo a ser utilizado
@type function
@author Bruno Silva
@since 15/12/2016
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
			lValid := .T.		
		Endif		
	Endif
	
	// Após gravar alteração, inclusão ou excluão
	If nTipo == 4		
	
	Endif			

	RestArea(aArea)
Return lValid


/*/{Protheus.doc} FBZEBIMP
Função auxiliar para retornar o Ip Local e o nome do compartilhamento do impressora cadastrada.
@type function
@author Bruno Silva
@since 15/12/2016
@version 1.0
@param cModEti, character, Define o tipo da Etiqueta que está sendo impressa: L=Lote Normal; P=Lote Pequena; A=Prod. Acabado; T=Transporte
@param lFileiras, boolean, Se .T. retorna o numeto de fileiras carregada na impressora.
@return cComand, Exemplo do retorno: //192.168.20.67/ZDESIGNER
@example
U_FBZEBIMP("L")
@see (links_or_references)
/*/
User Function FBZEBIMP(cModEti, lFileiras, cFunName)
	Local cComand := ""
	Local cIpLocal := Alltrim(GetClientIP()) // Ip da estação
	Local cFileiras
	Local cTipo:= ""
	Default lFileiras := .F.
	Default cFunName:= ""
	
	If cFunName == "ACDI011" .AND. Alltrim(cModEti) == "P"
		cTipo:= "3"
	ElseIf Alltrim(cModEti) == "P"
		cTipo:= "1"
	endif
	
	dbSelectArea("SZ5")
	SZ5->(dbSetOrder(1)) // Z5_MODELO + Z5_IPLOCAL + Z5_TPETIQ
	If SZ5->(dbSeek(xFilial("SZ5") + cModEti + PADR(cIpLocal, Len(SZ5->Z5_IPLOCAL), " ")+cTipo))		//acrescentado tipo ao indice para poder diferenciar entre duas impressoras em um mesmo iP		
		cComand := "\\"+ Alltrim(SZ5->Z5_IPLOCAL) + "\" + Alltrim(SZ5->Z5_IMPRESS)
		//alert(xFilial("SZ5") + cModEti + PADR(cIpLocal, Len(SZ5->Z5_IPLOCAL), " ")+cTipo+SZ5->Z5_IMPRESS)
		cFileiras := SZ5->Z5_TPETIQ
	Else
		MsgAlert("Impressora/estação não cadastrada para este tipo de etiqueta. Verifique o cadastro de Parâmetros de Impressão de Etiquetas.", "Estaçao não cadastrada")	
	EndIf
	
	If lFileiras
		Return cFileiras
	EndIf
Return cComand

/*/{Protheus.doc} FBPASTAC
Retorna a pasta de onde estão os arquivos de compatilhamento para impressao de etiquetas. 
@type function
@author Bruno Silva
@since 29/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FBPASTAC()
	Local cPasta := "bat"	
	dbSelectArea("SZ5")
	SZ5->(dbSetOrder(1)) // Z5_MODELO + Z5_IPLOCAL + Z5_TPETIQ
	If SZ5->(dbSeek(xFilial("SZ5"))) .And. SZ5->(FieldPos("Z5_PASTA")) > 0
		cPasta := Alltrim(SZ5->Z5_PASTA)
	EndIf
Return cPasta








