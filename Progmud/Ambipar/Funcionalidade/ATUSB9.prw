#Include "TOTVS.ch"
#Include 'totvs.ch'
#INCLUDE "DBTREE.CH"
// ????????????????????????????????????????????????????????????????????????
// ?  Desenvolvido por: Sérgio Ortória Simões                             ?
// ?  Data: 30/06/2025                                                    ?
// ?  "Bom dia, o sol ja nasceu la na fazendinha."                        ?
// ?  Linkedin: http://shre.ink/sergiosimoes                              ? 
// ????????????????????????????????????????????????????????????????????????

User Function ATUSB9()

	Static lSB9 := .F.

	SetPrvt("oDlg1","oBSB9")

	oDlg1  := MSDialog():New( 140,167,442,869,"Atualiza SB9",,,.F.,,,,,,.T.,,,.T. )
	oBSB9  := TButton():New( 060,130,"Insira a Planilha da SB9"   ,oDlg1,{ || avisotab(oBSB9:LPROCESSING)},108,024,,,,.T.,,"",,,,.F. )
	oBCanc := TButton():New( 119,259,"Cancelar"      ,oDlg1,{ || oDlg1:End()},048,024,,,,.T.,,"",,,,.F. )
	oDlg1:Activate(,,,.T.)

Return

Static Function avisotab(lSB9)

	if lSB9

		if fwalertYesNo("Selecione o Excel com a SB9","Cria SB9")
			CriaArrExcel(lSB9)
		else
			Return .F.
		endif

	endif

Return


Static Function CriaArrExcel(lSB9)

//	RpcSetEnv("99","01")
	Local aArea     := FWGetArea()
	Local cDirIni   := GetTempPath()
	Local cTipArq   := 'Arquivos Excel (*.xlsx) | Arquivos Excel 97-2003 (*.xls)'
	Local cTitulo   := 'Seleção de Arquivos para Processamento'
	Local lSalvar   := .F.
	Local cArqSel   := ''
	Private cArqCSV := ""

	//Chama a função para buscar arquivos
	cArqSel := tFileDialog(;
		cTipArq,;  // Filtragem de tipos de arquivos que serão selecionados
	cTitulo,;  // Título da Janela para seleção dos arquivos
	,;         // Compatibilidade
	cDirIni,;  // Diretório inicial da busca de arquivos
	lSalvar,;  // Se for .T., será uma Save Dialog, senão será Open Dialog
	;          // Se não passar parâmetro, irá pegar apenas 1 arquivo; Se for informado GETF_MULTISELECT será possível pegar mais de 1 arquivo; Se for informado GETF_RETDIRECTORY será possível selecionar o diretório
	)

	//Se tiver o arquivo selecionado e ele existir
	If ! Empty(cArqSel) .And. File(cArqSel)
		//Faz a conversão de XLS para CSV
		cArqCSV := fXLStoCSV(cArqSel,lSB9)

		//Se o arquivo XLS existir
		If File(cArqCSV)
			Processa({|| fImporta(cArqCSV,lSB9) }, 'Importando...')
		EndIf

	EndIf

	FWRestArea(aArea)

return(.T.)


Static Function fXLStoCSV(cArqXLS,lSB9)
	Local cArqCSV    := ""
	Local cDirTemp   := GetTempPath()
	Local cArqScript := cDirTemp + "XlsToCsv.vbs"
	Local cScript    := ""
	Local cDrive     := ""
	Local cDiretorio := ""
	Local cNome      := ""
	Local cExtensao  := ""

	cScript := 'if WScript.Arguments.Count < 2 Then' + CRLF
	cScript += '    WScript.Echo "Error! Please specify the source path and the destination. Usage: XlsToCsv SourcePath.xls Destination.csv"' + CRLF
	cScript += '    Wscript.Quit' + CRLF
	cScript += 'End If' + CRLF
	cScript += 'Dim oExcel' + CRLF
	cScript += 'Set oExcel = CreateObject("Excel.Application")' + CRLF
	cScript += 'Dim oBook' + CRLF
	cScript += 'Set oBook = oExcel.Workbooks.Open(Wscript.Arguments.Item(0))' + CRLF
	cScript += 'oBook.SaveAs WScript.Arguments.Item(1), 6' + CRLF
	cScript += 'oBook.Close False' + CRLF
	cScript += 'oExcel.Quit' + CRLF
	MemoWrite(cArqScript, cScript)

	//Pega os detalhes do arquivo original em XLS
	SplitPath(cArqXLS, @cDrive, @cDiretorio, @cNome, @cExtensao)

	//Monta o nome do CSV, conforme os detalhes do XLS
	cArqCSV := cDrive + cDiretorio + cNome + ".csv"

	//Executa a convers?o, exemplo:
	//   c:\totvs\Testes\XlsToCsv.vbs "C:\Users\danat\Downloads\tste2.xls" "C:\Users\danat\Downloads\tst2_csv.csv"
	ShellExecute("OPEN", cArqScript, ' "' + cArqXLS + '" "' + cArqCSV + '"', cDirTemp, 0 )


Return cArqCSV


Static Function fImporta(cArqSel,lSB9)

	Local nTotLinhas := 0
	Local cLinAtu    := ''
	Local nLinhaAtu  := 0
	Local nX   := 0
	Local aLinha     := {}
	Local aB9Arr     := {}
	Local oArquivo
	Private aDados         := {}
	Private lMSHelpAuto    := .T.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto    := .F.
	//Variáveis da Importação
	Private cSeparador := ','

	//Definindo o arquivo a ser lido
	oArquivo := FWFileReader():New(cArqSel)

	//Se o arquivo pode ser aberto
	If (oArquivo:Open())

		//Se não for fim do arquivo
		If ! (oArquivo:EoF())

			//Definindo o tamanho da régua
			aLinhas := oArquivo:GetAllLines()
			nTotLinhas := Len(aLinhas)
			ProcRegua(nTotLinhas)

			//Método GoTop não funciona (dependendo da versão da LIB), deve fechar e abrir novamente o arquivo
			oArquivo:Close()
			oArquivo := FWFileReader():New(cArqSel)
			oArquivo:Open()

			for nX := 1 to len(aLinhas)

				//Incrementa na tela a mensagem
				nLinhaAtu++
				IncProc('Analisando linha ' + cValToChar(nLinhaAtu) + ' de ' + cValToChar(nTotLinhas) + '...')

				//Pegando a linha atual e transformando em array
				cLinAtu := oArquivo:GetLine()

				aLinha  := Separa(aLinhas[nX], cSeparador)

				//Se houver posições no array
				If Len(aLinha) > 0
					aadd(aB9Arr ,{aLinha})
				EndIf

			next

			if !Empty(aB9Arr) .AND. Len(aB9Arr) >= 1
				AtualizaB9(aB9Arr)
			Endif

		Else
			MsgStop('Arquivo não tem conteúdo!', 'Atenção')
		EndIf

		//Fecha o arquivo
		oArquivo:Close()
	Else
		MsgStop('Arquivo não pode ser aberto!', 'Atenção')
	EndIf

return(.T.)



static function AtualizaB9(aB9Arr)

	local dB9Data := ""
	local cB9Cod := ""
	local nX := 0


	if len(aB9Arr) > 1
		For nX := 1 to len(aB9Arr)

			dB9Data := CTOD(aB9Arr[nX][1][4])
			cB9Cod  := AvKey(aB9Arr[nX][1][2],"B9_COD")

			DbSelectArea("SB9")
			DbSetOrder(1)
			IF !DbSeek(alltrim(aB9Arr[nX][1][1])+cB9Cod+alltrim(aB9Arr[nX][1][3])+DTOS(dB9Data))
				RecLock("SB9", .T.)
				SB9->B9_FILIAL := alltrim(aB9Arr[nX][1][1])
				SB9->B9_COD    := alltrim(aB9Arr[nX][1][2])
				SB9->B9_LOCAL  := alltrim(aB9Arr[nX][1][3])
				SB9->B9_DATA   := dB9Data
				SB9->B9_QINI   := Val(aB9Arr[nX][1][5])
				SB9->B9_CM1    := Val(aB9Arr[nX][1][6])
				MsUnlock()
				conout(alltrim(aB9Arr[nX][1][2]) + " - Inserido")
				("SB9")->(DbClosearea())
			ENDIF

		next
		
	endif

return
