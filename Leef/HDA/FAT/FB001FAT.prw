#Include 'Protheus.ch'

/*/{Protheus.doc} FB001FAT
Tela de cadastro para Comissão de Representantes(SZ1)
Utilizando framework AXCADASTRO
@type function
@author Everson da Costa Almeida
@since 09/08/2016
@version 1.0
@return nil, nulo
@see FB901FAT;FB002FAT
/*/
User Function FB001FAT()
	Local aRotAdic := {}
	Local aButtons := {}
	Local bPre := {|| fProcessa( 1 ) } //antes de mostrar a tela de manutenção, retorno poderá ser nulo
	Local bOk := {|| fProcessa( 2 ) } //ao clicar em confirmar tanto na inclusão quanto exclusão, OBRIGATORIO RETORNO LÓGICO
	Local bTTS := {|| fProcessa( 3 ) } //antes de gravar as alterações(exclusão) no banco de dados, durante a transação
	Local bNoTTS := {|| fProcessa( 4 ) } //após gravar as alterações(exclusão) no banco de dados
	Local cDel := "AllWaysTrue()" //ao confirmar exclusão, obrigatorio retorno lógico
	Local cOk := "AllWaysTrue()" //ao clicar em confirmar, obrigatorio retorno lógico
	
	Private _nRecno := 0 // para controlar as alterações de um registro, devido as validações de linha de produto

	If !( __cUserID $ GetMV( "MV_HDAREG" ) )
		
		MsgStop( "Usuário não tem permissão para alterar registros dessa rotina", "Operação Cancelada!!" )
		
		Return .F.
	
	Endif	
	
	//será adcionado na tela de manutenção
	//aAdd( aButtons, { "PRODUTO" /*cImage*/, {|| fProcessa( 9 ) } /*bBloco*/, "#Teste" /*cMens*/, "Botão Teste" /*cNomeButt*/ } )
	
	//será adicionado botão no browse
	//aAdd( aRotAdic, { "#Adicional" /*cNome*/, "U_FB901FAT( 9 )" /*cFuncao*/, 0 /*nNivel*/ , 6 /*nTipo*/ } )

	axCadastro( "SZ1" /*cAlias*/, "Representantes <> Desconto X Comissão " /*cTitle*/, cDel /*cDel*/, cOk /*cOk*/,;
		aRotAdic /*aRotAdic*/, bPre /*bPre*/, bOK /*bOK*/, bTTS /*bTTS*/,;
		bNoTTS /*bNoTTS*/, /*aAuto*/, /*nOpcAuto*/, aButtons /*aButtons*/, /*aACS*/, /*cTela*/ )

Return

/*/{Protheus.doc} fProcessa
Essa rotina concentra as funcionalidades para os Pontos de Entrada do AxCadastro. Através de um índice que identifica qual o algoritmo a ser utilizado
@type function
@author Everson da Costa Almeida
@since 10/08/2016
@version 1.0
@param nTipo, numérico, Flag que identifica o tipo de operação/algoritmo
@return nil, nulo
/*/
Static Function fProcessa( nTipo )
	Local aCpo1 := TAMSX3( "Z1_PERDESI" )
	Local aCpo2 := TAMSX3( "Z1_PERDESF" )
	Local aValida := {} //linha de produto de outros registros
	Local aLinha := StrToKarr( AllTrim( M->Z1_LINPROD ), ";" ) //linha de produto que está sendo informada
	Local aArea := GetArea()
	Local nI := 0
	
	If nTipo == 1
				
		//na abertura da tela de manutenção, eu guardo o valor do RECNO para alterações
		If ALTERA
		
			_nRecno := SZ1->( Recno() )
		
		Endif
	
	Endif
	
	If nTipo == 2		
	
		If INCLUI .OR. ALTERA
		
			//se não existir registro na tabela
			//IMPORTANTE!!
			//utilizo o TAMSX3 para o STR ser dinamico caso as características do campo que compoe o indice seja alterado			
			If !SZ1->( MsSeek( xFilial( "SZ1" ) + M->( Z1_TIPOREP + Str( Z1_PERDESI, aCpo1[1], aCpo1[2] ) + Str( Z1_PERDESF, aCpo2[1], aCpo2[2] ) ) ) )		
				Return .T.			
			Else
				
				//qualquer melhoria dentro desse algoritmo, favor revisar o fonte FB002FAT
				//se existir registro na tabela
				While !SZ1->( EoF() ) .AND. SZ1->( Z1_FILIAL + Z1_TIPOREP + Str( Z1_PERDESI, aCpo1[1], aCpo1[2] ) + Str( Z1_PERDESF, aCpo2[1], aCpo2[2] ) ) == ;
						xFilial( "SZ1" ) + M->( Z1_TIPOREP + Str( Z1_PERDESI, aCpo1[1], aCpo1[2] ) + Str( Z1_PERDESF, aCpo2[1], aCpo2[2] ) )
					
					//se for o mesmo registro, não faz a validação contra ele mesmo
					If _nRecno == SZ1->( Recno() )					
						SZ1->( dbSkip() )						
						Loop					
					Endif
					
					//jogo no array as linhas de produto
					aValida := StrToKarr( AllTrim( SZ1->Z1_LINPROD ), ";" )
					
					// Adicionado IF abaixo para que não valide quando a finalidade seja diferente - Bruno TRS - 24/11/16
					If M->Z1_FINCAD == SZ1->Z1_FINCAD 
						For nI := 1 To Len( aLinha )						
							//qualquer melhoria dentro desse algoritmo, favor revisar o fonte FB002FAT
							//procuro nos registros(aValida) a linha de produto que estou informando no campo(aLinha)
							nPos := aScan( aValida, aLinha[nI] )						
							If nPos > 0		
								MsgAlert( "As faixas de desconto relacionadas ao tipo de representante/linha de produto já foram cadastradas.", "Atenção!!" )							
								Return .F.						
							Endif					
						Next
					EndIf
					SZ1->( dbSkip() )

				End
				
				//qualquer melhoria dentro desse algoritmo, favor revisar o fonte FB002FAT
				//se não cair na validação acima
				Return .T.
		
			Endif
	
		Else
			
			//se for exclusão ou visualização
			Return .T.
	
		Endif
	
	Endif
	
	RestArea( aArea )

Return


