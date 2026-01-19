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
// ?  Data: 23/04/2025                                                    ?
// ?  "Se ta funcionando então não mexe."                                 ?
// ?  Linkedin: http://shre.ink/sergiosimoes                              ? 
// ????????????????????????????????????????????????????????????????????????



//???????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????
//? Fonte para criação de tabelas e campo direto no dicionario sem SQL                                                              ?                                                                                                              
//? Ao efetuar o login, o fonte realiza mostra opções de importação via XLSX                                                        ?                                                                                                              
//? O excel DEVE ser uma copia completa das query das tabelas SX2,SIX,SX3,SX6,SX7 para ter funcionamento completo                   ?
//? Cabe o usuario Tecnico decidir se vai ser inteiro ou só os customizados                                                         ?
//???????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????????


User Function importacadastro()

	Static lSB1 := .F.


	SetPrvt("oDlg1","oBSB1")

	oDlg1  := MSDialog():New( 177,297,642,1069,"Migra base",,,.F.,,,,,,.T.,,,.T. )
	oBSB1  := TButton():New( 016,139,"Importa SB1"   ,oDlg1,{ || avisotab(oBSB1:LPROCESSING)},108,024,,,,.T.,,"",,,,.F. )
	oBCanc := TButton():New( 196,259,"Cancelar"      ,oDlg1,{ || oDlg1:End()},048,024,,,,.T.,,"",,,,.F. )
	oBOk   := TButton():New( 196,319,"Ok"            ,oDlg1,{ || oDlg1:End()},048,024,,,,.T.,,"",,,,.F. )
	oDlg1:Activate(,,,.T.)

Return
Static Function avisotab(lSB1)


	CriaArrExcel(lSB1)


return(.T.)

Static Function CriaArrExcel(lSB1)

	Local aArea     := FWGetArea()
	Local cDirIni   := "D:\Codigo\Git\MyCode\ERPServ\Panimundi\"
	Local cTipArq   := 'Arquivos CSV (*.csv) | Arquivos CSV 97-2003 (*.csv)'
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
		//cArqCSV := fXLStoCSV(cArqSel)
		cArqCSV := "D:\Codigo\Git\MyCode\ERPServ\Panimundi\Panimundi.csv

		//Se o arquivo XLS existir
		If File(cArqCSV)
			Processa({|| fImporta(cArqCSV,lSB1) }, 'Importando...')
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

Static Function fImporta(cArqSel,lSB1)

	Local nTotLinhas := 0
	Local cLinAtu    := ''
	Local nLinhaAtu  := 0
	Local nX   := 0
	Local nZ   := 0
	Local aLinha     := {}
	Local aSXArr     := {}
	Local oArquivo

	Private aDados         := {}
	Private lMSHelpAuto    := .T.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto    := .F.
	//Variáveis da Importação
	Private cSeparador := ';'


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
					aadd(aSXArr ,{aLinha})
				EndIf

			next

			if !Empty(aSXArr) .AND. Len(aSXArr) >= 1

				if lSB1

					For nZ := 1 to len(aSXArr)
						DbSelectArea("SB1")
						DbSetOrder(1)
						RecLock("SB1",.T.)
						SB1->B1_FILIAL := "01"
						If AllTrim(aSXArr[nZ][1][1]) <> "-"
							SB1->B1_COD := AllTrim(aSXArr[nZ][1][1])
						Endif
						If AllTrim(aSXArr[nZ][1][2]) <> "-"
							SB1->B1_DESC := AllTrim(aSXArr[nZ][1][2])
						Endif
						If AllTrim(aSXArr[nZ][1][3]) <> "-"
							SB1->B1_TIPO := AllTrim(aSXArr[nZ][1][3])
						Endif
						If AllTrim(aSXArr[nZ][1][4]) <> "-"
							SB1->B1_UM := AllTrim(aSXArr[nZ][1][4])
						Endif
						If AllTrim(aSXArr[nZ][1][5]) <> "-"
							SB1->B1_LOCPAD := AllTrim(aSXArr[nZ][1][5])
						Endif
						If AllTrim(aSXArr[nZ][1][6]) <> "-"
							SB1->B1_GRUPO := AllTrim(aSXArr[nZ][1][6])
						Endif
						If AllTrim(aSXArr[nZ][1][7]) <> "-"
							SB1->B1_IPI := ConvValBR(AllTrim(aSXArr[nZ][1][7]))
						Endif
						If AllTrim(aSXArr[nZ][1][8]) <> "-"
							SB1->B1_POSIPI := AllTrim(aSXArr[nZ][1][8])
						Endif
						If AllTrim(aSXArr[nZ][1][9]) <> "-"
							SB1->B1_SEGUM := AllTrim(aSXArr[nZ][1][9])
						Endif
						If AllTrim(aSXArr[nZ][1][10]) <> "-"
							SB1->B1_TIPCONV := AllTrim(aSXArr[nZ][1][10])
						Endif
						If AllTrim(aSXArr[nZ][1][11]) <> "-"
							SB1->B1_PRV1 := ConvValBR(AllTrim(aSXArr[nZ][1][11]))
						Endif
						If AllTrim(aSXArr[nZ][1][12]) <> "-"
							SB1->B1_CUSTD := ConvValBR(aSXArr[nZ][1][12])
						Endif
						If AllTrim(aSXArr[nZ][1][13]) <> "-"
							SB1->B1_MCUSTD := AllTrim(aSXArr[nZ][1][13])
						Endif
						If AllTrim(aSXArr[nZ][1][14]) <> "-"
							SB1->B1_PESO := ConvValBR(AllTrim(aSXArr[nZ][1][14]))
						Endif
						If AllTrim(aSXArr[nZ][1][15]) <> "-"
							SB1->B1_TIPODEC := AllTrim(aSXArr[nZ][1][15])
						Endif
						If AllTrim(aSXArr[nZ][1][16]) <> "-"
							SB1->B1_ORIGEM := AllTrim(aSXArr[nZ][1][16])
						Endif
						If AllTrim(aSXArr[nZ][1][17]) <> "-"
							SB1->B1_RASTRO := AllTrim(aSXArr[nZ][1][17])
						Endif
						If AllTrim(aSXArr[nZ][1][18]) <> "-"
							SB1->B1_UREV := CTOD(aSXArr[nZ][1][18])
						Endif
						If AllTrim(aSXArr[nZ][1][19]) <> "-"
							SB1->B1_DATREF := CTOD(aSXArr[nZ][1][19])
						Endif
						If AllTrim(aSXArr[nZ][1][20]) <> "-"
							SB1->B1_DTREFP1 := CTOD(aSXArr[nZ][1][20])
						Endif
						If AllTrim(aSXArr[nZ][1][21]) <> "-"
							SB1->B1_MRP := AllTrim(aSXArr[nZ][1][21])
						Endif
						If AllTrim(aSXArr[nZ][1][22]) <> "-"
							SB1->B1_CONINI := CTOD(aSXArr[nZ][1][22])
						Endif
						If AllTrim(aSXArr[nZ][1][23]) <> "-"
							SB1->B1_CODGTIN := AllTrim(aSXArr[nZ][1][23])
						Endif
						If AllTrim(aSXArr[nZ][1][24]) <> "-"
							SB1->B1_LOCALIZ := AllTrim(aSXArr[nZ][1][24])
						Endif
						If AllTrim(aSXArr[nZ][1][25]) <> "-"
							SB1->B1_CONTRAT := AllTrim(aSXArr[nZ][1][25])
						Endif
						If AllTrim(aSXArr[nZ][1][26]) <> "-"
							SB1->B1_IMPORT := AllTrim(aSXArr[nZ][1][26])
						Endif
						If AllTrim(aSXArr[nZ][1][27]) <> "-"
							SB1->B1_ANUENTE := AllTrim(aSXArr[nZ][1][27])
						Endif
						If AllTrim(aSXArr[nZ][1][28]) <> "-"
							SB1->B1_TIPOCQ := AllTrim(aSXArr[nZ][1][28])
						Endif
						If AllTrim(aSXArr[nZ][1][29]) <> "-"
							SB1->B1_SOLICIT := AllTrim(aSXArr[nZ][1][29])
						Endif
						If AllTrim(aSXArr[nZ][1][30]) <> "-"
							SB1->B1_DESPIMP := AllTrim(aSXArr[nZ][1][30])
						Endif
						If AllTrim(aSXArr[nZ][1][31]) <> "-"
							SB1->B1_AGREGCU := AllTrim(aSXArr[nZ][1][31])
						Endif
						If AllTrim(aSXArr[nZ][1][32]) <> "-"
							SB1->B1_REVATU := AllTrim(aSXArr[nZ][1][32])
						Endif
						If AllTrim(aSXArr[nZ][1][33]) <> "-"
							SB1->B1_INSS := AllTrim(aSXArr[nZ][1][33])
						Endif
						If AllTrim(aSXArr[nZ][1][34]) <> "-"
							SB1->B1_QTDSER := AllTrim(aSXArr[nZ][1][34])
						Endif
						If AllTrim(aSXArr[nZ][1][35]) <> "-"
							SB1->B1_ATIVO := AllTrim(aSXArr[nZ][1][35])
						Endif
						If AllTrim(aSXArr[nZ][1][36]) <> "-"
							SB1->B1_CPOTENC := AllTrim(aSXArr[nZ][1][36])
						Endif
						If AllTrim(aSXArr[nZ][1][37]) <> "-"
							SB1->B1_USAFEFO := AllTrim(aSXArr[nZ][1][37])
						Endif
						If AllTrim(aSXArr[nZ][1][38]) <> "-"
							SB1->B1_PIS := AllTrim(aSXArr[nZ][1][38])
						Endif
						If AllTrim(aSXArr[nZ][1][39]) <> "-"
							SB1->B1_ESCRIPI := AllTrim(aSXArr[nZ][1][39])
						Endif
						If AllTrim(aSXArr[nZ][1][40]) <> "-"
							SB1->B1_CRICMS := AllTrim(aSXArr[nZ][1][40])
						Endif
						If AllTrim(aSXArr[nZ][1][41]) <> "-"
							SB1->B1_MSBLQL := AllTrim(aSXArr[nZ][1][41])
						Endif
						If AllTrim(aSXArr[nZ][1][42]) <> "-"
							SB1->B1_PRODSBP := AllTrim(aSXArr[nZ][1][42])
						Endif
						If AllTrim(aSXArr[nZ][1][43]) <> "-"
							SB1->B1_PRN944I := AllTrim(aSXArr[nZ][1][43])
						Endif
						If AllTrim(aSXArr[nZ][1][44]) <> "-"
							SB1->B1_FETHAB := AllTrim(aSXArr[nZ][1][44])
						Endif
						If AllTrim(aSXArr[nZ][1][45]) <> "-"
							SB1->B1_COFINS := AllTrim(aSXArr[nZ][1][45])
						Endif
						If AllTrim(aSXArr[nZ][1][46]) <> "-"
							SB1->B1_CSLL := AllTrim(aSXArr[nZ][1][46])
						Endif
						If AllTrim(aSXArr[nZ][1][47]) <> "-"
							SB1->B1_RETOPER := AllTrim(aSXArr[nZ][1][47])
						Endif
						If AllTrim(aSXArr[nZ][1][48]) <> "-"
							SB1->B1_GARANT := AllTrim(aSXArr[nZ][1][48])
						Endif
						If AllTrim(aSXArr[nZ][1][49]) <> "-"
							SB1->B1_RICM65 := AllTrim(aSXArr[nZ][1][49])
						Endif
						MSUNLock()
						SB1->(DBCLOSEAREA())
					next
					FWALERTSUCCES("Importado","BOA") 
				Endif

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


Static Function fXLStoCSV(cArqXLS)
	Local cArqCSV    := ""
	Local cDirTemp   := GetTempPath()
	Local cArqScript := cDirTemp + "XlsToCsv.vbs"
	Local cScript    := ""
	Local cDrive     := ""
	Local cDiretorio := ""
	Local cNome      := ""
	Local cExtensao  := ""

// Monta o Script para converter XLSX -> CSV separado por ;
	cScript := 'If WScript.Arguments.Count < 2 Then' + CRLF
	cScript += '    WScript.Echo "Usage: XlsToCsv Source.xlsx Destination.csv"' + CRLF
	cScript += '    Wscript.Quit' + CRLF
	cScript += 'End If' + CRLF

	cScript += 'Dim excel, book, sheet' + CRLF
	cScript += 'Set excel = CreateObject("Excel.Application")' + CRLF
	cScript += 'excel.DisplayAlerts = False' + CRLF

	cScript += 'Set book = excel.Workbooks.Open(Wscript.Arguments.Item(0))' + CRLF
	cScript += 'Set sheet = book.Worksheets(1)' + CRLF

	cScript += 'sheet.SaveAs WScript.Arguments.Item(1), 6, , , , , , , , ";"' + CRLF

	cScript += 'book.Close False' + CRLF
	cScript += 'excel.Quit' + CRLF

	MemoWrite(cArqScript, cScript)

	//Pega os detalhes do arquivo original em XLS
	SplitPath(cArqXLS, @cDrive, @cDiretorio, @cNome, @cExtensao)

	//Monta o nome do CSV, conforme os detalhes do XLS
	cArqCSV := cDrive + cDiretorio + cNome + ".csv"

	//Executa a conversão, exemplo:
	//   c:\totvs\Testes\XlsToCsv.vbs "C:\Users\danat\Downloads\tste2.xls" "C:\Users\danat\Downloads\tst2_csv.csv"
	ShellExecute("OPEN", cArqScript, ' "' + cArqXLS + '" "' + cArqCSV + '"', cDirTemp, 0 )

Return cArqCSV


// Função auxiliar para converter valor brasileiro para numérico
Static Function ConvValBR(cValor)
    Local nRetorno := 0
    
    cValor := AllTrim(cValor)
    
    // Remove os pontos (separador de milhares)
    cValor := StrTran(cValor, ".", "")
    
    // Substitui a vírgula por ponto (separador decimal)
    cValor := StrTran(cValor, ",", ".")
    
    nRetorno := Val(cValor)
    
Return nRetorno
