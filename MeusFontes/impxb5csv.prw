#include 'tbiconn.ch'
#include "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Include "TOTVS.ch"
#Include 'totvs.ch'
#INCLUDE "DBTREE.CH"
// ????????????????????????????????????????????????????????????????????????
// ?  Desenvolvido por: Sérgio Ortória Simões                             ?
// ?  Data: 28/07/2025                                                    ?
// ?  "Se ta funcionando então não mexe."                                 ?
// ?  Linkedin: http://shre.ink/sergiosimoes                              ? 
// ????????????????????????????????????????????????????????????????????????



//???????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????
//? Fonte para criação de tabelas e campo direto no dicionario sem SQL                                                              ?                                                                                                              
//? Ao efetuar o login, o fonte realiza mostra opções de importação via XLSX                                                        ?                                                                                                              
//? O excel DEVE ser uma copia completa das query das tabelas SX2,SIX,SX3,SX6,SX7 para ter funcionamento completo                   ?
//? Cabe o usuario Tecnico decidir se vai ser inteiro ou só os customizados                                                         ?
//???????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????


User Function impxb5csv()

	Static lXB5 := .F.


	SetPrvt("oDlg1","oBSX2")

	oDlg1  := MSDialog():New( 177,297,642,1069,"Migra base",,,.F.,,,,,,.T.,,,.T. )
	oBSX2  := TButton():New( 016,139,"importa TABELA"   ,oDlg1,{ || avisotab(oBSX2:LPROCESSING)},108,024,,,,.T.,,"",,,,.F. )
	oBCanc := TButton():New( 196,259,"Cancelar"      ,oDlg1,{ || oDlg1:End()},048,024,,,,.T.,,"",,,,.F. )
	oBOk   := TButton():New( 196,319,"Ok"            ,oDlg1,{ || oDlg1:End()},048,024,,,,.T.,,"",,,,.F. )
	oDlg1:Activate(,,,.T.)

Return
Static Function avisotab(lXB5)

	if lXB5

		if fwalertYesNo("Selecione o Excel com a XB5","IMPORTA XB5")
			CriaArrExcel(lXB5)
		else
			Return .F.
		endif

	endif


return(.T.)

Static Function CriaArrExcel(lXB5)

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
		cArqCSV := fXLStoCSV(cArqSel,lXB5)

		//Se o arquivo XLS existir
		If File(cArqCSV)
			Processa({|| fImporta(cArqCSV,lXB5) }, 'Importando...')
		EndIf
	EndIf

	FWRestArea(aArea)

return(.T.)
/*/{Protheus.doc} fImporta
Função que processa o arquivo e realiza a importação para o sistema
@author Daniel Atilio
@since 16/07/2022
@version 1.0
@type function
@obs Codigo gerado automaticamente pelo Autumn Code Maker
@see http://autumncodemaker.com
/*/

Static Function fImporta(cArqSel,lXB5)

	Local nTotLinhas := 0
	Local cLinAtu    := ''
	Local nLinhaAtu  := 0
	Local nX   := 0
	Local aLinha     := {}
	Local oArquivo
	private aSXArr     := {}
	private aXB5Arr     := {}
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

				//Se houver posições no arrayc3037a
				If Len(aLinha) > 0
					aadd(aSXArr ,{aLinha})
				EndIf

			next

			if !Empty(aSXArr) .AND. Len(aSXArr) >= 1
				U_arrxml(aXB5Arr)

				u_impxb5(aSXArr,aXB5Arr)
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


//Essa função foi baseada como referência no seguinte link: https://stackoverflow.com/questions/1858195/convert-xls-to-csv-on-command-line
Static Function fXLStoCSV(cArqXLS,lXB5)
	Local cArqCSV    := ""
	Local cDirTemp   := GetTempPath()
	Local cArqScript := cDirTemp + "XlsToCsv.vbs"
	Local cScript    := ""
	Local cDrive     := ""
	Local cDiretorio := ""
	Local cExtensao  := ""
	static cNome      := ""

	if lXB5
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
	endif


Return cArqCSV

user function arrxml(aXB5Arr)

	local nX :=0

	local cGrupo := ALLTRIM(SM0->M0_CODIGO)

//------------------------------------------------------------------------------------------------------------------------------------|
// Dependendo do grupo de empresa que voce tiver ele determina qual base ele vai buscar a base de dados respectiva ao grupo dela      |
//|-----------------------------------------------------------------------------------------------------------------------------------|
//| Grupo 01 = CPE7XC_129811_PR_PD_23772444 |
//| Grupo 02 = PROTHEUS_HOMOLOG             |
//|-----------------------------------------|

	//oFile := FWFileReader():New("\treport\"+cvaltochar(cnum)+".txt")
	//oFile := FWFileReader():New("C:\Users\sergi\OneDrive\Documentos\GramadoParks\horas\"+alltrim(cNome)+".txt")
	oFile := FWFileReader():New("\treport\"+alltrim(cNome)+".txt")

//Se o arquivo pode ser aberto
	If (oFile:Open())

		//Se não for fim do arquivo
		while (oFile:hasLine())
			cXML  := oFile:GetLine()
			AADD(aXB5Arr,{alltrim(cXML)})
		end

		//Fecha o arquivo e finaliza o processamento
		oFile:Close()

	endif


return

user function impxb5(aSXArr,aXB5Arr)

	Local nX    := 0

	DbSelectArea("SX6")
	DbSetOrder(1)
		For nX := 1 to len(aSXArr)
		if DBSEEK(avkey(aSXArr[nX][1][1],"X6_FIL")+avkey(aSXArr[nX][1][2],"X6_VAR"))
			reclock("SX6",.F.) // Popula no destino
			SX6->X6_TIPO    := aSXArr[nX][1][3]
			SX6->X6_CONTEUD := aXB5Arr[nX][1]
			SX6->X6_CONTSPA := aXB5Arr[nX][1]
			SX6->X6_CONTENG := aXB5Arr[nX][1]
			MSUNLOCK()
			CONOUT(aSXArr[nX][1][2] +" Ajustado")
		endif
	Next

	("SX6")->(dbclosearea())

return
