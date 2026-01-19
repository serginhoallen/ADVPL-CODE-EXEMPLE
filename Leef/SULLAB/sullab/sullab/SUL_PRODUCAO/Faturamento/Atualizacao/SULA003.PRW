#Include "Protheus.ch"
#Include "Rwmake.ch"
#Include "Topconn.ch"
#INCLUDE "FILEIO.CH"

/*/-----------------------------------------------------------------/
{Protheus.doc} SULA003
Rotina para importar preço de venda de arquivo Excel para SB1

@type  User Function
@author Jean Rehermann - Solutio IT
@since 07/05/2020
@version P12

@return Nil
/-----------------------------------------------------------------/*/

User Function SULA003()

	Local oButton1
	Local oButton2
	Local oButton3

	Private oDlg
	Private oSay1
	Private oGet1
	Private cGet1 := Space(150)

	DEFINE MSDIALOG oDlg TITLE "Importando - Plan. Excel - Atualizando Preços Produtos" FROM 000, 000  TO 200, 420 COLORS 0, 16777215 PIXEL

	@ 028, 011 SAY oSay1 PROMPT "Selecionar CSV:" SIZE 104, 011 OF oDlg COLORS 0, 16777215 PIXEL
	@ 025, 060 MSGET oGet1 VAR cGet1 SIZE 097, 012 OF oDlg COLORS 0, 16777215 PIXEL
	@ 028, 160 BUTTON oButton1 PROMPT "..." SIZE 019, 015 OF oDlg PIXEL action PesqArq(0)
	@ 074, 045 BUTTON oButton2 PROMPT "Processar" SIZE 050, 015 OF oDlg PIXEL Action Processa({|| ImpArq(), oDlg:End() },"Processando","Aguarde, realizando importação",.T.)
	@ 074, 100 BUTTON oButton3 PROMPT "Cancelar " SIZE 050, 015 OF oDlg PIXEL Action oDlg:End()

	ACTIVATE MSDIALOG oDlg CENTERED

Return()

// Função que faz o processamento da chamada
Static Function ImpArq()

	Local aDados := CsvToArr()
	Local aErros := {}
	Local cErros := ""
	Local nX     := 0

	If Len( aDados ) > 0

		dbSelectArea("SB1")

		For nX := 1 To Len( aDados )

			SB1->( dbGoTop() )
			SB1->( dbSetorder(1) )
			If SB1->( dbSeek( xFilial("SB1") + AllTrim( aDados[ nX, 1 ]  ) ) )
				RecLock("SB1", .F.)
					SB1->B1_PRV1:= Val( StrTran( aDados[ nX, 2 ], ",", "." ) )
				SB1->( MsUnlock() )
			Else
				aAdd( aErros, "O produto "+ AllTrim( aDados[ nX, 1 ] ) +" não foi localizado!" )
			EndIf

		Next nX

	Else
		MsgAlert("Não foram encontrados dados para importar!")
	EndIf

	If Len( aErros ) > 0
		If MsgYesNo("Houveram erros na atualização, deseja salvar o log?")
			For nX := 1 To Len( aErros )
				cErros += aErros[ nX ] + CHR(13) + CHR(10)
			Next
			PesqArq(1) // Buscar o diretório para salvar o arquivo
			cGet1 := Iif( Empty( cGet1 ), "c:\temp\", cGet1 )
			MemoWrite( cGet1 + "log_preco_venda.txt", cErros )
		EndIf
	EndIf

Return

// Função para carregar os dados do arquivo csv criado, em um array para leitura
Static Function CsvToArr()

	Local nHandle := 0
	Local aDados  := {}
	Local aTemp   := {}
	Local cLinha  := ""

	// Verifica se foi selecionado arquivo
	If Empty( cGet1 )
		Return( aDados )
	EndIf

	// Abre o arquivo csv gerado na temp
	nHandle := Ft_Fuse( cGet1 )

	// Se ocorrer erro de abertura, retorna array vazio
	If nHandle == -1
	   Return aDados
	EndIf

	// Posiciono no início da primeira linha do arquivo
	Ft_FGoTop()

	// Percorre todas linhas do arquivo csv
	Do While !Ft_FEof()

		// Lê a linha
		cLinha := Ft_FReadLn()
		// Quebra os elementos da linha
		aTemp := StrTokArr2( cLinha, ";" )
		// Adiciona no array
		aAdd( aDados, { aTemp[1], aTemp[2] } )

		// Passa para a próxima linha
		FT_FSkip()

	EndDo

	// Libera o arquivo CSV
	FT_FUse()

Return aDados

// Função para selecionar o arquivo a ser importado
Static Function PesqArq(nTipo)
	If nTipo == 0
		cGet1 := AllTrim( cGetFile( '*.CSV|*.CSV' , 'Selecione o Arquivo CSV', 1, "C:\", .T., GETF_LOCALHARD ) )
	Else
		cGet1 := AllTrim( cGetFile( '*.TXT|Texto', "Selecione o diretório",,, .F., GETF_NETWORKDRIVE + GETF_LOCALHARD + GETF_RETDIRECTORY ) )
	EndIf
Return()